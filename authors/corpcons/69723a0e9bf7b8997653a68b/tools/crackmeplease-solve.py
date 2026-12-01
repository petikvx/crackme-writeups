#!/usr/bin/env python3
"""CorpCons CrackMePlease — password = unhex(cryptedkey) XOR SHA-256(.text).hexdigest().

Usage: crackmeplease-solve.py [-q] [--check] [exe]
  -q       n'affiche que le mot de passe
  --check  vérifie aussi que le message de succès se déchiffre (clé = hash correct)
"""
import argparse, hashlib, os, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT = os.path.join(HERE, '..', 'original', 'CrackMePlease.exe')
CRYPTED = '050f5250085550560607'
SUCCESS = ('794111175a4b1f4e11453b414f47505803160e134146404736461716421901434715571c4205'
           '06521556160407192e18535c14575040144547164411495811065e59080b50')


def text_hash(path):
    d = open(path, 'rb').read()
    pe = struct.unpack_from('<I', d, 0x3c)[0]
    nsec, = struct.unpack_from('<H', d, pe + 6)
    opt, = struct.unpack_from('<H', d, pe + 20)
    sec = pe + 24 + opt
    for i in range(nsec):
        o = sec + 40 * i
        if d[o:o + 8].rstrip(b'\0') == b'.text':
            vsize, _, rawsz, raw = struct.unpack_from('<IIII', d, o + 8)
            return hashlib.sha256(d[raw:raw + vsize]).hexdigest().encode()
    sys.exit('section .text introuvable')


def xor(b, k):
    return bytes(c ^ k[i % len(k)] for i, c in enumerate(b))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('exe', nargs='?', default=DEFAULT)
    ap.add_argument('-q', action='store_true')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    key = text_hash(a.exe)
    pw = xor(bytes.fromhex(CRYPTED), key).decode()
    if a.q:
        print(pw)
    else:
        print('SHA-256(.text) =', key.decode())
        print('password       =', pw)
    if a.check:
        msg = bytes(c - 1 for c in xor(bytes.fromhex(SUCCESS), key))
        ok = msg.startswith(b'Hurray')
        print('message succès :', msg.decode(errors='replace'), '[OK]' if ok else '[KO]')
        sys.exit(0 if ok else 1)


main()
