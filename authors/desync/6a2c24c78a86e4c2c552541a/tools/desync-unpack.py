#!/usr/bin/env python3
"""Déballe la charge utile .NET de CrackMes_protected.exe (loader NSH3), sans exécuter le binaire.
Usage: desync-unpack.py <exe> <out.exe>  (assembly .NET restaurée : IL + chaînes)"""
import sys, struct, hashlib, hmac, zlib
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
from cryptography.hazmat.primitives import padding

M = 0x7FFFFFFF
class NetRandom:  # System.Random(seed) legacy (Knuth subtractive)
    def __init__(s, seed):
        seed = abs(seed) if seed != -2**31 else M
        sa = [0]*56
        mj = 161803398 - seed
        sa[55] = mj; mk = 1
        for i in range(1, 55):
            ii = (21*i) % 55
            sa[ii] = mk; mk = mj - mk
            if mk < 0: mk += M
            mj = sa[ii]
        for _ in range(1, 5):
            for i in range(1, 56):
                sa[i] -= sa[1 + (i+30) % 55]
                if sa[i] < 0: sa[i] += M
        s.sa, s.i, s.j = sa, 0, 21
    def sample(s):
        s.i = s.i+1 if s.i+1 < 56 else 1
        s.j = s.j+1 if s.j+1 < 56 else 1
        r = s.sa[s.i] - s.sa[s.j]
        if r == M: r -= 1
        if r < 0: r += M
        s.sa[s.i] = r
        return r
    def next(s, mx):  # Next(maxValue)
        return int(s.sample() * (1.0 / M) * mx)

def ob(d, pat): return bytes(b ^ pat[i % len(pat)] ^ ((i*3+85) & 255) for i, b in enumerate(d))
def dk(pw, salt, it):
    out = b''
    for i in (1, 2):
        h = hmac.new(pw, None, 'sha256'); h2 = h.copy(); h2.update(salt + bytes([0,0,0,i]))
        u = h2.digest(); acc = bytearray(u)
        for _ in range(1, it):
            h2 = h.copy(); h2.update(u); u = h2.digest()
            for k in range(32): acc[k] ^= u[k]
        out += bytes(acc)
    return out[:32], out[32:48]
def aes(d, k, iv):
    dec = Cipher(algorithms.AES(k), modes.CBC(iv)).decryptor()
    p = dec.update(d) + dec.finalize()
    u = padding.PKCS7(128).unpadder(); return u.update(p) + u.finalize()
def fd(data, key, rounds):
    n = len(data)//2; l, r = data[:n], data[n:2*n]
    for rr in range(rounds-1, -1, -1):
        rk = hashlib.sha256(key + struct.pack('<i', rr)).digest()
        f = hmac.new(rk, l, 'sha256').digest()
        l, r = bytes(r[i] ^ f[i % 32] for i in range(n)), l
    return l + r
def bu(data, key):
    rnd = NetRandom(struct.unpack('<i', hashlib.sha256(key).digest()[:4])[0])
    sw = [(n, rnd.next(n+1)) for n in range(len(data)-1, 0, -1)]
    a = bytearray(data)
    for n, m in reversed(sw): a[n], a[m] = a[m], a[n]
    return bytes(a)
def au(d, key):
    out = bytearray(len(d)); b = 171
    for i, x in enumerate(d):
        k = key[i % len(key)]
        out[i] = x ^ k ^ ((i*7+13) & 255) ^ b
        b = (x ^ (k >> 3) ^ (i & 255)) & 255
    return bytes(out)

def unpack(path):
    f = open(path, 'rb').read()
    assert f[-8:] == b'NSHD3END'
    n1, n2, n3, _, off = struct.unpack('<iiiiq', f[-32:-8])
    lh = hashlib.sha256(f[:off]).digest()
    pk = f[off+n1+n2: off+n1+n2+n3]
    assert pk[:4] == b'NSH3'
    p = 4; ver, orsz, cosz = struct.unpack_from('<iii', pk, p); p += 12
    base = pk[p:p+32]; p += 32
    salts = [pk[p+32*i:p+32*i+32] for i in range(3)]; p += 96
    blobs = []
    for _ in range(4):
        c = struct.unpack_from('<i', pk, p)[0]; p += 4; blobs.append(pk[p:p+c]); p += c
    stored = pk[p:p+32]; p += 32
    mac = pk[p:p+64]; p += 64
    c = struct.unpack_from('<i', pk, p)[0]; p += 4; ct = pk[p:p+c]
    b0, b1, b2, b3 = [ob(b, lh) for b in blobs]
    assert hmac.new(b3, ct, 'sha512').digest() == mac, 'HMAC'
    it = 60000 if ver >= 3 else 50000
    k1, iv1 = dk(base + lh, salts[0], it)
    k2, iv2 = dk(base + lh[::-1], salts[1], it)
    k3, iv3 = dk(bytes(a ^ b for a, b in zip(base, lh)), salts[2], it)
    x = aes(ct, k3, iv3)
    x = fd(x, b2, 20 if ver >= 3 else 16)
    x = aes(x, k2, iv2)
    x = bu(x, b1)
    x = aes(x, k1, iv1)
    x = au(x, b0)
    x = zlib.decompress(x, -15)
    n = struct.unpack_from('<i', x)[0]; asm = x[4:4+n]
    assert hashlib.sha256(asm).digest() == stored, 'sha'
    q = 4 + n
    il = so = None
    if q + 4 <= len(x):
        c = struct.unpack_from('<i', x, q)[0]; q += 4; il = x[q:q+c]; q += c
    if q + 4 <= len(x):
        c = struct.unpack_from('<i', x, q)[0]; q += 4; so = x[q:q+c]
    return asm, il, so

def restore(asm, il, so):
    """Rejoue ce que fait le loader au runtime : patchs IL (Jx) + dé-XOR des chaînes (Ux)."""
    a = bytearray(asm)
    if so and len(so) >= 40:
        key = so[:32]; rv, sz = struct.unpack_from('<ii', so, 32)
        for i in range(1, sz): a[rv+i] ^= key[i % 32]
    if il:
        n = struct.unpack_from('<i', il, 0)[0]; p = 4
        for _ in range(n):
            tok, off, ln = struct.unpack_from('<iii', il, p); p += 12
            a[off:off+ln] = il[p:p+ln]; p += ln
    return bytes(a)

if __name__ == '__main__':
    asm, il, so = unpack(sys.argv[1])
    open(sys.argv[2], 'wb').write(restore(asm, il, so)); print('ok')
