from http.server import BaseHTTPRequestHandler, HTTPServer

VERSION = "v2"

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(500)
        self.end_headers()
        self.wfile.write(f"{VERSION} OK".encode())

HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
