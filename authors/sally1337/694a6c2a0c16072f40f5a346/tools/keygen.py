#!/usr/bin/env python3
"""Keygen - sally1337 « Nexus! V2 » (crackmes.one 694a6c2a0c16072f40f5a346).
Usage : python3 keygen.py <username>"""
import sys
M32,M64=0xffffffff,(1<<64)-1
ror=lambda x,n:((x>>n)|(x<<(32-n)))&M32
def keygen(name):
    h=0xfedcba9876543210
    for c in name.encode():
        x=(((h<<7)|(h>>57))&M64)^c
        x=((((x<<11)&M64)^(x>>53))+0x9e3779b97f4a7c15)&M64
        x^=x>>33
        h=((x*0x85ebca6b)&M64)^(x>>32)
    h^=0xdeadbeefcafebabe; lo,hi=h&M32,h>>32
    w=[ror(ror(lo^0x73,19)^0x6f,25),ror(ror(hi^0x6f,19)^0x6d,25),
       ror(ror(lo^0x61,19)^0x6b,25),ror(ror(hi^0x41,19)^0x65,25)]
    for i in range(4):                                   # sub_140001A50
        x=w[i]
        for c in b'somerandomkeydatazzz':
            x=((ror(x,31)^c)+0x9e3779b9)&M32; x^=x>>16
        w[i]=x
    T=b'somerandomkeydatazzzzzzzAMOTHERK'
    S=[((i^T[i&31])*0x89)&0xff for i in range(256)]     # S-box
    w=[(S[x>>24]<<24)|(S[(x>>16)&255]<<16)|(S[(x>>8)&255]<<8)|S[x&255] for x in w]
    D=lambda x:(x*0xdeadbeef)&M32
    k=[((((w[3]<<16)&M32)^D(w[1])^w[0])+0x730000&M32)^0xaa,
       ((((w[0]<<16)&M32)^D(w[2])^w[1])+0x6f0000&M32)^0xee,
       ((((w[1]<<16)&M32)^D(w[3])^w[2])+0x610000&M32)^0x22,
       ((((w[2]<<16)&M32)^D(w[0])^w[3])+0x410000&M32)^0x66]
    return '-'.join('%08X'%x for x in k)
if __name__=='__main__': print(keygen(sys.argv[1] if len(sys.argv)>1 else 'petik'))
