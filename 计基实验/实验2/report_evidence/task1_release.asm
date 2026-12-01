
report_evidence/task1_release:     file format elf64-x86-64


Disassembly of section .init:

0000000000401000 <_init>:
  401000:	f3 0f 1e fa          	endbr64
  401004:	48 83 ec 08          	sub    $0x8,%rsp
  401008:	48 8b 05 d1 3f 00 00 	mov    0x3fd1(%rip),%rax        # 404fe0 <__gmon_start__>
  40100f:	48 85 c0             	test   %rax,%rax
  401012:	74 02                	je     401016 <_init+0x16>
  401014:	ff d0                	call   *%rax
  401016:	48 83 c4 08          	add    $0x8,%rsp
  40101a:	c3                   	ret

Disassembly of section .plt:

0000000000401020 <.plt>:
  401020:	ff 35 ca 3f 00 00    	push   0x3fca(%rip)        # 404ff0 <_GLOBAL_OFFSET_TABLE_+0x8>
  401026:	ff 25 cc 3f 00 00    	jmp    *0x3fcc(%rip)        # 404ff8 <_GLOBAL_OFFSET_TABLE_+0x10>
  40102c:	0f 1f 40 00          	nopl   0x0(%rax)
  401030:	f3 0f 1e fa          	endbr64
  401034:	68 00 00 00 00       	push   $0x0
  401039:	e9 e2 ff ff ff       	jmp    401020 <_init+0x20>
  40103e:	66 90                	xchg   %ax,%ax
  401040:	f3 0f 1e fa          	endbr64
  401044:	68 01 00 00 00       	push   $0x1
  401049:	e9 d2 ff ff ff       	jmp    401020 <_init+0x20>
  40104e:	66 90                	xchg   %ax,%ax
  401050:	f3 0f 1e fa          	endbr64
  401054:	68 02 00 00 00       	push   $0x2
  401059:	e9 c2 ff ff ff       	jmp    401020 <_init+0x20>
  40105e:	66 90                	xchg   %ax,%ax
  401060:	f3 0f 1e fa          	endbr64
  401064:	68 03 00 00 00       	push   $0x3
  401069:	e9 b2 ff ff ff       	jmp    401020 <_init+0x20>
  40106e:	66 90                	xchg   %ax,%ax
  401070:	f3 0f 1e fa          	endbr64
  401074:	68 04 00 00 00       	push   $0x4
  401079:	e9 a2 ff ff ff       	jmp    401020 <_init+0x20>
  40107e:	66 90                	xchg   %ax,%ax
  401080:	f3 0f 1e fa          	endbr64
  401084:	68 05 00 00 00       	push   $0x5
  401089:	e9 92 ff ff ff       	jmp    401020 <_init+0x20>
  40108e:	66 90                	xchg   %ax,%ax
  401090:	f3 0f 1e fa          	endbr64
  401094:	68 06 00 00 00       	push   $0x6
  401099:	e9 82 ff ff ff       	jmp    401020 <_init+0x20>
  40109e:	66 90                	xchg   %ax,%ax
  4010a0:	f3 0f 1e fa          	endbr64
  4010a4:	68 07 00 00 00       	push   $0x7
  4010a9:	e9 72 ff ff ff       	jmp    401020 <_init+0x20>
  4010ae:	66 90                	xchg   %ax,%ax

Disassembly of section .plt.sec:

00000000004010b0 <__snprintf_chk@plt>:
  4010b0:	f3 0f 1e fa          	endbr64
  4010b4:	ff 25 46 3f 00 00    	jmp    *0x3f46(%rip)        # 405000 <__snprintf_chk@GLIBC_2.3.4>
  4010ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004010c0 <putchar@plt>:
  4010c0:	f3 0f 1e fa          	endbr64
  4010c4:	ff 25 3e 3f 00 00    	jmp    *0x3f3e(%rip)        # 405008 <putchar@GLIBC_2.2.5>
  4010ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004010d0 <puts@plt>:
  4010d0:	f3 0f 1e fa          	endbr64
  4010d4:	ff 25 36 3f 00 00    	jmp    *0x3f36(%rip)        # 405010 <puts@GLIBC_2.2.5>
  4010da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004010e0 <__stack_chk_fail@plt>:
  4010e0:	f3 0f 1e fa          	endbr64
  4010e4:	ff 25 2e 3f 00 00    	jmp    *0x3f2e(%rip)        # 405018 <__stack_chk_fail@GLIBC_2.4>
  4010ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004010f0 <gettimeofday@plt>:
  4010f0:	f3 0f 1e fa          	endbr64
  4010f4:	ff 25 26 3f 00 00    	jmp    *0x3f26(%rip)        # 405020 <gettimeofday@GLIBC_2.2.5>
  4010fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401100 <fputs@plt>:
  401100:	f3 0f 1e fa          	endbr64
  401104:	ff 25 1e 3f 00 00    	jmp    *0x3f1e(%rip)        # 405028 <fputs@GLIBC_2.2.5>
  40110a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401110 <putc@plt>:
  401110:	f3 0f 1e fa          	endbr64
  401114:	ff 25 16 3f 00 00    	jmp    *0x3f16(%rip)        # 405030 <putc@GLIBC_2.2.5>
  40111a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401120 <__printf_chk@plt>:
  401120:	f3 0f 1e fa          	endbr64
  401124:	ff 25 0e 3f 00 00    	jmp    *0x3f0e(%rip)        # 405038 <__printf_chk@GLIBC_2.3.4>
  40112a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

Disassembly of section .text:

