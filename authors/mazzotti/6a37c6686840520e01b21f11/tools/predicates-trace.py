import ctypes,os,sys,struct,signal
libc=ctypes.CDLL(None,use_errno=True)
libc.ptrace.restype=ctypes.c_long; libc.ptrace.argtypes=[ctypes.c_long,ctypes.c_long,ctypes.c_void_p,ctypes.c_void_p]
PEEK,POKE,CONT,GETREGS,SETREGS,TRACEME,KILL=2,5,7,12,13,0,8
class R(ctypes.Structure):
    _fields_=[(n,ctypes.c_ulonglong) for n in "r15 r14 r13 r12 rbp rbx r11 r10 r9 r8 rax rcx rdx rsi rdi orig_rax rip cs eflags rsp ss fs_base gs_base ds es fs gs".split()]
RETS=[0x389a,0x38cb,0x38fc,0x392d,0x395e,0x398f,0x39c0,0x39f1,0x3a22,0x3a53,0x3a84,0x3ab5,0x3ae6,0x3b17,0x3b48,0x3b79]
def run(binp,inp):
    r,w=os.pipe()
    pid=os.fork()
    if pid==0:
        os.dup2(r,0); os.close(w)
        libc.ptrace(TRACEME,0,None,None)
        os.personality(0x0040000) if hasattr(os,'personality') else None
        os.execv(binp,[binp])
    os.close(r); os.write(w,inp+b"\n"); os.close(w)
    os.waitpid(pid,0)
    # find base from /proc/pid/maps
    base=int([l for l in open(f"/proc/{pid}/maps") if binp in l][0].split('-')[0],16)
    # PIE not yet mapped at exec stop? exec stop: binary mapped.
    saved={}
    for a in RETS:
        addr=base+a
        v=libc.ptrace(PEEK,pid,ctypes.c_void_p(addr),None)&0xffffffffffffffff
        saved[addr]=v
        libc.ptrace(POKE,pid,ctypes.c_void_p(addr),ctypes.c_void_p((v&~0xff)|0xcc))
    res=[]
    regs=R()
    libc.ptrace(CONT,pid,None,None)
    while True:
        _,st=os.waitpid(pid,0)
        if os.WIFEXITED(st) or os.WIFSIGNALED(st): break
        libc.ptrace(GETREGS,pid,None,ctypes.byref(regs))
        a=regs.rip-1
        res.append((a-base,regs.rax&0xff))
        libc.ptrace(POKE,pid,ctypes.c_void_p(a),ctypes.c_void_p(saved[a]))
        regs.rip=a; libc.ptrace(SETREGS,pid,None,ctypes.byref(regs))
        libc.ptrace(12+0,pid,None,ctypes.byref(regs)) if False else None
        # single-step over then reinsert not needed (each site hit once)
        libc.ptrace(CONT,pid,None,None)
    return res
if __name__=="__main__":
    for x in sys.argv[2:]:
        print(x,[(hex(a),v) for a,v in run(sys.argv[1],x.encode())])
