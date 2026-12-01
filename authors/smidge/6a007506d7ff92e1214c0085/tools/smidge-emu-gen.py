# Émulation unicorn des fonctions mt19937/uniform_int_distribution du binaire (preuve de gen). Usage: python3 tools/smidge-emu-gen.py original/crackme.exe
import sys
sys.path=[p for p in sys.path if p not in ('','.')]
from unicorn import *; from unicorn.x86_const import *
import struct
d=open(sys.argv[1],'rb').read()
pe=struct.unpack_from('<I',d,0x3c)[0]; ns=struct.unpack_from('<H',d,pe+6)[0]; so=struct.unpack_from('<H',d,pe+20)[0]
base=0x140000000
mu=Uc(UC_ARCH_X86,UC_MODE_64)
mu.mem_map(base,0x120000)
for i in range(ns):
    o=pe+24+so+i*40
    vs,va,rs,rp=struct.unpack_from('<IIII',d,o+8)
    mu.mem_write(base+va,d[rp:rp+rs])
mu.mem_map(0x7000000,0x100000); mu.mem_map(0x8000000,0x10000); mu.mem_map(0x9000000,0x10000)
RET=0x8000000
def call(f,*a):
    for r,v in zip([UC_X86_REG_RCX,UC_X86_REG_RDX,UC_X86_REG_R8,UC_X86_REG_R9],a): mu.reg_write(r,v)
    sp=0x70f0000
    mu.mem_write(sp-8,struct.pack('<Q',RET)); mu.reg_write(UC_X86_REG_RSP,sp-8)
    mu.emu_start(f,RET)
    return mu.reg_read(UC_X86_REG_RAX)
mt=0x9000100; dist=0x9000000
call(0x1400b5730,mt,0x43); call(0x1400b58e0,dist,0,0x35)
T=bytes(mu.mem_read(0x1400d3000,55))
print(''.join(chr(T[call(0x1400b5910,dist,mt)&0xffffffff]) for _ in range(10)))
call(0x1400b5730,mt,0x43)
raw=[call(0x1400b5760,mt)&0xffffffff for _ in range(8)]
print(raw)
import importlib.util as u
s=u.spec_from_file_location('s','tools/smidge-solve.py');m=u.module_from_spec(s);s.loader.exec_module(m)
r=m.MT(67);print([r() for _ in range(8)])
print('---')
call(0x1400b5730,mt,0x43); call(0x1400b58e0,dist,0,0x35)
for _ in range(10):
    v=call(0x1400b5910,dist,mt)&0xffffffff
    print(v, struct.unpack('<Q',mu.mem_read(mt+0x9c0,8))[0])
