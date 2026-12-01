#!/usr/bin/env python3
"""Solveur karity-crackme-F.exe : réseau « neuronal » 5 rounds mod 256.
Lit les tables dans le PE, inverse chaque round, résout le système linéaire mod 256."""
import argparse, os, struct, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(HERE, "..", "original", "karity-crackme-F.exe")
BASE, RDATA_VA, RDATA_OFF = 0x140000000, 0x14000A000, 0x7E00
data = open(EXE, "rb").read()

def off(va):  # VA -> offset fichier (.rdata)
    return va - RDATA_VA + RDATA_OFF
def q(va, n):
    return list(struct.unpack_from("<%dq" % n, data, off(va)))
def ptrs(va):
    return [x for x in q(va, 5)]

BIAS2, WT2, BIAS1, WT1 = (ptrs(v) for v in (0x14000A280, 0x14000A2C0, 0x14000A300, 0x14000A340))
TARGET = q(0x14000A180, 30)

def forward(x):
    for r in range(5):
        y = [(q(BIAS1[r], 30)[i] + sum(a * b for a, b in zip(q(WT1[r] + 240 * i, 30), x))) % 256 for i in range(30)]
        z = []
        for i in range(15):
            a = q(BIAS2[r], 15)[i] + sum(p * s for p, s in zip(q(WT2[r] + 120 * i, 15), y[:15]))
            z.append((max(a, 0) + y[15 + i]) % 256)
        x = z + y[:15]
    return x

def solve_mod256(A, b):
    n = len(A)
    M = [[v % 256 for v in A[i]] + [b[i] % 256] for i in range(n)]
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] & 1), None)
        if p is None:
            raise ValueError("pivot non inversible mod 256, colonne %d" % c)
        M[c], M[p] = M[p], M[c]
        inv = pow(M[c][c], -1, 256)
        M[c] = [v * inv % 256 for v in M[c]]
        for r in range(n):
            if r != c and M[r][c]:
                f = M[r][c]
                M[r] = [(v - f * w) % 256 for v, w in zip(M[r], M[c])]
    return [M[i][n] for i in range(n)]

def invert(x):
    for r in reversed(range(5)):
        z, y0 = x[:15], x[15:]
        y1 = []
        for i in range(15):
            a = q(BIAS2[r], 15)[i] + sum(p * s for p, s in zip(q(WT2[r] + 120 * i, 15), y0))
            y1.append((z[i] - max(a, 0)) % 256)
        y = y0 + y1
        A = [q(WT1[r] + 240 * i, 30) for i in range(30)]
        b = [y[i] - q(BIAS1[r], 30)[i] for i in range(30)]
        x = solve_mod256(A, b)
    return x

if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", action="store_true", help="lance le binaire (wine) avec le serial")
    a = ap.parse_args()
    x = invert(TARGET)
    assert forward(x) == TARGET
    s = bytes(x)
    if not a.q:
        print("octets:", list(x))
    print(s.decode("latin1"))
    if a.check:
        print(subprocess.run(["xvfb-run", "-a", "/usr/lib/wine/wine64", EXE], input=s + b"\n", capture_output=True).stdout.decode(errors="replace"))
