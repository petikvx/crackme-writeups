import struct, os, sys
from unicorn import *
from unicorn.x86_const import *
data=open('/tmp/sbn/ShouldBeNormal','rb').read()
R=lambda n:getattr(sys.modules[__name__],'x',None)
mu=Uc(UC_ARCH_X86,UC_MODE_64)
mu.mem_map(0x400000,0x5000)
mu.mem_write(0x400000,data[:0x155d]); mu.mem_write(0x401000,data[0x1000:0x2000]); mu.mem_write(0x402000,data[0x2000:0x2138]); mu.mem_write(0x403df8,data[0x2df8:0x2df8+0x230])
mu.mem_map(0x405000,0x61000); mu.mem_write(0x405000,data[0xd000:0xd000+0x61000])
STK=0x7ff00000; mu.mem_map(STK,0x100000); ARG=0x7fe00000; mu.mem_map(ARG,0x1000)
mu.mem_map(0xdead0000,0x1000); mu.mem_write(0xdead0000,b'\xf4')
mu.mem_map(0x7fd00000,0x1000); mu.mem_write(0x7fd00000,struct.pack('<QQ',ARG,ARG+5))
mu.mem_write(ARG,b'prog\0'+b'a'*11+b'\0')
sp=STK+0x80000-0x40
mu.mem_write(sp,struct.pack('<QQQQ',2,ARG,ARG+5,0)); mu.reg_write(UC_X86_REG_RSP,sp)
mu.mem_map(0x7f000000,0x1000)
mu.mem_write(0x403fd8,struct.pack('<Q',0x7f000030))
for i,n in enumerate((0x7f000000,0x7f000010,0x7f000020)): mu.mem_write(0x404000+i*8,struct.pack('<Q',n))
def rd(a):
    s=b''
    while True:
        c=bytes(mu.mem_read(a,1))
        if c==b'\0':return s
        s+=c;a+=1
out=[]
def hk(uc,addr,size,_):
    if addr==0x7f000030:
        m=uc.reg_read(UC_X86_REG_RDI); uc.reg_write(UC_X86_REG_RDI,uc.reg_read(UC_X86_REG_RSI)); uc.reg_write(UC_X86_REG_RSI,uc.reg_read(UC_X86_REG_RDX))
        nsp=STK+0x70000-8; uc.mem_write(nsp,struct.pack('<Q',0xdead0000)); uc.reg_write(UC_X86_REG_RSP,nsp)
        uc.reg_write(UC_X86_REG_RIP,m); uc.emu_stop(); return
    if 0x7f000000<=addr<0x7f000030:
        w=(addr-0x7f000000)//16; rdi=uc.reg_read(UC_X86_REG_RDI)
        if w==1: uc.reg_write(UC_X86_REG_RAX,len(rd(rdi)))
        elif w==0: out.append(('puts',rd(rdi)))
        ret=struct.unpack('<Q',uc.mem_read(uc.reg_read(UC_X86_REG_RSP),8))[0]
        uc.reg_write(UC_X86_REG_RSP,uc.reg_read(UC_X86_REG_RSP)+8); uc.reg_write(UC_X86_REG_RIP,ret)
mu.hook_add(UC_HOOK_CODE,hk)
def sc(uc,_):
    r=lambda x:uc.reg_read(x); n=r(UC_X86_REG_RAX)
    if n==2: uc.reg_write(UC_X86_REG_RAX,3)
    elif n==0:
        d=open('/proc/self/status','rb').read().replace(b'python3',b'ShouldBeNormal',1)[:0x400]; uc.mem_write(r(UC_X86_REG_RSI),d); uc.reg_write(UC_X86_REG_RAX,len(d))
    else: uc.reg_write(UC_X86_REG_RAX,0)
mu.hook_add(UC_HOOK_INSN,sc,None,1,0,UC_X86_INS_SYSCALL)
def cmph(uc,addr,size,_):
    if addr==0x40f768: out.append(('cmp',uc.reg_read(UC_X86_REG_EAX),uc.reg_read(UC_X86_REG_EDX)))
mu.hook_add(UC_HOOK_CODE,cmph,None,0x40f768,0x40f768)
def regs(uc,addr,size,_):
    r13=uc.reg_read(UC_X86_REG_R13)
    out.append(('regs',struct.unpack('<16Q',uc.mem_read(r13,128))))
mu.hook_add(UC_HOOK_CODE,regs,None,0x40efcf,0x40efcf)
def dh(uc,addr,size,_):
    r13=uc.reg_read(UC_X86_REG_R13); rbx=uc.reg_read(UC_X86_REG_RBX)
    out.append(('disp',rbx,bytes(uc.mem_read(rbx,8)),struct.unpack('<16Q',uc.mem_read(r13,128))))
mu.hook_add(UC_HOOK_CODE,dh,None,0x406291,0x406291)
try: mu.emu_start(0x424ae0,0xdead0000)
except UcError as e: print('err',e)
MAIN=mu.reg_read(UC_X86_REG_RIP)
out.clear()
def run(pw,want='all'):
    r,w=os.pipe()
    pid=os.fork()
    if pid==0:
        import pickle
        os.close(r)
        mu.mem_write(ARG+5,pw.encode()+b'\0')
        try: mu.emu_start(MAIN,0xdead0000,count=20000000)
        except UcError as e: out.append(('err',str(e)))
        out.append(('mem',bytes(mu.mem_read(0x414f00,0x400))))
        os.write(w,pickle.dumps(out)); os._exit(0)
    os.close(w)
    b=b''
    while True:
        c=os.read(r,1<<20)
        if not c:break
        b+=c
    os.waitpid(pid,0)
    import pickle
    return pickle.loads(b)
def hashof(pw):
    for o in run(pw):
        if o[0]=='cmp': return o[1],o[2]
if __name__=='__main__':
    print(hex(MAIN)); print(hashof('a'*11))
