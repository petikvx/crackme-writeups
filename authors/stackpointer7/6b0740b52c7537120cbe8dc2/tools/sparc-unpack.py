# Dépack du stub RLE : python3 sparc-unpack.py original/sparc_packed_crackme analysis/inner.elf
import sys,struct
d=open(sys.argv[1],'rb').read()
n,off=struct.unpack('>II',d[-8:])
p=d[len(d)-8-off:len(d)-8]
o=bytearray();i=0
while len(o)<n and i<len(p):
    if p[i]==0xe1: o+=bytes([p[i+2]])*p[i+1]; i+=3
    else: o.append(p[i]); i+=1
open(sys.argv[2],'wb').write(o)
print(n,off,len(p),len(o))
