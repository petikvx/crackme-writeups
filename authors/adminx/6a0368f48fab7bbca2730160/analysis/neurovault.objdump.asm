
neurovault.exe:     file format pei-x86-64


Disassembly of section .text:

0000000140001000 <.text>:
   140001000:	c3                   	ret
   140001001:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001005:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000100c:	00 00 00 00 
   140001010:	31 c9                	xor    ecx,ecx
   140001012:	e9 09 30 00 00       	jmp    0x140004020
   140001017:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000101e:	00 00 
   140001020:	41 57                	push   r15
   140001022:	41 56                	push   r14
   140001024:	41 55                	push   r13
   140001026:	41 54                	push   r12
   140001028:	55                   	push   rbp
   140001029:	57                   	push   rdi
   14000102a:	56                   	push   rsi
   14000102b:	53                   	push   rbx
   14000102c:	48 83 ec 58          	sub    rsp,0x58
   140001030:	65 48 8b 04 25 30 00 	mov    rax,QWORD PTR gs:0x30
   140001037:	00 00 
   140001039:	48 8b 70 08          	mov    rsi,QWORD PTR [rax+0x8]
   14000103d:	48 8b 1d 2c 57 00 00 	mov    rbx,QWORD PTR [rip+0x572c]        # 0x140006770
   140001044:	48 8b 3d d5 92 00 00 	mov    rdi,QWORD PTR [rip+0x92d5]        # 0x14000a320
   14000104b:	eb 13                	jmp    0x140001060
   14000104d:	0f 1f 00             	nop    DWORD PTR [rax]
   140001050:	48 39 c6             	cmp    rsi,rax
   140001053:	0f 84 af 00 00 00    	je     0x140001108
   140001059:	b9 e8 03 00 00       	mov    ecx,0x3e8
   14000105e:	ff d7                	call   rdi
   140001060:	31 c0                	xor    eax,eax
   140001062:	f0 48 0f b1 33       	lock cmpxchg QWORD PTR [rbx],rsi
   140001067:	75 e7                	jne    0x140001050
   140001069:	45 31 ed             	xor    r13d,r13d
   14000106c:	48 8b 2d 0d 57 00 00 	mov    rbp,QWORD PTR [rip+0x570d]        # 0x140006780
   140001073:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   140001076:	83 f8 01             	cmp    eax,0x1
   140001079:	0f 84 8f 03 00 00    	je     0x14000140e
   14000107f:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   140001082:	85 c0                	test   eax,eax
   140001084:	0f 84 b6 00 00 00    	je     0x140001140
   14000108a:	c7 05 70 7f 00 00 01 	mov    DWORD PTR [rip+0x7f70],0x1        # 0x140009004
   140001091:	00 00 00 
   140001094:	45 85 ed             	test   r13d,r13d
   140001097:	0f 84 93 00 00 00    	je     0x140001130
   14000109d:	48 8b 05 4c 56 00 00 	mov    rax,QWORD PTR [rip+0x564c]        # 0x1400066f0
   1400010a4:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400010a7:	48 85 c0             	test   rax,rax
   1400010aa:	74 0c                	je     0x1400010b8
   1400010ac:	45 31 c0             	xor    r8d,r8d
   1400010af:	ba 02 00 00 00       	mov    edx,0x2
   1400010b4:	31 c9                	xor    ecx,ecx
   1400010b6:	ff d0                	call   rax
   1400010b8:	e8 83 2e 00 00       	call   0x140003f40
   1400010bd:	4c 8b 05 4c 7f 00 00 	mov    r8,QWORD PTR [rip+0x7f4c]        # 0x140009010
   1400010c4:	8b 0d 56 7f 00 00    	mov    ecx,DWORD PTR [rip+0x7f56]        # 0x140009020
   1400010ca:	4c 89 00             	mov    QWORD PTR [rax],r8
   1400010cd:	48 8b 15 44 7f 00 00 	mov    rdx,QWORD PTR [rip+0x7f44]        # 0x140009018
   1400010d4:	e8 87 30 00 00       	call   0x140004160
   1400010d9:	8b 0d 29 7f 00 00    	mov    ecx,DWORD PTR [rip+0x7f29]        # 0x140009008
   1400010df:	85 c9                	test   ecx,ecx
   1400010e1:	0f 84 20 03 00 00    	je     0x140001407
   1400010e7:	8b 15 17 7f 00 00    	mov    edx,DWORD PTR [rip+0x7f17]        # 0x140009004
   1400010ed:	85 d2                	test   edx,edx
   1400010ef:	74 27                	je     0x140001118
   1400010f1:	48 83 c4 58          	add    rsp,0x58
   1400010f5:	5b                   	pop    rbx
   1400010f6:	5e                   	pop    rsi
   1400010f7:	5f                   	pop    rdi
   1400010f8:	5d                   	pop    rbp
   1400010f9:	41 5c                	pop    r12
   1400010fb:	41 5d                	pop    r13
   1400010fd:	41 5e                	pop    r14
   1400010ff:	41 5f                	pop    r15
   140001101:	c3                   	ret
   140001102:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140001108:	41 bd 01 00 00 00    	mov    r13d,0x1
   14000110e:	e9 59 ff ff ff       	jmp    0x14000106c
   140001113:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001118:	89 44 24 3c          	mov    DWORD PTR [rsp+0x3c],eax
   14000111c:	e8 2f 2f 00 00       	call   0x140004050
   140001121:	8b 44 24 3c          	mov    eax,DWORD PTR [rsp+0x3c]
   140001125:	eb ca                	jmp    0x1400010f1
   140001127:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000112e:	00 00 
   140001130:	31 c0                	xor    eax,eax
   140001132:	48 87 03             	xchg   QWORD PTR [rbx],rax
   140001135:	e9 63 ff ff ff       	jmp    0x14000109d
   14000113a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140001140:	b9 02 00 00 00       	mov    ecx,0x2
   140001145:	c7 45 00 01 00 00 00 	mov    DWORD PTR [rbp+0x0],0x1
   14000114c:	e8 af 2e 00 00       	call   0x140004000
   140001151:	45 31 c9             	xor    r9d,r9d
   140001154:	41 b8 04 00 00 00    	mov    r8d,0x4
   14000115a:	31 d2                	xor    edx,edx
   14000115c:	48 89 c1             	mov    rcx,rax
   14000115f:	e8 d4 2e 00 00       	call   0x140004038
   140001164:	48 8d 0d a5 fe ff ff 	lea    rcx,[rip+0xfffffffffffffea5]        # 0x140001010
   14000116b:	e8 f0 2e 00 00       	call   0x140004060
   140001170:	89 c6                	mov    esi,eax
   140001172:	85 c0                	test   eax,eax
   140001174:	0f 85 7e 02 00 00    	jne    0x1400013f8
   14000117a:	e8 01 1f 00 00       	call   0x140003080
   14000117f:	48 8d 0d 7a 24 00 00 	lea    rcx,[rip+0x247a]        # 0x140003600
   140001186:	ff 15 8c 91 00 00    	call   QWORD PTR [rip+0x918c]        # 0x14000a318
   14000118c:	48 8b 15 cd 55 00 00 	mov    rdx,QWORD PTR [rip+0x55cd]        # 0x140006760
   140001193:	48 8d 0d 66 fe ff ff 	lea    rcx,[rip+0xfffffffffffffe66]        # 0x140001000
   14000119a:	48 89 02             	mov    QWORD PTR [rdx],rax
   14000119d:	e8 ee 2e 00 00       	call   0x140004090
   1400011a2:	e8 b9 28 00 00       	call   0x140003a60
   1400011a7:	48 8b 05 82 55 00 00 	mov    rax,QWORD PTR [rip+0x5582]        # 0x140006730
   1400011ae:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   1400011b4:	48 8b 05 85 55 00 00 	mov    rax,QWORD PTR [rip+0x5585]        # 0x140006740
   1400011bb:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   1400011c1:	48 8b 05 88 55 00 00 	mov    rax,QWORD PTR [rip+0x5588]        # 0x140006750
   1400011c8:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   1400011ce:	48 8b 05 eb 54 00 00 	mov    rax,QWORD PTR [rip+0x54eb]        # 0x1400066c0
   1400011d5:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   1400011da:	75 44                	jne    0x140001220
   1400011dc:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   1400011e0:	48 01 d0             	add    rax,rdx
   1400011e3:	81 38 50 45 00 00    	cmp    DWORD PTR [rax],0x4550
   1400011e9:	75 35                	jne    0x140001220
   1400011eb:	0f b7 50 18          	movzx  edx,WORD PTR [rax+0x18]
   1400011ef:	66 81 fa 0b 01       	cmp    dx,0x10b
   1400011f4:	0f 84 df 01 00 00    	je     0x1400013d9
   1400011fa:	66 81 fa 0b 02       	cmp    dx,0x20b
   1400011ff:	75 1f                	jne    0x140001220
   140001201:	83 b8 84 00 00 00 0e 	cmp    DWORD PTR [rax+0x84],0xe
   140001208:	76 16                	jbe    0x140001220
   14000120a:	44 8b 88 f8 00 00 00 	mov    r9d,DWORD PTR [rax+0xf8]
   140001211:	31 f6                	xor    esi,esi
   140001213:	45 85 c9             	test   r9d,r9d
   140001216:	40 0f 95 c6          	setne  sil
   14000121a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140001220:	48 8b 05 f9 54 00 00 	mov    rax,QWORD PTR [rip+0x54f9]        # 0x140006720
   140001227:	89 35 db 7d 00 00    	mov    DWORD PTR [rip+0x7ddb],esi        # 0x140009008
   14000122d:	44 8b 00             	mov    r8d,DWORD PTR [rax]
   140001230:	45 85 c0             	test   r8d,r8d
   140001233:	0f 85 2f 01 00 00    	jne    0x140001368
   140001239:	b9 01 00 00 00       	mov    ecx,0x1
   14000123e:	e8 35 2e 00 00       	call   0x140004078
   140001243:	e8 c8 2d 00 00       	call   0x140004010
   140001248:	48 8b 15 a1 55 00 00 	mov    rdx,QWORD PTR [rip+0x55a1]        # 0x1400067f0
   14000124f:	8b 12                	mov    edx,DWORD PTR [rdx]
   140001251:	89 10                	mov    DWORD PTR [rax],edx
   140001253:	e8 b0 2d 00 00       	call   0x140004008
   140001258:	48 8b 15 71 55 00 00 	mov    rdx,QWORD PTR [rip+0x5571]        # 0x1400067d0
   14000125f:	8b 12                	mov    edx,DWORD PTR [rdx]
   140001261:	89 10                	mov    DWORD PTR [rax],edx
   140001263:	e8 88 1a 00 00       	call   0x140002cf0
   140001268:	85 c0                	test   eax,eax
   14000126a:	0f 88 e9 00 00 00    	js     0x140001359
   140001270:	48 8b 05 29 54 00 00 	mov    rax,QWORD PTR [rip+0x5429]        # 0x1400066a0
   140001277:	83 38 01             	cmp    DWORD PTR [rax],0x1
   14000127a:	0f 84 48 01 00 00    	je     0x1400013c8
   140001280:	48 8b 05 79 54 00 00 	mov    rax,QWORD PTR [rip+0x5479]        # 0x140006700
   140001287:	83 38 ff             	cmp    DWORD PTR [rax],0xffffffff
   14000128a:	0f 84 29 01 00 00    	je     0x1400013b9
   140001290:	48 8b 15 29 55 00 00 	mov    rdx,QWORD PTR [rip+0x5529]        # 0x1400067c0
   140001297:	48 8b 0d 12 55 00 00 	mov    rcx,QWORD PTR [rip+0x5512]        # 0x1400067b0
   14000129e:	e8 e5 2d 00 00       	call   0x140004088
   1400012a3:	85 c0                	test   eax,eax
   1400012a5:	0f 85 52 01 00 00    	jne    0x1400013fd
   1400012ab:	48 8b 05 6e 55 00 00 	mov    rax,QWORD PTR [rip+0x556e]        # 0x140006820
   1400012b2:	4c 8d 05 57 7d 00 00 	lea    r8,[rip+0x7d57]        # 0x140009010
   1400012b9:	48 8d 15 58 7d 00 00 	lea    rdx,[rip+0x7d58]        # 0x140009018
   1400012c0:	48 8d 0d 59 7d 00 00 	lea    rcx,[rip+0x7d59]        # 0x140009020
   1400012c7:	8b 00                	mov    eax,DWORD PTR [rax]
   1400012c9:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   1400012cd:	48 8b 05 0c 55 00 00 	mov    rax,QWORD PTR [rip+0x550c]        # 0x1400067e0
   1400012d4:	44 8b 08             	mov    r9d,DWORD PTR [rax]
   1400012d7:	48 8d 44 24 4c       	lea    rax,[rsp+0x4c]
   1400012dc:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   1400012e1:	e8 9a 2c 00 00       	call   0x140003f80
   1400012e6:	85 c0                	test   eax,eax
   1400012e8:	78 6f                	js     0x140001359
   1400012ea:	4c 63 35 2f 7d 00 00 	movsxd r14,DWORD PTR [rip+0x7d2f]        # 0x140009020
   1400012f1:	41 8d 4e 01          	lea    ecx,[r14+0x1]
   1400012f5:	48 63 c9             	movsxd rcx,ecx
   1400012f8:	48 c1 e1 03          	shl    rcx,0x3
   1400012fc:	e8 f7 2d 00 00       	call   0x1400040f8
   140001301:	49 89 c4             	mov    r12,rax
   140001304:	48 85 c0             	test   rax,rax
   140001307:	74 50                	je     0x140001359
   140001309:	45 85 f6             	test   r14d,r14d
   14000130c:	7e 79                	jle    0x140001387
   14000130e:	4c 8b 3d 03 7d 00 00 	mov    r15,QWORD PTR [rip+0x7d03]        # 0x140009018
   140001315:	be 01 00 00 00       	mov    esi,0x1
   14000131a:	eb 1d                	jmp    0x140001339
   14000131c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001320:	49 8b 54 f7 f8       	mov    rdx,QWORD PTR [r15+rsi*8-0x8]
   140001325:	49 89 f8             	mov    r8,rdi
   140001328:	48 89 c1             	mov    rcx,rax
   14000132b:	e8 80 2d 00 00       	call   0x1400040b0
   140001330:	4c 39 f6             	cmp    rsi,r14
   140001333:	74 4b                	je     0x140001380
   140001335:	48 83 c6 01          	add    rsi,0x1
   140001339:	49 8b 4c f7 f8       	mov    rcx,QWORD PTR [r15+rsi*8-0x8]
   14000133e:	e8 a5 2c 00 00       	call   0x140003fe8
   140001343:	48 8d 78 01          	lea    rdi,[rax+0x1]
   140001347:	48 89 f9             	mov    rcx,rdi
   14000134a:	e8 a9 2d 00 00       	call   0x1400040f8
   14000134f:	49 89 44 f4 f8       	mov    QWORD PTR [r12+rsi*8-0x8],rax
   140001354:	48 85 c0             	test   rax,rax
   140001357:	75 c7                	jne    0x140001320
   140001359:	b9 08 00 00 00       	mov    ecx,0x8
   14000135e:	e8 ed 2b 00 00       	call   0x140003f50
   140001363:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001368:	b9 02 00 00 00       	mov    ecx,0x2
   14000136d:	e8 06 2d 00 00       	call   0x140004078
   140001372:	e9 cc fe ff ff       	jmp    0x140001243
   140001377:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000137e:	00 00 
   140001380:	48 63 f6             	movsxd rsi,esi
   140001383:	49 8d 04 f4          	lea    rax,[r12+rsi*8]
   140001387:	48 c7 00 00 00 00 00 	mov    QWORD PTR [rax],0x0
   14000138e:	48 8b 15 0b 54 00 00 	mov    rdx,QWORD PTR [rip+0x540b]        # 0x1400067a0
   140001395:	48 8b 0d f4 53 00 00 	mov    rcx,QWORD PTR [rip+0x53f4]        # 0x140006790
   14000139c:	4c 89 25 75 7c 00 00 	mov    QWORD PTR [rip+0x7c75],r12        # 0x140009018
   1400013a3:	e8 d8 2c 00 00       	call   0x140004080
   1400013a8:	e8 23 19 00 00       	call   0x140002cd0
   1400013ad:	c7 45 00 02 00 00 00 	mov    DWORD PTR [rbp+0x0],0x2
   1400013b4:	e9 db fc ff ff       	jmp    0x140001094
   1400013b9:	b9 ff ff ff ff       	mov    ecx,0xffffffff
   1400013be:	e8 0d 2d 00 00       	call   0x1400040d0
   1400013c3:	e9 c8 fe ff ff       	jmp    0x140001290
   1400013c8:	48 8d 0d e1 19 00 00 	lea    rcx,[rip+0x19e1]        # 0x140002db0
   1400013cf:	e8 7c 20 00 00       	call   0x140003450
   1400013d4:	e9 a7 fe ff ff       	jmp    0x140001280
   1400013d9:	83 78 74 0e          	cmp    DWORD PTR [rax+0x74],0xe
   1400013dd:	0f 86 3d fe ff ff    	jbe    0x140001220
   1400013e3:	44 8b 90 e8 00 00 00 	mov    r10d,DWORD PTR [rax+0xe8]
   1400013ea:	31 f6                	xor    esi,esi
   1400013ec:	45 85 d2             	test   r10d,r10d
   1400013ef:	40 0f 95 c6          	setne  sil
   1400013f3:	e9 28 fe ff ff       	jmp    0x140001220
   1400013f8:	e8 9b 2c 00 00       	call   0x140004098
   1400013fd:	b9 0a 00 00 00       	mov    ecx,0xa
   140001402:	e8 49 2b 00 00       	call   0x140003f50
   140001407:	89 c1                	mov    ecx,eax
   140001409:	e8 92 2c 00 00       	call   0x1400040a0
   14000140e:	b9 1f 00 00 00       	mov    ecx,0x1f
   140001413:	e8 38 2b 00 00       	call   0x140003f50
   140001418:	90                   	nop
   140001419:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001420:	48 83 ec 28          	sub    rsp,0x28
   140001424:	48 8b 05 f5 52 00 00 	mov    rax,QWORD PTR [rip+0x52f5]        # 0x140006720
   14000142b:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   140001431:	e8 ea fb ff ff       	call   0x140001020
   140001436:	90                   	nop
   140001437:	90                   	nop
   140001438:	48 83 c4 28          	add    rsp,0x28
   14000143c:	c3                   	ret
   14000143d:	0f 1f 00             	nop    DWORD PTR [rax]
   140001440:	48 83 ec 28          	sub    rsp,0x28
   140001444:	48 8b 05 d5 52 00 00 	mov    rax,QWORD PTR [rip+0x52d5]        # 0x140006720
   14000144b:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140001451:	e8 ca fb ff ff       	call   0x140001020
   140001456:	90                   	nop
   140001457:	90                   	nop
   140001458:	48 83 c4 28          	add    rsp,0x28
   14000145c:	c3                   	ret
   14000145d:	0f 1f 00             	nop    DWORD PTR [rax]
   140001460:	e9 fb 2b 00 00       	jmp    0x140004060
   140001465:	90                   	nop
   140001466:	90                   	nop
   140001467:	90                   	nop
   140001468:	90                   	nop
   140001469:	90                   	nop
   14000146a:	90                   	nop
   14000146b:	90                   	nop
   14000146c:	90                   	nop
   14000146d:	90                   	nop
   14000146e:	90                   	nop
   14000146f:	90                   	nop
   140001470:	48 8d 0d 09 00 00 00 	lea    rcx,[rip+0x9]        # 0x140001480
   140001477:	e9 e4 ff ff ff       	jmp    0x140001460
   14000147c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001480:	c3                   	ret
   140001481:	90                   	nop
   140001482:	90                   	nop
   140001483:	90                   	nop
   140001484:	90                   	nop
   140001485:	90                   	nop
   140001486:	90                   	nop
   140001487:	90                   	nop
   140001488:	90                   	nop
   140001489:	90                   	nop
   14000148a:	90                   	nop
   14000148b:	90                   	nop
   14000148c:	90                   	nop
   14000148d:	90                   	nop
   14000148e:	90                   	nop
   14000148f:	90                   	nop
   140001490:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140001497:	00 00 00 
   14000149a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400014a0:	55                   	push   rbp
   1400014a1:	ba e0 ff ff ff       	mov    edx,0xffffffe0
   1400014a6:	f3 0f 6f 05 72 4d 00 	movdqu xmm0,XMMWORD PTR [rip+0x4d72]        # 0x140006220
   1400014ad:	00 
   1400014ae:	b9 20 00 00 00       	mov    ecx,0x20
   1400014b3:	66 0f ef 05 e5 7b 00 	pxor   xmm0,XMMWORD PTR [rip+0x7be5]        # 0x1400090a0
   1400014ba:	00 
   1400014bb:	4c 8d 0d 9e 7b 00 00 	lea    r9,[rip+0x7b9e]        # 0x140009060
   1400014c2:	4c 8d 05 d7 7b 00 00 	lea    r8,[rip+0x7bd7]        # 0x1400090a0
   1400014c9:	48 89 e5             	mov    rbp,rsp
   1400014cc:	57                   	push   rdi
   1400014cd:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
   1400014d1:	0f 11 05 88 7b 00 00 	movups XMMWORD PTR [rip+0x7b88],xmm0        # 0x140009060
   1400014d8:	f3 0f 6f 05 50 4d 00 	movdqu xmm0,XMMWORD PTR [rip+0x4d50]        # 0x140006230
   1400014df:	00 
   1400014e0:	66 0f ef 05 c8 7b 00 	pxor   xmm0,XMMWORD PTR [rip+0x7bc8]        # 0x1400090b0
   1400014e7:	00 
   1400014e8:	0f 11 05 81 7b 00 00 	movups XMMWORD PTR [rip+0x7b81],xmm0        # 0x140009070
   1400014ef:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400014f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400014fc:	00 00 00 00 
   140001500:	41 0f b6 04 08       	movzx  eax,BYTE PTR [r8+rcx*1]
   140001505:	31 d0                	xor    eax,edx
   140001507:	83 c2 07             	add    edx,0x7
   14000150a:	83 f0 cc             	xor    eax,0xffffffcc
   14000150d:	41 88 04 09          	mov    BYTE PTR [r9+rcx*1],al
   140001511:	48 83 c1 01          	add    rcx,0x1
   140001515:	48 83 f9 2d          	cmp    rcx,0x2d
   140001519:	75 e5                	jne    0x140001500
   14000151b:	31 c0                	xor    eax,eax
   14000151d:	4c 89 c7             	mov    rdi,r8
   140001520:	f3 aa                	rep stos BYTE PTR es:[rdi],al
   140001522:	c6 05 1f 7b 00 00 01 	mov    BYTE PTR [rip+0x7b1f],0x1        # 0x140009048
   140001529:	48 8b 7d f8          	mov    rdi,QWORD PTR [rbp-0x8]
   14000152d:	c9                   	leave
   14000152e:	c3                   	ret
   14000152f:	90                   	nop
   140001530:	56                   	push   rsi
   140001531:	53                   	push   rbx
   140001532:	48 83 ec 58          	sub    rsp,0x58
   140001536:	ff 15 cc 8d 00 00    	call   QWORD PTR [rip+0x8dcc]        # 0x14000a308
   14000153c:	85 c0                	test   eax,eax
   14000153e:	74 10                	je     0x140001550
   140001540:	48 83 c4 58          	add    rsp,0x58
   140001544:	b8 01 00 00 00       	mov    eax,0x1
   140001549:	5b                   	pop    rbx
   14000154a:	5e                   	pop    rsi
   14000154b:	c3                   	ret
   14000154c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001550:	c7 44 24 3c 00 00 00 	mov    DWORD PTR [rsp+0x3c],0x0
   140001557:	00 
   140001558:	48 8b 1d 79 8d 00 00 	mov    rbx,QWORD PTR [rip+0x8d79]        # 0x14000a2d8
   14000155f:	ff d3                	call   rbx
   140001561:	48 8d 54 24 3c       	lea    rdx,[rsp+0x3c]
   140001566:	48 89 c1             	mov    rcx,rax
   140001569:	ff 15 41 8d 00 00    	call   QWORD PTR [rip+0x8d41]        # 0x14000a2b0
   14000156f:	8b 44 24 3c          	mov    eax,DWORD PTR [rsp+0x3c]
   140001573:	85 c0                	test   eax,eax
   140001575:	75 c9                	jne    0x140001540
   140001577:	48 8d 0d 82 4a 00 00 	lea    rcx,[rip+0x4a82]        # 0x140006000
   14000157e:	ff 15 64 8d 00 00    	call   QWORD PTR [rip+0x8d64]        # 0x14000a2e8
   140001584:	48 85 c0             	test   rax,rax
   140001587:	0f 84 93 00 00 00    	je     0x140001620
   14000158d:	48 8d 15 76 4a 00 00 	lea    rdx,[rip+0x4a76]        # 0x14000600a
   140001594:	48 89 c1             	mov    rcx,rax
   140001597:	ff 15 53 8d 00 00    	call   QWORD PTR [rip+0x8d53]        # 0x14000a2f0
   14000159d:	48 89 c6             	mov    rsi,rax
   1400015a0:	48 85 c0             	test   rax,rax
   1400015a3:	74 7b                	je     0x140001620
   1400015a5:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   1400015ac:	00 00 
   1400015ae:	ff d3                	call   rbx
   1400015b0:	41 b9 08 00 00 00    	mov    r9d,0x8
   1400015b6:	4c 8d 44 24 40       	lea    r8,[rsp+0x40]
   1400015bb:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   1400015c2:	00 00 
   1400015c4:	ba 07 00 00 00       	mov    edx,0x7
   1400015c9:	48 89 c1             	mov    rcx,rax
   1400015cc:	ff d6                	call   rsi
   1400015ce:	85 c0                	test   eax,eax
   1400015d0:	78 0c                	js     0x1400015de
   1400015d2:	48 83 7c 24 40 00    	cmp    QWORD PTR [rsp+0x40],0x0
   1400015d8:	0f 85 62 ff ff ff    	jne    0x140001540
   1400015de:	48 c7 44 24 48 00 00 	mov    QWORD PTR [rsp+0x48],0x0
   1400015e5:	00 00 
   1400015e7:	ff d3                	call   rbx
   1400015e9:	41 b9 08 00 00 00    	mov    r9d,0x8
   1400015ef:	4c 8d 44 24 48       	lea    r8,[rsp+0x48]
   1400015f4:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   1400015fb:	00 00 
   1400015fd:	ba 1e 00 00 00       	mov    edx,0x1e
   140001602:	48 89 c1             	mov    rcx,rax
   140001605:	ff d6                	call   rsi
   140001607:	85 c0                	test   eax,eax
   140001609:	78 15                	js     0x140001620
   14000160b:	48 8b 4c 24 48       	mov    rcx,QWORD PTR [rsp+0x48]
   140001610:	48 85 c9             	test   rcx,rcx
   140001613:	74 0b                	je     0x140001620
   140001615:	ff 15 9d 8c 00 00    	call   QWORD PTR [rip+0x8c9d]        # 0x14000a2b8
   14000161b:	e9 20 ff ff ff       	jmp    0x140001540
   140001620:	65 48 8b 04 25 60 00 	mov    rax,QWORD PTR gs:0x60
   140001627:	00 00 
   140001629:	48 8b 50 30          	mov    rdx,QWORD PTR [rax+0x30]
   14000162d:	48 85 d2             	test   rdx,rdx
   140001630:	74 0f                	je     0x140001641
   140001632:	8b 42 74             	mov    eax,DWORD PTR [rdx+0x74]
   140001635:	83 e0 40             	and    eax,0x40
   140001638:	0b 42 78             	or     eax,DWORD PTR [rdx+0x78]
   14000163b:	0f 85 ff fe ff ff    	jne    0x140001540
   140001641:	b9 ef be ad de       	mov    ecx,0xdeadbeef
   140001646:	ff 15 6c 8c 00 00    	call   QWORD PTR [rip+0x8c6c]        # 0x14000a2b8
   14000164c:	48 83 c4 58          	add    rsp,0x58
   140001650:	31 c0                	xor    eax,eax
   140001652:	5b                   	pop    rbx
   140001653:	5e                   	pop    rsi
   140001654:	c3                   	ret
   140001655:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000165c:	00 00 00 00 
   140001660:	55                   	push   rbp
   140001661:	4c 8d 05 78 7a 00 00 	lea    r8,[rip+0x7a78]        # 0x1400090e0
   140001668:	48 89 e5             	mov    rbp,rsp
   14000166b:	48 83 ec 10          	sub    rsp,0x10
   14000166f:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
   140001673:	80 3d 53 7a 00 00 00 	cmp    BYTE PTR [rip+0x7a53],0x0        # 0x1400090cd
   14000167a:	0f 11 34 24          	movups XMMWORD PTR [rsp],xmm6
   14000167e:	0f 85 b0 00 00 00    	jne    0x140001734
   140001684:	f3 0f 6f 25 b4 4b 00 	movdqu xmm4,XMMWORD PTR [rip+0x4bb4]        # 0x140006240
   14000168b:	00 
   14000168c:	f3 0f 6f 1d bc 4b 00 	movdqu xmm3,XMMWORD PTR [rip+0x4bbc]        # 0x140006250
   140001693:	00 
   140001694:	4c 89 c2             	mov    rdx,r8
   140001697:	49 8d 88 00 04 00 00 	lea    rcx,[r8+0x400]
   14000169e:	f3 0f 6f 2d ba 4b 00 	movdqu xmm5,XMMWORD PTR [rip+0x4bba]        # 0x140006260
   1400016a5:	00 
   1400016a6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400016ad:	00 00 00 
   1400016b0:	66 0f 6f d4          	movdqa xmm2,xmm4
   1400016b4:	b8 08 00 00 00       	mov    eax,0x8
   1400016b9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400016c0:	66 0f 6f f2          	movdqa xmm6,xmm2
   1400016c4:	66 0f 72 d2 01       	psrld  xmm2,0x1
   1400016c9:	66 0f db f3          	pand   xmm6,xmm3
   1400016cd:	66 0f 6f c6          	movdqa xmm0,xmm6
   1400016d1:	66 0f 72 f0 04       	pslld  xmm0,0x4
   1400016d6:	66 0f fa c6          	psubd  xmm0,xmm6
   1400016da:	66 0f 72 f0 03       	pslld  xmm0,0x3
   1400016df:	66 0f fa c6          	psubd  xmm0,xmm6
   1400016e3:	66 0f 72 f0 05       	pslld  xmm0,0x5
   1400016e8:	66 0f fa c6          	psubd  xmm0,xmm6
   1400016ec:	66 0f 72 f0 02       	pslld  xmm0,0x2
   1400016f1:	66 0f fe c6          	paddd  xmm0,xmm6
   1400016f5:	66 0f 6f c8          	movdqa xmm1,xmm0
   1400016f9:	66 0f 72 f1 0a       	pslld  xmm1,0xa
   1400016fe:	66 0f fa c8          	psubd  xmm1,xmm0
   140001702:	66 0f 72 f1 03       	pslld  xmm1,0x3
   140001707:	66 0f 6f c1          	movdqa xmm0,xmm1
   14000170b:	66 0f fe c6          	paddd  xmm0,xmm6
   14000170f:	66 0f 72 f0 05       	pslld  xmm0,0x5
   140001714:	66 0f ef d0          	pxor   xmm2,xmm0
   140001718:	83 e8 01             	sub    eax,0x1
   14000171b:	75 a3                	jne    0x1400016c0
   14000171d:	0f 11 12             	movups XMMWORD PTR [rdx],xmm2
   140001720:	48 83 c2 10          	add    rdx,0x10
   140001724:	66 0f fe e5          	paddd  xmm4,xmm5
   140001728:	48 39 ca             	cmp    rdx,rcx
   14000172b:	75 83                	jne    0x1400016b0
   14000172d:	c6 05 99 79 00 00 01 	mov    BYTE PTR [rip+0x7999],0x1        # 0x1400090cd
   140001734:	48 8d 15 65 fd ff ff 	lea    rdx,[rip+0xfffffffffffffd65]        # 0x1400014a0
   14000173b:	b8 ff ff ff ff       	mov    eax,0xffffffff
   140001740:	4c 8d 4a 40          	lea    r9,[rdx+0x40]
   140001744:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   14000174a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001751:	00 00 00 00 
   140001755:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000175c:	00 00 00 00 
   140001760:	0f b6 0a             	movzx  ecx,BYTE PTR [rdx]
   140001763:	48 83 c2 01          	add    rdx,0x1
   140001767:	31 c1                	xor    ecx,eax
   140001769:	c1 e8 08             	shr    eax,0x8
   14000176c:	0f b6 c9             	movzx  ecx,cl
   14000176f:	41 33 04 88          	xor    eax,DWORD PTR [r8+rcx*4]
   140001773:	49 39 d1             	cmp    r9,rdx
   140001776:	75 e8                	jne    0x140001760
   140001778:	0f 10 34 24          	movups xmm6,XMMWORD PTR [rsp]
   14000177c:	f7 d0                	not    eax
   14000177e:	c9                   	leave
   14000177f:	c3                   	ret
   140001780:	55                   	push   rbp
   140001781:	48 8d 42 ff          	lea    rax,[rdx-0x1]
   140001785:	48 89 e5             	mov    rbp,rsp
   140001788:	56                   	push   rsi
   140001789:	53                   	push   rbx
   14000178a:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
   14000178e:	48 81 ec 20 01 00 00 	sub    rsp,0x120
   140001795:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
   14000179c:	00 00 
   14000179e:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   1400017a5:	00 00 
   1400017a7:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   1400017ae:	00 00 
   1400017b0:	48 c7 44 24 38 00 00 	mov    QWORD PTR [rsp+0x38],0x0
   1400017b7:	00 00 
   1400017b9:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   1400017c0:	00 00 
   1400017c2:	48 c7 44 24 48 00 00 	mov    QWORD PTR [rsp+0x48],0x0
   1400017c9:	00 00 
   1400017cb:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   1400017d2:	00 00 
   1400017d4:	48 c7 44 24 58 00 00 	mov    QWORD PTR [rsp+0x58],0x0
   1400017db:	00 00 
   1400017dd:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   1400017e4:	00 00 
   1400017e6:	48 c7 44 24 68 00 00 	mov    QWORD PTR [rsp+0x68],0x0
   1400017ed:	00 00 
   1400017ef:	48 c7 44 24 70 00 00 	mov    QWORD PTR [rsp+0x70],0x0
   1400017f6:	00 00 
   1400017f8:	48 c7 44 24 78 00 00 	mov    QWORD PTR [rsp+0x78],0x0
   1400017ff:	00 00 
   140001801:	48 c7 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],0x0
   140001808:	00 00 00 00 00 
   14000180d:	48 c7 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],0x0
   140001814:	00 00 00 00 00 
   140001819:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
   140001820:	00 00 00 00 00 
   140001825:	48 c7 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],0x0
   14000182c:	00 00 00 00 00 
   140001831:	48 c7 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],0x0
   140001838:	00 00 00 00 00 
   14000183d:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
   140001844:	00 00 00 00 00 
   140001849:	48 c7 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],0x0
   140001850:	00 00 00 00 00 
   140001855:	48 c7 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],0x0
   14000185c:	00 00 00 00 00 
   140001861:	48 c7 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],0x0
   140001868:	00 00 00 00 00 
   14000186d:	48 c7 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],0x0
   140001874:	00 00 00 00 00 
   140001879:	48 c7 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],0x0
   140001880:	00 00 00 00 00 
   140001885:	48 c7 84 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],0x0
   14000188c:	00 00 00 00 00 
   140001891:	48 c7 84 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],0x0
   140001898:	00 00 00 00 00 
   14000189d:	48 c7 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],0x0
   1400018a4:	00 00 00 00 00 
   1400018a9:	48 c7 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],0x0
   1400018b0:	00 00 00 00 00 
   1400018b5:	48 c7 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],0x0
   1400018bc:	00 00 00 00 00 
   1400018c1:	48 c7 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],0x0
   1400018c8:	00 00 00 00 00 
   1400018cd:	48 c7 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],0x0
   1400018d4:	00 00 00 00 00 
   1400018d9:	48 c7 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],0x0
   1400018e0:	00 00 00 00 00 
   1400018e5:	48 c7 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],0x0
   1400018ec:	00 00 00 00 00 
   1400018f1:	48 83 f8 0e          	cmp    rax,0xe
   1400018f5:	0f 86 95 00 00 00    	jbe    0x140001990
   1400018fb:	48 89 d0             	mov    rax,rdx
   1400018fe:	48 8d 5c 24 20       	lea    rbx,[rsp+0x20]
   140001903:	be 5a 5a 5a 5a       	mov    esi,0x5a5a5a5a
   140001908:	49 89 c8             	mov    r8,rcx
   14000190b:	48 83 e0 f0          	and    rax,0xfffffffffffffff0
   14000190f:	66 0f 6e ce          	movd   xmm1,esi
   140001913:	49 89 d9             	mov    r9,rbx
   140001916:	4c 8d 14 01          	lea    r10,[rcx+rax*1]
   14000191a:	66 0f 70 c9 00       	pshufd xmm1,xmm1,0x0
   14000191f:	f3 41 0f 6f 00       	movdqu xmm0,XMMWORD PTR [r8]
   140001924:	49 83 c0 10          	add    r8,0x10
   140001928:	49 83 c1 10          	add    r9,0x10
   14000192c:	66 0f ef c1          	pxor   xmm0,xmm1
   140001930:	41 0f 11 41 f0       	movups XMMWORD PTR [r9-0x10],xmm0
   140001935:	4d 39 d0             	cmp    r8,r10
   140001938:	75 e5                	jne    0x14000191f
   14000193a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140001940:	44 0f b6 04 01       	movzx  r8d,BYTE PTR [rcx+rax*1]
   140001945:	41 83 f0 5a          	xor    r8d,0x5a
   140001949:	44 88 04 03          	mov    BYTE PTR [rbx+rax*1],r8b
   14000194d:	48 83 c0 01          	add    rax,0x1
   140001951:	48 39 d0             	cmp    rax,rdx
   140001954:	72 ea                	jb     0x140001940
   140001956:	48 8b 35 d3 8a 00 00 	mov    rsi,QWORD PTR [rip+0x8ad3]        # 0x14000a430
   14000195d:	b9 01 00 00 00       	mov    ecx,0x1
   140001962:	ff d6                	call   rsi
   140001964:	48 89 d9             	mov    rcx,rbx
   140001967:	48 89 c2             	mov    rdx,rax
   14000196a:	e8 c1 26 00 00       	call   0x140004030
   14000196f:	b9 01 00 00 00       	mov    ecx,0x1
   140001974:	ff d6                	call   rsi
   140001976:	48 89 c1             	mov    rcx,rax
   140001979:	e8 a2 26 00 00       	call   0x140004020
   14000197e:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
   140001982:	5b                   	pop    rbx
   140001983:	5e                   	pop    rsi
   140001984:	5d                   	pop    rbp
   140001985:	c3                   	ret
   140001986:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000198d:	00 00 00 
   140001990:	31 c0                	xor    eax,eax
   140001992:	48 8d 5c 24 20       	lea    rbx,[rsp+0x20]
   140001997:	eb a7                	jmp    0x140001940
   140001999:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400019a0:	83 fa 01             	cmp    edx,0x1
   1400019a3:	74 0b                	je     0x1400019b0
   1400019a5:	c3                   	ret
   1400019a6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400019ad:	00 00 00 
   1400019b0:	48 83 ec 58          	sub    rsp,0x58
   1400019b4:	e8 77 fb ff ff       	call   0x140001530
   1400019b9:	84 c0                	test   al,al
   1400019bb:	75 3d                	jne    0x1400019fa
   1400019bd:	ff 15 15 89 00 00    	call   QWORD PTR [rip+0x8915]        # 0x14000a2d8
   1400019c3:	48 8d 4c 24 48       	lea    rcx,[rsp+0x48]
   1400019c8:	48 8d 54 24 30       	lea    rdx,[rsp+0x30]
   1400019cd:	48 89 4c 24 20       	mov    QWORD PTR [rsp+0x20],rcx
   1400019d2:	4c 8d 4c 24 40       	lea    r9,[rsp+0x40]
   1400019d7:	4c 8d 44 24 38       	lea    r8,[rsp+0x38]
   1400019dc:	48 89 c1             	mov    rcx,rax
   1400019df:	ff 15 13 89 00 00    	call   QWORD PTR [rip+0x8913]        # 0x14000a2f8
   1400019e5:	0f b7 44 24 32       	movzx  eax,WORD PTR [rsp+0x32]
   1400019ea:	35 de c0 ad de       	xor    eax,0xdeadc0de
   1400019ef:	89 05 4b 76 00 00    	mov    DWORD PTR [rip+0x764b],eax        # 0x140009040
   1400019f5:	48 83 c4 58          	add    rsp,0x58
   1400019f9:	c3                   	ret
   1400019fa:	48 8d 0d 1f 47 00 00 	lea    rcx,[rip+0x471f]        # 0x140006120
   140001a01:	ba 24 00 00 00       	mov    edx,0x24
   140001a06:	e8 75 fd ff ff       	call   0x140001780
   140001a0b:	b9 01 00 00 00       	mov    ecx,0x1
   140001a10:	ff 15 ba 88 00 00    	call   QWORD PTR [rip+0x88ba]        # 0x14000a2d0
   140001a16:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140001a1d:	00 00 00 
   140001a20:	55                   	push   rbp
   140001a21:	b8 20 00 00 00       	mov    eax,0x20
   140001a26:	48 8d 0d 73 47 00 00 	lea    rcx,[rip+0x4773]        # 0x1400061a0
   140001a2d:	48 89 e5             	mov    rbp,rsp
   140001a30:	56                   	push   rsi
   140001a31:	53                   	push   rbx
   140001a32:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
   140001a36:	48 81 ec 20 01 00 00 	sub    rsp,0x120
   140001a3d:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   140001a44:	00 00 
   140001a46:	48 c7 44 24 48 00 00 	mov    QWORD PTR [rsp+0x48],0x0
   140001a4d:	00 00 
   140001a4f:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140001a56:	00 00 
   140001a58:	48 c7 44 24 58 00 00 	mov    QWORD PTR [rsp+0x58],0x0
   140001a5f:	00 00 
   140001a61:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   140001a68:	00 00 
   140001a6a:	48 c7 44 24 68 00 00 	mov    QWORD PTR [rsp+0x68],0x0
   140001a71:	00 00 
   140001a73:	48 c7 44 24 70 00 00 	mov    QWORD PTR [rsp+0x70],0x0
   140001a7a:	00 00 
   140001a7c:	48 c7 44 24 78 00 00 	mov    QWORD PTR [rsp+0x78],0x0
   140001a83:	00 00 
   140001a85:	48 c7 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],0x0
   140001a8c:	00 00 00 00 00 
   140001a91:	48 c7 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],0x0
   140001a98:	00 00 00 00 00 
   140001a9d:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
   140001aa4:	00 00 00 00 00 
   140001aa9:	48 c7 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],0x0
   140001ab0:	00 00 00 00 00 
   140001ab5:	48 c7 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],0x0
   140001abc:	00 00 00 00 00 
   140001ac1:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
   140001ac8:	00 00 00 00 00 
   140001acd:	48 c7 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],0x0
   140001ad4:	00 00 00 00 00 
   140001ad9:	48 c7 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],0x0
   140001ae0:	00 00 00 00 00 
   140001ae5:	48 c7 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],0x0
   140001aec:	00 00 00 00 00 
   140001af1:	48 c7 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],0x0
   140001af8:	00 00 00 00 00 
   140001afd:	48 c7 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],0x0
   140001b04:	00 00 00 00 00 
   140001b09:	48 c7 84 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],0x0
   140001b10:	00 00 00 00 00 
   140001b15:	48 c7 84 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],0x0
   140001b1c:	00 00 00 00 00 
   140001b21:	48 c7 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],0x0
   140001b28:	00 00 00 00 00 
   140001b2d:	48 c7 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],0x0
   140001b34:	00 00 00 00 00 
   140001b39:	48 c7 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],0x0
   140001b40:	00 00 00 00 00 
   140001b45:	f3 0f 6f 05 23 47 00 	movdqu xmm0,XMMWORD PTR [rip+0x4723]        # 0x140006270
   140001b4c:	00 
   140001b4d:	48 c7 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],0x0
   140001b54:	00 00 00 00 00 
   140001b59:	0f 11 44 24 20       	movups XMMWORD PTR [rsp+0x20],xmm0
   140001b5e:	f3 0f 6f 05 1a 47 00 	movdqu xmm0,XMMWORD PTR [rip+0x471a]        # 0x140006280
   140001b65:	00 
   140001b66:	48 c7 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],0x0
   140001b6d:	00 00 00 00 00 
   140001b72:	48 c7 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],0x0
   140001b79:	00 00 00 00 00 
   140001b7e:	48 c7 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],0x0
   140001b85:	00 00 00 00 00 
   140001b8a:	0f 11 44 24 30       	movups XMMWORD PTR [rsp+0x30],xmm0
   140001b8f:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140001b95:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001b9c:	00 00 00 00 
   140001ba0:	0f b6 14 01          	movzx  edx,BYTE PTR [rcx+rax*1]
   140001ba4:	83 f2 5a             	xor    edx,0x5a
   140001ba7:	88 54 04 20          	mov    BYTE PTR [rsp+rax*1+0x20],dl
   140001bab:	48 83 c0 01          	add    rax,0x1
   140001baf:	48 83 f8 24          	cmp    rax,0x24
   140001bb3:	75 eb                	jne    0x140001ba0
   140001bb5:	48 8b 35 74 88 00 00 	mov    rsi,QWORD PTR [rip+0x8874]        # 0x14000a430
   140001bbc:	b9 01 00 00 00       	mov    ecx,0x1
   140001bc1:	ff d6                	call   rsi
   140001bc3:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   140001bc8:	48 89 c2             	mov    rdx,rax
   140001bcb:	e8 60 24 00 00       	call   0x140004030
   140001bd0:	b9 01 00 00 00       	mov    ecx,0x1
   140001bd5:	ff d6                	call   rsi
   140001bd7:	48 89 c1             	mov    rcx,rax
   140001bda:	e8 41 24 00 00       	call   0x140004020
   140001bdf:	48 8d 44 24 40       	lea    rax,[rsp+0x40]
   140001be4:	4c 8d 44 24 4d       	lea    r8,[rsp+0x4d]
   140001be9:	f3 0f 6f 05 9f 46 00 	movdqu xmm0,XMMWORD PTR [rip+0x469f]        # 0x140006290
   140001bf0:	00 
   140001bf1:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   140001bf8:	00 00 
   140001bfa:	48 8d 0d 7f 45 00 00 	lea    rcx,[rip+0x457f]        # 0x140006180
   140001c01:	0f 11 44 24 20       	movups XMMWORD PTR [rsp+0x20],xmm0
   140001c06:	f3 0f 6f 05 92 46 00 	movdqu xmm0,XMMWORD PTR [rip+0x4692]        # 0x1400062a0
   140001c0d:	00 
   140001c0e:	48 c7 44 24 48 00 00 	mov    QWORD PTR [rsp+0x48],0x0
   140001c15:	00 00 
   140001c17:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140001c1e:	00 00 
   140001c20:	48 c7 44 24 58 00 00 	mov    QWORD PTR [rsp+0x58],0x0
   140001c27:	00 00 
   140001c29:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   140001c30:	00 00 
   140001c32:	48 c7 44 24 68 00 00 	mov    QWORD PTR [rsp+0x68],0x0
   140001c39:	00 00 
   140001c3b:	48 c7 44 24 70 00 00 	mov    QWORD PTR [rsp+0x70],0x0
   140001c42:	00 00 
   140001c44:	48 c7 44 24 78 00 00 	mov    QWORD PTR [rsp+0x78],0x0
   140001c4b:	00 00 
   140001c4d:	48 c7 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],0x0
   140001c54:	00 00 00 00 00 
   140001c59:	48 c7 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],0x0
   140001c60:	00 00 00 00 00 
   140001c65:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
   140001c6c:	00 00 00 00 00 
   140001c71:	48 c7 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],0x0
   140001c78:	00 00 00 00 00 
   140001c7d:	48 c7 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],0x0
   140001c84:	00 00 00 00 00 
   140001c89:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
   140001c90:	00 00 00 00 00 
   140001c95:	48 c7 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],0x0
   140001c9c:	00 00 00 00 00 
   140001ca1:	48 c7 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],0x0
   140001ca8:	00 00 00 00 00 
   140001cad:	48 c7 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],0x0
   140001cb4:	00 00 00 00 00 
   140001cb9:	48 c7 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],0x0
   140001cc0:	00 00 00 00 00 
   140001cc5:	48 c7 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],0x0
   140001ccc:	00 00 00 00 00 
   140001cd1:	48 c7 84 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],0x0
   140001cd8:	00 00 00 00 00 
   140001cdd:	48 c7 84 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],0x0
   140001ce4:	00 00 00 00 00 
   140001ce9:	48 c7 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],0x0
   140001cf0:	00 00 00 00 00 
   140001cf5:	48 c7 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],0x0
   140001cfc:	00 00 00 00 00 
   140001d01:	48 c7 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],0x0
   140001d08:	00 00 00 00 00 
   140001d0d:	48 c7 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],0x0
   140001d14:	00 00 00 00 00 
   140001d19:	48 c7 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],0x0
   140001d20:	00 00 00 00 00 
   140001d25:	48 c7 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],0x0
   140001d2c:	00 00 00 00 00 
   140001d31:	48 c7 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],0x0
   140001d38:	00 00 00 00 00 
   140001d3d:	0f 11 44 24 30       	movups XMMWORD PTR [rsp+0x30],xmm0
   140001d42:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140001d49:	00 
   140001d4a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001d51:	00 00 00 00 
   140001d55:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001d5c:	00 00 00 00 
   140001d60:	0f b6 11             	movzx  edx,BYTE PTR [rcx]
   140001d63:	48 83 c0 01          	add    rax,0x1
   140001d67:	48 83 c1 01          	add    rcx,0x1
   140001d6b:	83 f2 5a             	xor    edx,0x5a
   140001d6e:	88 50 ff             	mov    BYTE PTR [rax-0x1],dl
   140001d71:	4c 39 c0             	cmp    rax,r8
   140001d74:	75 ea                	jne    0x140001d60
   140001d76:	b9 01 00 00 00       	mov    ecx,0x1
   140001d7b:	ff d6                	call   rsi
   140001d7d:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   140001d82:	48 89 c2             	mov    rdx,rax
   140001d85:	e8 a6 22 00 00       	call   0x140004030
   140001d8a:	b9 01 00 00 00       	mov    ecx,0x1
   140001d8f:	ff d6                	call   rsi
   140001d91:	48 89 c1             	mov    rcx,rax
   140001d94:	e8 87 22 00 00       	call   0x140004020
   140001d99:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
   140001d9d:	5b                   	pop    rbx
   140001d9e:	5e                   	pop    rsi
   140001d9f:	5d                   	pop    rbp
   140001da0:	c3                   	ret
   140001da1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001da5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001dac:	00 00 00 00 
   140001db0:	55                   	push   rbp
   140001db1:	48 89 e5             	mov    rbp,rsp
   140001db4:	57                   	push   rdi
   140001db5:	56                   	push   rsi
   140001db6:	53                   	push   rbx
   140001db7:	48 89 cb             	mov    rbx,rcx
   140001dba:	48 8d 0d 4f 44 00 00 	lea    rcx,[rip+0x444f]        # 0x140006210
   140001dc1:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
   140001dc5:	48 81 ec 20 01 00 00 	sub    rsp,0x120
   140001dcc:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   140001dd3:	00 00 
   140001dd5:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   140001ddc:	00 00 
   140001dde:	48 c7 44 24 38 00 00 	mov    QWORD PTR [rsp+0x38],0x0
   140001de5:	00 00 
   140001de7:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   140001dee:	00 00 
   140001df0:	48 c7 44 24 48 00 00 	mov    QWORD PTR [rsp+0x48],0x0
   140001df7:	00 00 
   140001df9:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140001e00:	00 00 
   140001e02:	48 c7 44 24 58 00 00 	mov    QWORD PTR [rsp+0x58],0x0
   140001e09:	00 00 
   140001e0b:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   140001e12:	00 00 
   140001e14:	48 c7 44 24 68 00 00 	mov    QWORD PTR [rsp+0x68],0x0
   140001e1b:	00 00 
   140001e1d:	48 c7 44 24 70 00 00 	mov    QWORD PTR [rsp+0x70],0x0
   140001e24:	00 00 
   140001e26:	48 c7 44 24 78 00 00 	mov    QWORD PTR [rsp+0x78],0x0
   140001e2d:	00 00 
   140001e2f:	48 c7 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],0x0
   140001e36:	00 00 00 00 00 
   140001e3b:	48 c7 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],0x0
   140001e42:	00 00 00 00 00 
   140001e47:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
   140001e4e:	00 00 00 00 00 
   140001e53:	48 c7 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],0x0
   140001e5a:	00 00 00 00 00 
   140001e5f:	48 c7 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],0x0
   140001e66:	00 00 00 00 00 
   140001e6b:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
   140001e72:	00 00 00 00 00 
   140001e77:	48 c7 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],0x0
   140001e7e:	00 00 00 00 00 
   140001e83:	48 c7 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],0x0
   140001e8a:	00 00 00 00 00 
   140001e8f:	48 c7 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],0x0
   140001e96:	00 00 00 00 00 
   140001e9b:	48 c7 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],0x0
   140001ea2:	00 00 00 00 00 
   140001ea7:	48 c7 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],0x0
   140001eae:	00 00 00 00 00 
   140001eb3:	48 8b 05 f6 43 00 00 	mov    rax,QWORD PTR [rip+0x43f6]        # 0x1400062b0
   140001eba:	48 c7 84 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],0x0
   140001ec1:	00 00 00 00 00 
   140001ec6:	48 c7 84 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],0x0
   140001ecd:	00 00 00 00 00 
   140001ed2:	48 c7 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],0x0
   140001ed9:	00 00 00 00 00 
   140001ede:	48 c7 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],0x0
   140001ee5:	00 00 00 00 00 
   140001eea:	48 c7 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],0x0
   140001ef1:	00 00 00 00 00 
   140001ef6:	48 c7 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],0x0
   140001efd:	00 00 00 00 00 
   140001f02:	48 c7 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],0x0
   140001f09:	00 00 00 00 00 
   140001f0e:	48 c7 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],0x0
   140001f15:	00 00 00 00 00 
   140001f1a:	48 c7 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],0x0
   140001f21:	00 00 00 00 00 
   140001f26:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140001f2b:	b8 08 00 00 00       	mov    eax,0x8
   140001f30:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001f35:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001f3c:	00 00 00 00 
   140001f40:	0f b6 14 01          	movzx  edx,BYTE PTR [rcx+rax*1]
   140001f44:	83 f2 5a             	xor    edx,0x5a
   140001f47:	88 54 04 20          	mov    BYTE PTR [rsp+rax*1+0x20],dl
   140001f4b:	48 83 c0 01          	add    rax,0x1
   140001f4f:	48 83 f8 0e          	cmp    rax,0xe
   140001f53:	75 eb                	jne    0x140001f40
   140001f55:	48 8b 3d d4 84 00 00 	mov    rdi,QWORD PTR [rip+0x84d4]        # 0x14000a430
   140001f5c:	b9 01 00 00 00       	mov    ecx,0x1
   140001f61:	ff d7                	call   rdi
   140001f63:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   140001f68:	48 89 c2             	mov    rdx,rax
   140001f6b:	e8 c0 20 00 00       	call   0x140004030
   140001f70:	b9 01 00 00 00       	mov    ecx,0x1
   140001f75:	ff d7                	call   rdi
   140001f77:	48 89 c1             	mov    rcx,rax
   140001f7a:	e8 a1 20 00 00       	call   0x140004020
   140001f7f:	31 c9                	xor    ecx,ecx
   140001f81:	ff d7                	call   rdi
   140001f83:	ba 40 00 00 00       	mov    edx,0x40
   140001f88:	48 89 d9             	mov    rcx,rbx
   140001f8b:	49 89 c0             	mov    r8,rax
   140001f8e:	e8 95 20 00 00       	call   0x140004028
   140001f93:	48 85 c0             	test   rax,rax
   140001f96:	74 50                	je     0x140001fe8
   140001f98:	48 89 d9             	mov    rcx,rbx
   140001f9b:	e8 48 20 00 00       	call   0x140003fe8
   140001fa0:	48 85 c0             	test   rax,rax
   140001fa3:	74 2c                	je     0x140001fd1
   140001fa5:	80 7c 03 ff 0a       	cmp    BYTE PTR [rbx+rax*1-0x1],0xa
   140001faa:	75 25                	jne    0x140001fd1
   140001fac:	c6 44 03 ff 00       	mov    BYTE PTR [rbx+rax*1-0x1],0x0
   140001fb1:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   140001fb4:	84 c0                	test   al,al
   140001fb6:	74 20                	je     0x140001fd8
   140001fb8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140001fbf:	00 
   140001fc0:	8d 50 9f             	lea    edx,[rax-0x61]
   140001fc3:	80 fa 19             	cmp    dl,0x19
   140001fc6:	77 05                	ja     0x140001fcd
   140001fc8:	83 e8 20             	sub    eax,0x20
   140001fcb:	88 03                	mov    BYTE PTR [rbx],al
   140001fcd:	48 83 c3 01          	add    rbx,0x1
   140001fd1:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   140001fd4:	84 c0                	test   al,al
   140001fd6:	75 e8                	jne    0x140001fc0
   140001fd8:	48 8d 65 e8          	lea    rsp,[rbp-0x18]
   140001fdc:	5b                   	pop    rbx
   140001fdd:	5e                   	pop    rsi
   140001fde:	5f                   	pop    rdi
   140001fdf:	5d                   	pop    rbp
   140001fe0:	c3                   	ret
   140001fe1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001fe8:	c6 03 00             	mov    BYTE PTR [rbx],0x0
   140001feb:	48 89 d9             	mov    rcx,rbx
   140001fee:	e8 f5 1f 00 00       	call   0x140003fe8
   140001ff3:	48 85 c0             	test   rax,rax
   140001ff6:	74 e0                	je     0x140001fd8
   140001ff8:	80 7c 03 ff 0a       	cmp    BYTE PTR [rbx+rax*1-0x1],0xa
   140001ffd:	75 d2                	jne    0x140001fd1
   140001fff:	eb ab                	jmp    0x140001fac
   140002001:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002005:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000200c:	00 00 00 00 
   140002010:	55                   	push   rbp
   140002011:	48 89 e5             	mov    rbp,rsp
   140002014:	56                   	push   rsi
   140002015:	48 89 ce             	mov    rsi,rcx
   140002018:	53                   	push   rbx
   140002019:	48 89 d3             	mov    rbx,rdx
   14000201c:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
   140002020:	48 81 ec 30 01 00 00 	sub    rsp,0x130
   140002027:	e8 bc 1f 00 00       	call   0x140003fe8
   14000202c:	48 83 f8 11          	cmp    rax,0x11
   140002030:	75 05                	jne    0x140002037
   140002032:	80 3e 4e             	cmp    BYTE PTR [rsi],0x4e
   140002035:	74 09                	je     0x140002040
   140002037:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
   14000203b:	5b                   	pop    rbx
   14000203c:	5e                   	pop    rsi
   14000203d:	5d                   	pop    rbp
   14000203e:	c3                   	ret
   14000203f:	90                   	nop
   140002040:	80 7e 01 56          	cmp    BYTE PTR [rsi+0x1],0x56
   140002044:	75 f1                	jne    0x140002037
   140002046:	80 7e 02 2d          	cmp    BYTE PTR [rsi+0x2],0x2d
   14000204a:	75 eb                	jne    0x140002037
   14000204c:	80 7e 0b 2d          	cmp    BYTE PTR [rsi+0xb],0x2d
   140002050:	75 e5                	jne    0x140002037
   140002052:	48 8d 4e 0c          	lea    rcx,[rsi+0xc]
   140002056:	48 8d 15 c7 3f 00 00 	lea    rdx,[rip+0x3fc7]        # 0x140006024
   14000205d:	e8 7e 1f 00 00       	call   0x140003fe0
   140002062:	85 c0                	test   eax,eax
   140002064:	75 d1                	jne    0x140002037
   140002066:	48 8d 56 03          	lea    rdx,[rsi+0x3]
   14000206a:	31 c9                	xor    ecx,ecx
   14000206c:	48 83 c6 0b          	add    rsi,0xb
   140002070:	eb 1b                	jmp    0x14000208d
   140002072:	0f 1f 00             	nop    DWORD PTR [rax]
   140002075:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000207c:	00 00 00 00 
   140002080:	8d 4c 01 d0          	lea    ecx,[rcx+rax*1-0x30]
   140002084:	48 83 c2 01          	add    rdx,0x1
   140002088:	48 39 f2             	cmp    rdx,rsi
   14000208b:	74 1d                	je     0x1400020aa
   14000208d:	0f be 02             	movsx  eax,BYTE PTR [rdx]
   140002090:	44 8d 40 d0          	lea    r8d,[rax-0x30]
   140002094:	41 80 f8 09          	cmp    r8b,0x9
   140002098:	76 e6                	jbe    0x140002080
   14000209a:	44 8d 40 bf          	lea    r8d,[rax-0x41]
   14000209e:	41 80 f8 05          	cmp    r8b,0x5
   1400020a2:	77 93                	ja     0x140002037
   1400020a4:	8d 4c 01 c9          	lea    ecx,[rcx+rax*1-0x37]
   1400020a8:	eb da                	jmp    0x140002084
   1400020aa:	69 c1 ff fe fe fe    	imul   eax,ecx,0xfefefeff
   1400020b0:	05 37 37 37 37       	add    eax,0x37373737
   1400020b5:	3d 00 01 01 01       	cmp    eax,0x1010100
   1400020ba:	0f 87 77 ff ff ff    	ja     0x140002037
   1400020c0:	f3 0f 6f 05 f8 41 00 	movdqu xmm0,XMMWORD PTR [rip+0x41f8]        # 0x1400062c0
   1400020c7:	00 
   1400020c8:	b8 20 00 00 00       	mov    eax,0x20
   1400020cd:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   1400020d4:	00 00 
   1400020d6:	4c 8d 44 24 30       	lea    r8,[rsp+0x30]
   1400020db:	48 c7 44 24 58 00 00 	mov    QWORD PTR [rsp+0x58],0x0
   1400020e2:	00 00 
   1400020e4:	48 8d 0d f5 40 00 00 	lea    rcx,[rip+0x40f5]        # 0x1400061e0
   1400020eb:	0f 11 44 24 30       	movups XMMWORD PTR [rsp+0x30],xmm0
   1400020f0:	f3 0f 6f 05 d8 41 00 	movdqu xmm0,XMMWORD PTR [rip+0x41d8]        # 0x1400062d0
   1400020f7:	00 
   1400020f8:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   1400020ff:	00 00 
   140002101:	48 c7 44 24 68 00 00 	mov    QWORD PTR [rsp+0x68],0x0
   140002108:	00 00 
   14000210a:	48 c7 44 24 70 00 00 	mov    QWORD PTR [rsp+0x70],0x0
   140002111:	00 00 
   140002113:	48 c7 44 24 78 00 00 	mov    QWORD PTR [rsp+0x78],0x0
   14000211a:	00 00 
   14000211c:	48 c7 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],0x0
   140002123:	00 00 00 00 00 
   140002128:	48 c7 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],0x0
   14000212f:	00 00 00 00 00 
   140002134:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
   14000213b:	00 00 00 00 00 
   140002140:	48 c7 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],0x0
   140002147:	00 00 00 00 00 
   14000214c:	48 c7 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],0x0
   140002153:	00 00 00 00 00 
   140002158:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
   14000215f:	00 00 00 00 00 
   140002164:	48 c7 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],0x0
   14000216b:	00 00 00 00 00 
   140002170:	48 c7 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],0x0
   140002177:	00 00 00 00 00 
   14000217c:	48 c7 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],0x0
   140002183:	00 00 00 00 00 
   140002188:	48 c7 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],0x0
   14000218f:	00 00 00 00 00 
   140002194:	48 c7 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],0x0
   14000219b:	00 00 00 00 00 
   1400021a0:	48 c7 84 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],0x0
   1400021a7:	00 00 00 00 00 
   1400021ac:	48 c7 84 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],0x0
   1400021b3:	00 00 00 00 00 
   1400021b8:	48 c7 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],0x0
   1400021bf:	00 00 00 00 00 
   1400021c4:	48 c7 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],0x0
   1400021cb:	00 00 00 00 00 
   1400021d0:	48 c7 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],0x0
   1400021d7:	00 00 00 00 00 
   1400021dc:	48 c7 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],0x0
   1400021e3:	00 00 00 00 00 
   1400021e8:	48 c7 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],0x0
   1400021ef:	00 00 00 00 00 
   1400021f4:	48 c7 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],0x0
   1400021fb:	00 00 00 00 00 
   140002200:	48 c7 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],0x0
   140002207:	00 00 00 00 00 
   14000220c:	48 c7 84 24 20 01 00 	mov    QWORD PTR [rsp+0x120],0x0
   140002213:	00 00 00 00 00 
   140002218:	48 c7 84 24 28 01 00 	mov    QWORD PTR [rsp+0x128],0x0
   14000221f:	00 00 00 00 00 
   140002224:	0f 11 44 24 40       	movups XMMWORD PTR [rsp+0x40],xmm0
   140002229:	90                   	nop
   14000222a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002231:	00 00 00 00 
   140002235:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000223c:	00 00 00 00 
   140002240:	0f b6 14 01          	movzx  edx,BYTE PTR [rcx+rax*1]
   140002244:	83 f2 5a             	xor    edx,0x5a
   140002247:	41 88 14 00          	mov    BYTE PTR [r8+rax*1],dl
   14000224b:	48 83 c0 01          	add    rax,0x1
   14000224f:	48 83 f8 24          	cmp    rax,0x24
   140002253:	75 eb                	jne    0x140002240
   140002255:	4c 89 44 24 28       	mov    QWORD PTR [rsp+0x28],r8
   14000225a:	48 8b 35 cf 81 00 00 	mov    rsi,QWORD PTR [rip+0x81cf]        # 0x14000a430
   140002261:	b9 01 00 00 00       	mov    ecx,0x1
   140002266:	ff d6                	call   rsi
   140002268:	48 8b 4c 24 28       	mov    rcx,QWORD PTR [rsp+0x28]
   14000226d:	48 89 c2             	mov    rdx,rax
   140002270:	e8 bb 1d 00 00       	call   0x140004030
   140002275:	b9 01 00 00 00       	mov    ecx,0x1
   14000227a:	ff d6                	call   rsi
   14000227c:	48 89 c1             	mov    rcx,rax
   14000227f:	e8 9c 1d 00 00       	call   0x140004020
   140002284:	c6 03 01             	mov    BYTE PTR [rbx],0x1
   140002287:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
   14000228b:	5b                   	pop    rbx
   14000228c:	5e                   	pop    rsi
   14000228d:	5d                   	pop    rbp
   14000228e:	c3                   	ret
   14000228f:	90                   	nop
   140002290:	80 3a 00             	cmp    BYTE PTR [rdx],0x0
   140002293:	74 0b                	je     0x1400022a0
   140002295:	c3                   	ret
   140002296:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000229d:	00 00 00 
   1400022a0:	55                   	push   rbp
   1400022a1:	48 89 e5             	mov    rbp,rsp
   1400022a4:	57                   	push   rdi
   1400022a5:	53                   	push   rbx
   1400022a6:	48 89 d3             	mov    rbx,rdx
   1400022a9:	48 83 ec 10          	sub    rsp,0x10
   1400022ad:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
   1400022b1:	48 81 ec 50 01 00 00 	sub    rsp,0x150
   1400022b8:	0f 11 b4 24 50 01 00 	movups XMMWORD PTR [rsp+0x150],xmm6
   1400022bf:	00 
   1400022c0:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   1400022c4:	e8 1f 1d 00 00       	call   0x140003fe8
   1400022c9:	48 83 f8 11          	cmp    rax,0x11
   1400022cd:	0f 85 7d 01 00 00    	jne    0x140002450
   1400022d3:	c7 44 24 3c 01 00 00 	mov    DWORD PTR [rsp+0x3c],0x1
   1400022da:	00 
   1400022db:	8b 44 24 3c          	mov    eax,DWORD PTR [rsp+0x3c]
   1400022df:	4c 8b 45 10          	mov    r8,QWORD PTR [rbp+0x10]
   1400022e3:	85 c0                	test   eax,eax
   1400022e5:	0f 85 45 01 00 00    	jne    0x140002430
   1400022eb:	f3 41 0f 7e 40 03    	movq   xmm0,QWORD PTR [r8+0x3]
   1400022f1:	48 8d 44 24 40       	lea    rax,[rsp+0x40]
   1400022f6:	4c 8d 44 24 48       	lea    r8,[rsp+0x48]
   1400022fb:	66 0f d6 44 24 40    	movq   QWORD PTR [rsp+0x40],xmm0
   140002301:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002305:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000230c:	00 00 00 00 
   140002310:	0f b6 10             	movzx  edx,BYTE PTR [rax]
   140002313:	8d 4a d0             	lea    ecx,[rdx-0x30]
   140002316:	80 f9 09             	cmp    cl,0x9
   140002319:	76 0c                	jbe    0x140002327
   14000231b:	83 ea 41             	sub    edx,0x41
   14000231e:	80 fa 05             	cmp    dl,0x5
   140002321:	0f 87 29 01 00 00    	ja     0x140002450
   140002327:	48 83 c0 01          	add    rax,0x1
   14000232b:	4c 39 c0             	cmp    rax,r8
   14000232e:	75 e0                	jne    0x140002310
   140002330:	66 48 0f 7e c0       	movq   rax,xmm0
   140002335:	66 0f 6f d0          	movdqa xmm2,xmm0
   140002339:	66 0f 6f d8          	movdqa xmm3,xmm0
   14000233d:	66 0f 6e 25 9b 3f 00 	movd   xmm4,DWORD PTR [rip+0x3f9b]        # 0x1400062e0
   140002344:	00 
   140002345:	48 c1 e8 20          	shr    rax,0x20
   140002349:	66 0f 6e 35 97 3f 00 	movd   xmm6,DWORD PTR [rip+0x3f97]        # 0x1400062e8
   140002350:	00 
   140002351:	bf f0 f0 f0 f0       	mov    edi,0xf0f0f0f0
   140002356:	80 3d eb 6c 00 00 00 	cmp    BYTE PTR [rip+0x6ceb],0x0        # 0x140009048
   14000235d:	66 48 0f 6e c8       	movq   xmm1,rax
   140002362:	4c 8d 05 f7 6c 00 00 	lea    r8,[rip+0x6cf7]        # 0x140009060
   140002369:	66 0f 60 d1          	punpcklbw xmm2,xmm1
   14000236d:	66 0f 60 d9          	punpcklbw xmm3,xmm1
   140002371:	66 0f 60 c1          	punpcklbw xmm0,xmm1
   140002375:	66 0f 6e 0d 67 3f 00 	movd   xmm1,DWORD PTR [rip+0x3f67]        # 0x1400062e4
   14000237c:	00 
   14000237d:	66 0f 70 d2 41       	pshufd xmm2,xmm2,0x41
   140002382:	66 0f 60 da          	punpcklbw xmm3,xmm2
   140002386:	66 0f 60 c2          	punpcklbw xmm0,xmm2
   14000238a:	66 0f 6f eb          	movdqa xmm5,xmm3
   14000238e:	66 0f 70 c0 41       	pshufd xmm0,xmm0,0x41
   140002393:	66 0f fc de          	paddb  xmm3,xmm6
   140002397:	66 0f fc ec          	paddb  xmm5,xmm4
   14000239b:	66 0f fc e0          	paddb  xmm4,xmm0
   14000239f:	66 0f fc c6          	paddb  xmm0,xmm6
   1400023a3:	66 0f 6f d5          	movdqa xmm2,xmm5
   1400023a7:	66 0f da d1          	pminub xmm2,xmm1
   1400023ab:	66 0f da cc          	pminub xmm1,xmm4
   1400023af:	66 0f 74 d5          	pcmpeqb xmm2,xmm5
   1400023b3:	66 0f 74 cc          	pcmpeqb xmm1,xmm4
   1400023b7:	66 0f db ea          	pand   xmm5,xmm2
   1400023bb:	66 0f df d3          	pandn  xmm2,xmm3
   1400023bf:	66 0f db e1          	pand   xmm4,xmm1
   1400023c3:	66 0f eb d5          	por    xmm2,xmm5
   1400023c7:	66 0f 6e df          	movd   xmm3,edi
   1400023cb:	66 0f df c8          	pandn  xmm1,xmm0
   1400023cf:	66 0f 71 f2 04       	psllw  xmm2,0x4
   1400023d4:	66 0f eb cc          	por    xmm1,xmm4
   1400023d8:	66 0f 70 db 00       	pshufd xmm3,xmm3,0x0
   1400023dd:	66 0f db d3          	pand   xmm2,xmm3
   1400023e1:	66 0f eb d1          	por    xmm2,xmm1
   1400023e5:	66 0f 7e 54 24 30    	movd   DWORD PTR [rsp+0x30],xmm2
   1400023eb:	0f 84 ff 06 00 00    	je     0x140002af0
   1400023f1:	ba ff ff ff ff       	mov    edx,0xffffffff
   1400023f6:	31 c9                	xor    ecx,ecx
   1400023f8:	4c 8d 0d 2d 3c 00 00 	lea    r9,[rip+0x3c2d]        # 0x14000602c
   1400023ff:	90                   	nop
   140002400:	41 0f b6 04 08       	movzx  eax,BYTE PTR [r8+rcx*1]
   140002405:	3c 0c                	cmp    al,0xc
   140002407:	0f 87 23 06 00 00    	ja     0x140002a30
   14000240d:	84 c0                	test   al,al
   14000240f:	0f 84 24 02 00 00    	je     0x140002639
   140002415:	4c 8d 51 01          	lea    r10,[rcx+0x1]
   140002419:	3c 0c                	cmp    al,0xc
   14000241b:	0f 87 18 02 00 00    	ja     0x140002639
   140002421:	49 63 04 81          	movsxd rax,DWORD PTR [r9+rax*4]
   140002425:	4c 01 c8             	add    rax,r9
   140002428:	ff e0                	jmp    rax
   14000242a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140002430:	41 80 38 4e          	cmp    BYTE PTR [r8],0x4e
   140002434:	75 1a                	jne    0x140002450
   140002436:	41 80 78 01 56       	cmp    BYTE PTR [r8+0x1],0x56
   14000243b:	0f 84 3f 06 00 00    	je     0x140002a80
   140002441:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002445:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000244c:	00 00 00 00 
   140002450:	f3 0f 6f 05 98 3e 00 	movdqu xmm0,XMMWORD PTR [rip+0x3e98]        # 0x1400062f0
   140002457:	00 
   140002458:	b8 7d 76 00 00       	mov    eax,0x767d
   14000245d:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   140002464:	00 00 
   140002466:	b9 01 00 00 00       	mov    ecx,0x1
   14000246b:	48 c7 44 24 68 00 00 	mov    QWORD PTR [rsp+0x68],0x0
   140002472:	00 00 
   140002474:	0f 11 44 24 50       	movups XMMWORD PTR [rsp+0x50],xmm0
   140002479:	48 c7 44 24 70 00 00 	mov    QWORD PTR [rsp+0x70],0x0
   140002480:	00 00 
   140002482:	48 c7 44 24 78 00 00 	mov    QWORD PTR [rsp+0x78],0x0
   140002489:	00 00 
   14000248b:	48 c7 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],0x0
   140002492:	00 00 00 00 00 
   140002497:	48 c7 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],0x0
   14000249e:	00 00 00 00 00 
   1400024a3:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
   1400024aa:	00 00 00 00 00 
   1400024af:	48 c7 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],0x0
   1400024b6:	00 00 00 00 00 
   1400024bb:	48 c7 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],0x0
   1400024c2:	00 00 00 00 00 
   1400024c7:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
   1400024ce:	00 00 00 00 00 
   1400024d3:	48 c7 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],0x0
   1400024da:	00 00 00 00 00 
   1400024df:	48 c7 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],0x0
   1400024e6:	00 00 00 00 00 
   1400024eb:	48 c7 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],0x0
   1400024f2:	00 00 00 00 00 
   1400024f7:	48 c7 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],0x0
   1400024fe:	00 00 00 00 00 
   140002503:	48 c7 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],0x0
   14000250a:	00 00 00 00 00 
   14000250f:	48 c7 84 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],0x0
   140002516:	00 00 00 00 00 
   14000251b:	48 c7 84 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],0x0
   140002522:	00 00 00 00 00 
   140002527:	48 c7 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],0x0
   14000252e:	00 00 00 00 00 
   140002533:	48 c7 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],0x0
   14000253a:	00 00 00 00 00 
   14000253f:	48 c7 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],0x0
   140002546:	00 00 00 00 00 
   14000254b:	48 c7 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],0x0
   140002552:	00 00 00 00 00 
   140002557:	48 c7 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],0x0
   14000255e:	00 00 00 00 00 
   140002563:	48 c7 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],0x0
   14000256a:	00 00 00 00 00 
   14000256f:	48 c7 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],0x0
   140002576:	00 00 00 00 00 
   14000257b:	48 c7 84 24 20 01 00 	mov    QWORD PTR [rsp+0x120],0x0
   140002582:	00 00 00 00 00 
   140002587:	48 c7 84 24 28 01 00 	mov    QWORD PTR [rsp+0x128],0x0
   14000258e:	00 00 00 00 00 
   140002593:	48 c7 84 24 30 01 00 	mov    QWORD PTR [rsp+0x130],0x0
   14000259a:	00 00 00 00 00 
   14000259f:	48 c7 84 24 38 01 00 	mov    QWORD PTR [rsp+0x138],0x0
   1400025a6:	00 00 00 00 00 
   1400025ab:	48 c7 84 24 40 01 00 	mov    QWORD PTR [rsp+0x140],0x0
   1400025b2:	00 00 00 00 00 
   1400025b7:	48 c7 84 24 48 01 00 	mov    QWORD PTR [rsp+0x148],0x0
   1400025be:	00 00 00 00 00 
   1400025c3:	66 89 44 24 60       	mov    WORD PTR [rsp+0x60],ax
   1400025c8:	4c 8b 05 61 7e 00 00 	mov    r8,QWORD PTR [rip+0x7e61]        # 0x14000a430
   1400025cf:	c6 44 24 62 50       	mov    BYTE PTR [rsp+0x62],0x50
   1400025d4:	4c 89 44 24 28       	mov    QWORD PTR [rsp+0x28],r8
   1400025d9:	41 ff d0             	call   r8
   1400025dc:	48 8d 4c 24 50       	lea    rcx,[rsp+0x50]
   1400025e1:	48 89 c2             	mov    rdx,rax
   1400025e4:	e8 47 1a 00 00       	call   0x140004030
   1400025e9:	b9 01 00 00 00       	mov    ecx,0x1
   1400025ee:	ff 54 24 28          	call   QWORD PTR [rsp+0x28]
   1400025f2:	48 89 c1             	mov    rcx,rax
   1400025f5:	e8 26 1a 00 00       	call   0x140004020
   1400025fa:	c6 03 01             	mov    BYTE PTR [rbx],0x1
   1400025fd:	0f 10 b4 24 50 01 00 	movups xmm6,XMMWORD PTR [rsp+0x150]
   140002604:	00 
   140002605:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
   140002609:	5b                   	pop    rbx
   14000260a:	5f                   	pop    rdi
   14000260b:	5d                   	pop    rbp
   14000260c:	c3                   	ret
   14000260d:	0f 1f 00             	nop    DWORD PTR [rax]
   140002610:	85 d2                	test   edx,edx
   140002612:	0f 89 30 04 00 00    	jns    0x140002a48
   140002618:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000261f:	00 
   140002620:	83 c2 01             	add    edx,0x1
   140002623:	31 c0                	xor    eax,eax
   140002625:	48 63 ca             	movsxd rcx,edx
   140002628:	88 44 0c 50          	mov    BYTE PTR [rsp+rcx*1+0x50],al
   14000262c:	4c 89 d1             	mov    rcx,r10
   14000262f:	48 83 f9 2c          	cmp    rcx,0x2c
   140002633:	0f 86 c7 fd ff ff    	jbe    0x140002400
   140002639:	85 d2                	test   edx,edx
   14000263b:	0f 88 0f fe ff ff    	js     0x140002450
   140002641:	48 63 d2             	movsxd rdx,edx
   140002644:	80 7c 14 50 01       	cmp    BYTE PTR [rsp+rdx*1+0x50],0x1
   140002649:	0f 85 01 fe ff ff    	jne    0x140002450
   14000264f:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140002656:	00 00 
   140002658:	4c 8d 4c 24 50       	lea    r9,[rsp+0x50]
   14000265d:	bf 5a 5a 5a 5a       	mov    edi,0x5a5a5a5a
   140002662:	48 8d 15 17 3a 00 00 	lea    rdx,[rip+0x3a17]        # 0x140006080
   140002669:	48 c7 44 24 58 00 00 	mov    QWORD PTR [rsp+0x58],0x0
   140002670:	00 00 
   140002672:	66 0f 6e cf          	movd   xmm1,edi
   140002676:	4c 89 c8             	mov    rax,r9
   140002679:	48 8d 8c 24 90 00 00 	lea    rcx,[rsp+0x90]
   140002680:	00 
   140002681:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   140002688:	00 00 
   14000268a:	66 0f 70 c9 00       	pshufd xmm1,xmm1,0x0
   14000268f:	48 c7 44 24 68 00 00 	mov    QWORD PTR [rsp+0x68],0x0
   140002696:	00 00 
   140002698:	48 c7 44 24 70 00 00 	mov    QWORD PTR [rsp+0x70],0x0
   14000269f:	00 00 
   1400026a1:	48 c7 44 24 78 00 00 	mov    QWORD PTR [rsp+0x78],0x0
   1400026a8:	00 00 
   1400026aa:	48 c7 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],0x0
   1400026b1:	00 00 00 00 00 
   1400026b6:	48 c7 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],0x0
   1400026bd:	00 00 00 00 00 
   1400026c2:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
   1400026c9:	00 00 00 00 00 
   1400026ce:	48 c7 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],0x0
   1400026d5:	00 00 00 00 00 
   1400026da:	48 c7 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],0x0
   1400026e1:	00 00 00 00 00 
   1400026e6:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
   1400026ed:	00 00 00 00 00 
   1400026f2:	48 c7 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],0x0
   1400026f9:	00 00 00 00 00 
   1400026fe:	48 c7 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],0x0
   140002705:	00 00 00 00 00 
   14000270a:	48 c7 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],0x0
   140002711:	00 00 00 00 00 
   140002716:	48 c7 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],0x0
   14000271d:	00 00 00 00 00 
   140002722:	48 c7 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],0x0
   140002729:	00 00 00 00 00 
   14000272e:	48 c7 84 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],0x0
   140002735:	00 00 00 00 00 
   14000273a:	48 c7 84 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],0x0
   140002741:	00 00 00 00 00 
   140002746:	48 c7 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],0x0
   14000274d:	00 00 00 00 00 
   140002752:	48 c7 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],0x0
   140002759:	00 00 00 00 00 
   14000275e:	48 c7 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],0x0
   140002765:	00 00 00 00 00 
   14000276a:	48 c7 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],0x0
   140002771:	00 00 00 00 00 
   140002776:	48 c7 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],0x0
   14000277d:	00 00 00 00 00 
   140002782:	48 c7 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],0x0
   140002789:	00 00 00 00 00 
   14000278e:	48 c7 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],0x0
   140002795:	00 00 00 00 00 
   14000279a:	48 c7 84 24 20 01 00 	mov    QWORD PTR [rsp+0x120],0x0
   1400027a1:	00 00 00 00 00 
   1400027a6:	48 c7 84 24 28 01 00 	mov    QWORD PTR [rsp+0x128],0x0
   1400027ad:	00 00 00 00 00 
   1400027b2:	48 c7 84 24 30 01 00 	mov    QWORD PTR [rsp+0x130],0x0
   1400027b9:	00 00 00 00 00 
   1400027be:	48 c7 84 24 38 01 00 	mov    QWORD PTR [rsp+0x138],0x0
   1400027c5:	00 00 00 00 00 
   1400027ca:	48 c7 84 24 40 01 00 	mov    QWORD PTR [rsp+0x140],0x0
   1400027d1:	00 00 00 00 00 
   1400027d6:	48 c7 84 24 48 01 00 	mov    QWORD PTR [rsp+0x148],0x0
   1400027dd:	00 00 00 00 00 
   1400027e2:	f3 0f 6f 02          	movdqu xmm0,XMMWORD PTR [rdx]
   1400027e6:	48 83 c0 10          	add    rax,0x10
   1400027ea:	48 83 c2 10          	add    rdx,0x10
   1400027ee:	66 0f ef c1          	pxor   xmm0,xmm1
   1400027f2:	0f 11 40 f0          	movups XMMWORD PTR [rax-0x10],xmm0
   1400027f6:	48 39 c1             	cmp    rcx,rax
   1400027f9:	75 e7                	jne    0x1400027e2
   1400027fb:	ba 7b 50 00 00       	mov    edx,0x507b
   140002800:	b9 01 00 00 00       	mov    ecx,0x1
   140002805:	4c 89 4c 24 20       	mov    QWORD PTR [rsp+0x20],r9
   14000280a:	4c 8b 05 1f 7c 00 00 	mov    r8,QWORD PTR [rip+0x7c1f]        # 0x14000a430
   140002811:	66 89 94 24 90 00 00 	mov    WORD PTR [rsp+0x90],dx
   140002818:	00 
   140002819:	4c 89 44 24 28       	mov    QWORD PTR [rsp+0x28],r8
   14000281e:	41 ff d0             	call   r8
   140002821:	48 8b 4c 24 20       	mov    rcx,QWORD PTR [rsp+0x20]
   140002826:	48 89 c2             	mov    rdx,rax
   140002829:	e9 b6 fd ff ff       	jmp    0x1400025e4
   14000282e:	66 90                	xchg   ax,ax
   140002830:	85 d2                	test   edx,edx
   140002832:	0f 88 8c 02 00 00    	js     0x140002ac4
   140002838:	4c 89 d1             	mov    rcx,r10
   14000283b:	83 fa 3e             	cmp    edx,0x3e
   14000283e:	0f 8f eb fd ff ff    	jg     0x14000262f
   140002844:	48 63 c2             	movsxd rax,edx
   140002847:	0f b6 4c 04 50       	movzx  ecx,BYTE PTR [rsp+rax*1+0x50]
   14000284c:	83 c2 01             	add    edx,0x1
   14000284f:	e9 57 01 00 00       	jmp    0x1400029ab
   140002854:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002858:	85 d2                	test   edx,edx
   14000285a:	0f 88 c0 fd ff ff    	js     0x140002620
   140002860:	8d 4a ff             	lea    ecx,[rdx-0x1]
   140002863:	0f 84 67 02 00 00    	je     0x140002ad0
   140002869:	8d 42 fe             	lea    eax,[rdx-0x2]
   14000286c:	83 f8 3e             	cmp    eax,0x3e
   14000286f:	0f 8f 6b 02 00 00    	jg     0x140002ae0
   140002875:	48 63 d2             	movsxd rdx,edx
   140002878:	4c 63 d9             	movsxd r11,ecx
   14000287b:	0f b6 44 14 50       	movzx  eax,BYTE PTR [rsp+rdx*1+0x50]
   140002880:	89 ca                	mov    edx,ecx
   140002882:	42 f6 64 1c 50       	mul    BYTE PTR [rsp+r11*1+0x50]
   140002887:	e9 99 fd ff ff       	jmp    0x140002625
   14000288c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002890:	85 d2                	test   edx,edx
   140002892:	0f 88 88 fd ff ff    	js     0x140002620
   140002898:	44 8d 5a ff          	lea    r11d,[rdx-0x1]
   14000289c:	0f 84 2e 02 00 00    	je     0x140002ad0
   1400028a2:	8d 42 fe             	lea    eax,[rdx-0x2]
   1400028a5:	83 f8 3e             	cmp    eax,0x3e
   1400028a8:	0f 8f 32 02 00 00    	jg     0x140002ae0
   1400028ae:	48 63 d2             	movsxd rdx,edx
   1400028b1:	49 63 c3             	movsxd rax,r11d
   1400028b4:	0f b6 4c 14 50       	movzx  ecx,BYTE PTR [rsp+rdx*1+0x50]
   1400028b9:	0f b6 44 04 50       	movzx  eax,BYTE PTR [rsp+rax*1+0x50]
   1400028be:	44 89 da             	mov    edx,r11d
   1400028c1:	d2 c0                	rol    al,cl
   1400028c3:	e9 5d fd ff ff       	jmp    0x140002625
   1400028c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400028cf:	00 
   1400028d0:	85 d2                	test   edx,edx
   1400028d2:	0f 88 48 fd ff ff    	js     0x140002620
   1400028d8:	48 63 c2             	movsxd rax,edx
   1400028db:	44 8d 5a ff          	lea    r11d,[rdx-0x1]
   1400028df:	0f b6 44 04 50       	movzx  eax,BYTE PTR [rsp+rax*1+0x50]
   1400028e4:	0f 84 e8 01 00 00    	je     0x140002ad2
   1400028ea:	83 ea 02             	sub    edx,0x2
   1400028ed:	4c 89 d1             	mov    rcx,r10
   1400028f0:	83 fa 3e             	cmp    edx,0x3e
   1400028f3:	0f 8f 36 fd ff ff    	jg     0x14000262f
   1400028f9:	49 63 d3             	movsxd rdx,r11d
   1400028fc:	32 44 14 50          	xor    al,BYTE PTR [rsp+rdx*1+0x50]
   140002900:	44 89 da             	mov    edx,r11d
   140002903:	e9 1d fd ff ff       	jmp    0x140002625
   140002908:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000290f:	00 
   140002910:	85 d2                	test   edx,edx
   140002912:	0f 88 08 fd ff ff    	js     0x140002620
   140002918:	48 63 c2             	movsxd rax,edx
   14000291b:	44 8d 5a ff          	lea    r11d,[rdx-0x1]
   14000291f:	0f b6 44 04 50       	movzx  eax,BYTE PTR [rsp+rax*1+0x50]
   140002924:	0f 84 a8 01 00 00    	je     0x140002ad2
   14000292a:	83 ea 02             	sub    edx,0x2
   14000292d:	4c 89 d1             	mov    rcx,r10
   140002930:	83 fa 3e             	cmp    edx,0x3e
   140002933:	0f 8f f6 fc ff ff    	jg     0x14000262f
   140002939:	49 63 d3             	movsxd rdx,r11d
   14000293c:	02 44 14 50          	add    al,BYTE PTR [rsp+rdx*1+0x50]
   140002940:	44 89 da             	mov    edx,r11d
   140002943:	e9 dd fc ff ff       	jmp    0x140002625
   140002948:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000294f:	00 
   140002950:	48 83 c1 02          	add    rcx,0x2
   140002954:	83 fa 3e             	cmp    edx,0x3e
   140002957:	0f 8f d2 fc ff ff    	jg     0x14000262f
   14000295d:	47 0f b6 14 10       	movzx  r10d,BYTE PTR [r8+r10*1]
   140002962:	83 c2 01             	add    edx,0x1
   140002965:	48 63 c2             	movsxd rax,edx
   140002968:	44 88 54 04 50       	mov    BYTE PTR [rsp+rax*1+0x50],r10b
   14000296d:	e9 bd fc ff ff       	jmp    0x14000262f
   140002972:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140002978:	85 d2                	test   edx,edx
   14000297a:	0f 88 37 01 00 00    	js     0x140002ab7
   140002980:	8d 42 ff             	lea    eax,[rdx-0x1]
   140002983:	0f 84 ef 01 00 00    	je     0x140002b78
   140002989:	44 8d 5a fe          	lea    r11d,[rdx-0x2]
   14000298d:	41 83 fb 3e          	cmp    r11d,0x3e
   140002991:	0f 8f ea 01 00 00    	jg     0x140002b81
   140002997:	48 63 c8             	movsxd rcx,eax
   14000299a:	0f b6 4c 0c 50       	movzx  ecx,BYTE PTR [rsp+rcx*1+0x50]
   14000299f:	48 63 d2             	movsxd rdx,edx
   1400029a2:	38 4c 14 50          	cmp    BYTE PTR [rsp+rdx*1+0x50],cl
   1400029a6:	89 c2                	mov    edx,eax
   1400029a8:	0f 94 c1             	sete   cl
   1400029ab:	48 63 c2             	movsxd rax,edx
   1400029ae:	88 4c 04 50          	mov    BYTE PTR [rsp+rax*1+0x50],cl
   1400029b2:	4c 89 d1             	mov    rcx,r10
   1400029b5:	e9 75 fc ff ff       	jmp    0x14000262f
   1400029ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400029c0:	85 d2                	test   edx,edx
   1400029c2:	0f 88 58 fc ff ff    	js     0x140002620
   1400029c8:	8d 4a ff             	lea    ecx,[rdx-0x1]
   1400029cb:	0f 84 ff 00 00 00    	je     0x140002ad0
   1400029d1:	8d 42 fe             	lea    eax,[rdx-0x2]
   1400029d4:	83 f8 3e             	cmp    eax,0x3e
   1400029d7:	0f 8f 03 01 00 00    	jg     0x140002ae0
   1400029dd:	48 63 d2             	movsxd rdx,edx
   1400029e0:	4c 63 d9             	movsxd r11,ecx
   1400029e3:	0f b6 44 14 50       	movzx  eax,BYTE PTR [rsp+rdx*1+0x50]
   1400029e8:	89 ca                	mov    edx,ecx
   1400029ea:	42 22 44 1c 50       	and    al,BYTE PTR [rsp+r11*1+0x50]
   1400029ef:	e9 31 fc ff ff       	jmp    0x140002625
   1400029f4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400029f8:	48 83 c1 02          	add    rcx,0x2
   1400029fc:	83 fa 3e             	cmp    edx,0x3e
   1400029ff:	0f 8f 2a fc ff ff    	jg     0x14000262f
   140002a05:	43 0f b6 04 10       	movzx  eax,BYTE PTR [r8+r10*1]
   140002a0a:	45 31 d2             	xor    r10d,r10d
   140002a0d:	3c 03                	cmp    al,0x3
   140002a0f:	77 06                	ja     0x140002a17
   140002a11:	44 0f b6 54 04 30    	movzx  r10d,BYTE PTR [rsp+rax*1+0x30]
   140002a17:	83 c2 01             	add    edx,0x1
   140002a1a:	48 63 c2             	movsxd rax,edx
   140002a1d:	44 88 54 04 50       	mov    BYTE PTR [rsp+rax*1+0x50],r10b
   140002a22:	e9 08 fc ff ff       	jmp    0x14000262f
   140002a27:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140002a2e:	00 00 
   140002a30:	3c fe                	cmp    al,0xfe
   140002a32:	0f 85 01 fc ff ff    	jne    0x140002639
   140002a38:	48 83 c1 02          	add    rcx,0x2
   140002a3c:	e9 ee fb ff ff       	jmp    0x14000262f
   140002a41:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002a48:	48 63 c2             	movsxd rax,edx
   140002a4b:	8d 7a ff             	lea    edi,[rdx-0x1]
   140002a4e:	44 0f b6 5c 04 50    	movzx  r11d,BYTE PTR [rsp+rax*1+0x50]
   140002a54:	0f 84 14 01 00 00    	je     0x140002b6e
   140002a5a:	83 ea 02             	sub    edx,0x2
   140002a5d:	4c 89 d1             	mov    rcx,r10
   140002a60:	83 fa 3e             	cmp    edx,0x3e
   140002a63:	0f 8f c6 fb ff ff    	jg     0x14000262f
   140002a69:	48 63 c7             	movsxd rax,edi
   140002a6c:	48 89 c2             	mov    rdx,rax
   140002a6f:	0f b6 44 04 50       	movzx  eax,BYTE PTR [rsp+rax*1+0x50]
   140002a74:	44 29 d8             	sub    eax,r11d
   140002a77:	e9 a9 fb ff ff       	jmp    0x140002625
   140002a7c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002a80:	41 80 78 02 2d       	cmp    BYTE PTR [r8+0x2],0x2d
   140002a85:	0f 85 c5 f9 ff ff    	jne    0x140002450
   140002a8b:	41 80 78 0b 2d       	cmp    BYTE PTR [r8+0xb],0x2d
   140002a90:	0f 85 ba f9 ff ff    	jne    0x140002450
   140002a96:	49 8d 48 0c          	lea    rcx,[r8+0xc]
   140002a9a:	48 8d 15 83 35 00 00 	lea    rdx,[rip+0x3583]        # 0x140006024
   140002aa1:	e8 3a 15 00 00       	call   0x140003fe0
   140002aa6:	4c 8b 45 10          	mov    r8,QWORD PTR [rbp+0x10]
   140002aaa:	85 c0                	test   eax,eax
   140002aac:	0f 84 39 f8 ff ff    	je     0x1400022eb
   140002ab2:	e9 99 f9 ff ff       	jmp    0x140002450
   140002ab7:	83 c2 01             	add    edx,0x1
   140002aba:	b9 01 00 00 00       	mov    ecx,0x1
   140002abf:	e9 e7 fe ff ff       	jmp    0x1400029ab
   140002ac4:	31 c9                	xor    ecx,ecx
   140002ac6:	e9 81 fd ff ff       	jmp    0x14000284c
   140002acb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002ad0:	31 c0                	xor    eax,eax
   140002ad2:	31 d2                	xor    edx,edx
   140002ad4:	e9 4c fb ff ff       	jmp    0x140002625
   140002ad9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002ae0:	4c 89 d1             	mov    rcx,r10
   140002ae3:	89 c2                	mov    edx,eax
   140002ae5:	e9 45 fb ff ff       	jmp    0x14000262f
   140002aea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140002af0:	f3 0f 6f 05 28 37 00 	movdqu xmm0,XMMWORD PTR [rip+0x3728]        # 0x140006220
   140002af7:	00 
   140002af8:	66 0f ef 05 a0 65 00 	pxor   xmm0,XMMWORD PTR [rip+0x65a0]        # 0x1400090a0
   140002aff:	00 
   140002b00:	ba e0 ff ff ff       	mov    edx,0xffffffe0
   140002b05:	b9 20 00 00 00       	mov    ecx,0x20
   140002b0a:	4c 8d 0d 8f 65 00 00 	lea    r9,[rip+0x658f]        # 0x1400090a0
   140002b11:	0f 11 05 48 65 00 00 	movups XMMWORD PTR [rip+0x6548],xmm0        # 0x140009060
   140002b18:	f3 0f 6f 05 10 37 00 	movdqu xmm0,XMMWORD PTR [rip+0x3710]        # 0x140006230
   140002b1f:	00 
   140002b20:	66 0f ef 05 88 65 00 	pxor   xmm0,XMMWORD PTR [rip+0x6588]        # 0x1400090b0
   140002b27:	00 
   140002b28:	0f 11 05 41 65 00 00 	movups XMMWORD PTR [rip+0x6541],xmm0        # 0x140009070
   140002b2f:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140002b35:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002b3c:	00 00 00 00 
   140002b40:	41 0f b6 04 09       	movzx  eax,BYTE PTR [r9+rcx*1]
   140002b45:	31 d0                	xor    eax,edx
   140002b47:	83 c2 07             	add    edx,0x7
   140002b4a:	83 f0 cc             	xor    eax,0xffffffcc
   140002b4d:	41 88 04 08          	mov    BYTE PTR [r8+rcx*1],al
   140002b51:	48 83 c1 01          	add    rcx,0x1
   140002b55:	48 83 f9 2d          	cmp    rcx,0x2d
   140002b59:	75 e5                	jne    0x140002b40
   140002b5b:	31 c0                	xor    eax,eax
   140002b5d:	4c 89 cf             	mov    rdi,r9
   140002b60:	f3 aa                	rep stos BYTE PTR es:[rdi],al
   140002b62:	c6 05 df 64 00 00 01 	mov    BYTE PTR [rip+0x64df],0x1        # 0x140009048
   140002b69:	e9 83 f8 ff ff       	jmp    0x1400023f1
   140002b6e:	44 89 d8             	mov    eax,r11d
   140002b71:	f7 d8                	neg    eax
   140002b73:	e9 ad fa ff ff       	jmp    0x140002625
   140002b78:	31 c0                	xor    eax,eax
   140002b7a:	31 c9                	xor    ecx,ecx
   140002b7c:	e9 1e fe ff ff       	jmp    0x14000299f
   140002b81:	4c 89 d1             	mov    rcx,r10
   140002b84:	44 89 da             	mov    edx,r11d
   140002b87:	e9 a3 fa ff ff       	jmp    0x14000262f
   140002b8c:	90                   	nop
   140002b8d:	90                   	nop
   140002b8e:	90                   	nop
   140002b8f:	90                   	nop
   140002b90:	90                   	nop
   140002b91:	90                   	nop
   140002b92:	90                   	nop
   140002b93:	90                   	nop
   140002b94:	90                   	nop
   140002b95:	90                   	nop
   140002b96:	90                   	nop
   140002b97:	90                   	nop
   140002b98:	90                   	nop
   140002b99:	90                   	nop
   140002b9a:	90                   	nop
   140002b9b:	90                   	nop
   140002b9c:	90                   	nop
   140002b9d:	90                   	nop
   140002b9e:	90                   	nop
   140002b9f:	90                   	nop
   140002ba0:	ff 25 9a 77 00 00    	jmp    QWORD PTR [rip+0x779a]        # 0x14000a340
   140002ba6:	90                   	nop
   140002ba7:	90                   	nop
   140002ba8:	ff 25 82 77 00 00    	jmp    QWORD PTR [rip+0x7782]        # 0x14000a330
   140002bae:	90                   	nop
   140002baf:	90                   	nop
   140002bb0:	ff 25 6a 77 00 00    	jmp    QWORD PTR [rip+0x776a]        # 0x14000a320
   140002bb6:	90                   	nop
   140002bb7:	90                   	nop
   140002bb8:	ff 25 5a 77 00 00    	jmp    QWORD PTR [rip+0x775a]        # 0x14000a318
   140002bbe:	90                   	nop
   140002bbf:	90                   	nop
   140002bc0:	ff 25 42 77 00 00    	jmp    QWORD PTR [rip+0x7742]        # 0x14000a308
   140002bc6:	90                   	nop
   140002bc7:	90                   	nop
   140002bc8:	ff 25 2a 77 00 00    	jmp    QWORD PTR [rip+0x772a]        # 0x14000a2f8
   140002bce:	90                   	nop
   140002bcf:	90                   	nop
   140002bd0:	ff 25 1a 77 00 00    	jmp    QWORD PTR [rip+0x771a]        # 0x14000a2f0
   140002bd6:	90                   	nop
   140002bd7:	90                   	nop
   140002bd8:	ff 25 0a 77 00 00    	jmp    QWORD PTR [rip+0x770a]        # 0x14000a2e8
   140002bde:	90                   	nop
   140002bdf:	90                   	nop
   140002be0:	ff 25 f2 76 00 00    	jmp    QWORD PTR [rip+0x76f2]        # 0x14000a2d8
   140002be6:	90                   	nop
   140002be7:	90                   	nop
   140002be8:	ff 25 e2 76 00 00    	jmp    QWORD PTR [rip+0x76e2]        # 0x14000a2d0
   140002bee:	90                   	nop
   140002bef:	90                   	nop
   140002bf0:	ff 25 c2 76 00 00    	jmp    QWORD PTR [rip+0x76c2]        # 0x14000a2b8
   140002bf6:	90                   	nop
   140002bf7:	90                   	nop
   140002bf8:	ff 25 b2 76 00 00    	jmp    QWORD PTR [rip+0x76b2]        # 0x14000a2b0
   140002bfe:	90                   	nop
   140002bff:	90                   	nop
   140002c00:	48 83 ec 28          	sub    rsp,0x28
   140002c04:	48 8b 05 f5 23 00 00 	mov    rax,QWORD PTR [rip+0x23f5]        # 0x140005000
   140002c0b:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002c0e:	48 85 c0             	test   rax,rax
   140002c11:	74 2a                	je     0x140002c3d
   140002c13:	66 90                	xchg   ax,ax
   140002c15:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002c1c:	00 00 00 00 
   140002c20:	ff d0                	call   rax
   140002c22:	48 8b 05 d7 23 00 00 	mov    rax,QWORD PTR [rip+0x23d7]        # 0x140005000
   140002c29:	48 8d 50 08          	lea    rdx,[rax+0x8]
   140002c2d:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
   140002c31:	48 89 15 c8 23 00 00 	mov    QWORD PTR [rip+0x23c8],rdx        # 0x140005000
   140002c38:	48 85 c0             	test   rax,rax
   140002c3b:	75 e3                	jne    0x140002c20
   140002c3d:	48 83 c4 28          	add    rsp,0x28
   140002c41:	c3                   	ret
   140002c42:	0f 1f 00             	nop    DWORD PTR [rax]
   140002c45:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002c4c:	00 00 00 00 
   140002c50:	56                   	push   rsi
   140002c51:	53                   	push   rbx
   140002c52:	48 83 ec 28          	sub    rsp,0x28
   140002c56:	48 8b 15 53 3a 00 00 	mov    rdx,QWORD PTR [rip+0x3a53]        # 0x1400066b0
   140002c5d:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   140002c60:	89 c1                	mov    ecx,eax
   140002c62:	83 f8 ff             	cmp    eax,0xffffffff
   140002c65:	74 39                	je     0x140002ca0
   140002c67:	85 c9                	test   ecx,ecx
   140002c69:	74 20                	je     0x140002c8b
   140002c6b:	89 c8                	mov    eax,ecx
   140002c6d:	83 e9 01             	sub    ecx,0x1
   140002c70:	48 8d 1c c2          	lea    rbx,[rdx+rax*8]
   140002c74:	48 29 c8             	sub    rax,rcx
   140002c77:	48 8d 74 c2 f8       	lea    rsi,[rdx+rax*8-0x8]
   140002c7c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002c80:	ff 13                	call   QWORD PTR [rbx]
   140002c82:	48 83 eb 08          	sub    rbx,0x8
   140002c86:	48 39 f3             	cmp    rbx,rsi
   140002c89:	75 f5                	jne    0x140002c80
   140002c8b:	48 8d 0d 6e ff ff ff 	lea    rcx,[rip+0xffffffffffffff6e]        # 0x140002c00
   140002c92:	48 83 c4 28          	add    rsp,0x28
   140002c96:	5b                   	pop    rbx
   140002c97:	5e                   	pop    rsi
   140002c98:	e9 c3 e7 ff ff       	jmp    0x140001460
   140002c9d:	0f 1f 00             	nop    DWORD PTR [rax]
   140002ca0:	31 c0                	xor    eax,eax
   140002ca2:	0f 1f 00             	nop    DWORD PTR [rax]
   140002ca5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002cac:	00 00 00 00 
   140002cb0:	44 8d 40 01          	lea    r8d,[rax+0x1]
   140002cb4:	89 c1                	mov    ecx,eax
   140002cb6:	4c 89 c0             	mov    rax,r8
   140002cb9:	4a 83 3c c2 00       	cmp    QWORD PTR [rdx+r8*8],0x0
   140002cbe:	75 f0                	jne    0x140002cb0
   140002cc0:	eb a5                	jmp    0x140002c67
   140002cc2:	0f 1f 00             	nop    DWORD PTR [rax]
   140002cc5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002ccc:	00 00 00 00 
   140002cd0:	8b 05 0a 68 00 00    	mov    eax,DWORD PTR [rip+0x680a]        # 0x1400094e0
   140002cd6:	85 c0                	test   eax,eax
   140002cd8:	74 06                	je     0x140002ce0
   140002cda:	c3                   	ret
   140002cdb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002ce0:	c7 05 f6 67 00 00 01 	mov    DWORD PTR [rip+0x67f6],0x1        # 0x1400094e0
   140002ce7:	00 00 00 
   140002cea:	e9 61 ff ff ff       	jmp    0x140002c50
   140002cef:	90                   	nop
   140002cf0:	31 c0                	xor    eax,eax
   140002cf2:	c3                   	ret
   140002cf3:	90                   	nop
   140002cf4:	90                   	nop
   140002cf5:	90                   	nop
   140002cf6:	90                   	nop
   140002cf7:	90                   	nop
   140002cf8:	90                   	nop
   140002cf9:	90                   	nop
   140002cfa:	90                   	nop
   140002cfb:	90                   	nop
   140002cfc:	90                   	nop
   140002cfd:	90                   	nop
   140002cfe:	90                   	nop
   140002cff:	90                   	nop
   140002d00:	83 fa 03             	cmp    edx,0x3
   140002d03:	74 0b                	je     0x140002d10
   140002d05:	85 d2                	test   edx,edx
   140002d07:	74 07                	je     0x140002d10
   140002d09:	c3                   	ret
   140002d0a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140002d10:	e9 3b 0c 00 00       	jmp    0x140003950
   140002d15:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002d1c:	00 00 00 00 
   140002d20:	56                   	push   rsi
   140002d21:	53                   	push   rbx
   140002d22:	48 83 ec 28          	sub    rsp,0x28
   140002d26:	48 8b 05 63 39 00 00 	mov    rax,QWORD PTR [rip+0x3963]        # 0x140006690
   140002d2d:	83 38 02             	cmp    DWORD PTR [rax],0x2
   140002d30:	74 06                	je     0x140002d38
   140002d32:	c7 00 02 00 00 00    	mov    DWORD PTR [rax],0x2
   140002d38:	83 fa 02             	cmp    edx,0x2
   140002d3b:	74 13                	je     0x140002d50
   140002d3d:	83 fa 01             	cmp    edx,0x1
   140002d40:	74 4e                	je     0x140002d90
   140002d42:	48 83 c4 28          	add    rsp,0x28
   140002d46:	5b                   	pop    rbx
   140002d47:	5e                   	pop    rsi
   140002d48:	c3                   	ret
   140002d49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002d50:	48 8d 1d 51 41 00 00 	lea    rbx,[rip+0x4151]        # 0x140006ea8
   140002d57:	48 8d 35 4a 41 00 00 	lea    rsi,[rip+0x414a]        # 0x140006ea8
   140002d5e:	48 39 f3             	cmp    rbx,rsi
   140002d61:	74 df                	je     0x140002d42
   140002d63:	66 90                	xchg   ax,ax
   140002d65:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002d6c:	00 00 00 00 
   140002d70:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   140002d73:	48 85 c0             	test   rax,rax
   140002d76:	74 02                	je     0x140002d7a
   140002d78:	ff d0                	call   rax
   140002d7a:	48 83 c3 08          	add    rbx,0x8
   140002d7e:	48 39 f3             	cmp    rbx,rsi
   140002d81:	75 ed                	jne    0x140002d70
   140002d83:	48 83 c4 28          	add    rsp,0x28
   140002d87:	5b                   	pop    rbx
   140002d88:	5e                   	pop    rsi
   140002d89:	c3                   	ret
   140002d8a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140002d90:	48 83 c4 28          	add    rsp,0x28
   140002d94:	5b                   	pop    rbx
   140002d95:	5e                   	pop    rsi
   140002d96:	e9 b5 0b 00 00       	jmp    0x140003950
   140002d9b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002da0:	31 c0                	xor    eax,eax
   140002da2:	c3                   	ret
   140002da3:	90                   	nop
   140002da4:	90                   	nop
   140002da5:	90                   	nop
   140002da6:	90                   	nop
   140002da7:	90                   	nop
   140002da8:	90                   	nop
   140002da9:	90                   	nop
   140002daa:	90                   	nop
   140002dab:	90                   	nop
   140002dac:	90                   	nop
   140002dad:	90                   	nop
   140002dae:	90                   	nop
   140002daf:	90                   	nop
   140002db0:	56                   	push   rsi
   140002db1:	53                   	push   rbx
   140002db2:	48 83 ec 78          	sub    rsp,0x78
   140002db6:	0f 11 74 24 40       	movups XMMWORD PTR [rsp+0x40],xmm6
   140002dbb:	0f 11 7c 24 50       	movups XMMWORD PTR [rsp+0x50],xmm7
   140002dc0:	44 0f 11 44 24 60    	movups XMMWORD PTR [rsp+0x60],xmm8
   140002dc6:	83 39 06             	cmp    DWORD PTR [rcx],0x6
   140002dc9:	0f 87 cd 00 00 00    	ja     0x140002e9c
   140002dcf:	8b 01                	mov    eax,DWORD PTR [rcx]
   140002dd1:	48 8d 15 cc 36 00 00 	lea    rdx,[rip+0x36cc]        # 0x1400064a4
   140002dd8:	48 63 04 82          	movsxd rax,DWORD PTR [rdx+rax*4]
   140002ddc:	48 01 d0             	add    rax,rdx
   140002ddf:	ff e0                	jmp    rax
   140002de1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002de8:	48 8d 1d b0 35 00 00 	lea    rbx,[rip+0x35b0]        # 0x14000639f
   140002def:	f2 44 0f 10 41 20    	movsd  xmm8,QWORD PTR [rcx+0x20]
   140002df5:	f2 0f 10 79 18       	movsd  xmm7,QWORD PTR [rcx+0x18]
   140002dfa:	f2 0f 10 71 10       	movsd  xmm6,QWORD PTR [rcx+0x10]
   140002dff:	48 8b 71 08          	mov    rsi,QWORD PTR [rcx+0x8]
   140002e03:	b9 02 00 00 00       	mov    ecx,0x2
   140002e08:	e8 f3 11 00 00       	call   0x140004000
   140002e0d:	f2 44 0f 11 44 24 30 	movsd  QWORD PTR [rsp+0x30],xmm8
   140002e14:	49 89 d8             	mov    r8,rbx
   140002e17:	48 8d 15 5a 36 00 00 	lea    rdx,[rip+0x365a]        # 0x140006478
   140002e1e:	f2 0f 11 7c 24 28    	movsd  QWORD PTR [rsp+0x28],xmm7
   140002e24:	49 89 f1             	mov    r9,rsi
   140002e27:	48 89 c1             	mov    rcx,rax
   140002e2a:	f2 0f 11 74 24 20    	movsd  QWORD PTR [rsp+0x20],xmm6
   140002e30:	e8 ab 10 00 00       	call   0x140003ee0
   140002e35:	90                   	nop
   140002e36:	0f 10 74 24 40       	movups xmm6,XMMWORD PTR [rsp+0x40]
   140002e3b:	0f 10 7c 24 50       	movups xmm7,XMMWORD PTR [rsp+0x50]
   140002e40:	31 c0                	xor    eax,eax
   140002e42:	44 0f 10 44 24 60    	movups xmm8,XMMWORD PTR [rsp+0x60]
   140002e48:	48 83 c4 78          	add    rsp,0x78
   140002e4c:	5b                   	pop    rbx
   140002e4d:	5e                   	pop    rsi
   140002e4e:	c3                   	ret
   140002e4f:	90                   	nop
   140002e50:	48 8d 1d 29 35 00 00 	lea    rbx,[rip+0x3529]        # 0x140006380
   140002e57:	eb 96                	jmp    0x140002def
   140002e59:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002e60:	48 8d 1d 79 35 00 00 	lea    rbx,[rip+0x3579]        # 0x1400063e0
   140002e67:	eb 86                	jmp    0x140002def
   140002e69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002e70:	48 8d 1d 49 35 00 00 	lea    rbx,[rip+0x3549]        # 0x1400063c0
   140002e77:	e9 73 ff ff ff       	jmp    0x140002def
   140002e7c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002e80:	48 8d 1d a9 35 00 00 	lea    rbx,[rip+0x35a9]        # 0x140006430
   140002e87:	e9 63 ff ff ff       	jmp    0x140002def
   140002e8c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002e90:	48 8d 1d 71 35 00 00 	lea    rbx,[rip+0x3571]        # 0x140006408
   140002e97:	e9 53 ff ff ff       	jmp    0x140002def
   140002e9c:	48 8d 1d c3 35 00 00 	lea    rbx,[rip+0x35c3]        # 0x140006466
   140002ea3:	e9 47 ff ff ff       	jmp    0x140002def
   140002ea8:	90                   	nop
   140002ea9:	90                   	nop
   140002eaa:	90                   	nop
   140002eab:	90                   	nop
   140002eac:	90                   	nop
   140002ead:	90                   	nop
   140002eae:	90                   	nop
   140002eaf:	90                   	nop
   140002eb0:	56                   	push   rsi
   140002eb1:	53                   	push   rbx
   140002eb2:	48 83 ec 38          	sub    rsp,0x38
   140002eb6:	48 89 cb             	mov    rbx,rcx
   140002eb9:	48 8d 44 24 58       	lea    rax,[rsp+0x58]
   140002ebe:	b9 02 00 00 00       	mov    ecx,0x2
   140002ec3:	4c 89 44 24 60       	mov    QWORD PTR [rsp+0x60],r8
   140002ec8:	4c 89 4c 24 68       	mov    QWORD PTR [rsp+0x68],r9
   140002ecd:	48 89 54 24 58       	mov    QWORD PTR [rsp+0x58],rdx
   140002ed2:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   140002ed7:	e8 24 11 00 00       	call   0x140004000
   140002edc:	48 8d 15 dd 35 00 00 	lea    rdx,[rip+0x35dd]        # 0x1400064c0
   140002ee3:	48 89 c1             	mov    rcx,rax
   140002ee6:	e8 f5 0f 00 00       	call   0x140003ee0
   140002eeb:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   140002ef0:	b9 02 00 00 00       	mov    ecx,0x2
   140002ef5:	e8 06 11 00 00       	call   0x140004000
   140002efa:	48 89 da             	mov    rdx,rbx
   140002efd:	49 89 f0             	mov    r8,rsi
   140002f00:	48 89 c1             	mov    rcx,rax
   140002f03:	e8 98 0f 00 00       	call   0x140003ea0
   140002f08:	e8 8b 11 00 00       	call   0x140004098
   140002f0d:	90                   	nop
   140002f0e:	66 90                	xchg   ax,ax
   140002f10:	57                   	push   rdi
   140002f11:	56                   	push   rsi
   140002f12:	53                   	push   rbx
   140002f13:	48 83 ec 50          	sub    rsp,0x50
   140002f17:	48 63 35 36 66 00 00 	movsxd rsi,DWORD PTR [rip+0x6636]        # 0x140009554
   140002f1e:	48 89 cb             	mov    rbx,rcx
   140002f21:	85 f6                	test   esi,esi
   140002f23:	0f 8e 17 01 00 00    	jle    0x140003040
   140002f29:	48 8b 05 28 66 00 00 	mov    rax,QWORD PTR [rip+0x6628]        # 0x140009558
   140002f30:	45 31 c9             	xor    r9d,r9d
   140002f33:	48 83 c0 18          	add    rax,0x18
   140002f37:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140002f3e:	00 00 
   140002f40:	4c 8b 00             	mov    r8,QWORD PTR [rax]
   140002f43:	4c 39 c3             	cmp    rbx,r8
   140002f46:	72 13                	jb     0x140002f5b
   140002f48:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
   140002f4c:	8b 52 08             	mov    edx,DWORD PTR [rdx+0x8]
   140002f4f:	49 01 d0             	add    r8,rdx
   140002f52:	4c 39 c3             	cmp    rbx,r8
   140002f55:	0f 82 8a 00 00 00    	jb     0x140002fe5
   140002f5b:	41 83 c1 01          	add    r9d,0x1
   140002f5f:	48 83 c0 28          	add    rax,0x28
   140002f63:	41 39 f1             	cmp    r9d,esi
   140002f66:	75 d8                	jne    0x140002f40
   140002f68:	48 89 d9             	mov    rcx,rbx
   140002f6b:	e8 20 0c 00 00       	call   0x140003b90
   140002f70:	48 89 c7             	mov    rdi,rax
   140002f73:	48 85 c0             	test   rax,rax
   140002f76:	0f 84 e6 00 00 00    	je     0x140003062
   140002f7c:	48 8b 05 d5 65 00 00 	mov    rax,QWORD PTR [rip+0x65d5]        # 0x140009558
   140002f83:	48 8d 1c b6          	lea    rbx,[rsi+rsi*4]
   140002f87:	48 c1 e3 03          	shl    rbx,0x3
   140002f8b:	48 01 d8             	add    rax,rbx
   140002f8e:	48 89 78 20          	mov    QWORD PTR [rax+0x20],rdi
   140002f92:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140002f98:	e8 33 0d 00 00       	call   0x140003cd0
   140002f9d:	8b 57 0c             	mov    edx,DWORD PTR [rdi+0xc]
   140002fa0:	41 b8 30 00 00 00    	mov    r8d,0x30
   140002fa6:	48 8d 0c 10          	lea    rcx,[rax+rdx*1]
   140002faa:	48 8b 05 a7 65 00 00 	mov    rax,QWORD PTR [rip+0x65a7]        # 0x140009558
   140002fb1:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   140002fb6:	48 89 4c 18 18       	mov    QWORD PTR [rax+rbx*1+0x18],rcx
   140002fbb:	ff 15 77 73 00 00    	call   QWORD PTR [rip+0x7377]        # 0x14000a338
   140002fc1:	48 85 c0             	test   rax,rax
   140002fc4:	0f 84 7d 00 00 00    	je     0x140003047
   140002fca:	8b 44 24 44          	mov    eax,DWORD PTR [rsp+0x44]
   140002fce:	8d 50 fc             	lea    edx,[rax-0x4]
   140002fd1:	83 e2 fb             	and    edx,0xfffffffb
   140002fd4:	74 08                	je     0x140002fde
   140002fd6:	8d 50 c0             	lea    edx,[rax-0x40]
   140002fd9:	83 e2 bf             	and    edx,0xffffffbf
   140002fdc:	75 12                	jne    0x140002ff0
   140002fde:	83 05 6f 65 00 00 01 	add    DWORD PTR [rip+0x656f],0x1        # 0x140009554
   140002fe5:	48 83 c4 50          	add    rsp,0x50
   140002fe9:	5b                   	pop    rbx
   140002fea:	5e                   	pop    rsi
   140002feb:	5f                   	pop    rdi
   140002fec:	c3                   	ret
   140002fed:	0f 1f 00             	nop    DWORD PTR [rax]
   140002ff0:	83 f8 02             	cmp    eax,0x2
   140002ff3:	48 8b 4c 24 20       	mov    rcx,QWORD PTR [rsp+0x20]
   140002ff8:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
   140002ffd:	41 b8 40 00 00 00    	mov    r8d,0x40
   140003003:	b8 04 00 00 00       	mov    eax,0x4
   140003008:	44 0f 44 c0          	cmove  r8d,eax
   14000300c:	48 03 1d 45 65 00 00 	add    rbx,QWORD PTR [rip+0x6545]        # 0x140009558
   140003013:	48 89 4b 08          	mov    QWORD PTR [rbx+0x8],rcx
   140003017:	49 89 d9             	mov    r9,rbx
   14000301a:	48 89 53 10          	mov    QWORD PTR [rbx+0x10],rdx
   14000301e:	ff 15 0c 73 00 00    	call   QWORD PTR [rip+0x730c]        # 0x14000a330
   140003024:	85 c0                	test   eax,eax
   140003026:	75 b6                	jne    0x140002fde
   140003028:	ff 15 b2 72 00 00    	call   QWORD PTR [rip+0x72b2]        # 0x14000a2e0
   14000302e:	48 8d 0d 03 35 00 00 	lea    rcx,[rip+0x3503]        # 0x140006538
   140003035:	89 c2                	mov    edx,eax
   140003037:	e8 74 fe ff ff       	call   0x140002eb0
   14000303c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003040:	31 f6                	xor    esi,esi
   140003042:	e9 21 ff ff ff       	jmp    0x140002f68
   140003047:	48 8b 05 0a 65 00 00 	mov    rax,QWORD PTR [rip+0x650a]        # 0x140009558
   14000304e:	8b 57 08             	mov    edx,DWORD PTR [rdi+0x8]
   140003051:	48 8d 0d a8 34 00 00 	lea    rcx,[rip+0x34a8]        # 0x140006500
   140003058:	4c 8b 44 18 18       	mov    r8,QWORD PTR [rax+rbx*1+0x18]
   14000305d:	e8 4e fe ff ff       	call   0x140002eb0
   140003062:	48 89 da             	mov    rdx,rbx
   140003065:	48 8d 0d 74 34 00 00 	lea    rcx,[rip+0x3474]        # 0x1400064e0
   14000306c:	e8 3f fe ff ff       	call   0x140002eb0
   140003071:	90                   	nop
   140003072:	0f 1f 00             	nop    DWORD PTR [rax]
   140003075:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000307c:	00 00 00 00 
   140003080:	55                   	push   rbp
   140003081:	41 57                	push   r15
   140003083:	41 56                	push   r14
   140003085:	41 55                	push   r13
   140003087:	41 54                	push   r12
   140003089:	57                   	push   rdi
   14000308a:	56                   	push   rsi
   14000308b:	53                   	push   rbx
   14000308c:	48 83 ec 48          	sub    rsp,0x48
   140003090:	48 8d 6c 24 40       	lea    rbp,[rsp+0x40]
   140003095:	8b 35 b5 64 00 00    	mov    esi,DWORD PTR [rip+0x64b5]        # 0x140009550
   14000309b:	85 f6                	test   esi,esi
   14000309d:	74 11                	je     0x1400030b0
   14000309f:	48 8d 65 08          	lea    rsp,[rbp+0x8]
   1400030a3:	5b                   	pop    rbx
   1400030a4:	5e                   	pop    rsi
   1400030a5:	5f                   	pop    rdi
   1400030a6:	41 5c                	pop    r12
   1400030a8:	41 5d                	pop    r13
   1400030aa:	41 5e                	pop    r14
   1400030ac:	41 5f                	pop    r15
   1400030ae:	5d                   	pop    rbp
   1400030af:	c3                   	ret
   1400030b0:	c7 05 96 64 00 00 01 	mov    DWORD PTR [rip+0x6496],0x1        # 0x140009550
   1400030b7:	00 00 00 
   1400030ba:	e8 51 0b 00 00       	call   0x140003c10
   1400030bf:	48 98                	cdqe
   1400030c1:	48 8d 04 80          	lea    rax,[rax+rax*4]
   1400030c5:	48 8d 04 c5 0f 00 00 	lea    rax,[rax*8+0xf]
   1400030cc:	00 
   1400030cd:	48 83 e0 f0          	and    rax,0xfffffffffffffff0
   1400030d1:	e8 8a 0d 00 00       	call   0x140003e60
   1400030d6:	48 8b 3d f3 35 00 00 	mov    rdi,QWORD PTR [rip+0x35f3]        # 0x1400066d0
   1400030dd:	48 8b 1d fc 35 00 00 	mov    rbx,QWORD PTR [rip+0x35fc]        # 0x1400066e0
   1400030e4:	48 29 c4             	sub    rsp,rax
   1400030e7:	c7 05 63 64 00 00 00 	mov    DWORD PTR [rip+0x6463],0x0        # 0x140009554
   1400030ee:	00 00 00 
   1400030f1:	48 8d 44 24 30       	lea    rax,[rsp+0x30]
   1400030f6:	48 89 05 5b 64 00 00 	mov    QWORD PTR [rip+0x645b],rax        # 0x140009558
   1400030fd:	48 89 f8             	mov    rax,rdi
   140003100:	48 29 d8             	sub    rax,rbx
   140003103:	48 83 f8 07          	cmp    rax,0x7
   140003107:	7e 96                	jle    0x14000309f
   140003109:	48 83 f8 0b          	cmp    rax,0xb
   14000310d:	0f 8f 85 01 00 00    	jg     0x140003298
   140003113:	8b 13                	mov    edx,DWORD PTR [rbx]
   140003115:	85 d2                	test   edx,edx
   140003117:	0f 85 90 01 00 00    	jne    0x1400032ad
   14000311d:	8b 43 04             	mov    eax,DWORD PTR [rbx+0x4]
   140003120:	85 c0                	test   eax,eax
   140003122:	0f 85 85 01 00 00    	jne    0x1400032ad
   140003128:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   14000312b:	83 fa 01             	cmp    edx,0x1
   14000312e:	0f 85 cf 02 00 00    	jne    0x140003403
   140003134:	48 83 c3 0c          	add    rbx,0xc
   140003138:	4c 8b 35 81 35 00 00 	mov    r14,QWORD PTR [rip+0x3581]        # 0x1400066c0
   14000313f:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140003143:	48 39 fb             	cmp    rbx,rdi
   140003146:	72 7c                	jb     0x1400031c4
   140003148:	e9 52 ff ff ff       	jmp    0x14000309f
   14000314d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003150:	83 fa 08             	cmp    edx,0x8
   140003153:	0f 84 1f 02 00 00    	je     0x140003378
   140003159:	83 fa 10             	cmp    edx,0x10
   14000315c:	0f 85 79 02 00 00    	jne    0x1400033db
   140003162:	41 0f b7 07          	movzx  eax,WORD PTR [r15]
   140003166:	66 85 c0             	test   ax,ax
   140003169:	79 06                	jns    0x140003171
   14000316b:	48 0d 00 00 ff ff    	or     rax,0xffffffffffff0000
   140003171:	4c 29 c0             	sub    rax,r8
   140003174:	4c 01 c8             	add    rax,r9
   140003177:	81 e1 c0 00 00 00    	and    ecx,0xc0
   14000317d:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140003181:	75 18                	jne    0x14000319b
   140003183:	48 3d ff ff 00 00    	cmp    rax,0xffff
   140003189:	0f 8f 60 02 00 00    	jg     0x1400033ef
   14000318f:	48 3d 00 80 ff ff    	cmp    rax,0xffffffffffff8000
   140003195:	0f 8c 54 02 00 00    	jl     0x1400033ef
   14000319b:	4c 89 f9             	mov    rcx,r15
   14000319e:	4d 89 e5             	mov    r13,r12
   1400031a1:	e8 6a fd ff ff       	call   0x140002f10
   1400031a6:	41 b8 02 00 00 00    	mov    r8d,0x2
   1400031ac:	4c 89 e2             	mov    rdx,r12
   1400031af:	4c 89 f9             	mov    rcx,r15
   1400031b2:	e8 f9 0e 00 00       	call   0x1400040b0
   1400031b7:	48 83 c3 0c          	add    rbx,0xc
   1400031bb:	48 39 fb             	cmp    rbx,rdi
   1400031be:	0f 83 7c 00 00 00    	jae    0x140003240
   1400031c4:	44 8b 03             	mov    r8d,DWORD PTR [rbx]
   1400031c7:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   1400031ca:	44 8b 7b 04          	mov    r15d,DWORD PTR [rbx+0x4]
   1400031ce:	4d 01 f0             	add    r8,r14
   1400031d1:	0f b6 d1             	movzx  edx,cl
   1400031d4:	4d 8b 08             	mov    r9,QWORD PTR [r8]
   1400031d7:	4d 01 f7             	add    r15,r14
   1400031da:	83 fa 20             	cmp    edx,0x20
   1400031dd:	0f 84 2d 01 00 00    	je     0x140003310
   1400031e3:	0f 86 67 ff ff ff    	jbe    0x140003150
   1400031e9:	83 fa 40             	cmp    edx,0x40
   1400031ec:	0f 85 e9 01 00 00    	jne    0x1400033db
   1400031f2:	49 8b 07             	mov    rax,QWORD PTR [r15]
   1400031f5:	4c 29 c0             	sub    rax,r8
   1400031f8:	4c 01 c8             	add    rax,r9
   1400031fb:	81 e1 c0 00 00 00    	and    ecx,0xc0
   140003201:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140003205:	75 09                	jne    0x140003210
   140003207:	48 85 c0             	test   rax,rax
   14000320a:	0f 89 df 01 00 00    	jns    0x1400033ef
   140003210:	4c 89 f9             	mov    rcx,r15
   140003213:	48 83 c3 0c          	add    rbx,0xc
   140003217:	4d 89 e5             	mov    r13,r12
   14000321a:	e8 f1 fc ff ff       	call   0x140002f10
   14000321f:	41 b8 08 00 00 00    	mov    r8d,0x8
   140003225:	4c 89 e2             	mov    rdx,r12
   140003228:	4c 89 f9             	mov    rcx,r15
   14000322b:	e8 80 0e 00 00       	call   0x1400040b0
   140003230:	48 39 fb             	cmp    rbx,rdi
   140003233:	72 8f                	jb     0x1400031c4
   140003235:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000323c:	00 00 00 00 
   140003240:	8b 05 0e 63 00 00    	mov    eax,DWORD PTR [rip+0x630e]        # 0x140009554
   140003246:	85 c0                	test   eax,eax
   140003248:	0f 8e 51 fe ff ff    	jle    0x14000309f
   14000324e:	48 8b 3d db 70 00 00 	mov    rdi,QWORD PTR [rip+0x70db]        # 0x14000a330
   140003255:	31 db                	xor    ebx,ebx
   140003257:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000325e:	00 00 
   140003260:	48 8b 05 f1 62 00 00 	mov    rax,QWORD PTR [rip+0x62f1]        # 0x140009558
   140003267:	48 01 d8             	add    rax,rbx
   14000326a:	44 8b 00             	mov    r8d,DWORD PTR [rax]
   14000326d:	45 85 c0             	test   r8d,r8d
   140003270:	74 0d                	je     0x14000327f
   140003272:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
   140003276:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   14000327a:	4d 89 e9             	mov    r9,r13
   14000327d:	ff d7                	call   rdi
   14000327f:	83 c6 01             	add    esi,0x1
   140003282:	48 83 c3 28          	add    rbx,0x28
   140003286:	3b 35 c8 62 00 00    	cmp    esi,DWORD PTR [rip+0x62c8]        # 0x140009554
   14000328c:	7c d2                	jl     0x140003260
   14000328e:	e9 0c fe ff ff       	jmp    0x14000309f
   140003293:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003298:	44 8b 0b             	mov    r9d,DWORD PTR [rbx]
   14000329b:	45 85 c9             	test   r9d,r9d
   14000329e:	75 0d                	jne    0x1400032ad
   1400032a0:	44 8b 43 04          	mov    r8d,DWORD PTR [rbx+0x4]
   1400032a4:	45 85 c0             	test   r8d,r8d
   1400032a7:	0f 84 1a 01 00 00    	je     0x1400033c7
   1400032ad:	48 39 fb             	cmp    rbx,rdi
   1400032b0:	0f 83 e9 fd ff ff    	jae    0x14000309f
   1400032b6:	4c 8b 35 03 34 00 00 	mov    r14,QWORD PTR [rip+0x3403]        # 0x1400066c0
   1400032bd:	4c 8d 6d f8          	lea    r13,[rbp-0x8]
   1400032c1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400032c5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400032cc:	00 00 00 00 
   1400032d0:	44 8b 63 04          	mov    r12d,DWORD PTR [rbx+0x4]
   1400032d4:	8b 03                	mov    eax,DWORD PTR [rbx]
   1400032d6:	48 83 c3 08          	add    rbx,0x8
   1400032da:	43 03 04 26          	add    eax,DWORD PTR [r14+r12*1]
   1400032de:	4b 8d 0c 34          	lea    rcx,[r12+r14*1]
   1400032e2:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
   1400032e5:	e8 26 fc ff ff       	call   0x140002f10
   1400032ea:	41 b8 04 00 00 00    	mov    r8d,0x4
   1400032f0:	4c 89 ea             	mov    rdx,r13
   1400032f3:	4b 8d 0c 34          	lea    rcx,[r12+r14*1]
   1400032f7:	e8 b4 0d 00 00       	call   0x1400040b0
   1400032fc:	48 39 fb             	cmp    rbx,rdi
   1400032ff:	72 cf                	jb     0x1400032d0
   140003301:	e9 3a ff ff ff       	jmp    0x140003240
   140003306:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000330d:	00 00 00 
   140003310:	41 8b 07             	mov    eax,DWORD PTR [r15]
   140003313:	85 c0                	test   eax,eax
   140003315:	79 0d                	jns    0x140003324
   140003317:	49 bb 00 00 00 00 ff 	movabs r11,0xffffffff00000000
   14000331e:	ff ff ff 
   140003321:	4c 09 d8             	or     rax,r11
   140003324:	4c 29 c0             	sub    rax,r8
   140003327:	4c 01 c8             	add    rax,r9
   14000332a:	81 e1 c0 00 00 00    	and    ecx,0xc0
   140003330:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140003334:	75 1a                	jne    0x140003350
   140003336:	b9 ff ff ff ff       	mov    ecx,0xffffffff
   14000333b:	48 39 c8             	cmp    rax,rcx
   14000333e:	0f 8f ab 00 00 00    	jg     0x1400033ef
   140003344:	48 3d 00 00 00 80    	cmp    rax,0xffffffff80000000
   14000334a:	0f 8c 9f 00 00 00    	jl     0x1400033ef
   140003350:	4c 89 f9             	mov    rcx,r15
   140003353:	4d 89 e5             	mov    r13,r12
   140003356:	e8 b5 fb ff ff       	call   0x140002f10
   14000335b:	41 b8 04 00 00 00    	mov    r8d,0x4
   140003361:	4c 89 e2             	mov    rdx,r12
   140003364:	4c 89 f9             	mov    rcx,r15
   140003367:	e8 44 0d 00 00       	call   0x1400040b0
   14000336c:	e9 46 fe ff ff       	jmp    0x1400031b7
   140003371:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003378:	41 0f b6 07          	movzx  eax,BYTE PTR [r15]
   14000337c:	84 c0                	test   al,al
   14000337e:	79 06                	jns    0x140003386
   140003380:	48 0d 00 ff ff ff    	or     rax,0xffffffffffffff00
   140003386:	4c 29 c0             	sub    rax,r8
   140003389:	4c 01 c8             	add    rax,r9
   14000338c:	81 e1 c0 00 00 00    	and    ecx,0xc0
   140003392:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140003396:	75 0e                	jne    0x1400033a6
   140003398:	48 3d ff 00 00 00    	cmp    rax,0xff
   14000339e:	7f 4f                	jg     0x1400033ef
   1400033a0:	48 83 f8 80          	cmp    rax,0xffffffffffffff80
   1400033a4:	7c 49                	jl     0x1400033ef
   1400033a6:	4c 89 f9             	mov    rcx,r15
   1400033a9:	4d 89 e5             	mov    r13,r12
   1400033ac:	e8 5f fb ff ff       	call   0x140002f10
   1400033b1:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400033b7:	4c 89 e2             	mov    rdx,r12
   1400033ba:	4c 89 f9             	mov    rcx,r15
   1400033bd:	e8 ee 0c 00 00       	call   0x1400040b0
   1400033c2:	e9 f0 fd ff ff       	jmp    0x1400031b7
   1400033c7:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   1400033ca:	85 c9                	test   ecx,ecx
   1400033cc:	0f 85 56 fd ff ff    	jne    0x140003128
   1400033d2:	48 83 c3 0c          	add    rbx,0xc
   1400033d6:	e9 38 fd ff ff       	jmp    0x140003113
   1400033db:	48 8d 0d b6 31 00 00 	lea    rcx,[rip+0x31b6]        # 0x140006598
   1400033e2:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   1400033e9:	00 
   1400033ea:	e8 c1 fa ff ff       	call   0x140002eb0
   1400033ef:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   1400033f4:	4d 89 f8             	mov    r8,r15
   1400033f7:	48 8d 0d ca 31 00 00 	lea    rcx,[rip+0x31ca]        # 0x1400065c8
   1400033fe:	e8 ad fa ff ff       	call   0x140002eb0
   140003403:	48 8d 0d 56 31 00 00 	lea    rcx,[rip+0x3156]        # 0x140006560
   14000340a:	e8 a1 fa ff ff       	call   0x140002eb0
   14000340f:	90                   	nop
   140003410:	48 83 ec 58          	sub    rsp,0x58
   140003414:	48 8b 05 45 61 00 00 	mov    rax,QWORD PTR [rip+0x6145]        # 0x140009560
   14000341b:	48 85 c0             	test   rax,rax
   14000341e:	74 29                	je     0x140003449
   140003420:	f2 0f 10 84 24 80 00 	movsd  xmm0,QWORD PTR [rsp+0x80]
   140003427:	00 00 
   140003429:	66 0f 14 d3          	unpcklpd xmm2,xmm3
   14000342d:	89 4c 24 20          	mov    DWORD PTR [rsp+0x20],ecx
   140003431:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   140003436:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   14000343b:	0f 11 54 24 30       	movups XMMWORD PTR [rsp+0x30],xmm2
   140003440:	f2 0f 11 44 24 40    	movsd  QWORD PTR [rsp+0x40],xmm0
   140003446:	ff d0                	call   rax
   140003448:	90                   	nop
   140003449:	48 83 c4 58          	add    rsp,0x58
   14000344d:	c3                   	ret
   14000344e:	66 90                	xchg   ax,ax
   140003450:	48 89 0d 09 61 00 00 	mov    QWORD PTR [rip+0x6109],rcx        # 0x140009560
   140003457:	e9 64 0c 00 00       	jmp    0x1400040c0
   14000345c:	90                   	nop
   14000345d:	90                   	nop
   14000345e:	90                   	nop
   14000345f:	90                   	nop
   140003460:	48 83 ec 28          	sub    rsp,0x28
   140003464:	f6 41 04 02          	test   BYTE PTR [rcx+0x4],0x2
   140003468:	0f 85 22 01 00 00    	jne    0x140003590
   14000346e:	48 b8 ff ff ff 20 01 	movabs rax,0x120ffffff
   140003475:	00 00 00 
   140003478:	48 23 01             	and    rax,QWORD PTR [rcx]
   14000347b:	48 3d 43 43 47 20    	cmp    rax,0x20474343
   140003481:	74 7d                	je     0x140003500
   140003483:	8b 01                	mov    eax,DWORD PTR [rcx]
   140003485:	3d 96 00 00 c0       	cmp    eax,0xc0000096
   14000348a:	0f 87 00 01 00 00    	ja     0x140003590
   140003490:	3d 8b 00 00 c0       	cmp    eax,0xc000008b
   140003495:	76 21                	jbe    0x1400034b8
   140003497:	05 73 ff ff 3f       	add    eax,0x3fffff73
   14000349c:	83 f8 09             	cmp    eax,0x9
   14000349f:	77 5f                	ja     0x140003500
   1400034a1:	48 8d 15 78 31 00 00 	lea    rdx,[rip+0x3178]        # 0x140006620
   1400034a8:	48 63 04 82          	movsxd rax,DWORD PTR [rdx+rax*4]
   1400034ac:	48 01 d0             	add    rax,rdx
   1400034af:	ff e0                	jmp    rax
   1400034b1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400034b8:	3d 05 00 00 c0       	cmp    eax,0xc0000005
   1400034bd:	74 79                	je     0x140003538
   1400034bf:	0f 86 db 00 00 00    	jbe    0x1400035a0
   1400034c5:	3d 08 00 00 c0       	cmp    eax,0xc0000008
   1400034ca:	74 34                	je     0x140003500
   1400034cc:	3d 1d 00 00 c0       	cmp    eax,0xc000001d
   1400034d1:	0f 85 b9 00 00 00    	jne    0x140003590
   1400034d7:	31 d2                	xor    edx,edx
   1400034d9:	b9 04 00 00 00       	mov    ecx,0x4
   1400034de:	e8 c5 0b 00 00       	call   0x1400040a8
   1400034e3:	48 83 f8 01          	cmp    rax,0x1
   1400034e7:	0f 84 db 00 00 00    	je     0x1400035c8
   1400034ed:	48 85 c0             	test   rax,rax
   1400034f0:	0f 84 9a 00 00 00    	je     0x140003590
   1400034f6:	b9 04 00 00 00       	mov    ecx,0x4
   1400034fb:	ff d0                	call   rax
   1400034fd:	0f 1f 00             	nop    DWORD PTR [rax]
   140003500:	31 c0                	xor    eax,eax
   140003502:	48 83 c4 28          	add    rsp,0x28
   140003506:	c3                   	ret
   140003507:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000350e:	00 00 
   140003510:	31 d2                	xor    edx,edx
   140003512:	b9 08 00 00 00       	mov    ecx,0x8
   140003517:	e8 8c 0b 00 00       	call   0x1400040a8
   14000351c:	48 83 f8 01          	cmp    rax,0x1
   140003520:	0f 84 ba 00 00 00    	je     0x1400035e0
   140003526:	48 85 c0             	test   rax,rax
   140003529:	74 65                	je     0x140003590
   14000352b:	b9 08 00 00 00       	mov    ecx,0x8
   140003530:	ff d0                	call   rax
   140003532:	eb cc                	jmp    0x140003500
   140003534:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003538:	31 d2                	xor    edx,edx
   14000353a:	b9 0b 00 00 00       	mov    ecx,0xb
   14000353f:	e8 64 0b 00 00       	call   0x1400040a8
   140003544:	48 83 f8 01          	cmp    rax,0x1
   140003548:	74 66                	je     0x1400035b0
   14000354a:	48 85 c0             	test   rax,rax
   14000354d:	74 41                	je     0x140003590
   14000354f:	b9 0b 00 00 00       	mov    ecx,0xb
   140003554:	ff d0                	call   rax
   140003556:	eb a8                	jmp    0x140003500
   140003558:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000355f:	00 
   140003560:	31 d2                	xor    edx,edx
   140003562:	b9 08 00 00 00       	mov    ecx,0x8
   140003567:	e8 3c 0b 00 00       	call   0x1400040a8
   14000356c:	48 83 f8 01          	cmp    rax,0x1
   140003570:	75 b4                	jne    0x140003526
   140003572:	ba 01 00 00 00       	mov    edx,0x1
   140003577:	b9 08 00 00 00       	mov    ecx,0x8
   14000357c:	e8 27 0b 00 00       	call   0x1400040a8
   140003581:	e9 7a ff ff ff       	jmp    0x140003500
   140003586:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000358d:	00 00 00 
   140003590:	b8 01 00 00 00       	mov    eax,0x1
   140003595:	e9 68 ff ff ff       	jmp    0x140003502
   14000359a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400035a0:	3d 02 00 00 80       	cmp    eax,0x80000002
   1400035a5:	0f 95 c0             	setne  al
   1400035a8:	0f b6 c0             	movzx  eax,al
   1400035ab:	e9 52 ff ff ff       	jmp    0x140003502
   1400035b0:	ba 01 00 00 00       	mov    edx,0x1
   1400035b5:	b9 0b 00 00 00       	mov    ecx,0xb
   1400035ba:	e8 e9 0a 00 00       	call   0x1400040a8
   1400035bf:	e9 3c ff ff ff       	jmp    0x140003500
   1400035c4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400035c8:	ba 01 00 00 00       	mov    edx,0x1
   1400035cd:	b9 04 00 00 00       	mov    ecx,0x4
   1400035d2:	e8 d1 0a 00 00       	call   0x1400040a8
   1400035d7:	e9 24 ff ff ff       	jmp    0x140003500
   1400035dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400035e0:	ba 01 00 00 00       	mov    edx,0x1
   1400035e5:	b9 08 00 00 00       	mov    ecx,0x8
   1400035ea:	e8 b9 0a 00 00       	call   0x1400040a8
   1400035ef:	e8 6c 04 00 00       	call   0x140003a60
   1400035f4:	e9 07 ff ff ff       	jmp    0x140003500
   1400035f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003600:	53                   	push   rbx
   140003601:	48 83 ec 20          	sub    rsp,0x20
   140003605:	48 8b 11             	mov    rdx,QWORD PTR [rcx]
   140003608:	8b 02                	mov    eax,DWORD PTR [rdx]
   14000360a:	48 89 cb             	mov    rbx,rcx
   14000360d:	89 c1                	mov    ecx,eax
   14000360f:	81 e1 ff ff ff 20    	and    ecx,0x20ffffff
   140003615:	81 f9 43 43 47 20    	cmp    ecx,0x20474343
   14000361b:	0f 84 bf 00 00 00    	je     0x1400036e0
   140003621:	3d 96 00 00 c0       	cmp    eax,0xc0000096
   140003626:	77 47                	ja     0x14000366f
   140003628:	3d 8b 00 00 c0       	cmp    eax,0xc000008b
   14000362d:	76 61                	jbe    0x140003690
   14000362f:	05 73 ff ff 3f       	add    eax,0x3fffff73
   140003634:	83 f8 09             	cmp    eax,0x9
   140003637:	0f 87 94 00 00 00    	ja     0x1400036d1
   14000363d:	48 8d 15 04 30 00 00 	lea    rdx,[rip+0x3004]        # 0x140006648
   140003644:	48 63 04 82          	movsxd rax,DWORD PTR [rdx+rax*4]
   140003648:	48 01 d0             	add    rax,rdx
   14000364b:	ff e0                	jmp    rax
   14000364d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003650:	31 d2                	xor    edx,edx
   140003652:	b9 08 00 00 00       	mov    ecx,0x8
   140003657:	e8 4c 0a 00 00       	call   0x1400040a8
   14000365c:	48 83 f8 01          	cmp    rax,0x1
   140003660:	0f 84 3e 01 00 00    	je     0x1400037a4
   140003666:	48 85 c0             	test   rax,rax
   140003669:	0f 85 01 01 00 00    	jne    0x140003770
   14000366f:	48 8b 05 0a 5f 00 00 	mov    rax,QWORD PTR [rip+0x5f0a]        # 0x140009580
   140003676:	48 85 c0             	test   rax,rax
   140003679:	74 75                	je     0x1400036f0
   14000367b:	48 89 d9             	mov    rcx,rbx
   14000367e:	48 83 c4 20          	add    rsp,0x20
   140003682:	5b                   	pop    rbx
   140003683:	48 ff e0             	rex.W jmp rax
   140003686:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000368d:	00 00 00 
   140003690:	3d 05 00 00 c0       	cmp    eax,0xc0000005
   140003695:	0f 84 a5 00 00 00    	je     0x140003740
   14000369b:	0f 86 8f 00 00 00    	jbe    0x140003730
   1400036a1:	3d 08 00 00 c0       	cmp    eax,0xc0000008
   1400036a6:	74 29                	je     0x1400036d1
   1400036a8:	3d 1d 00 00 c0       	cmp    eax,0xc000001d
   1400036ad:	75 c0                	jne    0x14000366f
   1400036af:	31 d2                	xor    edx,edx
   1400036b1:	b9 04 00 00 00       	mov    ecx,0x4
   1400036b6:	e8 ed 09 00 00       	call   0x1400040a8
   1400036bb:	48 83 f8 01          	cmp    rax,0x1
   1400036bf:	0f 84 cb 00 00 00    	je     0x140003790
   1400036c5:	48 85 c0             	test   rax,rax
   1400036c8:	74 a5                	je     0x14000366f
   1400036ca:	b9 04 00 00 00       	mov    ecx,0x4
   1400036cf:	ff d0                	call   rax
   1400036d1:	b8 ff ff ff ff       	mov    eax,0xffffffff
   1400036d6:	48 83 c4 20          	add    rsp,0x20
   1400036da:	5b                   	pop    rbx
   1400036db:	c3                   	ret
   1400036dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400036e0:	f6 42 04 01          	test   BYTE PTR [rdx+0x4],0x1
   1400036e4:	0f 85 37 ff ff ff    	jne    0x140003621
   1400036ea:	eb e5                	jmp    0x1400036d1
   1400036ec:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400036f0:	31 c0                	xor    eax,eax
   1400036f2:	48 83 c4 20          	add    rsp,0x20
   1400036f6:	5b                   	pop    rbx
   1400036f7:	c3                   	ret
   1400036f8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400036ff:	00 
   140003700:	31 d2                	xor    edx,edx
   140003702:	b9 08 00 00 00       	mov    ecx,0x8
   140003707:	e8 9c 09 00 00       	call   0x1400040a8
   14000370c:	48 83 f8 01          	cmp    rax,0x1
   140003710:	0f 85 50 ff ff ff    	jne    0x140003666
   140003716:	ba 01 00 00 00       	mov    edx,0x1
   14000371b:	b9 08 00 00 00       	mov    ecx,0x8
   140003720:	e8 83 09 00 00       	call   0x1400040a8
   140003725:	eb aa                	jmp    0x1400036d1
   140003727:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000372e:	00 00 
   140003730:	3d 02 00 00 80       	cmp    eax,0x80000002
   140003735:	0f 85 34 ff ff ff    	jne    0x14000366f
   14000373b:	eb 94                	jmp    0x1400036d1
   14000373d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003740:	31 d2                	xor    edx,edx
   140003742:	b9 0b 00 00 00       	mov    ecx,0xb
   140003747:	e8 5c 09 00 00       	call   0x1400040a8
   14000374c:	48 83 f8 01          	cmp    rax,0x1
   140003750:	74 2a                	je     0x14000377c
   140003752:	48 85 c0             	test   rax,rax
   140003755:	0f 84 14 ff ff ff    	je     0x14000366f
   14000375b:	b9 0b 00 00 00       	mov    ecx,0xb
   140003760:	ff d0                	call   rax
   140003762:	e9 6a ff ff ff       	jmp    0x1400036d1
   140003767:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000376e:	00 00 
   140003770:	b9 08 00 00 00       	mov    ecx,0x8
   140003775:	ff d0                	call   rax
   140003777:	e9 55 ff ff ff       	jmp    0x1400036d1
   14000377c:	ba 01 00 00 00       	mov    edx,0x1
   140003781:	b9 0b 00 00 00       	mov    ecx,0xb
   140003786:	e8 1d 09 00 00       	call   0x1400040a8
   14000378b:	e9 41 ff ff ff       	jmp    0x1400036d1
   140003790:	ba 01 00 00 00       	mov    edx,0x1
   140003795:	b9 04 00 00 00       	mov    ecx,0x4
   14000379a:	e8 09 09 00 00       	call   0x1400040a8
   14000379f:	e9 2d ff ff ff       	jmp    0x1400036d1
   1400037a4:	ba 01 00 00 00       	mov    edx,0x1
   1400037a9:	b9 08 00 00 00       	mov    ecx,0x8
   1400037ae:	e8 f5 08 00 00       	call   0x1400040a8
   1400037b3:	e8 a8 02 00 00       	call   0x140003a60
   1400037b8:	e9 14 ff ff ff       	jmp    0x1400036d1
   1400037bd:	90                   	nop
   1400037be:	90                   	nop
   1400037bf:	90                   	nop
   1400037c0:	55                   	push   rbp
   1400037c1:	57                   	push   rdi
   1400037c2:	56                   	push   rsi
   1400037c3:	53                   	push   rbx
   1400037c4:	48 83 ec 28          	sub    rsp,0x28
   1400037c8:	48 8d 0d f1 5d 00 00 	lea    rcx,[rip+0x5df1]        # 0x1400095c0
   1400037cf:	ff 15 f3 6a 00 00    	call   QWORD PTR [rip+0x6af3]        # 0x14000a2c8
   1400037d5:	48 8b 1d c4 5d 00 00 	mov    rbx,QWORD PTR [rip+0x5dc4]        # 0x1400095a0
   1400037dc:	48 85 db             	test   rbx,rbx
   1400037df:	74 33                	je     0x140003814
   1400037e1:	48 8b 2d 40 6b 00 00 	mov    rbp,QWORD PTR [rip+0x6b40]        # 0x14000a328
   1400037e8:	48 8b 3d f1 6a 00 00 	mov    rdi,QWORD PTR [rip+0x6af1]        # 0x14000a2e0
   1400037ef:	90                   	nop
   1400037f0:	8b 0b                	mov    ecx,DWORD PTR [rbx]
   1400037f2:	ff d5                	call   rbp
   1400037f4:	48 89 c6             	mov    rsi,rax
   1400037f7:	ff d7                	call   rdi
   1400037f9:	48 85 f6             	test   rsi,rsi
   1400037fc:	74 0d                	je     0x14000380b
   1400037fe:	85 c0                	test   eax,eax
   140003800:	75 09                	jne    0x14000380b
   140003802:	48 8b 43 08          	mov    rax,QWORD PTR [rbx+0x8]
   140003806:	48 89 f1             	mov    rcx,rsi
   140003809:	ff d0                	call   rax
   14000380b:	48 8b 5b 10          	mov    rbx,QWORD PTR [rbx+0x10]
   14000380f:	48 85 db             	test   rbx,rbx
   140003812:	75 dc                	jne    0x1400037f0
   140003814:	48 8d 0d a5 5d 00 00 	lea    rcx,[rip+0x5da5]        # 0x1400095c0
   14000381b:	48 83 c4 28          	add    rsp,0x28
   14000381f:	5b                   	pop    rbx
   140003820:	5e                   	pop    rsi
   140003821:	5f                   	pop    rdi
   140003822:	5d                   	pop    rbp
   140003823:	48 ff 25 e6 6a 00 00 	rex.W jmp QWORD PTR [rip+0x6ae6]        # 0x14000a310
   14000382a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003830:	48 83 ec 38          	sub    rsp,0x38
   140003834:	8b 05 6e 5d 00 00    	mov    eax,DWORD PTR [rip+0x5d6e]        # 0x1400095a8
   14000383a:	41 89 c9             	mov    r9d,ecx
   14000383d:	85 c0                	test   eax,eax
   14000383f:	75 0f                	jne    0x140003850
   140003841:	31 c0                	xor    eax,eax
   140003843:	48 83 c4 38          	add    rsp,0x38
   140003847:	c3                   	ret
   140003848:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000384f:	00 
   140003850:	48 89 54 24 48       	mov    QWORD PTR [rsp+0x48],rdx
   140003855:	b9 01 00 00 00       	mov    ecx,0x1
   14000385a:	ba 18 00 00 00       	mov    edx,0x18
   14000385f:	44 89 4c 24 40       	mov    DWORD PTR [rsp+0x40],r9d
   140003864:	e8 7f 08 00 00       	call   0x1400040e8
   140003869:	48 85 c0             	test   rax,rax
   14000386c:	74 49                	je     0x1400038b7
   14000386e:	44 8b 4c 24 40       	mov    r9d,DWORD PTR [rsp+0x40]
   140003873:	4c 8b 44 24 48       	mov    r8,QWORD PTR [rsp+0x48]
   140003878:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   14000387d:	48 8d 0d 3c 5d 00 00 	lea    rcx,[rip+0x5d3c]        # 0x1400095c0
   140003884:	44 89 08             	mov    DWORD PTR [rax],r9d
   140003887:	4c 89 40 08          	mov    QWORD PTR [rax+0x8],r8
   14000388b:	ff 15 37 6a 00 00    	call   QWORD PTR [rip+0x6a37]        # 0x14000a2c8
   140003891:	48 8b 15 08 5d 00 00 	mov    rdx,QWORD PTR [rip+0x5d08]        # 0x1400095a0
   140003898:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   14000389d:	48 8d 0d 1c 5d 00 00 	lea    rcx,[rip+0x5d1c]        # 0x1400095c0
   1400038a4:	48 89 50 10          	mov    QWORD PTR [rax+0x10],rdx
   1400038a8:	48 89 05 f1 5c 00 00 	mov    QWORD PTR [rip+0x5cf1],rax        # 0x1400095a0
   1400038af:	ff 15 5b 6a 00 00    	call   QWORD PTR [rip+0x6a5b]        # 0x14000a310
   1400038b5:	eb 8a                	jmp    0x140003841
   1400038b7:	b8 ff ff ff ff       	mov    eax,0xffffffff
   1400038bc:	eb 85                	jmp    0x140003843
   1400038be:	66 90                	xchg   ax,ax
   1400038c0:	48 83 ec 28          	sub    rsp,0x28
   1400038c4:	8b 05 de 5c 00 00    	mov    eax,DWORD PTR [rip+0x5cde]        # 0x1400095a8
   1400038ca:	85 c0                	test   eax,eax
   1400038cc:	75 0a                	jne    0x1400038d8
   1400038ce:	31 c0                	xor    eax,eax
   1400038d0:	48 83 c4 28          	add    rsp,0x28
   1400038d4:	c3                   	ret
   1400038d5:	0f 1f 00             	nop    DWORD PTR [rax]
   1400038d8:	89 4c 24 30          	mov    DWORD PTR [rsp+0x30],ecx
   1400038dc:	48 8d 0d dd 5c 00 00 	lea    rcx,[rip+0x5cdd]        # 0x1400095c0
   1400038e3:	ff 15 df 69 00 00    	call   QWORD PTR [rip+0x69df]        # 0x14000a2c8
   1400038e9:	48 8b 0d b0 5c 00 00 	mov    rcx,QWORD PTR [rip+0x5cb0]        # 0x1400095a0
   1400038f0:	48 85 c9             	test   rcx,rcx
   1400038f3:	74 2e                	je     0x140003923
   1400038f5:	8b 54 24 30          	mov    edx,DWORD PTR [rsp+0x30]
   1400038f9:	45 31 c0             	xor    r8d,r8d
   1400038fc:	eb 0d                	jmp    0x14000390b
   1400038fe:	66 90                	xchg   ax,ax
   140003900:	49 89 c8             	mov    r8,rcx
   140003903:	48 85 c0             	test   rax,rax
   140003906:	74 1b                	je     0x140003923
   140003908:	48 89 c1             	mov    rcx,rax
   14000390b:	8b 01                	mov    eax,DWORD PTR [rcx]
   14000390d:	39 d0                	cmp    eax,edx
   14000390f:	48 8b 41 10          	mov    rax,QWORD PTR [rcx+0x10]
   140003913:	75 eb                	jne    0x140003900
   140003915:	4d 85 c0             	test   r8,r8
   140003918:	74 26                	je     0x140003940
   14000391a:	49 89 40 10          	mov    QWORD PTR [r8+0x10],rax
   14000391e:	e8 cd 07 00 00       	call   0x1400040f0
   140003923:	48 8d 0d 96 5c 00 00 	lea    rcx,[rip+0x5c96]        # 0x1400095c0
   14000392a:	ff 15 e0 69 00 00    	call   QWORD PTR [rip+0x69e0]        # 0x14000a310
   140003930:	31 c0                	xor    eax,eax
   140003932:	48 83 c4 28          	add    rsp,0x28
   140003936:	c3                   	ret
   140003937:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000393e:	00 00 
   140003940:	48 89 05 59 5c 00 00 	mov    QWORD PTR [rip+0x5c59],rax        # 0x1400095a0
   140003947:	eb d5                	jmp    0x14000391e
   140003949:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003950:	48 83 ec 38          	sub    rsp,0x38
   140003954:	83 fa 02             	cmp    edx,0x2
   140003957:	0f 84 bb 00 00 00    	je     0x140003a18
   14000395d:	77 29                	ja     0x140003988
   14000395f:	85 d2                	test   edx,edx
   140003961:	74 3d                	je     0x1400039a0
   140003963:	8b 05 3f 5c 00 00    	mov    eax,DWORD PTR [rip+0x5c3f]        # 0x1400095a8
   140003969:	85 c0                	test   eax,eax
   14000396b:	0f 84 cf 00 00 00    	je     0x140003a40
   140003971:	c7 05 2d 5c 00 00 01 	mov    DWORD PTR [rip+0x5c2d],0x1        # 0x1400095a8
   140003978:	00 00 00 
   14000397b:	b8 01 00 00 00       	mov    eax,0x1
   140003980:	48 83 c4 38          	add    rsp,0x38
   140003984:	c3                   	ret
   140003985:	0f 1f 00             	nop    DWORD PTR [rax]
   140003988:	83 fa 03             	cmp    edx,0x3
   14000398b:	75 ee                	jne    0x14000397b
   14000398d:	8b 05 15 5c 00 00    	mov    eax,DWORD PTR [rip+0x5c15]        # 0x1400095a8
   140003993:	85 c0                	test   eax,eax
   140003995:	74 e4                	je     0x14000397b
   140003997:	e8 24 fe ff ff       	call   0x1400037c0
   14000399c:	eb dd                	jmp    0x14000397b
   14000399e:	66 90                	xchg   ax,ax
   1400039a0:	8b 05 02 5c 00 00    	mov    eax,DWORD PTR [rip+0x5c02]        # 0x1400095a8
   1400039a6:	85 c0                	test   eax,eax
   1400039a8:	0f 85 82 00 00 00    	jne    0x140003a30
   1400039ae:	8b 05 f4 5b 00 00    	mov    eax,DWORD PTR [rip+0x5bf4]        # 0x1400095a8
   1400039b4:	83 f8 01             	cmp    eax,0x1
   1400039b7:	75 c2                	jne    0x14000397b
   1400039b9:	48 8b 05 e0 5b 00 00 	mov    rax,QWORD PTR [rip+0x5be0]        # 0x1400095a0
   1400039c0:	48 85 c0             	test   rax,rax
   1400039c3:	74 26                	je     0x1400039eb
   1400039c5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400039cc:	00 00 00 00 
   1400039d0:	48 89 c1             	mov    rcx,rax
   1400039d3:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   1400039d7:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   1400039dc:	e8 0f 07 00 00       	call   0x1400040f0
   1400039e1:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   1400039e6:	48 85 c0             	test   rax,rax
   1400039e9:	75 e5                	jne    0x1400039d0
   1400039eb:	48 8d 0d ce 5b 00 00 	lea    rcx,[rip+0x5bce]        # 0x1400095c0
   1400039f2:	48 c7 05 a3 5b 00 00 	mov    QWORD PTR [rip+0x5ba3],0x0        # 0x1400095a0
   1400039f9:	00 00 00 00 
   1400039fd:	c7 05 a1 5b 00 00 00 	mov    DWORD PTR [rip+0x5ba1],0x0        # 0x1400095a8
   140003a04:	00 00 00 
   140003a07:	ff 15 b3 68 00 00    	call   QWORD PTR [rip+0x68b3]        # 0x14000a2c0
   140003a0d:	e9 69 ff ff ff       	jmp    0x14000397b
   140003a12:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003a18:	e8 43 00 00 00       	call   0x140003a60
   140003a1d:	b8 01 00 00 00       	mov    eax,0x1
   140003a22:	48 83 c4 38          	add    rsp,0x38
   140003a26:	c3                   	ret
   140003a27:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140003a2e:	00 00 
   140003a30:	e8 8b fd ff ff       	call   0x1400037c0
   140003a35:	e9 74 ff ff ff       	jmp    0x1400039ae
   140003a3a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003a40:	48 8d 0d 79 5b 00 00 	lea    rcx,[rip+0x5b79]        # 0x1400095c0
   140003a47:	ff 15 b3 68 00 00    	call   QWORD PTR [rip+0x68b3]        # 0x14000a300
   140003a4d:	e9 1f ff ff ff       	jmp    0x140003971
   140003a52:	90                   	nop
   140003a53:	90                   	nop
   140003a54:	90                   	nop
   140003a55:	90                   	nop
   140003a56:	90                   	nop
   140003a57:	90                   	nop
   140003a58:	90                   	nop
   140003a59:	90                   	nop
   140003a5a:	90                   	nop
   140003a5b:	90                   	nop
   140003a5c:	90                   	nop
   140003a5d:	90                   	nop
   140003a5e:	90                   	nop
   140003a5f:	90                   	nop
   140003a60:	db e3                	fninit
   140003a62:	c3                   	ret
   140003a63:	90                   	nop
   140003a64:	90                   	nop
   140003a65:	90                   	nop
   140003a66:	90                   	nop
   140003a67:	90                   	nop
   140003a68:	90                   	nop
   140003a69:	90                   	nop
   140003a6a:	90                   	nop
   140003a6b:	90                   	nop
   140003a6c:	90                   	nop
   140003a6d:	90                   	nop
   140003a6e:	90                   	nop
   140003a6f:	90                   	nop
   140003a70:	31 c0                	xor    eax,eax
   140003a72:	66 81 39 4d 5a       	cmp    WORD PTR [rcx],0x5a4d
   140003a77:	75 0f                	jne    0x140003a88
   140003a79:	48 63 51 3c          	movsxd rdx,DWORD PTR [rcx+0x3c]
   140003a7d:	48 01 d1             	add    rcx,rdx
   140003a80:	81 39 50 45 00 00    	cmp    DWORD PTR [rcx],0x4550
   140003a86:	74 08                	je     0x140003a90
   140003a88:	c3                   	ret
   140003a89:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003a90:	31 c0                	xor    eax,eax
   140003a92:	66 81 79 18 0b 02    	cmp    WORD PTR [rcx+0x18],0x20b
   140003a98:	0f 94 c0             	sete   al
   140003a9b:	c3                   	ret
   140003a9c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003aa0:	48 63 41 3c          	movsxd rax,DWORD PTR [rcx+0x3c]
   140003aa4:	48 01 c8             	add    rax,rcx
   140003aa7:	0f b7 48 06          	movzx  ecx,WORD PTR [rax+0x6]
   140003aab:	66 85 c9             	test   cx,cx
   140003aae:	74 3d                	je     0x140003aed
   140003ab0:	44 0f b7 40 14       	movzx  r8d,WORD PTR [rax+0x14]
   140003ab5:	83 e9 01             	sub    ecx,0x1
   140003ab8:	48 8d 0c 89          	lea    rcx,[rcx+rcx*4]
   140003abc:	4a 8d 44 00 18       	lea    rax,[rax+r8*1+0x18]
   140003ac1:	4c 8d 4c c8 28       	lea    r9,[rax+rcx*8+0x28]
   140003ac6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140003acd:	00 00 00 
   140003ad0:	44 8b 40 0c          	mov    r8d,DWORD PTR [rax+0xc]
   140003ad4:	4c 89 c1             	mov    rcx,r8
   140003ad7:	4c 39 c2             	cmp    rdx,r8
   140003ada:	72 08                	jb     0x140003ae4
   140003adc:	03 48 08             	add    ecx,DWORD PTR [rax+0x8]
   140003adf:	48 39 ca             	cmp    rdx,rcx
   140003ae2:	72 0b                	jb     0x140003aef
   140003ae4:	48 83 c0 28          	add    rax,0x28
   140003ae8:	4c 39 c8             	cmp    rax,r9
   140003aeb:	75 e3                	jne    0x140003ad0
   140003aed:	31 c0                	xor    eax,eax
   140003aef:	c3                   	ret
   140003af0:	55                   	push   rbp
   140003af1:	57                   	push   rdi
   140003af2:	56                   	push   rsi
   140003af3:	53                   	push   rbx
   140003af4:	48 83 ec 28          	sub    rsp,0x28
   140003af8:	48 89 cf             	mov    rdi,rcx
   140003afb:	e8 e8 04 00 00       	call   0x140003fe8
   140003b00:	48 83 f8 08          	cmp    rax,0x8
   140003b04:	77 0e                	ja     0x140003b14
   140003b06:	48 8b 05 b3 2b 00 00 	mov    rax,QWORD PTR [rip+0x2bb3]        # 0x1400066c0
   140003b0d:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   140003b12:	74 14                	je     0x140003b28
   140003b14:	31 db                	xor    ebx,ebx
   140003b16:	48 89 d8             	mov    rax,rbx
   140003b19:	48 83 c4 28          	add    rsp,0x28
   140003b1d:	5b                   	pop    rbx
   140003b1e:	5e                   	pop    rsi
   140003b1f:	5f                   	pop    rdi
   140003b20:	5d                   	pop    rbp
   140003b21:	c3                   	ret
   140003b22:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003b28:	48 63 68 3c          	movsxd rbp,DWORD PTR [rax+0x3c]
   140003b2c:	48 01 c5             	add    rbp,rax
   140003b2f:	81 7d 00 50 45 00 00 	cmp    DWORD PTR [rbp+0x0],0x4550
   140003b36:	75 dc                	jne    0x140003b14
   140003b38:	66 81 7d 18 0b 02    	cmp    WORD PTR [rbp+0x18],0x20b
   140003b3e:	75 d4                	jne    0x140003b14
   140003b40:	66 83 7d 06 00       	cmp    WORD PTR [rbp+0x6],0x0
   140003b45:	74 cd                	je     0x140003b14
   140003b47:	0f b7 45 14          	movzx  eax,WORD PTR [rbp+0x14]
   140003b4b:	31 f6                	xor    esi,esi
   140003b4d:	48 8d 5c 05 18       	lea    rbx,[rbp+rax*1+0x18]
   140003b52:	0f 1f 00             	nop    DWORD PTR [rax]
   140003b55:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003b5c:	00 00 00 00 
   140003b60:	41 b8 08 00 00 00    	mov    r8d,0x8
   140003b66:	48 89 fa             	mov    rdx,rdi
   140003b69:	48 89 d9             	mov    rcx,rbx
   140003b6c:	e8 7f 04 00 00       	call   0x140003ff0
   140003b71:	85 c0                	test   eax,eax
   140003b73:	74 a1                	je     0x140003b16
   140003b75:	0f b7 45 06          	movzx  eax,WORD PTR [rbp+0x6]
   140003b79:	83 c6 01             	add    esi,0x1
   140003b7c:	48 83 c3 28          	add    rbx,0x28
   140003b80:	39 c6                	cmp    esi,eax
   140003b82:	72 dc                	jb     0x140003b60
   140003b84:	eb 8e                	jmp    0x140003b14
   140003b86:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140003b8d:	00 00 00 
   140003b90:	48 8b 15 29 2b 00 00 	mov    rdx,QWORD PTR [rip+0x2b29]        # 0x1400066c0
   140003b97:	31 c0                	xor    eax,eax
   140003b99:	66 81 3a 4d 5a       	cmp    WORD PTR [rdx],0x5a4d
   140003b9e:	75 10                	jne    0x140003bb0
   140003ba0:	4c 63 42 3c          	movsxd r8,DWORD PTR [rdx+0x3c]
   140003ba4:	49 01 d0             	add    r8,rdx
   140003ba7:	41 81 38 50 45 00 00 	cmp    DWORD PTR [r8],0x4550
   140003bae:	74 08                	je     0x140003bb8
   140003bb0:	c3                   	ret
   140003bb1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003bb8:	66 41 81 78 18 0b 02 	cmp    WORD PTR [r8+0x18],0x20b
   140003bbf:	75 ef                	jne    0x140003bb0
   140003bc1:	45 0f b7 48 06       	movzx  r9d,WORD PTR [r8+0x6]
   140003bc6:	66 45 85 c9          	test   r9w,r9w
   140003bca:	74 e4                	je     0x140003bb0
   140003bcc:	41 0f b7 40 14       	movzx  eax,WORD PTR [r8+0x14]
   140003bd1:	48 29 d1             	sub    rcx,rdx
   140003bd4:	41 8d 51 ff          	lea    edx,[r9-0x1]
   140003bd8:	48 8d 14 92          	lea    rdx,[rdx+rdx*4]
   140003bdc:	49 8d 44 00 18       	lea    rax,[r8+rax*1+0x18]
   140003be1:	4c 8d 4c d0 28       	lea    r9,[rax+rdx*8+0x28]
   140003be6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140003bed:	00 00 00 
   140003bf0:	44 8b 40 0c          	mov    r8d,DWORD PTR [rax+0xc]
   140003bf4:	4c 89 c2             	mov    rdx,r8
   140003bf7:	4c 39 c1             	cmp    rcx,r8
   140003bfa:	72 08                	jb     0x140003c04
   140003bfc:	03 50 08             	add    edx,DWORD PTR [rax+0x8]
   140003bff:	48 39 d1             	cmp    rcx,rdx
   140003c02:	72 ac                	jb     0x140003bb0
   140003c04:	48 83 c0 28          	add    rax,0x28
   140003c08:	4c 39 c8             	cmp    rax,r9
   140003c0b:	75 e3                	jne    0x140003bf0
   140003c0d:	31 c0                	xor    eax,eax
   140003c0f:	c3                   	ret
   140003c10:	48 8b 05 a9 2a 00 00 	mov    rax,QWORD PTR [rip+0x2aa9]        # 0x1400066c0
   140003c17:	31 c9                	xor    ecx,ecx
   140003c19:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   140003c1e:	75 0f                	jne    0x140003c2f
   140003c20:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   140003c24:	48 01 d0             	add    rax,rdx
   140003c27:	81 38 50 45 00 00    	cmp    DWORD PTR [rax],0x4550
   140003c2d:	74 09                	je     0x140003c38
   140003c2f:	89 c8                	mov    eax,ecx
   140003c31:	c3                   	ret
   140003c32:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003c38:	66 81 78 18 0b 02    	cmp    WORD PTR [rax+0x18],0x20b
   140003c3e:	75 ef                	jne    0x140003c2f
   140003c40:	0f b7 48 06          	movzx  ecx,WORD PTR [rax+0x6]
   140003c44:	89 c8                	mov    eax,ecx
   140003c46:	c3                   	ret
   140003c47:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140003c4e:	00 00 
   140003c50:	4c 8b 05 69 2a 00 00 	mov    r8,QWORD PTR [rip+0x2a69]        # 0x1400066c0
   140003c57:	31 c0                	xor    eax,eax
   140003c59:	66 41 81 38 4d 5a    	cmp    WORD PTR [r8],0x5a4d
   140003c5f:	75 0f                	jne    0x140003c70
   140003c61:	49 63 50 3c          	movsxd rdx,DWORD PTR [r8+0x3c]
   140003c65:	4c 01 c2             	add    rdx,r8
   140003c68:	81 3a 50 45 00 00    	cmp    DWORD PTR [rdx],0x4550
   140003c6e:	74 08                	je     0x140003c78
   140003c70:	c3                   	ret
   140003c71:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003c78:	66 81 7a 18 0b 02    	cmp    WORD PTR [rdx+0x18],0x20b
   140003c7e:	75 f0                	jne    0x140003c70
   140003c80:	44 0f b7 42 06       	movzx  r8d,WORD PTR [rdx+0x6]
   140003c85:	66 45 85 c0          	test   r8w,r8w
   140003c89:	74 e5                	je     0x140003c70
   140003c8b:	0f b7 42 14          	movzx  eax,WORD PTR [rdx+0x14]
   140003c8f:	48 8d 44 02 18       	lea    rax,[rdx+rax*1+0x18]
   140003c94:	41 8d 50 ff          	lea    edx,[r8-0x1]
   140003c98:	48 8d 14 92          	lea    rdx,[rdx+rdx*4]
   140003c9c:	48 8d 54 d0 28       	lea    rdx,[rax+rdx*8+0x28]
   140003ca1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003ca5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003cac:	00 00 00 00 
   140003cb0:	f6 40 27 20          	test   BYTE PTR [rax+0x27],0x20
   140003cb4:	74 09                	je     0x140003cbf
   140003cb6:	48 85 c9             	test   rcx,rcx
   140003cb9:	74 b5                	je     0x140003c70
   140003cbb:	48 83 e9 01          	sub    rcx,0x1
   140003cbf:	48 83 c0 28          	add    rax,0x28
   140003cc3:	48 39 c2             	cmp    rdx,rax
   140003cc6:	75 e8                	jne    0x140003cb0
   140003cc8:	31 c0                	xor    eax,eax
   140003cca:	c3                   	ret
   140003ccb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003cd0:	48 8b 05 e9 29 00 00 	mov    rax,QWORD PTR [rip+0x29e9]        # 0x1400066c0
   140003cd7:	31 d2                	xor    edx,edx
   140003cd9:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   140003cde:	75 0f                	jne    0x140003cef
   140003ce0:	48 63 48 3c          	movsxd rcx,DWORD PTR [rax+0x3c]
   140003ce4:	48 01 c1             	add    rcx,rax
   140003ce7:	81 39 50 45 00 00    	cmp    DWORD PTR [rcx],0x4550
   140003ced:	74 09                	je     0x140003cf8
   140003cef:	48 89 d0             	mov    rax,rdx
   140003cf2:	c3                   	ret
   140003cf3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003cf8:	66 81 79 18 0b 02    	cmp    WORD PTR [rcx+0x18],0x20b
   140003cfe:	48 0f 44 d0          	cmove  rdx,rax
   140003d02:	48 89 d0             	mov    rax,rdx
   140003d05:	c3                   	ret
   140003d06:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140003d0d:	00 00 00 
   140003d10:	48 8b 15 a9 29 00 00 	mov    rdx,QWORD PTR [rip+0x29a9]        # 0x1400066c0
   140003d17:	31 c0                	xor    eax,eax
   140003d19:	66 81 3a 4d 5a       	cmp    WORD PTR [rdx],0x5a4d
   140003d1e:	75 10                	jne    0x140003d30
   140003d20:	4c 63 42 3c          	movsxd r8,DWORD PTR [rdx+0x3c]
   140003d24:	49 01 d0             	add    r8,rdx
   140003d27:	41 81 38 50 45 00 00 	cmp    DWORD PTR [r8],0x4550
   140003d2e:	74 08                	je     0x140003d38
   140003d30:	c3                   	ret
   140003d31:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003d38:	66 41 81 78 18 0b 02 	cmp    WORD PTR [r8+0x18],0x20b
   140003d3f:	75 ef                	jne    0x140003d30
   140003d41:	45 0f b7 48 06       	movzx  r9d,WORD PTR [r8+0x6]
   140003d46:	66 45 85 c9          	test   r9w,r9w
   140003d4a:	74 e4                	je     0x140003d30
   140003d4c:	41 0f b7 40 14       	movzx  eax,WORD PTR [r8+0x14]
   140003d51:	48 29 d1             	sub    rcx,rdx
   140003d54:	41 8d 51 ff          	lea    edx,[r9-0x1]
   140003d58:	48 8d 14 92          	lea    rdx,[rdx+rdx*4]
   140003d5c:	49 8d 44 00 18       	lea    rax,[r8+rax*1+0x18]
   140003d61:	4c 8d 4c d0 28       	lea    r9,[rax+rdx*8+0x28]
   140003d66:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140003d6d:	00 00 00 
   140003d70:	44 8b 40 0c          	mov    r8d,DWORD PTR [rax+0xc]
   140003d74:	4c 89 c2             	mov    rdx,r8
   140003d77:	4c 39 c1             	cmp    rcx,r8
   140003d7a:	72 08                	jb     0x140003d84
   140003d7c:	03 50 08             	add    edx,DWORD PTR [rax+0x8]
   140003d7f:	48 39 d1             	cmp    rcx,rdx
   140003d82:	72 0c                	jb     0x140003d90
   140003d84:	48 83 c0 28          	add    rax,0x28
   140003d88:	49 39 c1             	cmp    r9,rax
   140003d8b:	75 e3                	jne    0x140003d70
   140003d8d:	31 c0                	xor    eax,eax
   140003d8f:	c3                   	ret
   140003d90:	8b 40 24             	mov    eax,DWORD PTR [rax+0x24]
   140003d93:	f7 d0                	not    eax
   140003d95:	c1 e8 1f             	shr    eax,0x1f
   140003d98:	c3                   	ret
   140003d99:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003da0:	4c 8b 1d 19 29 00 00 	mov    r11,QWORD PTR [rip+0x2919]        # 0x1400066c0
   140003da7:	45 31 c0             	xor    r8d,r8d
   140003daa:	66 41 81 3b 4d 5a    	cmp    WORD PTR [r11],0x5a4d
   140003db0:	75 0f                	jne    0x140003dc1
   140003db2:	49 63 53 3c          	movsxd rdx,DWORD PTR [r11+0x3c]
   140003db6:	4c 01 da             	add    rdx,r11
   140003db9:	81 3a 50 45 00 00    	cmp    DWORD PTR [rdx],0x4550
   140003dbf:	74 07                	je     0x140003dc8
   140003dc1:	4c 89 c0             	mov    rax,r8
   140003dc4:	c3                   	ret
   140003dc5:	0f 1f 00             	nop    DWORD PTR [rax]
   140003dc8:	66 81 7a 18 0b 02    	cmp    WORD PTR [rdx+0x18],0x20b
   140003dce:	75 f1                	jne    0x140003dc1
   140003dd0:	8b 82 90 00 00 00    	mov    eax,DWORD PTR [rdx+0x90]
   140003dd6:	85 c0                	test   eax,eax
   140003dd8:	74 e7                	je     0x140003dc1
   140003dda:	44 0f b7 4a 06       	movzx  r9d,WORD PTR [rdx+0x6]
   140003ddf:	66 45 85 c9          	test   r9w,r9w
   140003de3:	74 dc                	je     0x140003dc1
   140003de5:	44 0f b7 42 14       	movzx  r8d,WORD PTR [rdx+0x14]
   140003dea:	4a 8d 54 02 18       	lea    rdx,[rdx+r8*1+0x18]
   140003def:	45 8d 41 ff          	lea    r8d,[r9-0x1]
   140003df3:	4f 8d 04 80          	lea    r8,[r8+r8*4]
   140003df7:	4e 8d 54 c2 28       	lea    r10,[rdx+r8*8+0x28]
   140003dfc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003e00:	44 8b 4a 0c          	mov    r9d,DWORD PTR [rdx+0xc]
   140003e04:	4d 89 c8             	mov    r8,r9
   140003e07:	4c 39 c8             	cmp    rax,r9
   140003e0a:	72 09                	jb     0x140003e15
   140003e0c:	44 03 42 08          	add    r8d,DWORD PTR [rdx+0x8]
   140003e10:	4c 39 c0             	cmp    rax,r8
   140003e13:	72 13                	jb     0x140003e28
   140003e15:	48 83 c2 28          	add    rdx,0x28
   140003e19:	49 39 d2             	cmp    r10,rdx
   140003e1c:	75 e2                	jne    0x140003e00
   140003e1e:	45 31 c0             	xor    r8d,r8d
   140003e21:	4c 89 c0             	mov    rax,r8
   140003e24:	c3                   	ret
   140003e25:	0f 1f 00             	nop    DWORD PTR [rax]
   140003e28:	4c 01 d8             	add    rax,r11
   140003e2b:	eb 0a                	jmp    0x140003e37
   140003e2d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003e30:	83 e9 01             	sub    ecx,0x1
   140003e33:	48 83 c0 14          	add    rax,0x14
   140003e37:	44 8b 40 04          	mov    r8d,DWORD PTR [rax+0x4]
   140003e3b:	45 85 c0             	test   r8d,r8d
   140003e3e:	75 07                	jne    0x140003e47
   140003e40:	8b 50 0c             	mov    edx,DWORD PTR [rax+0xc]
   140003e43:	85 d2                	test   edx,edx
   140003e45:	74 d7                	je     0x140003e1e
   140003e47:	85 c9                	test   ecx,ecx
   140003e49:	7f e5                	jg     0x140003e30
   140003e4b:	44 8b 40 0c          	mov    r8d,DWORD PTR [rax+0xc]
   140003e4f:	4d 01 d8             	add    r8,r11
   140003e52:	4c 89 c0             	mov    rax,r8
   140003e55:	c3                   	ret
   140003e56:	90                   	nop
   140003e57:	90                   	nop
   140003e58:	90                   	nop
   140003e59:	90                   	nop
   140003e5a:	90                   	nop
   140003e5b:	90                   	nop
   140003e5c:	90                   	nop
   140003e5d:	90                   	nop
   140003e5e:	90                   	nop
   140003e5f:	90                   	nop
   140003e60:	51                   	push   rcx
   140003e61:	50                   	push   rax
   140003e62:	48 3d 00 10 00 00    	cmp    rax,0x1000
   140003e68:	48 8d 4c 24 18       	lea    rcx,[rsp+0x18]
   140003e6d:	72 19                	jb     0x140003e88
   140003e6f:	48 81 e9 00 10 00 00 	sub    rcx,0x1000
   140003e76:	48 83 09 00          	or     QWORD PTR [rcx],0x0
   140003e7a:	48 2d 00 10 00 00    	sub    rax,0x1000
   140003e80:	48 3d 00 10 00 00    	cmp    rax,0x1000
   140003e86:	77 e7                	ja     0x140003e6f
   140003e88:	48 29 c1             	sub    rcx,rax
   140003e8b:	48 83 09 00          	or     QWORD PTR [rcx],0x0
   140003e8f:	58                   	pop    rax
   140003e90:	59                   	pop    rcx
   140003e91:	c3                   	ret
   140003e92:	90                   	nop
   140003e93:	90                   	nop
   140003e94:	90                   	nop
   140003e95:	90                   	nop
   140003e96:	90                   	nop
   140003e97:	90                   	nop
   140003e98:	90                   	nop
   140003e99:	90                   	nop
   140003e9a:	90                   	nop
   140003e9b:	90                   	nop
   140003e9c:	90                   	nop
   140003e9d:	90                   	nop
   140003e9e:	90                   	nop
   140003e9f:	90                   	nop
   140003ea0:	57                   	push   rdi
   140003ea1:	56                   	push   rsi
   140003ea2:	53                   	push   rbx
   140003ea3:	48 83 ec 30          	sub    rsp,0x30
   140003ea7:	48 89 cb             	mov    rbx,rcx
   140003eaa:	48 89 d6             	mov    rsi,rdx
   140003ead:	4c 89 c7             	mov    rdi,r8
   140003eb0:	e8 7b 00 00 00       	call   0x140003f30
   140003eb5:	45 31 c9             	xor    r9d,r9d
   140003eb8:	49 89 f0             	mov    r8,rsi
   140003ebb:	48 89 da             	mov    rdx,rbx
   140003ebe:	48 8b 08             	mov    rcx,QWORD PTR [rax]
   140003ec1:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   140003ec6:	e8 4d 01 00 00       	call   0x140004018
   140003ecb:	48 83 c4 30          	add    rsp,0x30
   140003ecf:	5b                   	pop    rbx
   140003ed0:	5e                   	pop    rsi
   140003ed1:	5f                   	pop    rdi
   140003ed2:	c3                   	ret
   140003ed3:	90                   	nop
   140003ed4:	90                   	nop
   140003ed5:	90                   	nop
   140003ed6:	90                   	nop
   140003ed7:	90                   	nop
   140003ed8:	90                   	nop
   140003ed9:	90                   	nop
   140003eda:	90                   	nop
   140003edb:	90                   	nop
   140003edc:	90                   	nop
   140003edd:	90                   	nop
   140003ede:	90                   	nop
   140003edf:	90                   	nop
   140003ee0:	57                   	push   rdi
   140003ee1:	56                   	push   rsi
   140003ee2:	53                   	push   rbx
   140003ee3:	48 83 ec 40          	sub    rsp,0x40
   140003ee7:	48 8d 7c 24 70       	lea    rdi,[rsp+0x70]
   140003eec:	48 89 cb             	mov    rbx,rcx
   140003eef:	48 89 d6             	mov    rsi,rdx
   140003ef2:	4c 89 44 24 70       	mov    QWORD PTR [rsp+0x70],r8
   140003ef7:	4c 89 4c 24 78       	mov    QWORD PTR [rsp+0x78],r9
   140003efc:	48 89 7c 24 38       	mov    QWORD PTR [rsp+0x38],rdi
   140003f01:	e8 2a 00 00 00       	call   0x140003f30
   140003f06:	45 31 c9             	xor    r9d,r9d
   140003f09:	49 89 f0             	mov    r8,rsi
   140003f0c:	48 89 da             	mov    rdx,rbx
   140003f0f:	48 8b 08             	mov    rcx,QWORD PTR [rax]
   140003f12:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   140003f17:	e8 fc 00 00 00       	call   0x140004018
   140003f1c:	48 83 c4 40          	add    rsp,0x40
   140003f20:	5b                   	pop    rbx
   140003f21:	5e                   	pop    rsi
   140003f22:	5f                   	pop    rdi
   140003f23:	c3                   	ret
   140003f24:	90                   	nop
   140003f25:	90                   	nop
   140003f26:	90                   	nop
   140003f27:	90                   	nop
   140003f28:	90                   	nop
   140003f29:	90                   	nop
   140003f2a:	90                   	nop
   140003f2b:	90                   	nop
   140003f2c:	90                   	nop
   140003f2d:	90                   	nop
   140003f2e:	90                   	nop
   140003f2f:	90                   	nop
   140003f30:	48 8d 05 19 11 00 00 	lea    rax,[rip+0x1119]        # 0x140005050
   140003f37:	c3                   	ret
   140003f38:	90                   	nop
   140003f39:	90                   	nop
   140003f3a:	90                   	nop
   140003f3b:	90                   	nop
   140003f3c:	90                   	nop
   140003f3d:	90                   	nop
   140003f3e:	90                   	nop
   140003f3f:	90                   	nop
   140003f40:	48 8b 05 c9 27 00 00 	mov    rax,QWORD PTR [rip+0x27c9]        # 0x140006710
   140003f47:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140003f4a:	c3                   	ret
   140003f4b:	90                   	nop
   140003f4c:	90                   	nop
   140003f4d:	90                   	nop
   140003f4e:	90                   	nop
   140003f4f:	90                   	nop
   140003f50:	53                   	push   rbx
   140003f51:	48 83 ec 20          	sub    rsp,0x20
   140003f55:	89 cb                	mov    ebx,ecx
   140003f57:	b9 02 00 00 00       	mov    ecx,0x2
   140003f5c:	e8 9f 00 00 00       	call   0x140004000
   140003f61:	41 89 d8             	mov    r8d,ebx
   140003f64:	48 8d 15 05 27 00 00 	lea    rdx,[rip+0x2705]        # 0x140006670
   140003f6b:	48 89 c1             	mov    rcx,rax
   140003f6e:	e8 6d ff ff ff       	call   0x140003ee0
   140003f73:	b9 ff 00 00 00       	mov    ecx,0xff
   140003f78:	e8 eb 00 00 00       	call   0x140004068
   140003f7d:	90                   	nop
   140003f7e:	90                   	nop
   140003f7f:	90                   	nop
   140003f80:	55                   	push   rbp
   140003f81:	57                   	push   rdi
   140003f82:	56                   	push   rsi
   140003f83:	53                   	push   rbx
   140003f84:	48 83 ec 28          	sub    rsp,0x28
   140003f88:	44 89 cd             	mov    ebp,r9d
   140003f8b:	48 89 d6             	mov    rsi,rdx
   140003f8e:	4c 89 c3             	mov    rbx,r8
   140003f91:	48 89 cf             	mov    rdi,rcx
   140003f94:	e8 d7 00 00 00       	call   0x140004070
   140003f99:	83 fd 01             	cmp    ebp,0x1
   140003f9c:	b9 01 00 00 00       	mov    ecx,0x1
   140003fa1:	83 d9 ff             	sbb    ecx,0xffffffff
   140003fa4:	e8 af 00 00 00       	call   0x140004058
   140003fa9:	e8 92 00 00 00       	call   0x140004040
   140003fae:	8b 00                	mov    eax,DWORD PTR [rax]
   140003fb0:	89 07                	mov    DWORD PTR [rdi],eax
   140003fb2:	e8 91 00 00 00       	call   0x140004048
   140003fb7:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140003fba:	48 89 06             	mov    QWORD PTR [rsi],rax
   140003fbd:	e8 3e 01 00 00       	call   0x140004100
   140003fc2:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140003fc5:	48 89 03             	mov    QWORD PTR [rbx],rax
   140003fc8:	48 8b 44 24 70       	mov    rax,QWORD PTR [rsp+0x70]
   140003fcd:	8b 08                	mov    ecx,DWORD PTR [rax]
   140003fcf:	e8 0c 01 00 00       	call   0x1400040e0
   140003fd4:	31 c0                	xor    eax,eax
   140003fd6:	48 83 c4 28          	add    rsp,0x28
   140003fda:	5b                   	pop    rbx
   140003fdb:	5e                   	pop    rsi
   140003fdc:	5f                   	pop    rdi
   140003fdd:	5d                   	pop    rbp
   140003fde:	c3                   	ret
   140003fdf:	90                   	nop
   140003fe0:	ff 25 92 64 00 00    	jmp    QWORD PTR [rip+0x6492]        # 0x14000a478
   140003fe6:	90                   	nop
   140003fe7:	90                   	nop
   140003fe8:	ff 25 92 64 00 00    	jmp    QWORD PTR [rip+0x6492]        # 0x14000a480
   140003fee:	90                   	nop
   140003fef:	90                   	nop
   140003ff0:	ff 25 92 64 00 00    	jmp    QWORD PTR [rip+0x6492]        # 0x14000a488
   140003ff6:	90                   	nop
   140003ff7:	90                   	nop
   140003ff8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140003fff:	00 
   140004000:	ff 25 2a 64 00 00    	jmp    QWORD PTR [rip+0x642a]        # 0x14000a430
   140004006:	90                   	nop
   140004007:	90                   	nop
   140004008:	ff 25 2a 64 00 00    	jmp    QWORD PTR [rip+0x642a]        # 0x14000a438
   14000400e:	90                   	nop
   14000400f:	90                   	nop
   140004010:	ff 25 2a 64 00 00    	jmp    QWORD PTR [rip+0x642a]        # 0x14000a440
   140004016:	90                   	nop
   140004017:	90                   	nop
   140004018:	ff 25 2a 64 00 00    	jmp    QWORD PTR [rip+0x642a]        # 0x14000a448
   14000401e:	90                   	nop
   14000401f:	90                   	nop
   140004020:	ff 25 2a 64 00 00    	jmp    QWORD PTR [rip+0x642a]        # 0x14000a450
   140004026:	90                   	nop
   140004027:	90                   	nop
   140004028:	ff 25 2a 64 00 00    	jmp    QWORD PTR [rip+0x642a]        # 0x14000a458
   14000402e:	90                   	nop
   14000402f:	90                   	nop
   140004030:	ff 25 2a 64 00 00    	jmp    QWORD PTR [rip+0x642a]        # 0x14000a460
   140004036:	90                   	nop
   140004037:	90                   	nop
   140004038:	ff 25 2a 64 00 00    	jmp    QWORD PTR [rip+0x642a]        # 0x14000a468
   14000403e:	90                   	nop
   14000403f:	90                   	nop
   140004040:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3b8
   140004046:	90                   	nop
   140004047:	90                   	nop
   140004048:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3c0
   14000404e:	90                   	nop
   14000404f:	90                   	nop
   140004050:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3c8
   140004056:	90                   	nop
   140004057:	90                   	nop
   140004058:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3d0
   14000405e:	90                   	nop
   14000405f:	90                   	nop
   140004060:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3d8
   140004066:	90                   	nop
   140004067:	90                   	nop
   140004068:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3e0
   14000406e:	90                   	nop
   14000406f:	90                   	nop
   140004070:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3e8
   140004076:	90                   	nop
   140004077:	90                   	nop
   140004078:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3f0
   14000407e:	90                   	nop
   14000407f:	90                   	nop
   140004080:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a3f8
   140004086:	90                   	nop
   140004087:	90                   	nop
   140004088:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a400
   14000408e:	90                   	nop
   14000408f:	90                   	nop
   140004090:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a408
   140004096:	90                   	nop
   140004097:	90                   	nop
   140004098:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a410
   14000409e:	90                   	nop
   14000409f:	90                   	nop
   1400040a0:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a418
   1400040a6:	90                   	nop
   1400040a7:	90                   	nop
   1400040a8:	ff 25 72 63 00 00    	jmp    QWORD PTR [rip+0x6372]        # 0x14000a420
   1400040ae:	90                   	nop
   1400040af:	90                   	nop
   1400040b0:	ff 25 f2 62 00 00    	jmp    QWORD PTR [rip+0x62f2]        # 0x14000a3a8
   1400040b6:	90                   	nop
   1400040b7:	90                   	nop
   1400040b8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400040bf:	00 
   1400040c0:	ff 25 d2 62 00 00    	jmp    QWORD PTR [rip+0x62d2]        # 0x14000a398
   1400040c6:	90                   	nop
   1400040c7:	90                   	nop
   1400040c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400040cf:	00 
   1400040d0:	ff 25 b2 62 00 00    	jmp    QWORD PTR [rip+0x62b2]        # 0x14000a388
   1400040d6:	90                   	nop
   1400040d7:	90                   	nop
   1400040d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400040df:	00 
   1400040e0:	ff 25 7a 62 00 00    	jmp    QWORD PTR [rip+0x627a]        # 0x14000a360
   1400040e6:	90                   	nop
   1400040e7:	90                   	nop
   1400040e8:	ff 25 7a 62 00 00    	jmp    QWORD PTR [rip+0x627a]        # 0x14000a368
   1400040ee:	90                   	nop
   1400040ef:	90                   	nop
   1400040f0:	ff 25 7a 62 00 00    	jmp    QWORD PTR [rip+0x627a]        # 0x14000a370
   1400040f6:	90                   	nop
   1400040f7:	90                   	nop
   1400040f8:	ff 25 7a 62 00 00    	jmp    QWORD PTR [rip+0x627a]        # 0x14000a378
   1400040fe:	90                   	nop
   1400040ff:	90                   	nop
   140004100:	ff 25 4a 62 00 00    	jmp    QWORD PTR [rip+0x624a]        # 0x14000a350
   140004106:	90                   	nop
   140004107:	90                   	nop
   140004108:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000410f:	00 
   140004110:	ff 25 22 62 00 00    	jmp    QWORD PTR [rip+0x6222]        # 0x14000a338
   140004116:	90                   	nop
   140004117:	90                   	nop
   140004118:	ff 25 0a 62 00 00    	jmp    QWORD PTR [rip+0x620a]        # 0x14000a328
   14000411e:	90                   	nop
   14000411f:	90                   	nop
   140004120:	ff 25 ea 61 00 00    	jmp    QWORD PTR [rip+0x61ea]        # 0x14000a310
   140004126:	90                   	nop
   140004127:	90                   	nop
   140004128:	ff 25 d2 61 00 00    	jmp    QWORD PTR [rip+0x61d2]        # 0x14000a300
   14000412e:	90                   	nop
   14000412f:	90                   	nop
   140004130:	ff 25 aa 61 00 00    	jmp    QWORD PTR [rip+0x61aa]        # 0x14000a2e0
   140004136:	90                   	nop
   140004137:	90                   	nop
   140004138:	ff 25 8a 61 00 00    	jmp    QWORD PTR [rip+0x618a]        # 0x14000a2c8
   14000413e:	90                   	nop
   14000413f:	90                   	nop
   140004140:	ff 25 7a 61 00 00    	jmp    QWORD PTR [rip+0x617a]        # 0x14000a2c0
   140004146:	90                   	nop
   140004147:	90                   	nop
   140004148:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000414f:	00 
   140004150:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140004157:	00 00 00 
   14000415a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004160:	55                   	push   rbp
   140004161:	48 89 e5             	mov    rbp,rsp
   140004164:	41 54                	push   r12
   140004166:	57                   	push   rdi
   140004167:	56                   	push   rsi
   140004168:	53                   	push   rbx
   140004169:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
   14000416d:	48 83 ec 70          	sub    rsp,0x70
   140004171:	e8 5a eb ff ff       	call   0x140002cd0
   140004176:	4c 8d 4c 24 30       	lea    r9,[rsp+0x30]
   14000417b:	41 b8 20 00 00 00    	mov    r8d,0x20
   140004181:	ba 40 00 00 00       	mov    edx,0x40
   140004186:	48 8d 0d 13 d3 ff ff 	lea    rcx,[rip+0xffffffffffffd313]        # 0x1400014a0
   14000418d:	48 8b 35 9c 61 00 00 	mov    rsi,QWORD PTR [rip+0x619c]        # 0x14000a330
   140004194:	ff d6                	call   rsi
   140004196:	e8 c5 d4 ff ff       	call   0x140001660
   14000419b:	44 8b 44 24 30       	mov    r8d,DWORD PTR [rsp+0x30]
   1400041a0:	4c 8d 4c 24 30       	lea    r9,[rsp+0x30]
   1400041a5:	48 8d 0d f4 d2 ff ff 	lea    rcx,[rip+0xffffffffffffd2f4]        # 0x1400014a0
   1400041ac:	89 05 92 4e 00 00    	mov    DWORD PTR [rip+0x4e92],eax        # 0x140009044
   1400041b2:	ba 40 00 00 00       	mov    edx,0x40
   1400041b7:	ff d6                	call   rsi
   1400041b9:	f3 0f 6f 05 3f 21 00 	movdqu xmm0,XMMWORD PTR [rip+0x213f]        # 0x140006300
   1400041c0:	00 
   1400041c1:	b9 e0 ff ff ff       	mov    ecx,0xffffffe0
   1400041c6:	b8 20 00 00 00       	mov    eax,0x20
   1400041cb:	4c 8d 0d ce 4e 00 00 	lea    r9,[rip+0x4ece]        # 0x1400090a0
   1400041d2:	4c 8d 05 07 1f 00 00 	lea    r8,[rip+0x1f07]        # 0x1400060e0
   1400041d9:	0f 11 05 c0 4e 00 00 	movups XMMWORD PTR [rip+0x4ec0],xmm0        # 0x1400090a0
   1400041e0:	f3 0f 6f 05 28 21 00 	movdqu xmm0,XMMWORD PTR [rip+0x2128]        # 0x140006310
   1400041e7:	00 
   1400041e8:	0f 11 05 c1 4e 00 00 	movups XMMWORD PTR [rip+0x4ec1],xmm0        # 0x1400090b0
   1400041ef:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400041f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400041fc:	00 00 00 00 
   140004200:	41 0f b6 14 00       	movzx  edx,BYTE PTR [r8+rax*1]
   140004205:	31 ca                	xor    edx,ecx
   140004207:	83 c1 07             	add    ecx,0x7
   14000420a:	83 f2 cc             	xor    edx,0xffffffcc
   14000420d:	41 88 14 01          	mov    BYTE PTR [r9+rax*1],dl
   140004211:	48 83 c0 01          	add    rax,0x1
   140004215:	48 83 f8 2d          	cmp    rax,0x2d
   140004219:	75 e5                	jne    0x140004200
   14000421b:	0f 31                	rdtsc
   14000421d:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   140004224:	00 00 
   140004226:	48 c1 e2 20          	shl    rdx,0x20
   14000422a:	49 89 c0             	mov    r8,rax
   14000422d:	49 09 d0             	or     r8,rdx
   140004230:	31 d2                	xor    edx,edx
   140004232:	0f 1f 00             	nop    DWORD PTR [rax]
   140004235:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000423c:	00 00 00 00 
   140004240:	89 d0                	mov    eax,edx
   140004242:	48 8b 4c 24 28       	mov    rcx,QWORD PTR [rsp+0x28]
   140004247:	0f af c2             	imul   eax,edx
   14000424a:	83 c2 01             	add    edx,0x1
   14000424d:	48 98                	cdqe
   14000424f:	48 01 c8             	add    rax,rcx
   140004252:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   140004257:	81 fa e8 03 00 00    	cmp    edx,0x3e8
   14000425d:	75 e1                	jne    0x140004240
   14000425f:	0f 31                	rdtsc
   140004261:	48 c1 e2 20          	shl    rdx,0x20
   140004265:	48 09 d0             	or     rax,rdx
   140004268:	4c 29 c0             	sub    rax,r8
   14000426b:	48 3d 40 4b 4c 00    	cmp    rax,0x4c4b40
   140004271:	76 0e                	jbe    0x140004281
   140004273:	8b 05 c7 4d 00 00    	mov    eax,DWORD PTR [rip+0x4dc7]        # 0x140009040
   140004279:	f7 d0                	not    eax
   14000427b:	89 05 bf 4d 00 00    	mov    DWORD PTR [rip+0x4dbf],eax        # 0x140009040
   140004281:	e8 aa d2 ff ff       	call   0x140001530
   140004286:	84 c0                	test   al,al
   140004288:	0f 85 15 01 00 00    	jne    0x1400043a3
   14000428e:	4c 8d 4c 24 30       	lea    r9,[rsp+0x30]
   140004293:	41 b8 20 00 00 00    	mov    r8d,0x20
   140004299:	ba 40 00 00 00       	mov    edx,0x40
   14000429e:	48 8d 0d fb d1 ff ff 	lea    rcx,[rip+0xffffffffffffd1fb]        # 0x1400014a0
   1400042a5:	ff d6                	call   rsi
   1400042a7:	e8 b4 d3 ff ff       	call   0x140001660
   1400042ac:	44 8b 44 24 30       	mov    r8d,DWORD PTR [rsp+0x30]
   1400042b1:	4c 8d 4c 24 30       	lea    r9,[rsp+0x30]
   1400042b6:	ba 40 00 00 00       	mov    edx,0x40
   1400042bb:	89 c7                	mov    edi,eax
   1400042bd:	48 8d 0d dc d1 ff ff 	lea    rcx,[rip+0xffffffffffffd1dc]        # 0x1400014a0
   1400042c4:	ff d6                	call   rsi
   1400042c6:	3b 3d 78 4d 00 00    	cmp    edi,DWORD PTR [rip+0x4d78]        # 0x140009044
   1400042cc:	0f 85 81 00 00 00    	jne    0x140004353
   1400042d2:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   1400042d9:	00 00 
   1400042db:	48 8d 35 7e 1d 00 00 	lea    rsi,[rip+0x1d7e]        # 0x140006060
   1400042e2:	48 c7 44 24 38 00 00 	mov    QWORD PTR [rsp+0x38],0x0
   1400042e9:	00 00 
   1400042eb:	4c 8d 66 20          	lea    r12,[rsi+0x20]
   1400042ef:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   1400042f6:	00 00 
   1400042f8:	48 c7 44 24 48 00 00 	mov    QWORD PTR [rsp+0x48],0x0
   1400042ff:	00 00 
   140004301:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140004308:	00 00 
   14000430a:	48 c7 44 24 58 00 00 	mov    QWORD PTR [rsp+0x58],0x0
   140004311:	00 00 
   140004313:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   14000431a:	00 00 
   14000431c:	48 c7 44 24 68 00 00 	mov    QWORD PTR [rsp+0x68],0x0
   140004323:	00 00 
   140004325:	c6 44 24 27 00       	mov    BYTE PTR [rsp+0x27],0x0
   14000432a:	48 8d 54 24 27       	lea    rdx,[rsp+0x27]
   14000432f:	48 8d 4c 24 30       	lea    rcx,[rsp+0x30]
   140004334:	ff 16                	call   QWORD PTR [rsi]
   140004336:	48 83 c6 08          	add    rsi,0x8
   14000433a:	4c 39 e6             	cmp    rsi,r12
   14000433d:	74 07                	je     0x140004346
   14000433f:	80 7c 24 27 00       	cmp    BYTE PTR [rsp+0x27],0x0
   140004344:	74 e4                	je     0x14000432a
   140004346:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
   14000434a:	31 c0                	xor    eax,eax
   14000434c:	5b                   	pop    rbx
   14000434d:	5e                   	pop    rsi
   14000434e:	5f                   	pop    rdi
   14000434f:	41 5c                	pop    r12
   140004351:	5d                   	pop    rbp
   140004352:	c3                   	ret
   140004353:	f3 0f 6f 0d 45 4d 00 	movdqu xmm1,XMMWORD PTR [rip+0x4d45]        # 0x1400090a0
   14000435a:	00 
   14000435b:	66 0f 76 c0          	pcmpeqd xmm0,xmm0
   14000435f:	48 8d 05 5a 4d 00 00 	lea    rax,[rip+0x4d5a]        # 0x1400090c0
   140004366:	48 8d 50 0d          	lea    rdx,[rax+0xd]
   14000436a:	66 0f ef c8          	pxor   xmm1,xmm0
   14000436e:	66 0f ef 05 3a 4d 00 	pxor   xmm0,XMMWORD PTR [rip+0x4d3a]        # 0x1400090b0
   140004375:	00 
   140004376:	0f 11 0d 23 4d 00 00 	movups XMMWORD PTR [rip+0x4d23],xmm1        # 0x1400090a0
   14000437d:	0f 11 05 2c 4d 00 00 	movups XMMWORD PTR [rip+0x4d2c],xmm0        # 0x1400090b0
   140004384:	f6 10                	not    BYTE PTR [rax]
   140004386:	48 83 c0 01          	add    rax,0x1
   14000438a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004390:	f6 10                	not    BYTE PTR [rax]
   140004392:	f6 50 01             	not    BYTE PTR [rax+0x1]
   140004395:	48 83 c0 02          	add    rax,0x2
   140004399:	48 39 d0             	cmp    rax,rdx
   14000439c:	75 f2                	jne    0x140004390
   14000439e:	e9 2f ff ff ff       	jmp    0x1400042d2
   1400043a3:	ba 24 00 00 00       	mov    edx,0x24
   1400043a8:	48 8d 0d 71 1d 00 00 	lea    rcx,[rip+0x1d71]        # 0x140006120
   1400043af:	e8 cc d3 ff ff       	call   0x140001780
   1400043b4:	b9 f4 01 00 00       	mov    ecx,0x1f4
   1400043b9:	ff 15 61 5f 00 00    	call   QWORD PTR [rip+0x5f61]        # 0x14000a320
   1400043bf:	b9 01 00 00 00       	mov    ecx,0x1
   1400043c4:	ff 15 06 5f 00 00    	call   QWORD PTR [rip+0x5f06]        # 0x14000a2d0
   1400043ca:	90                   	nop
   1400043cb:	90                   	nop
   1400043cc:	90                   	nop
   1400043cd:	90                   	nop
   1400043ce:	90                   	nop
   1400043cf:	90                   	nop
   1400043d0:	90                   	nop
   1400043d1:	90                   	nop
   1400043d2:	90                   	nop
   1400043d3:	90                   	nop
   1400043d4:	90                   	nop
   1400043d5:	90                   	nop
   1400043d6:	90                   	nop
   1400043d7:	90                   	nop
   1400043d8:	90                   	nop
   1400043d9:	90                   	nop
   1400043da:	90                   	nop
   1400043db:	90                   	nop
   1400043dc:	90                   	nop
   1400043dd:	90                   	nop
   1400043de:	90                   	nop
   1400043df:	90                   	nop
   1400043e0:	e9 8b d0 ff ff       	jmp    0x140001470
   1400043e5:	90                   	nop
   1400043e6:	90                   	nop
   1400043e7:	90                   	nop
   1400043e8:	90                   	nop
   1400043e9:	90                   	nop
   1400043ea:	90                   	nop
   1400043eb:	90                   	nop
   1400043ec:	90                   	nop
   1400043ed:	90                   	nop
   1400043ee:	90                   	nop
   1400043ef:	90                   	nop
