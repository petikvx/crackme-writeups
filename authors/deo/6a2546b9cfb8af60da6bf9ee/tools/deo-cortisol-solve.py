#!/usr/bin/env python3
"""deo - Low cortisol crack me : extrait le stage 1 (RC4) puis la mini-VM,
inverse le prédicat et affiche user / PIN / serial.
Le prédicat est fixe (pas de keygen par utilisateur : `petik` n'est pas accepté).

  python3 deo-cortisol-solve.py [exe] [-q] [--check]
--check : exécute le shellcode extrait de l'exe (Linux x86-64, gcc requis) avec la solution.
"""
import argparse, os, struct, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
DEF = os.path.join(HERE, '..', 'original', 'crackme5.exe')
M = (1 << 64) - 1
NAMES = ['halt','ld8','xor','addi','add','mul','shr','mov','st8','movi32','and','rol','ror','ld64','or','movi64']


def rol(v, n): n %= 64; return ((v << n) | (v >> (64 - n))) & M if n else v
def ror(v, n): return rol(v, 64 - n % 64)


def stage2(exe):
    d = open(exe, 'rb').read()
    b = d[0x3000:0x3000 + 0xe00]          # .data (VA 0x140005000)
    key = b[0x28a:0x29e]                  # "centralCEE_33x000333"
    S = list(range(256)); j = 0
    for i in range(256):
        j = (j + S[i] + key[i % 20]) & 255; S[i], S[j] = S[j], S[i]
    i = j = 0; out = bytearray(b[0x29e:0x29e + 0xa8d])
    for n in range(len(out)):
        i = (i + 1) & 255; j = (j + S[i]) & 255; S[i], S[j] = S[j], S[i]
        out[n] ^= S[(S[i] + S[j]) & 255]
    return bytes(out), key


def decode(bc):
    i = 0; ops = []
    while i < len(bc):
        op = bc[i] ^ 0x99; i += 1; n = NAMES[op]
        if op == 0: ops.append((n,)); break
        if op in (1, 13, 8):
            ops.append((n, bc[i] ^ 0xae, struct.unpack_from('<H', bc, i + 1)[0] ^ 0x9999)); i += 3
        elif op in (2, 4, 5, 7, 10, 14):
            ops.append((n, bc[i] ^ 0xae, bc[i + 1] ^ 0xae)); i += 2
        elif op in (3, 9):
            ops.append((n, bc[i] ^ 0xae, struct.unpack_from('<I', bc, i + 1)[0] ^ 0x99999999)); i += 5
        elif op in (6, 11, 12):
            ops.append((n, bc[i] ^ 0xae, bc[i + 1] ^ 0x99)); i += 2
        else:
            ops.append((n, bc[i] ^ 0xae, struct.unpack_from('<Q', bc, i + 1)[0] ^ (0x99 * 0x0101010101010101))); i += 9
    return ops


def solve(exe):
    st2, _ = stage2(exe)
    ops = decode(st2[0x140005966 - 0x14000529e:])
    r51 = []; cur = 0
    for o in ops:
        if o[0] in ('movi64', 'movi32') and o[1] == 51: cur = o[2]
        r51.append(cur)
    live = {55, 54, 53, 52}; C = {}
    for o in ops:
        if o[0] == 'movi64' and o[1] == 49: pend = o[2]
        if o[0] == 'mov' and o[1] == 50: src = o[2]
        if o[0] == 'add' and (o[1], o[2]) == (50, 49): C[src] = (-pend) & M   # x + c == 0
    s = dict(C)
    for k in range(65, -1, -1):          # ops 0..65 = transformations des 4 regs
        o = ops[k]
        if len(o) < 2 or o[1] not in live: continue
        n, d = o[0], o[1]
        if n in ('xor', 'add'):
            v = r51[k] if o[2] == 51 else s[o[2]]
            s[d] = s[d] ^ v if n == 'xor' else (s[d] - v) & M
        elif n == 'mul': s[d] = s[d] * pow(r51[k], -1, 1 << 64) & M
        elif n == 'rol': s[d] = ror(s[d], o[2])
        elif n == 'ror': s[d] = rol(s[d], o[2])
    b = lambda r: s[r].to_bytes(8, 'little').rstrip(b'\0').decode()
    return b(55), b(54), b(53) + b(52)


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('exe', nargs='?', default=DEF)
    ap.add_argument('-q', action='store_true'); ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    u, p, ser = solve(a.exe)
    if a.q: print(u, p, ser)
    else: print(f'Username: {u}\nPIN:      {p}\nSerial:   {ser}')
    if a.check:
        with tempfile.TemporaryDirectory() as t:
            h = os.path.join(t, 'h')
            subprocess.check_call(['gcc', '-w', '-o', h, os.path.join(HERE, 'deo-cortisol-harness.c')])
            r = subprocess.run([h, a.exe, u, p, ser], capture_output=True, text=True).stdout.strip()
            bad = subprocess.run([h, a.exe, 'petik', p, ser], capture_output=True, text=True).stdout.strip()
        print('OK  :', r); print('KO  :', bad)
        sys.exit(0 if r.startswith('[FLAG{') else 1)

main()
