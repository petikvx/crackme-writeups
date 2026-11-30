#!/usr/bin/env python3
"""Solveur ShouldBeNormal (ALittlePatate) : password de 11 caractères.

Prédicat (mini-VM) : strlen(pw) == 11 et hash32(pw) == 0x7c7652d1 avec
    h = 0xc001d00d
    pour chaque octet c : h = rol32((c ^ h) * 0x045d9f3b, 7) + 0x01234567

Chaque étape est inversible : meet-in-the-middle sur a-z (5 en avant, 1 au
milieu, 5 en arrière), résultat déterministe.

Usage :
    shouldbenormal-solve.py            # affiche un password
    shouldbenormal-solve.py -q         # password seul
    shouldbenormal-solve.py --check PW # vérifie PW (longueur + hash)
"""
import argparse, itertools, string, sys

M = 0xFFFFFFFF
K = 0x045D9F3B
ADD = 0x01234567
H0 = 0xC001D00D
TARGET = 0x7C7652D1
LENGTH = 11
KINV = pow(K, -1, 1 << 32)


def rol(x, n): return ((x << n) | (x >> (32 - n))) & M
def ror(x, n): return rol(x, 32 - n)


def step(h, c): return (rol(((c ^ h) * K) & M, 7) + ADD) & M


def hash32(pw: bytes, h=H0):
    for c in pw:
        h = step(h, c)
    return h


def _fwd(states, letters):
    """Un caractère en avant sur tout le tableau (index = ancien*26 + lettre)."""
    import numpy as np
    out = np.empty((len(states), len(letters)), dtype=np.uint32)
    for j, c in enumerate(letters):
        x = (states ^ np.uint32(c)) * np.uint32(K)               # wrap mod 2^32
        out[:, j] = ((x << np.uint32(7)) | (x >> np.uint32(25))) + np.uint32(ADD)
    return out.reshape(-1)


def _bwd(states, letters):
    """Un caractère en arrière : H_{i-1} = (ror(H_i - ADD, 7) * K^-1) ^ c."""
    import numpy as np
    y = states - np.uint32(ADD)
    y = ((y >> np.uint32(7)) | (y << np.uint32(25))) * np.uint32(KINV)
    out = np.empty((len(states), len(letters)), dtype=np.uint32)
    for j, c in enumerate(letters):
        out[:, j] = y ^ np.uint32(c)
    return out.reshape(-1)


def _decode(idx, n, letters):
    s = []
    for _ in range(n):
        idx, r = divmod(idx, len(letters))
        s.append(chr(letters[r]))
    return ''.join(reversed(s))


def solve() -> str:
    """Meet-in-the-middle a-z : 5 caractères en avant, 1 au milieu, 5 en arrière
    (le dernier octet ne suffit pas : il faut annuler 24 bits de poids fort)."""
    import numpy as np
    L = list(string.ascii_lowercase.encode())
    F = np.array([H0], dtype=np.uint32)
    for _ in range(5):
        F = _fwd(F, L)                      # H_5 pour chaque préfixe de 5 lettres
    B = np.array([TARGET], dtype=np.uint32)
    for _ in range(5):
        B = _bwd(B, L)                      # H_6 pour chaque suffixe (ordre inversé)
    order = np.argsort(B, kind='stable'); Bs = B[order]
    for c5 in L:
        S = _fwd(F, [c5])
        pos = np.searchsorted(Bs, S)
        pos[pos == len(Bs)] = 0
        hit = np.nonzero(Bs[pos] == S)[0]
        if len(hit):
            i = int(hit[0]); j = int(order[pos[i]])
            pre = _decode(i, 5, L)
            suf = _decode(j, 5, L)[::-1]    # indices construits du dernier au premier
            pw = pre + chr(c5) + suf
            if check(pw):
                return pw
    raise SystemExit('aucune solution')


def check(pw: str) -> bool:
    b = pw.encode()
    return len(b) == LENGTH and hash32(b) == TARGET


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('-q', action='store_true')
    ap.add_argument('--check', metavar='PW')
    a = ap.parse_args()
    if a.check is not None:
        ok = check(a.check)
        print('OK' if ok else 'KO'); sys.exit(0 if ok else 1)
    pw = solve()
    assert check(pw)
    print(pw if a.q else f'password = {pw}\nhash32 = {hash32(pw.encode()):#x}')
