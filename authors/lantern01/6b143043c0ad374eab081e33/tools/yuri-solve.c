// yuri v2 — brute force du point fixe password == base64(to_string(VM(password)))
// gcc -O2 -fopenmp -o yuri-solve yuri-solve.c && ./yuri-solve
#include <stdio.h>
#include <string.h>
#include <stdint.h>
static const char *B="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
static int b64(const char*s,int n,char*o){int k=0,i;for(i=0;i+2<n;i+=3){unsigned v=(unsigned char)s[i]<<16|(unsigned char)s[i+1]<<8|(unsigned char)s[i+2];o[k++]=B[v>>18];o[k++]=B[(v>>12)&63];o[k++]=B[(v>>6)&63];o[k++]=B[v&63];}
 if(n-i==1){unsigned v=(unsigned char)s[i]<<16;o[k++]=B[v>>18];o[k++]=B[(v>>12)&63];o[k++]='=';o[k++]='=';}
 else if(n-i==2){unsigned v=(unsigned char)s[i]<<16|(unsigned char)s[i+1]<<8;o[k++]=B[v>>18];o[k++]=B[(v>>12)&63];o[k++]=B[(v>>6)&63];o[k++]='=';}
 o[k]=0;return k;}
static int32_t vm(const char*p,int n){uint32_t esi=0,r12=0,r10=0,eax=0;for(int i=0;i<n;i++){int c=(signed char)p[i];uint32_t c1=c+0x3280a4f6u;esi+=c1;uint32_t c2=c^esi;r12+=c2;uint32_t c3=c|r12;r10+=c3;eax=(r10-0x740de4b4u)^0x5af8;esi=esi;} return (int32_t)eax;}
int main(int argc,char**argv){ if(argc>1){printf("%d\n",vm(argv[1],strlen(argv[1])));return 0;}
#pragma omp parallel for
 for(int64_t x=-2147483648LL;x<=2147483647LL;x++){char s[16],o[32];int n=sprintf(s,"%d",(int)x);int k=b64(s,n,o);if(vm(o,k)==(int32_t)x)printf("%s %lld\n",o,(long long)x);} }