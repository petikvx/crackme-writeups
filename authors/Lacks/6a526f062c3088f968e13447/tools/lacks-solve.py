#!/usr/bin/env python3
"""UltimateRealBoss (Lacks) — solveur / keygen.

Entrée du crackme : un nom (chaîne) puis 152 entiers unsigned 32 bits.
  a[0] = 31 * sum(signed char du nom)
  a[i] = ((i + 0x1337) ^ a[i-1]) + 123*i      (i = 1..151, mod 2^32)

Usage : lacks-solve.py [--user petik] [-q] [--check]
  --check : émule la vraie fonction de validation (0x140001d50) de
            original/UltimateRealBoss.exe sous Unicorn.
"""
import argparse, os, struct, sys

N = 0x98
M = 0xFFFFFFFF

def gen(user):
    s = sum(b - 256 if b > 127 else b for b in user.encode("latin-1"))
    a = [(31 * s) & M]
    for i in range(1, N):
        a.append((((i + 0x1337) ^ a[i - 1]) + 123 * i) & M)
    return a

def check(user, arr, exe):
    from unicorn import Uc, UC_ARCH_X86, UC_MODE_64, UC_HOOK_CODE
    from unicorn.x86_const import UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_RSP, UC_X86_REG_RIP, UC_X86_REG_RAX
    d = open(exe, "rb").read()
    base = 0x140000000
    uc = Uc(UC_ARCH_X86, UC_MODE_64)
    uc.mem_map(base, 0x10000)
    uc.mem_write(base, d[:0x400])
    for va, off, sz in ((0x1000, 0x400, 0x4200), (0x6000, 0x4600, 0x2200), (0x9000, 0x6800, 0x200)):
        uc.mem_write(base + va, d[off:off + sz])
    heap, stack = 0x200000, 0x300000
    uc.mem_map(heap, 0x10000); uc.mem_map(stack, 0x10000)
    u = user.encode("latin-1")
    assert len(u) <= 15
    # std::string SSO : buf[16], size, capacity=15
    uc.mem_write(heap, u.ljust(16, b"\0") + struct.pack("<QQ", len(u), 15))
    vec = heap + 0x1000
    uc.mem_write(vec + 0x100, struct.pack("<%dI" % len(arr), *arr))
    uc.mem_write(vec, struct.pack("<QQQ", vec + 0x100, vec + 0x100 + 4 * len(arr), 0))
    uc.mem_write(stack + 0xff00, struct.pack("<Q", 0xdead0000))
    uc.reg_write(UC_X86_REG_RSP, stack + 0xff00)
    uc.reg_write(UC_X86_REG_RCX, heap); uc.reg_write(UC_X86_REG_RDX, vec)
    uc.emu_start(0x140001d50, 0xdead0000)
    return uc.reg_read(UC_X86_REG_RAX) & 1

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--user", default="petik")
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--exe", default=os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "original", "UltimateRealBoss.exe"))
    a = ap.parse_args()
    arr = gen(a.user)
    if a.check:
        ok = check(a.user, arr, a.exe)
        bad = list(arr); bad[77] ^= 1
        ko = check(a.user, bad, a.exe)
        print("check(valide)=%d  check(a[77]^1)=%d" % (ok, ko), file=sys.stderr)
        sys.exit(0 if ok == 1 and ko == 0 else 1)
    if not a.q:
        print("Nom :", a.user)
    print("\n".join(map(str, arr)))

main()
