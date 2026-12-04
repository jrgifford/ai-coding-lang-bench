#!/usr/bin/env python3
"""Host-only subscription OAuth bridge. Never mount credential files in clients.

CLI providers: pi (alias openai), codex, claude (alias anthropic). Pi's
openai ChatGPT grant is for api.openai.com, NOT the Codex backend; see installed
Pi docs/subscriptions.md and pi-ai/auth/oauth/openai-chatgpt.js. Codex auth.json
layout is documented by openai/codex, codex-rs/login/src/auth/storage.rs.
Claude OAuth headers follow Pi's pi-ai/api/anthropic-messages.js transport.

Only Pi refreshes here, via its own credential manager. Codex/Claude files are
reread on each request, never modified: independent refresh-token rotation
cannot safely coordinate with those CLIs. Expired credentials fail closed.
"""

import argparse
import base64
from dataclasses import dataclass, field
import http.client
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import ipaddress
import json
import math
import os
from pathlib import Path
import re
import subprocess
import sys
import socket
import socketserver
import tempfile
import threading
import time
from typing import Callable

MAX_BODY_BYTES = 16 * 1024 * 1024
CHUNK_BYTES = 16 * 1024
TIMEOUT_SECONDS = 120
TOKEN_PATTERN = re.compile(r"[A-Za-z0-9._~+/=-]{1,16384}\Z")
ALIASES = {"openai": "pi", "anthropic": "claude"}


class CredentialUnavailable(Exception):
    """Deliberately contains no underlying exception or credential detail."""


def _token(value):
    if not isinstance(value, str) or not TOKEN_PATTERN.fullmatch(value):
        raise CredentialUnavailable() from None
    return value


def _unexpired(expiry, *, milliseconds=False):
    if (isinstance(expiry, bool) or not isinstance(expiry, (int, float))
            or not math.isfinite(expiry)
            or expiry / (1000 if milliseconds else 1) <= time.time() + 30):
        raise CredentialUnavailable() from None


def _read_state(path):
    try:
        with Path(path).open("rb") as source:
            raw = source.read(1024 * 1024 + 1)
        if len(raw) > 1024 * 1024:
            raise ValueError()
        state = json.loads(raw)
        if not isinstance(state, dict):
            raise ValueError()
        return state
    except Exception:
        raise CredentialUnavailable() from None


@dataclass(frozen=True)
class Credentials:
    token: str = field(repr=False)
    account_id: str | None = None
    # Defense in depth if an upstream unexpectedly echoes any host secret.
    secrets: tuple[str, ...] = field(default=(), repr=False)

    def __post_init__(self):
        _token(self.token)
        if self.account_id is not None and not re.fullmatch(r"[A-Za-z0-9_-]{1,256}", self.account_id):
            raise CredentialUnavailable() from None


class PiCredentials:
    """The Pi bearer command refuses non-OAuth credentials; no API-key fallback."""

    def __init__(self):
        self.lock = threading.Lock()
        self.cached = None
        self.valid_until = 0

    def __call__(self):
        with self.lock:
            # The CLI guarantees >=30 minutes of token lifetime. A five-minute
            # host-only cache avoids charging subprocess startup to every turn.
            if self.cached is not None and time.monotonic() < self.valid_until:
                return self.cached
            try:
                result = subprocess.run(
                    ["pi", "auth", "print-bearer-token", "--provider", "openai", "--min-expiry", "30m"],
                    stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                    stderr=subprocess.PIPE, timeout=60, check=True,
                )
                token = _token(result.stdout.decode("ascii").strip())
                self.cached = Credentials(token)
                self.valid_until = time.monotonic() + 300
                return self.cached
            except Exception:
                raise CredentialUnavailable() from None


class ClaudeCredentials:
    def __init__(self, path=None):
        self.path = Path(path) if path else Path(
            os.environ.get("CLAUDE_CONFIG_DIR", str(Path.home() / ".claude"))
        ) / ".credentials.json"

    def __call__(self):
        try:
            oauth = _read_state(self.path)["claudeAiOauth"]
            _unexpired(oauth["expiresAt"], milliseconds=True)
            if "user:inference" not in oauth.get("scopes", []):
                raise CredentialUnavailable()
            token = _token(oauth["accessToken"])
            if not token.startswith("sk-ant-oat"):
                raise CredentialUnavailable()
            secrets = tuple(_token(oauth[k]) for k in ("refreshToken",) if oauth.get(k))
            return Credentials(token, secrets=secrets)
        except Exception:
            raise CredentialUnavailable() from None


