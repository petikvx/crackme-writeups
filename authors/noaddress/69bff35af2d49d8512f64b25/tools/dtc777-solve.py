#!/usr/bin/env python3
"""Dying To Code 777 (noaddress) - solveur par emulation Unicorn.
Env cache : C4tCh_m3=_1F_y0U_c4N ; bucket temporel contenant 1999-01-01 23:00 UTC (KUSER_SHARED_DATA).
Serial = 20 chars base32 custom (2 accumulateurs 50 bits, structure triangulaire 5 bits/char) + 5 chars de checksum.
Usage : python3 dtc777-solve.py [--check SERIAL]
"""

import pefile,struct,sys,datetime
from unicorn import *
from unicorn.x86_const import *
import os
EXE=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','original','dtc777.exe')
def run(serial, env=None, when=datetime.datetime(1999,1,1,23,0,0), trace=False):
    p=pefile.PE(EXE); base=p.OPTIONAL_HEADER.ImageBase
    mu=Uc(UC_ARCH_X86,UC_MODE_64)
    mu.mem_map(base,0x10000); mu.mem_write(base,p.get_memory_mapped_image()[:0x10000])
    STUB=0x50000000; mu.mem_map(STUB,0x1000); mu.mem_write(STUB,b'\xc3'*0x1000)
    names={}; i=0
    for d in p.DIRECTORY_ENTRY_IMPORT:
        for imp in d.imports:
            a=STUB+i*16; names[a]=imp.name.decode(); mu.mem_write(imp.address,struct.pack('<Q',a)); i+=1
    mu.mem_map(0x7ffe0000,0x1000)
    ft=int((when-datetime.datetime(1601,1,1)).total_seconds()*10**7)
    mu.mem_write(0x7ffe0014,struct.pack('<QI',ft,ft>>32)) # low,high,high2
    mu.mem_map(0x60000000,0x100000); sp=0x60000000+0xff000; mu.reg_write(UC_X86_REG_RSP,sp)
    mu.mem_write(sp,struct.pack('<Q',STUB+0xff0))
    CMD=0x61000000; mu.mem_map(CMD,0x1000); mu.mem_write(CMD,b'dtc777.exe '+serial+b'\0')
    out=[]; envq=[]
    def hook(mu,addr,size,u):
        if addr==STUB+0xff0: mu.emu_stop(); return
        n=names.get(addr)
        if not n: return
        rcx=mu.reg_read(UC_X86_REG_RCX); rdx=mu.reg_read(UC_X86_REG_RDX); r8=mu.reg_read(UC_X86_REG_R8); r9=mu.reg_read(UC_X86_REG_R9)
        ret=0
        if n=='GetCommandLineA': ret=CMD
        elif n=='GetStdHandle': ret=7
        elif n=='WriteFile':
            out.append(bytes(mu.mem_read(rdx,r8))); 
            if r9: mu.mem_write(r9,struct.pack('<I',r8))
            ret=1
        elif n=='GetEnvironmentVariableA':
            nm=bytes(mu.mem_read(rcx,64)).split(b'\0')[0]; envq.append(nm)
            if env is None: ret=0
            else: mu.mem_write(rdx,env+b'\0'); ret=len(env)
        elif n=='ExitProcess': out.append(b'[exit %d]'%rcx); mu.emu_stop(); return
        elif n=='ReadFile': ret=0
        mu.reg_write(UC_X86_REG_RAX,ret)
    mu.hook_add(UC_HOOK_CODE,hook,begin=STUB,end=STUB+0x1000)
    try: mu.emu_start(base+p.OPTIONAL_HEADER.AddressOfEntryPoint,0,count=50_000_000)
    except UcError as e: out.append(b'[err %s rip=%x]'%(str(e).encode(),mu.reg_read(UC_X86_REG_RIP)))
    return b''.join(out),envq

import unicorn as _u
from unicorn.x86_const import *
ENV=b'_1F_y0U_c4N'
CS=b'8k2m9x4q5p7dv3r6twfycjnbghazsue1'
_orig=_u.Uc.emu_start
def probe(s, cmp_addr, tgt_reg):
    res={}
    def es(self,b,e,timeout=0,count=0):
        def fix(mu,a,sz,x):  # force le checksum (index>=20) a la valeur attendue
            rsi=mu.reg_read(UC_X86_REG_RSI); ra=mu.reg_read(UC_X86_REG_RAX)
            mu.mem_write(rsi+ra,bytes([mu.reg_read(UC_X86_REG_RCX)&0xff]))
        def fin(mu,a,sz,x):
            rsi=mu.reg_read(UC_X86_REG_RSI); r8=mu.reg_read(UC_X86_REG_R8)
            res['acc']=struct.unpack('<Q',bytes(mu.mem_read(rsi+r8*8+0x50,8)))[0]
            res['t']=mu.reg_read(tgt_reg); res['chk']=bytes(mu.mem_read(rsi+20,5))
        self.hook_add(_u.UC_HOOK_CODE,fix,begin=0x1400026c2,end=0x1400026c2)
        self.hook_add(_u.UC_HOOK_CODE,fin,begin=cmp_addr,end=cmp_addr)
        return _orig(self,b,e,timeout,count)
    _u.Uc.emu_start=es
    try: run(bytes(s),env=ENV)
    finally: _u.Uc.emu_start=_orig
    return res
def solve():
    s=bytearray(b'8'*25)
    for lo,addr,reg in ((0,0x140002c87,UC_X86_REG_R11),(10,0x140002d4a,UC_X86_REG_RCX)):
        T=probe(s,addr,reg)['t']
        for i in range(lo,lo+10):
            m=(1<<(5*(i-lo+1)))-1
            for c in CS:
                s[i]=c; r=probe(s,addr,reg)
                if (r['acc']^T)&m==0: break
    return bytes(s[:20])+probe(s,0x140002d4a,UC_X86_REG_RCX)['chk']
if __name__=='__main__':
    if len(sys.argv)>2 and sys.argv[1]=='--check':
        print(run(sys.argv[2].encode(),env=ENV)[0].decode().strip()); sys.exit(0)
    k=solve(); print(k.decode()); print(run(k,env=ENV)[0].decode().strip())
