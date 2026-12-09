#!/usr/bin/env python3
"""SirWardrake's GrannysQuest (69966124) : solutions des 4 jours + keygen (jour 3/4 dependent du nom).
Usage : ./grannysquest-keygen.py [nom] [--check]   (--check lance le binaire sous wine)"""
import sys, struct, subprocess, os, itertools
args = [a for a in sys.argv[1:] if not a.startswith("--")]
name = args[0] if args else "petik"

# Jour 1 : rol32(sum(ascii) ^ 0x29a, 4) * 5 == ((244^2+121)*2026 - 120739968)/2 - (244+73) = 62240  -> somme ascii = 400
bday = "01011940"
assert sum(map(ord, bday)) == 400
# Jour 2 : atbash de "Dlyyov#Dsvvoh#Fmornrgvw" (non-lettres -> '-')
manuf = "Wobble-Wheels-Unlimited"
# Jour 3 : concat de str(fib(c - 'a')) pour chaque lettre du nom (nom <= 8 caracteres)
fib = lambda n: n if n <= 1 else fib(n - 1) + fib(n - 2)
code3 = "".join(str(fib(ord(c.lower()) - 97)) for c in name)
# Jour 4 : launch "AAA-BBBBB-CCC", chaque somme ascii % 7 == 0 ; coordonnees = constantes (tout le calcul s'annule : a - a)
launch = "003-00005-003"
assert all(sum(map(ord, p)) % 7 == 0 for p in launch.split("-"))
coords = "40.8214,14.4262"
def fnv64(s):
    h = 0xcbf29ce484222325
    for b in s.encode():
        h = ((h ^ b) * 0x100000001b3) & (2**64 - 1)
    return h
h32 = fnv64(launch) & 0xffffffff
h32 = h32 - (1 << 32) if h32 >> 31 else h32                   # (int) std::hash, puis cdqe
t = (h32 * len(name)) & (2**64 - 1)                            # imul 64 bits, converti en double non signe
x = struct.unpack("<d", struct.pack("<Q", struct.unpack("<Q", struct.pack("<d", 40.8214 + 14.4262))[0] ^ struct.unpack("<Q", struct.pack("<d", 666.0))[0]))[0]
x += float(t)
while x < 0: x *= 100
while x < 1e9: x *= 100
v = round(x)
v = v if v < 2**63 else -(2**63)                               # cvttsd2si hors bornes -> 0x8000000000000000
v = (v & (2**64 - 1)) ^ (len(name) * 0x309)
v = v - (1 << 64) if v >> 63 else v
answers = [bday, manuf, name, code3, launch, coords, str(v)]
print("\n".join(answers))
if "--check" in sys.argv:
    exe = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "original", "GrannysQuest.exe")
    feed = "(sleep 2; printf '\\n'; sleep 2; printf -- '%s\\n'; sleep 3; printf '\\n'; sleep 2; printf '\\n'; sleep 2; printf -- '%s\\n'; sleep 3; printf '\\n\\n'; sleep 2; printf -- '%s\\n'; sleep 1; printf -- '%s\\n'; sleep 3; printf '\\n\\n'; sleep 2; printf -- '%s\\n'; sleep 1; printf -- '%s\\n'; sleep 1; printf -- '%s\\n'; sleep 4; printf '\\n\\n')" % tuple(answers)
    out = subprocess.run(feed + " | timeout 60 wine '%s' 2>/dev/null | head -c 2000000" % exe, shell=True, capture_output=True, text=True).stdout
    import re; out = re.sub(r"\x1b\[[0-9;]*[a-zA-Z]", "", out)
    ok = "Fibonacci" in out and "cloud nine" in out
    print("OK" if ok else "FAIL"); sys.exit(0 if ok else 1)
