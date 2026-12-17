
/run/media/linux-arrow-lake-host formato do arquivo elf64-x86-64


Desmontagem da seção .text:

0000000000000000 <cmp_dbl>:
   0:	f3 0f 1e fa          	endbr64
   4:	f2 0f 10 07          	movsd  xmm0,QWORD PTR [rdi]
   8:	f2 0f 10 0e          	movsd  xmm1,QWORD PTR [rsi]
   c:	31 c0                	xor    eax,eax
   e:	66 0f 2f c1          	comisd xmm0,xmm1
  12:	0f 97 c0             	seta   al
  15:	31 d2                	xor    edx,edx
  17:	66 0f 2f c8          	comisd xmm1,xmm0
  1b:	0f 97 c2             	seta   dl
  1e:	29 d0                	sub    eax,edx
  20:	c3                   	ret
  21:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  25:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  2c:	00 00 00 00 

0000000000000030 <now_us>:
  30:	48 83 ec 28          	sub    rsp,0x28
  34:	bf 01 00 00 00       	mov    edi,0x1
  39:	64 48 8b 34 25 28 00 	mov    rsi,QWORD PTR fs:0x28
  40:	00 00 
  42:	48 89 74 24 18       	mov    QWORD PTR [rsp+0x18],rsi
  47:	48 89 e6             	mov    rsi,rsp
  4a:	e8 00 00 00 00       	call   4f <now_us+0x1f>
  4f:	66 0f ef c0          	pxor   xmm0,xmm0
  53:	66 0f ef c9          	pxor   xmm1,xmm1
  57:	f2 48 0f 2a 04 24    	cvtsi2sd xmm0,QWORD PTR [rsp]
  5d:	f2 48 0f 2a 4c 24 08 	cvtsi2sd xmm1,QWORD PTR [rsp+0x8]
  64:	f2 0f 59 05 00 00 00 	mulsd  xmm0,QWORD PTR [rip+0x0]        # 6c <now_us+0x3c>
  6b:	00 
  6c:	f2 0f 59 0d 00 00 00 	mulsd  xmm1,QWORD PTR [rip+0x0]        # 74 <now_us+0x44>
  73:	00 
  74:	f2 0f 58 c1          	addsd  xmm0,xmm1
  78:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  7d:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
  84:	00 00 
  86:	75 05                	jne    8d <now_us+0x5d>
  88:	48 83 c4 28          	add    rsp,0x28
  8c:	c3                   	ret
  8d:	e8 00 00 00 00       	call   92 <now_us+0x62>
  92:	0f 1f 00             	nop    DWORD PTR [rax]
  95:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  9c:	00 00 00 00 

