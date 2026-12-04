"""Local-only integration tests: no provider calls or real credential access."""

import base64
from contextlib import contextmanager, redirect_stderr, redirect_stdout
import http.client
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import io
import json
import os
from pathlib import Path
import socket
import subprocess
import tempfile
import threading
import unittest
from unittest import mock

import auth_proxy


ACCESS = "host-access-secret-123456789"
REFRESH = "host-refresh-secret-987654321"
MODEL = "exact-benchmark-model"


class MockUpstream(ThreadingHTTPServer):
    daemon_threads = True

    def __init__(self):
        self.requests = []
        self.status = 200
        self.payload = b'{"output":"fixture answer"}'
        self.response_headers = {"Content-Type": "application/json"}
        self.stream = None
        super().__init__(("127.0.0.1", 0), MockUpstreamHandler)

    def handle_error(self, request, client_address):
        pass


class MockUpstreamHandler(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def do_POST(self):
        body = self.rfile.read(int(self.headers["Content-Length"]))
        self.server.requests.append((self.path, dict(self.headers), body))
        self.send_response(self.server.status)
        for name, value in self.server.response_headers.items():
            self.send_header(name, value)
        self.end_headers()
        if self.server.stream:
            self.server.stream(self.wfile)
        else:
            self.wfile.write(self.server.payload)


@contextmanager
def running(server):
    thread = threading.Thread(target=server.serve_forever, kwargs={"poll_interval": 0.01}, daemon=True)
    thread.start()
    try:
        yield server
    finally:
        server.shutdown()
        server.server_close()
        thread.join(timeout=3)


class AuthProxyHTTPTests(unittest.TestCase):
    def setUp(self):
        self.upstream = self.enterContext(running(MockUpstream()))
        self.source = mock.Mock(return_value=auth_proxy.Credentials(ACCESS, "account-fixture", (REFRESH,)))
        self.destinations = []

    def proxy(self, provider="pi", **kwargs):
        def connection_factory(host):
            self.destinations.append(host)
            return http.client.HTTPConnection("127.0.0.1", self.upstream.server_port, timeout=3)
        return self.enterContext(running(auth_proxy.AuthProxyServer(
            ("127.0.0.1", 0), provider, MODEL, self.source,
            connection_factory=connection_factory, **kwargs,
        )))

    def request(self, proxy, path="/openai/responses", *, method="POST", body=None, headers=None):
        connection = http.client.HTTPConnection("127.0.0.1", proxy.server_port, timeout=3)
        try:
            if body is None:
                body = json.dumps({"model": MODEL, "input": "fixture prompt"})
            connection.request(method, path, body, headers or {"Content-Type": "application/json"})
            response = connection.getresponse()
            return response.status, dict(response.getheaders()), response.read()
        finally:
            connection.close()

    def test_subscription_stream_can_omit_mime_only_for_explicit_sse_request(self):
        self.upstream.response_headers = {}
        self.upstream.payload = b'data: {"type":"response.completed"}\n\n'
        proxy = self.proxy('pi')
        status, headers, body = self.request(proxy, body=json.dumps({'model': MODEL, 'stream': True}))
        self.assertEqual(status, 200)
        self.assertEqual(headers['Content-Type'], 'text/event-stream')
        self.assertEqual(body, b'data: {"type":"response.completed"}\n\n')
        status, _, _ = self.request(proxy, body=json.dumps({'model': MODEL, 'stream': False}))
        self.assertEqual(status, 502)

    def test_unix_listener_injects_auth_without_host_tcp_listener(self):
        with tempfile.TemporaryDirectory() as directory:
            path = str(Path(directory) / 'auth.sock')
            proxy = self.proxy('pi', socket_path=path)
            self.assertEqual(os.stat(path).st_mode & 0o777, 0o600)
            connection = http.client.HTTPConnection('localhost', timeout=3)
            connection.sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
            connection.sock.connect(path)
            try:
                connection.request('POST', '/openai/responses', json.dumps({'model': MODEL}),
                                   {'Content-Type': 'application/json'})
                response = connection.getresponse()
                self.assertEqual(response.status, 200)
                self.assertEqual(response.read(), b'{"output":"fixture answer"}')
                self.assertEqual(self.upstream.requests[0][1]['Authorization'], 'Bearer ' + ACCESS)
            finally:
                connection.close()

    def test_pi_subscription_route_and_injected_auth_without_client_headers(self):
        proxy = self.proxy("pi")
        status, headers, body = self.request(proxy, headers={
            "Content-Type": "application/json", "Authorization": "Bearer container-dummy",
            "x-api-key": "client-key", "Cookie": "client-cookie", "Proxy-Authorization": "client-proxy",
            "ChatGPT-Account-Id": "client-account", "OpenAI-Beta": "client-beta",
        })
        self.assertEqual((status, body), (200, b'{"output":"fixture answer"}'))
        path, sent, raw = self.upstream.requests[0]
        self.assertEqual(path, "/v1/responses")
        self.assertEqual(self.destinations, ["api.openai.com"])
        self.assertEqual(sent["Host"], "api.openai.com")
        self.assertEqual(sent["Authorization"], "Bearer " + ACCESS)
        self.assertEqual(json.loads(raw), {"model": "exact-benchmark-model", "input": "fixture prompt"})
        self.assertFalse({"x-api-key", "cookie", "proxy-authorization", "chatgpt-account-id", "openai-beta"}
                         & {key.lower() for key in sent})
        self.assertNotIn("Content-Length", headers)
        self.assertEqual(headers["Cache-Control"], "no-store")

    def test_codex_native_subscription_transport(self):
        proxy = self.proxy("codex")
        self.assertEqual(self.request(proxy)[0], 200)
        path, headers, _ = self.upstream.requests[0]
        self.assertEqual((self.destinations, path), (["chatgpt.com"], "/backend-api/codex/responses"))
        self.assertEqual(headers["Authorization"], "Bearer " + ACCESS)
        self.assertEqual(headers["ChatGPT-Account-Id"], "account-fixture")
        self.assertEqual(headers["OpenAI-Beta"], "responses=experimental")
        self.assertEqual(headers["originator"], "codex_cli_rs")

    def test_claude_native_oauth_headers_and_messages_only(self):
        proxy = self.proxy("claude")
        self.assertEqual(self.request(proxy, "/anthropic/v1/messages")[0], 200)
        path, headers, _ = self.upstream.requests[0]
        self.assertEqual((self.destinations, path), (["api.anthropic.com"], "/v1/messages"))
        self.assertEqual(headers["Authorization"], "Bearer " + ACCESS)
        self.assertEqual(headers["anthropic-version"], "2023-06-01")
        self.assertEqual(headers["anthropic-beta"], "claude-code-20250219,oauth-2025-04-20")
        self.assertEqual(headers["x-app"], "cli")
        self.assertTrue(headers["User-Agent"].startswith("claude-cli/"))
        self.assertEqual(self.request(proxy, "/anthropic/v1/messages/count_tokens")[0], 404)
        self.assertEqual(self.request(proxy, "/openai/responses")[0], 404)
        self.assertEqual(len(self.upstream.requests), 1)

    def test_claude_native_beta_query_is_allowlisted_exactly(self):
        proxy = self.proxy('claude')
        self.assertEqual(self.request(proxy, path='/anthropic/v1/messages?beta=true')[0], 200)
        self.assertEqual(self.upstream.requests[0][0], '/v1/messages?beta=true')
        self.assertEqual(self.request(proxy, path='/anthropic/v1/messages?beta=false')[0], 404)
        self.assertEqual(self.request(proxy, path='/anthropic/v1/messages?beta=true&url=https://evil.test')[0], 404)
        self.assertEqual(len(self.upstream.requests), 1)

    def test_claude_feature_negotiation_is_bounded_and_cannot_replace_authorization(self):
        proxy = self.proxy("claude")
        status, _, _ = self.request(proxy, "/anthropic/v1/messages", headers={
            "Content-Type": "application/json",
            "anthropic-beta": "context-management-2025-06-27, oauth-2025-04-20",
            "anthropic-version": "2023-06-01", "Authorization": "Bearer client-evil",
            "x-api-key": "client-evil", "Cookie": "client-evil", "Host": "evil.invalid",
            "x-app": "evil", "X-Arbitrary": "not-forwarded",
        })
        self.assertEqual(status, 200)
        _, headers, _ = self.upstream.requests[0]
        self.assertEqual(headers["anthropic-beta"],
                         "claude-code-20250219,oauth-2025-04-20,context-management-2025-06-27")
        self.assertEqual(headers["anthropic-version"], "2023-06-01")
        self.assertEqual(headers["Authorization"], "Bearer " + ACCESS)
        self.assertEqual(headers["Host"], "api.anthropic.com")
        self.assertEqual(headers["x-app"], "cli")
        self.assertFalse({"x-api-key", "cookie", "x-arbitrary"} & {key.lower() for key in headers})
        self.source.reset_mock()
        for name, value in [("anthropic-beta", "x" * 2049), ("anthropic-beta", "feature;evil"),
                            ("anthropic-beta", ""), ("anthropic-version", "anything")]:
            with self.subTest(name=name, value=value[:20]):
                status, _, _ = self.request(proxy, "/anthropic/v1/messages", headers={
                    "Content-Type": "application/json", name: value,
                })
                self.assertEqual(status, 400)
        # Folded/multiline values must not be treated as valid feature names.
        body = b'{"model":"exact-benchmark-model"}'
        with socket.create_connection(("127.0.0.1", proxy.server_port), timeout=3) as client:
            client.sendall(b"POST /anthropic/v1/messages HTTP/1.1\r\nHost: fixture\r\n"
                           b"Content-Type: application/json\r\nanthropic-beta: good-feature\r\n"
                           b" Authorization: malicious-folded-value\r\nContent-Length: "
                           + str(len(body)).encode() + b"\r\n\r\n" + body)
            self.assertIn(b" 400 ", client.recv(4096).split(b"\r\n")[0])
        self.source.assert_not_called()
        self.assertEqual(len(self.upstream.requests), 1)

    def test_forbidden_routes_and_methods_never_resolve_auth(self):
        proxy = self.proxy()
        for path in ["/", "/openai/responses?x=1", "/openai/responses#fragment",
                     "/openai/responses/", "/openai/%72esponses", "//openai/responses",
                     "/anthropic/v1/messages", "/v1/models", "https://evil.invalid/openai/responses"]:
            with self.subTest(path=path):
                self.assertEqual(self.request(proxy, path)[0], 404)
        for method in ["GET", "HEAD", "CONNECT", "PUT", "DELETE", "PATCH", "TRACE", "OPTIONS"]:
            with self.subTest(method=method):
                self.assertEqual(self.request(proxy, method=method)[0], 405)
        self.source.assert_not_called()
        self.assertEqual(self.upstream.requests, [])

    def test_model_json_and_size_validation_precedes_auth(self):
        proxy = self.proxy(max_body_bytes=256)
        for body in [b'{}', b'[]', b'null', b'{"model":null}', b'{"model":42}',
                     b'{"model":"other"}', b'{"model":"exact-benchmark-model-suffix"}',
                     b'{"model":"exact-benchmark-model","model":"other"}',
                     b'{"model":"exact-benchmark-model","x":NaN}', b'\xff', b'{']:
            with self.subTest(body=body):
                self.assertEqual(self.request(proxy, body=body)[0], 400)
        self.assertEqual(self.request(proxy, body=b"x" * 257)[0], 413)
        self.assertEqual(self.request(proxy, headers={"Content-Type": "text/plain"})[0], 415)
        self.source.assert_not_called()

    def test_reject_ambiguous_or_chunked_request_framing(self):
        proxy = self.proxy()
        fixtures = [
            b"Content-Length: 2\r\nContent-Length: 2\r\n",
            b"Content-Length: 2\r\nTransfer-Encoding: chunked\r\n",
            b"Transfer-Encoding: chunked\r\n",
            b"Content-Length: -1\r\n",
            b"",
        ]
        for headers in fixtures:
            with self.subTest(headers=headers), socket.create_connection(("127.0.0.1", proxy.server_port), timeout=3) as client:
                client.sendall(b"POST /openai/responses HTTP/1.1\r\nHost: fixture\r\n"
                               b"Content-Type: application/json\r\n" + headers + b"\r\n{}")
                self.assertIn(b" 400 ", client.recv(4096).split(b"\r\n")[0])
        self.source.assert_not_called()

    def test_streaming_delivers_first_event_before_upstream_finishes(self):
        release = threading.Event()
        first = b'data: {"delta":"first"}\n\n'
        second = b'data: {"delta":"second"}\n\n'
        def stream(output):
            output.write(first)
            output.flush()
            if release.wait(3):
                output.write(second)
                output.flush()
        self.upstream.response_headers = {"Content-Type": "text/event-stream; charset=utf-8"}
        self.upstream.stream = stream
        proxy = self.proxy()
        client = http.client.HTTPConnection("127.0.0.1", proxy.server_port, timeout=2)
        try:
            client.request("POST", "/openai/responses", json.dumps({"model": MODEL}),
                           {"Content-Type": "application/json"})
            response = client.getresponse()
            self.assertEqual(response.status, 200)
            self.assertEqual(response.read(len(first)), first)
            self.assertFalse(release.is_set(), "first event must arrive before upstream completion")
            release.set()
            self.assertEqual(response.read(), second)
        finally:
            release.set()
            client.close()

    def test_secrets_redacted_in_success_headers_body_and_split_chunks(self):
        self.upstream.response_headers.update({
            "Authorization": "Bearer " + ACCESS, "Set-Cookie": REFRESH,
            "Location": "https://example.invalid/" + ACCESS, "X-Request-Id": ACCESS,
        })
        self.upstream.payload = ('{"a":"Bearer ' + ACCESS + '","r":"' + REFRESH + '"}').encode()
        stdout, stderr = io.StringIO(), io.StringIO()
        with redirect_stdout(stdout), redirect_stderr(stderr):
            status, headers, body = self.request(self.proxy())
        self.assertEqual(status, 200)
        self.assertEqual(body, b'{"a":"Bearer [REDACTED]","r":"[REDACTED]"}')
        self.assertEqual(set(headers), {"Content-Type", "Cache-Control", "Connection"})
        for secret in [ACCESS, REFRESH]:
            self.assertNotIn(secret, str(headers) + body.decode() + stdout.getvalue() + stderr.getvalue())
        # Exhaust every split position independently of network coalescing.
        for split in range(1, len(ACCESS)):
            redactor = auth_proxy.StreamRedactor([ACCESS])
            result = (redactor.feed(b'data: "' + ACCESS[:split].encode())
                      + redactor.feed(ACCESS[split:].encode() + b'"\n\n')
                      + redactor.feed(b"", final=True))
            self.assertEqual(result, b'data: "[REDACTED]"\n\n')

    def test_quota_latches_without_another_upstream_request(self):
        proxy = self.proxy()
        self.upstream.status = 429
        self.assertEqual(self.request(proxy)[0], 429)
        self.upstream.status = 200
        self.assertEqual(self.request(proxy)[0], 429)
        self.assertEqual(len(self.upstream.requests), 1)

    def test_error_status_preserved_but_secret_diagnostics_discarded(self):
        for code in [400, 401, 403, 429, 500, 503]:
            with self.subTest(code=code):
                proxy = self.proxy()
                self.upstream.status = code
                self.upstream.payload = (ACCESS + REFRESH).encode()
                self.upstream.response_headers["x-error-detail"] = ACCESS
                status, headers, body = self.request(proxy)
                self.assertEqual(status, code)
                self.assertEqual(body, b'{"error":"auth proxy request failed"}\n')
                self.assertNotIn(ACCESS, str(headers))

    def test_redirects_never_followed_or_exposed(self):
        proxy = self.proxy()
        for status in [301, 302, 303, 307, 308]:
            with self.subTest(status=status):
                self.upstream.status = status
                self.upstream.response_headers["Location"] = "http://127.0.0.1:1/" + ACCESS
                code, headers, body = self.request(proxy)
                self.assertEqual(code, 502)
                self.assertNotIn("Location", headers)
                self.assertNotIn(ACCESS.encode(), body)
        self.assertEqual(len(self.upstream.requests), 5)

    def test_fail_closed_credentials_and_exception_redaction(self):
        self.source.side_effect = RuntimeError(ACCESS + REFRESH)
        stdout, stderr = io.StringIO(), io.StringIO()
        with redirect_stdout(stdout), redirect_stderr(stderr):
            status, _, body = self.request(self.proxy())
        self.assertEqual(status, 503)
        self.assertEqual(self.destinations, [])
        self.assertNotIn(ACCESS, body.decode() + stdout.getvalue() + stderr.getvalue())
        self.assertNotIn(REFRESH, body.decode() + stdout.getvalue() + stderr.getvalue())

    def test_transport_exception_and_encoded_response_fail_safely(self):
        proxy = self.proxy()
        proxy.connection_factory = mock.Mock(side_effect=RuntimeError(ACCESS))
        stdout, stderr = io.StringIO(), io.StringIO()
        with redirect_stdout(stdout), redirect_stderr(stderr):
            status, _, body = self.request(proxy)
        self.assertEqual(status, 502)
        self.assertNotIn(ACCESS, body.decode() + stdout.getvalue() + stderr.getvalue())
        self.upstream.response_headers["Content-Encoding"] = "gzip"
        self.assertEqual(self.request(self.proxy())[0], 502)


class CredentialSourceTests(unittest.TestCase):
    def setUp(self):
        self.directory = Path(self.enterContext(tempfile.TemporaryDirectory()))
        self.path = self.directory / "state.json"

    def write(self, state):
        self.path.write_text(json.dumps(state))

    def test_pi_uses_only_oauth_refresh_helper_and_captures_all_output(self):
        with mock.patch("auth_proxy.subprocess.run", return_value=subprocess.CompletedProcess([], 0, (ACCESS + "\n").encode(), b"")) as run:
            credentials = auth_proxy.PiCredentials()()
        self.assertEqual(credentials.token, ACCESS)
        run.assert_called_once_with(
            ["pi", "auth", "print-bearer-token", "--provider", "openai", "--min-expiry", "30m"],
            stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=60, check=True,
        )
        self.assertNotIn(ACCESS, repr(credentials))

    def test_pi_short_host_cache_avoids_helper_startup_on_every_turn(self):
        source = auth_proxy.PiCredentials()
        with mock.patch('auth_proxy.subprocess.run', return_value=subprocess.CompletedProcess([], 0, (ACCESS + '\n').encode(), b'')) as run:
            self.assertEqual(source().token, ACCESS)
            self.assertEqual(source().token, ACCESS)
            self.assertEqual(run.call_count, 1)
            source.valid_until = 0
            self.assertEqual(source().token, ACCESS)
            self.assertEqual(run.call_count, 2)

    def test_pi_helper_failures_have_no_fallback_or_secret_exception_text(self):
        errors = [FileNotFoundError(ACCESS), subprocess.CalledProcessError(1, "pi", output=ACCESS, stderr=REFRESH),
                  subprocess.TimeoutExpired("pi", 60, output=ACCESS, stderr=REFRESH)]
        for error in errors:
            with self.subTest(error=type(error).__name__), mock.patch("auth_proxy.subprocess.run", side_effect=error):
                with self.assertRaises(auth_proxy.CredentialUnavailable) as caught:
                    auth_proxy.PiCredentials()()
                self.assertEqual(str(caught.exception), "")
                self.assertTrue(caught.exception.__suppress_context__)
        with mock.patch("auth_proxy.subprocess.run", return_value=subprocess.CompletedProcess([], 0, b"token\nextra", b"")):
            with self.assertRaises(auth_proxy.CredentialUnavailable):
                auth_proxy.PiCredentials()()

    def test_claude_config_directory_expiry_and_reread_without_rotation(self):
        path = self.directory / ".credentials.json"
        oauth = {"accessToken": "sk-ant-oat-fixture-access", "refreshToken": REFRESH,
                 "expiresAt": 2000000, "scopes": ["user:inference"]}
        path.write_text(json.dumps({"claudeAiOauth": oauth}))
        original = path.read_bytes()
        with mock.patch.dict(os.environ, {"CLAUDE_CONFIG_DIR": str(self.directory)}), mock.patch("auth_proxy.time.time", return_value=1000):
            source = auth_proxy.ClaudeCredentials()
            credentials = source()
            self.assertEqual(credentials.token, "sk-ant-oat-fixture-access")
            self.assertEqual(path.read_bytes(), original)
            oauth["expiresAt"] = 999000
            path.write_text(json.dumps({"claudeAiOauth": oauth}))
            with self.assertRaises(auth_proxy.CredentialUnavailable):
                source()
            oauth["expiresAt"] = 2000000
            oauth["accessToken"] = "sk-ant-api-key-not-oauth"
            path.write_text(json.dumps({"claudeAiOauth": oauth}))
            with self.assertRaises(auth_proxy.CredentialUnavailable):
                source()

    def test_claude_missing_inference_scope_and_bad_state_fail_closed(self):
        for state in [{}, {"claudeAiOauth": {"accessToken": "sk-ant-oat-access", "expiresAt": 4102444800000, "scopes": []}},
                      {"claudeAiOauth": {"accessToken": "sk-ant-oat-access", "expiresAt": float("inf"), "scopes": ["user:inference"]}}]:
            self.write(state)
            with self.assertRaises(auth_proxy.CredentialUnavailable):
                auth_proxy.ClaudeCredentials(self.path)()
        self.path.write_text(ACCESS)
        with self.assertRaises(auth_proxy.CredentialUnavailable):
            auth_proxy.ClaudeCredentials(self.path)()
        self.path.unlink()
        with self.assertRaises(auth_proxy.CredentialUnavailable):
            auth_proxy.ClaudeCredentials(self.path)()

    def codex_state(self, exp=2000):
        # Independently authored JWT fixture, not a production token parser/helper.
        payload = base64.urlsafe_b64encode(json.dumps({"exp": exp}).encode()).rstrip(b"=").decode()
        token = "eyJhbGciOiJub25lIn0." + payload + ".fixture-signature"
        return {"auth_mode": "chatgpt", "OPENAI_API_KEY": None,
                "tokens": {"access_token": token, "account_id": "account-fixture", "refresh_token": REFRESH,
                           "id_token": "fixture-id-token"}}, token

    def test_codex_subscription_state_no_key_fallback_and_no_mutation(self):
        state, token = self.codex_state()
        path = self.directory / "auth.json"
        path.write_text(json.dumps(state))
        original = path.read_bytes()
        with mock.patch.dict(os.environ, {"CODEX_HOME": str(self.directory)}), mock.patch("auth_proxy.time.time", return_value=1000):
            source = auth_proxy.CodexCredentials()
            credentials = source()
            self.assertEqual((credentials.token, credentials.account_id), (token, "account-fixture"))
            self.assertNotIn(token, repr(credentials))
            self.assertEqual(path.read_bytes(), original)
            for field, value in [("auth_mode", "apikey"), ("OPENAI_API_KEY", "forbidden-api-key")]:
                invalid = dict(state, **{field: value})
                path.write_text(json.dumps(invalid))
                with self.assertRaises(auth_proxy.CredentialUnavailable):
                    source()
            expired, _ = self.codex_state(exp=999)
            path.write_text(json.dumps(expired))
            with self.assertRaises(auth_proxy.CredentialUnavailable):
                source()


class ReadyAndCLITests(unittest.TestCase):
    def test_ready_file_atomic_port_only_owner_permissions(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "ready.json"
            auth_proxy.write_ready_file(path, 34567)
            self.assertEqual(json.loads(path.read_text()), {"port": 34567})
            self.assertEqual(path.stat().st_mode & 0o777, 0o600)
            self.assertEqual([p.name for p in Path(directory).iterdir()], ["ready.json"])

    def test_cli_contract_and_aliases_without_live_credentials_or_network(self):
        for provider, expected in [("pi", "pi"), ("openai", "pi"), ("codex", "codex"),
                                   ("claude", "claude"), ("anthropic", "claude")]:
            with self.subTest(provider=provider), tempfile.TemporaryDirectory() as directory:
                path = Path(directory) / "ready.json"
                source = mock.Mock(return_value=auth_proxy.Credentials(ACCESS, "account-fixture"))
                with mock.patch("auth_proxy.PiCredentials", return_value=source), \
                     mock.patch("auth_proxy.CodexCredentials", return_value=source), \
                     mock.patch("auth_proxy.ClaudeCredentials", return_value=source), \
                     mock.patch("auth_proxy.AuthProxyServer") as server_type:
                    server_type.return_value.server_port = 34567
                    result = auth_proxy.main(["--provider", provider, "--model", MODEL, "--bind", "172.28.0.1",
                                              "--port", "0", "--ready-file", str(path)])
                self.assertEqual(result, 0)
                server_type.assert_called_once_with(("172.28.0.1", 0), expected, MODEL, source, socket_path=None)
                self.assertEqual(json.loads(path.read_text()), {"port": 34567})
                source.assert_called_once_with()

    def test_cli_fails_closed_and_never_publishes_secrets_or_ready_on_failure(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "ready.json"
            output = io.StringIO()
            with mock.patch("auth_proxy.PiCredentials", side_effect=RuntimeError(ACCESS)), redirect_stderr(output):
                result = auth_proxy.main(["--provider", "pi", "--model", MODEL, "--bind", "172.28.0.1",
                                          "--port", "0", "--ready-file", str(path)])
            self.assertEqual(result, 1)
            self.assertFalse(path.exists())
            self.assertEqual(output.getvalue(), "auth proxy unavailable\n")

    def test_cli_rejects_public_wildcard_loopback_and_hostname_binds(self):
        for bind in ["0.0.0.0", "127.0.0.1", "8.8.8.8", "localhost", "::", "::1", "169.254.0.1"]:
            with self.subTest(bind=bind), mock.patch("auth_proxy.PiCredentials") as source, redirect_stderr(io.StringIO()):
                result = auth_proxy.main(["--provider", "pi", "--model", MODEL, "--bind", bind,
                                          "--ready-file", "/unused-ready-file"])
                self.assertEqual(result, 1)
                source.assert_not_called()


if __name__ == "__main__":
    unittest.main()
