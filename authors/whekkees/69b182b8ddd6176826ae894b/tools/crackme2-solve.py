#!/usr/bin/env python3
"""crackme2 (whekkees) : login/password = octets .rdata ^ 0x55. Usage: crackme2-solve.py [-q]"""
import sys
dec = lambda h: bytes(b ^ 0x55 for b in bytes.fromhex(h)).decode()
login = dec("263036273021")      # imm 0x27363026 + 0x2130 (rbp-0x50)
pwd   = dec("37313d273 93f".replace(" ", ""))   # imm 0x273d3137 + 0x3f39
if "-q" in sys.argv: print(login, pwd)
else: print(f"login   : {login}\npassword: {pwd}")
