"""OneNative remaining-issues 354: answers every HTTP/1.1 request 200 and writes what was on the wire: `<path>\t<the header block, each byte outside printable ASCII as \\xNN>`.
Usage: server.py <port> <file>"""
import socketserver, sys

out = open(sys.argv[2], "a", buffering=1)

def shown(raw):
    return "".join(chr(b) if 0x20 <= b < 0x7F and b != 0x5C else "\\x%02X" % b for b in raw)

class Handler(socketserver.StreamRequestHandler):
    def handle(self):
        while True:
            block = b""
            while not block.endswith(b"\r\n\r\n"):
                line = self.rfile.readline()
                if not line:
                    if block: out.write("?\tCUT " + shown(block) + "\n")
                    return
                block += line
            first, _, rest = block.partition(b"\r\n")
            out.write(shown(first.split(b" ")[1]) + "\t" + shown(rest[:-2]) + "\n")
            length = [int(l.split(b":")[1]) for l in rest.split(b"\r\n") if l.lower().startswith(b"content-length:") and l.split(b":")[1].strip().isdigit()]
            if length: self.rfile.read(length[-1])
            upgrade = b"\r\nupgrade: websocket" in block.lower()
            self.wfile.write(b"HTTP/1.1 400 Bad Request\r\nContent-Length: 0\r\nConnection: close\r\n\r\n" if upgrade else b"HTTP/1.1 200 OK\r\nContent-Length: 2\r\nConnection: close\r\n\r\nok")
            return

class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True
    request_queue_size = 64

Server(("0.0.0.0", int(sys.argv[1])), Handler).serve_forever()
