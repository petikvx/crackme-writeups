#!/usr/bin/env python3
"""Zextey's NeuroBoost Pro v1.0 : licence PRO (menu 6).

La clé n'est pas liée à un utilisateur : le binaire compare
base64(ASCII(upper(clé))) à la constante base64 "R09MRC1DT1JFLUJTVDQtOTk=".
Pas de nom -> pas de `petik` ici.

  neuroboost-solve.py            # affiche la clé
  neuroboost-solve.py -q         # clé seule
  neuroboost-solve.py --check    # lance original/NeuroBoost.exe (dotnet 8 + shim kernel32)
"""
import argparse, base64, os, re, shutil, subprocess, sys, tempfile

TARGET_B64 = "R09MRC1DT1JFLUJTVDQtOTk="
HERE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(HERE, "..", "original", "NeuroBoost.exe")


def key() -> str:
    return base64.b64decode(TARGET_B64).decode()


def check(k: str) -> bool:
    dotnet = shutil.which("dotnet") or os.path.expanduser("~/.dotnet/dotnet")
    with tempfile.TemporaryDirectory() as d:  # ne jamais toucher à original/
        shutil.copy(EXE, d)
        open(os.path.join(d, "NeuroBoost.runtimeconfig.json"), "w").write(
            '{"runtimeOptions":{"tfm":"net8.0","framework":'
            '{"name":"Microsoft.NETCore.App","version":"8.0.0"}}}')
        subprocess.check_call(["gcc", "-shared", "-fPIC", "-o", os.path.join(d, "kernel32.dll.so"),
                               os.path.join(HERE, "kernel32-shim.c")])
        for n in ("psapi.dll.so", "ntdll.dll.so"):
            shutil.copy(os.path.join(d, "kernel32.dll.so"), os.path.join(d, n))
        out = subprocess.run([dotnet, "NeuroBoost.exe"], cwd=d, input=f"6\n{k}\n7\n", env={**os.environ, "DOTNET_ROOT": os.path.dirname(dotnet)},
                             capture_output=True, text=True, timeout=60).stdout
    out = re.sub(r"\x1b\[[0-9;]*m", "", out)  # le texte est colorié caractère par caractère
    return "LICENSE ACCEPTED" in out


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    k = key()
    print(k if a.q else f"Clé PRO : {k}  (insensible à la casse)")
    if a.check:
        ok, ko = check(k), check("WRONG-KEY-0000-00")
        print(f"bonne clé : {'OK' if ok else 'KO'} ; mauvaise clé rejetée : {'OK' if not ko else 'KO'}")
        sys.exit(0 if ok and not ko else 1)
