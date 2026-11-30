#!/usr/bin/env python3
"""neverzov best_crackme.exe (XOR) — solveur + vérif par émulation Unicorn de main().

Usage: best-crackme-solve.py [-q] [--check [GUESS]]
Pas de wine sur le serveur : --check charge le PE d'origine dans Unicorn, exécute
la vraie main (0x140001290) et stubbe seulement les appels iostream/CRT.
"""
import argparse, os, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(HERE, "..", "original", "best_crackme.exe")

B1 = bytes.fromhex("79 61 df 30 69 64 ef 32".replace(" ", ""))  # 0x30df6179,0x32ef6469
KEY = struct.pack("<f", 4.0)  # float(2*(len/3)) pour len=8 -> 00 00 80 40


def solve() -> str:
    return bytes(b ^ KEY[i % 4] for i, b in enumerate(B1)).decode()


def run_exe(guess: str) -> str:
    from unicorn import Uc, UC_ARCH_X86, UC_MODE_64, UC_HOOK_CODE
    from unicorn.x86_const import UC_X86_REG_RSP, UC_X86_REG_RIP, UC_X86_REG_RAX, \
        UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_R8
    d = open(EXE, "rb").read()
    pe = struct.unpack_from("<I", d, 0x3c)[0]
    nsec = struct.unpack_from("<H", d, pe + 6)[0]
    opt = struct.unpack_from("<H", d, pe + 20)[0]
    base = struct.unpack_from("<Q", d, pe + 24 + 24)[0]
    size = struct.unpack_from("<I", d, pe + 24 + 56)[0]
    mu = Uc(UC_ARCH_X86, UC_MODE_64)
    mu.mem_map(base, (size + 0xfff) & ~0xfff)
    mu.mem_write(base, d[:struct.unpack_from("<I", d, pe + 24 + 60)[0]])
    so = pe + 24 + opt
    for i in range(nsec):
        va, rs, ro = struct.unpack_from("<III", d, so + 40 * i + 12)[0], \
            struct.unpack_from("<I", d, so + 40 * i + 16)[0], \
            struct.unpack_from("<I", d, so + 40 * i + 20)[0]
        mu.mem_write(base + va, d[ro:ro + rs])
    STACK, HEAP, STUB = 0x7000000, 0x8000000, 0x9000000
    mu.mem_map(STACK, 0x100000); mu.mem_map(HEAP, 0x100000); mu.mem_map(STUB, 0x1000)
    mu.mem_write(STUB, b"\xc3")  # ret
    # IAT (0x140004000..0x140004280) : chaque slot -> stub "mov rax,rcx ; ret" (Sleep, endl, ...)
    mu.mem_write(STUB + 0x10, b"\x48\x89\xc8\xc3")
    for slot in range(base + 0x4000, base + 0x4280, 8):
        if struct.unpack("<Q", mu.mem_read(slot, 8))[0]:
            mu.mem_write(slot, struct.pack("<Q", STUB + 0x10))
    out = bytearray()
    st = {"heap": HEAP}
    RAX, RCX, RDX, R8, RSP = UC_X86_REG_RAX, UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_R8, UC_X86_REG_RSP

    def ret(): # simule ret
        sp = mu.reg_read(RSP); mu.reg_write(UC_X86_REG_RIP, struct.unpack("<Q", mu.mem_read(sp, 8))[0]); mu.reg_write(RSP, sp + 8)

    def hook(uc, addr, sz, _):
        if addr == 0x140001b10:   # operator<<(cout, const char*) : print C string
            p = uc.reg_read(RDX); s = b""
            while (c := bytes(uc.mem_read(p, 1))) != b"\0": s += c; p += 1
            out.extend(s); uc.reg_write(RAX, uc.reg_read(RCX)); ret()
        elif addr == 0x140001ce0:  # cin >> std::string (rdx)
            s = guess.encode(); r = uc.reg_read(RDX)
            assert len(s) <= 15
            uc.mem_write(r, s + b"\0"); uc.mem_write(r + 0x10, struct.pack("<QQ", len(s), 15)); ret()
        elif addr == 0x1400025d0:  # operator new
            n = uc.reg_read(RCX); uc.reg_write(RAX, st["heap"]); st["heap"] += (n + 0x3f) & ~0x1f; ret()
        elif addr == 0x140002630:  # operator delete
            ret()
        elif addr == 0x1400034be:  # memcpy(rcx,rdx,r8)
            uc.mem_write(uc.reg_read(RCX), bytes(uc.mem_read(uc.reg_read(RDX), uc.reg_read(R8)))); uc.reg_write(RAX, uc.reg_read(RCX)); ret()
        elif addr == 0x1400034b8:  # memcmp(rcx,rdx,r8)
            a = bytes(uc.mem_read(uc.reg_read(RCX), uc.reg_read(R8))); b = bytes(uc.mem_read(uc.reg_read(RDX), uc.reg_read(R8)))
            uc.reg_write(RAX, 0 if a == b else 1); ret()
        elif addr == 0x140001f20:  # string.assign(first=rdx, last=r8) -> rcx
            n = uc.reg_read(R8) - uc.reg_read(RDX); data = bytes(uc.mem_read(uc.reg_read(RDX), n))
            r = uc.reg_read(RCX); uc.mem_write(r, data + b"\0"); uc.mem_write(r + 0x10, struct.pack("<QQ", n, 15)); ret()
        elif addr == 0x140002160:  # cout.write(rdx, r8)
            out.extend(bytes(uc.mem_read(uc.reg_read(RDX), uc.reg_read(R8)))); uc.reg_write(RAX, uc.reg_read(RCX)); ret()
    mu.hook_add(UC_HOOK_CODE, hook, begin=base + 0x1000, end=base + 0x4000)
    mu.mem_write(STACK + 0xf0000, struct.pack("<Q", 0x9000000))  # retour -> ret stub
    mu.reg_write(RSP, STACK + 0xf0000)
    # le cookie /GS lit 0x140006040 : OK (data mappée) ; l'epilogue appelle __security_check_cookie -> ret stub
    mu.hook_add(UC_HOOK_CODE, lambda uc, a, s, _: None, begin=STUB, end=STUB + 1)
    try:
        mu.emu_start(0x140001290, 0x9000000, count=2_000_000)
    except Exception as e:
        out.extend(f"[emu stop: {e} rip={mu.reg_read(UC_X86_REG_RIP):#x}]".encode())
    return out.decode(errors="replace")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", nargs="?", const="", metavar="GUESS")
    a = ap.parse_args()
    pw = solve()
    if a.check is not None:
        g = a.check or pw
        print(run_exe(g))
    else:
        print(pw if a.q else f"password = {pw}")


main()
