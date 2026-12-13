#!/usr/bin/env python3
"""Solveur « nxp's NoMoreJokes » (NMJ.exe, PE64 MSVC).

TLS (DLL_PROCESS_ATTACH) pose une table de 22 indices ; le check XOR chaque octet
du contenu du flag avec (3*i + 53) et compare à .rdata.

Usage : ./nomorejokes-solve.py [-q] [--check original/NMJ.exe]
"""
from __future__ import annotations

import argparse
import struct
import subprocess
import shutil
from pathlib import Path

# dword_140034350..364 — rempli par TlsCallback_0 (voir write-up)
_TLS_DWORDS = (34671107, 134287369, 235339791, 336397845, 68357125)
_TLS_WORD = 4619
# byte_140022638 (22 octets attendus après XOR)
_EXPECTED = bytes(
    [106, 79, 11, 13, 30, 27, 47, 46, 35, 36, 36, 103, 45, 108, 0, 83, 23, 27, 52, 13, 69, 26]
)


def _index_table() -> bytes:
    buf = bytearray()
    for v in _TLS_DWORDS:
        buf += struct.pack("<I", v)
    buf += struct.pack("<H", _TLS_WORD)
    assert len(buf) == 22
    return bytes(buf)


def punchline() -> str:
    indices = _index_table()
    inner = ["?"] * 22
    for i in range(22):
        key = (3 * i + 53) & 0xFF
        ch = _EXPECTED[i] ^ key
        inner[indices[i]] = chr(ch)
    return "CMO{" + "".join(inner) + "}"


def main() -> None:
    ap = argparse.ArgumentParser(description="NoMoreJokes — reconstruit le punchline CMO{...}")
    ap.add_argument("-q", action="store_true", help="n'affiche que le flag")
    ap.add_argument(
        "--check",
        metavar="EXE",
        nargs="?",
        const="original/NMJ.exe",
        help="vérifie avec Wine (défaut: original/NMJ.exe)",
    )
    args = ap.parse_args()

    flag = punchline()
    print(flag if args.q else f"punchline={flag}")

    if args.check:
        root = Path(__file__).resolve().parents[1]
        exe = Path(args.check)
        if not exe.is_absolute():
            exe = root / exe
        wine = shutil.which("wine") or shutil.which("wine64") or "wine"
        proc = subprocess.run(
            ["xvfb-run", "-a", wine, str(exe)],
            input=flag + "\n",
            capture_output=True,
            text=True,
            timeout=60,
        )
        out = proc.stdout + proc.stderr
        ok = "Exactly" in out
        print("OK" if ok else "KO", "|", [ln for ln in out.splitlines() if "Exactly" in ln or "Tough" in ln])


if __name__ == "__main__":
    main()