00000000000000a0 <scan_br_pii_nodiv>:
  a0:	f3 0f 1e fa          	endbr64
  a4:	41 57                	push   r15
  a6:	66 0f ef c0          	pxor   xmm0,xmm0
  aa:	41 56                	push   r14
  ac:	41 55                	push   r13
  ae:	41 54                	push   r12
  b0:	55                   	push   rbp
  b1:	53                   	push   rbx
  b2:	48 83 ec 48          	sub    rsp,0x48
  b6:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
  bd:	00 00 
  bf:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
  c4:	31 c0                	xor    eax,eax
  c6:	48 c7 42 10 00 00 00 	mov    QWORD PTR [rdx+0x10],0x0
  cd:	00 
  ce:	0f 11 02             	movups XMMWORD PTR [rdx],xmm0
  d1:	48 85 f6             	test   rsi,rsi
  d4:	0f 84 46 02 00 00    	je     320 <scan_br_pii_nodiv+0x280>
  da:	49 89 d0             	mov    r8,rdx
  dd:	45 31 d2             	xor    r10d,r10d
  e0:	b8 ed 7f 00 00       	mov    eax,0x7fed
  e5:	48 ba ff ff ff 43 ff 	movabs rdx,0x3ffffff43ffffff
  ec:	ff ff 03 
  ef:	4a 8d 1c 17          	lea    rbx,[rdi+r10*1]
  f3:	44 0f b6 0b          	movzx  r9d,BYTE PTR [rbx]
  f7:	4d 85 d2             	test   r10,r10
  fa:	0f 85 58 0a 00 00    	jne    b58 <scan_br_pii_nodiv+0xab8>
 100:	41 0f b6 c9          	movzx  ecx,r9b
 104:	44 8d 59 d0          	lea    r11d,[rcx-0x30]
 108:	41 83 fb 09          	cmp    r11d,0x9
 10c:	0f 87 76 03 00 00    	ja     488 <scan_br_pii_nodiv+0x3e8>
 112:	4d 8d 4a 19          	lea    r9,[r10+0x19]
 116:	4c 39 ce             	cmp    rsi,r9
 119:	72 2d                	jb     148 <scan_br_pii_nodiv+0xa8>
 11b:	49 39 f1             	cmp    r9,rsi
 11e:	74 1c                	je     13c <scan_br_pii_nodiv+0x9c>
 120:	42 0f b6 4c 17 19    	movzx  ecx,BYTE PTR [rdi+r10*1+0x19]
 126:	89 cd                	mov    ebp,ecx
 128:	83 e5 df             	and    ebp,0xffffffdf
 12b:	83 ed 41             	sub    ebp,0x41
 12e:	40 80 fd 19          	cmp    bpl,0x19
 132:	76 14                	jbe    148 <scan_br_pii_nodiv+0xa8>
 134:	83 e9 30             	sub    ecx,0x30
 137:	83 f9 09             	cmp    ecx,0x9
 13a:	76 0c                	jbe    148 <scan_br_pii_nodiv+0xa8>
 13c:	42 80 7c 17 07 2d    	cmp    BYTE PTR [rdi+r10*1+0x7],0x2d
 142:	0f 84 18 09 00 00    	je     a60 <scan_br_pii_nodiv+0x9c0>
 148:	4d 8d 4a 12          	lea    r9,[r10+0x12]
 14c:	4c 39 ce             	cmp    rsi,r9
 14f:	0f 82 0b 06 00 00    	jb     760 <scan_br_pii_nodiv+0x6c0>
 155:	0f 84 f5 05 00 00    	je     750 <scan_br_pii_nodiv+0x6b0>
 15b:	42 0f b6 0c 0f       	movzx  ecx,BYTE PTR [rdi+r9*1]
 160:	89 cd                	mov    ebp,ecx
 162:	83 e5 df             	and    ebp,0xffffffdf
 165:	83 ed 41             	sub    ebp,0x41
 168:	40 80 fd 19          	cmp    bpl,0x19
 16c:	76 14                	jbe    182 <scan_br_pii_nodiv+0xe2>
 16e:	83 e9 30             	sub    ecx,0x30
 171:	83 f9 09             	cmp    ecx,0x9
 174:	76 0c                	jbe    182 <scan_br_pii_nodiv+0xe2>
 176:	42 80 7c 17 02 2e    	cmp    BYTE PTR [rdi+r10*1+0x2],0x2e
 17c:	0f 84 3e 03 00 00    	je     4c0 <scan_br_pii_nodiv+0x420>
 182:	41 83 fb 09          	cmp    r11d,0x9
 186:	0f 86 d4 05 00 00    	jbe    760 <scan_br_pii_nodiv+0x6c0>
 18c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
 190:	4d 8d 5a 01          	lea    r11,[r10+0x1]
 194:	90                   	nop
 195:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
 19c:	00 00 00 00 
 1a0:	49 39 f3             	cmp    r11,rsi
 1a3:	0f 83 77 01 00 00    	jae    320 <scan_br_pii_nodiv+0x280>
 1a9:	4a 8d 1c 1f          	lea    rbx,[rdi+r11*1]
 1ad:	44 0f b6 0b          	movzx  r9d,BYTE PTR [rbx]
 1b1:	42 0f b6 4c 1f ff    	movzx  ecx,BYTE PTR [rdi+r11*1-0x1]
 1b7:	41 89 ca             	mov    r10d,ecx
 1ba:	41 83 e2 df          	and    r10d,0xffffffdf
 1be:	41 83 ea 41          	sub    r10d,0x41
 1c2:	41 80 fa 19          	cmp    r10b,0x19
 1c6:	4d 89 da             	mov    r10,r11
 1c9:	76 0c                	jbe    1d7 <scan_br_pii_nodiv+0x137>
 1cb:	83 e9 30             	sub    ecx,0x30
 1ce:	83 f9 09             	cmp    ecx,0x9
 1d1:	0f 87 29 ff ff ff    	ja     100 <scan_br_pii_nodiv+0x60>
 1d7:	4d 8d 5a 01          	lea    r11,[r10+0x1]
 1db:	41 80 f9 28          	cmp    r9b,0x28
 1df:	0f 85 63 01 00 00    	jne    348 <scan_br_pii_nodiv+0x2a8>
 1e5:	49 8d 4a 0f          	lea    rcx,[r10+0xf]
 1e9:	48 39 ce             	cmp    rsi,rcx
 1ec:	72 b2                	jb     1a0 <scan_br_pii_nodiv+0x100>
 1ee:	48 39 f1             	cmp    rcx,rsi
 1f1:	74 10                	je     203 <scan_br_pii_nodiv+0x163>
 1f3:	46 0f b6 4c 17 0f    	movzx  r9d,BYTE PTR [rdi+r10*1+0xf]
 1f9:	41 83 e9 30          	sub    r9d,0x30
 1fd:	41 83 f9 09          	cmp    r9d,0x9
 201:	76 9d                	jbe    1a0 <scan_br_pii_nodiv+0x100>
 203:	42 80 7c 17 03 29    	cmp    BYTE PTR [rdi+r10*1+0x3],0x29
 209:	75 95                	jne    1a0 <scan_br_pii_nodiv+0x100>
 20b:	42 80 7c 17 04 20    	cmp    BYTE PTR [rdi+r10*1+0x4],0x20
 211:	75 8d                	jne    1a0 <scan_br_pii_nodiv+0x100>
 213:	42 80 7c 17 05 39    	cmp    BYTE PTR [rdi+r10*1+0x5],0x39
 219:	75 85                	jne    1a0 <scan_br_pii_nodiv+0x100>
 21b:	42 80 7c 17 0a 2d    	cmp    BYTE PTR [rdi+r10*1+0xa],0x2d
 221:	0f 85 79 ff ff ff    	jne    1a0 <scan_br_pii_nodiv+0x100>
 227:	46 0f b6 0c 1f       	movzx  r9d,BYTE PTR [rdi+r11*1]
 22c:	41 83 e9 30          	sub    r9d,0x30
 230:	41 83 f9 09          	cmp    r9d,0x9
 234:	0f 87 66 ff ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 23a:	42 0f b6 5c 17 02    	movzx  ebx,BYTE PTR [rdi+r10*1+0x2]
 240:	83 eb 30             	sub    ebx,0x30
 243:	83 fb 09             	cmp    ebx,0x9
 246:	0f 87 54 ff ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 24c:	47 8d 0c 89          	lea    r9d,[r9+r9*4]
 250:	46 8d 0c 4b          	lea    r9d,[rbx+r9*2]
 254:	48 8d 1d 00 00 00 00 	lea    rbx,[rip+0x0]        # 25b <scan_br_pii_nodiv+0x1bb>
 25b:	42 80 3c 0b 00       	cmp    BYTE PTR [rbx+r9*1],0x0
 260:	0f 84 3a ff ff ff    	je     1a0 <scan_br_pii_nodiv+0x100>
 266:	46 0f b6 4c 17 06    	movzx  r9d,BYTE PTR [rdi+r10*1+0x6]
 26c:	41 83 e9 30          	sub    r9d,0x30
 270:	41 83 f9 09          	cmp    r9d,0x9
 274:	0f 87 26 ff ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 27a:	46 0f b6 4c 17 07    	movzx  r9d,BYTE PTR [rdi+r10*1+0x7]
 280:	41 83 e9 30          	sub    r9d,0x30
 284:	41 83 f9 09          	cmp    r9d,0x9
 288:	0f 87 12 ff ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 28e:	46 0f b6 4c 17 08    	movzx  r9d,BYTE PTR [rdi+r10*1+0x8]
 294:	41 83 e9 30          	sub    r9d,0x30
 298:	41 83 f9 09          	cmp    r9d,0x9
 29c:	0f 87 fe fe ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 2a2:	46 0f b6 4c 17 09    	movzx  r9d,BYTE PTR [rdi+r10*1+0x9]
 2a8:	41 83 e9 30          	sub    r9d,0x30
 2ac:	41 83 f9 09          	cmp    r9d,0x9
 2b0:	0f 87 ea fe ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 2b6:	46 0f b6 4c 17 0b    	movzx  r9d,BYTE PTR [rdi+r10*1+0xb]
 2bc:	41 83 e9 30          	sub    r9d,0x30
 2c0:	41 83 f9 09          	cmp    r9d,0x9
 2c4:	0f 87 d6 fe ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 2ca:	46 0f b6 4c 17 0c    	movzx  r9d,BYTE PTR [rdi+r10*1+0xc]
 2d0:	41 83 e9 30          	sub    r9d,0x30
 2d4:	41 83 f9 09          	cmp    r9d,0x9
 2d8:	0f 87 c2 fe ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 2de:	46 0f b6 4c 17 0d    	movzx  r9d,BYTE PTR [rdi+r10*1+0xd]
 2e4:	41 83 e9 30          	sub    r9d,0x30
 2e8:	41 83 f9 09          	cmp    r9d,0x9
 2ec:	0f 87 ae fe ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 2f2:	46 0f b6 4c 17 0e    	movzx  r9d,BYTE PTR [rdi+r10*1+0xe]
 2f8:	41 83 e9 30          	sub    r9d,0x30
 2fc:	41 83 f9 09          	cmp    r9d,0x9
 300:	0f 87 9a fe ff ff    	ja     1a0 <scan_br_pii_nodiv+0x100>
 306:	41 83 40 10 01       	add    DWORD PTR [r8+0x10],0x1
 30b:	49 89 ca             	mov    r10,rcx
 30e:	49 39 f2             	cmp    r10,rsi
 311:	0f 82 d8 fd ff ff    	jb     ef <scan_br_pii_nodiv+0x4f>
 317:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
 31e:	00 00 
 320:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
 325:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
 32c:	00 00 
 32e:	0f 85 a3 08 00 00    	jne    bd7 <scan_br_pii_nodiv+0xb37>
 334:	48 83 c4 48          	add    rsp,0x48
 338:	5b                   	pop    rbx
 339:	5d                   	pop    rbp
 33a:	41 5c                	pop    r12
 33c:	41 5d                	pop    r13
 33e:	41 5e                	pop    r14
 340:	41 5f                	pop    r15
 342:	c3                   	ret
 343:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
 348:	41 80 f9 40          	cmp    r9b,0x40
 34c:	0f 85 4e fe ff ff    	jne    1a0 <scan_br_pii_nodiv+0x100>
 352:	4d 85 d2             	test   r10,r10
 355:	0f 84 45 fe ff ff    	je     1a0 <scan_br_pii_nodiv+0x100>
 35b:	49 8d 4a 04          	lea    rcx,[r10+0x4]
 35f:	48 39 f1             	cmp    rcx,rsi
 362:	0f 83 38 fe ff ff    	jae    1a0 <scan_br_pii_nodiv+0x100>
 368:	49 8d 5a bf          	lea    rbx,[r10-0x41]
 36c:	4c 89 d1             	mov    rcx,r10
 36f:	eb 25                	jmp    396 <scan_br_pii_nodiv+0x2f6>
 371:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
 378:	41 80 f9 2a          	cmp    r9b,0x2a
 37c:	76 42                	jbe    3c0 <scan_br_pii_nodiv+0x320>
 37e:	41 83 e9 2b          	sub    r9d,0x2b
 382:	4c 0f a3 c8          	bt     rax,r9
 386:	73 38                	jae    3c0 <scan_br_pii_nodiv+0x320>
 388:	48 39 cb             	cmp    rbx,rcx
 38b:	74 33                	je     3c0 <scan_br_pii_nodiv+0x320>
 38d:	48 85 c9             	test   rcx,rcx
 390:	0f 84 c2 06 00 00    	je     a58 <scan_br_pii_nodiv+0x9b8>
 396:	48 89 cd             	mov    rbp,rcx
 399:	48 83 e9 01          	sub    rcx,0x1
 39d:	44 0f b6 0c 0f       	movzx  r9d,BYTE PTR [rdi+rcx*1]
 3a2:	41 80 f9 39          	cmp    r9b,0x39
 3a6:	76 d0                	jbe    378 <scan_br_pii_nodiv+0x2d8>
 3a8:	41 83 e9 41          	sub    r9d,0x41
 3ac:	41 80 f9 39          	cmp    r9b,0x39
 3b0:	77 0e                	ja     3c0 <scan_br_pii_nodiv+0x320>
 3b2:	4c 0f a3 ca          	bt     rdx,r9
 3b6:	72 d0                	jb     388 <scan_br_pii_nodiv+0x2e8>
 3b8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
 3bf:	00 
 3c0:	49 39 f3             	cmp    r11,rsi
 3c3:	0f 83 57 ff ff ff    	jae    320 <scan_br_pii_nodiv+0x280>
 3c9:	4d 8d aa 80 00 00 00 	lea    r13,[r10+0x80]
 3d0:	4c 89 d9             	mov    rcx,r11
 3d3:	31 db                	xor    ebx,ebx
 3d5:	eb 36                	jmp    40d <scan_br_pii_nodiv+0x36d>
 3d7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
 3de:	00 00 
 3e0:	41 80 f9 2a          	cmp    r9b,0x2a
 3e4:	76 4a                	jbe    430 <scan_br_pii_nodiv+0x390>
 3e6:	45 8d 61 d5          	lea    r12d,[r9-0x2b]
 3ea:	4c 0f a3 e0          	bt     rax,r12
 3ee:	73 40                	jae    430 <scan_br_pii_nodiv+0x390>
 3f0:	49 39 cd             	cmp    r13,rcx
 3f3:	74 3b                	je     430 <scan_br_pii_nodiv+0x390>
 3f5:	41 80 f9 2e          	cmp    r9b,0x2e
 3f9:	41 0f 94 c1          	sete   r9b
 3fd:	48 83 c1 01          	add    rcx,0x1
 401:	45 0f b6 c9          	movzx  r9d,r9b
 405:	44 09 cb             	or     ebx,r9d
 408:	48 39 f1             	cmp    rcx,rsi
 40b:	73 23                	jae    430 <scan_br_pii_nodiv+0x390>
 40d:	44 0f b6 0c 0f       	movzx  r9d,BYTE PTR [rdi+rcx*1]
 412:	41 80 f9 39          	cmp    r9b,0x39
 416:	76 c8                	jbe    3e0 <scan_br_pii_nodiv+0x340>
 418:	45 8d 61 bf          	lea    r12d,[r9-0x41]
 41c:	41 80 fc 39          	cmp    r12b,0x39
 420:	77 0e                	ja     430 <scan_br_pii_nodiv+0x390>
 422:	4c 0f a3 e2          	bt     rdx,r12
 426:	72 c8                	jb     3f0 <scan_br_pii_nodiv+0x350>
 428:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
 42f:	00 
 430:	4d 89 d1             	mov    r9,r10
 433:	49 29 e9             	sub    r9,rbp
 436:	49 83 f9 01          	cmp    r9,0x1
 43a:	0f 86 60 fd ff ff    	jbe    1a0 <scan_br_pii_nodiv+0x100>
 440:	83 e3 01             	and    ebx,0x1
 443:	0f 84 57 fd ff ff    	je     1a0 <scan_br_pii_nodiv+0x100>
 449:	49 89 c9             	mov    r9,rcx
 44c:	4d 29 d1             	sub    r9,r10
 44f:	49 83 f9 04          	cmp    r9,0x4
 453:	0f 86 47 fd ff ff    	jbe    1a0 <scan_br_pii_nodiv+0x100>
 459:	80 7c 0f ff 2e       	cmp    BYTE PTR [rdi+rcx*1-0x1],0x2e
 45e:	0f 84 3c fd ff ff    	je     1a0 <scan_br_pii_nodiv+0x100>
 464:	41 83 40 0c 01       	add    DWORD PTR [r8+0xc],0x1
 469:	48 39 f1             	cmp    rcx,rsi
 46c:	0f 83 ae fe ff ff    	jae    320 <scan_br_pii_nodiv+0x280>
 472:	48 8d 1c 0f          	lea    rbx,[rdi+rcx*1]
 476:	49 89 cb             	mov    r11,rcx
 479:	44 0f b6 0b          	movzx  r9d,BYTE PTR [rbx]
 47d:	e9 2f fd ff ff       	jmp    1b1 <scan_br_pii_nodiv+0x111>
 482:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
 488:	83 e9 41             	sub    ecx,0x41
 48b:	83 f9 19             	cmp    ecx,0x19
 48e:	0f 87 43 fd ff ff    	ja     1d7 <scan_br_pii_nodiv+0x137>
 494:	4d 8d 4a 12          	lea    r9,[r10+0x12]
 498:	4c 39 ce             	cmp    rsi,r9
 49b:	0f 82 ef fc ff ff    	jb     190 <scan_br_pii_nodiv+0xf0>
 4a1:	0f 85 b4 fc ff ff    	jne    15b <scan_br_pii_nodiv+0xbb>
 4a7:	42 80 7c 17 02 2e    	cmp    BYTE PTR [rdi+r10*1+0x2],0x2e
 4ad:	0f 85 dd fc ff ff    	jne    190 <scan_br_pii_nodiv+0xf0>
 4b3:	66 90                	xchg   ax,ax
 4b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
 4bc:	00 00 00 00 
 4c0:	42 80 7c 17 06 2e    	cmp    BYTE PTR [rdi+r10*1+0x6],0x2e
 4c6:	0f 85 b6 fc ff ff    	jne    182 <scan_br_pii_nodiv+0xe2>
 4cc:	42 80 7c 17 0a 2f    	cmp    BYTE PTR [rdi+r10*1+0xa],0x2f
 4d2:	0f 85 aa fc ff ff    	jne    182 <scan_br_pii_nodiv+0xe2>
 4d8:	42 80 7c 17 0f 2d    	cmp    BYTE PTR [rdi+r10*1+0xf],0x2d
 4de:	0f 85 9e fc ff ff    	jne    182 <scan_br_pii_nodiv+0xe2>
 4e4:	31 c9                	xor    ecx,ecx
 4e6:	31 ed                	xor    ebp,ebp
 4e8:	49 89 f7             	mov    r15,rsi
 4eb:	41 bc 01 00 00 00    	mov    r12d,0x1
 4f1:	49 d3 e4             	shl    r12,cl
 4f4:	41 f7 c4 44 84 00 00 	test   r12d,0x8444
 4fb:	0f 85 8c 06 00 00    	jne    b8d <scan_br_pii_nodiv+0xaed>
 501:	83 f9 12             	cmp    ecx,0x12
 504:	0f 85 56 06 00 00    	jne    b60 <scan_br_pii_nodiv+0xac0>
 50a:	4c 89 fe             	mov    rsi,r15
 50d:	83 fd 0e             	cmp    ebp,0xe
 510:	0f 85 6c fc ff ff    	jne    182 <scan_br_pii_nodiv+0xe2>
 516:	0f b6 4c 24 20       	movzx  ecx,BYTE PTR [rsp+0x20]
 51b:	f3 0f 7e 54 24 21    	movq   xmm2,QWORD PTR [rsp+0x21]
 521:	66 0f ef db          	pxor   xmm3,xmm3
 525:	4c 8d 5c 24 20       	lea    r11,[rsp+0x20]
 52a:	4c 89 db             	mov    rbx,r11
 52d:	4c 8d 64 24 25       	lea    r12,[rsp+0x25]
 532:	41 89 ca             	mov    r10d,ecx
 535:	88 cd                	mov    ch,cl
 537:	66 0f 6e f9          	movd   xmm7,ecx
 53b:	f2 0f 70 c7 00       	pshuflw xmm0,xmm7,0x0
 540:	66 0f ef d0          	pxor   xmm2,xmm0
 544:	66 0f ef c0          	pxor   xmm0,xmm0
 548:	66 0f 6f ca          	movdqa xmm1,xmm2
 54c:	66 0f 60 d0          	punpcklbw xmm2,xmm0
 550:	66 0f 60 c8          	punpcklbw xmm1,xmm0
 554:	66 0f 70 d2 4e       	pshufd xmm2,xmm2,0x4e
 559:	66 0f 6f c1          	movdqa xmm0,xmm1
 55d:	66 0f 6f e1          	movdqa xmm4,xmm1
 561:	66 0f 6f ca          	movdqa xmm1,xmm2
 565:	66 0f 61 c3          	punpcklwd xmm0,xmm3
 569:	66 0f 61 d3          	punpcklwd xmm2,xmm3
 56d:	66 0f 61 cb          	punpcklwd xmm1,xmm3
 571:	66 0f 61 e3          	punpcklwd xmm4,xmm3
 575:	66 0f 70 c0 4e       	pshufd xmm0,xmm0,0x4e
 57a:	66 0f 70 d2 4e       	pshufd xmm2,xmm2,0x4e
 57f:	66 0f eb d1          	por    xmm2,xmm1
 583:	66 0f eb c4          	por    xmm0,xmm4
 587:	66 0f eb c2          	por    xmm0,xmm2
 58b:	66 0f 6f c8          	movdqa xmm1,xmm0
 58f:	66 0f 73 d1 20       	psrlq  xmm1,0x20
 594:	66 0f eb c1          	por    xmm0,xmm1
 598:	66 0f 7e c1          	movd   ecx,xmm0
 59c:	0f b6 6b 09          	movzx  ebp,BYTE PTR [rbx+0x9]
 5a0:	48 83 c3 01          	add    rbx,0x1
 5a4:	44 31 d5             	xor    ebp,r10d
 5a7:	40 0f b6 ed          	movzx  ebp,bpl
 5ab:	09 e9                	or     ecx,ebp
 5ad:	49 39 dc             	cmp    r12,rbx
 5b0:	75 ea                	jne    59c <scan_br_pii_nodiv+0x4fc>
 5b2:	85 c9                	test   ecx,ecx
 5b4:	0f 84 13 06 00 00    	je     bcd <scan_br_pii_nodiv+0xb2d>
 5ba:	66 0f ef c9          	pxor   xmm1,xmm1
 5be:	66 0f ef e4          	pxor   xmm4,xmm4
 5c2:	bb 08 00 00 00       	mov    ebx,0x8
 5c7:	49 89 f7             	mov    r15,rsi
 5ca:	f3 0f 7e 44 24 20    	movq   xmm0,QWORD PTR [rsp+0x20]
 5d0:	4c 8d 2d 00 00 00 00 	lea    r13,[rip+0x0]        # 5d7 <scan_br_pii_nodiv+0x537>
 5d7:	f3 0f 7e 1d 00 00 00 	movq   xmm3,QWORD PTR [rip+0x0]        # 5df <scan_br_pii_nodiv+0x53f>
 5de:	00 
 5df:	4c 8d 25 00 00 00 00 	lea    r12,[rip+0x0]        # 5e6 <scan_br_pii_nodiv+0x546>
 5e6:	66 0f 6f e8          	movdqa xmm5,xmm0
 5ea:	66 0f 60 c1          	punpcklbw xmm0,xmm1
 5ee:	66 0f 60 e9          	punpcklbw xmm5,xmm1
 5f2:	66 0f 70 c0 4e       	pshufd xmm0,xmm0,0x4e
 5f7:	f3 0f 7e 0d 00 00 00 	movq   xmm1,QWORD PTR [rip+0x0]        # 5ff <scan_br_pii_nodiv+0x55f>
 5fe:	00 
 5ff:	66 0f d5 d8          	pmullw xmm3,xmm0
 603:	66 0f d5 cd          	pmullw xmm1,xmm5
 607:	66 0f 6f f1          	movdqa xmm6,xmm1
 60b:	66 0f 6f d1          	movdqa xmm2,xmm1
 60f:	66 0f 6f cb          	movdqa xmm1,xmm3
 613:	66 0f 61 f4          	punpcklwd xmm6,xmm4
 617:	66 0f 61 cc          	punpcklwd xmm1,xmm4
 61b:	66 0f 61 d4          	punpcklwd xmm2,xmm4
 61f:	66 0f 70 c9 4e       	pshufd xmm1,xmm1,0x4e
 624:	66 0f 70 f6 4e       	pshufd xmm6,xmm6,0x4e
 629:	66 0f 61 dc          	punpcklwd xmm3,xmm4
 62d:	66 0f fe d9          	paddd  xmm3,xmm1
 631:	66 0f fe d6          	paddd  xmm2,xmm6
 635:	f3 0f 7e 0d 00 00 00 	movq   xmm1,QWORD PTR [rip+0x0]        # 63d <scan_br_pii_nodiv+0x59d>
 63c:	00 
 63d:	66 0f d5 cd          	pmullw xmm1,xmm5
 641:	66 0f fe d3          	paddd  xmm2,xmm3
 645:	f3 0f 7e 1d 00 00 00 	movq   xmm3,QWORD PTR [rip+0x0]        # 64d <scan_br_pii_nodiv+0x5ad>
 64c:	00 
 64d:	66 0f d5 d8          	pmullw xmm3,xmm0
 651:	66 0f 6f e9          	movdqa xmm5,xmm1
 655:	66 0f 61 cc          	punpcklwd xmm1,xmm4
 659:	66 0f 6f c1          	movdqa xmm0,xmm1
 65d:	66 0f 61 ec          	punpcklwd xmm5,xmm4
 661:	66 0f 70 ed 4e       	pshufd xmm5,xmm5,0x4e
 666:	66 0f 6f cb          	movdqa xmm1,xmm3
 66a:	66 0f 61 dc          	punpcklwd xmm3,xmm4
 66e:	66 0f fe c5          	paddd  xmm0,xmm5
 672:	66 0f 61 cc          	punpcklwd xmm1,xmm4
 676:	66 0f 70 c9 4e       	pshufd xmm1,xmm1,0x4e
 67b:	66 0f fe d9          	paddd  xmm3,xmm1
 67f:	66 0f 6f ca          	movdqa xmm1,xmm2
 683:	66 0f 73 d1 20       	psrlq  xmm1,0x20
 688:	66 0f fe d1          	paddd  xmm2,xmm1
 68c:	66 0f fe c3          	paddd  xmm0,xmm3
 690:	66 0f 7e d1          	movd   ecx,xmm2
 694:	66 0f 6f c8          	movdqa xmm1,xmm0
 698:	66 0f 73 d1 20       	psrlq  xmm1,0x20
 69d:	66 0f fe c1          	paddd  xmm0,xmm1
 6a1:	66 41 0f 7e c2       	movd   r10d,xmm0
 6a6:	41 0f b6 34 1b       	movzx  esi,BYTE PTR [r11+rbx*1]
 6ab:	41 0f b6 6c 1d 00    	movzx  ebp,BYTE PTR [r13+rbx*1+0x0]
 6b1:	0f af ee             	imul   ebp,esi
 6b4:	01 e9                	add    ecx,ebp
 6b6:	41 0f b6 2c 1c       	movzx  ebp,BYTE PTR [r12+rbx*1]
 6bb:	48 83 c3 01          	add    rbx,0x1
 6bf:	0f af ee             	imul   ebp,esi
 6c2:	41 01 ea             	add    r10d,ebp
 6c5:	48 83 fb 0c          	cmp    rbx,0xc
 6c9:	75 db                	jne    6a6 <scan_br_pii_nodiv+0x606>
 6cb:	44 69 d9 a3 0b 00 00 	imul   r11d,ecx,0xba3
 6d2:	41 89 cd             	mov    r13d,ecx
 6d5:	bd 0b 00 00 00       	mov    ebp,0xb
 6da:	4c 89 fe             	mov    rsi,r15
 6dd:	29 cd                	sub    ebp,ecx
 6df:	41 c1 eb 0f          	shr    r11d,0xf
 6e3:	43 8d 1c 9b          	lea    ebx,[r11+r11*4]
 6e7:	45 8d 24 5b          	lea    r12d,[r11+rbx*2]
 6eb:	31 db                	xor    ebx,ebx
 6ed:	45 29 e5             	sub    r13d,r12d
 6f0:	42 8d 4c 25 00       	lea    ecx,[rbp+r12*1+0x0]
 6f5:	0f b6 6c 24 2c       	movzx  ebp,BYTE PTR [rsp+0x2c]
 6fa:	41 83 fd 01          	cmp    r13d,0x1
 6fe:	0f 46 cb             	cmovbe ecx,ebx
 701:	39 cd                	cmp    ebp,ecx
 703:	0f 85 c4 04 00 00    	jne    bcd <scan_br_pii_nodiv+0xb2d>
 709:	41 8d 2c 6a          	lea    ebp,[r10+rbp*2]
 70d:	b9 0b 00 00 00       	mov    ecx,0xb
 712:	44 69 d5 a3 0b 00 00 	imul   r10d,ebp,0xba3
 719:	41 89 ec             	mov    r12d,ebp
 71c:	29 e9                	sub    ecx,ebp
 71e:	41 c1 ea 0f          	shr    r10d,0xf
 722:	45 6b d2 0b          	imul   r10d,r10d,0xb
 726:	45 29 d4             	sub    r12d,r10d
 729:	44 01 d1             	add    ecx,r10d
 72c:	44 0f b6 54 24 2d    	movzx  r10d,BYTE PTR [rsp+0x2d]
 732:	41 83 fc 01          	cmp    r12d,0x1
 736:	0f 46 cb             	cmovbe ecx,ebx
 739:	41 39 ca             	cmp    r10d,ecx
 73c:	0f 85 8b 04 00 00    	jne    bcd <scan_br_pii_nodiv+0xb2d>
 742:	41 83 40 04 01       	add    DWORD PTR [r8+0x4],0x1
 747:	4d 89 ca             	mov    r10,r9
 74a:	e9 bf fb ff ff       	jmp    30e <scan_br_pii_nodiv+0x26e>
 74f:	90                   	nop
 750:	42 80 7c 17 02 2e    	cmp    BYTE PTR [rdi+r10*1+0x2],0x2e
 756:	0f 84 64 fd ff ff    	je     4c0 <scan_br_pii_nodiv+0x420>
 75c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
 760:	49 8d 4a 0e          	lea    rcx,[r10+0xe]
 764:	48 39 ce             	cmp    rsi,rcx
 767:	0f 82 23 fa ff ff    	jb     190 <scan_br_pii_nodiv+0xf0>
 76d:	74 29                	je     798 <scan_br_pii_nodiv+0x6f8>
 76f:	46 0f b6 4c 17 0e    	movzx  r9d,BYTE PTR [rdi+r10*1+0xe]
 775:	45 89 cb             	mov    r11d,r9d
 778:	41 83 e3 df          	and    r11d,0xffffffdf
 77c:	41 83 eb 41          	sub    r11d,0x41
 780:	41 80 fb 19          	cmp    r11b,0x19
 784:	0f 86 06 fa ff ff    	jbe    190 <scan_br_pii_nodiv+0xf0>
 78a:	41 83 e9 30          	sub    r9d,0x30
 78e:	41 83 f9 09          	cmp    r9d,0x9
 792:	0f 86 f8 f9 ff ff    	jbe    190 <scan_br_pii_nodiv+0xf0>
 798:	42 80 7c 17 03 2e    	cmp    BYTE PTR [rdi+r10*1+0x3],0x2e
 79e:	0f 85 ec f9 ff ff    	jne    190 <scan_br_pii_nodiv+0xf0>
 7a4:	42 80 7c 17 07 2e    	cmp    BYTE PTR [rdi+r10*1+0x7],0x2e
 7aa:	0f 85 e0 f9 ff ff    	jne    190 <scan_br_pii_nodiv+0xf0>
 7b0:	42 80 7c 17 0b 2d    	cmp    BYTE PTR [rdi+r10*1+0xb],0x2d
 7b6:	0f 85 d4 f9 ff ff    	jne    190 <scan_br_pii_nodiv+0xf0>
 7bc:	45 31 db             	xor    r11d,r11d
 7bf:	45 31 c9             	xor    r9d,r9d
 7c2:	41 bd 88 08 00 00    	mov    r13d,0x888
 7c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
 7cf:	00 
 7d0:	4d 0f a3 dd          	bt     r13,r11
 7d4:	72 25                	jb     7fb <scan_br_pii_nodiv+0x75b>
 7d6:	46 0f b6 24 1b       	movzx  r12d,BYTE PTR [rbx+r11*1]
 7db:	44 89 e5             	mov    ebp,r12d
 7de:	41 83 ec 30          	sub    r12d,0x30
 7e2:	41 83 fc 09          	cmp    r12d,0x9
 7e6:	0f 87 a4 f9 ff ff    	ja     190 <scan_br_pii_nodiv+0xf0>
 7ec:	4d 63 e1             	movsxd r12,r9d
 7ef:	83 ed 30             	sub    ebp,0x30
 7f2:	41 83 c1 01          	add    r9d,0x1
 7f6:	42 88 6c 24 20       	mov    BYTE PTR [rsp+r12*1+0x20],bpl
 7fb:	49 83 c3 01          	add    r11,0x1
 7ff:	49 83 fb 0e          	cmp    r11,0xe
 803:	75 cb                	jne    7d0 <scan_br_pii_nodiv+0x730>
 805:	41 83 f9 0b          	cmp    r9d,0xb
 809:	0f 85 81 f9 ff ff    	jne    190 <scan_br_pii_nodiv+0xf0>
 80f:	0f b6 5c 24 20       	movzx  ebx,BYTE PTR [rsp+0x20]
 814:	66 0f ef db          	pxor   xmm3,xmm3
 818:	f3 0f 7e 54 24 21    	movq   xmm2,QWORD PTR [rsp+0x21]
 81e:	44 0f b6 64 24 2a    	movzx  r12d,BYTE PTR [rsp+0x2a]
 824:	41 89 da             	mov    r10d,ebx
 827:	88 df                	mov    bh,bl
 829:	66 0f 6e fb          	movd   xmm7,ebx
 82d:	0f b6 5c 24 29       	movzx  ebx,BYTE PTR [rsp+0x29]
 832:	45 89 d3             	mov    r11d,r10d
 835:	45 31 e2             	xor    r10d,r12d
 838:	f2 0f 70 c7 00       	pshuflw xmm0,xmm7,0x0
 83d:	66 0f ef d0          	pxor   xmm2,xmm0
 841:	66 0f ef c0          	pxor   xmm0,xmm0
 845:	41 31 db             	xor    r11d,ebx
 848:	66 0f 6f ca          	movdqa xmm1,xmm2
 84c:	66 0f 60 d0          	punpcklbw xmm2,xmm0
 850:	45 09 d3             	or     r11d,r10d
 853:	66 0f 60 c8          	punpcklbw xmm1,xmm0
 857:	66 0f 70 d2 4e       	pshufd xmm2,xmm2,0x4e
 85c:	45 0f b6 db          	movzx  r11d,r11b
 860:	66 0f 6f c1          	movdqa xmm0,xmm1
 864:	66 0f 6f e1          	movdqa xmm4,xmm1
 868:	66 0f 6f ca          	movdqa xmm1,xmm2
 86c:	66 0f 61 c3          	punpcklwd xmm0,xmm3
 870:	66 0f 61 d3          	punpcklwd xmm2,xmm3
 874:	66 0f 61 cb          	punpcklwd xmm1,xmm3
 878:	66 0f 61 e3          	punpcklwd xmm4,xmm3
 87c:	66 0f 70 c0 4e       	pshufd xmm0,xmm0,0x4e
 881:	66 0f 70 d2 4e       	pshufd xmm2,xmm2,0x4e
 886:	66 0f eb d1          	por    xmm2,xmm1
 88a:	66 0f eb c4          	por    xmm0,xmm4
 88e:	66 0f eb c2          	por    xmm0,xmm2
 892:	66 0f 6f c8          	movdqa xmm1,xmm0
 896:	66 0f 73 d1 20       	psrlq  xmm1,0x20
 89b:	66 0f eb c1          	por    xmm0,xmm1
 89f:	66 41 0f 7e c2       	movd   r10d,xmm0
 8a4:	45 09 d3             	or     r11d,r10d
 8a7:	0f 84 16 03 00 00    	je     bc3 <scan_br_pii_nodiv+0xb23>
 8ad:	f3 0f 7e 4c 24 20    	movq   xmm1,QWORD PTR [rsp+0x20]
 8b3:	66 0f ef c0          	pxor   xmm0,xmm0
 8b7:	66 0f ef e4          	pxor   xmm4,xmm4
 8bb:	66 0f 6f 35 00 00 00 	movdqa xmm6,XMMWORD PTR [rip+0x0]        # 8c3 <scan_br_pii_nodiv+0x823>
 8c2:	00 
 8c3:	44 0f b6 74 24 28    	movzx  r14d,BYTE PTR [rsp+0x28]
 8c9:	66 0f 60 c9          	punpcklbw xmm1,xmm1
 8cd:	66 0f 6f d1          	movdqa xmm2,xmm1
 8d1:	66 0f 68 c8          	punpckhbw xmm1,xmm0
 8d5:	47 8d 1c 36          	lea    r11d,[r14+r14*1]
 8d9:	66 0f 60 d0          	punpcklbw xmm2,xmm0
 8dd:	66 0f 6f c2          	movdqa xmm0,xmm2
 8e1:	66 0f 69 d4          	punpckhwd xmm2,xmm4
 8e5:	66 0f 61 c4          	punpcklwd xmm0,xmm4
 8e9:	66 0f 6f e8          	movdqa xmm5,xmm0
 8ed:	66 0f 6f d8          	movdqa xmm3,xmm0
 8f1:	66 0f f4 ee          	pmuludq xmm5,xmm6
 8f5:	66 0f 73 d3 20       	psrlq  xmm3,0x20
 8fa:	66 0f 73 d6 20       	psrlq  xmm6,0x20
 8ff:	66 0f f4 de          	pmuludq xmm3,xmm6
 903:	66 0f 70 c5 08       	pshufd xmm0,xmm5,0x8
 908:	66 0f 6f 2d 00 00 00 	movdqa xmm5,XMMWORD PTR [rip+0x0]        # 910 <scan_br_pii_nodiv+0x870>
 90f:	00 
 910:	66 0f 70 db 08       	pshufd xmm3,xmm3,0x8
 915:	66 0f 62 c3          	punpckldq xmm0,xmm3
 919:	66 0f 6f da          	movdqa xmm3,xmm2
 91d:	66 0f f4 dd          	pmuludq xmm3,xmm5
 921:	66 0f 73 d2 20       	psrlq  xmm2,0x20
 926:	66 0f 73 d5 20       	psrlq  xmm5,0x20
 92b:	66 0f f4 d5          	pmuludq xmm2,xmm5
 92f:	66 0f 6f 2d 00 00 00 	movdqa xmm5,XMMWORD PTR [rip+0x0]        # 937 <scan_br_pii_nodiv+0x897>
 936:	00 
 937:	66 0f 70 db 08       	pshufd xmm3,xmm3,0x8
 93c:	66 0f 70 d2 08       	pshufd xmm2,xmm2,0x8
 941:	66 0f 62 da          	punpckldq xmm3,xmm2
 945:	66 0f 6f d1          	movdqa xmm2,xmm1
 949:	66 0f 69 cc          	punpckhwd xmm1,xmm4
 94d:	66 0f 61 d4          	punpcklwd xmm2,xmm4
 951:	66 0f fe c3          	paddd  xmm0,xmm3
 955:	66 0f 6f 25 00 00 00 	movdqa xmm4,XMMWORD PTR [rip+0x0]        # 95d <scan_br_pii_nodiv+0x8bd>
 95c:	00 
 95d:	66 0f 6f da          	movdqa xmm3,xmm2
 961:	66 0f 73 d2 20       	psrlq  xmm2,0x20
 966:	66 0f f4 dd          	pmuludq xmm3,xmm5
 96a:	66 0f 73 d5 20       	psrlq  xmm5,0x20
 96f:	66 0f f4 d5          	pmuludq xmm2,xmm5
 973:	66 0f 70 db 08       	pshufd xmm3,xmm3,0x8
 978:	66 0f 70 d2 08       	pshufd xmm2,xmm2,0x8
 97d:	66 0f 62 da          	punpckldq xmm3,xmm2
 981:	66 0f 6f d1          	movdqa xmm2,xmm1
 985:	66 0f f4 d4          	pmuludq xmm2,xmm4
 989:	66 0f 73 d1 20       	psrlq  xmm1,0x20
 98e:	66 0f 73 d4 20       	psrlq  xmm4,0x20
 993:	66 0f f4 cc          	pmuludq xmm1,xmm4
 997:	66 0f 70 d2 08       	pshufd xmm2,xmm2,0x8
 99c:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
 9a1:	66 0f 62 d1          	punpckldq xmm2,xmm1
 9a5:	66 0f fe da          	paddd  xmm3,xmm2
 9a9:	66 0f fe c3          	paddd  xmm0,xmm3
 9ad:	66 0f 70 c8 55       	pshufd xmm1,xmm0,0x55
 9b2:	66 41 0f 7e ca       	movd   r10d,xmm1
 9b7:	66 0f 70 c8 ff       	pshufd xmm1,xmm0,0xff
 9bc:	66 0f 7e cd          	movd   ebp,xmm1
 9c0:	41 01 ea             	add    r10d,ebp
 9c3:	45 01 da             	add    r10d,r11d
 9c6:	41 69 ea a3 0b 00 00 	imul   ebp,r10d,0xba3
 9cd:	45 89 d7             	mov    r15d,r10d
 9d0:	c1 ed 0f             	shr    ebp,0xf
 9d3:	44 8d 6c ad 00       	lea    r13d,[rbp+rbp*4+0x0]
 9d8:	42 8d 6c 6d 00       	lea    ebp,[rbp+r13*2+0x0]
 9dd:	45 89 cd             	mov    r13d,r9d
 9e0:	41 29 ef             	sub    r15d,ebp
 9e3:	45 29 d5             	sub    r13d,r10d
 9e6:	45 8d 54 2d 00       	lea    r10d,[r13+rbp*1+0x0]
 9eb:	41 83 ff 01          	cmp    r15d,0x1
 9ef:	41 bf 00 00 00 00    	mov    r15d,0x0
 9f5:	45 0f 46 d7          	cmovbe r10d,r15d
 9f9:	44 39 d3             	cmp    ebx,r10d
 9fc:	0f 85 c1 01 00 00    	jne    bc3 <scan_br_pii_nodiv+0xb23>
 a02:	47 8d 14 1e          	lea    r10d,[r14+r11*1]
 a06:	66 41 0f 7e c3       	movd   r11d,xmm0
 a0b:	66 0f 6a c0          	punpckhdq xmm0,xmm0
 a0f:	66 0f 7e c5          	movd   ebp,xmm0
 a13:	41 01 eb             	add    r11d,ebp
 a16:	45 01 da             	add    r10d,r11d
 a19:	45 8d 1c 5a          	lea    r11d,[r10+rbx*2]
 a1d:	45 69 d3 a3 0b 00 00 	imul   r10d,r11d,0xba3
 a24:	45 29 d9             	sub    r9d,r11d
 a27:	41 c1 ea 0f          	shr    r10d,0xf
 a2b:	43 8d 1c 92          	lea    ebx,[r10+r10*4]
 a2f:	45 8d 14 5a          	lea    r10d,[r10+rbx*2]
 a33:	44 89 db             	mov    ebx,r11d
 a36:	44 29 d3             	sub    ebx,r10d
 a39:	45 01 d1             	add    r9d,r10d
 a3c:	83 fb 01             	cmp    ebx,0x1
 a3f:	45 0f 46 cf          	cmovbe r9d,r15d
 a43:	45 39 cc             	cmp    r12d,r9d
 a46:	0f 85 77 01 00 00    	jne    bc3 <scan_br_pii_nodiv+0xb23>
 a4c:	41 83 00 01          	add    DWORD PTR [r8],0x1
 a50:	e9 b6 f8 ff ff       	jmp    30b <scan_br_pii_nodiv+0x26b>
 a55:	0f 1f 00             	nop    DWORD PTR [rax]
 a58:	31 ed                	xor    ebp,ebp
 a5a:	e9 61 f9 ff ff       	jmp    3c0 <scan_br_pii_nodiv+0x320>
 a5f:	90                   	nop
 a60:	42 80 7c 17 0a 2e    	cmp    BYTE PTR [rdi+r10*1+0xa],0x2e
 a66:	0f 85 dc f6 ff ff    	jne    148 <scan_br_pii_nodiv+0xa8>
 a6c:	42 80 7c 17 0f 2e    	cmp    BYTE PTR [rdi+r10*1+0xf],0x2e
 a72:	0f 85 d0 f6 ff ff    	jne    148 <scan_br_pii_nodiv+0xa8>
 a78:	42 80 7c 17 11 2e    	cmp    BYTE PTR [rdi+r10*1+0x11],0x2e
 a7e:	0f 85 c4 f6 ff ff    	jne    148 <scan_br_pii_nodiv+0xa8>
 a84:	42 80 7c 17 14 2e    	cmp    BYTE PTR [rdi+r10*1+0x14],0x2e
 a8a:	0f 85 b8 f6 ff ff    	jne    148 <scan_br_pii_nodiv+0xa8>
 a90:	31 c9                	xor    ecx,ecx
 a92:	31 ed                	xor    ebp,ebp
 a94:	41 bc 01 00 00 00    	mov    r12d,0x1
 a9a:	49 d3 e4             	shl    r12,cl
 a9d:	41 f7 c4 80 84 12 00 	test   r12d,0x128480
 aa4:	0f 85 10 01 00 00    	jne    bba <scan_br_pii_nodiv+0xb1a>
 aaa:	83 f9 19             	cmp    ecx,0x19
 aad:	0f 85 e3 00 00 00    	jne    b96 <scan_br_pii_nodiv+0xaf6>
 ab3:	83 fd 14             	cmp    ebp,0x14
 ab6:	0f 85 8c f6 ff ff    	jne    148 <scan_br_pii_nodiv+0xa8>
 abc:	8b 0c 24             	mov    ecx,DWORD PTR [rsp]
 abf:	4c 8d 54 24 20       	lea    r10,[rsp+0x20]
 ac4:	48 8d 5c 24 34       	lea    rbx,[rsp+0x34]
 ac9:	89 4c 24 20          	mov    DWORD PTR [rsp+0x20],ecx
 acd:	8b 4c 24 03          	mov    ecx,DWORD PTR [rsp+0x3]
 ad1:	89 4c 24 23          	mov    DWORD PTR [rsp+0x23],ecx
 ad5:	48 8b 4c 24 09       	mov    rcx,QWORD PTR [rsp+0x9]
 ada:	48 89 4c 24 27       	mov    QWORD PTR [rsp+0x27],rcx
 adf:	8b 4c 24 10          	mov    ecx,DWORD PTR [rsp+0x10]
 ae3:	89 4c 24 2e          	mov    DWORD PTR [rsp+0x2e],ecx
 ae7:	0f b7 4c 24 07       	movzx  ecx,WORD PTR [rsp+0x7]
 aec:	66 89 4c 24 32       	mov    WORD PTR [rsp+0x32],cx
 af1:	31 c9                	xor    ecx,ecx
 af3:	45 0f b6 1a          	movzx  r11d,BYTE PTR [r10]
 af7:	41 0f b6 6a 01       	movzx  ebp,BYTE PTR [r10+0x1]
 afc:	8d 0c c9             	lea    ecx,[rcx+rcx*8]
 aff:	49 83 c2 04          	add    r10,0x4
 b03:	6b ed 64             	imul   ebp,ebp,0x64
 b06:	45 69 db e8 03 00 00 	imul   r11d,r11d,0x3e8
 b0d:	41 01 eb             	add    r11d,ebp
 b10:	41 0f b6 6a ff       	movzx  ebp,BYTE PTR [r10-0x1]
 b15:	41 01 eb             	add    r11d,ebp
 b18:	41 0f b6 6a fe       	movzx  ebp,BYTE PTR [r10-0x2]
 b1d:	8d 6c ad 00          	lea    ebp,[rbp+rbp*4+0x0]
 b21:	45 8d 1c 6b          	lea    r11d,[r11+rbp*2]
 b25:	44 01 d9             	add    ecx,r11d
 b28:	44 69 d9 e9 a8 00 00 	imul   r11d,ecx,0xa8e9
 b2f:	41 c1 eb 16          	shr    r11d,0x16
 b33:	45 6b db 61          	imul   r11d,r11d,0x61
 b37:	44 29 d9             	sub    ecx,r11d
 b3a:	4c 39 d3             	cmp    rbx,r10
 b3d:	75 b4                	jne    af3 <scan_br_pii_nodiv+0xa53>
 b3f:	83 e9 01             	sub    ecx,0x1
 b42:	0f 85 85 00 00 00    	jne    bcd <scan_br_pii_nodiv+0xb2d>
 b48:	41 83 40 08 01       	add    DWORD PTR [r8+0x8],0x1
 b4d:	e9 f5 fb ff ff       	jmp    747 <scan_br_pii_nodiv+0x6a7>
 b52:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
 b58:	4d 89 d3             	mov    r11,r10
 b5b:	e9 51 f6 ff ff       	jmp    1b1 <scan_br_pii_nodiv+0x111>
 b60:	0f b6 34 0b          	movzx  esi,BYTE PTR [rbx+rcx*1]
 b64:	41 89 f4             	mov    r12d,esi
 b67:	44 8d 76 d0          	lea    r14d,[rsi-0x30]
 b6b:	83 fd 0b             	cmp    ebp,0xb
 b6e:	7f 08                	jg     b78 <scan_br_pii_nodiv+0xad8>
 b70:	83 ee 41             	sub    esi,0x41
 b73:	83 fe 19             	cmp    esi,0x19
 b76:	76 06                	jbe    b7e <scan_br_pii_nodiv+0xade>
 b78:	41 83 fe 09          	cmp    r14d,0x9
 b7c:	77 5e                	ja     bdc <scan_br_pii_nodiv+0xb3c>
 b7e:	48 63 f5             	movsxd rsi,ebp
 b81:	41 83 ec 30          	sub    r12d,0x30
 b85:	83 c5 01             	add    ebp,0x1
 b88:	44 88 64 34 20       	mov    BYTE PTR [rsp+rsi*1+0x20],r12b
 b8d:	48 83 c1 01          	add    rcx,0x1
 b91:	e9 55 f9 ff ff       	jmp    4eb <scan_br_pii_nodiv+0x44b>
 b96:	44 0f b6 3c 0b       	movzx  r15d,BYTE PTR [rbx+rcx*1]
 b9b:	45 89 fc             	mov    r12d,r15d
 b9e:	41 83 ef 30          	sub    r15d,0x30
 ba2:	41 83 ff 09          	cmp    r15d,0x9
 ba6:	0f 87 9c f5 ff ff    	ja     148 <scan_br_pii_nodiv+0xa8>
 bac:	4c 63 f5             	movsxd r14,ebp
 baf:	41 83 ec 30          	sub    r12d,0x30
 bb3:	83 c5 01             	add    ebp,0x1
 bb6:	46 88 24 34          	mov    BYTE PTR [rsp+r14*1],r12b
 bba:	48 83 c1 01          	add    rcx,0x1
 bbe:	e9 d1 fe ff ff       	jmp    a94 <scan_br_pii_nodiv+0x9f4>
 bc3:	41 83 40 14 01       	add    DWORD PTR [r8+0x14],0x1
 bc8:	e9 3e f7 ff ff       	jmp    30b <scan_br_pii_nodiv+0x26b>
 bcd:	41 83 40 14 01       	add    DWORD PTR [r8+0x14],0x1
 bd2:	e9 70 fb ff ff       	jmp    747 <scan_br_pii_nodiv+0x6a7>
 bd7:	e8 00 00 00 00       	call   bdc <scan_br_pii_nodiv+0xb3c>
 bdc:	4c 89 fe             	mov    rsi,r15
 bdf:	e9 9e f5 ff ff       	jmp    182 <scan_br_pii_nodiv+0xe2>
 be4:	90                   	nop
 be5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
 bec:	00 00 00 00 

