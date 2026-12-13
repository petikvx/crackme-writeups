#!/usr/bin/env python3
"""Build the 67-byte block ``v26`` from sub_1401483F0 (padding when len < 67)."""

from __future__ import annotations

import argparse
import sys


def expand(passphrase: bytes) -> bytes:
    """Match ``sub_1401483F0`` loop at ``0x140148500`` (``edx`` starts at ``0xFFFFFFA5``)."""
    v7 = len(passphrase)
    v26 = bytearray(67)
    edx = 0xFFFFFFA5
    for rax in range(67):
        if rax < v7:
            ecx = passphrase[rax]
        else:
            ecx = edx & 0xFF
        v26[rax] = ecx
        edx = (edx + 0x37) & 0xFFFFFFFF
    return bytes(v26)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("passphrase")
    ap.add_argument("--hex", action="store_true")
    args = ap.parse_args()
    data = expand(args.passphrase.encode())
    if args.hex:
        print(data.hex())
    else:
        sys.stdout.buffer.write(data + b"\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())