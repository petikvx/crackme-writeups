#!/usr/bin/env python3
"""QPER's LvL 1 : main compare l'entier lu (cin >> int) à 0x70d5a3."""
import subprocess, sys, pathlib
PASSWORD = 0x70d5a3  # 7394723 (aussi renvoyé par p4ssch3ck())
print(PASSWORD)
if "--check" in sys.argv:
    b = pathlib.Path(__file__).resolve().parent.parent / "original" / "Easy_Crackme"
    out = subprocess.run([str(b)], input=f"{PASSWORD}\n", capture_output=True, text=True).stdout
    print(out.strip()); sys.exit(0 if "Access granted" in out else 1)
