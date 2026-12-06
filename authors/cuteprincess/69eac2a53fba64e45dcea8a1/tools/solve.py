#!/usr/bin/env python3
"""Keygen kernix! (cuteprincess) : password = f(session affichée).
Usage : ./solve.py <session_hex>        -> affiche le mot de passe
        ./solve.py --run ../original/kernix.exe   -> lance via wine et vérifie
"""
import sys, zlib, subprocess, re, os
BASE = 0x140000000
HERE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(HERE, '..', 'original', 'kernix.exe')

def load(exe=EXE):
    import pefile
    pe = pefile.PE(exe)
    g = lambda va, n: pe.get_data(va - BASE, n)
    # digest 16 octets : 32 hex chiffrés à 0x14000e6a0 (fonction 0x140003d40)
    src, out, k, r9 = g(0x14000e6a0, 32), bytearray(), 0xa5, 3
    for i in range(32):
        k = (k ^ r9) & 0xff; r9 += 7
        out.append(((5 + 5*i) ^ (13*i) ^ (4*i) ^ 0xbd ^ src[i]) & 0xff)
    digest = bytes.fromhex(out.decode())
    crc = zlib.crc32(g(0x140003500, 0x200))  # auto-intégrité (0x140002150)
    return digest, crc

rol = lambda v, n: ((v << n) | (v >> (8 - n))) & 0xff

def keygen(session, digest, crc):
    s, k = session.to_bytes(4, 'little'), crc.to_bytes(4, 'little')
    o = [rol(digest[0] ^ s[0] ^ k[0], 3)]
    add = 0x11
    for i in range(1, 16):
        v = rol(s[i & 3] ^ digest[i] ^ k[(3*i) & 3], (i & 1) + 3)
        o.append((v + add) & 0xff); add += 0x11
    return bytes(o).hex().upper()

if __name__ == '__main__':
    if sys.argv[1:2] == ['--run']:
        exe = sys.argv[2] if len(sys.argv) > 2 else EXE
        d, c = load(exe)
        p = subprocess.Popen(['wine', exe], stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                             stderr=subprocess.DEVNULL, env=dict(os.environ, WINEDEBUG='-all'))
        buf = b''
        while b'password>' not in buf:
            ch = p.stdout.read(1)
            if not ch: break
            buf += ch
        sess = int(re.search(rb'session: ([0-9A-Fa-f]{8})', buf).group(1), 16)
        pw = keygen(sess, d, c)
        out, _ = p.communicate(pw.encode() + b'\n', timeout=30)
        print(f'session {sess:08X} -> {pw}'); print(out.decode(errors='replace').strip())
    else:
        d, c = load()
        print(keygen(int(sys.argv[1], 16), d, c))
