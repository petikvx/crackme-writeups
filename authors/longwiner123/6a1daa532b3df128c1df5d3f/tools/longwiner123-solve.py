#!/usr/bin/env python3
"""Keygen LongWiner123's Hard CME : username -> serial (16 hex).
Usage: longwiner123-solve.py [--user petik] [-q] [--check path/to/crackme.exe]
"""
import argparse, subprocess, sys, os

M = (1 << 64) - 1
M32 = (1 << 32) - 1
# S-box AES (0x140019410)
def _sbox():
    p = q = 1; s = [0] * 256
    while True:
        p = (p ^ ((p << 1) & 0xff) ^ (0x1b if p & 0x80 else 0)) & 0xff
        q ^= q << 1; q ^= q << 2; q ^= q << 4; q &= 0xff
        if q & 0x80: q ^= 0x09
        x = q ^ (q << 1 | q >> 7) & 0xff ^ (q << 2 | q >> 6) & 0xff ^ (q << 3 | q >> 5) & 0xff ^ (q << 4 | q >> 4) & 0xff
        s[p] = (x ^ 0x63) & 0xff
        if p == 1: break
    s[0] = 0x63
    return s
SB = _sbox()
assert SB[1] == 0x7c and SB[0x10] == 0xca

def ror32(x, n): return ((x >> n) | (x << (32 - n))) & M32
def rol32(x, n): return ror32(x, 32 - n)
def ror64(x, n): return ((x >> n) | (x << (64 - n))) & M

def f(x):  # 0x140001a40
    s = 0
    for i in range(8):
        s |= SB[(x >> (8 * i)) & 0xff] << (8 * i)
    lo, hi = s & M32, s >> 32
    eax = (ror32(lo, 25) ^ lo) + 0x9e3779b9 & M32
    c1 = rol32(eax, 13) ^ hi
    e = (ror32(c1, 25) ^ c1) + 0x3c6ef372 & M32
    e2 = ror32(e, 19) ^ lo
    e = (ror32(e2, 25) ^ e2) - 0x255992d5 & M32
    e3 = ror32(e, 19) ^ c1
    edx = (ror32(e3, 25) ^ e3) + 0x78dde6e4 & M32
    return (e3 << 32) | (rol32(edx, 13) ^ e2)

def serial(user: str) -> str:
    b = user.encode()
    r9, r11, r15, prime = 0xfedcba9876543210, 0x0123456789abcdef, 0x61c8864e7a143579, 0x100000001b3
    for i, c in enumerate(b):
        r9 = ror64(r9, 3) ^ c
        rax = (((c << ((i % 7) * 8)) & M) ^ r11) * prime & M
        r9 = (r9 + rax) & M
        r11 = r9
        r9 = ((~r9 & M) - r15) & M
        r11 ^= rax
    m = f(r9 ^ r11)
    L = sum(ch.isascii() and ch.isalpha() for ch in user)
    D = sum(ch.isdigit() for ch in user)
    O = len(user) - L - D
    rcx = ((((L << 16) ^ D) << 16 ^ O) << 16) & M ^ m
    rcx = (rcx + len(b) * 0x12345678) & M
    return "%016X" % f(rcx)

def valid_user(u):
    return 4 <= len(u) <= 32 and all(c.islower() and c.isascii() or c in "-_0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ" for c in u)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--user", default="petik")
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", metavar="EXE")
    a = ap.parse_args()
    if not valid_user(a.user):
        sys.exit("username invalide (4..32 car., [a-zA-Z0-9_-])")
    s = serial(a.user)
    print(s if a.q else f"user={a.user} serial={s}")
    if a.check:
        env = dict(os.environ, WINEDEBUG="-all")
        wine = "wine" if subprocess.run(["which", "wine"], capture_output=True).returncode == 0 else "/usr/lib/wine/wine64"
        out = subprocess.run(["xvfb-run", "-a", wine, a.check], input=f"{a.user}\n{s}\n\n".encode(),
                             capture_output=True, env=env, timeout=120).stdout.decode(errors="replace")
        print(out)
        sys.exit(0 if "[+]" in out else 1)

main()
