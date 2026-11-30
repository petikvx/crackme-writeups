/* Brute-force de la 2e moitie (indices 10..19) : H(s,10,20,seed)==target.
   usage: bf2 <seed_hex> <target_hex> ; alphabet a-z, 3 premiers caracteres 'aaa' fixes
   (7 derniers enumeres). Affiche la 1re moitie trouvee puis quitte. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
static inline uint32_t step(uint32_t h,uint32_t c,int i){
  uint32_t t=((h<<6)+(h>>2)-0x61c88647u+c)^h;
  int r=i%13+1; t=(t<<r)|(t>>(32-r)); t*=0x85ebca6bu; return t^(t>>15);}
int main(int ac,char**av){
  uint32_t seed=strtoul(av[1],0,16),T=strtoul(av[2],0,16);
  uint32_t h=seed; for(int i=10;i<13;i++) h=step(h,'a',i);
  volatile int done=0;
  #pragma omp parallel for schedule(dynamic)
  for(int a=0;a<26;a++){
   if(done) continue;
   uint32_t h3=step(h,'a'+a,13);
   for(int b=0;b<26;b++){uint32_t h4=step(h3,'a'+b,14);
   for(int c=0;c<26;c++){uint32_t h5=step(h4,'a'+c,15);
   for(int d=0;d<26;d++){uint32_t h6=step(h5,'a'+d,16);
   for(int e=0;e<26;e++){uint32_t h7=step(h6,'a'+e,17);
   for(int f=0;f<26;f++){uint32_t h8=step(h7,'a'+f,18);
   for(int g=0;g<26;g++) if(step(h8,'a'+g,19)==T){
     #pragma omp critical
     {printf("aaa%c%c%c%c%c%c%c\n",'a'+a,'a'+b,'a'+c,'a'+d,'a'+e,'a'+f,'a'+g);fflush(stdout);done=1;}
   }}}}}}}
  return 0;}
