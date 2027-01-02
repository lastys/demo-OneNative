# ri-351 (from ri-86): answers the two calls of countries-swiftui as restcountries.com's v2 did: GET /v2/all?fields=… (every country) and GET /v2/name/<name> (the matches).
# Each request is printed, so the log shows what the app asked for.   python3 server.py [port] [--deprecated]
# --deprecated: answer every call as restcountries.com does since the v2 API was retired (200 and an error object), to see the app's error view.
import json, sys, time, urllib.parse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
COUNTRIES = json.loads((Path(__file__).parent / "countries.json").read_text(encoding="utf-8"))

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if "--slow" in sys.argv:   # long enough to take a picture of the spinner
            time.sleep(25)
        if DEPRECATED:
            return self.answer(200, {"success": False, "data": None, "errors": [{"message": "This API version has been deprecated."}]})
        path = urllib.parse.urlsplit(self.path).path
        if path.rstrip("/") == "/v2/all":
            body = COUNTRIES
        elif path.startswith("/v2/name/"):
            name = urllib.parse.unquote(path[len("/v2/name/"):]).lower()
            body = [c for c in COUNTRIES if c["name"].lower() == name] or [c for c in COUNTRIES if name in c["name"].lower()]
            if not body:
                return self.answer(404, {"status": 404, "message": "Not Found"})
        else:
            return self.answer(404, {"status": 404, "message": "Not Found"})
        self.answer(200, body)

    def answer(self, code, body):
        data = json.dumps(body, ensure_ascii=False).encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def log_message(self, fmt, *args):
        print("fixture:", self.address_string(), fmt % args, flush=True)

DEPRECATED = "--deprecated" in sys.argv
ports = [a for a in sys.argv[1:] if a.isdigit()]
ThreadingHTTPServer(("0.0.0.0", int(ports[0]) if ports else 8086), Handler).serve_forever()
