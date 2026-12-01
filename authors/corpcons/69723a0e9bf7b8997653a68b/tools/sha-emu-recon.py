import pefile
from unicorn import *
from unicorn.x86_const import *
import sys,os
f=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','original','CrackMePlease.exe')
p=pefile.PE(f);B=p.OPTIONAL_HEADER.ImageBase
img=p.get_memory_mapped_image()
u=Uc(UC_ARCH_X86,UC_MODE_64)
sz=(len(img)+0xfff)&~0xfff
u.mem_map(B,sz+0x1000);u.mem_write(B,img)
u.mem_map(0x7f0000000,0x200000);u.mem_map(0x600000000,0x100000)
rsp=0x7f0000000+0x180000
RET=0x600000000;u.mem_write(RET,b'\xf4')
rsp-=8;u.mem_write(rsp,RET.to_bytes(8,'little'))
u.reg_write(UC_X86_REG_RSP,rsp)
u.mem_map(0x620000000,0x10000);u.msr_write(0xC0000101,0x620000000)
out=0x7f0000000+0x1c0000
u.reg_write(UC_X86_REG_RCX,out)

stubs={}
heap=[0x610000000]
u.mem_map(0x610000000,0x800000)
sb=0x600001000
for e in p.DIRECTORY_ENTRY_IMPORT:
    for i in e.imports:
        a=sb;sb+=16
        u.mem_write(a,b'\xc3');stubs[a]=i.name.decode() if i.name else '?'
        u.mem_write(i.address,a.to_bytes(8,'little'))
def hc(uc,addr,size,ud):
    n=stubs.get(addr)
    if n is None: return
    if n=='GetModuleHandleA': uc.reg_write(UC_X86_REG_RAX,B)
    elif n=='GetProcessHeap': uc.reg_write(UC_X86_REG_RAX,0x1234)
    elif n in ('HeapValidate','HeapSize','HeapFree'): uc.reg_write(UC_X86_REG_RAX,1)
    elif n=='HeapAlloc':
        sz=uc.reg_read(UC_X86_REG_R8);uc.reg_write(UC_X86_REG_RAX,heap[0]);heap[0]+=(sz+31)&~15
    else: uc.reg_write(UC_X86_REG_RAX,0)
u.hook_add(UC_HOOK_CODE,hc,begin=0x600001000,end=sb)
iat=B+0x382000
def hook(uc,addr,size,ud):
    pass
rec=[0,None,None]
def hb(uc,a,sz,ud):
    rb=uc.reg_read(UC_X86_REG_RBP)
    rec[0]+=1
    if rec[0]==1: rec[2]=bytes(uc.mem_read(rb+8,24))
    H=[int.from_bytes(uc.mem_read(rb+8+4*i,4),'little') for i in range(8)]
    W=[int.from_bytes(uc.mem_read(rb+0x284+0x20*i,4),'little') for i in range(8)]
    rec[1]=''.join('%08x'%((h+w)&0xffffffff) for h,w in zip(H,W))
u.hook_add(UC_HOOK_CODE,hb,begin=0x140124058,end=0x140124059)
try:
    u.emu_start(B+0x1234d0-0x1000+0x1000-0x0 if False else 0x1401234d0,RET,count=4000000000)
except UcError as e:
    print('err',e,hex(u.reg_read(UC_X86_REG_RIP)),len(img),hex(sz))
s=bytes(u.mem_read(out,32));print(s)
ln=int.from_bytes(s[16:24],'little');cap=int.from_bytes(s[24:32],'little');print(ln,cap)
if cap>15: ptr=int.from_bytes(s[:8],'little');print(bytes(u.mem_read(ptr,ln)))
else: print(s[:ln])
print(hex(u.reg_read(UC_X86_REG_RIP)),hex(u.reg_read(UC_X86_REG_RAX)))

print(rec[0],rec[1])
