#!/usr/bin/env python3
"""Solveur "S90x123's hard crack me" : mot de passe de 20 caractères.

Le prédicat (0x1400b8fcd..0x1400b9018) est une équation 32 bits sur deux hash
chaînés ; il y a donc une infinité de solutions. On fixe la 1re moitié (défaut
`petikpetik`), on inverse l'équation finale pour obtenir le hash cible de la
2e moitié, puis bf2.c (gcc, a-z) cherche 10 caractères qui le produisent.

  python3 -I s90x123-solve.py            # affiche le mot de passe
  python3 -I s90x123-solve.py -q         # mot de passe seul
  python3 -I s90x123-solve.py --check P  # rejoue le code ORIGINAL du PE (unicorn)
"""
import argparse, os, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(HERE, "..", "original", "crackme.exe")
M = 0xFFFFFFFF
T_FINAL = 0x60FAF8E6


def rol(x, n): return ((x << n) | (x >> (32 - n))) & M


def H(s, a, b, seed):
    """Réimplémentation de la fonction 0x140001540."""
    h = seed
    for i in range(a, b):
        t = ((((h << 6) + (h >> 2) - 0x61C88647 + s[i]) & M) ^ h)
        t = (rol(t, i % 13 + 1) * 0x85EBCA6B) & M
        h = t ^ (t >> 15)
    return h


def final(h1, h2):
    return (((h1 >> 3) ^ ((h2 << 5) & M)) + (h2 ^ 0xBB8DAA74)) & M


def pred(pw: bytes) -> bool:
    if len(pw) != 20:
        return False
    h1 = H(pw, 0, 10, 0x1505)
    return final(h1, H(pw, 10, 20, h1 ^ 0xC001D00D)) == T_FINAL


def invert_h2(h1):
    """Résout final(h1,h2)==T bit à bit (les bits hauts n'influencent pas les bas)."""
    sols = [0]
    for b in range(32):
        m = (1 << (b + 1)) - 1
        sols = [y for x in sols for y in (x, x | 1 << b)
                if final(h1, y) & m == T_FINAL & m]
    return sols


def solve(first: bytes) -> bytes:
    h1 = H(first + b"x" * 10, 0, 10, 0x1505)
    seed = h1 ^ 0xC001D00D
    exe = os.path.join(tempfile.mkdtemp(), "bf2")
    subprocess.check_call(["gcc", "-O3", "-fopenmp", "-o", exe, os.path.join(HERE, "bf2.c")])
    for t in invert_h2(h1):
        out = subprocess.run([exe, f"{seed:x}", f"{t:x}"], capture_output=True, text=True).stdout.split()
        if out:
            return first + out[0].encode()
    raise SystemExit("pas de solution pour cette 1re moitié")


def check_binary(pw: bytes) -> bool:
    """Exécute le vrai code du PE (0x1400b8fcd..0x1400b9018) sous unicorn.

    Le std::string d'entrée est simulé à [rsp+0x30] (ptr) / [rsp+0x38] (len=0x14) ;
    succès = on atteint 0x1400b9021, échec = 0x1400b9040.
    """
    import struct
    from unicorn import Uc, UC_ARCH_X86, UC_MODE_64
    from unicorn.x86_const import UC_X86_REG_RSP, UC_X86_REG_R14
    d = open(EXE, "rb").read()
    pe = struct.unpack_from("<I", d, 0x3C)[0]
    nsec, optsz = struct.unpack_from("<H", d, pe + 6)[0], struct.unpack_from("<H", d, pe + 20)[0]
    base = struct.unpack_from("<Q", d, pe + 24 + 24)[0]
    mu = Uc(UC_ARCH_X86, UC_MODE_64)
    for k in range(nsec):
        o = pe + 24 + optsz + 40 * k
        vsz, rva, rsz, raw = struct.unpack_from("<IIII", d, o + 8)
        sz = (max(vsz, rsz) + 0xFFF) & ~0xFFF
        mu.mem_map(base + rva, sz)
        mu.mem_write(base + rva, d[raw:raw + rsz])
    mu.mem_map(0x10000000, 0x10000)
    sp, buf = 0x10008000, 0x10001000
    mu.mem_write(buf, pw + b"\0")
    mu.mem_write(sp + 0x30, struct.pack("<QQ", buf, len(pw)))
    mu.reg_write(UC_X86_REG_RSP, sp)
    mu.reg_write(UC_X86_REG_R14, sp + 0x30)
    ok, ko = 0x1400B9021, 0x1400B9040
    seen = []

    def hook(uc, addr, size, _):
        seen.append(addr)
        uc.emu_stop()

    from unicorn import UC_HOOK_CODE
    mu.hook_add(UC_HOOK_CODE, hook, begin=ok, end=ok)
    mu.hook_add(UC_HOOK_CODE, hook, begin=ko, end=ko)
    mu.emu_start(0x1400B8FCD, 0, count=100000)
    return seen == [ok]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("-q", action="store_true", help="n'afficher que le mot de passe")
    ap.add_argument("--first", default="petikpetik", help="1re moitié (10 caractères)")
    ap.add_argument("--check", metavar="PW", help="vérifier PW (python + code du PE sous unicorn)")
    a = ap.parse_args()
    if a.check is not None:
        pw = a.check.encode()
        print("python :", pred(pw))
        print("PE/unicorn :", check_binary(pw))
        return
    assert len(a.first) == 10
    pw = solve(a.first.encode())
    assert pred(pw)
    print(pw.decode() if a.q else f"mot de passe : {pw.decode()}")


if __name__ == "__main__":
    main()
