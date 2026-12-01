"""Recon : émule la fonction transform() de enigma_crackme_linux sous Unicorn (analysis/extracted/ = unzip -P crackmes.one original/enigma_crackme.zip)."""
from unicorn import *
from unicorn.x86_const import *
import random
B='analysis/extracted/enigma_crackme_linux'  # lancer depuis le dossier du challenge
d=open(B,'rb').read()
def mk():
    mu=Uc(UC_ARCH_X86,UC_MODE_64)
    mu.mem_map(0x400000,0xc0000)
    mu.mem_write(0x400000,d[:0xae0e0]); mu.mem_write(0x4af0e0,d[0xae0e0:0xae0e0+0x5940])
    mu.mem_map(0x7000000,0x100000)
    ga=(0x40a240^0xa5a5a5a5)&0xffffffff
    gb=((((0x40a240^0xa5a5a5a5)*0x41c64e6d)+0x3039)&0xffffffff)^0x9e3779b9
    mu.mem_write(0x4b4a70,ga.to_bytes(4,'little')+gb.to_bytes(4,'little'))
    mu.mem_map(0x9999000,0x1000); mu.mem_write(0x9999990,b'\x90')
    return mu
mu=mk()
def T(x):
    sp=0x7080000
    mu.mem_write(sp,(0x9999990).to_bytes(8,'little'))
    mu.reg_write(UC_X86_REG_RSP,sp); mu.reg_write(UC_X86_REG_RDI,x)
    mu.emu_start(0x40a230,0x9999990,count=2000000)
    return mu.reg_read(UC_X86_REG_EAX)
if __name__=='__main__':
    print(hex(T(0xfdbd05be)))
    r=random.Random(1)
    a,b=r.getrandbits(32),r.getrandbits(32)
    print(hex(T(a)^T(b)^T(a^b)^T(0)), hex(T(0)),hex(T(1)),hex(T(2)),hex(T(3)))
    print(hex(T(a)),hex((T(a+1)-T(a))&0xffffffff))
