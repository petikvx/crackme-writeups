#!/usr/bin/env python3
"""hekliet keygenme #1 — keygen. Usage: keygen.py <name>   (name <= 95 chars)
Key = bits (%16lx %16lx) of the two real roots r1,r2 of x^2 + a*x + b = 0,
(a,b) derived from name XOR checksums (first half / second half)."""
import sys, struct, math

def ab(name: bytes):
    n = len(name)
    c1 = c2 = 0
    for x in name[: n // 2]: c1 ^= x
    for x in name[n // 2 :]: c2 ^= x
    a = 5.0 * (c1 / 128.0 * 2 - 1.0)
    b = 5.0 * (c2 / 128.0 * 2 - 1.0)
    if abs(b) < 0.1: b = 1.0
    if not (0 < a * a - b * 4.0): b = -abs(b)
    return a, b

def keygen(name: bytes):
    a, b = ab(name)
    d = math.sqrt(a * a - 4 * b)
    q = -(a + math.copysign(d, a)) / 2          # stable quadratic
    r1, r2 = q, (b / q if q else -a)
    f = lambda v: struct.unpack("<Q", struct.pack("<d", v))[0]
    return "%x %x" % (f(r1), f(r2))

def check(name: bytes, key: str):               # port of is_key_valid
    a, b = ab(name)
    r1, r2 = (struct.unpack("<d", struct.pack("<Q", int(k, 16)))[0] for k in key.split())
    t = -1.0
    while 1.0 >= t:
        if t != 0.0:
            e1, e2 = math.exp(r1 * t), math.exp(r2 * t)
            if abs(r1*r1*e1 + r2*r2*e2 + a*(r1*e1 + r2*e2) + b*(e1+e2)) >= struct.unpack("<d", bytes.fromhex("53a753b18cca933d"))[0]: return False
        t += 0.1
    return True

if __name__ == "__main__":
    nm = (sys.argv[1] if len(sys.argv) > 1 else "etienne").encode()[:95]
    k = keygen(nm); print(k, check(nm, k))
