#!/usr/bin/env python3
"""Zexty's Extreme key validator — keygen (clé unique, pas de user).

La VM interne reconstruit la clé attendue à partir de 5 tables de 15 octets :
    key[i] = (rotr8(E[i] ^ C[perm[i]], D[i]) - B[i]) & 0xFF
puis affichage XXXXX-XXXXX-XXXXX.

  python3 zexty-solve.py            # imprime la clé
  python3 zexty-solve.py -q         # clé seule
  python3 zexty-solve.py --check    # vérifie contre le binaire d'origine (dotnet, copie en /tmp)
"""
import argparse, os, shutil, subprocess, tempfile, sys

PERM = bytes.fromhex("07010c040a000e0603 0b08020d0509".replace(" ", ""))
B = bytes.fromhex("115d290cc94d36a11d90 08753fde23".replace(" ", ""))
C = bytes.fromhex("de8cc045fe451a1989fd66783aa551")
D = bytes.fromhex("010503070204060305 0107020406 03".replace(" ", ""))
E = bytes.fromhex("a73dc158e2960fb469d3257abc418e")

def rotr8(v, n): return ((v >> n) | (v << (8 - n))) & 0xFF

def keygen():
    k = bytes((rotr8(E[i] ^ C[PERM[i]], D[i]) - B[i]) & 0xFF for i in range(15)).decode()
    return "-".join(k[i:i+5] for i in (0, 5, 10))

def check(key):
    here = os.path.dirname(os.path.abspath(__file__))
    exe = os.path.join(here, "..", "original", "Extreme_key_validator.exe")
    dotnet = shutil.which("dotnet") or os.path.expanduser("~/.dotnet/dotnet")
    with tempfile.TemporaryDirectory() as d:  # ne jamais toucher original/
        shutil.copy(exe, os.path.join(d, "k.exe"))
        open(os.path.join(d, "k.runtimeconfig.json"), "w").write(
            '{"runtimeOptions":{"tfm":"net8.0","framework":{"name":"Microsoft.NETCore.App","version":"8.0.0"}}}')
        out = subprocess.run([dotnet, "k.exe"], cwd=d, input=key + "\n", capture_output=True, text=True, timeout=30).stdout
    return "ACCESS GRANTED" in out

if __name__ == "__main__":
    ap = argparse.ArgumentParser(); ap.add_argument("-q", action="store_true"); ap.add_argument("--check", action="store_true")
    a = ap.parse_args(); k = keygen()
    print(k if a.q else f"Clé : {k}")
    if a.check:
        ok = check(k); bad = check("AAAAA-AAAAA-AAAAA")
        print(f"valide : {ok}  |  AAAAA-AAAAA-AAAAA accepté : {bad}"); sys.exit(0 if ok and not bad else 1)
