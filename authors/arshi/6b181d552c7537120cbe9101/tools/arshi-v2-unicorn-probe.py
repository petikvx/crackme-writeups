#!/usr/bin/env python3
"""Probe arshi.exe V2 verification under Unicorn (best-effort).

Loads the PE, stubs PEB/API resolution enough to reach the passphrase check.
Wine crashes on this binary (SEH / anti-analysis); native Windows or this harness
is needed for live checks.

Usage:
  python3 tools/arshi-v2-unicorn-probe.py --pass 'ARSHI-V2-DEC-test'
  python3 tools/arshi-v2-unicorn-probe.py --pass '...' -q
"""

from __future__ import annotations

import argparse
import struct
import sys
from pathlib import Path

import pefile
from unicorn import (
    Uc,
    UC_ARCH_X86,
    UC_HOOK_CODE,
    UC_HOOK_MEM_UNMAPPED,
    UC_MODE_64,
    UC_PROT_ALL,
)
from unicorn.x86_const import (
    UC_X86_REG_MSR,
    UC_X86_REG_RAX,
    UC_X86_REG_RCX,
    UC_X86_REG_RDX,
    UC_X86_REG_RIP,
    UC_X86_REG_RSP,
)

ROOT = Path(__file__).resolve().parents[1]
EXE = ROOT / "original" / "arshi.exe"
IMAGE_BASE = 0x140000000
STACK_BASE = 0x20000000
STACK_SIZE = 0x200000
FAKE_PEB = 0x30000000
CMDLINE = 0x31000000
MSR_GS_BASE = 0xC0000101


def load_pe(uc: Uc, path: Path) -> pefile.PE:
    pe = pefile.PE(str(path))
    img_size = pe.OPTIONAL_HEADER.SizeOfImage
    aligned = (img_size + 0xFFF) & ~0xFFF
    uc.mem_map(IMAGE_BASE, aligned, UC_PROT_ALL)
    for section in pe.sections:
        va = IMAGE_BASE + section.VirtualAddress
        uc.mem_write(va, section.get_data())
    return pe


def setup_gs_peb(uc: Uc) -> None:
    uc.mem_map(FAKE_PEB, 0x10000, UC_PROT_ALL)
    # BeingDebugged = 0 at PEB+2
    uc.mem_write(FAKE_PEB + 2, b"\x00")
    # NtGlobalFlag = 0 at PEB+0xBC (x64)
    uc.mem_write(FAKE_PEB + 0xBC, struct.pack("<I", 0))
    uc.msr_write(MSR_GS_BASE, FAKE_PEB)


def hook_mem_invalid(uc, access, address, size, value, user_data):
    rip = uc.reg_read(UC_X86_REG_RIP)
    print(f"[!] unmapped {access:#x} addr={address:#x} size={size} rip={rip:#x}", file=sys.stderr)
    return False


def hook_code(uc, address, size, user_data):
    hooks: dict = user_data
    if address in hooks:
        uc.reg_write(UC_X86_REG_RIP, hooks[address])


def try_run(passphrase: str, verbose: bool) -> int | None:
    uc = Uc(UC_ARCH_X86, UC_MODE_64)
    pe = load_pe(uc, EXE)
    oep = IMAGE_BASE + pe.OPTIONAL_HEADER.AddressOfEntryPoint
    uc.mem_map(STACK_BASE, STACK_SIZE, UC_PROT_ALL)
    rsp = STACK_BASE + STACK_SIZE - 0x1000
    uc.reg_write(UC_X86_REG_RSP, rsp)
    setup_gs_peb(uc)

    cmd = f"arshi.exe --key {passphrase}\x00".encode("ascii")
    uc.mem_map(CMDLINE, 0x1000, UC_PROT_ALL)
    uc.mem_write(CMDLINE, cmd)

    uc.hook_add(UC_HOOK_MEM_UNMAPPED, hook_mem_invalid)
    uc.hook_add(UC_HOOK_CODE, hook_code, {})

    try:
        uc.emu_start(oep, oep + 0x200000, timeout=5_000_000, count=2_000_000)
    except Exception as exc:
        if verbose:
            print(f"emu stopped: {exc}", file=sys.stderr)
        return None
    return uc.reg_read(UC_X86_REG_RAX)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--pass", dest="passwd", default="test")
    ap.add_argument("-q", action="store_true")
    args = ap.parse_args()
    if not EXE.is_file():
        print(f"missing {EXE}", file=sys.stderr)
        return 1
    ret = try_run(args.passwd, verbose=not args.q)
    if not args.q:
        print(f"pass={args.passwd!r} rax={ret}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())