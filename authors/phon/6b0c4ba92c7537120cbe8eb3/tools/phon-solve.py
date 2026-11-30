#!/usr/bin/env python3
"""Phon's CrackMe : récupère le mot de passe (8-25 chiffres) depuis data.jkp.

Le mot de passe est aléatoire, généré au 1er lancement et stocké dans data.jkp
(à côté de l'exe) : PBKDF2(SHA256(exe), salt) -> ChaCha20-Poly1305 puis AES-GCM.
Usage : phon-solve.py [-q] [--exe original/CrackMe.exe] [--jkp data.jkp]
"""
import argparse, hashlib, sys
from cryptography.hazmat.primitives.ciphers.aead import AESGCM, ChaCha20Poly1305

def solve(exe: bytes, blob: bytes) -> str:
    if len(blob) < 73:
        raise ValueError("data.jkp trop court")
    salt, nc, tc, na, ta, ct = (blob[:16], blob[16:28], blob[28:44],
                                blob[44:56], blob[56:72], blob[72:])
    k = hashlib.pbkdf2_hmac("sha256", hashlib.sha256(exe).digest(), salt, 100000, 64)
    inner = ChaCha20Poly1305(k[:32]).decrypt(nc, ct + tc, None)
    return AESGCM(k[32:]).decrypt(na, inner + ta, None).decode("ascii")

if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--exe", default="original/CrackMe.exe")
    ap.add_argument("--jkp", default="data.jkp")
    ap.add_argument("-q", action="store_true")
    a = ap.parse_args()
    pw = solve(open(a.exe, "rb").read(), open(a.jkp, "rb").read())
    print(pw if a.q else f"password = {pw}")
