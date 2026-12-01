#!/usr/bin/env python3
"""Keygen Nebula (Moonlight) : clé XXXX-XXXX-XXXX (14 car.). Usage: nebula-solve.py [--check KEY] [-q]"""
import sys, random, string
AL = string.ascii_uppercase + string.digits
def f(c, i):                      # fonction 0x140001540
    c = c - 256 if c > 127 else c
    e = ((3*i + 0x5a) ^ c) & 0xffffffff
    s = e - (1 << 32) if e & 0x80000000 else e
    a = ((2*e) | (s >> 7)) & 0xffffffff
    return ((a + 8*i - i) & 0xffffffff) & 0xff
def check(k):                     # 0x140001560
    b = k.encode()
    if len(b) != 14 or b[4] != 45 or b[9] != 45: return False
    if sum(f(b[i], i) for i in range(14) if b[i] != 45) != 0x539: return False
    if (b[0] ^ b[5]) & 0xff != 0x11: return False
    if b[2] + b[7] != 0x9c: return False
    return 2*b[10] == b[1] + 0x28
def gen(seed=0):
    """DP sur la somme (cible 0x539) ; groupes couplés (0,5) (2,7) (1,10) + 6 positions libres."""
    P = [c for c in range(0x21, 0x7f) if c != 45]
    groups = [((0,5), [(a,b) for a in P for b in P if a ^ b == 0x11]),
              ((2,7), [(a,b) for a in P for b in P if a + b == 0x9c]),
              ((1,10), [(a,b) for a in P for b in P if 2*b == a + 0x28])]
    groups += [((i,), [(c,) for c in AL.encode()]) for i in (3,6,8,11,12,13)]
    reach = [{0: None}]
    for pos, opts in groups:
        nxt = {}
        for s0 in reach[-1]:
            for o in opts:
                t = s0 + sum(f(c, p) for c, p in zip(o, pos))
                if t <= 0x539 and t not in nxt: nxt[t] = (s0, o)
        reach.append(nxt)
    if 0x539 not in reach[-1]: return None
    k = [45]*14; t = 0x539
    for g in range(len(groups), 0, -1):
        t0, o = reach[g][t]
        for c, p in zip(o, groups[g-1][0]): k[p] = c
        t = t0
    return bytes(k).decode()
if __name__ == "__main__":
    if "--check" in sys.argv:
        k = sys.argv[sys.argv.index("--check")+1]; print(check(k)); sys.exit(0 if check(k) else 1)
    k = gen()
    print(k if "-q" in sys.argv else "Clé : " + k)
