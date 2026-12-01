#!/usr/bin/env python3
"""CM1_AntiDisassembly (khanfuze) — extrait le mot de passe depuis le binaire.

Le tableau de 35 dwords de la fonction de check (VA 0x401000) est reconstruit en
parsant son désassemblage : immediates + valeurs calculées par pow() (cvttsd2si,
imul 3, add k). Aucun user : pas de `petik` ici.

  python3 -I khanfuze-solve.py          # affiche le mot de passe
  python3 -I khanfuze-solve.py -q       # quiet : mot de passe seul
  python3 khanfuze-solve.py --check  # (pip unicorn) émule le check (unicorn) : OK + KO
"""
import argparse, os, re, struct, subprocess, sys

EXE = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'original', 'CM1_AntiDisassembly.exe')
BUF = 0x422948


def solve(path=EXE):
    d = open(path, 'rb').read()
    fl = lambda a: struct.unpack('<d', d[a - 0x417000 + 0x16200:][:8])[0]
    asm = subprocess.run(['objdump', '-d', '-M', 'intel', '--start-address=0x401000',
                          '--stop-address=0x401320', path], capture_output=True, text=True).stdout
    pushes, vals, cur, res = [], {}, 0.0, 0
    for l in asm.splitlines():
        if (m := re.search(r'movsd  xmm0,QWORD PTR ds:(0x[0-9a-f]+)', l)): cur = fl(int(m[1], 16))
        if 'QWORD PTR [esp],xmm0' in l: pushes.append(cur)
        if 'call' in l and '0x409df0' in l:           # pow(x, y) ; y poussé en premier
            res = int(pushes[-1] ** pushes[-2]); pushes = []
        if re.search(r'imul   e.x,e.x,0x3$', l.strip()): res *= 3
        if (m := re.search(r'add    e.x,(0x[0-9a-f]+)$', l.strip())): res += int(m[1], 16)
        if (m := re.search(r'mov    DWORD PTR \[ebp-(0x[0-9a-f]+)\],(0x[0-9a-f]+)$', l.strip())):
            vals[int(m[1], 16)] = int(m[2], 16)
        if (m := re.search(r'mov    DWORD PTR \[ebp-(0x[0-9a-f]+)\],e[acd]x', l)):
            vals[int(m[1], 16)] = res
    ks = [k for k in sorted(vals, reverse=True) if 0x78 <= k <= 0x100]
    return ''.join(chr(vals[k]) for k in ks)


def emu(pw, path=EXE):
    """Exécute la vraie fonction 0x401000 sous unicorn ; pow/putchar/cookie hookés."""
    from unicorn import Uc, UC_ARCH_X86, UC_MODE_32, UC_HOOK_CODE
    from unicorn.x86_const import UC_X86_REG_ESP, UC_X86_REG_EIP, UC_X86_REG_EAX, UC_X86_REG_EBP
    d = open(path, 'rb').read()
    mu = Uc(UC_ARCH_X86, UC_MODE_32)
    mu.mem_map(0x400000, 0x30000)
    mu.mem_write(0x401000, d[0x400:0x400 + 0x15c15])
    mu.mem_write(0x417000, d[0x16200:0x16200 + 0xa4dc])
    mu.mem_write(0x422000, d[0x20800:0x20800 + 0xa00])
    mu.mem_write(BUF, pw.encode()[:63] + b'\0')
    mu.mem_map(0x100000, 0x10000); mu.mem_map(0x200000, 0x1000)
    mu.mem_write(0x200000, struct.pack('<I', 0x1000))
    out = []

    def hook(uc, a, sz, _):
        esp = uc.reg_read(UC_X86_REG_ESP)
        if a == 0x409df0:      # pow(x,y) cdecl, retour en st0 -> on utilise le résultat en mémoire
            x, y = struct.unpack('<dd', uc.mem_read(esp + 4, 16))
            # st0 : push via FPU impossible simplement -> réécrire le code appelant via fld
            uc.mem_write(0x200100, struct.pack('<d', x ** y))
            uc.mem_write(0x200200, bytes([0xDD, 0x05, 0, 1, 0x20, 0, 0xC3]))  # fld [0x200100]; ret
            uc.reg_write(UC_X86_REG_EIP, 0x200200)
        elif a == 0x40a5d9:    # _write(1, buf, n) : sortie console
            fd, ptr, n = struct.unpack('<III', uc.mem_read(esp + 4, 12))
            out.append(bytes(uc.mem_read(ptr, n)).decode('latin1').strip())
            uc.reg_write(UC_X86_REG_EAX, n)
            uc.reg_write(UC_X86_REG_EIP, 0x200300)
        elif a == 0x401a80:    # __security_check_cookie
            uc.reg_write(UC_X86_REG_EIP, 0x200300)
    mu.mem_write(0x200300, b'\xc3')
    mu.mem_map(0x300000, 0x10000)
    mu.hook_add(UC_HOOK_CODE, hook)
    esp = 0x30f000
    mu.mem_write(esp, struct.pack('<I', 0x200400)); mu.mem_write(0x200400, b'\xf4')  # ret -> hlt
    mu.reg_write(UC_X86_REG_ESP, esp)
    try: mu.emu_start(0x401000, 0x200400, count=200000)
    except Exception: pass   # fin : ExitProcess/ret hors image, sans importance
    return ''.join(out)


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('-q', action='store_true'); ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    pw = solve()
    if a.q: print(pw); sys.exit()
    print('password =', pw)
    if a.check:
        for p in (pw, 'petik', pw[:-1] + 'X'):
            print(f'{p!r:45} ->', repr(emu(p)))
