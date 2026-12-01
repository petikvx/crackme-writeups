#!/usr/bin/env python3
"""NeuroVault (adminx) — solveur.

Serial attendu : NV-<8 hex>-VAULT. Les 8 hex = 4 octets qui alimentent une
mini-VM à pile (bytecode de 45 octets dans .rdata). Le solveur relit le
bytecode dans le binaire, le désassemble, résout les contraintes et vérifie
la solution en ré-exécutant la VM.

  python3 neurovault-solve.py [-q] [--check] [--exe PATH] [--wine]
--wine : lance une COPIE de l'exe (anti-debug neutralisé, cf. README) sous
         wine64 pour comparer la sortie avec un serial KO.
"""
import argparse, os, struct, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
DEF_EXE = os.path.join(HERE, "..", "analysis", "extract", "nv", "neurovault.exe")
RDATA_VA, RDATA_RAW = 0x6000, 0x3a00     # .rdata (RVA -> offset fichier)
BC_VA, BC_LEN = 0x60e0 + 0x20, 45        # voir README : 0x6100 + clé 0x6220/0x6300

def rd(d, rva, n):
    o = rva - RDATA_VA + RDATA_RAW
    return d[o:o + n]

def bytecode(d):
    # forme finale : 32 octets = rdata[0x6220..] ^ (rdata[0x6300..]), + 13 octets rdata[0x6100..]
    k, x = rd(d, 0x6220, 32), rd(d, 0x6300, 32)
    return bytes(a ^ b for a, b in zip(k, x)) + rd(d, 0x6100, 13)

OPS = {1: "PUSH imm", 2: "ADD", 3: "XOR", 4: "ROL", 5: "PUSH in[n]", 6: "EQ",
       7: "AND", 9: "MUL", 11: "SUB", 12: "DUP", 8: "END"}

def disasm(bc):
    i, out = 0, []
    while i < len(bc):
        op = bc[i]
        if op in (1, 5):
            out.append(f"{i:02x}: {OPS[op]} {bc[i+1]:#04x}"); i += 2
        else:
            out.append(f"{i:02x}: {OPS.get(op, '?')}"); i += 1
            if op == 8: break
    return out

def run(bc, inp):
    st, i = [], 0
    rol = lambda a, n: ((a << (n & 7)) | (a >> (8 - (n & 7)))) & 0xff
    while i < len(bc):
        op = bc[i]
        if op == 1: st.append(bc[i+1]); i += 2; continue
        if op == 5: st.append(inp[bc[i+1]] if bc[i+1] < 4 else 0); i += 2; continue
        i += 1
        if op == 8: break
        if op == 12: st.append(st[-1]); continue
        b = st.pop(); a = st.pop()
        st.append({2: (a + b) & 0xff, 3: a ^ b, 4: rol(a, b), 6: int(a == b),
                   7: a & b, 9: (a * b) & 0xff, 11: (a - b) & 0xff}[op])
    return st[-1] == 1

def solve(bc):
    # contraintes lues dans le désassemblage (cf. README)
    sols = []
    for i0 in range(256):
        if ((i0 << 4 | i0 >> 4) & 0xff) != 0xe4: continue      # rol(in0,4)==0xe4
        i1 = (0xa4 - i0) & 0xff                                 # in0+in1==0xa4
        for i2 in range(256):
            if (i1 * i2) & 0xff != 0x20: continue               # in1*in2==0x20
            i3 = (0xe3 + i0) & 0xff                             # in3-in0==0xe3
            if i2 ^ i3 != 1: continue                           # in2^in3==1
            if run(bc, [i0, i1, i2, i3]): sols.append(bytes([i0, i1, i2, i3]))
    return sols

def serial(b4): return "NV-%s-VAULT" % b4.hex().upper()

def wine_check(exe, good, bad):
    d = bytearray(open(exe, "rb").read())
    d[0x930:0x933] = b"\x31\xc0\xc3"      # 0x140001530 : xor eax,eax ; ret (anti-debug)
    tmp = tempfile.mkdtemp(); p = os.path.join(tmp, "nv-nodbg.exe"); open(p, "wb").write(d)
    outs = []
    for s in (good, bad):
        r = subprocess.run(["xvfb-run", "-a", "/usr/lib/wine/wine64", p], input=(s + "\n").encode(),
                           capture_output=True, timeout=90)
        outs.append(r.stdout)
    print("OK  len(sortie) =", len(outs[0]), "| KO len(sortie) =", len(outs[1]), "| différent :", outs[0] != outs[1])
    print("OK tail:", outs[0][-40:]); print("KO tail:", outs[1][-40:])

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-q", action="store_true"); ap.add_argument("--check", action="store_true")
    ap.add_argument("--exe", default=DEF_EXE); ap.add_argument("--wine", action="store_true")
    a = ap.parse_args()
    d = open(a.exe, "rb").read()
    bc = bytecode(d)
    sols = solve(bc)
    if len(sols) != 1: sys.exit("solution introuvable / non unique: %r" % sols)
    s = serial(sols[0])
    if a.q: print(s); return
    if a.check or a.wine:
        print("\n".join(disasm(bc)))
        print("VM(solution) =", run(bc, sols[0]), "| VM(00000000) =", run(bc, [0] * 4))
    print("serial :", s, "->", sols[0])
    if a.wine: wine_check(a.exe, s, "NV-00000000-VAULT")
main()