0000000000401140 <main>:
  401140:	f3 0f 1e fa          	endbr64
  401144:	41 56                	push   %r14
  401146:	31 c0                	xor    %eax,%eax
  401148:	b9 39 00 00 00       	mov    $0x39,%ecx
  40114d:	bf 60 54 40 00       	mov    $0x405460,%edi
  401152:	41 55                	push   %r13
  401154:	41 54                	push   %r12
  401156:	41 bc 86 54 40 00    	mov    $0x405486,%r12d
  40115c:	55                   	push   %rbp
  40115d:	bd 01 00 00 00       	mov    $0x1,%ebp
  401162:	53                   	push   %rbx
  401163:	bb 60 54 40 00       	mov    $0x405460,%ebx
  401168:	48 83 ec 20          	sub    $0x20,%rsp
  40116c:	66 0f 6f 05 5c 1f 00 	movdqa 0x1f5c(%rip),%xmm0        # 4030d0 <_IO_stdin_used+0x10d0>
  401173:	00 
  401174:	f3 48 ab             	rep stos %rax,(%rdi)
  401177:	48 b8 68 75 61 6e 67 	movabs $0x7877676e617568,%rax
  40117e:	77 78 00 
  401181:	48 89 05 d8 42 00 00 	mov    %rax,0x42d8(%rip)        # 405460 <g_data>
  401188:	48 b8 55 32 30 32 35 	movabs $0x3834313532303255,%rax
  40118f:	31 34 38 
  401192:	48 89 05 cf 42 00 00 	mov    %rax,0x42cf(%rip)        # 405468 <g_data+0x8>
  401199:	b8 93 24 49 92       	mov    $0x92492493,%eax
  40119e:	66 0f 6e d0          	movd   %eax,%xmm2
  4011a2:	b8 2d 00 2d 00       	mov    $0x2d002d,%eax
  4011a7:	c7 05 be 42 00 00 38 	movl   $0x383238,0x42be(%rip)        # 40546f <g_data+0xf>
  4011ae:	32 38 00 
  4011b1:	66 0f 6e f8          	movd   %eax,%xmm7
  4011b5:	66 0f 70 da 00       	pshufd $0x0,%xmm2,%xmm3
  4011ba:	0f 11 05 b3 42 00 00 	movups %xmm0,0x42b3(%rip)        # 405474 <g_data+0x14>
  4011c1:	66 0f 72 e3 1f       	psrad  $0x1f,%xmm3
  4011c6:	66 0f 70 ff 00       	pshufd $0x0,%xmm7,%xmm7
  4011cb:	0f 29 7c 24 10       	movaps %xmm7,0x10(%rsp)
  4011d0:	41 89 e9             	mov    %ebp,%r9d
  4011d3:	4c 89 e7             	mov    %r12,%rdi
  4011d6:	41 b8 2d 20 40 00    	mov    $0x40202d,%r8d
  4011dc:	31 c0                	xor    %eax,%eax
  4011de:	b9 08 00 00 00       	mov    $0x8,%ecx
  4011e3:	ba 02 00 00 00       	mov    $0x2,%edx
  4011e8:	be 08 00 00 00       	mov    $0x8,%esi
  4011ed:	0f 29 1c 24          	movaps %xmm3,(%rsp)
  4011f1:	e8 ba fe ff ff       	call   4010b0 <__snprintf_chk@plt>
  4011f6:	49 8d 7c 24 08       	lea    0x8(%r12),%rdi
  4011fb:	41 89 e9             	mov    %ebp,%r9d
  4011fe:	31 c0                	xor    %eax,%eax
  401200:	41 b8 33 20 40 00    	mov    $0x402033,%r8d
  401206:	b9 0b 00 00 00       	mov    $0xb,%ecx
  40120b:	ba 02 00 00 00       	mov    $0x2,%edx
  401210:	be 0b 00 00 00       	mov    $0xb,%esi
  401215:	e8 96 fe ff ff       	call   4010b0 <__snprintf_chk@plt>
  40121a:	8d 44 ed 00          	lea    0x0(%rbp,%rbp,8),%eax
  40121e:	66 0f 6f 0d ba 1e 00 	movdqa 0x1eba(%rip),%xmm1        # 4030e0 <_IO_stdin_used+0x10e0>
  401225:	00 
  401226:	66 0f 6f 1c 24       	movdqa (%rsp),%xmm3
  40122b:	8d 44 85 00          	lea    0x0(%rbp,%rax,4),%eax
  40122f:	66 0f 6f 15 c9 1e 00 	movdqa 0x1ec9(%rip),%xmm2        # 403100 <_IO_stdin_used+0x1100>
  401236:	00 
  401237:	83 c5 01             	add    $0x1,%ebp
  40123a:	49 83 c4 26          	add    $0x26,%r12
  40123e:	66 0f 6e e0          	movd   %eax,%xmm4
  401242:	66 0f 6f f3          	movdqa %xmm3,%xmm6
  401246:	66 0f 6f fb          	movdqa %xmm3,%xmm7
  40124a:	66 0f 70 e4 00       	pshufd $0x0,%xmm4,%xmm4
  40124f:	66 0f fe cc          	paddd  %xmm4,%xmm1
  401253:	66 0f fe 25 95 1e 00 	paddd  0x1e95(%rip),%xmm4        # 4030f0 <_IO_stdin_used+0x10f0>
  40125a:	00 
  40125b:	66 0f 6f e9          	movdqa %xmm1,%xmm5
  40125f:	66 0f f4 f1          	pmuludq %xmm1,%xmm6
  401263:	66 0f 6f c1          	movdqa %xmm1,%xmm0
  401267:	66 0f 72 e5 1f       	psrad  $0x1f,%xmm5
  40126c:	66 0f f4 c2          	pmuludq %xmm2,%xmm0
  401270:	66 0f f4 ea          	pmuludq %xmm2,%xmm5
  401274:	66 0f d4 ee          	paddq  %xmm6,%xmm5
  401278:	66 0f 73 f5 20       	psllq  $0x20,%xmm5
  40127d:	66 0f d4 c5          	paddq  %xmm5,%xmm0
  401281:	66 0f 6f e9          	movdqa %xmm1,%xmm5
  401285:	66 0f 73 d5 20       	psrlq  $0x20,%xmm5
  40128a:	66 0f 6f f5          	movdqa %xmm5,%xmm6
  40128e:	66 0f f4 fd          	pmuludq %xmm5,%xmm7
  401292:	66 0f 72 e6 1f       	psrad  $0x1f,%xmm6
  401297:	66 0f f4 ea          	pmuludq %xmm2,%xmm5
  40129b:	66 0f f4 f2          	pmuludq %xmm2,%xmm6
  40129f:	66 0f d4 f7          	paddq  %xmm7,%xmm6
  4012a3:	66 0f 6f fb          	movdqa %xmm3,%xmm7
  4012a7:	66 0f 73 f6 20       	psllq  $0x20,%xmm6
  4012ac:	66 0f d4 ee          	paddq  %xmm6,%xmm5
  4012b0:	66 0f 6f f3          	movdqa %xmm3,%xmm6
  4012b4:	0f c6 c5 dd          	shufps $0xdd,%xmm5,%xmm0
  4012b8:	66 0f 70 c0 d8       	pshufd $0xd8,%xmm0,%xmm0
  4012bd:	66 0f f4 f4          	pmuludq %xmm4,%xmm6
  4012c1:	66 0f fe c1          	paddd  %xmm1,%xmm0
  4012c5:	66 0f 72 e0 05       	psrad  $0x5,%xmm0
  4012ca:	66 0f 6f e8          	movdqa %xmm0,%xmm5
  4012ce:	66 0f 72 f5 03       	pslld  $0x3,%xmm5
  4012d3:	66 0f fa e8          	psubd  %xmm0,%xmm5
  4012d7:	66 0f 6f c4          	movdqa %xmm4,%xmm0
  4012db:	66 0f 72 f5 03       	pslld  $0x3,%xmm5
  4012e0:	66 0f f4 c2          	pmuludq %xmm2,%xmm0
  4012e4:	66 0f fa cd          	psubd  %xmm5,%xmm1
  4012e8:	66 0f 6f ec          	movdqa %xmm4,%xmm5
  4012ec:	66 0f 72 e5 1f       	psrad  $0x1f,%xmm5
  4012f1:	66 0f f4 ea          	pmuludq %xmm2,%xmm5
  4012f5:	66 0f d4 ee          	paddq  %xmm6,%xmm5
  4012f9:	66 0f 73 f5 20       	psllq  $0x20,%xmm5
  4012fe:	66 0f d4 c5          	paddq  %xmm5,%xmm0
  401302:	66 0f 6f ec          	movdqa %xmm4,%xmm5
  401306:	66 0f 73 d5 20       	psrlq  $0x20,%xmm5
  40130b:	66 0f 6f f5          	movdqa %xmm5,%xmm6
  40130f:	66 0f f4 fd          	pmuludq %xmm5,%xmm7
  401313:	66 0f 72 e6 1f       	psrad  $0x1f,%xmm6
  401318:	66 0f f4 ea          	pmuludq %xmm2,%xmm5
  40131c:	66 0f f4 f2          	pmuludq %xmm2,%xmm6
  401320:	66 0f d4 f7          	paddq  %xmm7,%xmm6
  401324:	66 0f 73 f6 20       	psllq  $0x20,%xmm6
  401329:	66 0f d4 ee          	paddq  %xmm6,%xmm5
  40132d:	0f c6 c5 dd          	shufps $0xdd,%xmm5,%xmm0
  401331:	66 0f 70 c0 d8       	pshufd $0xd8,%xmm0,%xmm0
  401336:	66 0f fe c4          	paddd  %xmm4,%xmm0
  40133a:	66 0f 72 e0 05       	psrad  $0x5,%xmm0
  40133f:	66 0f 6f e8          	movdqa %xmm0,%xmm5
  401343:	66 0f 72 f5 03       	pslld  $0x3,%xmm5
  401348:	66 0f fa e8          	psubd  %xmm0,%xmm5
  40134c:	66 0f 6f c1          	movdqa %xmm1,%xmm0
  401350:	66 0f 72 f5 03       	pslld  $0x3,%xmm5
  401355:	66 0f fa e5          	psubd  %xmm5,%xmm4
  401359:	66 0f 6f e9          	movdqa %xmm1,%xmm5
  40135d:	66 0f 61 c4          	punpcklwd %xmm4,%xmm0
  401361:	66 0f 69 ec          	punpckhwd %xmm4,%xmm5
  401365:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  401369:	66 0f 61 c5          	punpcklwd %xmm5,%xmm0
  40136d:	66 0f 69 cd          	punpckhwd %xmm5,%xmm1
  401371:	66 0f 61 c1          	punpcklwd %xmm1,%xmm0
  401375:	66 0f fd 44 24 10    	paddw  0x10(%rsp),%xmm0
  40137b:	41 0f 11 44 24 ee    	movups %xmm0,-0x12(%r12)
  401381:	83 fd 0c             	cmp    $0xc,%ebp
  401384:	0f 85 46 fe ff ff    	jne    4011d0 <main+0x90>
  40138a:	bd 80 52 40 00       	mov    $0x405280,%ebp
  40138f:	b9 39 00 00 00       	mov    $0x39,%ecx
  401394:	be 60 54 40 00       	mov    $0x405460,%esi
  401399:	41 bd 28 56 40 00    	mov    $0x405628,%r13d
  40139f:	48 89 ef             	mov    %rbp,%rdi
  4013a2:	41 bc 60 54 40 00    	mov    $0x405460,%r12d
  4013a8:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  4013ab:	bf 80 20 40 00       	mov    $0x402080,%edi
  4013b0:	e8 1b fd ff ff       	call   4010d0 <puts@plt>
  4013b5:	ba c8 20 40 00       	mov    $0x4020c8,%edx
  4013ba:	be 3f 20 40 00       	mov    $0x40203f,%esi
  4013bf:	31 c0                	xor    %eax,%eax
  4013c1:	bf 02 00 00 00       	mov    $0x2,%edi
  4013c6:	e8 55 fd ff ff       	call   401120 <__printf_chk@plt>
  4013cb:	b9 08 00 00 00       	mov    $0x8,%ecx
  4013d0:	ba 0c 00 00 00       	mov    $0xc,%edx
  4013d5:	31 c0                	xor    %eax,%eax
  4013d7:	be f8 20 40 00       	mov    $0x4020f8,%esi
  4013dc:	bf 02 00 00 00       	mov    $0x2,%edi
  4013e1:	e8 3a fd ff ff       	call   401120 <__printf_chk@plt>
  4013e6:	be 0c 00 00 00       	mov    $0xc,%esi
  4013eb:	bf 60 54 40 00       	mov    $0x405460,%edi
  4013f0:	e8 3b 08 00 00       	call   401c30 <computeAverageScore>
  4013f5:	bf 28 21 40 00       	mov    $0x402128,%edi
  4013fa:	e8 d1 fc ff ff       	call   4010d0 <puts@plt>
  4013ff:	e8 0c 07 00 00       	call   401b10 <print_table_header>
  401404:	90                   	nop
  401405:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  40140c:	00 00 00 00 
  401410:	4c 89 e7             	mov    %r12,%rdi
  401413:	49 83 c4 26          	add    $0x26,%r12
  401417:	e8 a4 07 00 00       	call   401bc0 <print_student>
  40141c:	4d 39 e5             	cmp    %r12,%r13
  40141f:	75 ef                	jne    401410 <main+0x2d0>
  401421:	41 bc a0 50 40 00    	mov    $0x4050a0,%r12d
  401427:	b9 39 00 00 00       	mov    $0x39,%ecx
  40142c:	48 89 ee             	mov    %rbp,%rsi
  40142f:	4c 89 e7             	mov    %r12,%rdi
  401432:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  401435:	be 0c 00 00 00       	mov    $0xc,%esi
  40143a:	4c 89 e7             	mov    %r12,%rdi
  40143d:	e8 ee 07 00 00       	call   401c30 <computeAverageScore>
  401442:	e8 d9 05 00 00       	call   401a20 <current_micros>
  401447:	31 f6                	xor    %esi,%esi
  401449:	bf ab aa aa aa       	mov    $0xaaaaaaab,%edi
  40144e:	49 89 c5             	mov    %rax,%r13
  401451:	0f 1f 40 00          	nopl   0x0(%rax)
  401455:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  40145c:	00 00 00 00 
  401460:	b9 b4 50 40 00       	mov    $0x4050b4,%ecx
  401465:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  40146c:	00 00 00 00 
  401470:	f3 0f 6f 01          	movdqu (%rcx),%xmm0
  401474:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  401478:	66 0f 6f d0          	movdqa %xmm0,%xmm2
  40147c:	66 0f 71 e1 0f       	psraw  $0xf,%xmm1
  401481:	66 0f 69 d1          	punpckhwd %xmm1,%xmm2
  401485:	66 0f 61 c1          	punpcklwd %xmm1,%xmm0
  401489:	66 0f fe c2          	paddd  %xmm2,%xmm0
  40148d:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  401491:	66 0f 73 d9 08       	psrldq $0x8,%xmm1
  401496:	66 0f fe c1          	paddd  %xmm1,%xmm0
  40149a:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  40149e:	66 0f 73 d9 04       	psrldq $0x4,%xmm1
  4014a3:	66 0f fe c1          	paddd  %xmm1,%xmm0
  4014a7:	66 0f 7e c0          	movd   %xmm0,%eax
  4014ab:	85 c0                	test   %eax,%eax
  4014ad:	8d 50 07             	lea    0x7(%rax),%edx
  4014b0:	0f 48 c2             	cmovs  %edx,%eax
  4014b3:	48 83 c1 26          	add    $0x26,%rcx
  4014b7:	c1 f8 03             	sar    $0x3,%eax
  4014ba:	66 89 41 ea          	mov    %ax,-0x16(%rcx)
  4014be:	48 81 f9 7c 52 40 00 	cmp    $0x40527c,%rcx
  4014c5:	75 a9                	jne    401470 <main+0x330>
  4014c7:	89 f0                	mov    %esi,%eax
  4014c9:	0f b7 15 b0 3b 00 00 	movzwl 0x3bb0(%rip),%edx        # 405080 <g_sink>
  4014d0:	48 0f af c7          	imul   %rdi,%rax
  4014d4:	48 c1 e8 23          	shr    $0x23,%rax
  4014d8:	8d 0c 40             	lea    (%rax,%rax,2),%ecx
  4014db:	89 f0                	mov    %esi,%eax
  4014dd:	83 c6 01             	add    $0x1,%esi
  4014e0:	c1 e1 02             	shl    $0x2,%ecx
  4014e3:	29 c8                	sub    %ecx,%eax
  4014e5:	48 98                	cltq
  4014e7:	48 6b c0 26          	imul   $0x26,%rax,%rax
  4014eb:	66 33 90 c4 50 40 00 	xor    0x4050c4(%rax),%dx
  4014f2:	66 89 15 87 3b 00 00 	mov    %dx,0x3b87(%rip)        # 405080 <g_sink>
  4014f9:	81 fe 40 0d 03 00    	cmp    $0x30d40,%esi
  4014ff:	0f 85 5b ff ff ff    	jne    401460 <main+0x320>
  401505:	e8 16 05 00 00       	call   401a20 <current_micros>
  40150a:	66 0f ef db          	pxor   %xmm3,%xmm3
  40150e:	4c 89 e7             	mov    %r12,%rdi
  401511:	48 89 ee             	mov    %rbp,%rsi
  401514:	4c 29 e8             	sub    %r13,%rax
  401517:	b9 39 00 00 00       	mov    $0x39,%ecx
  40151c:	41 bd a0 86 01 00    	mov    $0x186a0,%r13d
  401522:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  401525:	be 0c 00 00 00       	mov    $0xc,%esi
  40152a:	bf a0 50 40 00       	mov    $0x4050a0,%edi
  40152f:	f2 48 0f 2a d8       	cvtsi2sd %rax,%xmm3
  401534:	f2 0f 11 5c 24 10    	movsd  %xmm3,0x10(%rsp)
  40153a:	e8 71 07 00 00       	call   401cb0 <sortByAverage>
  40153f:	e8 dc 04 00 00       	call   401a20 <current_micros>
  401544:	49 89 c6             	mov    %rax,%r14
  401547:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40154e:	00 00 
  401550:	b9 39 00 00 00       	mov    $0x39,%ecx
  401555:	4c 89 e7             	mov    %r12,%rdi
  401558:	48 89 ee             	mov    %rbp,%rsi
  40155b:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  40155e:	be 0c 00 00 00       	mov    $0xc,%esi
  401563:	bf a0 50 40 00       	mov    $0x4050a0,%edi
  401568:	e8 43 07 00 00       	call   401cb0 <sortByAverage>
  40156d:	0f b7 05 0c 3b 00 00 	movzwl 0x3b0c(%rip),%eax        # 405080 <g_sink>
  401574:	66 33 05 49 3b 00 00 	xor    0x3b49(%rip),%ax        # 4050c4 <g_work+0x24>
  40157b:	66 89 05 fe 3a 00 00 	mov    %ax,0x3afe(%rip)        # 405080 <g_sink>
  401582:	41 83 ed 01          	sub    $0x1,%r13d
  401586:	75 c8                	jne    401550 <main+0x410>
  401588:	e8 93 04 00 00       	call   401a20 <current_micros>
  40158d:	4c 29 f0             	sub    %r14,%rax
  401590:	49 89 c5             	mov    %rax,%r13
  401593:	e8 88 04 00 00       	call   401a20 <current_micros>
  401598:	ba a0 86 01 00       	mov    $0x186a0,%edx
  40159d:	49 89 c6             	mov    %rax,%r14
  4015a0:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4015a7:	00 00 00 
  4015aa:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  4015b1:	00 00 00 00 
  4015b5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  4015bc:	00 00 00 00 
  4015c0:	b9 39 00 00 00       	mov    $0x39,%ecx
  4015c5:	4c 89 e7             	mov    %r12,%rdi
  4015c8:	48 89 ee             	mov    %rbp,%rsi
  4015cb:	0f b7 05 ae 3a 00 00 	movzwl 0x3aae(%rip),%eax        # 405080 <g_sink>
  4015d2:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  4015d5:	66 33 05 e8 3a 00 00 	xor    0x3ae8(%rip),%ax        # 4050c4 <g_work+0x24>
  4015dc:	66 89 05 9d 3a 00 00 	mov    %ax,0x3a9d(%rip)        # 405080 <g_sink>
  4015e3:	83 ea 01             	sub    $0x1,%edx
  4015e6:	75 d8                	jne    4015c0 <main+0x480>
  4015e8:	e8 33 04 00 00       	call   401a20 <current_micros>
  4015ed:	be 0c 00 00 00       	mov    $0xc,%esi
  4015f2:	bf 60 54 40 00       	mov    $0x405460,%edi
  4015f7:	66 0f ef db          	pxor   %xmm3,%xmm3
  4015fb:	4c 29 f0             	sub    %r14,%rax
  4015fe:	49 29 c5             	sub    %rax,%r13
  401601:	f2 49 0f 2a dd       	cvtsi2sd %r13,%xmm3
  401606:	f2 0f 11 1c 24       	movsd  %xmm3,(%rsp)
  40160b:	e8 a0 06 00 00       	call   401cb0 <sortByAverage>
  401610:	bf 60 21 40 00       	mov    $0x402160,%edi
  401615:	e8 b6 fa ff ff       	call   4010d0 <puts@plt>
  40161a:	e8 f1 04 00 00       	call   401b10 <print_table_header>
  40161f:	90                   	nop
  401620:	48 89 df             	mov    %rbx,%rdi
  401623:	48 83 c3 26          	add    $0x26,%rbx
  401627:	e8 94 05 00 00       	call   401bc0 <print_student>
  40162c:	48 81 fb 28 56 40 00 	cmp    $0x405628,%rbx
  401633:	75 eb                	jne    401620 <main+0x4e0>
  401635:	bf b8 21 40 00       	mov    $0x4021b8,%edi
  40163a:	e8 91 fa ff ff       	call   4010d0 <puts@plt>
  40163f:	f2 0f 10 44 24 10    	movsd  0x10(%rsp),%xmm0
  401645:	ba 40 0d 03 00       	mov    $0x30d40,%edx
  40164a:	f2 0f 10 0d be 1a 00 	movsd  0x1abe(%rip),%xmm1        # 403110 <_IO_stdin_used+0x1110>
  401651:	00 
  401652:	be f0 21 40 00       	mov    $0x4021f0,%esi
  401657:	bf 02 00 00 00       	mov    $0x2,%edi
  40165c:	b8 02 00 00 00       	mov    $0x2,%eax
  401661:	f2 0f 59 c8          	mulsd  %xmm0,%xmm1
  401665:	f2 0f 5e 0d ab 1a 00 	divsd  0x1aab(%rip),%xmm1        # 403118 <_IO_stdin_used+0x1118>
  40166c:	00 
  40166d:	e8 ae fa ff ff       	call   401120 <__printf_chk@plt>
  401672:	f2 0f 10 04 24       	movsd  (%rsp),%xmm0
  401677:	f2 0f 10 0d 91 1a 00 	movsd  0x1a91(%rip),%xmm1        # 403110 <_IO_stdin_used+0x1110>
  40167e:	00 
  40167f:	ba a0 86 01 00       	mov    $0x186a0,%edx
  401684:	be 60 22 40 00       	mov    $0x402260,%esi
  401689:	bf 02 00 00 00       	mov    $0x2,%edi
  40168e:	b8 02 00 00 00       	mov    $0x2,%eax
  401693:	f2 0f 59 c8          	mulsd  %xmm0,%xmm1
  401697:	f2 0f 5e 0d 81 1a 00 	divsd  0x1a81(%rip),%xmm1        # 403120 <_IO_stdin_used+0x1120>
  40169e:	00 
  40169f:	e8 7c fa ff ff       	call   401120 <__printf_chk@plt>
  4016a4:	bf d0 22 40 00       	mov    $0x4022d0,%edi
  4016a9:	e8 22 fa ff ff       	call   4010d0 <puts@plt>
  4016ae:	bf 48 23 40 00       	mov    $0x402348,%edi
  4016b3:	e8 18 fa ff ff       	call   4010d0 <puts@plt>
  4016b8:	ba c8 20 40 00       	mov    $0x4020c8,%edx
  4016bd:	be a8 23 40 00       	mov    $0x4023a8,%esi
  4016c2:	31 c0                	xor    %eax,%eax
  4016c4:	bf 02 00 00 00       	mov    $0x2,%edi
  4016c9:	e8 52 fa ff ff       	call   401120 <__printf_chk@plt>
  4016ce:	bf d0 23 40 00       	mov    $0x4023d0,%edi
  4016d3:	e8 f8 f9 ff ff       	call   4010d0 <puts@plt>
  4016d8:	bf 0a 00 00 00       	mov    $0xa,%edi
  4016dd:	e8 de f9 ff ff       	call   4010c0 <putchar@plt>
  4016e2:	bf 28 24 40 00       	mov    $0x402428,%edi
  4016e7:	e8 e4 f9 ff ff       	call   4010d0 <puts@plt>
  4016ec:	bf 70 24 40 00       	mov    $0x402470,%edi
  4016f1:	e8 da f9 ff ff       	call   4010d0 <puts@plt>
  4016f6:	bf c8 24 40 00       	mov    $0x4024c8,%edi
  4016fb:	e8 d0 f9 ff ff       	call   4010d0 <puts@plt>
  401700:	bf 0a 00 00 00       	mov    $0xa,%edi
  401705:	e8 b6 f9 ff ff       	call   4010c0 <putchar@plt>
  40170a:	bf 18 25 40 00       	mov    $0x402518,%edi
  40170f:	e8 bc f9 ff ff       	call   4010d0 <puts@plt>
  401714:	be 60 25 40 00       	mov    $0x402560,%esi
  401719:	bf 02 00 00 00       	mov    $0x2,%edi
  40171e:	31 c0                	xor    %eax,%eax
  401720:	e8 fb f9 ff ff       	call   401120 <__printf_chk@plt>
  401725:	be b8 25 40 00       	mov    $0x4025b8,%esi
  40172a:	bf 02 00 00 00       	mov    $0x2,%edi
  40172f:	31 c0                	xor    %eax,%eax
  401731:	e8 ea f9 ff ff       	call   401120 <__printf_chk@plt>
  401736:	bf 18 26 40 00       	mov    $0x402618,%edi
  40173b:	e8 90 f9 ff ff       	call   4010d0 <puts@plt>
  401740:	bf 40 26 40 00       	mov    $0x402640,%edi
  401745:	e8 86 f9 ff ff       	call   4010d0 <puts@plt>
  40174a:	bf a0 26 40 00       	mov    $0x4026a0,%edi
  40174f:	e8 7c f9 ff ff       	call   4010d0 <puts@plt>
  401754:	bf 08 27 40 00       	mov    $0x402708,%edi
  401759:	e8 72 f9 ff ff       	call   4010d0 <puts@plt>
  40175e:	bf 0a 00 00 00       	mov    $0xa,%edi
  401763:	e8 58 f9 ff ff       	call   4010c0 <putchar@plt>
  401768:	bf 48 27 40 00       	mov    $0x402748,%edi
  40176d:	e8 5e f9 ff ff       	call   4010d0 <puts@plt>
  401772:	bf 78 27 40 00       	mov    $0x402778,%edi
  401777:	e8 54 f9 ff ff       	call   4010d0 <puts@plt>
  40177c:	bf d0 27 40 00       	mov    $0x4027d0,%edi
  401781:	e8 4a f9 ff ff       	call   4010d0 <puts@plt>
  401786:	bf f8 27 40 00       	mov    $0x4027f8,%edi
  40178b:	e8 40 f9 ff ff       	call   4010d0 <puts@plt>
  401790:	bf 50 28 40 00       	mov    $0x402850,%edi
  401795:	e8 36 f9 ff ff       	call   4010d0 <puts@plt>
  40179a:	bf 0a 00 00 00       	mov    $0xa,%edi
  40179f:	e8 1c f9 ff ff       	call   4010c0 <putchar@plt>
  4017a4:	bf a0 28 40 00       	mov    $0x4028a0,%edi
  4017a9:	e8 22 f9 ff ff       	call   4010d0 <puts@plt>
  4017ae:	bf e8 28 40 00       	mov    $0x4028e8,%edi
  4017b3:	e8 18 f9 ff ff       	call   4010d0 <puts@plt>
  4017b8:	bf 40 29 40 00       	mov    $0x402940,%edi
  4017bd:	e8 0e f9 ff ff       	call   4010d0 <puts@plt>
  4017c2:	bf a0 29 40 00       	mov    $0x4029a0,%edi
  4017c7:	e8 04 f9 ff ff       	call   4010d0 <puts@plt>
  4017cc:	bf 00 2a 40 00       	mov    $0x402a00,%edi
  4017d1:	e8 fa f8 ff ff       	call   4010d0 <puts@plt>
  4017d6:	bf 0a 00 00 00       	mov    $0xa,%edi
  4017db:	e8 e0 f8 ff ff       	call   4010c0 <putchar@plt>
  4017e0:	bf 28 2a 40 00       	mov    $0x402a28,%edi
  4017e5:	e8 e6 f8 ff ff       	call   4010d0 <puts@plt>
  4017ea:	bf 80 2a 40 00       	mov    $0x402a80,%edi
  4017ef:	e8 dc f8 ff ff       	call   4010d0 <puts@plt>
  4017f4:	bf e8 2a 40 00       	mov    $0x402ae8,%edi
  4017f9:	e8 d2 f8 ff ff       	call   4010d0 <puts@plt>
  4017fe:	bf 10 2b 40 00       	mov    $0x402b10,%edi
  401803:	e8 c8 f8 ff ff       	call   4010d0 <puts@plt>
  401808:	bf 70 2b 40 00       	mov    $0x402b70,%edi
  40180d:	e8 be f8 ff ff       	call   4010d0 <puts@plt>
  401812:	bf d0 2b 40 00       	mov    $0x402bd0,%edi
  401817:	e8 b4 f8 ff ff       	call   4010d0 <puts@plt>
  40181c:	bf 0a 00 00 00       	mov    $0xa,%edi
  401821:	e8 9a f8 ff ff       	call   4010c0 <putchar@plt>
  401826:	bf 08 2c 40 00       	mov    $0x402c08,%edi
  40182b:	e8 a0 f8 ff ff       	call   4010d0 <puts@plt>
  401830:	be 28 2c 40 00       	mov    $0x402c28,%esi
  401835:	bf 02 00 00 00       	mov    $0x2,%edi
  40183a:	31 c0                	xor    %eax,%eax
  40183c:	e8 df f8 ff ff       	call   401120 <__printf_chk@plt>
  401841:	bf 80 2c 40 00       	mov    $0x402c80,%edi
  401846:	e8 85 f8 ff ff       	call   4010d0 <puts@plt>
  40184b:	be a8 2c 40 00       	mov    $0x402ca8,%esi
  401850:	bf 02 00 00 00       	mov    $0x2,%edi
  401855:	31 c0                	xor    %eax,%eax
  401857:	e8 c4 f8 ff ff       	call   401120 <__printf_chk@plt>
  40185c:	bf 10 2d 40 00       	mov    $0x402d10,%edi
  401861:	e8 6a f8 ff ff       	call   4010d0 <puts@plt>
  401866:	bf 0a 00 00 00       	mov    $0xa,%edi
  40186b:	e8 50 f8 ff ff       	call   4010c0 <putchar@plt>
  401870:	bf 58 2d 40 00       	mov    $0x402d58,%edi
  401875:	e8 56 f8 ff ff       	call   4010d0 <puts@plt>
  40187a:	bf 90 2d 40 00       	mov    $0x402d90,%edi
  40187f:	e8 4c f8 ff ff       	call   4010d0 <puts@plt>
  401884:	bf f0 2d 40 00       	mov    $0x402df0,%edi
  401889:	e8 42 f8 ff ff       	call   4010d0 <puts@plt>
  40188e:	bf 30 2e 40 00       	mov    $0x402e30,%edi
  401893:	e8 38 f8 ff ff       	call   4010d0 <puts@plt>
  401898:	bf 90 2e 40 00       	mov    $0x402e90,%edi
  40189d:	e8 2e f8 ff ff       	call   4010d0 <puts@plt>
  4018a2:	bf f0 2e 40 00       	mov    $0x402ef0,%edi
  4018a7:	e8 24 f8 ff ff       	call   4010d0 <puts@plt>
  4018ac:	bf 50 2f 40 00       	mov    $0x402f50,%edi
  4018b1:	e8 1a f8 ff ff       	call   4010d0 <puts@plt>
  4018b6:	bf b0 2f 40 00       	mov    $0x402fb0,%edi
  4018bb:	e8 10 f8 ff ff       	call   4010d0 <puts@plt>
  4018c0:	bf 58 20 40 00       	mov    $0x402058,%edi
  4018c5:	e8 06 f8 ff ff       	call   4010d0 <puts@plt>
  4018ca:	bf 0a 00 00 00       	mov    $0xa,%edi
  4018cf:	e8 ec f7 ff ff       	call   4010c0 <putchar@plt>
  4018d4:	bf 6e 20 40 00       	mov    $0x40206e,%edi
  4018d9:	e8 f2 f7 ff ff       	call   4010d0 <puts@plt>
  4018de:	bf 10 30 40 00       	mov    $0x403010,%edi
  4018e3:	e8 e8 f7 ff ff       	call   4010d0 <puts@plt>
  4018e8:	bf 48 30 40 00       	mov    $0x403048,%edi
  4018ed:	e8 de f7 ff ff       	call   4010d0 <puts@plt>
  4018f2:	bf 80 30 40 00       	mov    $0x403080,%edi
  4018f7:	e8 d4 f7 ff ff       	call   4010d0 <puts@plt>
  4018fc:	bf a8 30 40 00       	mov    $0x4030a8,%edi
  401901:	e8 ca f7 ff ff       	call   4010d0 <puts@plt>
  401906:	48 83 c4 20          	add    $0x20,%rsp
  40190a:	31 c0                	xor    %eax,%eax
  40190c:	5b                   	pop    %rbx
  40190d:	5d                   	pop    %rbp
  40190e:	41 5c                	pop    %r12
  401910:	41 5d                	pop    %r13
  401912:	41 5e                	pop    %r14
  401914:	c3                   	ret
  401915:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  40191c:	00 00 00 
  40191f:	90                   	nop

