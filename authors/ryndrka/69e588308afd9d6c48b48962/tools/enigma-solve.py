#!/usr/bin/env python3
"""Keygen pour ryndrka's Enigma CrackMe v1.0 (name -> XXXX-XXXX-XXXX-XXXX).

    h  = FNV-1a(name) avec h ^= h>>16 après chaque octet
    w0 = mix(h)            & 0xffff
    w1 = mix(h ^ 0xa5a5a5a5) & 0xffff
    w2 = mix(h ^ w0)       & 0xffff
    w3 = w0 ^ w1 ^ w2
    mix(x) = x^=x>>13; x*=0x5bd1e995; x^=x>>15; x*=0x27d4eb2d; x^=x>>11

Usage : enigma-solve.py [--name petik] [-q] [--check ELF]
"""
import argparse, subprocess, sys

M = 0xFFFFFFFF


def derive_key(name: bytes) -> int:
    h = 0x811C9DC5
    for c in name:
        h = ((h ^ c) * 0x01000193) & M
        h ^= h >> 16
    return h


def mix(x: int) -> int:
    x ^= x >> 13
    x = x * 0x5BD1E995 & M
    x ^= x >> 15
    x = x * 0x27D4EB2D & M
    x ^= x >> 11
    return x


def serial(name: str) -> str:
    h = derive_key(name.encode())
    w0 = mix(h) & 0xFFFF
    w1 = mix(h ^ 0xA5A5A5A5) & 0xFFFF
    w2 = mix(h ^ w0) & 0xFFFF
    w3 = w0 ^ w1 ^ w2
    return "-".join(f"{w:04X}" for w in (w0, w1, w2, w3))


def check(elf: str, name: str, ser: str) -> bool:
    out = subprocess.run([elf], input=f"{name}\n{ser}\n", capture_output=True, text=True, timeout=10).stdout
    print(out.strip().splitlines()[-1] if out.strip() else "(pas de sortie)")
    return "FAILED" not in out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--name", default="petik")
    ap.add_argument("-q", action="store_true", help="n'affiche que le serial")
    ap.add_argument("--check", metavar="ELF", help="vérifie contre enigma_crackme_linux")
    a = ap.parse_args()
    if len(a.name) < 3:
        sys.exit("nom trop court (min 3 caractères)")
    s = serial(a.name)
    print(s if a.q else f"name={a.name}  serial={s}")
    if a.check:
        sys.exit(0 if check(a.check, a.name, s) else 1)


if __name__ == "__main__":
    main()
