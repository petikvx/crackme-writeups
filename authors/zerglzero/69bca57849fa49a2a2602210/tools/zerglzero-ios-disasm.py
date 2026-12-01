import struct,sys
from capstone import *
d=open('iOSCrackme','rb').read()
ncmds=struct.unpack_from('<I',d,16)[0]; off=32
segs=[];syms=None
for _ in range(ncmds):
    c,s=struct.unpack_from('<II',d,off)
    if c==0x19:
        n=d[off+8:off+24].rstrip(b'\0');vm,vs,fo,fs=struct.unpack_from('<QQQQ',d,off+24);ns=struct.unpack_from('<I',d,off+64)[0]
        o=off+72
        for i in range(ns):
            sn=d[o:o+16].rstrip(b'\0');a,sz,fo2=struct.unpack_from('<QQI',d,o+32);segs.append((sn,a,sz,fo2));o+=80
    if c==2: syms=struct.unpack_from('<IIII',d,off+8)
    off+=s
print(segs)
so,ns,sto,sts=syms
S=[]
for i in range(ns):
    strx,t,sec,desc,val=struct.unpack_from('<IBBHQ',d,so+i*16)
    nm=d[sto+strx:d.index(b'\0',sto+strx)].decode()
    S.append((val,nm))
S.sort()
import pickle;pickle.dump((segs,S),open('s.pkl','wb'))
t=[s for s in segs if s[0]==b'__text'][0]
md=Cs(CS_ARCH_ARM64,CS_MODE_ARM)
code=d[t[3]:t[3]+t[2]]
sd=dict(S)
sy={v:n for v,n in S}
out=open('text.asm','w')
for i in md.disasm(code,t[1]):
    if i.address in sy: out.write('\n%s:\n'%sy[i.address])
    out.write('%x: %s %s\n'%(i.address,i.mnemonic,i.op_str))
