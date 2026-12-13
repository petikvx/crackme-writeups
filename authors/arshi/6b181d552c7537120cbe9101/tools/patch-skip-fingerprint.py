#!/usr/bin/env python3
"""Research build: skip sub_140142120 fingerprint call at 0x140148411.

Replaces the 5-byte `call` with `xor rax, rax` + 2 NOPs. Does NOT solve the crackme;
only tests whether startup crash is in the env fingerprint.
"""

from __future__ import annotations

import argparse
from pathlib import Path

import pefile

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "original" / "arshi.exe"
OUT = ROOT / "analysis" / "arshi.skipfp.exe"
CALL_VA = 0x140148411
PATCH = bytes([0x48, 0x31, 0xC0, 0x90, 0x90])  # xor rax,rax; nop; nop


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("-i", "--input", type=Path, default=SRC)
    ap.add_argument("-o", "--output", type=Path, default=OUT)
    args = ap.parse_args()
    pe = pefile.PE(args.input)
    off = pe.get_offset_from_rva(CALL_VA - pe.OPTIONAL_HEADER.ImageBase)
    data = bytearray(args.input.read_bytes())
    if data[off : off + 5] != bytes([0xE8, 0x0A, 0x9D, 0xFF, 0xFF]):
        raise SystemExit(f"unexpected bytes at {off:#x}: {data[off:off+5].hex()}")
    data[off : off + 5] = PATCH
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(data)
    print(f"wrote {args.output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())