#!/usr/bin/env python3
"""FTSyxcal Basic CrackMe C# — credentials fixes (pas de calcul : le VM compare deux littéraux).

Le username n'est pas libre : le binaire attend exactement 'FTSyxcals basic crack meeee'
(l'exemple `petik` est refusé, voir README).

  ftsyxcal-solve.py            # affiche user / serial
  ftsyxcal-solve.py -q         # serial seul
  ftsyxcal-solve.py --check    # lance le crackme d'origine (dotnet) avec ces valeurs
  ftsyxcal-solve.py --check --user petik   # cas KO
"""
import argparse, os, subprocess, sys, tempfile, zipfile

USER = "FTSyxcals basic crack meeee"
SERIAL = "ZnRzeXhjYWxzYmFzaWNjcmFja21"  # ressemble à du base64 de 'ftsyxcalsbasiccrackm', mais comparé tel quel

HERE = os.path.dirname(os.path.abspath(__file__))
ZIP = os.path.join(HERE, "..", "original", "FTSyxcals_Basic_CrackMe_C_Version.zip")


def check(user, serial):
    with tempfile.TemporaryDirectory() as d:
        with zipfile.ZipFile(ZIP) as z:
            z.extractall(d, pwd=b"crackmes.one")
        r = subprocess.run(["dotnet", os.path.join(d, "FTSyxcalBasicCrackMe.dll")],
                           input=f"{user}\n{serial}\n", capture_output=True, text=True, timeout=60)
    ok = "SUCCESS" in r.stdout and "DENIED" not in r.stdout
    print(r.stdout)
    return ok


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--user", default=USER)
    ap.add_argument("--serial", default=SERIAL)
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    if a.check:
        ok = check(a.user, a.serial)
        print("OK" if ok else "KO")
        sys.exit(0 if ok else 1)
    print(a.serial if a.q else f"user   = {USER}\nserial = {SERIAL}")


main()
