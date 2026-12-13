#!/usr/bin/env python3
"""Solver for « nxp's NoMoreJokes » (NMJ.exe, PE64 MSVC).

On DLL_PROCESS_ATTACH, a TLS callback installs a 22-byte index table. The checker
XORs each flag body byte with (3*i + 53) and compares against .rdata.

Usage:
    ./nomorejokes-solve-en.py [-q] [--check [original/NMJ.exe]]
"""
from __future__ import annotations

import argparse
import struct
import subprocess
import shutil
from pathlib import Path

# dword_140034350..364 — filled by TlsCallback_0 (see README)
_TLS_DWORDS = (34671107, 134287369, 235339791, 336397845, 68357125)
_TLS_WORD = 4619
# byte_140022638 (22 expected bytes after XOR)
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
    ap = argparse.ArgumentParser(description="NoMoreJokes — rebuild the CMO{...} punchline")
    ap.add_argument("-q", action="store_true", help="print only the flag")
    ap.add_argument(
        "--check",
        metavar="EXE",
        nargs="?",
        const="original/NMJ.exe",
        help="verify with Wine (default: original/NMJ.exe)",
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
        print(
            "OK" if ok else "FAIL",
            "|",
            [ln for ln in out.splitlines() if "Exactly" in ln or "Tough" in ln],
        )


if __name__ == "__main__":
    main()