0000000000000bf0 <scan_br_pii_format_only>:
 bf0:	f3 0f 1e fa          	endbr64
 bf4:	66 0f ef c0          	pxor   xmm0,xmm0
 bf8:	48 c7 42 10 00 00 00 	mov    QWORD PTR [rdx+0x10],0x0
 bff:	00 
 c00:	49 89 d1             	mov    r9,rdx
 c03:	31 c0                	xor    eax,eax
 c05:	0f 11 02             	movups XMMWORD PTR [rdx],xmm0
 c08:	48 85 f6             	test   rsi,rsi
 c0b:	75 4c                	jne    c59 <scan_br_pii_format_only+0x69>
 c0d:	c3                   	ret
 c0e:	66 90                	xchg   ax,ax
 c10:	48 8d 50 19          	lea    rdx,[rax+0x19]
 c14:	48 39 d6             	cmp    rsi,rdx
 c17:	0f 83 bb 00 00 00    	jae    cd8 <scan_br_pii_format_only+0xe8>
 c1d:	48 8d 50 12          	lea    rdx,[rax+0x12]
 c21:	48 39 d6             	cmp    rsi,rdx
 c24:	72 0b                	jb     c31 <scan_br_pii_format_only+0x41>
 c26:	80 7c 07 02 2e       	cmp    BYTE PTR [rdi+rax*1+0x2],0x2e
 c2b:	0f 84 ff 00 00 00    	je     d30 <scan_br_pii_format_only+0x140>
 c31:	48 8d 50 0e          	lea    rdx,[rax+0xe]
 c35:	48 39 d6             	cmp    rsi,rdx
 c38:	72 16                	jb     c50 <scan_br_pii_format_only+0x60>
 c3a:	80 7c 07 03 2e       	cmp    BYTE PTR [rdi+rax*1+0x3],0x2e
 c3f:	0f 84 43 01 00 00    	je     d88 <scan_br_pii_format_only+0x198>
 c45:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
 c4c:	00 00 00 00 
 c50:	48 83 c0 01          	add    rax,0x1
 c54:	48 39 f0             	cmp    rax,rsi
 c57:	73 78                	jae    cd1 <scan_br_pii_format_only+0xe1>
 c59:	0f b6 14 07          	movzx  edx,BYTE PTR [rdi+rax*1]
 c5d:	44 8d 42 d0          	lea    r8d,[rdx-0x30]
 c61:	89 d1                	mov    ecx,edx
 c63:	41 83 f8 09          	cmp    r8d,0x9
 c67:	76 a7                	jbe    c10 <scan_br_pii_format_only+0x20>
 c69:	83 ea 41             	sub    edx,0x41
 c6c:	83 fa 19             	cmp    edx,0x19
 c6f:	0f 86 a3 00 00 00    	jbe    d18 <scan_br_pii_format_only+0x128>
 c75:	80 f9 28             	cmp    cl,0x28
 c78:	75 36                	jne    cb0 <scan_br_pii_format_only+0xc0>
 c7a:	48 8d 50 0f          	lea    rdx,[rax+0xf]
 c7e:	48 39 d6             	cmp    rsi,rdx
 c81:	72 cd                	jb     c50 <scan_br_pii_format_only+0x60>
 c83:	80 7c 07 03 29       	cmp    BYTE PTR [rdi+rax*1+0x3],0x29
 c88:	75 c6                	jne    c50 <scan_br_pii_format_only+0x60>
 c8a:	80 7c 07 04 20       	cmp    BYTE PTR [rdi+rax*1+0x4],0x20
 c8f:	75 bf                	jne    c50 <scan_br_pii_format_only+0x60>
 c91:	80 7c 07 05 39       	cmp    BYTE PTR [rdi+rax*1+0x5],0x39
 c96:	75 b8                	jne    c50 <scan_br_pii_format_only+0x60>
 c98:	80 7c 07 0a 2d       	cmp    BYTE PTR [rdi+rax*1+0xa],0x2d
 c9d:	75 b1                	jne    c50 <scan_br_pii_format_only+0x60>
 c9f:	41 83 41 10 01       	add    DWORD PTR [r9+0x10],0x1
 ca4:	48 89 d0             	mov    rax,rdx
 ca7:	eb ab                	jmp    c54 <scan_br_pii_format_only+0x64>
 ca9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
 cb0:	80 f9 40             	cmp    cl,0x40
 cb3:	75 9b                	jne    c50 <scan_br_pii_format_only+0x60>
 cb5:	48 85 c0             	test   rax,rax
 cb8:	74 96                	je     c50 <scan_br_pii_format_only+0x60>
 cba:	48 8d 50 04          	lea    rdx,[rax+0x4]
 cbe:	48 39 f2             	cmp    rdx,rsi
 cc1:	73 8d                	jae    c50 <scan_br_pii_format_only+0x60>
 cc3:	48 83 c0 01          	add    rax,0x1
 cc7:	41 83 41 0c 01       	add    DWORD PTR [r9+0xc],0x1
 ccc:	48 39 f0             	cmp    rax,rsi
 ccf:	72 88                	jb     c59 <scan_br_pii_format_only+0x69>
 cd1:	c3                   	ret
 cd2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
 cd8:	80 7c 07 07 2d       	cmp    BYTE PTR [rdi+rax*1+0x7],0x2d
 cdd:	74 71                	je     d50 <scan_br_pii_format_only+0x160>
 cdf:	48 8d 50 12          	lea    rdx,[rax+0x12]
 ce3:	48 39 d6             	cmp    rsi,rdx
 ce6:	0f 82 45 ff ff ff    	jb     c31 <scan_br_pii_format_only+0x41>
 cec:	80 7c 07 02 2e       	cmp    BYTE PTR [rdi+rax*1+0x2],0x2e
 cf1:	0f 85 3a ff ff ff    	jne    c31 <scan_br_pii_format_only+0x41>
 cf7:	80 7c 07 06 2e       	cmp    BYTE PTR [rdi+rax*1+0x6],0x2e
 cfc:	0f 85 2f ff ff ff    	jne    c31 <scan_br_pii_format_only+0x41>
 d02:	80 7c 07 0a 2f       	cmp    BYTE PTR [rdi+rax*1+0xa],0x2f
 d07:	0f 85 24 ff ff ff    	jne    c31 <scan_br_pii_format_only+0x41>
 d0d:	e9 a5 00 00 00       	jmp    db7 <scan_br_pii_format_only+0x1c7>
 d12:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
 d18:	48 8d 50 12          	lea    rdx,[rax+0x12]
 d1c:	48 39 d6             	cmp    rsi,rdx
 d1f:	0f 82 2b ff ff ff    	jb     c50 <scan_br_pii_format_only+0x60>
 d25:	80 7c 07 02 2e       	cmp    BYTE PTR [rdi+rax*1+0x2],0x2e
 d2a:	0f 85 20 ff ff ff    	jne    c50 <scan_br_pii_format_only+0x60>
 d30:	80 7c 07 06 2e       	cmp    BYTE PTR [rdi+rax*1+0x6],0x2e
 d35:	74 79                	je     db0 <scan_br_pii_format_only+0x1c0>
 d37:	41 83 f8 09          	cmp    r8d,0x9
 d3b:	0f 87 0f ff ff ff    	ja     c50 <scan_br_pii_format_only+0x60>
 d41:	e9 eb fe ff ff       	jmp    c31 <scan_br_pii_format_only+0x41>
 d46:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
 d4d:	00 00 00 
 d50:	80 7c 07 0a 2e       	cmp    BYTE PTR [rdi+rax*1+0xa],0x2e
 d55:	75 88                	jne    cdf <scan_br_pii_format_only+0xef>
 d57:	80 7c 07 0f 2e       	cmp    BYTE PTR [rdi+rax*1+0xf],0x2e
 d5c:	75 81                	jne    cdf <scan_br_pii_format_only+0xef>
 d5e:	80 7c 07 11 2e       	cmp    BYTE PTR [rdi+rax*1+0x11],0x2e
 d63:	0f 85 76 ff ff ff    	jne    cdf <scan_br_pii_format_only+0xef>
 d69:	80 7c 07 14 2e       	cmp    BYTE PTR [rdi+rax*1+0x14],0x2e
 d6e:	0f 85 6b ff ff ff    	jne    cdf <scan_br_pii_format_only+0xef>
 d74:	41 83 41 08 01       	add    DWORD PTR [r9+0x8],0x1
 d79:	48 89 d0             	mov    rax,rdx
 d7c:	e9 d3 fe ff ff       	jmp    c54 <scan_br_pii_format_only+0x64>
 d81:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
 d88:	80 7c 07 07 2e       	cmp    BYTE PTR [rdi+rax*1+0x7],0x2e
 d8d:	0f 85 bd fe ff ff    	jne    c50 <scan_br_pii_format_only+0x60>
 d93:	80 7c 07 0b 2d       	cmp    BYTE PTR [rdi+rax*1+0xb],0x2d
 d98:	0f 85 b2 fe ff ff    	jne    c50 <scan_br_pii_format_only+0x60>
 d9e:	41 83 01 01          	add    DWORD PTR [r9],0x1
 da2:	48 89 d0             	mov    rax,rdx
 da5:	e9 aa fe ff ff       	jmp    c54 <scan_br_pii_format_only+0x64>
 daa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
 db0:	80 7c 07 0a 2f       	cmp    BYTE PTR [rdi+rax*1+0xa],0x2f
 db5:	75 80                	jne    d37 <scan_br_pii_format_only+0x147>
 db7:	80 7c 07 0f 2d       	cmp    BYTE PTR [rdi+rax*1+0xf],0x2d
 dbc:	0f 85 75 ff ff ff    	jne    d37 <scan_br_pii_format_only+0x147>
 dc2:	41 83 41 04 01       	add    DWORD PTR [r9+0x4],0x1
 dc7:	48 89 d0             	mov    rax,rdx
 dca:	e9 85 fe ff ff       	jmp    c54 <scan_br_pii_format_only+0x64>

