#!/usr/bin/env python3
# Vérifie le keygen en exécutant la vraie routine 0x402567 du binaire sous Unicorn
import sys, struct
from unicorn import *
from unicorn.x86_const import *
sys.path.insert(0, __file__.rsplit("/", 1)[0])
from importlib import import_module
kg = import_module("form3-keygen")
d = open(__file__.rsplit("/", 2)[0] + "/original/Form3.exe", "rb").read()
mu = Uc(UC_ARCH_X86, UC_MODE_32)
mu.mem_map(0x400000, 0x10000); mu.mem_map(0x100000, 0x10000)
mu.mem_write(0x401000, d[0x200:0x200 + 0xe49]); mu.mem_write(0x402000, d[0x1200:0x1200 + 0xd12])
STUB = 0x403800
mu.mem_write(0x40193c, struct.pack("<I", STUB))
mu.mem_write(0x402535, b"")
def hook(uc, addr, size, _):
    if addr == STUB:
        esp = uc.reg_read(UC_X86_REG_ESP); ret, p = struct.unpack("<II", uc.mem_read(esp, 8))
        n = 0
        while uc.mem_read(p + n, 1)[0]: n += 1
        uc.reg_write(UC_X86_REG_EAX, n); uc.reg_write(UC_X86_REG_ESP, esp + 8); uc.reg_write(UC_X86_REG_EIP, ret)
mu.hook_add(UC_HOOK_CODE, hook)
def run(fn, args):
    esp = 0x10f000; mu.mem_write(esp, struct.pack("<I" + "I" * len(args), 0x403900, *args))
    mu.reg_write(UC_X86_REG_ESP, esp); mu.emu_start(fn, 0x403900)
run(0x402535, [])                       # construit l'alphabet
ok = True
for name in sys.argv[1:] or ["petik", "a-b c", "Etienne2026", "crackmes.one"]:
    mu.mem_write(0x40116c, name.encode() + b"\0")
    run(0x402567, [0x40116c, 0x40113e, 0x40136c])
    out = bytes(mu.mem_read(0x40136c, 64)).split(b"\0")[0].decode()
    print(name, out, out == kg.serial(name)); ok &= out == kg.serial(name)
sys.exit(0 if ok else 1)
