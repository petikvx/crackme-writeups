#!/usr/bin/env python3
"""Lacks Level 5 — keygen. Part1 multiple de 17, Part2 = (Part1 ^ 0x1337) + 0x2a.
Le flag = bytes de la table XOR (Part2 & 0xff) ; "Victory!" quand l'octet bas vaut 0xBD."""
import argparse, subprocess, sys
TABLE = bytes.fromhex("ebd4dec9d2cfc49c")

def flag(b): return bytes(c ^ (b & 0xff) for c in TABLE)

def solve(start=17):
    a = start
    while True:
        b = ((a ^ 0x1337) + 0x2a) & 0xffffffff
        if a % 17 == 0 and flag(b) == b"Victory!":
            return a, b
        a += 17

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("-q", action="store_true")
    p.add_argument("--check", metavar="EXE", help="lance l'exe sous wine64 et vérifie")
    n = p.parse_args()
    a, b = solve()
    if n.q: print(a, b)
    else: print(f"Part1 = {a}\nPart2 = {b}\nFlag  = {flag(b).decode()}")
    if n.check:
        r = subprocess.run(["xvfb-run", "-a", "/usr/lib/wine/wine64", n.check],
                           input=f"{a}\n{b}\n\n".encode(), capture_output=True, timeout=60)
        out = r.stdout.decode(errors="replace"); print(out)
        sys.exit(0 if "LICENSE VALIDATED" in out else 1)
