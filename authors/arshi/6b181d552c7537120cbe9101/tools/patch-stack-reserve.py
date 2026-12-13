#!/usr/bin/env python3
"""Bump PE SizeOfStackReserve/Commit for arshi.exe V2 (test harness only).

The verifier uses a very large stack frame + obfuscated calls; some hosts fault
inside ntdll (0xC0000005) before any output. This does NOT patch checks.
"""

from __future__ import annotations

import argparse
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "original" / "arshi.exe"
DEFAULT_OUT = ROOT / "analysis" / "arshi.stack8m.exe"

PE_OFF = 0x3C
OPT_RESERVE_OFF = 0x58  # PE32+ optional header, from optional header start
OPT_COMMIT_OFF = 0x60


def patch(data: bytearray, reserve: int, commit: int) -> None:
    e_lfanew = struct.unpack_from("<I", data, PE_OFF)[0]
    opt = e_lfanew + 24
    magic = struct.unpack_from("<H", data, opt)[0]
    if magic != 0x20B:
        raise SystemExit(f"expected PE32+ (0x20B), got {magic:#x}")
    struct.pack_into("<Q", data, opt + OPT_RESERVE_OFF, reserve)
    struct.pack_into("<Q", data, opt + OPT_COMMIT_OFF, commit)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("-i", "--input", type=Path, default=SRC)
    ap.add_argument("-o", "--output", type=Path, default=DEFAULT_OUT)
    ap.add_argument("--reserve", type=lambda x: int(x, 0), default=0x800000)
    ap.add_argument("--commit", type=lambda x: int(x, 0), default=0x200000)
    args = ap.parse_args()
    data = bytearray(args.input.read_bytes())
    patch(data, args.reserve, args.commit)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(data)
    print(f"wrote {args.output} reserve={args.reserve:#x} commit={args.commit:#x}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())