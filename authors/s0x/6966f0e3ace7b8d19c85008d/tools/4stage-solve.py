#!/usr/bin/env python3
"""s0x's 4-Stage (6966f0e3) : mot de passe unique de 8 caracteres, 4 etages de 2 octets.
Usage : ./4stage-solve.py [--check]   (--check lance le binaire sous wine)"""
import sys, subprocess, os
ror8 = lambda v, n: ((v >> n) | (v << (8 - n))) & 0xff
s1 = "%02d" % ((0x1e << 1 | 0x1e >> 7) & 0xff)           # strtol(p[0:2]) ; rol(al,7)==0x1e -> 60
s2 = chr(0x6f) + chr((0x64 - 1) ^ 7)                        # c=(i*7 ^ b)+i ; word==0x646f -> "od"
v3 = 0x1835                                                  # ((p5<<7)|(p4>>1)) & r == r & 0x1835, r=rand()
s3 = chr((v3 & 0x7f) << 1) + chr(v3 >> 7)                    # "j0" ("k0" marche aussi)
s4 = chr((ror8(0xca, 1) - 3) & 0xff) + chr(ror8(0xed, 2) ^ 0x5a)  # rol(p6+3,1)=0xca, rol(p7^0x5a,2)=0xed -> "b!"
pw = s1 + s2 + s3 + s4
print(pw)
if "--check" in sys.argv:
    exe = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "original", "4stage.exe")
    out = subprocess.run("printf '%s\\n' | timeout 15 wine '%s' 2>/dev/null | head -c 4000" % (pw, exe), shell=True, capture_output=True, text=True).stdout
    ok = "IS Correct" in out
    print("OK" if ok else "FAIL"); sys.exit(0 if ok else 1)
