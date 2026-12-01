#!/usr/bin/env python3
"""Lacks Level 9 : mot de passe de 8 lettres (pas de nom d'utilisateur).

Usage : level9-solve.py [-q] [--check]
"""
import argparse, struct

M = 0xFFFFFFFF
C1, C2, K = 0x656D4278, 0x22F8D52C, 0x1337
ENC = bytes.fromhex("bc8d9f9fcdcdcdcd")  # vecteur chiffré (0x140006218)


def check(pw: bytes) -> bool:
    if len(pw) != 8:
        return False
    a, b = struct.unpack("<II", pw)
    s = (a + b) & M
    d = b ^ s
    c = ((d + K) & M) ^ s
    return c == C1 and (d + c) & M == C2


def solve() -> bytes:
    d = (C2 - C1) & M          # d + c = C2, c = C1
    s = C1 ^ ((d + K) & M)     # c = (d+K)^s
    b = d ^ s
    a = (s - b) & M
    return struct.pack("<II", a, b)


def flag(pw: bytes) -> bytes:
    k = (~sum(x if x < 128 else x - 256 for x in pw)) & 0xFF
    return bytes(x ^ k for x in ENC)


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", action="store_true")
    o = ap.parse_args()
    pw = solve()
    if o.check:
        assert check(pw), "prédicat KO"
        assert not check(b"lrysXume")
    print(pw.decode() if o.q else f"password = {pw.decode()}  (flag déchiffré : {flag(pw)!r})")
