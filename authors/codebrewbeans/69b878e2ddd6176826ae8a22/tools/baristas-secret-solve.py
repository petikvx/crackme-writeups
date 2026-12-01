#!/usr/bin/env python3
"""Keygen pour "The Barista's Secret" (codebrewbeans) : BREW-AAAAAAAA-BBBBBBBB-CCCCCCCC.
Pas de username. Usage : baristas-secret-solve.py [-q] [--start N] [--check]"""
import argparse, struct, sys, subprocess, shutil
import numpy as np

M = 0xFFFFFFFF
INIT = 0xC0FFEE42
K1 = b"espresso"; K2 = b"arabica"
C_XOR = 0xCAFEBABE ^ struct.unpack("<I", K1[:4])[0] ^ struct.unpack("<I", K1[4:])[0] ^ struct.unpack("<I", K2[:4])[0]

def brew_hash(data):
    h = INIT
    for b in data:
        h ^= (b * 0x9E3779B1) & M
        h = ((h << 13) | (h >> 19)) & M
        h = (h - 0x3F001200) & M
    return h

def find_a(start=0):
    """check3 : brew_hash(LE(a)+LE(b)) & 0xfffff == 0xdecaf avec b = a ^ 0xc0ffee42."""
    step = 1 << 22
    for base in range(start, 1 << 32, step):
        a = np.arange(base, min(base + step, 1 << 32), dtype=np.uint64)
        b = a ^ INIT
        h = np.full(a.shape, INIT, dtype=np.uint64)
        for v in (a, b):
            for i in range(4):
                byte = (v >> np.uint64(8 * i)) & np.uint64(0xFF)
                h ^= (byte * np.uint64(0x9E3779B1)) & np.uint64(M)
                h = ((h << np.uint64(13)) | (h >> np.uint64(19))) & np.uint64(M)
                h = (h - np.uint64(0x3F001200)) & np.uint64(M)
        idx = np.nonzero((h & np.uint64(0xFFFFF)) == 0xDECAF)[0]
        if idx.size:
            return int(a[idx[0]])
    raise SystemExit("aucune solution")

def make_key(start=0):
    a = find_a(start)
    b = a ^ INIT
    assert brew_hash(struct.pack("<II", a, b)) & 0xFFFFF == 0xDECAF
    return "BREW-%08X-%08X-%08X" % (a, b, C_XOR)

def check(key):
    exe = "original/cb_baristas_secret_x64.exe"
    w = shutil.which("wine") or shutil.which("wine64")
    if not w:
        print("wine absent : preuve live impossible", file=sys.stderr); return 2
    r = subprocess.run(["xvfb-run", "-a", w, exe], input=key + "\n\n\n", capture_output=True, text=True, timeout=120)
    print(r.stdout)
    return 0 if "Access granted" in r.stdout else 1

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("-q", action="store_true"); p.add_argument("--start", type=int, default=0)
    p.add_argument("--check", action="store_true")
    o = p.parse_args()
    k = make_key(o.start)
    print(k if o.q else "Key : " + k)
    if o.check: sys.exit(check(k))
