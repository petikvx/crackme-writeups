#!/usr/bin/env python3
"""Solveur whekkees simple crackme : le mot de passe est l'immediate u64 LE 0x7365656b6b656877.

Usage : whekkees-solve.py [-q] [--check BINAIRE]
"""
import argparse, struct, subprocess, sys

IMM = 0x7365656b6b656877  # movabs rdx, ... @ 0x15a97
PASSWORD = struct.pack("<Q", IMM).decode()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-q", action="store_true", help="n'affiche que le mot de passe")
    ap.add_argument("--check", metavar="BIN", help="lance le binaire et vérifie la sortie")
    a = ap.parse_args()
    if a.q:
        print(PASSWORD)
    else:
        print(f"password = {PASSWORD}")
    if a.check:
        out = subprocess.run([a.check], input=PASSWORD + "\n", capture_output=True, text=True, timeout=10).stdout
        bad = subprocess.run([a.check], input="petik\n", capture_output=True, text=True, timeout=10).stdout
        print("OK :", repr(out)); print("KO :", repr(bad))
        sys.exit(0 if out != bad and "denied" not in out else 1)


if __name__ == "__main__":
    main()
