#!/usr/bin/env python3
"""relunsec JavyFlag : extrait le flag de flag.wasm (Javy / QuickJS).

Deux sources recoupées :
  1. section custom `javy_source` (source JS compressée en brotli) ;
  2. bytecode QuickJS : suite de `push_i8 <char>` (opcode 0xbe) dans la section data.
Usage : javyflag-solve.py [-q] [--check] [flag.wasm]
"""
import argparse, os, re, subprocess, sys, shutil

HERE = os.path.dirname(os.path.abspath(__file__))
DEF = os.path.join(HERE, '..', 'original', 'flag.wasm')


def leb(d, i):
    r = s = 0
    while True:
        b = d[i]; i += 1
        r |= (b & 0x7f) << s; s += 7
        if not b & 0x80:
            return r, i


def custom_section(d, name):
    i = 8
    while i < len(d):
        sid = d[i]; sz, j = leb(d, i + 1); end = j + sz
        if sid == 0:
            n, k = leb(d, j)
            if d[k:k + n] == name:
                return d[k + n:end]
        i = end
    raise SystemExit('section absente')


def from_source(d):
    import brotli_shim
    src = brotli_shim.decompress(custom_section(d, b'javy_source'))
    return bytes(int(x, 16) for x in re.findall(r'0x([0-9A-Fa-f]{2})', src.decode())), src.decode()


def from_bytecode(d):
    m = re.search(rb'\)((?:\xbe[\x20-\x7e]){8,})&', d)
    return m.group(1)[1::2]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('wasm', nargs='?', default=DEF)
    ap.add_argument('-q', action='store_true')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    d = open(a.wasm, 'rb').read()
    flag_bc = from_bytecode(d)
    flag = flag_bc
    if a.check:
        flag_src, _ = from_source(d)
        assert flag_src == flag_bc, 'source != bytecode'
        print('[ok] source brotli == bytecode QuickJS', file=sys.stderr)
    print(flag.decode() if a.q else 'flag = ' + flag.decode())


if __name__ == '__main__':
    main()