0000000000401920 <_start>:
  401920:	f3 0f 1e fa          	endbr64
  401924:	31 ed                	xor    %ebp,%ebp
  401926:	49 89 d1             	mov    %rdx,%r9
  401929:	5e                   	pop    %rsi
  40192a:	48 89 e2             	mov    %rsp,%rdx
  40192d:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
  401931:	50                   	push   %rax
  401932:	54                   	push   %rsp
  401933:	45 31 c0             	xor    %r8d,%r8d
  401936:	31 c9                	xor    %ecx,%ecx
  401938:	48 c7 c7 40 11 40 00 	mov    $0x401140,%rdi
  40193f:	ff 15 93 36 00 00    	call   *0x3693(%rip)        # 404fd8 <__libc_start_main@GLIBC_2.34>
  401945:	f4                   	hlt
  401946:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  40194d:	00 00 00 

0000000000401950 <_dl_relocate_static_pie>:
  401950:	f3 0f 1e fa          	endbr64
  401954:	c3                   	ret
  401955:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  40195c:	00 00 00 
  40195f:	90                   	nop

0000000000401960 <deregister_tm_clones>:
  401960:	b8 50 50 40 00       	mov    $0x405050,%eax
  401965:	48 3d 50 50 40 00    	cmp    $0x405050,%rax
  40196b:	74 13                	je     401980 <deregister_tm_clones+0x20>
  40196d:	b8 00 00 00 00       	mov    $0x0,%eax
  401972:	48 85 c0             	test   %rax,%rax
  401975:	74 09                	je     401980 <deregister_tm_clones+0x20>
  401977:	bf 50 50 40 00       	mov    $0x405050,%edi
  40197c:	ff e0                	jmp    *%rax
  40197e:	66 90                	xchg   %ax,%ax
  401980:	c3                   	ret
  401981:	0f 1f 40 00          	nopl   0x0(%rax)
  401985:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  40198c:	00 00 00 00 

