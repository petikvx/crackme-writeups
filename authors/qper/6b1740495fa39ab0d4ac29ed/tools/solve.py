#!/usr/bin/env python3
"""QPER's LvL 2 : input[idx[i]] ^ 0x5a == exp[i] pour i in 0..19 (tables dans .rodata)."""
import struct, subprocess, sys, pathlib
B = pathlib.Path(__file__).resolve().parent.parent / "original" / "QPER_LVL2"
d = B.read_bytes()  # .rodata : vaddr == offset (0x2000)
idx = [struct.unpack_from("<Q", d, 0x2030 + 8 * i)[0] for i in range(20)]
exp = d[0x20d0:0x20e4]
pw = [""] * 20
for i, k in zip(idx, exp):
    pw[i] = chr(k ^ 0x5A)
pw = "".join(pw)
print(pw)
if "--check" in sys.argv:
    out = subprocess.run([str(B)], input=pw + "\n", capture_output=True, text=True).stdout
    print(out.strip()); sys.exit(0 if "Correct." in out else 1)
