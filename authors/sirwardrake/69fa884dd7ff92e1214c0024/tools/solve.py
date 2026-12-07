#!/usr/bin/env python3
"""KeygenMe No 3 (SirWardrake) — keygen.
Usage : ./solve.py [user] [--check EXE]   (user 3..15 caractères, défaut petik)
Secret = base36(A,4)-base36(B,5)-base36(C,3) dérivés de upper(user) ; PIN = hash32(upper(user)+chr(14^0x5A)+secret).
"""
import sys, subprocess, os
M = 0xFFFFFFFF
B36 = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"

def b36(v, n):
    s = ""
    for _ in range(n):
        s = B36[v % 36] + s; v //= 36
    return s

def sx(c):  # char signé (MSVC)
    return c - 256 if c > 127 else c

def secret(user):
    u = user.upper().encode('latin-1')
    s1 = s2 = 0; s3 = 1
    for i, c in enumerate(u):
        c = sx(c)
        s1 = (s1 + c * (i + 1)) & M
        s2 = (s2 ^ (c + i)) & M
        s3 = ((s3 * (c + 3)) & M) % 100000
    A = (s1 ^ 0x5A5A) % 46656
    Bv = ((s2 * 0x539 + s3) & M) % 60466176
    C = ((s3 + s1 + s2) & M) % 46656
    return f"{b36(A,4)}-{b36(Bv,5)}-{b36(C,3)}"

rol = lambda x, r: ((x << r) | (x >> (32 - r))) & M
ror = lambda x, r: ((x >> r) | (x << (32 - r))) & M

def pin(user, sec):
    buf = user.upper().encode('latin-1') + bytes([len(sec) ^ 0x5A]) + sec.encode()
    a, b = 0xA3B1C2D3, 0x1F2E3D4C
    for i, c in enumerate(buf):
        c = sx(c)
        a = (a ^ ((c + 17 * i) & M)) & M
        a = rol(a, i % 5 + 3)
        a = (a + (b ^ 0x9E3779B9)) & M
        b = (b ^ ((a + c * 0x83) & M)) & M
        b = ror(b, i % 7 + 2)
        b = (b + (((a << 3) & M) ^ 0x7F4A7C15)) & M
        if i & 1: a, b = b, a
    x = a ^ b
    x ^= x >> 16; x = (x * 0x85EBCA6B) & M
    x ^= x >> 13; x = (x * 0xC2B2AE35) & M
    x ^= x >> 16
    return x & 0x7FFFFFFF

args = [a for a in sys.argv[1:]]
exe = None
if '--check' in args:
    i = args.index('--check'); exe = args[i + 1]; del args[i:i + 2]
user = args[0] if args else 'petik'
s = secret(user); p = pin(user, s)
print(f"Username: {user}\nSecret code: {s}\nVerification PIN: {p}")
if exe:
    r = subprocess.run(['xvfb-run', '-a', 'wine', exe], input=f"{user}\n{s}\n{p}\n\n", capture_output=True, text=True, timeout=60)
    print(r.stdout[-400:])