class CodexCredentials:
    def __init__(self, path=None):
        self.path = Path(path) if path else Path(
            os.environ.get("CODEX_HOME", str(Path.home() / ".codex"))
        ) / "auth.json"

    def __call__(self):
        try:
            state = _read_state(self.path)
            # Never accept OPENAI_API_KEY, PAT, or external/keyring auth modes.
            if state.get("auth_mode") != "chatgpt" or state.get("OPENAI_API_KEY"):
                raise CredentialUnavailable()
            tokens = state["tokens"]
            token = _token(tokens["access_token"])
            payload = token.split(".")[1]
            claims = json.loads(base64.urlsafe_b64decode(payload + "=" * (-len(payload) % 4)))
            _unexpired(claims["exp"])
            account = tokens.get("account_id") or claims.get(
                "https://api.openai.com/auth", {}
            ).get("chatgpt_account_id")
            if not account:
                raise CredentialUnavailable()
            secrets = tuple(_token(tokens[k]) for k in ("refresh_token", "id_token") if tokens.get(k))
            return Credentials(token, account, secrets)
        except Exception:
            raise CredentialUnavailable() from None


@dataclass(frozen=True)
class Route:
    path: str
    host: str
    upstream_path: str


ROUTES = {
    "pi": Route("/openai/responses", "api.openai.com", "/v1/responses"),
    "codex": Route("/openai/responses", "chatgpt.com", "/backend-api/codex/responses"),
    "claude": Route("/anthropic/v1/messages", "api.anthropic.com", "/v1/messages"),
}


def claude_feature_headers(headers):
    """Only feature negotiation may survive from the untrusted Claude client."""
    result = {}
    for name in ("anthropic-beta", "anthropic-version"):
        values = headers.get_all(name, [])
        if len(values) > 1:
            raise ValueError()
        if not values:
            continue
        value = values[0]
        if "\r" in value or "\n" in value:
            raise ValueError()
        if name == "anthropic-version":
            if not re.fullmatch(r"[0-9]{4}-[0-9]{2}-[0-9]{2}", value):
                raise ValueError()
            result[name] = value
        else:
            if len(value) > 2048:
                raise ValueError()
            features = [feature.strip() for feature in value.split(",")]
            if len(features) > 32 or any(
                not re.fullmatch(r"[a-z0-9][a-z0-9-]{0,127}", feature) for feature in features
            ):
                raise ValueError()
            result[name] = ",".join(dict.fromkeys(
                ["claude-code-20250219", "oauth-2025-04-20", *features]
            ))
    return result


def upstream_headers(provider, credentials):
    headers = {
        "Authorization": "Bearer " + credentials.token,
        "Content-Type": "application/json",
        "Accept": "text/event-stream, application/json",
        "Accept-Encoding": "identity",
        "Connection": "close",
    }
    if provider == "codex":
        if not credentials.account_id:
            raise CredentialUnavailable()
        headers.update({"ChatGPT-Account-Id": credentials.account_id,
                        "OpenAI-Beta": "responses=experimental", "originator": "codex_cli_rs"})
    elif provider == "claude":
        headers.update({"anthropic-version": "2023-06-01",
                        "anthropic-beta": "claude-code-20250219,oauth-2025-04-20",
                        "anthropic-dangerous-direct-browser-access": "true",
                        "User-Agent": "claude-cli/2.1.335", "x-app": "cli"})
    return headers


class StreamRedactor:
    """Redact exact secrets even across chunk boundaries, holding only a prefix.

    Unlike retaining max-token-length bytes, this allows small SSE events to be
    forwarded immediately unless their suffix actually resembles a secret.
    """

    def __init__(self, secrets):
        self.secrets = tuple(sorted({s.encode("ascii") for s in secrets if s}, key=len, reverse=True))
        self.pending = b""

    def feed(self, chunk, final=False):
        data = self.pending + chunk
        for secret in self.secrets:
            data = data.replace(secret, b"[REDACTED]")
        hold = 0
        if not final:
            for secret in self.secrets:
                for size in range(min(len(secret) - 1, len(data)), hold, -1):
                    if data.endswith(secret[:size]):
                        hold = size
                        break
        self.pending = data[-hold:] if hold else b""
        return data[:-hold] if hold else data