0000000000401990 <register_tm_clones>:
  401990:	be 50 50 40 00       	mov    $0x405050,%esi
  401995:	48 81 ee 50 50 40 00 	sub    $0x405050,%rsi
  40199c:	48 89 f0             	mov    %rsi,%rax
  40199f:	48 c1 ee 3f          	shr    $0x3f,%rsi
  4019a3:	48 c1 f8 03          	sar    $0x3,%rax
  4019a7:	48 01 c6             	add    %rax,%rsi
  4019aa:	48 d1 fe             	sar    $1,%rsi
  4019ad:	74 11                	je     4019c0 <register_tm_clones+0x30>
  4019af:	b8 00 00 00 00       	mov    $0x0,%eax
  4019b4:	48 85 c0             	test   %rax,%rax
  4019b7:	74 07                	je     4019c0 <register_tm_clones+0x30>
  4019b9:	bf 50 50 40 00       	mov    $0x405050,%edi
  4019be:	ff e0                	jmp    *%rax
  4019c0:	c3                   	ret
  4019c1:	0f 1f 40 00          	nopl   0x0(%rax)
  4019c5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  4019cc:	00 00 00 00 

00000000004019d0 <__do_global_dtors_aux>:
  4019d0:	f3 0f 1e fa          	endbr64
  4019d4:	80 3d 8d 36 00 00 00 	cmpb   $0x0,0x368d(%rip)        # 405068 <completed.0>
  4019db:	75 13                	jne    4019f0 <__do_global_dtors_aux+0x20>
  4019dd:	55                   	push   %rbp
  4019de:	48 89 e5             	mov    %rsp,%rbp
  4019e1:	e8 7a ff ff ff       	call   401960 <deregister_tm_clones>
  4019e6:	c6 05 7b 36 00 00 01 	movb   $0x1,0x367b(%rip)        # 405068 <completed.0>
  4019ed:	5d                   	pop    %rbp
  4019ee:	c3                   	ret
  4019ef:	90                   	nop
  4019f0:	c3                   	ret
  4019f1:	0f 1f 40 00          	nopl   0x0(%rax)
  4019f5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  4019fc:	00 00 00 00 

