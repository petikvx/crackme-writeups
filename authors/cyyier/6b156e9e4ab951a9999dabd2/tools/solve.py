#!/usr/bin/env python3
"""Pa Coffee Maze (cyyier) — solveur des 4 sous-puzzles + vérification live.
Usage : ./solve.py [--check BINAIRE]
P1 : spectrogramme (fenêtres de 40 échantillons, 7 bandes 0.076..0.453 cycle/éch.) de --diag -> chiffres lus = 482917
P2 : brute force C sur [1e8, 3e8) ; P3 : inversion des 24 rounds ; P4 : meet-in-the-middle 2x18 bits.
"""
import subprocess, sys, os, tempfile, re
import numpy as np

C = r'''#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
typedef uint64_t u;
u p2(u x){u s=x^11400714819323198485ULL,a=14695981039346656037ULL;for(u r=0;r<12;r++){s=(s^(s>>30))*13787848793156543929ULL;s=(s^(s>>27))*10723151780598845931ULL;s^=s>>31;a=(((a<<13)|(a>>51))^s)*1099511628211ULL+r*2654435761ULL;}return a;}
u inv(u a){u x=a;for(int i=0;i<6;i++)x*=2-a*x;return x;}
u uxr(u y,int k){u x=y;for(int i=0;i<=64/k;i++)x=y^(x>>k);return x;}
u uxl(u y,int k){u x=y;for(int i=0;i<=64/k;i++)x=y^(x<<k);return x;}
typedef struct{u v;uint32_t m;}E;int cmp(const void*a,const void*b){u x=((E*)a)->v,y=((E*)b)->v;return x<y?-1:x>y;}
int main(int c,char**v){u t2=strtoull(v[1],0,10),s=strtoull(v[2],0,10),t4=strtoull(v[3],0,10),W[36];for(int i=0;i<36;i++)W[i]=strtoull(v[4+i],0,10);
for(int r=23;r>=0;r--){s=uxl(s,19);s-=1442695040888963407ULL+r*97ULL;s=uxr(s,23);s*=inv(2862933555777941757ULL);s=(s>>7)|(s<<57);s^=(u)(r*2654435761ULL+1013904223ULL);}
printf("P3 %016llX\n",(unsigned long long)s);
int n=1<<18;E*L=malloc(sizeof(E)*n);for(int m=0;m<n;m++){u a=0;for(int i=0;i<18;i++)if(m>>i&1)a+=W[i];L[m].v=a;L[m].m=m;}qsort(L,n,sizeof(E),cmp);
for(int m=0;m<n;m++){u a=0;for(int i=0;i<18;i++)if(m>>i&1)a+=W[18+i];u need=t4-a;int lo=0,hi=n-1;while(lo<=hi){int md=(lo+hi)/2;if(L[md].v==need){printf("P4 %09llX\n",((unsigned long long)m<<18)|L[md].m);break;}if(L[md].v<need)lo=md+1;else hi=md-1;}}
#pragma omp parallel for
for(long x=100000000;x<300000000;x++)if(p2((u)x)==t2)printf("P2 %ld\n",x);}
'''

def run(b, *a):
    return subprocess.run([b, *a], capture_output=True, text=True).stdout

def p1_spectrogram(b):
    v = np.array([int(x) for x in run(b, '--diag').split()[6:]], float)
    n = np.arange(40)
    for f in np.linspace(0.076, 0.453, 7):
        print(''.join('#' if abs(np.sum(v[i:i+40]*np.exp(-2j*np.pi*f*n))) > 250 else '.' for i in range(0, 2880, 40)))

def main():
    b = sys.argv[sys.argv.index('--check')+1] if '--check' in sys.argv else os.path.join(os.path.dirname(__file__), '../original/coffee_maze-linux-x86_64')
    os.chmod(b, 0o755)
    p1_spectrogram(b)
    p1 = '482917'  # lu sur le bitmap ci-dessus
    t2 = re.search(r'p2_target_u64: (\d+)', run(b, '--p2-spec')).group(1)
    t3 = re.search(r'p3_target_u64: (\d+)', run(b, '--p3-spec')).group(1)
    s4 = run(b, '--p4-spec'); t4 = re.search(r'p4_target_u64: (\d+)', s4).group(1)
    W = re.findall(r'W\[\d+\] = (\d+)', s4)
    d = tempfile.mkdtemp(); open(d+'/s.c', 'w').write(C)
    subprocess.run(['gcc', '-O2', '-fopenmp', d+'/s.c', '-o', d+'/s'], check=True)
    out = dict(l.split() for l in run(d+'/s', t2, t3, t4, *W).split('\n') if l)
    args = ['--p1', p1, '--p2', out['P2'], '--p3', out['P3'], '--p4', out['P4']]
    print(' '.join(args))
    if '--check' in sys.argv:
        r = subprocess.run([b, *args], capture_output=True, text=True)
        print(r.stdout.strip(), 'exit=%d' % r.returncode)
        sys.exit(0 if r.returncode == 0 else 1)

main()