Desmontagem da seção .text.startup:

0000000000000000 <main>:
       0:	f3 0f 1e fa          	endbr64
       4:	41 57                	push   r15
       6:	41 56                	push   r14
       8:	41 55                	push   r13
       a:	41 54                	push   r12
       c:	55                   	push   rbp
       d:	53                   	push   rbx
       e:	48 81 ec c8 03 00 00 	sub    rsp,0x3c8
      15:	64 48 8b 3c 25 28 00 	mov    rdi,QWORD PTR fs:0x28
      1c:	00 00 
      1e:	48 89 bc 24 b8 03 00 	mov    QWORD PTR [rsp+0x3b8],rdi
      25:	00 
      26:	bf 00 24 f4 00       	mov    edi,0xf42400
      2b:	e8 00 00 00 00       	call   30 <main+0x30>
      30:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
      35:	48 85 c0             	test   rax,rax
      38:	0f 84 25 13 00 00    	je     1363 <main+0x1363>
      3e:	48 8d 84 24 a0 00 00 	lea    rax,[rsp+0xa0]
      45:	00 
      46:	be 92 00 00 00       	mov    esi,0x92
      4b:	48 8d 3d 00 00 00 00 	lea    rdi,[rip+0x0]        # 52 <main+0x52>
      52:	c7 84 24 a0 00 00 00 	mov    DWORD PTR [rsp+0xa0],0x0
      59:	00 00 00 00 
      5d:	48 89 c2             	mov    rdx,rax
      60:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
      65:	c7 84 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],0x0
      6c:	00 00 00 00 
      70:	c7 84 24 b4 00 00 00 	mov    DWORD PTR [rsp+0xb4],0x0
      77:	00 00 00 00 
      7b:	e8 00 00 00 00       	call   80 <main+0x80>
      80:	8b 8c 24 a4 00 00 00 	mov    ecx,DWORD PTR [rsp+0xa4]
      87:	44 8b 8c 24 a0 00 00 	mov    r9d,DWORD PTR [rsp+0xa0]
      8e:	00 
      8f:	8b 84 24 b0 00 00 00 	mov    eax,DWORD PTR [rsp+0xb0]
      96:	44 8b 84 24 b4 00 00 	mov    r8d,DWORD PTR [rsp+0xb4]
      9d:	00 
      9e:	83 f9 01             	cmp    ecx,0x1
      a1:	75 06                	jne    a9 <main+0xa9>
      a3:	41 83 f8 01          	cmp    r8d,0x1
      a7:	74 5b                	je     104 <main+0x104>
      a9:	48 83 ec 08          	sub    rsp,0x8
      ad:	48 8b 3d 00 00 00 00 	mov    rdi,QWORD PTR [rip+0x0]        # b4 <main+0xb4>
      b4:	be 02 00 00 00       	mov    esi,0x2
      b9:	48 8d 15 00 00 00 00 	lea    rdx,[rip+0x0]        # c0 <main+0xc0>
      c0:	50                   	push   rax
      c1:	31 c0                	xor    eax,eax
      c3:	e8 00 00 00 00       	call   c8 <main+0xc8>
      c8:	48 8b 7c 24 30       	mov    rdi,QWORD PTR [rsp+0x30]
      cd:	e8 00 00 00 00       	call   d2 <main+0xd2>
      d2:	41 5a                	pop    r10
      d4:	41 5b                	pop    r11
      d6:	b8 01 00 00 00       	mov    eax,0x1
      db:	48 8b 94 24 b8 03 00 	mov    rdx,QWORD PTR [rsp+0x3b8]
      e2:	00 
      e3:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
      ea:	00 00 
      ec:	0f 85 7b 12 00 00    	jne    136d <main+0x136d>
      f2:	48 81 c4 c8 03 00 00 	add    rsp,0x3c8
      f9:	5b                   	pop    rbx
      fa:	5d                   	pop    rbp
      fb:	41 5c                	pop    r12
      fd:	41 5d                	pop    r13
      ff:	41 5e                	pop    r14
     101:	41 5f                	pop    r15
     103:	c3                   	ret
     104:	89 c7                	mov    edi,eax
     106:	44 09 cf             	or     edi,r9d
     109:	75 9e                	jne    a9 <main+0xa9>
     10b:	bf 02 00 00 00       	mov    edi,0x2
     110:	31 c0                	xor    eax,eax
     112:	bb 16 12 26 20       	mov    ebx,0x20261216
     117:	45 31 ed             	xor    r13d,r13d
     11a:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 121 <main+0x121>
     121:	4c 8d a4 24 90 03 00 	lea    r12,[rsp+0x390]
     128:	00 
     129:	bd cd cc cc cc       	mov    ebp,0xcccccccd
     12e:	e8 00 00 00 00       	call   133 <main+0x133>
     133:	48 8d 84 24 70 03 00 	lea    rax,[rsp+0x370]
     13a:	00 
     13b:	45 31 c9             	xor    r9d,r9d
     13e:	4c 8d b4 24 78 03 00 	lea    r14,[rsp+0x378]
     145:	00 
     146:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
     14b:	48 8d 84 24 57 03 00 	lea    rax,[rsp+0x357]
     152:	00 
     153:	4c 8d 1d 00 00 00 00 	lea    r11,[rip+0x0]        # 15a <main+0x15a>
     15a:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
     15f:	48 8d 84 24 59 03 00 	lea    rax,[rsp+0x359]
     166:	00 
     167:	4c 8d bc 24 50 03 00 	lea    r15,[rsp+0x350]
     16e:	00 
     16f:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
     174:	48 8d 84 24 84 03 00 	lea    rax,[rsp+0x384]
     17b:	00 
     17c:	4c 8d 94 24 99 03 00 	lea    r10,[rsp+0x399]
     183:	00 
     184:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
     189:	48 8d 84 24 30 03 00 	lea    rax,[rsp+0x330]
     190:	00 
     191:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
     196:	48 8d 84 24 20 03 00 	lea    rax,[rsp+0x320]
     19d:	00 
     19e:	4c 89 0c 24          	mov    QWORD PTR [rsp],r9
     1a2:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
     1a7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
     1ae:	00 00 
     1b0:	4c 89 e1             	mov    rcx,r12
     1b3:	66 90                	xchg   ax,ax
     1b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
     1bc:	00 00 00 00 
     1c0:	69 db 0d 66 19 00    	imul   ebx,ebx,0x19660d
     1c6:	48 83 c1 01          	add    rcx,0x1
     1ca:	81 c3 5f f3 6e 3c    	add    ebx,0x3c6ef35f
     1d0:	89 da                	mov    edx,ebx
     1d2:	c1 ea 18             	shr    edx,0x18
     1d5:	89 d0                	mov    eax,edx
     1d7:	48 0f af c5          	imul   rax,rbp
     1db:	48 c1 e8 23          	shr    rax,0x23
     1df:	8d 04 80             	lea    eax,[rax+rax*4]
     1e2:	01 c0                	add    eax,eax
     1e4:	29 c2                	sub    edx,eax
     1e6:	88 51 ff             	mov    BYTE PTR [rcx-0x1],dl
     1e9:	49 39 ca             	cmp    r10,rcx
     1ec:	75 d2                	jne    1c0 <main+0x1c0>
     1ee:	0f b6 bc 24 90 03 00 	movzx  edi,BYTE PTR [rsp+0x390]
     1f5:	00 
     1f6:	0f b6 b4 24 91 03 00 	movzx  esi,BYTE PTR [rsp+0x391]
     1fd:	00 
     1fe:	40 38 f7             	cmp    dil,sil
     201:	75 24                	jne    227 <main+0x227>
     203:	40 0f b6 c7          	movzx  eax,dil
     207:	83 c0 01             	add    eax,0x1
     20a:	48 89 c2             	mov    rdx,rax
     20d:	48 0f af c5          	imul   rax,rbp
     211:	48 c1 e8 23          	shr    rax,0x23
     215:	8d 0c 80             	lea    ecx,[rax+rax*4]
     218:	89 d0                	mov    eax,edx
     21a:	01 c9                	add    ecx,ecx
     21c:	29 c8                	sub    eax,ecx
     21e:	88 84 24 91 03 00 00 	mov    BYTE PTR [rsp+0x391],al
     225:	89 c6                	mov    esi,eax
     227:	66 0f ef d2          	pxor   xmm2,xmm2
     22b:	66 0f ef db          	pxor   xmm3,xmm3
     22f:	f3 0f 7e 84 24 90 03 	movq   xmm0,QWORD PTR [rsp+0x390]
     236:	00 00 
     238:	66 0f 6f 25 00 00 00 	movdqa xmm4,XMMWORD PTR [rip+0x0]        # 240 <main+0x240>
     23f:	00 
     240:	0f b6 8c 24 98 03 00 	movzx  ecx,BYTE PTR [rsp+0x398]
     247:	00 
     248:	66 0f 60 c0          	punpcklbw xmm0,xmm0
     24c:	66 0f 73 d4 20       	psrlq  xmm4,0x20
     251:	66 0f 6f c8          	movdqa xmm1,xmm0
     255:	66 0f 68 c2          	punpckhbw xmm0,xmm2
     259:	44 8d 0c 09          	lea    r9d,[rcx+rcx*1]
     25d:	41 89 c8             	mov    r8d,ecx
     260:	66 0f 60 ca          	punpcklbw xmm1,xmm2
     264:	66 0f 6f d1          	movdqa xmm2,xmm1
     268:	66 0f 61 cb          	punpcklwd xmm1,xmm3
     26c:	66 0f 69 d3          	punpckhwd xmm2,xmm3
     270:	66 0f 6f ea          	movdqa xmm5,xmm2
     274:	66 0f 73 d2 20       	psrlq  xmm2,0x20
     279:	66 0f f4 2d 00 00 00 	pmuludq xmm5,XMMWORD PTR [rip+0x0]        # 281 <main+0x281>
     280:	00 
     281:	66 0f 70 ed 08       	pshufd xmm5,xmm5,0x8
     286:	66 0f f4 d4          	pmuludq xmm2,xmm4
     28a:	66 0f 6f e1          	movdqa xmm4,xmm1
     28e:	66 0f f4 25 00 00 00 	pmuludq xmm4,XMMWORD PTR [rip+0x0]        # 296 <main+0x296>
     295:	00 
     296:	66 0f 70 e4 08       	pshufd xmm4,xmm4,0x8
     29b:	66 0f 73 d1 20       	psrlq  xmm1,0x20
     2a0:	66 0f 70 d2 08       	pshufd xmm2,xmm2,0x8
     2a5:	66 0f 62 ea          	punpckldq xmm5,xmm2
     2a9:	66 0f 6f 15 00 00 00 	movdqa xmm2,XMMWORD PTR [rip+0x0]        # 2b1 <main+0x2b1>
     2b0:	00 
     2b1:	66 0f 73 d2 20       	psrlq  xmm2,0x20
     2b6:	66 0f f4 ca          	pmuludq xmm1,xmm2
     2ba:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
     2bf:	66 0f 62 e1          	punpckldq xmm4,xmm1
     2c3:	66 0f 6f c8          	movdqa xmm1,xmm0
     2c7:	66 0f 61 c3          	punpcklwd xmm0,xmm3
     2cb:	66 0f fe ec          	paddd  xmm5,xmm4
     2cf:	66 0f 69 cb          	punpckhwd xmm1,xmm3
     2d3:	66 0f 6f 1d 00 00 00 	movdqa xmm3,XMMWORD PTR [rip+0x0]        # 2db <main+0x2db>
     2da:	00 
     2db:	66 0f 6f d5          	movdqa xmm2,xmm5
     2df:	66 0f 6f 2d 00 00 00 	movdqa xmm5,XMMWORD PTR [rip+0x0]        # 2e7 <main+0x2e7>
     2e6:	00 
     2e7:	66 0f 6f e1          	movdqa xmm4,xmm1
     2eb:	66 0f f4 25 00 00 00 	pmuludq xmm4,XMMWORD PTR [rip+0x0]        # 2f3 <main+0x2f3>
     2f2:	00 
     2f3:	66 0f 73 d1 20       	psrlq  xmm1,0x20
     2f8:	66 0f 73 d3 20       	psrlq  xmm3,0x20
     2fd:	66 0f 70 e4 08       	pshufd xmm4,xmm4,0x8
     302:	66 0f 73 d5 20       	psrlq  xmm5,0x20
     307:	66 0f f4 cd          	pmuludq xmm1,xmm5
     30b:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
     310:	66 0f 62 e1          	punpckldq xmm4,xmm1
     314:	66 0f 6f c8          	movdqa xmm1,xmm0
     318:	66 0f f4 0d 00 00 00 	pmuludq xmm1,XMMWORD PTR [rip+0x0]        # 320 <main+0x320>
     31f:	00 
     320:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
     325:	66 0f 73 d0 20       	psrlq  xmm0,0x20
     32a:	66 0f f4 c3          	pmuludq xmm0,xmm3
     32e:	66 0f 70 c0 08       	pshufd xmm0,xmm0,0x8
     333:	66 0f 62 c8          	punpckldq xmm1,xmm0
     337:	66 0f fe e1          	paddd  xmm4,xmm1
     33b:	66 0f 6f c4          	movdqa xmm0,xmm4
     33f:	66 0f fe c2          	paddd  xmm0,xmm2
     343:	66 0f 70 c8 ff       	pshufd xmm1,xmm0,0xff
     348:	66 0f 7e ca          	movd   edx,xmm1
     34c:	66 0f 70 c8 55       	pshufd xmm1,xmm0,0x55
     351:	66 0f 7e c8          	movd   eax,xmm1
     355:	66 0f 6f c8          	movdqa xmm1,xmm0
     359:	01 c2                	add    edx,eax
     35b:	66 0f 6a c8          	punpckhdq xmm1,xmm0
     35f:	44 01 ca             	add    edx,r9d
     362:	66 0f 7e c8          	movd   eax,xmm1
     366:	41 01 c9             	add    r9d,ecx
     369:	89 54 24 10          	mov    DWORD PTR [rsp+0x10],edx
     36d:	66 0f 7e c2          	movd   edx,xmm0
     371:	01 d0                	add    eax,edx
     373:	8b 54 24 10          	mov    edx,DWORD PTR [rsp+0x10]
     377:	44 01 c8             	add    eax,r9d
     37a:	69 ca a3 0b 00 00    	imul   ecx,edx,0xba3
     380:	c1 e9 0f             	shr    ecx,0xf
     383:	44 8d 0c 89          	lea    r9d,[rcx+rcx*4]
     387:	42 8d 0c 49          	lea    ecx,[rcx+r9*2]
     38b:	29 ca                	sub    edx,ecx
     38d:	b9 30 00 00 00       	mov    ecx,0x30
     392:	83 fa 01             	cmp    edx,0x1
     395:	76 14                	jbe    3ab <main+0x3ab>
     397:	b9 0b 00 00 00       	mov    ecx,0xb
     39c:	29 d1                	sub    ecx,edx
     39e:	0f b6 c9             	movzx  ecx,cl
     3a1:	8d 04 48             	lea    eax,[rax+rcx*2]
     3a4:	b9 3b 00 00 00       	mov    ecx,0x3b
     3a9:	29 d1                	sub    ecx,edx
     3ab:	69 d0 a3 0b 00 00    	imul   edx,eax,0xba3
     3b1:	88 8c 24 2c 03 00 00 	mov    BYTE PTR [rsp+0x32c],cl
     3b8:	4c 89 e1             	mov    rcx,r12
     3bb:	c6 84 24 23 03 00 00 	mov    BYTE PTR [rsp+0x323],0x2e
     3c2:	2e 
     3c3:	c6 84 24 27 03 00 00 	mov    BYTE PTR [rsp+0x327],0x2e
     3ca:	2e 
     3cb:	c1 ea 0f             	shr    edx,0xf
     3ce:	c6 84 24 2b 03 00 00 	mov    BYTE PTR [rsp+0x32b],0x2d
     3d5:	2d 
     3d6:	44 8d 0c 92          	lea    r9d,[rdx+rdx*4]
     3da:	c6 84 24 2e 03 00 00 	mov    BYTE PTR [rsp+0x32e],0x0
     3e1:	00 
     3e2:	42 8d 14 4a          	lea    edx,[rdx+r9*2]
     3e6:	29 d0                	sub    eax,edx
     3e8:	ba 3b 00 00 00       	mov    edx,0x3b
     3ed:	29 c2                	sub    edx,eax
     3ef:	83 f8 01             	cmp    eax,0x1
     3f2:	b8 30 00 00 00       	mov    eax,0x30
     3f7:	0f 47 c2             	cmova  eax,edx
     3fa:	83 c7 30             	add    edi,0x30
     3fd:	41 83 c0 30          	add    r8d,0x30
     401:	83 c6 30             	add    esi,0x30
     404:	40 88 bc 24 20 03 00 	mov    BYTE PTR [rsp+0x320],dil
     40b:	00 
     40c:	44 89 ef             	mov    edi,r13d
     40f:	41 89 c1             	mov    r9d,eax
     412:	0f b6 84 24 92 03 00 	movzx  eax,BYTE PTR [rsp+0x392]
     419:	00 
     41a:	44 88 84 24 2a 03 00 	mov    BYTE PTR [rsp+0x32a],r8b
     421:	00 
     422:	83 e7 01             	and    edi,0x1
     425:	40 88 b4 24 21 03 00 	mov    BYTE PTR [rsp+0x321],sil
     42c:	00 
     42d:	4c 8d 05 00 00 00 00 	lea    r8,[rip+0x0]        # 434 <main+0x434>
     434:	8d 50 30             	lea    edx,[rax+0x30]
     437:	0f b6 84 24 93 03 00 	movzx  eax,BYTE PTR [rsp+0x393]
     43e:	00 
     43f:	44 88 8c 24 2d 03 00 	mov    BYTE PTR [rsp+0x32d],r9b
     446:	00 
     447:	88 94 24 22 03 00 00 	mov    BYTE PTR [rsp+0x322],dl
     44e:	8d 50 30             	lea    edx,[rax+0x30]
     451:	0f b6 84 24 94 03 00 	movzx  eax,BYTE PTR [rsp+0x394]
     458:	00 
     459:	88 94 24 24 03 00 00 	mov    BYTE PTR [rsp+0x324],dl
     460:	8d 50 30             	lea    edx,[rax+0x30]
     463:	0f b6 84 24 95 03 00 	movzx  eax,BYTE PTR [rsp+0x395]
     46a:	00 
     46b:	88 94 24 25 03 00 00 	mov    BYTE PTR [rsp+0x325],dl
     472:	8d 50 30             	lea    edx,[rax+0x30]
     475:	0f b7 05 00 00 00 00 	movzx  eax,WORD PTR [rip+0x0]        # 47c <main+0x47c>
     47c:	88 94 24 26 03 00 00 	mov    BYTE PTR [rsp+0x326],dl
     483:	0f b7 94 24 96 03 00 	movzx  edx,WORD PTR [rsp+0x396]
     48a:	00 
     48b:	00 c2                	add    dl,al
     48d:	00 e6                	add    dh,ah
     48f:	66 89 94 24 28 03 00 	mov    WORD PTR [rsp+0x328],dx
     496:	00 
     497:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
     49c:	eb 30                	jmp    4ce <main+0x4ce>
     49e:	66 90                	xchg   ax,ax
     4a0:	48 69 f6 39 8e e3 38 	imul   rsi,rsi,0x38e38e39
     4a7:	48 c1 ee 23          	shr    rsi,0x23
     4ab:	8d 34 f6             	lea    esi,[rsi+rsi*8]
     4ae:	c1 e6 02             	shl    esi,0x2
     4b1:	29 f0                	sub    eax,esi
     4b3:	41 0f b6 04 00       	movzx  eax,BYTE PTR [r8+rax*1]
     4b8:	8d 70 d0             	lea    esi,[rax-0x30]
     4bb:	88 02                	mov    BYTE PTR [rdx],al
     4bd:	48 83 c2 01          	add    rdx,0x1
     4c1:	48 83 c1 01          	add    rcx,0x1
     4c5:	40 88 71 ff          	mov    BYTE PTR [rcx-0x1],sil
     4c9:	4c 39 f2             	cmp    rdx,r14
     4cc:	74 32                	je     500 <main+0x500>
     4ce:	69 db 0d 66 19 00    	imul   ebx,ebx,0x19660d
     4d4:	81 c3 5f f3 6e 3c    	add    ebx,0x3c6ef35f
     4da:	89 d8                	mov    eax,ebx
     4dc:	c1 e8 18             	shr    eax,0x18
     4df:	89 c6                	mov    esi,eax
     4e1:	85 ff                	test   edi,edi
     4e3:	75 bb                	jne    4a0 <main+0x4a0>
     4e5:	48 0f af f5          	imul   rsi,rbp
     4e9:	48 c1 ee 23          	shr    rsi,0x23
     4ed:	8d 34 b6             	lea    esi,[rsi+rsi*4]
     4f0:	01 f6                	add    esi,esi
     4f2:	29 f0                	sub    eax,esi
     4f4:	89 c6                	mov    esi,eax
     4f6:	83 c0 30             	add    eax,0x30
     4f9:	eb c0                	jmp    4bb <main+0x4bb>
     4fb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
     500:	83 ff 01             	cmp    edi,0x1
     503:	66 0f ef d2          	pxor   xmm2,xmm2
     507:	66 0f ef db          	pxor   xmm3,xmm3
     50b:	0f b7 05 00 00 00 00 	movzx  eax,WORD PTR [rip+0x0]        # 512 <main+0x512>
     512:	19 ff                	sbb    edi,edi
     514:	66 0f 6e 3d 00 00 00 	movd   xmm7,DWORD PTR [rip+0x0]        # 51c <main+0x51c>
     51b:	00 
     51c:	c6 84 24 7a 03 00 00 	mov    BYTE PTR [rsp+0x37a],0x30
     523:	30 
     524:	83 e7 f0             	and    edi,0xfffffff0
     527:	66 89 84 24 78 03 00 	mov    WORD PTR [rsp+0x378],ax
     52e:	00 
     52f:	b8 08 00 00 00       	mov    eax,0x8
     534:	f3 0f 7e 8c 24 90 03 	movq   xmm1,QWORD PTR [rsp+0x390]
     53b:	00 00 
     53d:	f3 0f 7e 25 00 00 00 	movq   xmm4,QWORD PTR [rip+0x0]        # 545 <main+0x545>
     544:	00 
     545:	83 c7 41             	add    edi,0x41
     548:	f3 0f 7e 35 00 00 00 	movq   xmm6,QWORD PTR [rip+0x0]        # 550 <main+0x550>
     54f:	00 
     550:	40 88 bc 24 7b 03 00 	mov    BYTE PTR [rsp+0x37b],dil
     557:	00 
     558:	66 0f 6e 84 24 78 03 	movd   xmm0,DWORD PTR [rsp+0x378]
     55f:	00 00 
     561:	66 0f fc c7          	paddb  xmm0,xmm7
     565:	f3 0f 7e 3d 00 00 00 	movq   xmm7,QWORD PTR [rip+0x0]        # 56d <main+0x56d>
     56c:	00 
     56d:	66 0f 7e 84 24 98 03 	movd   DWORD PTR [rsp+0x398],xmm0
     574:	00 00 
     576:	66 0f 6f c1          	movdqa xmm0,xmm1
     57a:	66 0f 60 ca          	punpcklbw xmm1,xmm2
     57e:	66 0f 60 c2          	punpcklbw xmm0,xmm2
     582:	66 0f 70 c9 4e       	pshufd xmm1,xmm1,0x4e
     587:	f3 0f 7e 15 00 00 00 	movq   xmm2,QWORD PTR [rip+0x0]        # 58f <main+0x58f>
     58e:	00 
     58f:	66 0f d5 e1          	pmullw xmm4,xmm1
     593:	66 0f d5 d0          	pmullw xmm2,xmm0
     597:	66 0f d5 c6          	pmullw xmm0,xmm6
     59b:	66 0f d5 cf          	pmullw xmm1,xmm7
     59f:	66 0f 6f ea          	movdqa xmm5,xmm2
     5a3:	66 0f 61 d3          	punpcklwd xmm2,xmm3
     5a7:	66 0f 61 eb          	punpcklwd xmm5,xmm3
     5ab:	66 0f 70 ed 4e       	pshufd xmm5,xmm5,0x4e
     5b0:	66 0f fe d5          	paddd  xmm2,xmm5
     5b4:	66 0f 6f ec          	movdqa xmm5,xmm4
     5b8:	66 0f 61 e3          	punpcklwd xmm4,xmm3
     5bc:	66 0f 61 eb          	punpcklwd xmm5,xmm3
     5c0:	66 0f 70 ed 4e       	pshufd xmm5,xmm5,0x4e
     5c5:	66 0f fe e5          	paddd  xmm4,xmm5
     5c9:	66 0f fe d4          	paddd  xmm2,xmm4
     5cd:	66 0f 6f e0          	movdqa xmm4,xmm0
     5d1:	66 0f 61 c3          	punpcklwd xmm0,xmm3
     5d5:	66 0f 61 e3          	punpcklwd xmm4,xmm3
     5d9:	66 0f 70 e4 4e       	pshufd xmm4,xmm4,0x4e
     5de:	66 0f fe c4          	paddd  xmm0,xmm4
     5e2:	66 0f 6f e1          	movdqa xmm4,xmm1
     5e6:	66 0f 61 cb          	punpcklwd xmm1,xmm3
     5ea:	66 0f 61 e3          	punpcklwd xmm4,xmm3
     5ee:	66 0f 70 e4 4e       	pshufd xmm4,xmm4,0x4e
     5f3:	66 0f fe cc          	paddd  xmm1,xmm4
     5f7:	66 0f fe c1          	paddd  xmm0,xmm1
     5fb:	66 0f 6f ca          	movdqa xmm1,xmm2
     5ff:	66 0f 73 d1 20       	psrlq  xmm1,0x20
     604:	66 0f fe d1          	paddd  xmm2,xmm1
     608:	66 0f 6f c8          	movdqa xmm1,xmm0
     60c:	66 0f 73 d1 20       	psrlq  xmm1,0x20
     611:	66 0f fe c1          	paddd  xmm0,xmm1
     615:	66 0f 7e d1          	movd   ecx,xmm2
     619:	66 0f 7e c2          	movd   edx,xmm0
     61d:	66 90                	xchg   ax,ax
     61f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
     626:	00 00 00 00 
     62a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
     631:	00 00 00 00 
     635:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
     63c:	00 00 00 00 
     640:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 647 <main+0x647>
     647:	46 0f b6 04 20       	movzx  r8d,BYTE PTR [rax+r12*1]
     64c:	0f b6 34 06          	movzx  esi,BYTE PTR [rsi+rax*1]
     650:	41 0f af f0          	imul   esi,r8d
     654:	01 f1                	add    ecx,esi
     656:	41 0f b6 34 03       	movzx  esi,BYTE PTR [r11+rax*1]
     65b:	48 83 c0 01          	add    rax,0x1
     65f:	41 0f af f0          	imul   esi,r8d
     663:	01 f2                	add    edx,esi
     665:	48 83 f8 0c          	cmp    rax,0xc
     669:	75 d5                	jne    640 <main+0x640>
     66b:	69 c1 a3 0b 00 00    	imul   eax,ecx,0xba3
     671:	c1 e8 0f             	shr    eax,0xf
     674:	8d 34 80             	lea    esi,[rax+rax*4]
     677:	8d 04 70             	lea    eax,[rax+rsi*2]
     67a:	be 30 00 00 00       	mov    esi,0x30
     67f:	29 c1                	sub    ecx,eax
     681:	83 f9 01             	cmp    ecx,0x1
     684:	76 14                	jbe    69a <main+0x69a>
     686:	b8 0b 00 00 00       	mov    eax,0xb
     68b:	be 3b 00 00 00       	mov    esi,0x3b
     690:	29 c8                	sub    eax,ecx
     692:	29 ce                	sub    esi,ecx
     694:	0f b6 c0             	movzx  eax,al
     697:	8d 14 42             	lea    edx,[rdx+rax*2]
     69a:	69 c2 a3 0b 00 00    	imul   eax,edx,0xba3
     6a0:	c6 84 24 32 03 00 00 	mov    BYTE PTR [rsp+0x332],0x2e
     6a7:	2e 
     6a8:	c6 84 24 36 03 00 00 	mov    BYTE PTR [rsp+0x336],0x2e
     6af:	2e 
     6b0:	c6 84 24 3f 03 00 00 	mov    BYTE PTR [rsp+0x33f],0x2d
     6b7:	2d 
     6b8:	c1 e8 0f             	shr    eax,0xf
     6bb:	40 88 b4 24 40 03 00 	mov    BYTE PTR [rsp+0x340],sil
     6c2:	00 
     6c3:	8d 0c 80             	lea    ecx,[rax+rax*4]
     6c6:	c6 84 24 42 03 00 00 	mov    BYTE PTR [rsp+0x342],0x0
     6cd:	00 
     6ce:	8d 04 48             	lea    eax,[rax+rcx*2]
     6d1:	b9 30 00 00 00       	mov    ecx,0x30
     6d6:	40 88 bc 24 3e 03 00 	mov    BYTE PTR [rsp+0x33e],dil
     6dd:	00 
     6de:	48 8b 7c 24 38       	mov    rdi,QWORD PTR [rsp+0x38]
     6e3:	29 c2                	sub    edx,eax
     6e5:	b8 3b 00 00 00       	mov    eax,0x3b
     6ea:	29 d0                	sub    eax,edx
     6ec:	83 fa 01             	cmp    edx,0x1
     6ef:	0f b7 94 24 70 03 00 	movzx  edx,WORD PTR [rsp+0x370]
     6f6:	00 
     6f7:	0f 46 c1             	cmovbe eax,ecx
     6fa:	8b 0d 00 00 00 00    	mov    ecx,DWORD PTR [rip+0x0]        # 700 <main+0x700>
     700:	66 89 94 24 30 03 00 	mov    WORD PTR [rsp+0x330],dx
     707:	00 
     708:	0f b6 94 24 72 03 00 	movzx  edx,BYTE PTR [rsp+0x372]
     70f:	00 
     710:	89 8c 24 3a 03 00 00 	mov    DWORD PTR [rsp+0x33a],ecx
     717:	4c 89 f9             	mov    rcx,r15
     71a:	88 94 24 33 03 00 00 	mov    BYTE PTR [rsp+0x333],dl
     721:	0f b7 94 24 73 03 00 	movzx  edx,WORD PTR [rsp+0x373]
     728:	00 
     729:	88 84 24 41 03 00 00 	mov    BYTE PTR [rsp+0x341],al
     730:	4c 89 f8             	mov    rax,r15
     733:	66 89 94 24 34 03 00 	mov    WORD PTR [rsp+0x334],dx
     73a:	00 
     73b:	0f b6 94 24 75 03 00 	movzx  edx,BYTE PTR [rsp+0x375]
     742:	00 
     743:	88 94 24 37 03 00 00 	mov    BYTE PTR [rsp+0x337],dl
     74a:	0f b7 94 24 76 03 00 	movzx  edx,WORD PTR [rsp+0x376]
     751:	00 
     752:	66 89 94 24 38 03 00 	mov    WORD PTR [rsp+0x338],dx
     759:	00 
     75a:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
     75f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
     766:	00 00 00 00 
     76a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
     771:	00 00 00 00 
     775:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
     77c:	00 00 00 00 
     780:	69 db 0d 66 19 00    	imul   ebx,ebx,0x19660d
     786:	48 83 c1 01          	add    rcx,0x1
     78a:	81 c3 5f f3 6e 3c    	add    ebx,0x3c6ef35f
     790:	89 de                	mov    esi,ebx
     792:	c1 ee 18             	shr    esi,0x18
     795:	89 f2                	mov    edx,esi
     797:	48 0f af d5          	imul   rdx,rbp
     79b:	48 c1 ea 23          	shr    rdx,0x23
     79f:	8d 14 92             	lea    edx,[rdx+rdx*4]
     7a2:	01 d2                	add    edx,edx
     7a4:	29 d6                	sub    esi,edx
     7a6:	40 88 71 ff          	mov    BYTE PTR [rcx-0x1],sil
     7aa:	48 39 cf             	cmp    rdi,rcx
     7ad:	75 d1                	jne    780 <main+0x780>
     7af:	8b 3d 00 00 00 00    	mov    edi,DWORD PTR [rip+0x0]        # 7b5 <main+0x7b5>
     7b5:	c6 84 24 5f 03 00 00 	mov    BYTE PTR [rsp+0x35f],0x7
     7bc:	07 
     7bd:	49 8d 77 04          	lea    rsi,[r15+0x4]
     7c1:	89 bc 24 59 03 00 00 	mov    DWORD PTR [rsp+0x359],edi
     7c8:	0f b7 3d 00 00 00 00 	movzx  edi,WORD PTR [rip+0x0]        # 7cf <main+0x7cf>
     7cf:	66 89 bc 24 5d 03 00 	mov    WORD PTR [rsp+0x35d],di
     7d6:	00 
     7d7:	69 db 0d 66 19 00    	imul   ebx,ebx,0x19660d
     7dd:	48 83 c0 01          	add    rax,0x1
     7e1:	81 c3 5f f3 6e 3c    	add    ebx,0x3c6ef35f
     7e7:	89 d9                	mov    ecx,ebx
     7e9:	c1 e9 18             	shr    ecx,0x18
     7ec:	89 ca                	mov    edx,ecx
     7ee:	48 0f af d5          	imul   rdx,rbp
     7f2:	48 c1 ea 23          	shr    rdx,0x23
     7f6:	8d 14 92             	lea    edx,[rdx+rdx*4]
     7f9:	01 d2                	add    edx,edx
     7fb:	29 d1                	sub    ecx,edx
     7fd:	88 48 0f             	mov    BYTE PTR [rax+0xf],cl
     800:	48 39 c6             	cmp    rsi,rax
     803:	75 d2                	jne    7d7 <main+0x7d7>
     805:	41 8b 07             	mov    eax,DWORD PTR [r15]
     808:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
     80d:	45 31 c0             	xor    r8d,r8d
     810:	31 c9                	xor    ecx,ecx
     812:	48 8b 7c 24 40       	mov    rdi,QWORD PTR [rsp+0x40]
     817:	89 02                	mov    DWORD PTR [rdx],eax
     819:	41 8b 47 03          	mov    eax,DWORD PTR [r15+0x3]
     81d:	89 42 03             	mov    DWORD PTR [rdx+0x3],eax
     820:	48 8b 07             	mov    rax,QWORD PTR [rdi]
     823:	66 44 89 84 24 82 03 	mov    WORD PTR [rsp+0x382],r8w
     82a:	00 00 
     82c:	48 89 84 24 77 03 00 	mov    QWORD PTR [rsp+0x377],rax
     833:	00 
     834:	8b 47 07             	mov    eax,DWORD PTR [rdi+0x7]
     837:	48 8b 7c 24 48       	mov    rdi,QWORD PTR [rsp+0x48]
     83c:	89 84 24 7e 03 00 00 	mov    DWORD PTR [rsp+0x37e],eax
     843:	0f b6 02             	movzx  eax,BYTE PTR [rdx]
     846:	0f b6 72 01          	movzx  esi,BYTE PTR [rdx+0x1]
     84a:	48 83 c2 04          	add    rdx,0x4
     84e:	6b f6 64             	imul   esi,esi,0x64
     851:	69 c0 e8 03 00 00    	imul   eax,eax,0x3e8
     857:	01 f0                	add    eax,esi
     859:	0f b6 72 ff          	movzx  esi,BYTE PTR [rdx-0x1]
     85d:	01 f0                	add    eax,esi
     85f:	0f b6 72 fe          	movzx  esi,BYTE PTR [rdx-0x2]
     863:	8d 34 b6             	lea    esi,[rsi+rsi*4]
     866:	8d 34 70             	lea    esi,[rax+rsi*2]
     869:	8d 04 c9             	lea    eax,[rcx+rcx*8]
     86c:	01 c6                	add    esi,eax
     86e:	69 c6 e9 a8 00 00    	imul   eax,esi,0xa8e9
     874:	89 f1                	mov    ecx,esi
     876:	c1 e8 16             	shr    eax,0x16
     879:	6b c0 61             	imul   eax,eax,0x61
     87c:	29 c1                	sub    ecx,eax
     87e:	48 39 d7             	cmp    rdi,rdx
     881:	75 c0                	jne    843 <main+0x843>
     883:	29 f0                	sub    eax,esi
     885:	bf 30 37 00 00       	mov    edi,0x3730
     88a:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
     88f:	45 89 e9             	mov    r9d,r13d
     892:	0f b7 0d 00 00 00 00 	movzx  ecx,WORD PTR [rip+0x0]        # 899 <main+0x899>
     899:	8d 50 62             	lea    edx,[rax+0x62]
     89c:	0f b7 84 24 54 03 00 	movzx  eax,WORD PTR [rsp+0x354]
     8a3:	00 
     8a4:	66 89 bc 24 a2 03 00 	mov    WORD PTR [rsp+0x3a2],di
     8ab:	00 
     8ac:	66 0f 6e 84 24 50 03 	movd   xmm0,DWORD PTR [rsp+0x350]
     8b3:	00 00 
     8b5:	66 0f 6e 35 00 00 00 	movd   xmm6,DWORD PTR [rip+0x0]        # 8bd <main+0x8bd>
     8bc:	00 
     8bd:	bf 30 00 00 00       	mov    edi,0x30
     8c2:	c6 84 24 97 03 00 00 	mov    BYTE PTR [rsp+0x397],0x2d
     8c9:	2d 
     8ca:	00 c8                	add    al,cl
     8cc:	be 00 24 f4 00       	mov    esi,0xf42400
     8d1:	c6 84 24 a4 03 00 00 	mov    BYTE PTR [rsp+0x3a4],0x2e
     8d8:	2e 
     8d9:	41 b8 59 17 b7 d1    	mov    r8d,0xd1b71759
     8df:	00 ec                	add    ah,ch
     8e1:	66 0f fc c6          	paddb  xmm0,xmm6
     8e5:	c6 84 24 a9 03 00 00 	mov    BYTE PTR [rsp+0x3a9],0x0
     8ec:	00 
     8ed:	66 89 84 24 94 03 00 	mov    WORD PTR [rsp+0x394],ax
     8f4:	00 
     8f5:	0f b6 84 24 56 03 00 	movzx  eax,BYTE PTR [rsp+0x356]
     8fc:	00 
     8fd:	66 0f 7e 84 24 90 03 	movd   DWORD PTR [rsp+0x390],xmm0
     904:	00 00 
     906:	83 c0 30             	add    eax,0x30
     909:	66 0f 6f 84 24 30 03 	movdqa xmm0,XMMWORD PTR [rsp+0x330]
     910:	00 00 
     912:	88 84 24 96 03 00 00 	mov    BYTE PTR [rsp+0x396],al
     919:	89 d0                	mov    eax,edx
     91b:	48 0f af c5          	imul   rax,rbp
     91f:	0f 29 84 24 70 03 00 	movaps XMMWORD PTR [rsp+0x370],xmm0
     926:	00 
     927:	48 c1 e8 23          	shr    rax,0x23
     92b:	8d 48 30             	lea    ecx,[rax+0x30]
     92e:	8d 04 80             	lea    eax,[rax+rax*4]
     931:	01 c0                	add    eax,eax
     933:	88 8c 24 98 03 00 00 	mov    BYTE PTR [rsp+0x398],cl
     93a:	0f b7 0d 00 00 00 00 	movzx  ecx,WORD PTR [rip+0x0]        # 941 <main+0x941>
     941:	29 c2                	sub    edx,eax
     943:	48 b8 2e 32 30 32 36 	movabs rax,0x2e382e363230322e
     94a:	2e 38 2e 
     94d:	48 89 84 24 9a 03 00 	mov    QWORD PTR [rsp+0x39a],rax
     954:	00 
     955:	0f b7 84 24 60 03 00 	movzx  eax,WORD PTR [rsp+0x360]
     95c:	00 
     95d:	83 c2 30             	add    edx,0x30
     960:	88 94 24 99 03 00 00 	mov    BYTE PTR [rsp+0x399],dl
     967:	00 c8                	add    al,cl
     969:	00 ec                	add    ah,ch
     96b:	b9 00 24 f4 00       	mov    ecx,0xf42400
     970:	66 89 84 24 a5 03 00 	mov    WORD PTR [rsp+0x3a5],ax
     977:	00 
     978:	0f b6 84 24 62 03 00 	movzx  eax,BYTE PTR [rsp+0x362]
     97f:	00 
     980:	83 c0 30             	add    eax,0x30
     983:	88 84 24 a7 03 00 00 	mov    BYTE PTR [rsp+0x3a7],al
     98a:	0f b6 84 24 63 03 00 	movzx  eax,BYTE PTR [rsp+0x363]
     991:	00 
     992:	83 c0 30             	add    eax,0x30
     995:	88 84 24 a8 03 00 00 	mov    BYTE PTR [rsp+0x3a8],al
     99c:	48 8b 84 24 20 03 00 	mov    rax,QWORD PTR [rsp+0x320]
     9a3:	00 
     9a4:	48 89 84 24 50 03 00 	mov    QWORD PTR [rsp+0x350],rax
     9ab:	00 
     9ac:	48 8b 84 24 27 03 00 	mov    rax,QWORD PTR [rsp+0x327]
     9b3:	00 
     9b4:	48 89 c2             	mov    rdx,rax
     9b7:	48 89 84 24 57 03 00 	mov    QWORD PTR [rsp+0x357],rax
     9be:	00 
     9bf:	48 c1 ea 30          	shr    rdx,0x30
     9c3:	80 fa 39             	cmp    dl,0x39
     9c6:	8d 42 01             	lea    eax,[rdx+0x1]
     9c9:	0f 44 c7             	cmove  eax,edi
     9cc:	88 84 24 5d 03 00 00 	mov    BYTE PTR [rsp+0x35d],al
     9d3:	8b 84 24 3f 03 00 00 	mov    eax,DWORD PTR [rsp+0x33f]
     9da:	89 c2                	mov    edx,eax
     9dc:	89 84 24 7f 03 00 00 	mov    DWORD PTR [rsp+0x37f],eax
     9e3:	c1 ea 10             	shr    edx,0x10
     9e6:	80 fa 39             	cmp    dl,0x39
     9e9:	8d 42 01             	lea    eax,[rdx+0x1]
     9ec:	0f 44 c7             	cmove  eax,edi
     9ef:	88 84 24 81 03 00 00 	mov    BYTE PTR [rsp+0x381],al
     9f6:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
     9fa:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
     9ff:	ff 74 24 08          	push   QWORD PTR [rsp+0x8]
     a03:	48 39 c8             	cmp    rax,rcx
     a06:	41 57                	push   r15
     a08:	48 0f 43 c8          	cmovae rcx,rax
     a0c:	48 8d 3c 02          	lea    rdi,[rdx+rax*1]
     a10:	48 29 c6             	sub    rsi,rax
     a13:	41 55                	push   r13
     a15:	48 29 c1             	sub    rcx,rax
     a18:	43 8d 44 ed 00       	lea    eax,[r13+r13*8+0x0]
     a1d:	41 8d 44 c5 00       	lea    eax,[r13+rax*8+0x0]
     a22:	48 89 c2             	mov    rdx,rax
     a25:	49 0f af c0          	imul   rax,r8
     a29:	4c 8d 05 00 00 00 00 	lea    r8,[rip+0x0]        # a30 <main+0xa30>
     a30:	48 c1 e8 2d          	shr    rax,0x2d
     a34:	69 c0 10 27 00 00    	imul   eax,eax,0x2710
     a3a:	29 c2                	sub    edx,eax
     a3c:	44 89 e8             	mov    eax,r13d
     a3f:	48 69 c0 d3 4d 62 10 	imul   rax,rax,0x10624dd3
     a46:	52                   	push   rdx
     a47:	44 89 ea             	mov    edx,r13d
     a4a:	41 83 c5 01          	add    r13d,0x1
     a4e:	48 c1 e8 26          	shr    rax,0x26
     a52:	69 c0 e8 03 00 00    	imul   eax,eax,0x3e8
     a58:	29 c2                	sub    edx,eax
     a5a:	31 c0                	xor    eax,eax
     a5c:	52                   	push   rdx
     a5d:	ba 02 00 00 00       	mov    edx,0x2
     a62:	41 54                	push   r12
     a64:	ff 74 24 60          	push   QWORD PTR [rsp+0x60]
     a68:	ff 74 24 60          	push   QWORD PTR [rsp+0x60]
     a6c:	e8 00 00 00 00       	call   a71 <main+0xa71>
     a71:	4c 8d 1d 00 00 00 00 	lea    r11,[rip+0x0]        # a78 <main+0xa78>
     a78:	48 98                	cdqe
     a7a:	48 01 44 24 40       	add    QWORD PTR [rsp+0x40],rax
     a7f:	48 83 c4 40          	add    rsp,0x40
     a83:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
     a88:	41 81 fd 50 c3 00 00 	cmp    r13d,0xc350
     a8f:	0f 85 1b f7 ff ff    	jne    1b0 <main+0x1b0>
     a95:	4c 8b 74 24 20       	mov    r14,QWORD PTR [rsp+0x20]
     a9a:	48 8b 1c 24          	mov    rbx,QWORD PTR [rsp]
     a9e:	4c 8d bc 24 80 00 00 	lea    r15,[rsp+0x80]
     aa5:	00 
     aa6:	31 c9                	xor    ecx,ecx
     aa8:	4c 89 fa             	mov    rdx,r15
     aab:	89 8c 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],ecx
     ab2:	4c 89 f7             	mov    rdi,r14
     ab5:	48 89 de             	mov    rsi,rbx
     ab8:	e8 00 00 00 00       	call   abd <main+0xabd>
     abd:	31 f6                	xor    esi,esi
     abf:	48 8b 54 24 50       	mov    rdx,QWORD PTR [rsp+0x50]
     ac4:	4c 89 f7             	mov    rdi,r14
     ac7:	44 8b ac 24 80 00 00 	mov    r13d,DWORD PTR [rsp+0x80]
     ace:	00 
     acf:	89 b4 24 a0 00 00 00 	mov    DWORD PTR [rsp+0xa0],esi
     ad6:	48 89 de             	mov    rsi,rbx
     ad9:	e8 00 00 00 00       	call   ade <main+0xade>
     ade:	b8 50 c3 00 00       	mov    eax,0xc350
     ae3:	ba 50 c3 00 00       	mov    edx,0xc350
     ae8:	8b ac 24 84 00 00 00 	mov    ebp,DWORD PTR [rsp+0x84]
     aef:	41 39 c5             	cmp    r13d,eax
     af2:	b9 50 c3 00 00       	mov    ecx,0xc350
     af7:	f3 0f 6f 84 24 84 00 	movdqu xmm0,XMMWORD PTR [rsp+0x84]
     afe:	00 00 
     b00:	44 8b b4 24 a0 00 00 	mov    r14d,DWORD PTR [rsp+0xa0]
     b07:	00 
     b08:	66 0f 6e bc 24 90 00 	movd   xmm7,DWORD PTR [rsp+0x90]
     b0f:	00 00 
     b11:	41 0f 46 c5          	cmovbe eax,r13d
     b15:	39 d5                	cmp    ebp,edx
     b17:	0f 46 d5             	cmovbe edx,ebp
     b1a:	66 0f 6f c8          	movdqa xmm1,xmm0
     b1e:	66 0f 73 d9 08       	psrldq xmm1,0x8
     b23:	66 0f 7e 7c 24 10    	movd   DWORD PTR [rsp+0x10],xmm7
     b29:	66 0f 6e bc 24 8c 00 	movd   xmm7,DWORD PTR [rsp+0x8c]
     b30:	00 00 
     b32:	01 d0                	add    eax,edx
     b34:	8b 94 24 88 00 00 00 	mov    edx,DWORD PTR [rsp+0x88]
     b3b:	66 0f fe c1          	paddd  xmm0,xmm1
     b3f:	66 0f 6f c8          	movdqa xmm1,xmm0
     b43:	66 0f 7e 7c 24 38    	movd   DWORD PTR [rsp+0x38],xmm7
     b49:	66 0f 6e bc 24 88 00 	movd   xmm7,DWORD PTR [rsp+0x88]
     b50:	00 00 
     b52:	39 ca                	cmp    edx,ecx
     b54:	66 0f 73 d9 04       	psrldq xmm1,0x4
     b59:	0f 47 d1             	cmova  edx,ecx
     b5c:	66 0f fe c1          	paddd  xmm0,xmm1
     b60:	66 0f 7e 7c 24 30    	movd   DWORD PTR [rsp+0x30],xmm7
     b66:	01 d0                	add    eax,edx
     b68:	8b 94 24 90 00 00 00 	mov    edx,DWORD PTR [rsp+0x90]
     b6f:	39 ca                	cmp    edx,ecx
     b71:	0f 47 d1             	cmova  edx,ecx
     b74:	01 d0                	add    eax,edx
     b76:	8b 94 24 8c 00 00 00 	mov    edx,DWORD PTR [rsp+0x8c]
     b7d:	39 ca                	cmp    edx,ecx
     b7f:	0f 47 d1             	cmova  edx,ecx
     b82:	8d 3c 10             	lea    edi,[rax+rdx*1]
     b85:	8b 94 24 a4 00 00 00 	mov    edx,DWORD PTR [rsp+0xa4]
     b8c:	66 0f 7e c0          	movd   eax,xmm0
     b90:	66 0f ef c0          	pxor   xmm0,xmm0
     b94:	f2 0f 2a c7          	cvtsi2sd xmm0,edi
     b98:	89 7c 24 40          	mov    DWORD PTR [rsp+0x40],edi
     b9c:	f2 0f 59 05 00 00 00 	mulsd  xmm0,QWORD PTR [rip+0x0]        # ba4 <main+0xba4>
     ba3:	00 
     ba4:	44 01 f2             	add    edx,r14d
     ba7:	03 94 24 a8 00 00 00 	add    edx,DWORD PTR [rsp+0xa8]
     bae:	03 94 24 b0 00 00 00 	add    edx,DWORD PTR [rsp+0xb0]
     bb5:	03 94 24 ac 00 00 00 	add    edx,DWORD PTR [rsp+0xac]
     bbc:	89 d1                	mov    ecx,edx
     bbe:	41 89 d4             	mov    r12d,edx
     bc1:	ba 00 00 00 00       	mov    edx,0x0
     bc6:	81 e9 90 d0 03 00    	sub    ecx,0x3d090
     bcc:	0f 43 d1             	cmovae edx,ecx
     bcf:	44 01 e8             	add    eax,r13d
     bd2:	89 44 24 28          	mov    DWORD PTR [rsp+0x28],eax
     bd6:	89 54 24 08          	mov    DWORD PTR [rsp+0x8],edx
     bda:	0f 84 a5 05 00 00    	je     1185 <main+0x1185>
     be0:	f2 0f 10 15 00 00 00 	movsd  xmm2,QWORD PTR [rip+0x0]        # be8 <main+0xbe8>
     be7:	00 
     be8:	66 0f 28 f0          	movapd xmm6,xmm0
     bec:	89 c0                	mov    eax,eax
     bee:	66 0f ef c9          	pxor   xmm1,xmm1
     bf2:	f2 48 0f 2a c8       	cvtsi2sd xmm1,rax
     bf7:	f2 0f 5e f1          	divsd  xmm6,xmm1
     bfb:	f2 0f 5e c2          	divsd  xmm0,xmm2
     bff:	f2 0f 11 74 24 48    	movsd  QWORD PTR [rsp+0x48],xmm6
     c05:	f2 0f 11 44 24 58    	movsd  QWORD PTR [rsp+0x58],xmm0
     c0b:	48 85 db             	test   rbx,rbx
     c0e:	0f 88 bc 06 00 00    	js     12d0 <main+0x12d0>
     c14:	66 0f ef c0          	pxor   xmm0,xmm0
     c18:	f2 48 0f 2a c3       	cvtsi2sd xmm0,rbx
     c1d:	f2 0f 10 35 00 00 00 	movsd  xmm6,QWORD PTR [rip+0x0]        # c25 <main+0xc25>
     c24:	00 
     c25:	66 0f 28 c8          	movapd xmm1,xmm0
     c29:	48 8b 0c 24          	mov    rcx,QWORD PTR [rsp]
     c2d:	ba 50 c3 00 00       	mov    edx,0xc350
     c32:	41 b9 f0 49 02 00    	mov    r9d,0x249f0
     c38:	41 b8 90 d0 03 00    	mov    r8d,0x3d090
     c3e:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # c45 <main+0xc45>
     c45:	bf 02 00 00 00       	mov    edi,0x2
     c4a:	f2 0f 5e ce          	divsd  xmm1,xmm6
     c4e:	b8 02 00 00 00       	mov    eax,0x2
     c53:	f2 0f 11 54 24 78    	movsd  QWORD PTR [rsp+0x78],xmm2
     c59:	f2 0f 59 05 00 00 00 	mulsd  xmm0,QWORD PTR [rip+0x0]        # c61 <main+0xc61>
     c60:	00 
     c61:	f2 0f 11 74 24 70    	movsd  QWORD PTR [rsp+0x70],xmm6
     c67:	f2 0f 11 44 24 68    	movsd  QWORD PTR [rsp+0x68],xmm0
     c6d:	f2 0f 11 4c 24 60    	movsd  QWORD PTR [rsp+0x60],xmm1
     c73:	e8 00 00 00 00       	call   c78 <main+0xc78>
     c78:	41 89 e9             	mov    r9d,ebp
     c7b:	45 89 e8             	mov    r8d,r13d
     c7e:	b9 90 d0 03 00       	mov    ecx,0x3d090
     c83:	8b 9c 24 94 00 00 00 	mov    ebx,DWORD PTR [rsp+0x94]
     c8a:	52                   	push   rdx
     c8b:	bf 02 00 00 00       	mov    edi,0x2
     c90:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # c97 <main+0xc97>
     c97:	68 f0 49 02 00       	push   0x249f0
     c9c:	53                   	push   rbx
     c9d:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
     ca1:	50                   	push   rax
     ca2:	8b 44 24 30          	mov    eax,DWORD PTR [rsp+0x30]
     ca6:	50                   	push   rax
     ca7:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
     cab:	50                   	push   rax
     cac:	f2 0f 10 44 24 78    	movsd  xmm0,QWORD PTR [rsp+0x78]
     cb2:	b8 02 00 00 00       	mov    eax,0x2
     cb7:	f2 0f 10 8c 24 88 00 	movsd  xmm1,QWORD PTR [rsp+0x88]
     cbe:	00 00 
     cc0:	8b 54 24 58          	mov    edx,DWORD PTR [rsp+0x58]
     cc4:	e8 00 00 00 00       	call   cc9 <main+0xcc9>
     cc9:	48 83 c4 30          	add    rsp,0x30
     ccd:	45 85 e4             	test   r12d,r12d
     cd0:	66 0f ef c0          	pxor   xmm0,xmm0
     cd4:	f2 0f 10 54 24 78    	movsd  xmm2,QWORD PTR [rsp+0x78]
     cda:	74 1c                	je     cf8 <main+0xcf8>
     cdc:	44 89 e0             	mov    eax,r12d
     cdf:	66 0f ef c0          	pxor   xmm0,xmm0
     ce3:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
     ce8:	f2 0f 5e d0          	divsd  xmm2,xmm0
     cec:	f2 0f 10 05 00 00 00 	movsd  xmm0,QWORD PTR [rip+0x0]        # cf4 <main+0xcf4>
     cf3:	00 
     cf4:	f2 0f 59 c2          	mulsd  xmm0,xmm2
     cf8:	8b 4c 24 08          	mov    ecx,DWORD PTR [rsp+0x8]
     cfc:	44 89 e2             	mov    edx,r12d
     cff:	bf 02 00 00 00       	mov    edi,0x2
     d04:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # d0b <main+0xd0b>
     d0b:	b8 01 00 00 00       	mov    eax,0x1
     d10:	e8 00 00 00 00       	call   d15 <main+0xd15>
     d15:	81 7c 24 40 90 d0 03 	cmp    DWORD PTR [rsp+0x40],0x3d090
     d1c:	00 
     d1d:	0f 95 c0             	setne  al
     d20:	81 fb f0 49 02 00    	cmp    ebx,0x249f0
     d26:	0f 95 c2             	setne  dl
     d29:	08 d0                	or     al,dl
     d2b:	0f 85 54 05 00 00    	jne    1285 <main+0x1285>
     d31:	bb 03 00 00 00       	mov    ebx,0x3
     d36:	81 7c 24 28 90 d0 03 	cmp    DWORD PTR [rsp+0x28],0x3d090
     d3d:	00 
     d3e:	0f 85 41 05 00 00    	jne    1285 <main+0x1285>
     d44:	4c 8b 24 24          	mov    r12,QWORD PTR [rsp]
     d48:	48 8b 6c 24 20       	mov    rbp,QWORD PTR [rsp+0x20]
     d4d:	4c 89 fa             	mov    rdx,r15
     d50:	44 89 ac 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r13d
     d57:	00 
     d58:	4c 89 e6             	mov    rsi,r12
     d5b:	48 89 ef             	mov    rdi,rbp
     d5e:	e8 00 00 00 00       	call   d63 <main+0xd63>
     d63:	48 8b 54 24 50       	mov    rdx,QWORD PTR [rsp+0x50]
     d68:	4c 89 e6             	mov    rsi,r12
     d6b:	48 89 ef             	mov    rdi,rbp
     d6e:	44 89 b4 24 a0 00 00 	mov    DWORD PTR [rsp+0xa0],r14d
     d75:	00 
     d76:	44 8b ac 24 80 00 00 	mov    r13d,DWORD PTR [rsp+0x80]
     d7d:	00 
     d7e:	e8 00 00 00 00       	call   d83 <main+0xd83>
     d83:	44 8b b4 24 a0 00 00 	mov    r14d,DWORD PTR [rsp+0xa0]
     d8a:	00 
     d8b:	83 eb 01             	sub    ebx,0x1
     d8e:	75 b4                	jne    d44 <main+0xd44>
     d90:	48 8d bc 24 30 02 00 	lea    rdi,[rsp+0x230]
     d97:	00 
     d98:	31 ed                	xor    ebp,ebp
     d9a:	48 8d 84 24 c0 00 00 	lea    rax,[rsp+0xc0]
     da1:	00 
     da2:	4c 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],r15
     da7:	4c 8d a4 24 40 01 00 	lea    r12,[rsp+0x140]
     dae:	00 
     daf:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
     db4:	49 89 ef             	mov    r15,rbp
     db7:	89 dd                	mov    ebp,ebx
     db9:	48 89 7c 24 40       	mov    QWORD PTR [rsp+0x40],rdi
     dbe:	48 8b 5c 24 20       	mov    rbx,QWORD PTR [rsp+0x20]
     dc3:	4c 89 64 24 48       	mov    QWORD PTR [rsp+0x48],r12
     dc8:	4c 8b 24 24          	mov    r12,QWORD PTR [rsp]
     dcc:	e8 00 00 00 00       	call   dd1 <main+0xdd1>
     dd1:	48 8b 54 24 50       	mov    rdx,QWORD PTR [rsp+0x50]
     dd6:	4c 89 e6             	mov    rsi,r12
     dd9:	48 89 df             	mov    rdi,rbx
     ddc:	44 89 b4 24 a0 00 00 	mov    DWORD PTR [rsp+0xa0],r14d
     de3:	00 
     de4:	f2 0f 11 04 24       	movsd  QWORD PTR [rsp],xmm0
     de9:	e8 00 00 00 00       	call   dee <main+0xdee>
     dee:	e8 00 00 00 00       	call   df3 <main+0xdf3>
     df3:	66 0f 28 c8          	movapd xmm1,xmm0
     df7:	f2 0f 5c 0c 24       	subsd  xmm1,QWORD PTR [rsp]
     dfc:	f2 0f 11 4c 24 30    	movsd  QWORD PTR [rsp+0x30],xmm1
     e02:	e8 00 00 00 00       	call   e07 <main+0xe07>
     e07:	4c 8b 74 24 58       	mov    r14,QWORD PTR [rsp+0x58]
     e0c:	4c 89 e6             	mov    rsi,r12
     e0f:	48 89 df             	mov    rdi,rbx
     e12:	44 89 ac 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r13d
     e19:	00 
     e1a:	4c 89 f2             	mov    rdx,r14
     e1d:	f2 0f 11 04 24       	movsd  QWORD PTR [rsp],xmm0
     e22:	e8 00 00 00 00       	call   e27 <main+0xe27>
     e27:	e8 00 00 00 00       	call   e2c <main+0xe2c>
     e2c:	66 0f 28 f8          	movapd xmm7,xmm0
     e30:	f2 0f 5c 3c 24       	subsd  xmm7,QWORD PTR [rsp]
     e35:	f2 0f 11 3c 24       	movsd  QWORD PTR [rsp],xmm7
     e3a:	e8 00 00 00 00       	call   e3f <main+0xe3f>
     e3f:	4c 89 f2             	mov    rdx,r14
     e42:	4c 89 e6             	mov    rsi,r12
     e45:	48 89 df             	mov    rdi,rbx
     e48:	f2 0f 11 44 24 08    	movsd  QWORD PTR [rsp+0x8],xmm0
     e4e:	e8 00 00 00 00       	call   e53 <main+0xe53>
     e53:	44 8b ac 24 80 00 00 	mov    r13d,DWORD PTR [rsp+0x80]
     e5a:	00 
     e5b:	e8 00 00 00 00       	call   e60 <main+0xe60>
     e60:	f2 0f 10 24 24       	movsd  xmm4,QWORD PTR [rsp]
     e65:	66 0f 28 d8          	movapd xmm3,xmm0
     e69:	f2 0f 5c 5c 24 08    	subsd  xmm3,QWORD PTR [rsp+0x8]
     e6f:	66 0f 14 e3          	unpcklpd xmm4,xmm3
     e73:	f2 0f 11 5c 24 28    	movsd  QWORD PTR [rsp+0x28],xmm3
     e79:	0f 29 64 24 10       	movaps XMMWORD PTR [rsp+0x10],xmm4
     e7e:	e8 00 00 00 00       	call   e83 <main+0xe83>
     e83:	48 8b 54 24 50       	mov    rdx,QWORD PTR [rsp+0x50]
     e88:	4c 89 e6             	mov    rsi,r12
     e8b:	48 89 df             	mov    rdi,rbx
     e8e:	f2 0f 11 44 24 08    	movsd  QWORD PTR [rsp+0x8],xmm0
     e94:	e8 00 00 00 00       	call   e99 <main+0xe99>
     e99:	44 8b b4 24 a0 00 00 	mov    r14d,DWORD PTR [rsp+0xa0]
     ea0:	00 
     ea1:	e8 00 00 00 00       	call   ea6 <main+0xea6>
     ea6:	f2 0f 10 4c 24 30    	movsd  xmm1,QWORD PTR [rsp+0x30]
     eac:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
     eb1:	44 89 ea             	mov    edx,r13d
     eb4:	66 0f 28 d0          	movapd xmm2,xmm0
     eb8:	f2 0f 5c 54 24 08    	subsd  xmm2,QWORD PTR [rsp+0x8]
     ebe:	f2 0f 10 5c 24 28    	movsd  xmm3,QWORD PTR [rsp+0x28]
     ec4:	44 31 f2             	xor    edx,r14d
     ec7:	66 0f 28 c1          	movapd xmm0,xmm1
     ecb:	f2 0f 58 1c 24       	addsd  xmm3,QWORD PTR [rsp]
     ed0:	66 0f 28 64 24 10    	movapd xmm4,XMMWORD PTR [rsp+0x10]
     ed6:	31 d5                	xor    ebp,edx
     ed8:	f2 0f 59 1d 00 00 00 	mulsd  xmm3,QWORD PTR [rip+0x0]        # ee0 <main+0xee0>
     edf:	00 
     ee0:	f2 0f 58 ca          	addsd  xmm1,xmm2
     ee4:	f2 0f 59 0d 00 00 00 	mulsd  xmm1,QWORD PTR [rip+0x0]        # eec <main+0xeec>
     eeb:	00 
     eec:	66 0f 14 c2          	unpcklpd xmm0,xmm2
     ef0:	42 0f 29 04 f8       	movaps XMMWORD PTR [rax+r15*8],xmm0
     ef5:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
     efa:	42 0f 29 24 f8       	movaps XMMWORD PTR [rax+r15*8],xmm4
     eff:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
     f04:	f2 0f 5e d9          	divsd  xmm3,xmm1
     f08:	f2 42 0f 11 1c b8    	movsd  QWORD PTR [rax+r15*4],xmm3
     f0e:	49 83 c7 02          	add    r15,0x2
     f12:	49 83 ff 1e          	cmp    r15,0x1e
     f16:	0f 85 b0 fe ff ff    	jne    dcc <main+0xdcc>
     f1c:	48 8b 7c 24 40       	mov    rdi,QWORD PTR [rsp+0x40]
     f21:	48 8d 0d 00 00 00 00 	lea    rcx,[rip+0x0]        # f28 <main+0xf28>
     f28:	ba 08 00 00 00       	mov    edx,0x8
     f2d:	89 eb                	mov    ebx,ebp
     f2f:	be 1e 00 00 00       	mov    esi,0x1e
     f34:	4c 8b 64 24 48       	mov    r12,QWORD PTR [rsp+0x48]
     f39:	e8 00 00 00 00       	call   f3e <main+0xf3e>
     f3e:	66 0f ef c9          	pxor   xmm1,xmm1
     f42:	66 0f ef db          	pxor   xmm3,xmm3
     f46:	f2 0f 10 84 24 a0 02 	movsd  xmm0,QWORD PTR [rsp+0x2a0]
     f4d:	00 00 
     f4f:	f2 0f 58 84 24 a8 02 	addsd  xmm0,QWORD PTR [rsp+0x2a8]
     f56:	00 00 
     f58:	f2 0f 59 05 00 00 00 	mulsd  xmm0,QWORD PTR [rip+0x0]        # f60 <main+0xf60>
     f5f:	00 
     f60:	66 0f 2f c1          	comisd xmm0,xmm1
     f64:	76 1e                	jbe    f84 <main+0xf84>
     f66:	f2 0f 10 9c 24 e0 02 	movsd  xmm3,QWORD PTR [rsp+0x2e0]
     f6d:	00 00 
     f6f:	f2 0f 5c 9c 24 68 02 	subsd  xmm3,QWORD PTR [rsp+0x268]
     f76:	00 00 
     f78:	f2 0f 5e d8          	divsd  xmm3,xmm0
     f7c:	f2 0f 59 1d 00 00 00 	mulsd  xmm3,QWORD PTR [rip+0x0]        # f84 <main+0xf84>
     f83:	00 
     f84:	48 8d 0d 00 00 00 00 	lea    rcx,[rip+0x0]        # f8b <main+0xf8b>
     f8b:	ba 08 00 00 00       	mov    edx,0x8
     f90:	be 1e 00 00 00       	mov    esi,0x1e
     f95:	4c 89 e7             	mov    rdi,r12
     f98:	f2 0f 11 5c 24 08    	movsd  QWORD PTR [rsp+0x8],xmm3
     f9e:	f2 0f 11 04 24       	movsd  QWORD PTR [rsp],xmm0
     fa3:	e8 00 00 00 00       	call   fa8 <main+0xfa8>
     fa8:	f2 0f 10 04 24       	movsd  xmm0,QWORD PTR [rsp]
     fad:	f2 0f 10 8c 24 b0 01 	movsd  xmm1,QWORD PTR [rsp+0x1b0]
     fb4:	00 00 
     fb6:	f2 0f 58 8c 24 b8 01 	addsd  xmm1,QWORD PTR [rsp+0x1b8]
     fbd:	00 00 
     fbf:	f2 0f 10 3d 00 00 00 	movsd  xmm7,QWORD PTR [rip+0x0]        # fc7 <main+0xfc7>
     fc6:	00 
     fc7:	f2 0f 10 5c 24 08    	movsd  xmm3,QWORD PTR [rsp+0x8]
     fcd:	f2 0f 59 f9          	mulsd  xmm7,xmm1
     fd1:	66 0f ef c9          	pxor   xmm1,xmm1
     fd5:	66 0f 2f f9          	comisd xmm7,xmm1
     fd9:	f2 0f 11 7c 24 10    	movsd  QWORD PTR [rsp+0x10],xmm7
     fdf:	0f 86 68 03 00 00    	jbe    134d <main+0x134d>
     fe5:	f2 0f 10 8c 24 f0 01 	movsd  xmm1,QWORD PTR [rsp+0x1f0]
     fec:	00 00 
     fee:	f2 0f 5c 8c 24 78 01 	subsd  xmm1,QWORD PTR [rsp+0x178]
     ff5:	00 00 
     ff7:	f2 0f 5e cf          	divsd  xmm1,xmm7
     ffb:	f2 0f 59 0d 00 00 00 	mulsd  xmm1,QWORD PTR [rip+0x0]        # 1003 <main+0x1003>
    1002:	00 
    1003:	f2 0f 11 0c 24       	movsd  QWORD PTR [rsp],xmm1
    1008:	48 8b 7c 24 38       	mov    rdi,QWORD PTR [rsp+0x38]
    100d:	ba 08 00 00 00       	mov    edx,0x8
    1012:	be 0f 00 00 00       	mov    esi,0xf
    1017:	48 8d 0d 00 00 00 00 	lea    rcx,[rip+0x0]        # 101e <main+0x101e>
    101e:	f2 0f 11 5c 24 30    	movsd  QWORD PTR [rsp+0x30],xmm3
    1024:	f2 0f 11 44 24 28    	movsd  QWORD PTR [rsp+0x28],xmm0
    102a:	e8 00 00 00 00       	call   102f <main+0x102f>
    102f:	f2 0f 10 44 24 28    	movsd  xmm0,QWORD PTR [rsp+0x28]
    1035:	f2 0f 10 4c 24 68    	movsd  xmm1,QWORD PTR [rsp+0x68]
    103b:	f2 0f 10 54 24 60    	movsd  xmm2,QWORD PTR [rsp+0x60]
    1041:	f2 0f 10 5c 24 30    	movsd  xmm3,QWORD PTR [rsp+0x30]
    1047:	f2 0f 10 bc 24 f8 00 	movsd  xmm7,QWORD PTR [rsp+0xf8]
    104e:	00 00 
    1050:	66 0f 28 e0          	movapd xmm4,xmm0
    1054:	f2 0f 5e 44 24 70    	divsd  xmm0,QWORD PTR [rsp+0x70]
    105a:	f2 0f 5e 25 00 00 00 	divsd  xmm4,QWORD PTR [rip+0x0]        # 1062 <main+0x1062>
    1061:	00 
    1062:	f2 0f 5e c8          	divsd  xmm1,xmm0
    1066:	f2 0f 11 7c 24 08    	movsd  QWORD PTR [rsp+0x8],xmm7
    106c:	f2 0f 5e d0          	divsd  xmm2,xmm0
    1070:	66 0f ef c0          	pxor   xmm0,xmm0
    1074:	66 0f 2f f8          	comisd xmm7,xmm0
    1078:	0f 86 80 02 00 00    	jbe    12fe <main+0x12fe>
    107e:	f2 0f 10 ac 24 18 01 	movsd  xmm5,QWORD PTR [rsp+0x118]
    1085:	00 00 
    1087:	48 8b 2d 00 00 00 00 	mov    rbp,QWORD PTR [rip+0x0]        # 108e <main+0x108e>
    108e:	f2 0f 5c ac 24 d8 00 	subsd  xmm5,QWORD PTR [rsp+0xd8]
    1095:	00 00 
    1097:	f2 0f 5e ef          	divsd  xmm5,xmm7
    109b:	66 48 0f 6e fd       	movq   xmm7,rbp
    10a0:	66 0f 2f fb          	comisd xmm7,xmm3
    10a4:	f2 0f 59 2d 00 00 00 	mulsd  xmm5,QWORD PTR [rip+0x0]        # 10ac <main+0x10ac>
    10ab:	00 
    10ac:	0f 82 8f 02 00 00    	jb     1341 <main+0x1341>
    10b2:	48 8d 15 00 00 00 00 	lea    rdx,[rip+0x0]        # 10b9 <main+0x10b9>
    10b9:	66 0f 28 c4          	movapd xmm0,xmm4
    10bd:	bf 02 00 00 00       	mov    edi,0x2
    10c2:	b8 04 00 00 00       	mov    eax,0x4
    10c7:	f2 0f 11 6c 24 28    	movsd  QWORD PTR [rsp+0x28],xmm5
    10cd:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 10d4 <main+0x10d4>
    10d4:	e8 00 00 00 00       	call   10d9 <main+0x10d9>
    10d9:	f2 0f 10 6c 24 28    	movsd  xmm5,QWORD PTR [rsp+0x28]
    10df:	66 48 0f 6e f5       	movq   xmm6,rbp
    10e4:	48 8d 0d 00 00 00 00 	lea    rcx,[rip+0x0]        # 10eb <main+0x10eb>
    10eb:	66 0f 2f f5          	comisd xmm6,xmm5
    10ef:	0f 83 40 02 00 00    	jae    1335 <main+0x1335>
    10f5:	66 48 0f 6e fd       	movq   xmm7,rbp
    10fa:	66 0f 2f 3c 24       	comisd xmm7,QWORD PTR [rsp]
    10ff:	0f 82 ed 01 00 00    	jb     12f2 <main+0x12f2>
    1105:	48 8d 15 00 00 00 00 	lea    rdx,[rip+0x0]        # 110c <main+0x110c>
    110c:	f2 0f 10 54 24 60    	movsd  xmm2,QWORD PTR [rsp+0x60]
    1112:	f2 0f 10 1c 24       	movsd  xmm3,QWORD PTR [rsp]
    1117:	bf 02 00 00 00       	mov    edi,0x2
    111c:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 1123 <main+0x1123>
    1123:	f2 0f 10 4c 24 68    	movsd  xmm1,QWORD PTR [rsp+0x68]
    1129:	f2 0f 10 44 24 10    	movsd  xmm0,QWORD PTR [rsp+0x10]
    112f:	b8 06 00 00 00       	mov    eax,0x6
    1134:	f2 0f 5e 44 24 70    	divsd  xmm0,QWORD PTR [rsp+0x70]
    113a:	f2 0f 5e d0          	divsd  xmm2,xmm0
    113e:	f2 0f 10 64 24 08    	movsd  xmm4,QWORD PTR [rsp+0x8]
    1144:	f2 0f 10 74 24 10    	movsd  xmm6,QWORD PTR [rsp+0x10]
    114a:	f2 0f 5e 35 00 00 00 	divsd  xmm6,QWORD PTR [rip+0x0]        # 1152 <main+0x1152>
    1151:	00 
    1152:	f2 0f 5e c8          	divsd  xmm1,xmm0
    1156:	66 0f 28 c6          	movapd xmm0,xmm6
    115a:	e8 00 00 00 00       	call   115f <main+0x115f>
    115f:	89 da                	mov    edx,ebx
    1161:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 1168 <main+0x1168>
    1168:	31 c0                	xor    eax,eax
    116a:	bf 02 00 00 00       	mov    edi,0x2
    116f:	e8 00 00 00 00       	call   1174 <main+0x1174>
    1174:	48 8b 7c 24 20       	mov    rdi,QWORD PTR [rsp+0x20]
    1179:	e8 00 00 00 00       	call   117e <main+0x117e>
    117e:	31 c0                	xor    eax,eax
    1180:	e9 56 ef ff ff       	jmp    db <main+0xdb>
    1185:	f2 0f 10 15 00 00 00 	movsd  xmm2,QWORD PTR [rip+0x0]        # 118d <main+0x118d>
    118c:	00 
    118d:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
    1191:	f2 0f 5e c2          	divsd  xmm0,xmm2
    1195:	f2 0f 11 44 24 48    	movsd  QWORD PTR [rsp+0x48],xmm0
    119b:	48 85 c0             	test   rax,rax
    119e:	0f 88 0a 01 00 00    	js     12ae <main+0x12ae>
    11a4:	66 0f ef c0          	pxor   xmm0,xmm0
    11a8:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    11ad:	f2 0f 10 35 00 00 00 	movsd  xmm6,QWORD PTR [rip+0x0]        # 11b5 <main+0x11b5>
    11b4:	00 
    11b5:	66 0f 28 c8          	movapd xmm1,xmm0
    11b9:	48 8b 0c 24          	mov    rcx,QWORD PTR [rsp]
    11bd:	41 b9 f0 49 02 00    	mov    r9d,0x249f0
    11c3:	41 b8 90 d0 03 00    	mov    r8d,0x3d090
    11c9:	ba 50 c3 00 00       	mov    edx,0xc350
    11ce:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 11d5 <main+0x11d5>
    11d5:	bf 02 00 00 00       	mov    edi,0x2
    11da:	f2 0f 5e ce          	divsd  xmm1,xmm6
    11de:	b8 02 00 00 00       	mov    eax,0x2
    11e3:	f2 0f 11 54 24 58    	movsd  QWORD PTR [rsp+0x58],xmm2
    11e9:	f2 0f 59 05 00 00 00 	mulsd  xmm0,QWORD PTR [rip+0x0]        # 11f1 <main+0x11f1>
    11f0:	00 
    11f1:	f2 0f 11 74 24 70    	movsd  QWORD PTR [rsp+0x70],xmm6
    11f7:	f2 0f 11 44 24 68    	movsd  QWORD PTR [rsp+0x68],xmm0
    11fd:	f2 0f 11 4c 24 60    	movsd  QWORD PTR [rsp+0x60],xmm1
    1203:	e8 00 00 00 00       	call   1208 <main+0x1208>
    1208:	31 d2                	xor    edx,edx
    120a:	66 0f ef c0          	pxor   xmm0,xmm0
    120e:	41 89 e9             	mov    r9d,ebp
    1211:	8b 9c 24 94 00 00 00 	mov    ebx,DWORD PTR [rsp+0x94]
    1218:	50                   	push   rax
    1219:	45 89 e8             	mov    r8d,r13d
    121c:	b9 90 d0 03 00       	mov    ecx,0x3d090
    1221:	68 f0 49 02 00       	push   0x249f0
    1226:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 122d <main+0x122d>
    122d:	bf 02 00 00 00       	mov    edi,0x2
    1232:	53                   	push   rbx
    1233:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
    1237:	50                   	push   rax
    1238:	8b 44 24 30          	mov    eax,DWORD PTR [rsp+0x30]
    123c:	50                   	push   rax
    123d:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
    1241:	50                   	push   rax
    1242:	f2 0f 10 4c 24 78    	movsd  xmm1,QWORD PTR [rsp+0x78]
    1248:	b8 02 00 00 00       	mov    eax,0x2
    124d:	e8 00 00 00 00       	call   1252 <main+0x1252>
    1252:	48 83 c4 30          	add    rsp,0x30
    1256:	45 85 e4             	test   r12d,r12d
    1259:	f2 0f 10 54 24 58    	movsd  xmm2,QWORD PTR [rsp+0x58]
    125f:	0f 85 77 fa ff ff    	jne    cdc <main+0xcdc>
    1265:	8b 4c 24 08          	mov    ecx,DWORD PTR [rsp+0x8]
    1269:	66 0f ef c0          	pxor   xmm0,xmm0
    126d:	31 d2                	xor    edx,edx
    126f:	bf 02 00 00 00       	mov    edi,0x2
    1274:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 127b <main+0x127b>
    127b:	b8 01 00 00 00       	mov    eax,0x1
    1280:	e8 00 00 00 00       	call   1285 <main+0x1285>
    1285:	48 8b 3d 00 00 00 00 	mov    rdi,QWORD PTR [rip+0x0]        # 128c <main+0x128c>
    128c:	48 8d 15 00 00 00 00 	lea    rdx,[rip+0x0]        # 1293 <main+0x1293>
    1293:	be 02 00 00 00       	mov    esi,0x2
    1298:	31 c0                	xor    eax,eax
    129a:	e8 00 00 00 00       	call   129f <main+0x129f>
    129f:	48 8b 7c 24 20       	mov    rdi,QWORD PTR [rsp+0x20]
    12a4:	e8 00 00 00 00       	call   12a9 <main+0x12a9>
    12a9:	e9 28 ee ff ff       	jmp    d6 <main+0xd6>
    12ae:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
    12b2:	66 0f ef c0          	pxor   xmm0,xmm0
    12b6:	48 89 f8             	mov    rax,rdi
    12b9:	83 e7 01             	and    edi,0x1
    12bc:	48 d1 e8             	shr    rax,1
    12bf:	48 09 f8             	or     rax,rdi
    12c2:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    12c7:	f2 0f 58 c0          	addsd  xmm0,xmm0
    12cb:	e9 dd fe ff ff       	jmp    11ad <main+0x11ad>
    12d0:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
    12d4:	66 0f ef c0          	pxor   xmm0,xmm0
    12d8:	48 89 f8             	mov    rax,rdi
    12db:	83 e7 01             	and    edi,0x1
    12de:	48 d1 e8             	shr    rax,1
    12e1:	48 09 f8             	or     rax,rdi
    12e4:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    12e9:	f2 0f 58 c0          	addsd  xmm0,xmm0
    12ed:	e9 2b f9 ff ff       	jmp    c1d <main+0xc1d>
    12f2:	48 8d 15 00 00 00 00 	lea    rdx,[rip+0x0]        # 12f9 <main+0x12f9>
    12f9:	e9 0e fe ff ff       	jmp    110c <main+0x110c>
    12fe:	48 8b 2d 00 00 00 00 	mov    rbp,QWORD PTR [rip+0x0]        # 1305 <main+0x1305>
    1305:	66 48 0f 6e fd       	movq   xmm7,rbp
    130a:	66 0f 2f fb          	comisd xmm7,xmm3
    130e:	72 4a                	jb     135a <main+0x135a>
    1310:	48 8d 15 00 00 00 00 	lea    rdx,[rip+0x0]        # 1317 <main+0x1317>
    1317:	66 0f 28 c4          	movapd xmm0,xmm4
    131b:	bf 02 00 00 00       	mov    edi,0x2
    1320:	b8 04 00 00 00       	mov    eax,0x4
    1325:	48 8d 35 00 00 00 00 	lea    rsi,[rip+0x0]        # 132c <main+0x132c>
    132c:	e8 00 00 00 00       	call   1331 <main+0x1331>
    1331:	66 0f ef ed          	pxor   xmm5,xmm5
    1335:	48 8d 0d 00 00 00 00 	lea    rcx,[rip+0x0]        # 133c <main+0x133c>
    133c:	e9 b4 fd ff ff       	jmp    10f5 <main+0x10f5>
    1341:	48 8d 15 00 00 00 00 	lea    rdx,[rip+0x0]        # 1348 <main+0x1348>
    1348:	e9 6c fd ff ff       	jmp    10b9 <main+0x10b9>
    134d:	48 c7 04 24 00 00 00 	mov    QWORD PTR [rsp],0x0
    1354:	00 
    1355:	e9 ae fc ff ff       	jmp    1008 <main+0x1008>
    135a:	48 8d 15 00 00 00 00 	lea    rdx,[rip+0x0]        # 1361 <main+0x1361>
    1361:	eb b4                	jmp    1317 <main+0x1317>
    1363:	b8 02 00 00 00       	mov    eax,0x2
    1368:	e9 6e ed ff ff       	jmp    db <main+0xdb>
    136d:	e8 00 00 00 00       	call   1372 <scan_br_pii_format_only+0x782>
