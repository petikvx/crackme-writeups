#!/usr/bin/env python3
"""sovereign's Ragnarok (69726551) : keygen.
Usage : ./ragnarok-keygen.py [nom] [--check]   (--check lance le binaire sous wine)"""
import sys, subprocess, os
M = (1 << 64) - 1
args = [a for a in sys.argv[1:] if not a.startswith("--")]
name = args[0] if args else "petik"

h = 0x811c9dc5                                   # FNV-1a 32 bits du nom = graine LCG
for b in name.encode():
    h = ((h ^ b) * 0x1000193) & 0xffffffff
st = [h]
for _ in range(12):                               # LCG MSVC rand() : x = x*0x41c64e6d + 0x3039
    st.append((st[-1] * 0x41c64e6d + 0x3039) & 0xffffffff)
k = [((st[2*i+1] >> 16) & 0x7fff) | (st[2*i+2] & 0x7fff0000) for i in range(4)]
c = [(st[9+i] >> 16) & 0x7fff for i in range(4)]

# bytecode VM : r1=(k1^s0)+c1 ; r2=(k2+s1)^c2 ; r3=(k3-s2)+c3 ; r4=(k4^s3)^c4 ; r0=r1+r2+r3+r4
s0 = s1 = s2 = 0
r1 = ((k[0] ^ s0) + c[0]) & M
r2 = ((k[1] + s1) & M) ^ c[1]
r3 = ((k[2] - s2) + c[2]) & M
r4 = (0x13371337cafebabe - r1 - r2 - r3) & M
s3 = r4 ^ c[3] ^ k[3]
serial = "-".join("%016X" % v for v in (s0, s1, s2, s3))
print(name, serial)
if "--check" in sys.argv:
    exe = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "original", "Ragnarok.exe")
    out = subprocess.run("(sleep 3; printf '%s\\n'; sleep 3; printf '%s\\n'; sleep 15; printf '\\n') | timeout 40 wine '%s' 2>/dev/null | head -c 20000" % (name, serial, exe),
                         shell=True, capture_output=True, text=True).stdout
    ok = "has forged Gleipnir" in out
    print("OK" if ok else "FAIL"); sys.exit(0 if ok else 1)
