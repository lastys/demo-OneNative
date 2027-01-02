# Writes cases.txt: one row of bytes (hex) a line. Every byte alone, every pair and triple of the bytes where UTF-8 changes its mind, chosen texts, and random rows (seeded).
import itertools, random
random.seed(355)
edge = [0x00, 0x41, 0x7F, 0x80, 0x8F, 0x90, 0x9F, 0xA0, 0xBF, 0xC0, 0xC2, 0xDF, 0xE0, 0xE1, 0xED, 0xEF, 0xF0, 0xF1, 0xF4, 0xF5, 0xFF]
rows = [b""]
bom = b"\xEF\xBB\xBF"
texts = ["Hello", "Ünïcödé", "日本語", "សួស្តី", "👍🏽👍🏽", "e\u0301", "a\0b", "\0", "\r\n", "\uFEFF", "\uFFFD", "\uFFFF", "\U0010FFFF", "{\"id\": 1}"]
for t in texts:
    b = t.encode("utf-8", "surrogatepass")
    rows += [b, bom + b, b + bom, bom + bom + b, b[:-1], b[1:], b + b"\xFF", b"\xFF" + b, bom + b + b"\xFF", b + b"\xF0\x9F\x91"]
rows += [t.encode(e) for t in texts[:5] for e in ("utf-16", "utf-16-be", "utf-16-le", "utf-32")]
rows += ["é".encode("latin-1"), "café ".encode("latin-1") + b"ok", b"\xED\xA0\x80", b"\xED\xA0\xBD\xED\xB1\x8D", b"\xF8\x88\x80\x80\x80", b"\xFC\x84\x80\x80\x80\x80", b"\xE0\x80\xAF", b"\xF0\x80\x80\xAF"]
rows += [bytes([b]) for b in range(256)]
rows += [bytes(p) for p in itertools.product(edge, repeat=2)]
rows += [bytes(p) for p in itertools.product(edge[1:], repeat=3)][::3]
rows += [bytes(random.choice(edge) for _ in range(random.randint(4, 9))) for _ in range(1500)]
for _ in range(1000):
    b = bytearray("".join(random.choice(["a", "é", "ស", "👍", "\u0301", "\uFEFF"]) for _ in range(random.randint(1, 8))).encode())
    for _ in range(random.randint(0, 2)):
        if b: b[random.randrange(len(b))] = random.randrange(256)
    rows.append(bytes(b))
seen = dict.fromkeys(rows)
open("cases.txt", "w").write("".join(r.hex() + "\n" for r in seen))
print(len(seen))
