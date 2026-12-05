#!/usr/bin/env python3
# Crackme EASY (vos9) — inverse M·k = T mod 2^32 par relèvement 2-adique (det pair)
def det(a):
  if len(a)==1: return a[0][0]
  return sum((-1)**j*a[0][j]*det([r[:j]+r[j+1:] for r in a[1:]]) for j in range(len(a)))
def solve(A,T):
  N=2**32; d=det(A); print("det odd",d%2); di=pow(d%N,-1,N)
  adj=[[(-1)**(i+j)*det([r[:i]+r[i+1:] for k2,r in enumerate(A) if k2!=j]) for j in range(4)] for i in range(4)]
  return [(di*sum(adj[i][j]*T[j] for j in range(4)))%N for i in range(4)]
M=[0x7a2b1c4d,0x3e5f6a7b,0x1c2d4e5f,0x6a3b2c1d,0x4e5f6a3b,0x2c1d7e4f,0x5a3b2c6d,0x7e1f5a4b,0x3c2d1e7a,0x4b5c6d7e,0x2b1c3d4e,0x5f6a7b8c,0x1d2e3f4a,0x5b6c7d8e,0x9a8b7c6d,0x5e4f3a2b]
T=[0xe15a340,0x945716da,0xdb672d8c,0x1ff40278]
A=[M[i*4:i*4+4] for i in range(4)]; N=2**32
k=solve(A,T)


def h(s,seed):
  v=seed;m=2**64-1
  for i,c in enumerate(s):
    v^=(c<<((i&7)*8))&m; v=((v<<7)|(v>>57))&m; v=(v*0x5851f42d4c957f2d)&m; v^=v>>29
  v^=len(s); v=(v*0xc2b2ae3d27d4eb4f)&m; v^=v>>31; return v

cands=[(0,0,0,0)]
for b in range(32):
  m=1<<(b+1); new=[]
  for c in cands:
    for bits in range(16):
      x=[c[i]|(((bits>>i)&1)<<b) for i in range(4)]
      if all((sum(A[i][j]*x[j] for j in range(4))-T[i])%m==0 for i in range(4)): new.append(tuple(x))
  cands=new
  if len(cands)>200000: print('too many',b); break
print(len(cands))
import re
ok=[]
for c in cands:
  key=b''.join(x.to_bytes(4,'little') for x in c)
  if all(32<=ch<127 for ch in key): ok.append(key)
print(len(ok), ok[:10])

