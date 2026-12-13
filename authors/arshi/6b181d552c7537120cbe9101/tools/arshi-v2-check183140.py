#!/usr/bin/env python3
"""Format gate ``sub_140183140`` from arshi.exe V2 (static reimplementation).

The verifier calls this early on the passphrase length / prefix. It is *not* the
final success check (that is the obfuscated VM in ``sub_140147B50`` /
``sub_140147140``), but it explains decoys and valid shape constraints.

Constants at 0x14050C420 / 0x14050C440 (XOR mask for the 67-byte decoy path).
"""

from __future__ import annotations

import argparse
import struct
from dataclasses import dataclass

MASK_LO = b"-MATRIX-TRAP-INSIIDE-ARSI-V2-MIR"
MASK_HI = b"AND-I-TG0LLED-Y0U-WITH-A-FAKE-Z3"

DECOY_67 = (MASK_LO + MASK_HI + b"AGE").decode("ascii")


def ror64(v: int, n: int) -> int:
    n &= 63
    v &= (1 << 64) - 1
    return ((v >> n) | (v << (64 - n))) & ((1 << 64) - 1)


@dataclass
class GateResult:
    ok: bool
    mix: int | None = None
    kind: str = "none"


def check_183140(data: bytes) -> GateResult:
    """Mirror ``sub_140183140``."""
    n = len(data)
    if n == 36:
        v22 = 0x84222325CBF29CE4
        v24 = 0xCBF29CE484222325
        v26 = 0
        for b in data:
            v25 = b
            v26 = v25 ^ v24
            v22 = ror64(v22 + v25, 57) ^ 0x9E3779B97F4A7C15
            v24 = (0x100000001B3 * (v25 ^ v24)) & ((1 << 64) - 1)
        prefix = b"ARSHI-V2-MIRAGE"
        # Bytes 0..14 must match; 21 octets restants (positions 15..35) libres si préfixe OK.
        prefix_ok = data[:15] == prefix
        if not prefix_ok and v26 != 0xB33F58A7BFEAEAF5:
            return GateResult(False)
        mix = v22 ^ v24 ^ 0xA551DEADC0DE0001
        return GateResult(True, mix=mix, kind="len36")

    if n == 67:
        chunks = [data[i : i + 8] for i in range(0, 64, 8)]
        qwords = [struct.unpack("<Q", c.ljust(8, b"\x00"))[0] for c in chunks]
        lo = qwords[:4]
        hi = qwords[4:]
        mlo = struct.unpack("<4Q", MASK_LO.ljust(32, b"\x00"))
        mhi = struct.unpack("<4Q", MASK_HI.ljust(32, b"\x00"))
        ok_lo = all(a ^ b == 0 for a, b in zip(lo, mlo))
        ok_hi = all(a ^ b == 0 for a, b in zip(hi, mhi))
        if not (ok_lo and ok_hi and data[64:67] == b"AGE"):
            return GateResult(False)
        mix = hi[-1] ^ lo[0] ^ 0xA551DEADC0DE0002
        return GateResult(True, mix=mix, kind="decoy67")

    if n == 34 and data[0] == ord("A") and data[9:12] == b"DEC":
        return GateResult(True, mix=0xA551DEADC0DE0003, kind="len34")

    return GateResult(False)


def main() -> int:
    ap = argparse.ArgumentParser(description="arshi.exe V2 format gate (sub_140183140)")
    ap.add_argument("passphrase", nargs="?", help="passphrase bytes (UTF-8)")
    ap.add_argument("--decoy", action="store_true", help="show 67-byte matrix trap string")
    ap.add_argument("-q", action="store_true")
    args = ap.parse_args()

    if args.decoy:
        print(DECOY_67)
        return 0

    if args.passphrase is None:
        ap.print_help()
        return 1

    data = args.passphrase.encode()
    r = check_183140(data)
    if not args.q:
        print(f"len={len(data)} ok={r.ok} kind={r.kind} mix={r.mix:#x}" if r.mix is not None else f"len={len(data)} ok={r.ok} kind={r.kind}")
    return 0 if r.ok else 1


if __name__ == "__main__":
    raise SystemExit(main())