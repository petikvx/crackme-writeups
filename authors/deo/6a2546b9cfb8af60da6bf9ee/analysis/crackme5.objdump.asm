
original/crackme5.exe:     file format pei-x86-64


Disassembly of section .text:

0000000140001000 <.text>:
   140001000:	mov    QWORD PTR [rsp+0x10],rdx
   140001005:	mov    QWORD PTR [rsp+0x8],rcx
   14000100a:	push   rbx
   14000100b:	push   rsi
   14000100c:	push   rdi
   14000100d:	push   r12
   14000100f:	push   r13
   140001011:	push   r14
   140001013:	push   r15
   140001015:	sub    rsp,0x30
   140001019:	mov    rbx,rdx
   14000101c:	mov    rsi,rcx
   14000101f:	xor    r15d,r15d
   140001022:	mov    DWORD PTR [rsp+0x80],r15d
   14000102a:	mov    rcx,rdx
   14000102d:	call   0x14000224a
   140001032:	mov    r13,rax
   140001035:	mov    r8,QWORD PTR [rsi]
   140001038:	movsxd rcx,DWORD PTR [r8+0x4]
   14000103c:	add    rcx,rsi
   14000103f:	call   QWORD PTR [rip+0x20c3]        # 0x140003108
   140001045:	test   rax,rax
   140001048:	jle    0x140001077
   14000104a:	mov    rcx,QWORD PTR [rsi]
   14000104d:	movsxd rcx,DWORD PTR [rcx+0x4]
   140001051:	add    rcx,rsi
   140001054:	call   QWORD PTR [rip+0x20ae]        # 0x140003108
   14000105a:	cmp    rax,r13
   14000105d:	jle    0x140001077
   14000105f:	mov    rax,QWORD PTR [rsi]
   140001062:	movsxd rcx,DWORD PTR [rax+0x4]
   140001066:	add    rcx,rsi
   140001069:	call   QWORD PTR [rip+0x2099]        # 0x140003108
   14000106f:	mov    r14,rax
   140001072:	sub    r14,r13
   140001075:	jmp    0x14000107a
   140001077:	mov    r14,r15
   14000107a:	mov    r12,rsi
   14000107d:	mov    QWORD PTR [rsp+0x20],rsi
   140001082:	mov    rax,QWORD PTR [rsi]
   140001085:	movsxd rcx,DWORD PTR [rax+0x4]
   140001089:	add    rcx,rsi
   14000108c:	call   QWORD PTR [rip+0x2046]        # 0x1400030d8
   140001092:	test   rax,rax
   140001095:	je     0x1400010a4
   140001097:	mov    rcx,QWORD PTR [rax]
   14000109a:	mov    rdx,QWORD PTR [rcx+0x8]
   14000109e:	mov    rcx,rax
   1400010a1:	call   rdx
   1400010a3:	nop
   1400010a4:	mov    rax,QWORD PTR [rsi]
   1400010a7:	movsxd rcx,DWORD PTR [rax+0x4]
   1400010ab:	add    rcx,rsi
   1400010ae:	call   QWORD PTR [rip+0x2064]        # 0x140003118
   1400010b4:	test   al,al
   1400010b6:	jne    0x1400010be
   1400010b8:	mov    BYTE PTR [rsp+0x28],al
   1400010bc:	jmp    0x1400010fe
   1400010be:	mov    rax,QWORD PTR [rsi]
   1400010c1:	movsxd rcx,DWORD PTR [rax+0x4]
   1400010c5:	add    rcx,rsi
   1400010c8:	call   QWORD PTR [rip+0x2012]        # 0x1400030e0
   1400010ce:	test   rax,rax
   1400010d1:	je     0x1400010f7
   1400010d3:	cmp    rax,rsi
   1400010d6:	je     0x1400010f7
   1400010d8:	mov    rcx,rax
   1400010db:	call   QWORD PTR [rip+0x1fc7]        # 0x1400030a8
   1400010e1:	mov    rax,QWORD PTR [rsi]
   1400010e4:	movsxd rcx,DWORD PTR [rax+0x4]
   1400010e8:	add    rcx,rsi
   1400010eb:	call   QWORD PTR [rip+0x2027]        # 0x140003118
   1400010f1:	mov    BYTE PTR [rsp+0x28],al
   1400010f5:	jmp    0x1400010fe
   1400010f7:	mov    BYTE PTR [rsp+0x28],0x1
   1400010fc:	mov    al,0x1
   1400010fe:	test   al,al
   140001100:	jne    0x14000110d
   140001102:	mov    r15d,0x4
   140001108:	jmp    0x140001204
   14000110d:	mov    rax,QWORD PTR [rsi]
   140001110:	movsxd rcx,DWORD PTR [rax+0x4]
   140001114:	add    rcx,rsi
   140001117:	call   QWORD PTR [rip+0x1ff3]        # 0x140003110
   14000111d:	and    eax,0x1c0
   140001122:	cmp    eax,0x40
   140001125:	je     0x14000116b
   140001127:	test   r14,r14
   14000112a:	jle    0x140001166
   14000112c:	mov    rax,QWORD PTR [rsi]
   14000112f:	movsxd rcx,DWORD PTR [rax+0x4]
   140001133:	add    rcx,rsi
   140001136:	movsxd rbx,DWORD PTR [rax+0x4]
   14000113a:	add    rbx,rsi
   14000113d:	call   QWORD PTR [rip+0x1f8d]        # 0x1400030d0
   140001143:	movzx  edi,al
   140001146:	mov    rcx,rbx
   140001149:	call   QWORD PTR [rip+0x1f89]        # 0x1400030d8
   14000114f:	mov    rcx,rax
   140001152:	movzx  edx,dil
   140001156:	call   QWORD PTR [rip+0x1f9c]        # 0x1400030f8
   14000115c:	cmp    eax,0xffffffff
   14000115f:	je     0x1400011cf
   140001161:	dec    r14
   140001164:	jmp    0x140001127
   140001166:	mov    rbx,QWORD PTR [rsp+0x78]
   14000116b:	mov    rax,QWORD PTR [rsi]
   14000116e:	movsxd rcx,DWORD PTR [rax+0x4]
   140001172:	add    rcx,rsi
   140001175:	call   QWORD PTR [rip+0x1f5d]        # 0x1400030d8
   14000117b:	mov    rcx,rax
   14000117e:	mov    r8,r13
   140001181:	mov    rdx,rbx
   140001184:	call   QWORD PTR [rip+0x1f66]        # 0x1400030f0
   14000118a:	cmp    rax,r13
   14000118d:	jne    0x1400011cf
   14000118f:	nop
   140001190:	test   r14,r14
   140001193:	jle    0x1400011dd
   140001195:	mov    rax,QWORD PTR [rsi]
   140001198:	movsxd rcx,DWORD PTR [rax+0x4]
   14000119c:	add    rcx,rsi
   14000119f:	movsxd rbx,DWORD PTR [rax+0x4]
   1400011a3:	add    rbx,rsi
   1400011a6:	call   QWORD PTR [rip+0x1f24]        # 0x1400030d0
   1400011ac:	movzx  edi,al
   1400011af:	mov    rcx,rbx
   1400011b2:	call   QWORD PTR [rip+0x1f20]        # 0x1400030d8
   1400011b8:	mov    rcx,rax
   1400011bb:	movzx  edx,dil
   1400011bf:	call   QWORD PTR [rip+0x1f33]        # 0x1400030f8
   1400011c5:	cmp    eax,0xffffffff
   1400011c8:	je     0x1400011cf
   1400011ca:	dec    r14
   1400011cd:	jmp    0x140001190
   1400011cf:	mov    r15d,0x4
   1400011d5:	mov    DWORD PTR [rsp+0x80],r15d
   1400011dd:	mov    rax,QWORD PTR [rsi]
   1400011e0:	movsxd rcx,DWORD PTR [rax+0x4]
   1400011e4:	add    rcx,rsi
   1400011e7:	xor    edx,edx
   1400011e9:	call   QWORD PTR [rip+0x1f11]        # 0x140003100
   1400011ef:	nop
   1400011f0:	jmp    0x140001204
   1400011f2:	mov    rsi,QWORD PTR [rsp+0x70]
   1400011f7:	mov    r15d,DWORD PTR [rsp+0x80]
   1400011ff:	mov    r12,QWORD PTR [rsp+0x20]
   140001204:	mov    rax,QWORD PTR [rsi]
   140001207:	movsxd rcx,DWORD PTR [rax+0x4]
   14000120b:	add    rcx,rsi
   14000120e:	xor    r8d,r8d
   140001211:	mov    edx,r15d
   140001214:	call   QWORD PTR [rip+0x1ece]        # 0x1400030e8
   14000121a:	nop
   14000121b:	call   0x1400014c7
   140001220:	test   al,al
   140001222:	jne    0x14000122e
   140001224:	mov    rcx,r12
   140001227:	call   QWORD PTR [rip+0x1e93]        # 0x1400030c0
   14000122d:	nop
   14000122e:	mov    rax,QWORD PTR [r12]
   140001232:	movsxd rcx,DWORD PTR [rax+0x4]
   140001236:	add    rcx,r12
   140001239:	call   QWORD PTR [rip+0x1e99]        # 0x1400030d8
   14000123f:	test   rax,rax
   140001242:	je     0x140001251
   140001244:	mov    rcx,QWORD PTR [rax]
   140001247:	mov    rdx,QWORD PTR [rcx+0x10]
   14000124b:	mov    rcx,rax
   14000124e:	call   rdx
   140001250:	nop
   140001251:	mov    rax,rsi
   140001254:	add    rsp,0x30
   140001258:	pop    r15
   14000125a:	pop    r14
   14000125c:	pop    r13
   14000125e:	pop    r12
   140001260:	pop    rdi
   140001261:	pop    rsi
   140001262:	pop    rbx
   140001263:	ret
   140001264:	int3
   140001265:	int3
   140001266:	int3
   140001267:	int3
   140001268:	int3
   140001269:	int3
   14000126a:	int3
   14000126b:	int3
   14000126c:	int3
   14000126d:	int3
   14000126e:	int3
   14000126f:	int3
   140001270:	rex push rbx
   140001272:	sub    rsp,0x20
   140001276:	mov    rax,QWORD PTR [rcx]
   140001279:	mov    rbx,rcx
   14000127c:	mov    dl,0xa
   14000127e:	movsxd rcx,DWORD PTR [rax+0x4]
   140001282:	add    rcx,rbx
   140001285:	call   QWORD PTR [rip+0x1e3d]        # 0x1400030c8
   14000128b:	movzx  edx,al
   14000128e:	mov    rcx,rbx
   140001291:	call   QWORD PTR [rip+0x1e19]        # 0x1400030b0
   140001297:	mov    rcx,rbx
   14000129a:	call   QWORD PTR [rip+0x1e08]        # 0x1400030a8
   1400012a0:	mov    rax,rbx
   1400012a3:	add    rsp,0x20
   1400012a7:	pop    rbx
   1400012a8:	ret
   1400012a9:	int3
   1400012aa:	int3
   1400012ab:	int3
   1400012ac:	int3
   1400012ad:	int3
   1400012ae:	int3
   1400012af:	int3
   1400012b0:	sub    rsp,0x28
   1400012b4:	mov    rdx,QWORD PTR [rcx]
   1400012b7:	mov    rax,QWORD PTR [rdx]
   1400012ba:	movsxd rcx,DWORD PTR [rax+0x4]
   1400012be:	add    rcx,rdx
   1400012c1:	call   QWORD PTR [rip+0x1e11]        # 0x1400030d8
   1400012c7:	test   rax,rax
   1400012ca:	je     0x1400012d9
   1400012cc:	mov    rcx,QWORD PTR [rax]
   1400012cf:	mov    rdx,QWORD PTR [rcx+0x10]
   1400012d3:	mov    rcx,rax
   1400012d6:	call   rdx
   1400012d8:	nop
   1400012d9:	add    rsp,0x28
   1400012dd:	ret
   1400012de:	int3
   1400012df:	int3
   1400012e0:	rex push rbx
   1400012e2:	sub    rsp,0x20
   1400012e6:	mov    rbx,rcx
   1400012e9:	call   0x1400014c7
   1400012ee:	test   al,al
   1400012f0:	jne    0x1400012fc
   1400012f2:	mov    rcx,QWORD PTR [rbx]
   1400012f5:	call   QWORD PTR [rip+0x1dc5]        # 0x1400030c0
   1400012fb:	nop
   1400012fc:	mov    rdx,QWORD PTR [rbx]
   1400012ff:	mov    rax,QWORD PTR [rdx]
   140001302:	movsxd rcx,DWORD PTR [rax+0x4]
   140001306:	add    rcx,rdx
   140001309:	call   QWORD PTR [rip+0x1dc9]        # 0x1400030d8
   14000130f:	test   rax,rax
   140001312:	je     0x140001321
   140001314:	mov    rcx,QWORD PTR [rax]
   140001317:	mov    rdx,QWORD PTR [rcx+0x10]
   14000131b:	mov    rcx,rax
   14000131e:	call   rdx
   140001320:	nop
   140001321:	add    rsp,0x20
   140001325:	pop    rbx
   140001326:	ret
   140001327:	int3
   140001328:	int3
   140001329:	int3
   14000132a:	int3
   14000132b:	int3
   14000132c:	int3
   14000132d:	int3
   14000132e:	int3
   14000132f:	int3
   140001330:	mov    r11,rsp
   140001333:	push   rbx
   140001334:	sub    rsp,0xc0
   14000133b:	mov    rax,QWORD PTR [rip+0x49fe]        # 0x140005d40
   140001342:	xor    rax,rsp
   140001345:	mov    QWORD PTR [rsp+0xb0],rax
   14000134d:	mov    rcx,QWORD PTR [rip+0x1d3c]        # 0x140003090
   140001354:	lea    rdx,[rip+0x1fa5]        # 0x140003300
   14000135b:	xorps  xmm0,xmm0
   14000135e:	xor    eax,eax
   140001360:	movups XMMWORD PTR [rsp+0x20],xmm0
   140001365:	movups XMMWORD PTR [rsp+0x30],xmm0
   14000136a:	movups XMMWORD PTR [rsp+0x40],xmm0
   14000136f:	movups XMMWORD PTR [rsp+0x50],xmm0
   140001374:	movups XMMWORD PTR [rsp+0x60],xmm0
   140001379:	movups XMMWORD PTR [rsp+0x70],xmm0
   14000137e:	mov    QWORD PTR [r11-0x28],rax
   140001382:	movups XMMWORD PTR [r11-0x48],xmm0
   140001387:	movups XMMWORD PTR [r11-0x38],xmm0
   14000138c:	call   0x140001000
   140001391:	mov    rcx,QWORD PTR [rip+0x1d00]        # 0x140003098
   140001398:	lea    rdx,[rsp+0x20]
   14000139d:	mov    r8d,0x20
   1400013a3:	call   QWORD PTR [rip+0x1cf7]        # 0x1400030a0
   1400013a9:	mov    rcx,QWORD PTR [rip+0x1ce0]        # 0x140003090
   1400013b0:	lea    rdx,[rip+0x1f59]        # 0x140003310
   1400013b7:	call   0x140001000
   1400013bc:	mov    rcx,QWORD PTR [rip+0x1cd5]        # 0x140003098
   1400013c3:	lea    rdx,[rsp+0x40]
   1400013c8:	mov    r8d,0x8
   1400013ce:	call   QWORD PTR [rip+0x1ccc]        # 0x1400030a0
   1400013d4:	mov    rcx,QWORD PTR [rip+0x1cb5]        # 0x140003090
   1400013db:	lea    rdx,[rip+0x1f3e]        # 0x140003320
   1400013e2:	call   0x140001000
   1400013e7:	mov    rcx,QWORD PTR [rip+0x1caa]        # 0x140003098
   1400013ee:	lea    rdx,[rsp+0x48]
   1400013f3:	mov    r8d,0x20
   1400013f9:	call   QWORD PTR [rip+0x1ca1]        # 0x1400030a0
   1400013ff:	mov    edx,DWORD PTR [rip+0x4927]        # 0x140005d2c
   140001405:	xor    ecx,ecx
   140001407:	mov    r9d,0x40
   14000140d:	mov    r8d,0x3000
   140001413:	call   QWORD PTR [rip+0x1c67]        # 0x140003080
   140001419:	mov    rbx,rax
   14000141c:	test   rax,rax
   14000141f:	jne    0x14000142b
   140001421:	mov    eax,0x1
   140001426:	jmp    0x1400014ae
   14000142b:	mov    r8d,DWORD PTR [rip+0x48fa]        # 0x140005d2c
   140001432:	lea    rdx,[rip+0x3bc7]        # 0x140005000
   140001439:	mov    rcx,rbx
   14000143c:	call   0x14000222c
   140001441:	lea    rcx,[rsp+0x20]
   140001446:	call   rbx
   140001448:	xor    edx,edx
   14000144a:	mov    r8d,0x8000
   140001450:	mov    rcx,rbx
   140001453:	call   QWORD PTR [rip+0x1c1f]        # 0x140003078
   140001459:	mov    rcx,QWORD PTR [rip+0x1c30]        # 0x140003090
   140001460:	lea    rdx,[rip+0x1ec9]        # 0x140003330
   140001467:	call   0x140001000
   14000146c:	mov    rcx,rax
   14000146f:	lea    rdx,[rsp+0x68]
   140001474:	call   0x140001000
   140001479:	mov    rcx,rax
   14000147c:	lea    rdx,[rip+0xfffffffffffffded]        # 0x140001270
   140001483:	call   QWORD PTR [rip+0x1c2f]        # 0x1400030b8
   140001489:	mov    rcx,QWORD PTR [rip+0x1c00]        # 0x140003090
   140001490:	lea    rdx,[rip+0x1ea1]        # 0x140003338
   140001497:	call   0x140001000
   14000149c:	mov    rcx,rax
   14000149f:	lea    rdx,[rip+0xfffffffffffffdca]        # 0x140001270
   1400014a6:	call   QWORD PTR [rip+0x1c0c]        # 0x1400030b8
   1400014ac:	xor    eax,eax
   1400014ae:	mov    rcx,QWORD PTR [rsp+0xb0]
   1400014b6:	xor    rcx,rsp
   1400014b9:	call   0x140001560
   1400014be:	add    rsp,0xc0
   1400014c5:	pop    rbx
   1400014c6:	ret
   1400014c7:	jmp    QWORD PTR [rip+0x1c53]        # 0x140003120
   1400014cd:	int3
   1400014ce:	int3
   1400014cf:	int3
   1400014d0:	sub    rsp,0x28
   1400014d4:	mov    r8,QWORD PTR [r9+0x38]
   1400014d8:	mov    rcx,rdx
   1400014db:	mov    rdx,r9
   1400014de:	call   0x1400014f0
   1400014e3:	mov    eax,0x1
   1400014e8:	add    rsp,0x28
   1400014ec:	ret
   1400014ed:	int3
   1400014ee:	int3
   1400014ef:	int3
   1400014f0:	rex push rbx
   1400014f2:	mov    r11d,DWORD PTR [r8]
   1400014f5:	mov    rbx,rdx
   1400014f8:	and    r11d,0xfffffff8
   1400014fc:	mov    r9,rcx
   1400014ff:	test   BYTE PTR [r8],0x4
   140001503:	mov    r10,rcx
   140001506:	je     0x14000151b
   140001508:	mov    eax,DWORD PTR [r8+0x8]
   14000150c:	movsxd r10,DWORD PTR [r8+0x4]
   140001510:	neg    eax
   140001512:	add    r10,rcx
   140001515:	movsxd rcx,eax
   140001518:	and    r10,rcx
   14000151b:	movsxd rax,r11d
   14000151e:	mov    rdx,QWORD PTR [rax+r10*1]
   140001522:	mov    rax,QWORD PTR [rbx+0x10]
   140001526:	mov    ecx,DWORD PTR [rax+0x8]
   140001529:	mov    rax,QWORD PTR [rbx+0x8]
   14000152d:	test   BYTE PTR [rcx+rax*1+0x3],0xf
   140001532:	je     0x140001544
   140001534:	movzx  eax,BYTE PTR [rcx+rax*1+0x3]
   140001539:	mov    ecx,0xfffffff0
   14000153e:	and    rax,rcx
   140001541:	add    r9,rax
   140001544:	xor    r9,rdx
   140001547:	mov    rcx,r9
   14000154a:	pop    rbx
   14000154b:	jmp    0x140001560
   140001550:	int3
   140001551:	int3
   140001552:	int3
   140001553:	int3
   140001554:	int3
   140001555:	int3
   140001556:	data16 nop WORD PTR [rax+rax*1+0x0]
   140001560:	cmp    rcx,QWORD PTR [rip+0x47d9]        # 0x140005d40
   140001567:	jne    0x140001579
   140001569:	rol    rcx,0x10
   14000156d:	test   cx,0xffff
   140001572:	jne    0x140001575
   140001574:	ret
   140001575:	ror    rcx,0x10
   140001579:	jmp    0x140001828
   14000157e:	int3
   14000157f:	int3
   140001580:	rex push rbx
   140001582:	sub    rsp,0x20
   140001586:	mov    ecx,0x1
   14000158b:	call   0x140002256
   140001590:	call   0x140001c6c
   140001595:	mov    ecx,eax
   140001597:	call   0x14000228c
   14000159c:	call   0x140001c60
   1400015a1:	mov    ebx,eax
   1400015a3:	call   0x1400022bc
   1400015a8:	mov    ecx,0x1
   1400015ad:	mov    DWORD PTR [rax],ebx
   1400015af:	call   0x1400019e8
   1400015b4:	test   al,al
   1400015b6:	je     0x14000162b
   1400015b8:	call   0x140001efc
   1400015bd:	lea    rcx,[rip+0x974]        # 0x140001f38
   1400015c4:	call   0x140001b98
   1400015c9:	call   0x140001c64
   1400015ce:	mov    ecx,eax
   1400015d0:	call   0x140002262
   1400015d5:	test   eax,eax
   1400015d7:	jne    0x14000162b
   1400015d9:	call   0x140001c74
   1400015de:	call   0x140001cb8
   1400015e3:	test   eax,eax
   1400015e5:	je     0x1400015f3
   1400015e7:	lea    rcx,[rip+0x672]        # 0x140001c60
   1400015ee:	call   0x14000225c
   1400015f3:	call   0x140001c88
   1400015f8:	call   0x140001c88
   1400015fd:	call   0x140001c60
   140001602:	mov    ecx,eax
   140001604:	call   0x1400022b0
   140001609:	call   0x140001c84
   14000160e:	test   al,al
   140001610:	je     0x140001617
   140001612:	call   0x140002268
   140001617:	call   0x140001c60
   14000161c:	call   0x140001e2c
   140001621:	test   eax,eax
   140001623:	jne    0x14000162b
   140001625:	add    rsp,0x20
   140001629:	pop    rbx
   14000162a:	ret
   14000162b:	mov    ecx,0x7
   140001630:	call   0x140001ce0
   140001635:	int3
   140001636:	int3
   140001637:	int3
   140001638:	sub    rsp,0x28
   14000163c:	call   0x140001c9c
   140001641:	xor    eax,eax
   140001643:	add    rsp,0x28
   140001647:	ret
   140001648:	sub    rsp,0x28
   14000164c:	call   0x140001e88
   140001651:	call   0x140001c60
   140001656:	mov    ecx,eax
   140001658:	add    rsp,0x28
   14000165c:	jmp    0x1400022b6
   140001661:	int3
   140001662:	int3
   140001663:	int3
   140001664:	mov    QWORD PTR [rsp+0x8],rbx
   140001669:	mov    QWORD PTR [rsp+0x10],rsi
   14000166e:	push   rdi
   14000166f:	sub    rsp,0x30
   140001673:	mov    ecx,0x1
   140001678:	call   0x1400019ac
   14000167d:	test   al,al
   14000167f:	je     0x1400017bb
   140001685:	xor    sil,sil
   140001688:	mov    BYTE PTR [rsp+0x20],sil
   14000168d:	call   0x140001970
   140001692:	mov    bl,al
   140001694:	mov    ecx,DWORD PTR [rip+0x4c96]        # 0x140006330
   14000169a:	cmp    ecx,0x1
   14000169d:	je     0x1400017c6
   1400016a3:	test   ecx,ecx
   1400016a5:	jne    0x1400016f1
   1400016a7:	mov    DWORD PTR [rip+0x4c7f],0x1        # 0x140006330
   1400016b1:	lea    rdx,[rip+0x1c18]        # 0x1400032d0
   1400016b8:	lea    rcx,[rip+0x1bf9]        # 0x1400032b8
   1400016bf:	call   0x14000227a
   1400016c4:	test   eax,eax
   1400016c6:	je     0x1400016d2
   1400016c8:	mov    eax,0xff
   1400016cd:	jmp    0x1400017ab
   1400016d2:	lea    rdx,[rip+0x1bd7]        # 0x1400032b0
   1400016d9:	lea    rcx,[rip+0x1bc0]        # 0x1400032a0
   1400016e0:	call   0x140002274
   1400016e5:	mov    DWORD PTR [rip+0x4c41],0x2        # 0x140006330
   1400016ef:	jmp    0x1400016f9
   1400016f1:	mov    sil,0x1
   1400016f4:	mov    BYTE PTR [rsp+0x20],sil
   1400016f9:	mov    cl,bl
   1400016fb:	call   0x140001b0c
   140001700:	call   0x140001cc4
   140001705:	mov    rbx,rax
   140001708:	cmp    QWORD PTR [rax],0x0
   14000170c:	je     0x14000172c
   14000170e:	mov    rcx,rax
   140001711:	call   0x140001a74
   140001716:	test   al,al
   140001718:	je     0x14000172c
   14000171a:	xor    r8d,r8d
   14000171d:	lea    edx,[r8+0x2]
   140001721:	xor    ecx,ecx
   140001723:	mov    rax,QWORD PTR [rbx]
   140001726:	call   QWORD PTR [rip+0x1b4c]        # 0x140003278
   14000172c:	call   0x140001ccc
   140001731:	mov    rbx,rax
   140001734:	cmp    QWORD PTR [rax],0x0
   140001738:	je     0x14000174e
   14000173a:	mov    rcx,rax
   14000173d:	call   0x140001a74
   140001742:	test   al,al
   140001744:	je     0x14000174e
   140001746:	mov    rcx,QWORD PTR [rbx]
   140001749:	call   0x1400022aa
   14000174e:	call   0x14000226e
   140001753:	mov    rdi,rax
   140001756:	call   0x140002298
   14000175b:	mov    rbx,QWORD PTR [rax]
   14000175e:	call   0x140002292
   140001763:	mov    r8,rdi
   140001766:	mov    rdx,rbx
   140001769:	mov    ecx,DWORD PTR [rax]
   14000176b:	call   0x140001330
   140001770:	mov    ebx,eax
   140001772:	call   0x140001e34
   140001777:	test   al,al
   140001779:	je     0x1400017d0
   14000177b:	test   sil,sil
   14000177e:	jne    0x140001785
   140001780:	call   0x14000229e
   140001785:	xor    edx,edx
   140001787:	mov    cl,0x1
   140001789:	call   0x140001b30
   14000178e:	mov    eax,ebx
   140001790:	jmp    0x1400017ab
   140001792:	mov    ebx,eax
   140001794:	call   0x140001e34
   140001799:	test   al,al
   14000179b:	je     0x1400017d8
   14000179d:	cmp    BYTE PTR [rsp+0x20],0x0
   1400017a2:	jne    0x1400017a9
   1400017a4:	call   0x1400022a4
   1400017a9:	mov    eax,ebx
   1400017ab:	mov    rbx,QWORD PTR [rsp+0x40]
   1400017b0:	mov    rsi,QWORD PTR [rsp+0x48]
   1400017b5:	add    rsp,0x30
   1400017b9:	pop    rdi
   1400017ba:	ret
   1400017bb:	mov    ecx,0x7
   1400017c0:	call   0x140001ce0
   1400017c5:	nop
   1400017c6:	mov    ecx,0x7
   1400017cb:	call   0x140001ce0
   1400017d0:	mov    ecx,ebx
   1400017d2:	call   0x140002280
   1400017d7:	nop
   1400017d8:	mov    ecx,ebx
   1400017da:	call   0x140002286
   1400017df:	nop
   1400017e0:	sub    rsp,0x28
   1400017e4:	call   0x140001bb0
   1400017e9:	add    rsp,0x28
   1400017ed:	jmp    0x140001664
   1400017f2:	int3
   1400017f3:	int3
   1400017f4:	rex push rbx
   1400017f6:	sub    rsp,0x20
   1400017fa:	mov    rbx,rcx
   1400017fd:	xor    ecx,ecx
   1400017ff:	call   QWORD PTR [rip+0x184b]        # 0x140003050
   140001805:	mov    rcx,rbx
   140001808:	call   QWORD PTR [rip+0x184a]        # 0x140003058
   14000180e:	call   QWORD PTR [rip+0x1834]        # 0x140003048
   140001814:	mov    rcx,rax
   140001817:	mov    edx,0xc0000409
   14000181c:	add    rsp,0x20
   140001820:	pop    rbx
   140001821:	rex.W jmp QWORD PTR [rip+0x1818]        # 0x140003040
   140001828:	mov    QWORD PTR [rsp+0x8],rcx
   14000182d:	sub    rsp,0x38
   140001831:	mov    ecx,0x17
   140001836:	call   QWORD PTR [rip+0x17fc]        # 0x140003038
   14000183c:	test   eax,eax
   14000183e:	je     0x140001847
   140001840:	mov    ecx,0x2
   140001845:	int    0x29
   140001847:	lea    rcx,[rip+0x4612]        # 0x140005e60
   14000184e:	call   0x1400018fc
   140001853:	mov    rax,QWORD PTR [rsp+0x38]
   140001858:	mov    QWORD PTR [rip+0x46f9],rax        # 0x140005f58
   14000185f:	lea    rax,[rsp+0x38]
   140001864:	add    rax,0x8
   140001868:	mov    QWORD PTR [rip+0x4689],rax        # 0x140005ef8
   14000186f:	mov    rax,QWORD PTR [rip+0x46e2]        # 0x140005f58
   140001876:	mov    QWORD PTR [rip+0x4553],rax        # 0x140005dd0
   14000187d:	mov    rax,QWORD PTR [rsp+0x40]
   140001882:	mov    QWORD PTR [rip+0x4657],rax        # 0x140005ee0
   140001889:	mov    DWORD PTR [rip+0x452d],0xc0000409        # 0x140005dc0
   140001893:	mov    DWORD PTR [rip+0x4527],0x1        # 0x140005dc4
   14000189d:	mov    DWORD PTR [rip+0x4531],0x1        # 0x140005dd8
   1400018a7:	mov    eax,0x8
   1400018ac:	imul   rax,rax,0x0
   1400018b0:	lea    rcx,[rip+0x4529]        # 0x140005de0
   1400018b7:	mov    QWORD PTR [rcx+rax*1],0x2
   1400018bf:	mov    eax,0x8
   1400018c4:	imul   rax,rax,0x0
   1400018c8:	mov    rcx,QWORD PTR [rip+0x4471]        # 0x140005d40
   1400018cf:	mov    QWORD PTR [rsp+rax*1+0x20],rcx
   1400018d4:	mov    eax,0x8
   1400018d9:	imul   rax,rax,0x1
   1400018dd:	mov    rcx,QWORD PTR [rip+0x449c]        # 0x140005d80
   1400018e4:	mov    QWORD PTR [rsp+rax*1+0x20],rcx
   1400018e9:	lea    rcx,[rip+0x1a78]        # 0x140003368
   1400018f0:	call   0x1400017f4
   1400018f5:	nop
   1400018f6:	add    rsp,0x38
   1400018fa:	ret
   1400018fb:	int3
   1400018fc:	rex push rbx
   1400018fe:	push   rsi
   1400018ff:	push   rdi
   140001900:	sub    rsp,0x40
   140001904:	mov    rbx,rcx
   140001907:	call   QWORD PTR [rip+0x1763]        # 0x140003070
   14000190d:	mov    rsi,QWORD PTR [rbx+0xf8]
   140001914:	xor    edi,edi
   140001916:	xor    r8d,r8d
   140001919:	lea    rdx,[rsp+0x60]
   14000191e:	mov    rcx,rsi
   140001921:	call   QWORD PTR [rip+0x1741]        # 0x140003068
   140001927:	test   rax,rax
   14000192a:	je     0x140001968
   14000192c:	mov    rdx,QWORD PTR [rsp+0x60]
   140001931:	lea    rcx,[rsp+0x68]
   140001936:	mov    QWORD PTR [rsp+0x38],0x0
   14000193f:	mov    r9,rax
   140001942:	mov    QWORD PTR [rsp+0x30],rcx
   140001947:	mov    r8,rsi
   14000194a:	lea    rcx,[rsp+0x70]
   14000194f:	mov    QWORD PTR [rsp+0x28],rcx
   140001954:	xor    ecx,ecx
   140001956:	mov    QWORD PTR [rsp+0x20],rbx
   14000195b:	call   QWORD PTR [rip+0x16ff]        # 0x140003060
   140001961:	inc    edi
   140001963:	cmp    edi,0x2
   140001966:	jl     0x140001916
   140001968:	add    rsp,0x40
   14000196c:	pop    rdi
   14000196d:	pop    rsi
   14000196e:	pop    rbx
   14000196f:	ret
   140001970:	sub    rsp,0x28
   140001974:	call   0x14000220c
   140001979:	test   eax,eax
   14000197b:	je     0x14000199e
   14000197d:	mov    rax,QWORD PTR gs:0x30
   140001986:	mov    rcx,QWORD PTR [rax+0x8]
   14000198a:	jmp    0x140001991
   14000198c:	cmp    rcx,rax
   14000198f:	je     0x1400019a5
   140001991:	xor    eax,eax
   140001993:	lock cmpxchg QWORD PTR [rip+0x499c],rcx        # 0x140006338
   14000199c:	jne    0x14000198c
   14000199e:	xor    al,al
   1400019a0:	add    rsp,0x28
   1400019a4:	ret
   1400019a5:	mov    al,0x1
   1400019a7:	jmp    0x1400019a0
   1400019a9:	int3
   1400019aa:	int3
   1400019ab:	int3
   1400019ac:	sub    rsp,0x28
   1400019b0:	test   ecx,ecx
   1400019b2:	jne    0x1400019bb
   1400019b4:	mov    BYTE PTR [rip+0x4985],0x1        # 0x140006340
   1400019bb:	call   0x140001f74
   1400019c0:	call   0x140001c84
   1400019c5:	test   al,al
   1400019c7:	jne    0x1400019cd
   1400019c9:	xor    al,al
   1400019cb:	jmp    0x1400019e1
   1400019cd:	call   0x140001c84
   1400019d2:	test   al,al
   1400019d4:	jne    0x1400019df
   1400019d6:	xor    ecx,ecx
   1400019d8:	call   0x140001c84
   1400019dd:	jmp    0x1400019c9
   1400019df:	mov    al,0x1
   1400019e1:	add    rsp,0x28
   1400019e5:	ret
   1400019e6:	int3
   1400019e7:	int3
   1400019e8:	rex push rbx
   1400019ea:	sub    rsp,0x20
   1400019ee:	cmp    BYTE PTR [rip+0x494c],0x0        # 0x140006341
   1400019f5:	mov    ebx,ecx
   1400019f7:	jne    0x140001a60
   1400019f9:	cmp    ecx,0x1
   1400019fc:	ja     0x140001a68
   1400019fe:	call   0x14000220c
   140001a03:	test   eax,eax
   140001a05:	je     0x140001a2f
   140001a07:	test   ebx,ebx
   140001a09:	jne    0x140001a2f
   140001a0b:	lea    rcx,[rip+0x4936]        # 0x140006348
   140001a12:	call   0x1400022c2
   140001a17:	test   eax,eax
   140001a19:	jne    0x140001a2b
   140001a1b:	lea    rcx,[rip+0x493e]        # 0x140006360
   140001a22:	call   0x1400022c2
   140001a27:	test   eax,eax
   140001a29:	je     0x140001a59
   140001a2b:	xor    al,al
   140001a2d:	jmp    0x140001a62
   140001a2f:	movdqa xmm0,XMMWORD PTR [rip+0x1949]        # 0x140003380
   140001a37:	or     rax,0xffffffffffffffff
   140001a3b:	movdqu XMMWORD PTR [rip+0x4905],xmm0        # 0x140006348
   140001a43:	mov    QWORD PTR [rip+0x490e],rax        # 0x140006358
   140001a4a:	movdqu XMMWORD PTR [rip+0x490e],xmm0        # 0x140006360
   140001a52:	mov    QWORD PTR [rip+0x4917],rax        # 0x140006370
   140001a59:	mov    BYTE PTR [rip+0x48e1],0x1        # 0x140006341
   140001a60:	mov    al,0x1
   140001a62:	add    rsp,0x20
   140001a66:	pop    rbx
   140001a67:	ret
   140001a68:	mov    ecx,0x5
   140001a6d:	call   0x140001ce0
   140001a72:	int3
   140001a73:	int3
   140001a74:	sub    rsp,0x18
   140001a78:	mov    r8,rcx
   140001a7b:	mov    eax,0x5a4d
   140001a80:	cmp    WORD PTR [rip+0xffffffffffffe579],ax        # 0x140000000
   140001a87:	jne    0x140001b01
   140001a89:	movsxd rcx,DWORD PTR [rip+0xffffffffffffe5ac]        # 0x14000003c
   140001a90:	lea    rdx,[rip+0xffffffffffffe569]        # 0x140000000
   140001a97:	add    rcx,rdx
   140001a9a:	cmp    DWORD PTR [rcx],0x4550
   140001aa0:	jne    0x140001b01
   140001aa2:	mov    eax,0x20b
   140001aa7:	cmp    WORD PTR [rcx+0x18],ax
   140001aab:	jne    0x140001b01
   140001aad:	sub    r8,rdx
   140001ab0:	movzx  edx,WORD PTR [rcx+0x14]
   140001ab4:	add    rdx,0x18
   140001ab8:	add    rdx,rcx
   140001abb:	movzx  eax,WORD PTR [rcx+0x6]
   140001abf:	lea    rcx,[rax+rax*4]
   140001ac3:	lea    r9,[rdx+rcx*8]
   140001ac7:	mov    QWORD PTR [rsp],rdx
   140001acb:	cmp    rdx,r9
   140001ace:	je     0x140001ae8
   140001ad0:	mov    ecx,DWORD PTR [rdx+0xc]
   140001ad3:	cmp    r8,rcx
   140001ad6:	jb     0x140001ae2
   140001ad8:	mov    eax,DWORD PTR [rdx+0x8]
   140001adb:	add    eax,ecx
   140001add:	cmp    r8,rax
   140001ae0:	jb     0x140001aea
   140001ae2:	add    rdx,0x28
   140001ae6:	jmp    0x140001ac7
   140001ae8:	xor    edx,edx
   140001aea:	test   rdx,rdx
   140001aed:	jne    0x140001af3
   140001aef:	xor    al,al
   140001af1:	jmp    0x140001b07
   140001af3:	cmp    DWORD PTR [rdx+0x24],0x0
   140001af7:	jge    0x140001afd
   140001af9:	xor    al,al
   140001afb:	jmp    0x140001b07
   140001afd:	mov    al,0x1
   140001aff:	jmp    0x140001b07
   140001b01:	xor    al,al
   140001b03:	jmp    0x140001b07
   140001b05:	xor    al,al
   140001b07:	add    rsp,0x18
   140001b0b:	ret
   140001b0c:	rex push rbx
   140001b0e:	sub    rsp,0x20
   140001b12:	mov    bl,cl
   140001b14:	call   0x14000220c
   140001b19:	xor    edx,edx
   140001b1b:	test   eax,eax
   140001b1d:	je     0x140001b2a
   140001b1f:	test   bl,bl
   140001b21:	jne    0x140001b2a
   140001b23:	xchg   QWORD PTR [rip+0x480e],rdx        # 0x140006338
   140001b2a:	add    rsp,0x20
   140001b2e:	pop    rbx
   140001b2f:	ret
   140001b30:	rex push rbx
   140001b32:	sub    rsp,0x20
   140001b36:	cmp    BYTE PTR [rip+0x4803],0x0        # 0x140006340
   140001b3d:	mov    bl,cl
   140001b3f:	je     0x140001b45
   140001b41:	test   dl,dl
   140001b43:	jne    0x140001b51
   140001b45:	call   0x140001c84
   140001b4a:	mov    cl,bl
   140001b4c:	call   0x140001c84
   140001b51:	mov    al,0x1
   140001b53:	add    rsp,0x20
   140001b57:	pop    rbx
   140001b58:	ret
   140001b59:	int3
   140001b5a:	int3
   140001b5b:	int3
   140001b5c:	rex push rbx
   140001b5e:	sub    rsp,0x20
   140001b62:	cmp    QWORD PTR [rip+0x47de],0xffffffffffffffff        # 0x140006348
   140001b6a:	mov    rbx,rcx
   140001b6d:	jne    0x140001b76
   140001b6f:	call   0x1400022ce
   140001b74:	jmp    0x140001b85
   140001b76:	mov    rdx,rbx
   140001b79:	lea    rcx,[rip+0x47c8]        # 0x140006348
   140001b80:	call   0x1400022c8
   140001b85:	xor    edx,edx
   140001b87:	test   eax,eax
   140001b89:	cmove  rdx,rbx
   140001b8d:	mov    rax,rdx
   140001b90:	add    rsp,0x20
   140001b94:	pop    rbx
   140001b95:	ret
   140001b96:	int3
   140001b97:	int3
   140001b98:	sub    rsp,0x28
   140001b9c:	call   0x140001b5c
   140001ba1:	neg    rax
   140001ba4:	sbb    eax,eax
   140001ba6:	neg    eax
   140001ba8:	dec    eax
   140001baa:	add    rsp,0x28
   140001bae:	ret
   140001baf:	int3
   140001bb0:	mov    QWORD PTR [rsp+0x18],rbx
   140001bb5:	push   rbp
   140001bb6:	mov    rbp,rsp
   140001bb9:	sub    rsp,0x30
   140001bbd:	mov    rax,QWORD PTR [rip+0x417c]        # 0x140005d40
   140001bc4:	movabs rbx,0x2b992ddfa232
   140001bce:	cmp    rax,rbx
   140001bd1:	jne    0x140001c4a
   140001bd3:	lea    rcx,[rbp+0x10]
   140001bd7:	mov    QWORD PTR [rbp+0x10],0x0
   140001bdf:	call   QWORD PTR [rip+0x1433]        # 0x140003018
   140001be5:	mov    rax,QWORD PTR [rbp+0x10]
   140001be9:	mov    QWORD PTR [rbp-0x10],rax
   140001bed:	call   QWORD PTR [rip+0x142d]        # 0x140003020
   140001bf3:	mov    eax,eax
   140001bf5:	xor    QWORD PTR [rbp-0x10],rax
   140001bf9:	call   QWORD PTR [rip+0x1429]        # 0x140003028
   140001bff:	mov    eax,eax
   140001c01:	lea    rcx,[rbp+0x18]
   140001c05:	xor    QWORD PTR [rbp-0x10],rax
   140001c09:	call   QWORD PTR [rip+0x1421]        # 0x140003030
   140001c0f:	mov    eax,DWORD PTR [rbp+0x18]
   140001c12:	lea    rcx,[rbp-0x10]
   140001c16:	shl    rax,0x20
   140001c1a:	xor    rax,QWORD PTR [rbp+0x18]
   140001c1e:	xor    rax,QWORD PTR [rbp-0x10]
   140001c22:	xor    rax,rcx
   140001c25:	movabs rcx,0xffffffffffff
   140001c2f:	and    rax,rcx
   140001c32:	movabs rcx,0x2b992ddfa233
   140001c3c:	cmp    rax,rbx
   140001c3f:	cmove  rax,rcx
   140001c43:	mov    QWORD PTR [rip+0x40f6],rax        # 0x140005d40
   140001c4a:	mov    rbx,QWORD PTR [rsp+0x50]
   140001c4f:	not    rax
   140001c52:	mov    QWORD PTR [rip+0x4127],rax        # 0x140005d80
   140001c59:	add    rsp,0x30
   140001c5d:	pop    rbp
   140001c5e:	ret
   140001c5f:	int3
   140001c60:	xor    eax,eax
   140001c62:	ret
   140001c63:	int3
   140001c64:	mov    eax,0x1
   140001c69:	ret
   140001c6a:	int3
   140001c6b:	int3
   140001c6c:	mov    eax,0x4000
   140001c71:	ret
   140001c72:	int3
   140001c73:	int3
   140001c74:	lea    rcx,[rip+0x4705]        # 0x140006380
   140001c7b:	rex.W jmp QWORD PTR [rip+0x138e]        # 0x140003010
   140001c82:	int3
   140001c83:	int3
   140001c84:	mov    al,0x1
   140001c86:	ret
   140001c87:	int3
   140001c88:	ret    0x0
   140001c8b:	int3
   140001c8c:	lea    rax,[rip+0x46fd]        # 0x140006390
   140001c93:	ret
   140001c94:	lea    rax,[rip+0x46fd]        # 0x140006398
   140001c9b:	ret
   140001c9c:	sub    rsp,0x28
   140001ca0:	call   0x140001c8c
   140001ca5:	or     QWORD PTR [rax],0x24
   140001ca9:	call   0x140001c94
   140001cae:	or     QWORD PTR [rax],0x2
   140001cb2:	add    rsp,0x28
   140001cb6:	ret
   140001cb7:	int3
   140001cb8:	xor    eax,eax
   140001cba:	cmp    DWORD PTR [rip+0x40cc],eax        # 0x140005d8c
   140001cc0:	sete   al
   140001cc3:	ret
   140001cc4:	lea    rax,[rip+0x46ed]        # 0x1400063b8
   140001ccb:	ret
   140001ccc:	lea    rax,[rip+0x46dd]        # 0x1400063b0
   140001cd3:	ret
   140001cd4:	mov    DWORD PTR [rip+0x46c2],0x0        # 0x1400063a0
   140001cde:	ret
   140001cdf:	int3
   140001ce0:	mov    QWORD PTR [rsp+0x8],rbx
   140001ce5:	push   rbp
   140001ce6:	lea    rbp,[rsp-0x4c0]
   140001cee:	sub    rsp,0x5c0
   140001cf5:	mov    ebx,ecx
   140001cf7:	mov    ecx,0x17
   140001cfc:	call   QWORD PTR [rip+0x1336]        # 0x140003038
   140001d02:	test   eax,eax
   140001d04:	je     0x140001d0a
   140001d06:	mov    ecx,ebx
   140001d08:	int    0x29
   140001d0a:	mov    ecx,0x3
   140001d0f:	call   0x140001cd4
   140001d14:	xor    edx,edx
   140001d16:	lea    rcx,[rbp-0x10]
   140001d1a:	mov    r8d,0x4d0
   140001d20:	call   0x140002244
   140001d25:	lea    rcx,[rbp-0x10]
   140001d29:	call   QWORD PTR [rip+0x1341]        # 0x140003070
   140001d2f:	mov    rbx,QWORD PTR [rbp+0xe8]
   140001d36:	lea    rdx,[rbp+0x4d8]
   140001d3d:	mov    rcx,rbx
   140001d40:	xor    r8d,r8d
   140001d43:	call   QWORD PTR [rip+0x131f]        # 0x140003068
   140001d49:	test   rax,rax
   140001d4c:	je     0x140001d8d
   140001d4e:	mov    rdx,QWORD PTR [rbp+0x4d8]
   140001d55:	lea    rcx,[rbp+0x4e0]
   140001d5c:	mov    QWORD PTR [rsp+0x38],0x0
   140001d65:	mov    r9,rax
   140001d68:	mov    QWORD PTR [rsp+0x30],rcx
   140001d6d:	mov    r8,rbx
   140001d70:	lea    rcx,[rbp+0x4e8]
   140001d77:	mov    QWORD PTR [rsp+0x28],rcx
   140001d7c:	lea    rcx,[rbp-0x10]
   140001d80:	mov    QWORD PTR [rsp+0x20],rcx
   140001d85:	xor    ecx,ecx
   140001d87:	call   QWORD PTR [rip+0x12d3]        # 0x140003060
   140001d8d:	mov    rax,QWORD PTR [rbp+0x4c8]
   140001d94:	lea    rcx,[rsp+0x50]
   140001d99:	mov    QWORD PTR [rbp+0xe8],rax
   140001da0:	xor    edx,edx
   140001da2:	lea    rax,[rbp+0x4c8]
   140001da9:	mov    r8d,0x98
   140001daf:	add    rax,0x8
   140001db3:	mov    QWORD PTR [rbp+0x88],rax
   140001dba:	call   0x140002244
   140001dbf:	mov    rax,QWORD PTR [rbp+0x4c8]
   140001dc6:	mov    QWORD PTR [rsp+0x60],rax
   140001dcb:	mov    DWORD PTR [rsp+0x50],0x40000015
   140001dd3:	mov    DWORD PTR [rsp+0x54],0x1
   140001ddb:	call   QWORD PTR [rip+0x1227]        # 0x140003008
   140001de1:	mov    ebx,eax
   140001de3:	xor    ecx,ecx
   140001de5:	lea    rax,[rsp+0x50]
   140001dea:	mov    QWORD PTR [rsp+0x40],rax
   140001def:	lea    rax,[rbp-0x10]
   140001df3:	mov    QWORD PTR [rsp+0x48],rax
   140001df8:	call   QWORD PTR [rip+0x1252]        # 0x140003050
   140001dfe:	lea    rcx,[rsp+0x40]
   140001e03:	call   QWORD PTR [rip+0x124f]        # 0x140003058
   140001e09:	test   eax,eax
   140001e0b:	jne    0x140001e1a
   140001e0d:	cmp    ebx,0x1
   140001e10:	je     0x140001e1a
   140001e12:	lea    ecx,[rax+0x3]
   140001e15:	call   0x140001cd4
   140001e1a:	mov    rbx,QWORD PTR [rsp+0x5d0]
   140001e22:	add    rsp,0x5c0
   140001e29:	pop    rbp
   140001e2a:	ret
   140001e2b:	int3
   140001e2c:	jmp    0x140001c60
   140001e31:	int3
   140001e32:	int3
   140001e33:	int3
   140001e34:	sub    rsp,0x28
   140001e38:	xor    ecx,ecx
   140001e3a:	call   QWORD PTR [rip+0x11c0]        # 0x140003000
   140001e40:	test   rax,rax
   140001e43:	je     0x140001e7f
   140001e45:	mov    ecx,0x5a4d
   140001e4a:	cmp    WORD PTR [rax],cx
   140001e4d:	jne    0x140001e7f
   140001e4f:	movsxd rcx,DWORD PTR [rax+0x3c]
   140001e53:	cmp    DWORD PTR [rcx+rax*1],0x4550
   140001e5a:	jne    0x140001e7f
   140001e5c:	mov    edx,0x20b
   140001e61:	cmp    WORD PTR [rcx+rax*1+0x18],dx
   140001e66:	jne    0x140001e7f
   140001e68:	cmp    DWORD PTR [rcx+rax*1+0x84],0xe
   140001e70:	jbe    0x140001e7f
   140001e72:	cmp    DWORD PTR [rcx+rax*1+0xf8],0x0
   140001e7a:	setne  al
   140001e7d:	jmp    0x140001e81
   140001e7f:	xor    al,al
   140001e81:	add    rsp,0x28
   140001e85:	ret
   140001e86:	int3
   140001e87:	int3
   140001e88:	lea    rcx,[rip+0x9]        # 0x140001e98
   140001e8f:	rex.W jmp QWORD PTR [rip+0x11ba]        # 0x140003050
   140001e96:	int3
   140001e97:	int3
   140001e98:	mov    QWORD PTR [rsp+0x8],rbx
   140001e9d:	push   rdi
   140001e9e:	sub    rsp,0x20
   140001ea2:	mov    rbx,QWORD PTR [rcx]
   140001ea5:	mov    rdi,rcx
   140001ea8:	cmp    DWORD PTR [rbx],0xe06d7363
   140001eae:	jne    0x140001ed4
   140001eb0:	cmp    DWORD PTR [rbx+0x18],0x4
   140001eb4:	jne    0x140001ed4
   140001eb6:	mov    edx,DWORD PTR [rbx+0x20]
   140001eb9:	cmp    edx,0x19930520
   140001ebf:	je     0x140001ee1
   140001ec1:	lea    eax,[rdx-0x19930521]
   140001ec7:	cmp    eax,0x1
   140001eca:	jbe    0x140001ee1
   140001ecc:	cmp    edx,0x1994000
   140001ed2:	je     0x140001ee1
   140001ed4:	mov    rbx,QWORD PTR [rsp+0x30]
   140001ed9:	xor    eax,eax
   140001edb:	add    rsp,0x20
   140001edf:	pop    rdi
   140001ee0:	ret
   140001ee1:	call   0x140002238
   140001ee6:	mov    QWORD PTR [rax],rbx
   140001ee9:	mov    rbx,QWORD PTR [rdi+0x8]
   140001eed:	call   0x14000223e
   140001ef2:	mov    QWORD PTR [rax],rbx
   140001ef5:	call   0x1400022d4
   140001efa:	int3
   140001efb:	int3
   140001efc:	mov    QWORD PTR [rsp+0x8],rbx
   140001f01:	push   rdi
   140001f02:	sub    rsp,0x20
   140001f06:	lea    rbx,[rip+0x18cb]        # 0x1400037d8
   140001f0d:	lea    rdi,[rip+0x18c4]        # 0x1400037d8
   140001f14:	jmp    0x140001f28
   140001f16:	mov    rax,QWORD PTR [rbx]
   140001f19:	test   rax,rax
   140001f1c:	je     0x140001f24
   140001f1e:	call   QWORD PTR [rip+0x1354]        # 0x140003278
   140001f24:	add    rbx,0x8
   140001f28:	cmp    rbx,rdi
   140001f2b:	jb     0x140001f16
   140001f2d:	mov    rbx,QWORD PTR [rsp+0x30]
   140001f32:	add    rsp,0x20
   140001f36:	pop    rdi
   140001f37:	ret
   140001f38:	mov    QWORD PTR [rsp+0x8],rbx
   140001f3d:	push   rdi
   140001f3e:	sub    rsp,0x20
   140001f42:	lea    rbx,[rip+0x189f]        # 0x1400037e8
   140001f49:	lea    rdi,[rip+0x1898]        # 0x1400037e8
   140001f50:	jmp    0x140001f64
   140001f52:	mov    rax,QWORD PTR [rbx]
   140001f55:	test   rax,rax
   140001f58:	je     0x140001f60
   140001f5a:	call   QWORD PTR [rip+0x1318]        # 0x140003278
   140001f60:	add    rbx,0x8
   140001f64:	cmp    rbx,rdi
   140001f67:	jb     0x140001f52
   140001f69:	mov    rbx,QWORD PTR [rsp+0x30]
   140001f6e:	add    rsp,0x20
   140001f72:	pop    rdi
   140001f73:	ret
   140001f74:	mov    QWORD PTR [rsp+0x10],rbx
   140001f79:	mov    QWORD PTR [rsp+0x18],rbp
   140001f7e:	mov    QWORD PTR [rsp+0x20],rsi
   140001f83:	push   rdi
   140001f84:	sub    rsp,0x10
   140001f88:	xor    eax,eax
   140001f8a:	xor    ecx,ecx
   140001f8c:	cpuid
   140001f8e:	xor    ecx,0x6c65746e
   140001f94:	xor    edx,0x49656e69
   140001f9a:	or     edx,ecx
   140001f9c:	mov    ebp,eax
   140001f9e:	mov    eax,0x1
   140001fa3:	xor    ebx,0x756e6547
   140001fa9:	or     edx,ebx
   140001fab:	lea    ecx,[rax-0x1]
   140001fae:	cpuid
   140001fb0:	mov    edi,ecx
   140001fb2:	jne    0x140002012
   140001fb4:	and    eax,0xfff3ff0
   140001fb9:	mov    QWORD PTR [rip+0x3ddc],0x8000        # 0x140005da0
   140001fc4:	mov    QWORD PTR [rip+0x3dd9],0xffffffffffffffff        # 0x140005da8
   140001fcf:	cmp    eax,0x106c0
   140001fd4:	je     0x140001ffe
   140001fd6:	cmp    eax,0x20660
   140001fdb:	je     0x140001ffe
   140001fdd:	cmp    eax,0x20670
   140001fe2:	je     0x140001ffe
   140001fe4:	add    eax,0xfffcf9b0
   140001fe9:	cmp    eax,0x20
   140001fec:	ja     0x140002012
   140001fee:	movabs rcx,0x100010001
   140001ff8:	bt     rcx,rax
   140001ffc:	jae    0x140002012
   140001ffe:	mov    r8d,DWORD PTR [rip+0x43a3]        # 0x1400063a8
   140002005:	or     r8d,0x1
   140002009:	mov    DWORD PTR [rip+0x4398],r8d        # 0x1400063a8
   140002010:	jmp    0x140002019
   140002012:	mov    r8d,DWORD PTR [rip+0x438f]        # 0x1400063a8
   140002019:	xor    r9d,r9d
   14000201c:	mov    esi,r9d
   14000201f:	mov    r10d,r9d
   140002022:	mov    r11d,r9d
   140002025:	cmp    ebp,0x7
   140002028:	jl     0x14000206a
   14000202a:	lea    eax,[r9+0x7]
   14000202e:	xor    ecx,ecx
   140002030:	cpuid
   140002032:	mov    esi,edx
   140002034:	mov    r9d,ebx
   140002037:	bt     ebx,0x9
   14000203b:	jae    0x140002048
   14000203d:	or     r8d,0x2
   140002041:	mov    DWORD PTR [rip+0x4360],r8d        # 0x1400063a8
   140002048:	cmp    eax,0x1
   14000204b:	jl     0x14000205a
   14000204d:	mov    eax,0x7
   140002052:	lea    ecx,[rax-0x6]
   140002055:	cpuid
   140002057:	mov    r10d,edx
   14000205a:	mov    eax,0x24
   14000205f:	cmp    ebp,eax
   140002061:	jl     0x14000206a
   140002063:	xor    ecx,ecx
   140002065:	cpuid
   140002067:	mov    r11d,ebx
   14000206a:	mov    rax,QWORD PTR [rip+0x3d1f]        # 0x140005d90
   140002071:	and    rax,0xfffffffffffffffe
   140002075:	mov    DWORD PTR [rip+0x3d19],0x1        # 0x140005d98
   14000207f:	mov    DWORD PTR [rip+0x3d13],0x2        # 0x140005d9c
   140002089:	mov    QWORD PTR [rip+0x3d00],rax        # 0x140005d90
   140002090:	bt     edi,0x14
   140002094:	jae    0x1400020b5
   140002096:	and    rax,0xffffffffffffffef
   14000209a:	mov    DWORD PTR [rip+0x3cf4],0x2        # 0x140005d98
   1400020a4:	mov    QWORD PTR [rip+0x3ce5],rax        # 0x140005d90
   1400020ab:	mov    DWORD PTR [rip+0x3ce7],0x6        # 0x140005d9c
   1400020b5:	bt     edi,0x1b
   1400020b9:	jae    0x1400021f2
   1400020bf:	xor    ecx,ecx
   1400020c1:	xgetbv
   1400020c4:	shl    rdx,0x20
   1400020c8:	or     rdx,rax
   1400020cb:	mov    QWORD PTR [rsp+0x20],rdx
   1400020d0:	bt     edi,0x1c
   1400020d4:	jae    0x1400021d6
   1400020da:	mov    rax,QWORD PTR [rsp+0x20]
   1400020df:	and    al,0x6
   1400020e1:	cmp    al,0x6
   1400020e3:	jne    0x1400021d6
   1400020e9:	mov    eax,DWORD PTR [rip+0x3cad]        # 0x140005d9c
   1400020ef:	mov    dl,0xe0
   1400020f1:	or     eax,0x8
   1400020f4:	mov    DWORD PTR [rip+0x3c9a],0x3        # 0x140005d98
   1400020fe:	mov    DWORD PTR [rip+0x3c98],eax        # 0x140005d9c
   140002104:	test   r9b,0x20
   140002108:	je     0x14000216c
   14000210a:	or     eax,0x20
   14000210d:	mov    DWORD PTR [rip+0x3c81],0x5        # 0x140005d98
   140002117:	mov    DWORD PTR [rip+0x3c7f],eax        # 0x140005d9c
   14000211d:	mov    ecx,0xd0030000
   140002122:	mov    rax,QWORD PTR [rip+0x3c67]        # 0x140005d90
   140002129:	and    r9d,ecx
   14000212c:	and    rax,0xfffffffffffffffd
   140002130:	mov    QWORD PTR [rip+0x3c59],rax        # 0x140005d90
   140002137:	cmp    r9d,ecx
   14000213a:	jne    0x140002173
   14000213c:	mov    rax,QWORD PTR [rsp+0x20]
   140002141:	and    al,dl
   140002143:	cmp    al,dl
   140002145:	jne    0x14000216c
   140002147:	mov    rax,QWORD PTR [rip+0x3c42]        # 0x140005d90
   14000214e:	or     DWORD PTR [rip+0x3c47],0x40        # 0x140005d9c
   140002155:	and    rax,0xffffffffffffffdb
   140002159:	mov    DWORD PTR [rip+0x3c35],0x6        # 0x140005d98
   140002163:	mov    QWORD PTR [rip+0x3c26],rax        # 0x140005d90
   14000216a:	jmp    0x140002173
   14000216c:	mov    rax,QWORD PTR [rip+0x3c1d]        # 0x140005d90
   140002173:	bt     esi,0x17
   140002177:	jae    0x140002185
   140002179:	btr    rax,0x18
   14000217e:	mov    QWORD PTR [rip+0x3c0b],rax        # 0x140005d90
   140002185:	bt     r10d,0x13
   14000218a:	jae    0x1400021d6
   14000218c:	mov    rax,QWORD PTR [rsp+0x20]
   140002191:	and    al,dl
   140002193:	cmp    al,dl
   140002195:	jne    0x1400021d6
   140002197:	mov    ecx,r11d
   14000219a:	mov    eax,r11d
   14000219d:	shr    rcx,0x10
   1400021a1:	and    eax,0x400ff
   1400021a6:	and    ecx,0x6
   1400021a9:	mov    DWORD PTR [rip+0x41f5],eax        # 0x1400063a4
   1400021af:	or     rcx,0x1000029
   1400021b6:	not    rcx
   1400021b9:	and    rcx,QWORD PTR [rip+0x3bd0]        # 0x140005d90
   1400021c0:	mov    QWORD PTR [rip+0x3bc9],rcx        # 0x140005d90
   1400021c7:	cmp    al,0x1
   1400021c9:	jbe    0x1400021d6
   1400021cb:	and    rcx,0xffffffffffffffbf
   1400021cf:	mov    QWORD PTR [rip+0x3bba],rcx        # 0x140005d90
   1400021d6:	bt     r10d,0x15
   1400021db:	jae    0x1400021f2
   1400021dd:	mov    rax,QWORD PTR [rsp+0x20]
   1400021e2:	bt     rax,0x13
   1400021e7:	jae    0x1400021f2
   1400021e9:	btr    QWORD PTR [rip+0x3b9e],0x7        # 0x140005d90
   1400021f2:	mov    rbx,QWORD PTR [rsp+0x28]
   1400021f7:	xor    eax,eax
   1400021f9:	mov    rbp,QWORD PTR [rsp+0x30]
   1400021fe:	mov    rsi,QWORD PTR [rsp+0x38]
   140002203:	add    rsp,0x10
   140002207:	pop    rdi
   140002208:	ret
   140002209:	int3
   14000220a:	int3
   14000220b:	int3
   14000220c:	xor    eax,eax
   14000220e:	cmp    DWORD PTR [rip+0x3b9c],eax        # 0x140005db0
   140002214:	setne  al
   140002217:	ret
   140002218:	int3
   140002219:	int3
   14000221a:	int3
   14000221b:	int3
   14000221c:	int3
   14000221d:	int3
   14000221e:	int3
   14000221f:	int3
   140002220:	jmp    QWORD PTR [rip+0xf0a]        # 0x140003130
   140002226:	jmp    QWORD PTR [rip+0xf3c]        # 0x140003168
   14000222c:	jmp    QWORD PTR [rip+0xf0e]        # 0x140003140
   140002232:	jmp    QWORD PTR [rip+0xf10]        # 0x140003148
   140002238:	jmp    QWORD PTR [rip+0xf12]        # 0x140003150
   14000223e:	jmp    QWORD PTR [rip+0xf14]        # 0x140003158
   140002244:	jmp    QWORD PTR [rip+0xeee]        # 0x140003138
   14000224a:	jmp    QWORD PTR [rip+0x1008]        # 0x140003258
   140002250:	jmp    QWORD PTR [rip+0xf9a]        # 0x1400031f0
   140002256:	jmp    QWORD PTR [rip+0xfa4]        # 0x140003200
   14000225c:	jmp    QWORD PTR [rip+0xf36]        # 0x140003198
   140002262:	jmp    QWORD PTR [rip+0xf68]        # 0x1400031d0
   140002268:	jmp    QWORD PTR [rip+0xf5a]        # 0x1400031c8
   14000226e:	jmp    QWORD PTR [rip+0xf34]        # 0x1400031a8
   140002274:	jmp    QWORD PTR [rip+0xf36]        # 0x1400031b0
   14000227a:	jmp    QWORD PTR [rip+0xf38]        # 0x1400031b8
   140002280:	jmp    QWORD PTR [rip+0xf3a]        # 0x1400031c0
   140002286:	jmp    QWORD PTR [rip+0xf7c]        # 0x140003208
   14000228c:	jmp    QWORD PTR [rip+0xfae]        # 0x140003240
   140002292:	jmp    QWORD PTR [rip+0xf40]        # 0x1400031d8
   140002298:	jmp    QWORD PTR [rip+0xf42]        # 0x1400031e0
   14000229e:	jmp    QWORD PTR [rip+0xf44]        # 0x1400031e8
   1400022a4:	jmp    QWORD PTR [rip+0xf86]        # 0x140003230
   1400022aa:	jmp    QWORD PTR [rip+0xf48]        # 0x1400031f8
   1400022b0:	jmp    QWORD PTR [rip+0xed2]        # 0x140003188
   1400022b6:	jmp    QWORD PTR [rip+0xebc]        # 0x140003178
   1400022bc:	jmp    QWORD PTR [rip+0xf86]        # 0x140003248
   1400022c2:	jmp    QWORD PTR [rip+0xf50]        # 0x140003218
   1400022c8:	jmp    QWORD PTR [rip+0xf52]        # 0x140003220
   1400022ce:	jmp    QWORD PTR [rip+0xf54]        # 0x140003228
   1400022d4:	jmp    QWORD PTR [rip+0xf36]        # 0x140003210
   1400022da:	int3
   1400022db:	int3
   1400022dc:	int3
   1400022dd:	int3
   1400022de:	int3
   1400022df:	int3
   1400022e0:	int3
   1400022e1:	int3
   1400022e2:	int3
   1400022e3:	int3
   1400022e4:	int3
   1400022e5:	int3
   1400022e6:	data16 nop WORD PTR [rax+rax*1+0x0]
   1400022f0:	jmp    rax
   1400022f2:	int3
   1400022f3:	int3
   1400022f4:	int3
   1400022f5:	int3
   1400022f6:	int3
   1400022f7:	int3
   1400022f8:	int3
   1400022f9:	int3
   1400022fa:	int3
   1400022fb:	int3
   1400022fc:	int3
   1400022fd:	int3
   1400022fe:	int3
   1400022ff:	int3
   140002300:	int3
   140002301:	int3
   140002302:	int3
   140002303:	int3
   140002304:	int3
   140002305:	int3
   140002306:	data16 nop WORD PTR [rax+rax*1+0x0]
   140002310:	jmp    QWORD PTR [rip+0xf62]        # 0x140003278
   140002316:	int3
   140002317:	int3
   140002318:	int3
   140002319:	int3
   14000231a:	int3
   14000231b:	int3
   14000231c:	int3
   14000231d:	int3
   14000231e:	int3
   14000231f:	int3
   140002320:	lea    rcx,[rdx+0x20]
   140002327:	jmp    0x1400012e0
   14000232c:	int3
   14000232d:	int3
   14000232e:	int3
   14000232f:	int3
   140002330:	lea    rcx,[rdx+0x20]
   140002337:	jmp    0x1400012b0
   14000233c:	int3
   14000233d:	int3
   14000233e:	int3
   14000233f:	int3
   140002340:	mov    QWORD PTR [rsp+0x10],rdx
   140002345:	push   rbp
   140002346:	sub    rsp,0x20
   14000234a:	mov    rbp,rdx
   14000234d:	mov    rdx,QWORD PTR [rbp+0x70]
   140002351:	mov    rax,QWORD PTR [rdx]
   140002354:	movsxd rcx,DWORD PTR [rax+0x4]
   140002358:	add    rcx,rdx
   14000235b:	mov    r8b,0x1
   14000235e:	mov    edx,0x4
   140002363:	call   QWORD PTR [rip+0xd7f]        # 0x1400030e8
   140002369:	nop
   14000236a:	movabs rax,0x0
   140002374:	add    rsp,0x20
   140002378:	pop    rbp
   140002379:	ret
   14000237a:	int3
   14000237b:	rex push rbp
   14000237d:	sub    rsp,0x20
   140002381:	mov    rbp,rdx
   140002384:	mov    rdx,rcx
   140002387:	mov    rcx,QWORD PTR [rcx]
   14000238a:	mov    ecx,DWORD PTR [rcx]
   14000238c:	call   0x140002250
   140002391:	nop
   140002392:	add    rsp,0x20
   140002396:	pop    rbp
   140002397:	ret
   140002398:	int3
   140002399:	rex push rbp
   14000239b:	mov    rbp,rdx
   14000239e:	mov    rax,QWORD PTR [rcx]
   1400023a1:	xor    ecx,ecx
   1400023a3:	cmp    DWORD PTR [rax],0xc0000005
   1400023a9:	sete   cl
   1400023ac:	mov    eax,ecx
   1400023ae:	pop    rbp
   1400023af:	ret
   1400023b0:	int3
