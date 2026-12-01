#!/usr/bin/env python3
"""Keygen Smidge's crackme : password = user + gen + reverse(user).

gen = 10 chars de la table T, tirés par mt19937(67) + uniform_int_distribution<int>(0,53)
(méthode libstdc++ "nearly divisionless").  Défaut : user = petik.
"""
import argparse, subprocess, sys, os

T = "qMaZxBnYpDkRuHcJwFtLsAeVg iPmXrCyNdKoUfQhTjWlEbSvGzIO:!"  # .data 0x1400d3000 (offset fichier 0xd1e00)

class MT:
    def __init__(s, seed):
        s.m = [seed & 0xffffffff]
        for i in range(1, 624):
            s.m.append((1812433253 * (s.m[-1] ^ (s.m[-1] >> 30)) + i) & 0xffffffff)
        s.i = 624
    def __call__(s):
        if s.i >= 624:
            m = s.m
            for k in range(624):
                y = (m[k] & 0x80000000) | (m[(k + 1) % 624] & 0x7fffffff)
                m[k] = m[(k + 397) % 624] ^ (y >> 1) ^ (0x9908b0df if y & 1 else 0)
            s.i = 0
        y = s.m[s.i]; s.i += 1
        y ^= y >> 11; y ^= (y << 7) & 0x9d2c5680
        y ^= (y << 15) & 0xefc60000; y ^= y >> 18
        return y

def gen(n=10, seed=67, hi=53):
    r = MT(seed); rng = hi + 1; out = ""
    for _ in range(n):
        prod = r() * rng; low = prod & 0xffffffff
        if low < rng:
            thr = (-rng & 0xffffffff) % rng
            while low < thr:
                prod = r() * rng; low = prod & 0xffffffff
        out += T[prod >> 32]
    return out

def password(user):
    return user + gen() + user[::-1]

if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--user", default="petik")
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", metavar="EXE", help="vérifie contre le binaire (wine64)")
    a = ap.parse_args()
    pw = password(a.user)
    print(pw if a.q else f"user={a.user!r} password={pw!r}")
    if a.check:
        env = dict(os.environ, PATH=os.environ["PATH"] + ":/usr/lib/wine")
        o = subprocess.run(["xvfb-run", "-a", "wine64", a.check], input=f"{a.user}\n{pw}\n",
                           capture_output=True, text=True, env=env, timeout=60).stdout
        print(o)
        sys.exit(0 if "Access denied" not in o else 1)
