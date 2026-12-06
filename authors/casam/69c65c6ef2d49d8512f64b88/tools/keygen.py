#!/usr/bin/env python3
# Keygen casam KeyGenMe! : cle = f(hex(SHA-256(GetUserNameA())))
import hashlib, sys, getpass
def key(user):
    h = hashlib.sha256(user.encode()).hexdigest()
    # chiffres ignores ; lettre c -> to_string((c-'a')/2), chaque caractere +0x31
    return ''.join(chr(ord(str((ord(c) - 0x61) // 2)) + 0x31) for c in h if not c.isdigit())
if __name__ == '__main__':
    u = sys.argv[1] if len(sys.argv) > 1 else getpass.getuser()
    print(key(u))