0000000000401a00 <frame_dummy>:
  401a00:	f3 0f 1e fa          	endbr64
  401a04:	eb 8a                	jmp    401990 <register_tm_clones>
  401a06:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  401a0d:	00 00 00 
  401a10:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  401a17:	00 00 00 
  401a1a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401a20 <current_micros>:
  401a20:	48 83 ec 28          	sub    $0x28,%rsp
  401a24:	31 f6                	xor    %esi,%esi
  401a26:	64 48 8b 3c 25 28 00 	mov    %fs:0x28,%rdi
  401a2d:	00 00 
  401a2f:	48 89 7c 24 18       	mov    %rdi,0x18(%rsp)
  401a34:	48 89 e7             	mov    %rsp,%rdi
  401a37:	e8 b4 f6 ff ff       	call   4010f0 <gettimeofday@plt>
  401a3c:	48 69 04 24 40 42 0f 	imul   $0xf4240,(%rsp),%rax
  401a43:	00 
  401a44:	48 03 44 24 08       	add    0x8(%rsp),%rax
  401a49:	48 8b 54 24 18       	mov    0x18(%rsp),%rdx
  401a4e:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  401a55:	00 00 
  401a57:	75 05                	jne    401a5e <current_micros+0x3e>
  401a59:	48 83 c4 28          	add    $0x28,%rsp
  401a5d:	c3                   	ret
  401a5e:	e8 7d f6 ff ff       	call   4010e0 <__stack_chk_fail@plt>
  401a63:	66 90                	xchg   %ax,%ax
  401a65:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401a6c:	00 00 00 00 

