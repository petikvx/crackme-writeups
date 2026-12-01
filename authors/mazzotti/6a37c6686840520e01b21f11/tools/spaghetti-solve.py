#!/usr/bin/env python3
"""Mazzotti's Spaghetti Keygen — mot de passe : n fois 'P' (8 <= n <= 123).

  spaghetti-solve.py [-q] [-n N] [--check]

--check : copie le binaire d'origine dans un dossier temporaire (original/ n'est
pas exécutable et reste intact), lui envoie la solution sur stdin et vérifie
« Level-up :3 » ; vérifie aussi qu'un autre mot est refusé.
"""
import argparse, os, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "original", "test_test")


def solve(n):
    if not 8 <= n <= 123:
        sys.exit("n doit être dans [8,123] (len > 7 et len <= 0x7b)")
    return "P" * n


def run(word):
    with tempfile.TemporaryDirectory() as d:
        t = os.path.join(d, "t")
        shutil.copy(BIN, t)
        os.chmod(t, 0o755)
        return subprocess.run([t], input=word + "\n", capture_output=True, text=True, timeout=30, cwd=d).stdout.strip()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-q", action="store_true")
    ap.add_argument("-n", type=int, default=8)
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    w = solve(a.n)
    print(w)
    if a.q and not a.check:
        return
    if a.check:
        ok = run(w)
        ko = run("petikpetik")
        print(f"[{w}] -> {ok!r}\n[petikpetik] -> {ko!r}", file=sys.stderr)
        sys.exit(0 if ok == "Level-up :3" and ko != ok else 1)


main()
