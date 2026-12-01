#!/usr/bin/env python3
"""Lacks Level 8 : mot de passe de 6 lettres (mini-VM 18 instructions).
Usage : level8-solve.py [-q] [--check path/level8.exe]"""
import struct, sys, subprocess
dw = [0x2000001,0x7f030012,0x10100,0x3003402,0x2010055,0x560200,0x1002203,
      0x78020003,0xa0300,0x2000401,0xf9030090,0x50100,0x300bc02]
prog = b"".join(struct.pack("<I", d) for d in dw) + struct.pack("<H", 0xc4)
assert len(prog) == 54
# triplets (op, arg, pad) : 1 acc=pw[arg] ; 2 acc^=arg ; 3 ok&=(acc==arg)
pw = [None]*6; cur = None; acc = 0
for i in range(0, 54, 3):
    op, a, _ = prog[i:i+3]
    if op == 1: cur = a; acc = 0
    elif op == 2: acc ^= a
    elif op == 3:
        if pw[cur] is None: pw[cur] = a ^ acc
        else: assert pw[cur] == a ^ acc
pwd = bytes(pw).decode()
SECRET = bytes([0x33,0x1f,0x0a,0x0c,0x17,0x06,0x5f])
def flag(p):
    k = (~sum(b if b < 128 else b-256 for b in p.encode())) & 0xff
    return bytes(c ^ k for c in SECRET).decode("latin1")
if "-q" in sys.argv: print(pwd)
else: print("password =", pwd, "| flag =", flag(pwd))
if "--check" in sys.argv:
    exe = sys.argv[sys.argv.index("--check")+1]
    r = subprocess.run(["wine", exe], input=pwd+"\n\n", capture_output=True, text=True, timeout=60)
    print(r.stdout)