0000000000401a70 <padv>:
  401a70:	41 54                	push   %r12
  401a72:	41 89 f4             	mov    %esi,%r12d
  401a75:	48 8b 35 e4 35 00 00 	mov    0x35e4(%rip),%rsi        # 405060 <stdout@GLIBC_2.2.5>
  401a7c:	55                   	push   %rbp
  401a7d:	48 89 fd             	mov    %rdi,%rbp
  401a80:	53                   	push   %rbx
  401a81:	31 db                	xor    %ebx,%ebx
  401a83:	e8 78 f6 ff ff       	call   401100 <fputs@plt>
  401a88:	0f b6 45 00          	movzbl 0x0(%rbp),%eax
  401a8c:	84 c0                	test   %al,%al
  401a8e:	75 1f                	jne    401aaf <padv+0x3f>
  401a90:	eb 46                	jmp    401ad8 <padv+0x68>
  401a92:	0f 1f 00             	nopl   (%rax)
  401a95:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401a9c:	00 00 00 00 
  401aa0:	83 c3 01             	add    $0x1,%ebx
  401aa3:	48 83 c5 01          	add    $0x1,%rbp
  401aa7:	0f b6 45 00          	movzbl 0x0(%rbp),%eax
  401aab:	84 c0                	test   %al,%al
  401aad:	74 3d                	je     401aec <padv+0x7c>
  401aaf:	84 c0                	test   %al,%al
  401ab1:	79 ed                	jns    401aa0 <padv+0x30>
  401ab3:	89 c2                	mov    %eax,%edx
  401ab5:	83 e2 e0             	and    $0xffffffe0,%edx
  401ab8:	80 fa c0             	cmp    $0xc0,%dl
  401abb:	74 43                	je     401b00 <padv+0x90>
  401abd:	83 e0 f0             	and    $0xfffffff0,%eax
  401ac0:	48 89 ea             	mov    %rbp,%rdx
  401ac3:	83 c3 02             	add    $0x2,%ebx
  401ac6:	31 ed                	xor    %ebp,%ebp
  401ac8:	3c e0                	cmp    $0xe0,%al
  401aca:	40 0f 95 c5          	setne  %bpl
  401ace:	48 8d 6c 15 03       	lea    0x3(%rbp,%rdx,1),%rbp
  401ad3:	eb d2                	jmp    401aa7 <padv+0x37>
  401ad5:	0f 1f 00             	nopl   (%rax)
  401ad8:	48 8b 35 81 35 00 00 	mov    0x3581(%rip),%rsi        # 405060 <stdout@GLIBC_2.2.5>
  401adf:	bf 20 00 00 00       	mov    $0x20,%edi
  401ae4:	83 c3 01             	add    $0x1,%ebx
  401ae7:	e8 24 f6 ff ff       	call   401110 <putc@plt>
  401aec:	41 39 dc             	cmp    %ebx,%r12d
  401aef:	7f e7                	jg     401ad8 <padv+0x68>
  401af1:	5b                   	pop    %rbx
  401af2:	5d                   	pop    %rbp
  401af3:	41 5c                	pop    %r12
  401af5:	c3                   	ret
  401af6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  401afd:	00 00 00 
  401b00:	83 c3 01             	add    $0x1,%ebx
  401b03:	48 83 c5 02          	add    $0x2,%rbp
  401b07:	eb 9e                	jmp    401aa7 <padv+0x37>
  401b09:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000401b10 <print_table_header>:
  401b10:	53                   	push   %rbx
  401b11:	bf 04 20 40 00       	mov    $0x402004,%edi
  401b16:	bb 01 00 00 00       	mov    $0x1,%ebx
  401b1b:	48 83 ec 20          	sub    $0x20,%rsp
  401b1f:	64 48 8b 34 25 28 00 	mov    %fs:0x28,%rsi
  401b26:	00 00 
  401b28:	48 89 74 24 18       	mov    %rsi,0x18(%rsp)
  401b2d:	be 0a 00 00 00       	mov    $0xa,%esi
  401b32:	e8 39 ff ff ff       	call   401a70 <padv>
  401b37:	be 0e 00 00 00       	mov    $0xe,%esi
  401b3c:	bf 0b 20 40 00       	mov    $0x40200b,%edi
  401b41:	e8 2a ff ff ff       	call   401a70 <padv>
  401b46:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  401b4d:	00 00 00 
  401b50:	41 89 d9             	mov    %ebx,%r9d
  401b53:	41 b8 12 20 40 00    	mov    $0x402012,%r8d
  401b59:	b9 10 00 00 00       	mov    $0x10,%ecx
  401b5e:	31 c0                	xor    %eax,%eax
  401b60:	ba 02 00 00 00       	mov    $0x2,%edx
  401b65:	be 10 00 00 00       	mov    $0x10,%esi
  401b6a:	48 89 e7             	mov    %rsp,%rdi
  401b6d:	83 c3 01             	add    $0x1,%ebx
  401b70:	e8 3b f5 ff ff       	call   4010b0 <__snprintf_chk@plt>
  401b75:	be 06 00 00 00       	mov    $0x6,%esi
  401b7a:	48 89 e7             	mov    %rsp,%rdi
  401b7d:	e8 ee fe ff ff       	call   401a70 <padv>
  401b82:	83 fb 09             	cmp    $0x9,%ebx
  401b85:	75 c9                	jne    401b50 <print_table_header+0x40>
  401b87:	bf 18 20 40 00       	mov    $0x402018,%edi
  401b8c:	be 08 00 00 00       	mov    $0x8,%esi
  401b91:	e8 da fe ff ff       	call   401a70 <padv>
  401b96:	bf 0a 00 00 00       	mov    $0xa,%edi
  401b9b:	e8 20 f5 ff ff       	call   4010c0 <putchar@plt>
  401ba0:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
  401ba5:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  401bac:	00 00 
  401bae:	75 06                	jne    401bb6 <print_table_header+0xa6>
  401bb0:	48 83 c4 20          	add    $0x20,%rsp
  401bb4:	5b                   	pop    %rbx
  401bb5:	c3                   	ret
  401bb6:	e8 25 f5 ff ff       	call   4010e0 <__stack_chk_fail@plt>
  401bbb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

