#!/usr/bin/env python3
"""Keygen crckme.exe (kendinikaybet) : username (<=16) -> pass.
Usage: crckme-solve.py [-q] [--check] [user]"""
import struct, subprocess, sys, os, shutil

KEY = struct.pack('<QQ', 0x581a584559525200, 0x201b084c5f7f3206)[::-1]  # cookie_security : buffer inverse
FLAG = struct.pack('<QQI', 0x64616e6765722000, 0x6172652074686520, 0x596f7520)[::-1].rstrip(b'\0')

def keygen(user: str) -> str:
    u = user.encode()[:16] + b'\0'               # xor() : index i % (strlen+1) -> inclut le NUL
    out = bytes(KEY[i] ^ u[i % len(u)] for i in range(16))
    out = out.split(b'\0')[0]                     # myEncode utilise strlen()
    r = ''
    for c in out:
        if c & 1: r += 'K'
        elif c % 3: r += 'b'
        elif c & 3: r += 'f'
        else: r += 'V'
    return r

def check(user, pw):
    exe = os.path.join(os.path.dirname(__file__), '..', 'original', 'crckme.exe')
    p = subprocess.run(['xvfb-run', '-a', shutil.which('wine64') or '/usr/lib/wine/wine64', exe], input=f'{user}\n{pw}\n'.encode(),
                       capture_output=True, timeout=30)
    return FLAG.decode() in p.stdout.decode(errors='replace')

if __name__ == '__main__':
    a = [x for x in sys.argv[1:] if not x.startswith('-')]
    user = a[0] if a else 'petik'
    pw = keygen(user)
    print(pw if '-q' in sys.argv else f'user={user} pass={pw}')
    if '--check' in sys.argv:
        ok = check(user, pw); print('OK' if ok else 'KO'); sys.exit(not ok)
