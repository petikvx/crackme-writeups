#include <stdint.h>
void* GetStdHandle(int n){return (void*)(intptr_t)(n+100);}
int GetConsoleMode(void*h,uint32_t*m){*m=0;return 1;}
int SetConsoleMode(void*h,uint32_t m){return 1;}
void* OpenProcess(uint32_t a,int b,int c){return (void*)1;}
void* OpenThread(uint32_t a,int b,uint32_t c){return (void*)1;}
int CloseHandle(void*h){return 1;}
uintptr_t SetThreadAffinityMask(void*h,uintptr_t m){return 1;}
int EmptyWorkingSet(void*h){return 1;}
int NtSetTimerResolution(uint32_t a,int b,uint32_t*c){*c=0;return 0;}
