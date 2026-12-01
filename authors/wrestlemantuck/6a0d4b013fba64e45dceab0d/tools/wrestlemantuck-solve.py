#!/usr/bin/env python3
"""Keygen — wrestlemantuck's Medium Crackme (MyCrackme.dll, .NET).

serial = SHA256( [b ^ ((0x5A + i) & 0xFF) for i, b in enumerate(user.utf8)] )[:8] en hex majuscule (16 chars).
Le nom doit faire >= 4 caractères (sinon le crackme répond toujours « Access Denied »).

  ./wrestlemantuck-solve.py                # user = petik
  ./wrestlemantuck-solve.py -u petik -q    # serial seul
  ./wrestlemantuck-solve.py --check [--dll chemin/MyCrackme.dll]   # test live via dotnet
"""
import argparse, hashlib, os, shutil, subprocess, sys, tempfile

K = 0x5A


def keygen(user: str) -> str:
    if len(user) < 4:
        raise ValueError("user >= 4 caractères requis")
    b = bytes((c ^ ((K + i) & 0xFF)) for i, c in enumerate(user.encode()))
    return hashlib.sha256(b).digest()[:8].hex().upper()


def check(user: str, serial: str, dll: str) -> str:
    d = tempfile.mkdtemp()
    src = os.path.dirname(os.path.abspath(dll))
    shutil.copy(os.path.join(src, "MyCrackme.runtimeconfig.json"), d)
    # copie TEMPORAIRE : AssemblyRef 10.0.0.0 -> 8.0.0.0 (pas de runtime .NET 10 ici) ; original intact
    data = open(os.path.join(src, "MyCrackme.dll"), "rb").read()
    ver10 = b"\x0a\x00\x00\x00\x00\x00\x00\x00"
    assert data.count(ver10) >= 6
    open(os.path.join(d, "MyCrackme.dll"), "wb").write(data.replace(ver10, b"\x08" + ver10[1:]))
    cfg = os.path.join(d, "MyCrackme.runtimeconfig.json")
    s = open(cfg).read().replace("net10.0", "net8.0").replace("10.0.0", "8.0.0")
    open(cfg, "w").write(s)
    r = subprocess.run(["dotnet", os.path.join(d, "MyCrackme.dll")], input=f"{user}\n{serial}\n",
                       capture_output=True, text=True, timeout=60)
    shutil.rmtree(d)
    return r.stdout + r.stderr


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("-u", "--user", default="petik")
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--dll", default=os.path.join(os.path.dirname(os.path.abspath(__file__)),
                    "..", "analysis", "extract", "wrestlecrackme", "MyCrackme.dll"))
    a = ap.parse_args()
    s = keygen(a.user)
    print(s if a.q else f"user={a.user} serial={s}")
    if a.check:
        print(check(a.user, s, a.dll))
