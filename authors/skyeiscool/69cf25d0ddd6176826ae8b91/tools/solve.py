import string,sys
AL=[ord(c) for c in string.ascii_letters+string.digits]
PR=list(range(33,127))
def h(s):
    r=0
    for i,c in enumerate(s.encode()):
        r=((r^(c<<(i%3)))+11*i)&0xffffffff
    return r
def solve(prefix="petik",alpha=AL):
    # DP: layers of reachable r -> (prev r, char)
    layers=[{h(prefix):None}] if prefix else [{0:None}]
    start=len(prefix)
    for i in range(start,10):
        nxt={}
        for r in layers[-1]:
            for c in alpha:
                n=((r^(c<<(i%3)))+11*i)&0xffffffff
                if n not in nxt: nxt[n]=(r,c)
        layers.append(nxt)
    if 1337 not in layers[-1]: return None
    out=[];r=1337
    for L in reversed(layers[1:]):
        p,c=L[r]; out.append(chr(c)); r=p
    k=prefix+''.join(reversed(out)); assert h(k)==1337 and len(k)==10; return k
if __name__=="__main__":
    p=sys.argv[1] if len(sys.argv)>1 else "petik"
    print(solve(p) or solve(p,PR) or solve("",AL) or solve("",PR))