def _unique_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError()
        result[key] = value
    return result


def _invalid_constant(_):
    raise ValueError()


class AuthProxyServer(ThreadingHTTPServer):
    daemon_threads = True

    def __init__(self, address, provider, model, credential_source: Callable[[], Credentials],
                 *, connection_factory=None, max_body_bytes=MAX_BODY_BYTES, socket_path=None):
        if socket_path:
            self.address_family = socket.AF_UNIX
            address = str(socket_path)
        self.provider = ALIASES.get(provider, provider)
        self.route = ROUTES[self.provider]
        if not isinstance(model, str) or not model:
            raise ValueError("A pinned model is required")
        self.model = model
        self.credential_source = credential_source
        # Python injection seam for local tests only; no CLI upstream override.
        self.connection_factory = connection_factory or (
            lambda host: http.client.HTTPSConnection(host, timeout=TIMEOUT_SECONDS)
        )
        self.max_body_bytes = max_body_bytes
        self.quota_latched = False
        super().__init__(address, AuthProxyHandler)

    def server_bind(self):
        if self.address_family == socket.AF_UNIX:
            socketserver.TCPServer.server_bind(self)
            os.chmod(self.server_address, 0o600)
            self.server_name, self.server_port = 'localhost', 0
        else:
            super().server_bind()

    def handle_error(self, request, client_address):
        # socketserver's default prints tracebacks, possibly including secrets.
        pass


