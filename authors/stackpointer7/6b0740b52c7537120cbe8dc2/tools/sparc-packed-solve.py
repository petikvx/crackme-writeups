#!/usr/bin/env python3
"""stackpointer7 / sparc_packed_crackme : keygen + vérification par émulation SPARC.

Le serial (16 octets lus sur stdin) est sans utilisateur ; 3 octets non-ASCII
(0xe1, 0xe3) sont requis -> imprimé en hex / écrit en binaire.

  python3 sparc-packed-solve.py            # serial (repr) + hex
  python3 sparc-packed-solve.py -q         # octets bruts sur stdout
  python3 sparc-packed-solve.py --check    # exécute l'ORIGINAL (stub RLE inclus) sous unicorn
  python3 sparc-packed-solve.py --check --serial-hex <hex>
"""
import argparse, os, sys

BIN = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'original', 'sparc_packed_crackme')


def keygen():
    s = bytearray(16)
    for i in range(13):
        if i in (4, 7, 12): c = 0x2d
        elif i <= 3: c = 0x54 if i & 1 else i ^ 0xe1
        elif i <= 6: c = 0x6d
        else: c = ((((i - 0x539) & 0xffffffff) ^ 0xe1) + i) & 0xff
        s[i] = c
    s[13:16] = b'xx\n'  # octets 13..15 non vérifiés
    return bytes(s)


def run(stdin):
    from unicorn import Uc, UC_ARCH_SPARC, UC_MODE_SPARC32, UC_MODE_BIG_ENDIAN, UC_HOOK_CODE
    from unicorn.sparc_const import UC_SPARC_REG_G0, UC_SPARC_REG_G1, UC_SPARC_REG_L0, UC_SPARC_REG_I0, UC_SPARC_REG_O0, UC_SPARC_REG_O1, UC_SPARC_REG_O2, \
        UC_SPARC_REG_O3, UC_SPARC_REG_O4, UC_SPARC_REG_O5, UC_SPARC_REG_O6, UC_SPARC_REG_I6, UC_SPARC_REG_PC
    data = open(BIN, 'rb').read()
    uc = Uc(UC_ARCH_SPARC, UC_MODE_SPARC32 | UC_MODE_BIG_ENDIAN)
    A = lambda n: (n + 0xfff) & ~0xfff
    uc.mem_map(0x400000, 0x1000); uc.mem_write(0x400000, data[:0x1c7])
    uc.mem_map(0x10000, 0x10000); uc.mem_map(0x20000000, 0x10000)  # pré-mappés : mem_map en plein hook plante unicorn
    uc.mem_map(0x7ff00000, 0x100000); sp = 0x7ffff000 - 0x200
    uc.reg_write(UC_SPARC_REG_O6, sp); uc.reg_write(UC_SPARC_REG_I6, sp)
    st = {'brk': 0x20000000, 'out': b'', 'exit': None, 'in': stdin, 'file': data}

    R = lambda k: (UC_SPARC_REG_G0, UC_SPARC_REG_O0, UC_SPARC_REG_L0, UC_SPARC_REG_I0)[k >> 3] + (k & 7)  # numéros unicorn : g,i,l,o contigus par groupe
    TA, NOP, AFTER_COPY, JMP_ENTRY = 0x91d02010, 0x80a00000, 0x40018c, 0x4001a4
    tas = set()

    def patch(lo, hi):  # ta -> cmp %g0,%g0 (efface carry comme le noyau ; unicorn SPARC ne vectorise pas le trap et plante sur un bcc sans cc init) ; le hook émule le syscall
        for ad in range(lo, hi, 4):
            if int.from_bytes(uc.mem_read(ad, 4), 'big') == TA:
                tas.add(ad); uc.mem_write(ad, NOP.to_bytes(4, 'big'))
    patch(0x400054, 0x4001c7)
    def intr(uc, addr, size, _):
        if addr == AFTER_COPY: patch(0x10000, 0x10000 + 0x1000); return
        w = int.from_bytes(uc.mem_read(addr, 4), 'big')
        if w & 0xc1f80000 == 0x81c00000:  # jmpl (retl / jmp %l0) : émulé à la main, le delay slot est un nop
            rg = lambda k: 0 if k == 0 else uc.reg_read(R(k))
            tgt = rg((w >> 14) & 31) + ((w & 0x1fff) - ((w & 0x1000) << 1) if w & 0x2000 else rg(w & 31))
            if (w >> 25) & 31: uc.reg_write(R((w >> 25) & 31), addr)
            uc.reg_write(UC_SPARC_REG_PC, tgt & 0xffffffff); return
        if addr not in tas: return
        r = lambda x: uc.reg_read(x)
        n = r(UC_SPARC_REG_G1); a = [r(x) for x in (UC_SPARC_REG_O0, UC_SPARC_REG_O1, UC_SPARC_REG_O2, UC_SPARC_REG_O3, UC_SPARC_REG_O4, UC_SPARC_REG_O5)]
        ret = 0
        if n == 1: st['exit'] = a[0] & 0xff; uc.emu_stop(); return
        elif n == 5: ret = 3                      # open(/proc/self/exe)
        elif n == 19: ret = len(data)             # lseek(fd,0,SEEK_END)
        elif n == 71:                             # old_mmap
            addr, ln, fd = a[0], a[1], a[4]
            if not addr: addr = st['brk']; st['brk'] += A(ln) + 0x1000
            if fd != 0xffffffff: uc.mem_write(addr, data[:ln])
            ret = addr
        elif n == 3:                              # read(0,...)
            b = st['in'][:a[2]]; st['in'] = st['in'][len(b):]; uc.mem_write(a[1], b); ret = len(b)
        elif n == 4:
            st['out'] += bytes(uc.mem_read(a[1], a[2])); ret = a[2]
        else: raise SystemExit('syscall %d' % n)
        uc.reg_write(UC_SPARC_REG_O0, ret)
    uc.hook_add(UC_HOOK_CODE, intr, begin=1, end=0)
    try:
        uc.emu_start(0x400054, 0xfffffff0, count=5000000)
    except Exception as e:
        raise SystemExit('émulation: %s (pc=%#x)' % (e, uc.reg_read(UC_SPARC_REG_PC)))
    return st['out'], st['exit']


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('-q', action='store_true'); ap.add_argument('--check', action='store_true')
    ap.add_argument('--serial-hex')
    a = ap.parse_args()
    s = bytes.fromhex(a.serial_hex) if a.serial_hex else keygen()
    if a.q: sys.stdout.buffer.write(s); return
    print('serial :', s[:13]); print('hex    :', s.hex())
    if a.check:
        out, code = run(s)
        print('sortie :', out, 'exit', code)
        ok = b'Valid key' in out and b'Invalid' not in out
        print('OK' if ok else 'KO'); sys.exit(0 if ok else 1)

main()
