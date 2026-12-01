#!/usr/bin/env python3
"""Solveur Desync "Very hard crack me" (CrackMes_protected.exe, loader NSH3).
Pas d'utilisateur : le mot de passe est constant. --check déballe l'exe d'origine,
restaure IL+chaînes et en extrait le littéral comparé (aucune exécution du binaire).
Usage: desync-solve.py [-q] [--check [exe]]"""
import argparse, importlib.util, os, re, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(HERE, '..', 'original', 'CrackMes_protected.exe')
PASSWORD = 'crackedatfortnite'

def extract(exe):
    spec = importlib.util.spec_from_file_location('u', os.path.join(HERE, 'desync-unpack.py'))
    u = importlib.util.module_from_spec(spec); spec.loader.exec_module(u)
    asm, il, so = u.unpack(exe)
    full = u.restore(asm, il, so)
    # #US heap : littéraux UTF-16 ; on prend celui juste avant "Correct, ..."
    lits = [m.decode('utf-16le') for m in re.findall(rb'(?:[\x20-\x7e]\x00){4,}', full)]
    raw = [m.decode('utf-16le') for m in re.findall(rb'(?:[\x20-\x7e]\x00){4,}', asm)]
    return lits, raw

if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('-q', action='store_true')
    ap.add_argument('--check', nargs='?', const=EXE)
    a = ap.parse_args()
    if a.check:
        lits, raw = extract(a.check)
        ok = PASSWORD in lits and PASSWORD not in raw
        print('littéral restauré :', PASSWORD in lits, '| absent du PE déballé brut :', PASSWORD not in raw, file=sys.stderr)
        sys.exit(0 if ok else 1)
    print(PASSWORD if a.q else f'Password : {PASSWORD}')