class AuthProxyHandler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def setup(self):
        super().setup()
        self.connection.settimeout(TIMEOUT_SECONDS)

    def log_message(self, format, *args):
        pass

    def _error(self, status, reason='request_rejected'):
        print(json.dumps({'event': reason, 'status': status}), file=sys.stderr, flush=True)
        self.close_connection = True
        body = b'{"error":"auth proxy request failed"}\n'
        # Do not reflect path, reason, upstream error, headers, or body.
        self.send_response_only(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Connection", "close")
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    def send_error(self, code, message=None, explain=None):
        self._error(code)

    def handle_expect_100(self):
        self._error(417)
        return False

    def _reject_method(self):
        self._error(405)

    do_GET = do_HEAD = do_CONNECT = do_PUT = do_DELETE = do_OPTIONS = do_PATCH = do_TRACE = _reject_method

    def do_POST(self):
        started = False
        connection = None
        try:
            if self.server.quota_latched:
                self._error(429, 'quota_latched')
                return
            # Check the unnormalized request target too (http.server collapses //).
            target = self.requestline.split()[1]
            allowed_targets = {self.server.route.path}
            if self.server.provider == 'claude':
                allowed_targets.add(self.server.route.path + '?beta=true')
            if target not in allowed_targets:
                self._error(404)
                return
            lengths = self.headers.get_all("Content-Length", [])
            if (self.headers.get("Transfer-Encoding") is not None or len(lengths) != 1
                    or not re.fullmatch(r"[0-9]{1,10}", lengths[0])):
                self._error(400)
                return
            length = int(lengths[0])
            if length > self.server.max_body_bytes:
                self._error(413)
                return
            if (len(self.headers.get_all("Content-Type", [])) != 1
                    or self.headers.get_content_type() != "application/json"):
                self._error(415)
                return
            body = self.rfile.read(length)
            if len(body) != length:
                self._error(400)
                return
            try:
                document = json.loads(body.decode("utf-8"), object_pairs_hook=_unique_object,
                                      parse_constant=_invalid_constant)
            except (ValueError, UnicodeError, RecursionError):
                self._error(400)
                return
            if not isinstance(document, dict) or document.get("model") != self.server.model:
                self._error(400)
                return
            try:
                features = claude_feature_headers(self.headers) if self.server.provider == "claude" else {}
            except ValueError:
                self._error(400)
                return
            try:
                credentials = self.server.credential_source()
                headers = upstream_headers(self.server.provider, credentials)
                headers.update(features)
            except Exception:
                self._error(503, 'credential_unavailable')
                return
            headers["Host"] = self.server.route.host
            # Only bounded Claude feature negotiation survives; auth, cookies,
            # routing and all other client headers are discarded.
            connection = self.server.connection_factory(self.server.route.host)
            upstream_path = self.server.route.upstream_path
            if self.server.provider == 'claude' and target.endswith('?beta=true'):
                upstream_path += '?beta=true'
            connection.request("POST", upstream_path, body, headers)
            response = connection.getresponse()
            if 300 <= response.status < 400:
                self._error(502, 'upstream_redirect')  # Never follow or expose redirects.
                return
            if not 200 <= response.status < 300:
                if response.status == 429:
                    self.server.quota_latched = True
                self._error(response.status if 400 <= response.status <= 599 else 502, 'upstream_error')
                return
            content_type = response.getheader("Content-Type", "").split(";", 1)[0].strip().lower()
            # Some subscription gateways omit MIME on streamed Responses. The
            # request explicitly selects SSE; do not infer a type for other bodies.
            if not content_type and document.get('stream') is True:
                content_type = 'text/event-stream'
            if (content_type not in ("application/json", "text/event-stream")
                    or response.getheader("Content-Encoding", "identity").lower() != "identity"):
                encoding = response.getheader('Content-Encoding', 'identity').lower()
                # Header values are classified, never reflected verbatim.
                mime_kind = content_type if content_type in ('application/json', 'text/event-stream', 'application/octet-stream') else 'other'
                encoding_kind = encoding if encoding in ('identity', 'gzip', 'br', 'deflate', 'zstd') else 'other'
                self._error(502, 'upstream_mime_' + mime_kind + '_encoding_' + encoding_kind)
                return
            self.close_connection = True
            self.send_response_only(response.status)
            self.send_header("Content-Type", content_type)
            self.send_header("Cache-Control", "no-store")
            self.send_header("Connection", "close")
            # All upstream headers except the validated MIME type are discarded.
            self.end_headers()
            started = True
            redactor = StreamRedactor((credentials.token, *credentials.secrets))
            while True:
                chunk = response.read1(CHUNK_BYTES)
                if not chunk:
                    break
                self.wfile.write(redactor.feed(chunk))
                self.wfile.flush()
            self.wfile.write(redactor.feed(b"", final=True))
            self.wfile.flush()
        except Exception as error:
            # Exception TYPE is diagnostic; exception text can contain credentials.
            self.close_connection = True
            if not started:
                self._error(502, 'transport_' + type(error).__name__)
        finally:
            if connection is not None:
                connection.close()


def write_ready_file(path, port):
    """Atomic, owner-only publication. Contains no route, account or credential."""
    path = Path(path)
    fd, temporary = tempfile.mkstemp(prefix=".auth-proxy-", dir=path.parent)
    try:
        with os.fdopen(fd, "w") as output:
            json.dump({"port": port}, output)
            output.write("\n")
        os.replace(temporary, path)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--provider", choices=("pi", "codex", "claude", "openai", "anthropic"), required=True)
    parser.add_argument("--model", required=True)
    listener = parser.add_mutually_exclusive_group(required=True)
    listener.add_argument("--bind")
    listener.add_argument("--socket", help="Private Unix socket; use with the credential-free Docker relay")
    parser.add_argument("--port", type=int, default=0)
    parser.add_argument("--ready-file", required=True)
    args = parser.parse_args(argv)
    server = None
    try:
        if args.socket:
            parent = Path(args.socket).parent
            if not parent.is_dir() or parent.stat().st_uid != os.getuid() or parent.stat().st_mode & 0o077:
                raise ValueError()
            address = '127.0.0.1'
        else:
            address = ipaddress.ip_address(args.bind)
            # TCP mode is limited to a private Docker bridge gateway.
            if (address.version != 4 or not address.is_private or address.is_unspecified
                    or address.is_loopback or address.is_link_local or address.is_multicast):
                raise ValueError()
        provider = ALIASES.get(args.provider, args.provider)
        source = {"pi": PiCredentials, "codex": CodexCredentials, "claude": ClaudeCredentials}[provider]()
        source()  # No ready marker unless host subscription credentials are usable.
        server = AuthProxyServer((str(address), args.port), provider, args.model, source, socket_path=args.socket)
        write_ready_file(args.ready_file, server.server_port)
        server.serve_forever()
    except KeyboardInterrupt:
        return 0
    except Exception:
        print("auth proxy unavailable", file=sys.stderr)
        return 1
    finally:
        if server is not None:
            server.server_close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
