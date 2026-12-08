#!/usr/bin/env python3
"""Keygen - koboldschwaengel's weird but easy (695473d9).
main lit 31 octets max, calcule ptr = StackLimitLow + 0xFF000 + sum(signed bytes)
puis fait cout << (char*)ptr. Il faut que ptr pointe sur la copie pile de
"correct pass!" (adresse affichee juste apres par cout << (void*)buf).
Usage: solve.py [cible_hex] [stacklow_hex] -> mot de passe de somme voulue.
Defaut (Wine, verifie): buf=0x7FFFFE1FFEF0, low=0x7FFFFE100000 -> somme 0xEF0.
Test: python3 solve.py | wine easy_crackme.exe  -> "correct pass!"
"""
import sys
tgt = int(sys.argv[1], 16) if len(sys.argv) > 1 else 0x7FFFFE1FFEF0
low = int(sys.argv[2], 16) if len(sys.argv) > 2 else tgt & ~0xFFFFF
s = tgt - low - 0xFF000
assert 0 < s <= 31 * 126, hex(s)
n = -(-s // 126)
q, r = divmod(s, n)
pw = "".join(chr(q + (i < r)) for i in range(n))
assert sum(map(ord, pw)) == s and all(32 < ord(c) < 127 for c in pw)
print(pw)
