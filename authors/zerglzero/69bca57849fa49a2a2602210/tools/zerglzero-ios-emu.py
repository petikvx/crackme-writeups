#!/usr/bin/env python3
"""Preuve : exécute (Unicorn arm64) les stages 1,3,4,5 du Mach-O d'origine (extrait de l'IPA)
sur la clé donnée ; les stubs ObjC (length / characterAtIndex: / retain / release) sont hookés.
Usage: zerglzero-ios-emu.py <IPA> <key>"""
import sys, zipfile
from unicorn import *
from unicorn.arm64_const import *
ipa, key = sys.argv[1], sys.argv[2].encode()
m = zipfile.ZipFile(ipa).read("Payload/iOSCrackme.app/iOSCrackme")
BASE = 0x100000000
mu = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
mu.mem_map(BASE, 0x14000); mu.mem_write(BASE, m[:0x10000])   # __TEXT + __DATA : vmaddr-BASE == fileoff
mu.mem_map(0x7f000000, 0x10000)
STUB = {0x1000063cc: 'ret', 0x1000063c0: 'nop', 0x100006840: 'len', 0x100006620: 'chr'}
def hook(uc, addr, size, _):
    k = STUB.get(addr)
    if not k: return
    if k == 'len': uc.reg_write(UC_ARM64_REG_X0, len(key))
    if k == 'chr': uc.reg_write(UC_ARM64_REG_X0, key[uc.reg_read(UC_ARM64_REG_X2)])
    uc.reg_write(UC_ARM64_REG_PC, uc.reg_read(UC_ARM64_REG_X30))
mu.hook_add(UC_HOOK_CODE, hook)
res = {}
for n, a in (("stage1", 0x100005de8), ("stage3", 0x100005fe4), ("stage4", 0x100006060), ("stage5", 0x1000060ec)):
    mu.reg_write(UC_ARM64_REG_SP, 0x7f008000); mu.reg_write(UC_ARM64_REG_X30, 0x7f000000)
    mu.reg_write(UC_ARM64_REG_X2, 0)
    mu.mem_write(0x7f000000, b"\x1f\x20\x03\xd5")
    mu.emu_start(a, 0x7f000000, count=100000)
    res[n] = mu.reg_read(UC_ARM64_REG_X0) & 0xff
    print(n, res[n])
sys.exit(0 if all(res.values()) else 1)
