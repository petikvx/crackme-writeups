#!/usr/bin/env python3
"""Solveur - DonCris' Insane Crackme - The Chaos VM (6954b824).
L'opcode map = Fisher-Yates de 0..255 par System.Random(322420463) (algo legacy
Knuth soustractif) ; les 10 premiers octets melanges -> NOP,PUSH_IMM,POP,ADD,
SUB,XOR,OUT,DUP,SWAP,EXIT. Bytecode = (PUSH c, OUT) par caractere + EXIT.
Usage: InsaneCrackme.exe $(python3 solve.py)
"""
import sys
class NetRandom:
    def __init__(s, seed):
        M = 2147483647
        sa = [0]*56
        subtraction = M if seed == -2147483648 else abs(seed)
        mj = 161803398 - subtraction
        sa[55] = mj; mk = 1
        for i in range(1, 55):
            ii = (21*i) % 55
            sa[ii] = mk; mk = mj - mk
            if mk < 0: mk += M
            mj = sa[ii]
        for _ in range(4):
            for i in range(1, 56):
                sa[i] -= sa[1 + (i+30) % 55]
                if sa[i] < 0: sa[i] += M
        s.sa, s.inext, s.inextp = sa, 0, 21
    def sample(s):
        M = 2147483647
        s.inext = 1 if s.inext + 1 >= 56 else s.inext + 1
        s.inextp = 1 if s.inextp + 1 >= 56 else s.inextp + 1
        r = s.sa[s.inext] - s.sa[s.inextp]
        if r == M: r -= 1
        if r < 0: r += M
        s.sa[s.inext] = r
        return r * (1.0/M)
    def next(s, n): return int(s.sample() * n)
rnd = NetRandom(322420463)
l = list(range(256)); n = len(l)
while n > 1:
    n -= 1; k = rnd.next(n+1); l[k], l[n] = l[n], l[k]
names = "NOP PUSH_IMM POP ADD SUB XOR OUT DUP SWAP EXIT".split()
op = dict(zip(names, l[:10]))
if "-v" in sys.argv: print({k: hex(v) for k, v in op.items()}, file=sys.stderr)
code = []
for c in "SUCCESS_VM_1337": code += [op["PUSH_IMM"], ord(c), op["OUT"]]
code.append(op["EXIT"])
print(",".join("%02X" % b for b in code))
