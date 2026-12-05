#!/usr/bin/env python3
"""Keygen pour « meteor_dev's keygen #1 » (Crackme.exe, PE64).

serial = (0x539 + sum((ord(c) ^ 0x2a) * (i + 1)) for i, c in enumerate(user)) mod 2^32
Usage : ./meteor-keygen1-solve.py [-q] [--user petik] [--check Crackme.exe]
"""
import argparse, subprocess, shutil

def serial(user: str) -> int:
    return (0x539 + sum((ord(c) ^ 0x2A) * (i + 1) for i, c in enumerate(user))) & 0xFFFFFFFF

ap = argparse.ArgumentParser()
ap.add_argument("--user", default="petik")
ap.add_argument("-q", action="store_true", help="n'affiche que le serial")
ap.add_argument("--check", metavar="EXE", help="vérifie avec le binaire (wine)")
a = ap.parse_args()
s = serial(a.user)
print(s if a.q else f"user={a.user} serial={s}")
if a.check:
    wine = shutil.which("wine") or shutil.which("wine64") or "/usr/lib/wine/wine64"
    out = subprocess.run(["xvfb-run", "-a", wine, a.check], input=f"{a.user}\n{s}\n\n",
                         capture_output=True, text=True, timeout=60).stdout
    print("OK" if "correct, good job bro!" in out else "KO", "|", [l for l in out.splitlines() if "good job" in l or "bad key" in l])