0000000000401bc0 <print_student>:
  401bc0:	41 54                	push   %r12
  401bc2:	be 0a 00 00 00       	mov    $0xa,%esi
  401bc7:	49 89 fc             	mov    %rdi,%r12
  401bca:	55                   	push   %rbp
  401bcb:	49 8d 6c 24 24       	lea    0x24(%r12),%rbp
  401bd0:	53                   	push   %rbx
  401bd1:	49 8d 5c 24 14       	lea    0x14(%r12),%rbx
  401bd6:	e8 95 fe ff ff       	call   401a70 <padv>
  401bdb:	49 8d 7c 24 08       	lea    0x8(%r12),%rdi
  401be0:	be 0e 00 00 00       	mov    $0xe,%esi
  401be5:	e8 86 fe ff ff       	call   401a70 <padv>
  401bea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401bf0:	0f bf 13             	movswl (%rbx),%edx
  401bf3:	be 22 20 40 00       	mov    $0x402022,%esi
  401bf8:	bf 02 00 00 00       	mov    $0x2,%edi
  401bfd:	31 c0                	xor    %eax,%eax
  401bff:	48 83 c3 02          	add    $0x2,%rbx
  401c03:	e8 18 f5 ff ff       	call   401120 <__printf_chk@plt>
  401c08:	48 39 eb             	cmp    %rbp,%rbx
  401c0b:	75 e3                	jne    401bf0 <print_student+0x30>
  401c0d:	41 0f bf 54 24 24    	movswl 0x24(%r12),%edx
  401c13:	5b                   	pop    %rbx
  401c14:	be 27 20 40 00       	mov    $0x402027,%esi
  401c19:	31 c0                	xor    %eax,%eax
  401c1b:	5d                   	pop    %rbp
  401c1c:	bf 02 00 00 00       	mov    $0x2,%edi
  401c21:	41 5c                	pop    %r12
  401c23:	e9 f8 f4 ff ff       	jmp    401120 <__printf_chk@plt>
  401c28:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  401c2f:	00 

