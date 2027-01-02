// OneNative remaining-issues 354: the same over HTTP/2 (TLS). Node gives a header's bytes as Latin-1. Usage: node server2.js <port> <file> <key> <cert>
const http2 = require("http2"), fs = require("fs");
const [port, file, key, cert] = process.argv.slice(2);
const shown = s => [...Buffer.from(s, "latin1")].map(b => b >= 0x20 && b < 0x7f && b !== 0x5c ? String.fromCharCode(b) : "\\x" + b.toString(16).toUpperCase().padStart(2, "0")).join("");
const server = http2.createSecureServer({ key: fs.readFileSync(key), cert: fs.readFileSync(cert), maxHeaderListPairs: 200, settings: { maxHeaderListSize: 1 << 20 } });
server.on("stream", (stream, headers, flags, raw) => {
  const lines = [];
  for (let i = 0; i < raw.length; i += 2) if (!raw[i].startsWith(":")) lines.push(shown(raw[i]) + ": " + shown(raw[i + 1]));
  fs.appendFileSync(file, headers[":path"] + "\t" + lines.map(l => l + "\\x0D\\x0A").join("") + "\n");
  stream.on("error", () => {});
  stream.respond({ ":status": 200 });
  stream.end("ok");
});
server.on("sessionError", e => console.log("sessionError", e.code));
server.listen(+port, "0.0.0.0");
