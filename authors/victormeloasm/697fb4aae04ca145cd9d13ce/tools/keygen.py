
import sys
from z3 import *
MASK=(1<<64)-1
PRIME=0x100000001b3
A1=0x9e3779b185ebca87
C1=0xc2b2ae3d27d4eb4f
K_babe=0x1337f00dcafebabe
K_2ea0=0x2ea07040acdb444c
K_56e5=0x56e57f5f77891a00
TARGET=0xb9229933597558c9
SEED=0x14650fb0739d0383

def fnv1a(data, seed):
    h=seed
    for b in data:
        h=((h^b)*PRIME)&MASK
    return h

def va_vb(name):
    nb=name.encode()
    hA=fnv1a(nb, SEED)
    VA=hA ^ 0xa3b1957c4d2e1901
    hB=fnv1a(nb[::-1], SEED)
    VB=hB ^ 0xc0d0e0f112233445
    return VA&MASK, VB&MASK

def smix_part(v):  # two steps (xorshift-mul)*2, no final fold
    x=(LShR(v,33)^v)*A1
    y=(LShR(x,29)^x)*C1
    return y
def smix_full(v):
    x=(LShR(v,33)^v)*A1
    y=(LShR(x,29)^x)*C1
    return LShR(y,32)^y

def gen(name):
    VA,VB=va_vb(name)
    r9=BitVec('r9',64); r14=BitVec('r14',64)
    mixedVA=smix_part(BitVecVal(VA,64))
    mixedVB=smix_part(BitVecVal(VB,64))
    R9 = r9 ^ mixedVA
    fA = LShR(mixedVA,32) ^ R9
    R14 = r14 ^ mixedVB
    fB = LShR(mixedVB,32) ^ R14
    rsi = BitVecVal(K_babe,64) ^ fB
    rot8 = (rsi<<17) ^ LShR(rsi,3)
    D = BitVecVal(K_2ea0,64) ^ fA ^ rot8
    r8 = smix_full(D)
    rdi2 = BitVecVal(K_56e5,64) ^ (fA<<7)
    rsi2 = LShR(rsi,5) + rdi2 + r8
    final = smix_full(rsi2)
    s=Solver()
    s.add(final==BitVecVal(TARGET,64))
    assert s.check()==sat
    m=s.model()
    v9=m[r9].as_long(); v14=m[r14].as_long()
    g0=(v9>>32)&0xffffffff; g1=v9&0xffffffff
    g2=(v14>>32)&0xffffffff; g3=v14&0xffffffff
    return "%08x-%08x-%08x-%08x"%(g0,g1,g2,g3)

if __name__=="__main__":
    name=sys.argv[1] if len(sys.argv)>1 else "petik"
    print(gen(name))
