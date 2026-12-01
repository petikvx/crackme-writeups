#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <sys/mman.h>
int main(int c,char**v){
 FILE*f=fopen(v[1],"rb");fseek(f,0x3000,SEEK_SET);unsigned char*b=mmap(0,0x10000,7,MAP_PRIVATE|MAP_ANON,-1,0);
 fread(b,1,0xd2c,f);
 unsigned char s[0x100];memset(s,0,sizeof s);
 strncpy((char*)s,v[2],0x1f);strncpy((char*)s+0x20,v[3],7);strncpy((char*)s+0x28,v[4],0x1f);
 __asm__ volatile("mov %0,%%rcx\n call *%1"::"r"(s),"r"(b):"rax","rcx","rdx","rsi","rdi","r8","r9","r10","r11","memory","cc");
 printf("[%s]\n",s+0x48);return 0;}
