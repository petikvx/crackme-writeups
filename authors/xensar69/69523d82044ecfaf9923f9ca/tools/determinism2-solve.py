#!/usr/bin/env python3
"""xEnsar69 Determinism2 (gate.exe) : keygen name -> password.

Usage: determinism2-solve.py [--name petik_] [-q] [--check]
Le binaire pilote son PRNG (ucrt rand, LCG 214013/2531011) de façon
déterministe : on le rejoue pour connaître le nom "mutilé", puis le
mot de passe doit avoir, pour i < M (M >= 3*len(nom)) :
    pwd[i] & 0x3f == (signed(nom'[i % L]) >> (i // L)) & 0x3f
"""
import argparse, subprocess, sys, shutil

SEED_CONST = 0x3f569420  # dword à 0x140004010


class Rand:
    def __init__(self): self.s = 1
    def srand(self, x): self.s = x & 0xffffffff
    def rand(self):
        self.s = (self.s * 214013 + 2531011) & 0xffffffff
        return (self.s >> 16) & 0x7fff


def keygen(name: str) -> str:
    n = name.encode()
    L = len(n)
    if L <= 5:
        raise SystemExit("nom trop court (>5 caractères requis)")
    r = Rand()
    # 0x140001710 : srand(0x31^C); x=rand(); srand(x^C)
    r.srand(0x31 ^ SEED_CONST)
    x = r.rand()
    r.srand(x ^ SEED_CONST)
    # 0x43 (intro) + 0xd1 + 0x45 appels à rand() avant le calcul sur le nom
    for _ in range(0x43 + 0xd1 + 0x45):
        r.rand()
    # 0x1400017c3 : mutilation du nom
    cnt = (r.rand() & 0x1f) + 2 * L
    b = bytearray(n)
    for i in range(cnt):
        b[i % L] ^= r.rand() & 0xff
    # 0x14000183e : contrainte sur le mot de passe (M = 3L)
    out = []
    for i in range(3 * L):
        c = b[i % L]
        if c & 0x80: c -= 256
        v = (c >> (i // L)) & 0x3f
        out.append(chr(0x3f if v == 0x3f else 0x40 + v))
    return "".join(out)


def check(name, pwd):
    wine = shutil.which("wine64") or "/usr/lib/wine/wine64"
    import os
    exe = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "original", "gate.exe")
    p = subprocess.run(["xvfb-run", "-a", wine, exe], input=f"{name}\n{pwd}\n",
                       capture_output=True, text=True, timeout=120)
    return p.stdout + p.stderr


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--name", default="petik_")
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    pw = keygen(a.name)
    print(pw if a.q else f"name={a.name}\npassword={pw}")
    if a.check:
        print(check(a.name, pw))
