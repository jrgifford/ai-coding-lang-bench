#!/usr/bin/env python3
"""Credential-free TCP -> Unix transport. No auth files, routing, or upstream egress."""
import selectors
import socket
import socketserver


class Bridge(socketserver.BaseRequestHandler):
    def handle(self):
        try:
            with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as upstream:
                upstream.connect('/broker/auth.sock')
                with selectors.DefaultSelector() as selector:
                    selector.register(self.request, selectors.EVENT_READ, upstream)
                    selector.register(upstream, selectors.EVENT_READ, self.request)
                    while True:
                        ready = selector.select(timeout=1300)
                        if not ready:
                            return
                        for key, _ in ready:
                            chunk = key.fileobj.recv(65536)
                            if not chunk:
                                return
                            key.data.sendall(chunk)
        except OSError:
            pass


class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True


if __name__ == '__main__':
    with Server(('0.0.0.0', 8080), Bridge) as server:
        server.serve_forever()
