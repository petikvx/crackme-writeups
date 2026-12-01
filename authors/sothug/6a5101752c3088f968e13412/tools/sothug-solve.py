#!/usr/bin/env python3
"""Keygen SoThUg's 1/10 C++ KeygenMe (keygenme.exe, PE64).

Le serial attendu = sortie de la routine 0x140004880 du binaire (hash maison ->
16 octets + CRC16 -> base32 custom 29 car. + 1 car. de contrôle = 30 car.).
Plutôt que de re-porter ~600 lignes d'asm, on exécute cette routine telle quelle
sous Unicorn (image PE chargée en mémoire, std::string simulées).

Usage :
  python3 sothug-solve.py                # nom par défaut : petik1
  python3 sothug-solve.py -n Foo_42 -q   # serial seul
  python3 sothug-solve.py --check        # preuve live (wine64 + xvfb-run) : OK + KO
Règles du nom (fonction 0x140004e10) : trim, 4..28 car., [A-Za-z0-9_-],
au moins une lettre ET un chiffre, passé en MAJUSCULES. `petik` seul est refusé
(pas de chiffre) -> exemple `petik1`.
Dépendances : unicorn, pefile.
"""
import argparse, os, re, shutil, struct, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(HERE, '..', 'original', 'keygenme.exe')
GEN = 0x140004880  # gen(out_string*, name_string*)


def valid_name(n):
    return (4 <= len(n) <= 28 and re.fullmatch(r'[A-Za-z0-9_-]+', n)
            and re.search(r'[A-Za-z]', n) and re.search(r'\d', n))


def keygen(name, exe=EXE):
    import pefile
    from unicorn import Uc, UC_ARCH_X86, UC_MODE_64, UC_HOOK_CODE
    from unicorn.x86_const import (UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_RSP,
                                   UC_X86_REG_RIP, UC_X86_REG_RAX)
    name = name.strip().upper()          # 4e10 trim + toupper (0x14000f118)
    if not valid_name(name):
        raise ValueError('nom invalide (4..28 car. [A-Za-z0-9_-], 1 lettre + 1 chiffre)')
    pe = pefile.PE(exe)
    base = pe.OPTIONAL_HEADER.ImageBase
    mu = Uc(UC_ARCH_X86, UC_MODE_64)
    mu.mem_map(base, (pe.OPTIONAL_HEADER.SizeOfImage + 0xfff) & ~0xfff)
    mu.mem_write(base, pe.header[:pe.OPTIONAL_HEADER.SizeOfHeaders])
    for s in pe.sections:
        mu.mem_write(base + s.VirtualAddress, s.get_data())
    STK, HEAP, RET = 0x10000000, 0x20000000, 0x30000000
    mu.mem_map(STK, 0x100000); mu.mem_map(HEAP, 0x100000); mu.mem_map(RET, 0x1000)
    mu.mem_write(RET, b'\xf4')
    hp = [HEAP]

    def alloc(n):
        a = (hp[0] + 0x3f) & ~0x1f
        hp[0] = a + n + 0x40
        return a

    def mkstr(b):  # MSVC std::string : buf[16] | size | capacity
        p = alloc(0x20)
        if len(b) <= 15:
            mu.mem_write(p, b + b'\0'); cap = 15
        else:
            q = alloc(len(b) + 1); mu.mem_write(q, b + b'\0')
            mu.mem_write(p, struct.pack('<Q', q)); cap = len(b)
        mu.mem_write(p + 0x10, struct.pack('<QQ', len(b), cap))
        return p

    def rdstr(p):
        n, cap = struct.unpack('<QQ', mu.mem_read(p + 0x10, 16))
        if cap > 15:
            p = struct.unpack('<Q', mu.mem_read(p, 8))[0]
        return bytes(mu.mem_read(p, n))

    def hook(uc, addr, size, ud):
        sp = uc.reg_read(UC_X86_REG_RSP)
        if addr == 0x140008e00:        # operator new
            uc.reg_write(UC_X86_REG_RAX, alloc(uc.reg_read(UC_X86_REG_RCX)))
        elif addr not in (0x140008e50, 0x1400090e0):  # delete / security cookie
            return
        uc.reg_write(UC_X86_REG_RIP, struct.unpack('<Q', uc.mem_read(sp, 8))[0])
        uc.reg_write(UC_X86_REG_RSP, sp + 8)

    for a in (0x140008e00, 0x140008e50, 0x1400090e0):
        mu.hook_add(UC_HOOK_CODE, hook, begin=a, end=a + 1)
    out, n = mkstr(b''), mkstr(name.encode())
    mu.reg_write(UC_X86_REG_RCX, out); mu.reg_write(UC_X86_REG_RDX, n)
    sp = STK + 0xf0000
    mu.reg_write(UC_X86_REG_RSP, sp); mu.mem_write(sp, struct.pack('<Q', RET))
    mu.emu_start(GEN, RET)
    return rdstr(out).decode()


def wine_run(exe, name, serial):
    wine = shutil.which('wine64') or shutil.which('wine') or '/usr/lib/wine/wine64'
    cmd = ['xvfb-run', '-a', wine, exe] if shutil.which('xvfb-run') else [wine, exe]
    env = dict(os.environ, WINEDEBUG='-all')
    r = subprocess.run(cmd, input=f'{name}\n{serial}\n'.encode(), capture_output=True,
                       timeout=90, env=env)
    return r.stdout.decode('latin1').replace('\r', '').strip().splitlines()[-1]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    ap.add_argument('-n', '--name', default='petik1')
    ap.add_argument('-q', action='store_true', help='affiche uniquement le serial')
    ap.add_argument('--check', action='store_true', help='preuve live Wine (OK + KO)')
    ap.add_argument('--exe', default=EXE)
    a = ap.parse_args()
    s = keygen(a.name, a.exe)
    if a.q:
        print(s)
    else:
        print(f'name   = {a.name}\nserial = {s}   (tirets/casse ignorés : {"-".join(s[i:i+5] for i in range(0,30,5))})')
    if a.check:
        ok = wine_run(a.exe, a.name, s)
        bad = wine_run(a.exe, a.name, s[:-1] + ('A' if s[-1] != 'A' else 'B'))
        print('OK  ->', ok); print('KO  ->', bad)
        sys.exit(0 if 'bravo' in ok and 'bravo' not in bad else 1)


if __name__ == '__main__':
    main()
