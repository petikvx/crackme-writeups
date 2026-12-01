#!/usr/bin/env python3
"""LongWiner123's Hard CME 2 : la clé est reconstruite depuis j/d1.bin, d/d2.bin, k/d3.bin.
Chaque blob : octet i -> b ^= K>>(((i-4)&7)*8); b = ror8(b,3); b ^= K>>((i&7)*8).
Format décodé : u16 LE n (plafonné), puis n octets ; clé = concat(d1, d2, d3).
Usage: longwiner123-solve.py [-q] [--dir DIR_AVEC_j_d_k] [--check Crackme.exe]
(Pas de nom d'utilisateur : la clé est constante.)
"""
import argparse, os, subprocess, sys

KEYS = [0x564D3558AABBCCDD, 0xABCD1234DEADBEEF, 0x9988776655443322]
CAPS = [0x7FE, 0xFFE, 0xBFE]
WINE = "/usr/lib/wine/wine64" if os.path.exists("/usr/lib/wine/wine64") else "wine"
FILES = ["j/d1.bin", "d/d2.bin", "k/d3.bin"]


def dec(blob, k):
    out = bytearray()
    for i, b in enumerate(blob):
        b ^= (k >> (((i - 4) & 7) * 8)) & 0xFF
        b = ((b >> 3) | (b << 5)) & 0xFF
        b ^= (k >> ((i & 7) * 8)) & 0xFF
        out.append(b)
    return bytes(out)


def key(d):
    res = b""
    for f, k, cap in zip(FILES, KEYS, CAPS):
        raw = open(os.path.join(d, f), "rb").read()
        p = dec(raw, k)
        n = min(p[0] | p[1] << 8, cap)
        res += p[2:2 + n]
    return res


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    ap = argparse.ArgumentParser()
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--dir", default=os.path.join(here, "..", "analysis", "extract", "crackme"))
    ap.add_argument("--check")
    a = ap.parse_args()
    k = key(a.dir)
    print(k.decode("latin1") if a.q else f"key = {k!r}")
    if a.check:
        cwd = os.path.dirname(os.path.abspath(a.check))
        r = subprocess.run(["xvfb-run", "-a", WINE, os.path.abspath(a.check)], input=k + b"\n",
                           cwd=cwd, capture_output=True, timeout=300,
                           env={**os.environ, "WINEDEBUG": "-all", "WINEPREFIX": os.path.expanduser("~/.wp-lw2")})
        out = r.stdout.decode("latin1")
        print(out)
        sys.exit(0 if "ACCESS GRANTED" in out else 1)


main()
