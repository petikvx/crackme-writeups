#!/usr/bin/env python3
"""crackme5 (whekkees) — extrait la blob XOR du binaire original et dérive le serial."""
import re, struct, sys, pathlib
p = pathlib.Path(__file__).resolve().parent.parent / "original" / "crackme5.exe"
d = p.read_bytes()
# mov [rbp-38],imm32 ; mov al,6 ; mov [rbp-34],imm32 ; mov [rbp-30],imm32 ; mov word [rbp-2c],imm16
m = re.search(rb"\xc7\x45\xc8(....)\xb0\x06\xc7\x45\xcc(....)\xc7\x45\xd0(....)\x66\xc7\x45\xd4(..)", d, re.S)
raw = m.group(1) + m.group(2) + m.group(3) + m.group(4)
out, prev = bytearray(), 6          # al=6 ; al ^= 0x55 ; out = al ; al = next byte
for i in range(len(raw)):
    prev ^= 0x55
    out.append(prev)
    prev = raw[i + 1] if i + 1 < len(raw) else 0
serial = out.decode()

def check(s):  # réimplémentation de la fonction @ 0x1400012a0 (edi == 0 constant)
    if len(s) != 14 or s[4] != '-' or s[9] != '-': return False
    if not all(c.isalnum() for i, c in enumerate(s) if i not in (4, 9)): return False
    return s == serial
if __name__ == "__main__":
    print(serial, check(serial))