0000000000401c30 <computeAverageScore>:
  401c30:	f3 0f 1e fa          	endbr64
  401c34:	85 f6                	test   %esi,%esi
  401c36:	7e 6c                	jle    401ca4 <computeAverageScore+0x74>
  401c38:	48 63 ce             	movslq %esi,%rcx
  401c3b:	48 6b c9 26          	imul   $0x26,%rcx,%rcx
  401c3f:	48 01 f9             	add    %rdi,%rcx
  401c42:	0f 1f 00             	nopl   (%rax)
  401c45:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401c4c:	00 00 00 00 
  401c50:	f3 0f 6f 47 14       	movdqu 0x14(%rdi),%xmm0
  401c55:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  401c59:	66 0f 6f d0          	movdqa %xmm0,%xmm2
  401c5d:	66 0f 71 e1 0f       	psraw  $0xf,%xmm1
  401c62:	66 0f 61 d1          	punpcklwd %xmm1,%xmm2
  401c66:	66 0f 69 c1          	punpckhwd %xmm1,%xmm0
  401c6a:	66 0f fe c2          	paddd  %xmm2,%xmm0
  401c6e:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  401c72:	66 0f 73 d9 08       	psrldq $0x8,%xmm1
  401c77:	66 0f fe c1          	paddd  %xmm1,%xmm0
  401c7b:	66 0f 6f c8          	movdqa %xmm0,%xmm1
  401c7f:	66 0f 73 d9 04       	psrldq $0x4,%xmm1
  401c84:	66 0f fe c1          	paddd  %xmm1,%xmm0
  401c88:	66 0f 7e c0          	movd   %xmm0,%eax
  401c8c:	85 c0                	test   %eax,%eax
  401c8e:	8d 50 07             	lea    0x7(%rax),%edx
  401c91:	0f 48 c2             	cmovs  %edx,%eax
  401c94:	48 83 c7 26          	add    $0x26,%rdi
  401c98:	c1 f8 03             	sar    $0x3,%eax
  401c9b:	66 89 47 fe          	mov    %ax,-0x2(%rdi)
  401c9f:	48 39 cf             	cmp    %rcx,%rdi
  401ca2:	75 ac                	jne    401c50 <computeAverageScore+0x20>
  401ca4:	c3                   	ret
  401ca5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401cac:	00 00 00 00 

0000000000401cb0 <sortByAverage>:
  401cb0:	f3 0f 1e fa          	endbr64
  401cb4:	48 83 ec 38          	sub    $0x38,%rsp
  401cb8:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  401cbf:	00 00 
  401cc1:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  401cc6:	31 c0                	xor    %eax,%eax
  401cc8:	83 fe 01             	cmp    $0x1,%esi
  401ccb:	0f 8e 8d 00 00 00    	jle    401d5e <sortByAverage+0xae>
  401cd1:	48 63 c6             	movslq %esi,%rax
  401cd4:	48 6b c0 26          	imul   $0x26,%rax,%rax
  401cd8:	4c 8d 44 07 b4       	lea    -0x4c(%rdi,%rax,1),%r8
  401cdd:	48 8d 4c 07 da       	lea    -0x26(%rdi,%rax,1),%rcx
  401ce2:	8d 46 fe             	lea    -0x2(%rsi),%eax
  401ce5:	48 6b c0 26          	imul   $0x26,%rax,%rax
  401ce9:	49 29 c0             	sub    %rax,%r8
  401cec:	0f 1f 40 00          	nopl   0x0(%rax)
  401cf0:	48 89 f8             	mov    %rdi,%rax
  401cf3:	66 90                	xchg   %ax,%ax
  401cf5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401cfc:	00 00 00 00 
  401d00:	0f b7 70 4a          	movzwl 0x4a(%rax),%esi
  401d04:	66 39 70 24          	cmp    %si,0x24(%rax)
  401d08:	7d 42                	jge    401d4c <sortByAverage+0x9c>
  401d0a:	f3 0f 6f 48 10       	movdqu 0x10(%rax),%xmm1
  401d0f:	48 8b 50 1e          	mov    0x1e(%rax),%rdx
  401d13:	f3 0f 6f 00          	movdqu (%rax),%xmm0
  401d17:	48 8b 70 44          	mov    0x44(%rax),%rsi
  401d1b:	0f 29 4c 24 10       	movaps %xmm1,0x10(%rsp)
  401d20:	f3 0f 6f 48 26       	movdqu 0x26(%rax),%xmm1
  401d25:	48 89 54 24 1e       	mov    %rdx,0x1e(%rsp)
  401d2a:	0f 11 08             	movups %xmm1,(%rax)
  401d2d:	f3 0f 6f 48 36       	movdqu 0x36(%rax),%xmm1
  401d32:	0f 11 40 26          	movups %xmm0,0x26(%rax)
  401d36:	66 0f 6f 44 24 10    	movdqa 0x10(%rsp),%xmm0
  401d3c:	0f 11 48 10          	movups %xmm1,0x10(%rax)
  401d40:	0f 11 40 36          	movups %xmm0,0x36(%rax)
  401d44:	48 89 70 1e          	mov    %rsi,0x1e(%rax)
  401d48:	48 89 50 44          	mov    %rdx,0x44(%rax)
  401d4c:	48 83 c0 26          	add    $0x26,%rax
  401d50:	48 39 c8             	cmp    %rcx,%rax
  401d53:	75 ab                	jne    401d00 <sortByAverage+0x50>
  401d55:	48 83 e9 26          	sub    $0x26,%rcx
  401d59:	4c 39 c1             	cmp    %r8,%rcx
  401d5c:	75 92                	jne    401cf0 <sortByAverage+0x40>
  401d5e:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
  401d63:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  401d6a:	00 00 
  401d6c:	75 05                	jne    401d73 <sortByAverage+0xc3>
  401d6e:	48 83 c4 38          	add    $0x38,%rsp
  401d72:	c3                   	ret
  401d73:	e8 68 f3 ff ff       	call   4010e0 <__stack_chk_fail@plt>

Disassembly of section .fini:

0000000000401d78 <_fini>:
  401d78:	f3 0f 1e fa          	endbr64
  401d7c:	48 83 ec 08          	sub    $0x8,%rsp
  401d80:	48 83 c4 08          	add    $0x8,%rsp
  401d84:	c3                   	ret
