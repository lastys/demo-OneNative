import Foundation
let m = Meter(amount: 2.5, seats: 3725)
let got = [m.a, m.b, m.c, m.d, m.e, m.g, m.h, m.i, m.j, m.k(format: "%.1f"), m.l(format: "%.1f %d"), m.n()]
let wanted = ["2.50", "2.50", "2.50", "2.50", "2.50", "2,50 and 3.725", "2.50", "a 2.5 b", "2,50", "2.5", "2.5 3725", "62:05"]
for (g, w) in zip(got, wanted) { print(g == w ? "same" : "DIFFERS", g, "|", w) }
print("phone", m.f)
exit(got == wanted ? 0 : 1)
