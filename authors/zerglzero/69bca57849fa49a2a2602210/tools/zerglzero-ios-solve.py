#!/usr/bin/env python3
"""ZerglZero iOS Crackme : le key est constant (pas de dépendance à un nom).
Usage: zerglzero-ios-solve.py [-q] [--check [IPA]]  (--check re-valide les 5 stages en Python
et vérifie dans le Mach-O que les constantes lues correspondent)."""
import sys, zipfile, hashlib, string
BLOB = bytes.fromhex("ea9eef82e888e88199fe82e6")  # 0x100009221 dans le Mach-O
def stages(k):
    b = k.encode()
    s1 = len(b) == 17
    s2 = s1 and k[:3] == "CM-" and k[7] == "-" and k[12] == "-" and all(
        c.isalnum() and c.isascii() for i, c in enumerate(k) if i >= 3 and i not in (7, 12))
    s3 = sum(b[0::2]) == 0x242
    s4 = s1 and b[3] == 0x37 and all(BLOB[i] == ((0xac + i) ^ b[4 + i]) & 0xff for i in range(12))
    h, r = 0x811c9dc5, 0
    for c in b:
        h = (((h ^ c) * 0x01000193) & 0xffffffff) ^ r
        r = (r + 0x9e3779b9) & 0xffffffff
    s5 = h == 0x7db85890
    return s1, s2, s3, s4, s5
def solve():
    b = bytearray(17); b[:4] = b"CM-7"
    for i in range(12): b[4 + i] = BLOB[i] ^ (0xac + i) & 0xff
    for c in string.ascii_letters + string.digits:
        b[16] = ord(c)
        k = b.decode()
        if all(stages(k)): return k
def main():
    k = solve()
    if "--check" in sys.argv:
        i = sys.argv.index("--check")
        p = sys.argv[i+1] if len(sys.argv) > i+1 else __import__("os").path.join(__import__("os").path.dirname(__file__), "..", "original", "iOSCrackme.ipa")
        z = zipfile.ZipFile(p); m = z.read("Payload/iOSCrackme.app/iOSCrackme")
        assert hashlib.sha256(m).hexdigest() and BLOB in m and b"CM-\0" in m
        print("stages:", stages(k))
    print(k if "-q" in sys.argv else "Key: " + k)
main()
