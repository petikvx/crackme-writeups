#!/usr/bin/env python3
# Form3 (mcpower) — keygen. Émule fidèlement 0x402567, y compris le bug `mov ch, key[...]`
# qui écrase l'octet haut d'ECX : l'index de clé retombe à 1 après chaque caractère alphanumérique.
import sys
ALPHA = " " + "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
def val(c):
    if "A" <= c <= "Z": return ord(c) - 0x40
    if "0" <= c <= "9": return ord(c) - 0x2f + 0x1a
    return 0
def serial(name, key="PASSWORD"):
    name, key = name.upper(), key.upper()
    out, ecx = [], 1
    for c in name:
        if val(c) == 0 and not ("A" <= c <= "Z" or "0" <= c <= "9"):
            out.append(c)
        else:
            k = key[ecx - 1] if ecx - 1 < len(key) else "\0"
            s = val(c) + val(k)
            if s > 36: s -= 36
            out.append(ALPHA[s])
            ecx |= ord(k) << 8          # mov ch, key[ecx-1]
        ecx += 1
        if ecx > len(key): ecx = 1
    return "".join(out)
if __name__ == "__main__":
    print(serial(sys.argv[1] if len(sys.argv) > 1 else "petik"))
