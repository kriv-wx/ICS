
report_evidence/task1_debug:     file format elf64-x86-64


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

00000000004010b0 <putchar@plt>:
  4010b0:	f3 0f 1e fa          	endbr64
  4010b4:	ff 25 46 3f 00 00    	jmp    *0x3f46(%rip)        # 405000 <putchar@GLIBC_2.2.5>
  4010ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004010c0 <puts@plt>:
  4010c0:	f3 0f 1e fa          	endbr64
  4010c4:	ff 25 3e 3f 00 00    	jmp    *0x3f3e(%rip)        # 405008 <puts@GLIBC_2.2.5>
  4010ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004010d0 <__stack_chk_fail@plt>:
  4010d0:	f3 0f 1e fa          	endbr64
  4010d4:	ff 25 36 3f 00 00    	jmp    *0x3f36(%rip)        # 405010 <__stack_chk_fail@GLIBC_2.4>
  4010da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004010e0 <printf@plt>:
  4010e0:	f3 0f 1e fa          	endbr64
  4010e4:	ff 25 2e 3f 00 00    	jmp    *0x3f2e(%rip)        # 405018 <printf@GLIBC_2.2.5>
  4010ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004010f0 <snprintf@plt>:
  4010f0:	f3 0f 1e fa          	endbr64
  4010f4:	ff 25 26 3f 00 00    	jmp    *0x3f26(%rip)        # 405020 <snprintf@GLIBC_2.2.5>
  4010fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401100 <gettimeofday@plt>:
  401100:	f3 0f 1e fa          	endbr64
  401104:	ff 25 1e 3f 00 00    	jmp    *0x3f1e(%rip)        # 405028 <gettimeofday@GLIBC_2.2.5>
  40110a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401110 <fputs@plt>:
  401110:	f3 0f 1e fa          	endbr64
  401114:	ff 25 16 3f 00 00    	jmp    *0x3f16(%rip)        # 405030 <fputs@GLIBC_2.2.5>
  40111a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401120 <memset@plt>:
  401120:	f3 0f 1e fa          	endbr64
  401124:	ff 25 0e 3f 00 00    	jmp    *0x3f0e(%rip)        # 405038 <memset@GLIBC_2.2.5>
  40112a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

Disassembly of section .text:

0000000000401130 <_start>:
  401130:	f3 0f 1e fa          	endbr64
  401134:	31 ed                	xor    %ebp,%ebp
  401136:	49 89 d1             	mov    %rdx,%r9
  401139:	5e                   	pop    %rsi
  40113a:	48 89 e2             	mov    %rsp,%rdx
  40113d:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
  401141:	50                   	push   %rax
  401142:	54                   	push   %rsp
  401143:	45 31 c0             	xor    %r8d,%r8d
  401146:	31 c9                	xor    %ecx,%ecx
  401148:	48 c7 c7 53 1c 40 00 	mov    $0x401c53,%rdi
  40114f:	ff 15 83 3e 00 00    	call   *0x3e83(%rip)        # 404fd8 <__libc_start_main@GLIBC_2.34>
  401155:	f4                   	hlt
  401156:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  40115d:	00 00 00 

0000000000401160 <_dl_relocate_static_pie>:
  401160:	f3 0f 1e fa          	endbr64
  401164:	c3                   	ret
  401165:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  40116c:	00 00 00 
  40116f:	90                   	nop

0000000000401170 <deregister_tm_clones>:
  401170:	b8 50 50 40 00       	mov    $0x405050,%eax
  401175:	48 3d 50 50 40 00    	cmp    $0x405050,%rax
  40117b:	74 13                	je     401190 <deregister_tm_clones+0x20>
  40117d:	b8 00 00 00 00       	mov    $0x0,%eax
  401182:	48 85 c0             	test   %rax,%rax
  401185:	74 09                	je     401190 <deregister_tm_clones+0x20>
  401187:	bf 50 50 40 00       	mov    $0x405050,%edi
  40118c:	ff e0                	jmp    *%rax
  40118e:	66 90                	xchg   %ax,%ax
  401190:	c3                   	ret
  401191:	0f 1f 40 00          	nopl   0x0(%rax)
  401195:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  40119c:	00 00 00 00 

00000000004011a0 <register_tm_clones>:
  4011a0:	be 50 50 40 00       	mov    $0x405050,%esi
  4011a5:	48 81 ee 50 50 40 00 	sub    $0x405050,%rsi
  4011ac:	48 89 f0             	mov    %rsi,%rax
  4011af:	48 c1 ee 3f          	shr    $0x3f,%rsi
  4011b3:	48 c1 f8 03          	sar    $0x3,%rax
  4011b7:	48 01 c6             	add    %rax,%rsi
  4011ba:	48 d1 fe             	sar    $1,%rsi
  4011bd:	74 11                	je     4011d0 <register_tm_clones+0x30>
  4011bf:	b8 00 00 00 00       	mov    $0x0,%eax
  4011c4:	48 85 c0             	test   %rax,%rax
  4011c7:	74 07                	je     4011d0 <register_tm_clones+0x30>
  4011c9:	bf 50 50 40 00       	mov    $0x405050,%edi
  4011ce:	ff e0                	jmp    *%rax
  4011d0:	c3                   	ret
  4011d1:	0f 1f 40 00          	nopl   0x0(%rax)
  4011d5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  4011dc:	00 00 00 00 

00000000004011e0 <__do_global_dtors_aux>:
  4011e0:	f3 0f 1e fa          	endbr64
  4011e4:	80 3d 7d 3e 00 00 00 	cmpb   $0x0,0x3e7d(%rip)        # 405068 <completed.0>
  4011eb:	75 13                	jne    401200 <__do_global_dtors_aux+0x20>
  4011ed:	55                   	push   %rbp
  4011ee:	48 89 e5             	mov    %rsp,%rbp
  4011f1:	e8 7a ff ff ff       	call   401170 <deregister_tm_clones>
  4011f6:	c6 05 6b 3e 00 00 01 	movb   $0x1,0x3e6b(%rip)        # 405068 <completed.0>
  4011fd:	5d                   	pop    %rbp
  4011fe:	c3                   	ret
  4011ff:	90                   	nop
  401200:	c3                   	ret
  401201:	0f 1f 40 00          	nopl   0x0(%rax)
  401205:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  40120c:	00 00 00 00 

0000000000401210 <frame_dummy>:
  401210:	f3 0f 1e fa          	endbr64
  401214:	eb 8a                	jmp    4011a0 <register_tm_clones>

0000000000401216 <current_micros>:
  401216:	f3 0f 1e fa          	endbr64
  40121a:	55                   	push   %rbp
  40121b:	48 89 e5             	mov    %rsp,%rbp
  40121e:	48 83 ec 20          	sub    $0x20,%rsp
  401222:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  401229:	00 00 
  40122b:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  40122f:	31 c0                	xor    %eax,%eax
  401231:	48 8d 45 e0          	lea    -0x20(%rbp),%rax
  401235:	be 00 00 00 00       	mov    $0x0,%esi
  40123a:	48 89 c7             	mov    %rax,%rdi
  40123d:	e8 be fe ff ff       	call   401100 <gettimeofday@plt>
  401242:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
  401246:	48 69 d0 40 42 0f 00 	imul   $0xf4240,%rax,%rdx
  40124d:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  401251:	48 01 d0             	add    %rdx,%rax
  401254:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
  401258:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  40125f:	00 00 
  401261:	74 05                	je     401268 <current_micros+0x52>
  401263:	e8 68 fe ff ff       	call   4010d0 <__stack_chk_fail@plt>
  401268:	c9                   	leave
  401269:	c3                   	ret

000000000040126a <padv>:
  40126a:	f3 0f 1e fa          	endbr64
  40126e:	55                   	push   %rbp
  40126f:	48 89 e5             	mov    %rsp,%rbp
  401272:	48 83 ec 20          	sub    $0x20,%rsp
  401276:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
  40127a:	89 75 e4             	mov    %esi,-0x1c(%rbp)
  40127d:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  401281:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  401285:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
  40128c:	48 8b 15 cd 3d 00 00 	mov    0x3dcd(%rip),%rdx        # 405060 <stdout@GLIBC_2.2.5>
  401293:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  401297:	48 89 d6             	mov    %rdx,%rsi
  40129a:	48 89 c7             	mov    %rax,%rdi
  40129d:	e8 6e fe ff ff       	call   401110 <fputs@plt>
  4012a2:	eb 61                	jmp    401305 <padv+0x9b>
  4012a4:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4012a8:	0f b6 00             	movzbl (%rax),%eax
  4012ab:	84 c0                	test   %al,%al
  4012ad:	78 0b                	js     4012ba <padv+0x50>
  4012af:	83 45 f4 01          	addl   $0x1,-0xc(%rbp)
  4012b3:	48 83 45 f8 01       	addq   $0x1,-0x8(%rbp)
  4012b8:	eb 4b                	jmp    401305 <padv+0x9b>
  4012ba:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4012be:	0f b6 00             	movzbl (%rax),%eax
  4012c1:	0f b6 c0             	movzbl %al,%eax
  4012c4:	25 e0 00 00 00       	and    $0xe0,%eax
  4012c9:	3d c0 00 00 00       	cmp    $0xc0,%eax
  4012ce:	75 0b                	jne    4012db <padv+0x71>
  4012d0:	83 45 f4 01          	addl   $0x1,-0xc(%rbp)
  4012d4:	48 83 45 f8 02       	addq   $0x2,-0x8(%rbp)
  4012d9:	eb 2a                	jmp    401305 <padv+0x9b>
  4012db:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4012df:	0f b6 00             	movzbl (%rax),%eax
  4012e2:	0f b6 c0             	movzbl %al,%eax
  4012e5:	25 f0 00 00 00       	and    $0xf0,%eax
  4012ea:	3d e0 00 00 00       	cmp    $0xe0,%eax
  4012ef:	75 0b                	jne    4012fc <padv+0x92>
  4012f1:	83 45 f4 02          	addl   $0x2,-0xc(%rbp)
  4012f5:	48 83 45 f8 03       	addq   $0x3,-0x8(%rbp)
  4012fa:	eb 09                	jmp    401305 <padv+0x9b>
  4012fc:	83 45 f4 02          	addl   $0x2,-0xc(%rbp)
  401300:	48 83 45 f8 04       	addq   $0x4,-0x8(%rbp)
  401305:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  401309:	0f b6 00             	movzbl (%rax),%eax
  40130c:	84 c0                	test   %al,%al
  40130e:	75 94                	jne    4012a4 <padv+0x3a>
  401310:	eb 0e                	jmp    401320 <padv+0xb6>
  401312:	bf 20 00 00 00       	mov    $0x20,%edi
  401317:	e8 94 fd ff ff       	call   4010b0 <putchar@plt>
  40131c:	83 45 f4 01          	addl   $0x1,-0xc(%rbp)
  401320:	8b 45 f4             	mov    -0xc(%rbp),%eax
  401323:	3b 45 e4             	cmp    -0x1c(%rbp),%eax
  401326:	7c ea                	jl     401312 <padv+0xa8>
  401328:	90                   	nop
  401329:	90                   	nop
  40132a:	c9                   	leave
  40132b:	c3                   	ret

000000000040132c <init_students>:
  40132c:	f3 0f 1e fa          	endbr64
  401330:	55                   	push   %rbp
  401331:	48 89 e5             	mov    %rsp,%rbp
  401334:	48 83 ec 20          	sub    $0x20,%rsp
  401338:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
  40133c:	89 75 e4             	mov    %esi,-0x1c(%rbp)
  40133f:	8b 45 e4             	mov    -0x1c(%rbp),%eax
  401342:	48 98                	cltq
  401344:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  401348:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  40134c:	be 00 00 00 00       	mov    $0x0,%esi
  401351:	48 89 c7             	mov    %rax,%rdi
  401354:	e8 c7 fd ff ff       	call   401120 <memset@plt>
  401359:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  40135d:	ba 08 20 40 00       	mov    $0x402008,%edx
  401362:	be 08 00 00 00       	mov    $0x8,%esi
  401367:	48 89 c7             	mov    %rax,%rdi
  40136a:	b8 00 00 00 00       	mov    $0x0,%eax
  40136f:	e8 7c fd ff ff       	call   4010f0 <snprintf@plt>
  401374:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  401378:	48 83 c0 08          	add    $0x8,%rax
  40137c:	ba 10 20 40 00       	mov    $0x402010,%edx
  401381:	be 0b 00 00 00       	mov    $0xb,%esi
  401386:	48 89 c7             	mov    %rax,%rdi
  401389:	b8 00 00 00 00       	mov    $0x0,%eax
  40138e:	e8 5d fd ff ff       	call   4010f0 <snprintf@plt>
  401393:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
  40139a:	eb 4c                	jmp    4013e8 <init_students+0xbc>
  40139c:	8b 55 fc             	mov    -0x4(%rbp),%edx
  40139f:	89 d0                	mov    %edx,%eax
  4013a1:	c1 e0 03             	shl    $0x3,%eax
  4013a4:	01 d0                	add    %edx,%eax
  4013a6:	c1 e0 02             	shl    $0x2,%eax
  4013a9:	01 d0                	add    %edx,%eax
  4013ab:	48 63 d0             	movslq %eax,%rdx
  4013ae:	48 69 d2 83 be a0 2f 	imul   $0x2fa0be83,%rdx,%rdx
  4013b5:	48 c1 ea 20          	shr    $0x20,%rdx
  4013b9:	c1 fa 03             	sar    $0x3,%edx
  4013bc:	89 c1                	mov    %eax,%ecx
  4013be:	c1 f9 1f             	sar    $0x1f,%ecx
  4013c1:	29 ca                	sub    %ecx,%edx
  4013c3:	6b ca 2b             	imul   $0x2b,%edx,%ecx
  4013c6:	29 c8                	sub    %ecx,%eax
  4013c8:	89 c2                	mov    %eax,%edx
  4013ca:	89 d0                	mov    %edx,%eax
  4013cc:	83 c0 3a             	add    $0x3a,%eax
  4013cf:	89 c1                	mov    %eax,%ecx
  4013d1:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  4013d5:	8b 55 fc             	mov    -0x4(%rbp),%edx
  4013d8:	48 63 d2             	movslq %edx,%rdx
  4013db:	48 83 c2 08          	add    $0x8,%rdx
  4013df:	66 89 4c 50 04       	mov    %cx,0x4(%rax,%rdx,2)
  4013e4:	83 45 fc 01          	addl   $0x1,-0x4(%rbp)
  4013e8:	83 7d fc 07          	cmpl   $0x7,-0x4(%rbp)
  4013ec:	7e ae                	jle    40139c <init_students+0x70>
  4013ee:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%rbp)
  4013f5:	e9 0c 01 00 00       	jmp    401506 <init_students+0x1da>
  4013fa:	8b 55 f8             	mov    -0x8(%rbp),%edx
  4013fd:	48 63 c2             	movslq %edx,%rax
  401400:	48 69 c0 1f 85 eb 51 	imul   $0x51eb851f,%rax,%rax
  401407:	48 c1 e8 20          	shr    $0x20,%rax
  40140b:	c1 f8 05             	sar    $0x5,%eax
  40140e:	89 d1                	mov    %edx,%ecx
  401410:	c1 f9 1f             	sar    $0x1f,%ecx
  401413:	29 c8                	sub    %ecx,%eax
  401415:	6b c8 64             	imul   $0x64,%eax,%ecx
  401418:	89 d0                	mov    %edx,%eax
  40141a:	29 c8                	sub    %ecx,%eax
  40141c:	8b 55 f8             	mov    -0x8(%rbp),%edx
  40141f:	48 63 d2             	movslq %edx,%rdx
  401422:	48 6b ca 26          	imul   $0x26,%rdx,%rcx
  401426:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
  40142a:	48 01 ca             	add    %rcx,%rdx
  40142d:	48 89 d7             	mov    %rdx,%rdi
  401430:	89 c1                	mov    %eax,%ecx
  401432:	ba 1b 20 40 00       	mov    $0x40201b,%edx
  401437:	be 08 00 00 00       	mov    $0x8,%esi
  40143c:	b8 00 00 00 00       	mov    $0x0,%eax
  401441:	e8 aa fc ff ff       	call   4010f0 <snprintf@plt>
  401446:	8b 55 f8             	mov    -0x8(%rbp),%edx
  401449:	48 63 c2             	movslq %edx,%rax
  40144c:	48 69 c0 1f 85 eb 51 	imul   $0x51eb851f,%rax,%rax
  401453:	48 c1 e8 20          	shr    $0x20,%rax
  401457:	c1 f8 05             	sar    $0x5,%eax
  40145a:	89 d1                	mov    %edx,%ecx
  40145c:	c1 f9 1f             	sar    $0x1f,%ecx
  40145f:	29 c8                	sub    %ecx,%eax
  401461:	6b c8 64             	imul   $0x64,%eax,%ecx
  401464:	89 d0                	mov    %edx,%eax
  401466:	29 c8                	sub    %ecx,%eax
  401468:	8b 55 f8             	mov    -0x8(%rbp),%edx
  40146b:	48 63 d2             	movslq %edx,%rdx
  40146e:	48 6b ca 26          	imul   $0x26,%rdx,%rcx
  401472:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
  401476:	48 01 ca             	add    %rcx,%rdx
  401479:	48 8d 7a 08          	lea    0x8(%rdx),%rdi
  40147d:	89 c1                	mov    %eax,%ecx
  40147f:	ba 21 20 40 00       	mov    $0x402021,%edx
  401484:	be 0b 00 00 00       	mov    $0xb,%esi
  401489:	b8 00 00 00 00       	mov    $0x0,%eax
  40148e:	e8 5d fc ff ff       	call   4010f0 <snprintf@plt>
  401493:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
  40149a:	eb 60                	jmp    4014fc <init_students+0x1d0>
  40149c:	8b 55 f8             	mov    -0x8(%rbp),%edx
  40149f:	89 d0                	mov    %edx,%eax
  4014a1:	c1 e0 03             	shl    $0x3,%eax
  4014a4:	01 d0                	add    %edx,%eax
  4014a6:	c1 e0 02             	shl    $0x2,%eax
  4014a9:	01 c2                	add    %eax,%edx
  4014ab:	8b 45 fc             	mov    -0x4(%rbp),%eax
  4014ae:	6b c0 35             	imul   $0x35,%eax,%eax
  4014b1:	01 d0                	add    %edx,%eax
  4014b3:	48 63 d0             	movslq %eax,%rdx
  4014b6:	48 69 d2 93 24 49 92 	imul   $0xffffffff92492493,%rdx,%rdx
  4014bd:	48 c1 ea 20          	shr    $0x20,%rdx
  4014c1:	01 c2                	add    %eax,%edx
  4014c3:	c1 fa 05             	sar    $0x5,%edx
  4014c6:	89 c1                	mov    %eax,%ecx
  4014c8:	c1 f9 1f             	sar    $0x1f,%ecx
  4014cb:	29 ca                	sub    %ecx,%edx
  4014cd:	6b ca 38             	imul   $0x38,%edx,%ecx
  4014d0:	29 c8                	sub    %ecx,%eax
  4014d2:	89 c2                	mov    %eax,%edx
  4014d4:	89 d0                	mov    %edx,%eax
  4014d6:	8d 48 2d             	lea    0x2d(%rax),%ecx
  4014d9:	8b 45 f8             	mov    -0x8(%rbp),%eax
  4014dc:	48 98                	cltq
  4014de:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  4014e2:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  4014e6:	48 01 d0             	add    %rdx,%rax
  4014e9:	8b 55 fc             	mov    -0x4(%rbp),%edx
  4014ec:	48 63 d2             	movslq %edx,%rdx
  4014ef:	48 83 c2 08          	add    $0x8,%rdx
  4014f3:	66 89 4c 50 04       	mov    %cx,0x4(%rax,%rdx,2)
  4014f8:	83 45 fc 01          	addl   $0x1,-0x4(%rbp)
  4014fc:	83 7d fc 07          	cmpl   $0x7,-0x4(%rbp)
  401500:	7e 9a                	jle    40149c <init_students+0x170>
  401502:	83 45 f8 01          	addl   $0x1,-0x8(%rbp)
  401506:	8b 45 f8             	mov    -0x8(%rbp),%eax
  401509:	3b 45 e4             	cmp    -0x1c(%rbp),%eax
  40150c:	0f 8c e8 fe ff ff    	jl     4013fa <init_students+0xce>
  401512:	90                   	nop
  401513:	90                   	nop
  401514:	c9                   	leave
  401515:	c3                   	ret

0000000000401516 <computeAverageScore>:
  401516:	f3 0f 1e fa          	endbr64
  40151a:	55                   	push   %rbp
  40151b:	48 89 e5             	mov    %rsp,%rbp
  40151e:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
  401522:	89 75 e4             	mov    %esi,-0x1c(%rbp)
  401525:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
  40152c:	eb 67                	jmp    401595 <computeAverageScore+0x7f>
  40152e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
  401535:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%rbp)
  40153c:	eb 27                	jmp    401565 <computeAverageScore+0x4f>
  40153e:	8b 45 f4             	mov    -0xc(%rbp),%eax
  401541:	48 98                	cltq
  401543:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  401547:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  40154b:	48 01 d0             	add    %rdx,%rax
  40154e:	8b 55 f8             	mov    -0x8(%rbp),%edx
  401551:	48 63 d2             	movslq %edx,%rdx
  401554:	48 83 c2 08          	add    $0x8,%rdx
  401558:	0f b7 44 50 04       	movzwl 0x4(%rax,%rdx,2),%eax
  40155d:	98                   	cwtl
  40155e:	01 45 fc             	add    %eax,-0x4(%rbp)
  401561:	83 45 f8 01          	addl   $0x1,-0x8(%rbp)
  401565:	83 7d f8 07          	cmpl   $0x7,-0x8(%rbp)
  401569:	7e d3                	jle    40153e <computeAverageScore+0x28>
  40156b:	8b 45 fc             	mov    -0x4(%rbp),%eax
  40156e:	8d 50 07             	lea    0x7(%rax),%edx
  401571:	85 c0                	test   %eax,%eax
  401573:	0f 48 c2             	cmovs  %edx,%eax
  401576:	c1 f8 03             	sar    $0x3,%eax
  401579:	89 c1                	mov    %eax,%ecx
  40157b:	8b 45 f4             	mov    -0xc(%rbp),%eax
  40157e:	48 98                	cltq
  401580:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  401584:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  401588:	48 01 d0             	add    %rdx,%rax
  40158b:	89 ca                	mov    %ecx,%edx
  40158d:	66 89 50 24          	mov    %dx,0x24(%rax)
  401591:	83 45 f4 01          	addl   $0x1,-0xc(%rbp)
  401595:	8b 45 f4             	mov    -0xc(%rbp),%eax
  401598:	3b 45 e4             	cmp    -0x1c(%rbp),%eax
  40159b:	7c 91                	jl     40152e <computeAverageScore+0x18>
  40159d:	90                   	nop
  40159e:	90                   	nop
  40159f:	5d                   	pop    %rbp
  4015a0:	c3                   	ret

00000000004015a1 <sortByAverage>:
  4015a1:	f3 0f 1e fa          	endbr64
  4015a5:	55                   	push   %rbp
  4015a6:	48 89 e5             	mov    %rsp,%rbp
  4015a9:	53                   	push   %rbx
  4015aa:	48 83 ec 58          	sub    $0x58,%rsp
  4015ae:	48 89 7d a8          	mov    %rdi,-0x58(%rbp)
  4015b2:	89 75 a4             	mov    %esi,-0x5c(%rbp)
  4015b5:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4015bc:	00 00 
  4015be:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
  4015c2:	31 c0                	xor    %eax,%eax
  4015c4:	c7 45 b8 00 00 00 00 	movl   $0x0,-0x48(%rbp)
  4015cb:	e9 17 01 00 00       	jmp    4016e7 <sortByAverage+0x146>
  4015d0:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%rbp)
  4015d7:	e9 f5 00 00 00       	jmp    4016d1 <sortByAverage+0x130>
  4015dc:	8b 45 bc             	mov    -0x44(%rbp),%eax
  4015df:	48 98                	cltq
  4015e1:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  4015e5:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  4015e9:	48 01 d0             	add    %rdx,%rax
  4015ec:	0f b7 50 24          	movzwl 0x24(%rax),%edx
  4015f0:	8b 45 bc             	mov    -0x44(%rbp),%eax
  4015f3:	48 98                	cltq
  4015f5:	48 83 c0 01          	add    $0x1,%rax
  4015f9:	48 6b c8 26          	imul   $0x26,%rax,%rcx
  4015fd:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  401601:	48 01 c8             	add    %rcx,%rax
  401604:	0f b7 40 24          	movzwl 0x24(%rax),%eax
  401608:	66 39 c2             	cmp    %ax,%dx
  40160b:	0f 8d bc 00 00 00    	jge    4016cd <sortByAverage+0x12c>
  401611:	8b 45 bc             	mov    -0x44(%rbp),%eax
  401614:	48 98                	cltq
  401616:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  40161a:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  40161e:	48 01 d0             	add    %rdx,%rax
  401621:	48 8b 08             	mov    (%rax),%rcx
  401624:	48 8b 58 08          	mov    0x8(%rax),%rbx
  401628:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  40162c:	48 89 5d c8          	mov    %rbx,-0x38(%rbp)
  401630:	48 8b 48 10          	mov    0x10(%rax),%rcx
  401634:	48 8b 58 18          	mov    0x18(%rax),%rbx
  401638:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  40163c:	48 89 5d d8          	mov    %rbx,-0x28(%rbp)
  401640:	48 8b 40 1e          	mov    0x1e(%rax),%rax
  401644:	48 89 45 de          	mov    %rax,-0x22(%rbp)
  401648:	8b 45 bc             	mov    -0x44(%rbp),%eax
  40164b:	48 98                	cltq
  40164d:	48 83 c0 01          	add    $0x1,%rax
  401651:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  401655:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  401659:	48 01 c2             	add    %rax,%rdx
  40165c:	8b 45 bc             	mov    -0x44(%rbp),%eax
  40165f:	48 98                	cltq
  401661:	48 6b c8 26          	imul   $0x26,%rax,%rcx
  401665:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  401669:	48 01 c8             	add    %rcx,%rax
  40166c:	48 8b 0a             	mov    (%rdx),%rcx
  40166f:	48 8b 5a 08          	mov    0x8(%rdx),%rbx
  401673:	48 89 08             	mov    %rcx,(%rax)
  401676:	48 89 58 08          	mov    %rbx,0x8(%rax)
  40167a:	48 8b 4a 10          	mov    0x10(%rdx),%rcx
  40167e:	48 8b 5a 18          	mov    0x18(%rdx),%rbx
  401682:	48 89 48 10          	mov    %rcx,0x10(%rax)
  401686:	48 89 58 18          	mov    %rbx,0x18(%rax)
  40168a:	48 8b 52 1e          	mov    0x1e(%rdx),%rdx
  40168e:	48 89 50 1e          	mov    %rdx,0x1e(%rax)
  401692:	8b 45 bc             	mov    -0x44(%rbp),%eax
  401695:	48 98                	cltq
  401697:	48 83 c0 01          	add    $0x1,%rax
  40169b:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  40169f:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  4016a3:	48 01 d0             	add    %rdx,%rax
  4016a6:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  4016aa:	48 8b 5d c8          	mov    -0x38(%rbp),%rbx
  4016ae:	48 89 08             	mov    %rcx,(%rax)
  4016b1:	48 89 58 08          	mov    %rbx,0x8(%rax)
  4016b5:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  4016b9:	48 8b 5d d8          	mov    -0x28(%rbp),%rbx
  4016bd:	48 89 48 10          	mov    %rcx,0x10(%rax)
  4016c1:	48 89 58 18          	mov    %rbx,0x18(%rax)
  4016c5:	48 8b 55 de          	mov    -0x22(%rbp),%rdx
  4016c9:	48 89 50 1e          	mov    %rdx,0x1e(%rax)
  4016cd:	83 45 bc 01          	addl   $0x1,-0x44(%rbp)
  4016d1:	8b 45 a4             	mov    -0x5c(%rbp),%eax
  4016d4:	83 e8 01             	sub    $0x1,%eax
  4016d7:	2b 45 b8             	sub    -0x48(%rbp),%eax
  4016da:	39 45 bc             	cmp    %eax,-0x44(%rbp)
  4016dd:	0f 8c f9 fe ff ff    	jl     4015dc <sortByAverage+0x3b>
  4016e3:	83 45 b8 01          	addl   $0x1,-0x48(%rbp)
  4016e7:	8b 45 a4             	mov    -0x5c(%rbp),%eax
  4016ea:	83 e8 01             	sub    $0x1,%eax
  4016ed:	39 45 b8             	cmp    %eax,-0x48(%rbp)
  4016f0:	0f 8c da fe ff ff    	jl     4015d0 <sortByAverage+0x2f>
  4016f6:	90                   	nop
  4016f7:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  4016fb:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  401702:	00 00 
  401704:	74 05                	je     40170b <sortByAverage+0x16a>
  401706:	e8 c5 f9 ff ff       	call   4010d0 <__stack_chk_fail@plt>
  40170b:	48 8b 5d f8          	mov    -0x8(%rbp),%rbx
  40170f:	c9                   	leave
  401710:	c3                   	ret

0000000000401711 <print_table_header>:
  401711:	f3 0f 1e fa          	endbr64
  401715:	55                   	push   %rbp
  401716:	48 89 e5             	mov    %rsp,%rbp
  401719:	48 83 ec 30          	sub    $0x30,%rsp
  40171d:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  401724:	00 00 
  401726:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  40172a:	31 c0                	xor    %eax,%eax
  40172c:	be 0a 00 00 00       	mov    $0xa,%esi
  401731:	bf 2d 20 40 00       	mov    $0x40202d,%edi
  401736:	e8 2f fb ff ff       	call   40126a <padv>
  40173b:	be 0e 00 00 00       	mov    $0xe,%esi
  401740:	bf 34 20 40 00       	mov    $0x402034,%edi
  401745:	e8 20 fb ff ff       	call   40126a <padv>
  40174a:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%rbp)
  401751:	eb 35                	jmp    401788 <print_table_header+0x77>
  401753:	8b 55 dc             	mov    -0x24(%rbp),%edx
  401756:	48 8d 45 e0          	lea    -0x20(%rbp),%rax
  40175a:	89 d1                	mov    %edx,%ecx
  40175c:	ba 3b 20 40 00       	mov    $0x40203b,%edx
  401761:	be 10 00 00 00       	mov    $0x10,%esi
  401766:	48 89 c7             	mov    %rax,%rdi
  401769:	b8 00 00 00 00       	mov    $0x0,%eax
  40176e:	e8 7d f9 ff ff       	call   4010f0 <snprintf@plt>
  401773:	48 8d 45 e0          	lea    -0x20(%rbp),%rax
  401777:	be 06 00 00 00       	mov    $0x6,%esi
  40177c:	48 89 c7             	mov    %rax,%rdi
  40177f:	e8 e6 fa ff ff       	call   40126a <padv>
  401784:	83 45 dc 01          	addl   $0x1,-0x24(%rbp)
  401788:	83 7d dc 08          	cmpl   $0x8,-0x24(%rbp)
  40178c:	7e c5                	jle    401753 <print_table_header+0x42>
  40178e:	be 08 00 00 00       	mov    $0x8,%esi
  401793:	bf 41 20 40 00       	mov    $0x402041,%edi
  401798:	e8 cd fa ff ff       	call   40126a <padv>
  40179d:	bf 0a 00 00 00       	mov    $0xa,%edi
  4017a2:	e8 09 f9 ff ff       	call   4010b0 <putchar@plt>
  4017a7:	90                   	nop
  4017a8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4017ac:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  4017b3:	00 00 
  4017b5:	74 05                	je     4017bc <print_table_header+0xab>
  4017b7:	e8 14 f9 ff ff       	call   4010d0 <__stack_chk_fail@plt>
  4017bc:	c9                   	leave
  4017bd:	c3                   	ret

00000000004017be <print_student>:
  4017be:	f3 0f 1e fa          	endbr64
  4017c2:	55                   	push   %rbp
  4017c3:	48 89 e5             	mov    %rsp,%rbp
  4017c6:	48 83 ec 20          	sub    $0x20,%rsp
  4017ca:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
  4017ce:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  4017d2:	be 0a 00 00 00       	mov    $0xa,%esi
  4017d7:	48 89 c7             	mov    %rax,%rdi
  4017da:	e8 8b fa ff ff       	call   40126a <padv>
  4017df:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  4017e3:	48 83 c0 08          	add    $0x8,%rax
  4017e7:	be 0e 00 00 00       	mov    $0xe,%esi
  4017ec:	48 89 c7             	mov    %rax,%rdi
  4017ef:	e8 76 fa ff ff       	call   40126a <padv>
  4017f4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
  4017fb:	eb 29                	jmp    401826 <print_student+0x68>
  4017fd:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  401801:	8b 55 fc             	mov    -0x4(%rbp),%edx
  401804:	48 63 d2             	movslq %edx,%rdx
  401807:	48 83 c2 08          	add    $0x8,%rdx
  40180b:	0f b7 44 50 04       	movzwl 0x4(%rax,%rdx,2),%eax
  401810:	98                   	cwtl
  401811:	89 c6                	mov    %eax,%esi
  401813:	bf 4b 20 40 00       	mov    $0x40204b,%edi
  401818:	b8 00 00 00 00       	mov    $0x0,%eax
  40181d:	e8 be f8 ff ff       	call   4010e0 <printf@plt>
  401822:	83 45 fc 01          	addl   $0x1,-0x4(%rbp)
  401826:	83 7d fc 07          	cmpl   $0x7,-0x4(%rbp)
  40182a:	7e d1                	jle    4017fd <print_student+0x3f>
  40182c:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  401830:	0f b7 40 24          	movzwl 0x24(%rax),%eax
  401834:	98                   	cwtl
  401835:	89 c6                	mov    %eax,%esi
  401837:	bf 50 20 40 00       	mov    $0x402050,%edi
  40183c:	b8 00 00 00 00       	mov    $0x0,%eax
  401841:	e8 9a f8 ff ff       	call   4010e0 <printf@plt>
  401846:	90                   	nop
  401847:	c9                   	leave
  401848:	c3                   	ret

0000000000401849 <time_average_us>:
  401849:	f3 0f 1e fa          	endbr64
  40184d:	55                   	push   %rbp
  40184e:	48 89 e5             	mov    %rsp,%rbp
  401851:	48 83 ec 30          	sub    $0x30,%rsp
  401855:	89 7d dc             	mov    %edi,-0x24(%rbp)
  401858:	89 75 d8             	mov    %esi,-0x28(%rbp)
  40185b:	8b 45 dc             	mov    -0x24(%rbp),%eax
  40185e:	89 c6                	mov    %eax,%esi
  401860:	bf 40 54 40 00       	mov    $0x405440,%edi
  401865:	e8 ac fc ff ff       	call   401516 <computeAverageScore>
  40186a:	e8 a7 f9 ff ff       	call   401216 <current_micros>
  40186f:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
  401873:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%rbp)
  40187a:	eb 3b                	jmp    4018b7 <time_average_us+0x6e>
  40187c:	8b 45 dc             	mov    -0x24(%rbp),%eax
  40187f:	89 c6                	mov    %eax,%esi
  401881:	bf 40 54 40 00       	mov    $0x405440,%edi
  401886:	e8 8b fc ff ff       	call   401516 <computeAverageScore>
  40188b:	8b 45 ec             	mov    -0x14(%rbp),%eax
  40188e:	99                   	cltd
  40188f:	f7 7d dc             	idivl  -0x24(%rbp)
  401892:	89 d0                	mov    %edx,%eax
  401894:	48 98                	cltq
  401896:	48 6b c0 26          	imul   $0x26,%rax,%rax
  40189a:	48 05 64 54 40 00    	add    $0x405464,%rax
  4018a0:	0f b7 10             	movzwl (%rax),%edx
  4018a3:	0f b7 05 5e 3d 00 00 	movzwl 0x3d5e(%rip),%eax        # 405608 <g_sink>
  4018aa:	31 d0                	xor    %edx,%eax
  4018ac:	66 89 05 55 3d 00 00 	mov    %ax,0x3d55(%rip)        # 405608 <g_sink>
  4018b3:	83 45 ec 01          	addl   $0x1,-0x14(%rbp)
  4018b7:	8b 45 ec             	mov    -0x14(%rbp),%eax
  4018ba:	3b 45 d8             	cmp    -0x28(%rbp),%eax
  4018bd:	7c bd                	jl     40187c <time_average_us+0x33>
  4018bf:	e8 52 f9 ff ff       	call   401216 <current_micros>
  4018c4:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  4018c8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4018cc:	48 2b 45 f0          	sub    -0x10(%rbp),%rax
  4018d0:	66 0f ef c0          	pxor   %xmm0,%xmm0
  4018d4:	f2 48 0f 2a c0       	cvtsi2sd %rax,%xmm0
  4018d9:	c9                   	leave
  4018da:	c3                   	ret

00000000004018db <time_sort_us>:
  4018db:	f3 0f 1e fa          	endbr64
  4018df:	55                   	push   %rbp
  4018e0:	48 89 e5             	mov    %rsp,%rbp
  4018e3:	48 83 ec 40          	sub    $0x40,%rsp
  4018e7:	89 7d cc             	mov    %edi,-0x34(%rbp)
  4018ea:	89 75 c8             	mov    %esi,-0x38(%rbp)
  4018ed:	ba 40 54 40 00       	mov    $0x405440,%edx
  4018f2:	be 60 52 40 00       	mov    $0x405260,%esi
  4018f7:	b8 39 00 00 00       	mov    $0x39,%eax
  4018fc:	48 89 d7             	mov    %rdx,%rdi
  4018ff:	48 89 c1             	mov    %rax,%rcx
  401902:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  401905:	8b 45 cc             	mov    -0x34(%rbp),%eax
  401908:	89 c6                	mov    %eax,%esi
  40190a:	bf 40 54 40 00       	mov    $0x405440,%edi
  40190f:	e8 8d fc ff ff       	call   4015a1 <sortByAverage>
  401914:	e8 fd f8 ff ff       	call   401216 <current_micros>
  401919:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
  40191d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
  401924:	eb 42                	jmp    401968 <time_sort_us+0x8d>
  401926:	ba 40 54 40 00       	mov    $0x405440,%edx
  40192b:	be 60 52 40 00       	mov    $0x405260,%esi
  401930:	b8 39 00 00 00       	mov    $0x39,%eax
  401935:	48 89 d7             	mov    %rdx,%rdi
  401938:	48 89 c1             	mov    %rax,%rcx
  40193b:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  40193e:	8b 45 cc             	mov    -0x34(%rbp),%eax
  401941:	89 c6                	mov    %eax,%esi
  401943:	bf 40 54 40 00       	mov    $0x405440,%edi
  401948:	e8 54 fc ff ff       	call   4015a1 <sortByAverage>
  40194d:	0f b7 15 10 3b 00 00 	movzwl 0x3b10(%rip),%edx        # 405464 <g_work+0x24>
  401954:	0f b7 05 ad 3c 00 00 	movzwl 0x3cad(%rip),%eax        # 405608 <g_sink>
  40195b:	31 d0                	xor    %edx,%eax
  40195d:	66 89 05 a4 3c 00 00 	mov    %ax,0x3ca4(%rip)        # 405608 <g_sink>
  401964:	83 45 dc 01          	addl   $0x1,-0x24(%rbp)
  401968:	8b 45 dc             	mov    -0x24(%rbp),%eax
  40196b:	3b 45 c8             	cmp    -0x38(%rbp),%eax
  40196e:	7c b6                	jl     401926 <time_sort_us+0x4b>
  401970:	e8 a1 f8 ff ff       	call   401216 <current_micros>
  401975:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
  401979:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  40197d:	48 2b 45 e0          	sub    -0x20(%rbp),%rax
  401981:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
  401985:	e8 8c f8 ff ff       	call   401216 <current_micros>
  40198a:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
  40198e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
  401995:	eb 33                	jmp    4019ca <time_sort_us+0xef>
  401997:	ba 40 54 40 00       	mov    $0x405440,%edx
  40199c:	be 60 52 40 00       	mov    $0x405260,%esi
  4019a1:	b8 39 00 00 00       	mov    $0x39,%eax
  4019a6:	48 89 d7             	mov    %rdx,%rdi
  4019a9:	48 89 c1             	mov    %rax,%rcx
  4019ac:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  4019af:	0f b7 15 ae 3a 00 00 	movzwl 0x3aae(%rip),%edx        # 405464 <g_work+0x24>
  4019b6:	0f b7 05 4b 3c 00 00 	movzwl 0x3c4b(%rip),%eax        # 405608 <g_sink>
  4019bd:	31 d0                	xor    %edx,%eax
  4019bf:	66 89 05 42 3c 00 00 	mov    %ax,0x3c42(%rip)        # 405608 <g_sink>
  4019c6:	83 45 dc 01          	addl   $0x1,-0x24(%rbp)
  4019ca:	8b 45 dc             	mov    -0x24(%rbp),%eax
  4019cd:	3b 45 c8             	cmp    -0x38(%rbp),%eax
  4019d0:	7c c5                	jl     401997 <time_sort_us+0xbc>
  4019d2:	e8 3f f8 ff ff       	call   401216 <current_micros>
  4019d7:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
  4019db:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  4019df:	48 2b 45 e0          	sub    -0x20(%rbp),%rax
  4019e3:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  4019e7:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  4019eb:	48 2b 45 f8          	sub    -0x8(%rbp),%rax
  4019ef:	66 0f ef c0          	pxor   %xmm0,%xmm0
  4019f3:	f2 48 0f 2a c0       	cvtsi2sd %rax,%xmm0
  4019f8:	c9                   	leave
  4019f9:	c3                   	ret

00000000004019fa <print_debug_release_analysis>:
  4019fa:	f3 0f 1e fa          	endbr64
  4019fe:	55                   	push   %rbp
  4019ff:	48 89 e5             	mov    %rsp,%rbp
  401a02:	bf 58 20 40 00       	mov    $0x402058,%edi
  401a07:	e8 b4 f6 ff ff       	call   4010c0 <puts@plt>
  401a0c:	be b8 20 40 00       	mov    $0x4020b8,%esi
  401a11:	bf d8 20 40 00       	mov    $0x4020d8,%edi
  401a16:	b8 00 00 00 00       	mov    $0x0,%eax
  401a1b:	e8 c0 f6 ff ff       	call   4010e0 <printf@plt>
  401a20:	bf 00 21 40 00       	mov    $0x402100,%edi
  401a25:	e8 96 f6 ff ff       	call   4010c0 <puts@plt>
  401a2a:	bf 0a 00 00 00       	mov    $0xa,%edi
  401a2f:	e8 7c f6 ff ff       	call   4010b0 <putchar@plt>
  401a34:	bf 58 21 40 00       	mov    $0x402158,%edi
  401a39:	e8 82 f6 ff ff       	call   4010c0 <puts@plt>
  401a3e:	bf a0 21 40 00       	mov    $0x4021a0,%edi
  401a43:	e8 78 f6 ff ff       	call   4010c0 <puts@plt>
  401a48:	bf f8 21 40 00       	mov    $0x4021f8,%edi
  401a4d:	e8 6e f6 ff ff       	call   4010c0 <puts@plt>
  401a52:	bf 0a 00 00 00       	mov    $0xa,%edi
  401a57:	e8 54 f6 ff ff       	call   4010b0 <putchar@plt>
  401a5c:	bf 48 22 40 00       	mov    $0x402248,%edi
  401a61:	e8 5a f6 ff ff       	call   4010c0 <puts@plt>
  401a66:	bf 90 22 40 00       	mov    $0x402290,%edi
  401a6b:	b8 00 00 00 00       	mov    $0x0,%eax
  401a70:	e8 6b f6 ff ff       	call   4010e0 <printf@plt>
  401a75:	bf e8 22 40 00       	mov    $0x4022e8,%edi
  401a7a:	b8 00 00 00 00       	mov    $0x0,%eax
  401a7f:	e8 5c f6 ff ff       	call   4010e0 <printf@plt>
  401a84:	bf 48 23 40 00       	mov    $0x402348,%edi
  401a89:	e8 32 f6 ff ff       	call   4010c0 <puts@plt>
  401a8e:	bf 70 23 40 00       	mov    $0x402370,%edi
  401a93:	e8 28 f6 ff ff       	call   4010c0 <puts@plt>
  401a98:	bf d0 23 40 00       	mov    $0x4023d0,%edi
  401a9d:	e8 1e f6 ff ff       	call   4010c0 <puts@plt>
  401aa2:	bf 38 24 40 00       	mov    $0x402438,%edi
  401aa7:	e8 14 f6 ff ff       	call   4010c0 <puts@plt>
  401aac:	bf 0a 00 00 00       	mov    $0xa,%edi
  401ab1:	e8 fa f5 ff ff       	call   4010b0 <putchar@plt>
  401ab6:	bf 78 24 40 00       	mov    $0x402478,%edi
  401abb:	e8 00 f6 ff ff       	call   4010c0 <puts@plt>
  401ac0:	bf a8 24 40 00       	mov    $0x4024a8,%edi
  401ac5:	e8 f6 f5 ff ff       	call   4010c0 <puts@plt>
  401aca:	bf 00 25 40 00       	mov    $0x402500,%edi
  401acf:	e8 ec f5 ff ff       	call   4010c0 <puts@plt>
  401ad4:	bf 28 25 40 00       	mov    $0x402528,%edi
  401ad9:	e8 e2 f5 ff ff       	call   4010c0 <puts@plt>
  401ade:	bf 80 25 40 00       	mov    $0x402580,%edi
  401ae3:	e8 d8 f5 ff ff       	call   4010c0 <puts@plt>
  401ae8:	bf 0a 00 00 00       	mov    $0xa,%edi
  401aed:	e8 be f5 ff ff       	call   4010b0 <putchar@plt>
  401af2:	bf d0 25 40 00       	mov    $0x4025d0,%edi
  401af7:	e8 c4 f5 ff ff       	call   4010c0 <puts@plt>
  401afc:	bf 18 26 40 00       	mov    $0x402618,%edi
  401b01:	e8 ba f5 ff ff       	call   4010c0 <puts@plt>
  401b06:	bf 70 26 40 00       	mov    $0x402670,%edi
  401b0b:	e8 b0 f5 ff ff       	call   4010c0 <puts@plt>
  401b10:	bf d0 26 40 00       	mov    $0x4026d0,%edi
  401b15:	e8 a6 f5 ff ff       	call   4010c0 <puts@plt>
  401b1a:	bf 30 27 40 00       	mov    $0x402730,%edi
  401b1f:	e8 9c f5 ff ff       	call   4010c0 <puts@plt>
  401b24:	bf 0a 00 00 00       	mov    $0xa,%edi
  401b29:	e8 82 f5 ff ff       	call   4010b0 <putchar@plt>
  401b2e:	bf 58 27 40 00       	mov    $0x402758,%edi
  401b33:	e8 88 f5 ff ff       	call   4010c0 <puts@plt>
  401b38:	bf b0 27 40 00       	mov    $0x4027b0,%edi
  401b3d:	e8 7e f5 ff ff       	call   4010c0 <puts@plt>
  401b42:	bf 18 28 40 00       	mov    $0x402818,%edi
  401b47:	e8 74 f5 ff ff       	call   4010c0 <puts@plt>
  401b4c:	bf 40 28 40 00       	mov    $0x402840,%edi
  401b51:	e8 6a f5 ff ff       	call   4010c0 <puts@plt>
  401b56:	bf a0 28 40 00       	mov    $0x4028a0,%edi
  401b5b:	e8 60 f5 ff ff       	call   4010c0 <puts@plt>
  401b60:	bf 00 29 40 00       	mov    $0x402900,%edi
  401b65:	e8 56 f5 ff ff       	call   4010c0 <puts@plt>
  401b6a:	bf 0a 00 00 00       	mov    $0xa,%edi
  401b6f:	e8 3c f5 ff ff       	call   4010b0 <putchar@plt>
  401b74:	bf 38 29 40 00       	mov    $0x402938,%edi
  401b79:	e8 42 f5 ff ff       	call   4010c0 <puts@plt>
  401b7e:	bf 58 29 40 00       	mov    $0x402958,%edi
  401b83:	b8 00 00 00 00       	mov    $0x0,%eax
  401b88:	e8 53 f5 ff ff       	call   4010e0 <printf@plt>
  401b8d:	bf b0 29 40 00       	mov    $0x4029b0,%edi
  401b92:	e8 29 f5 ff ff       	call   4010c0 <puts@plt>
  401b97:	bf d8 29 40 00       	mov    $0x4029d8,%edi
  401b9c:	b8 00 00 00 00       	mov    $0x0,%eax
  401ba1:	e8 3a f5 ff ff       	call   4010e0 <printf@plt>
  401ba6:	bf 40 2a 40 00       	mov    $0x402a40,%edi
  401bab:	e8 10 f5 ff ff       	call   4010c0 <puts@plt>
  401bb0:	bf 0a 00 00 00       	mov    $0xa,%edi
  401bb5:	e8 f6 f4 ff ff       	call   4010b0 <putchar@plt>
  401bba:	bf 88 2a 40 00       	mov    $0x402a88,%edi
  401bbf:	e8 fc f4 ff ff       	call   4010c0 <puts@plt>
  401bc4:	bf c0 2a 40 00       	mov    $0x402ac0,%edi
  401bc9:	e8 f2 f4 ff ff       	call   4010c0 <puts@plt>
  401bce:	bf 20 2b 40 00       	mov    $0x402b20,%edi
  401bd3:	e8 e8 f4 ff ff       	call   4010c0 <puts@plt>
  401bd8:	bf 60 2b 40 00       	mov    $0x402b60,%edi
  401bdd:	e8 de f4 ff ff       	call   4010c0 <puts@plt>
  401be2:	bf c0 2b 40 00       	mov    $0x402bc0,%edi
  401be7:	e8 d4 f4 ff ff       	call   4010c0 <puts@plt>
  401bec:	bf 20 2c 40 00       	mov    $0x402c20,%edi
  401bf1:	e8 ca f4 ff ff       	call   4010c0 <puts@plt>
  401bf6:	bf 80 2c 40 00       	mov    $0x402c80,%edi
  401bfb:	e8 c0 f4 ff ff       	call   4010c0 <puts@plt>
  401c00:	bf e0 2c 40 00       	mov    $0x402ce0,%edi
  401c05:	e8 b6 f4 ff ff       	call   4010c0 <puts@plt>
  401c0a:	bf 40 2d 40 00       	mov    $0x402d40,%edi
  401c0f:	e8 ac f4 ff ff       	call   4010c0 <puts@plt>
  401c14:	bf 0a 00 00 00       	mov    $0xa,%edi
  401c19:	e8 92 f4 ff ff       	call   4010b0 <putchar@plt>
  401c1e:	bf 56 2d 40 00       	mov    $0x402d56,%edi
  401c23:	e8 98 f4 ff ff       	call   4010c0 <puts@plt>
  401c28:	bf 68 2d 40 00       	mov    $0x402d68,%edi
  401c2d:	e8 8e f4 ff ff       	call   4010c0 <puts@plt>
  401c32:	bf a0 2d 40 00       	mov    $0x402da0,%edi
  401c37:	e8 84 f4 ff ff       	call   4010c0 <puts@plt>
  401c3c:	bf d8 2d 40 00       	mov    $0x402dd8,%edi
  401c41:	e8 7a f4 ff ff       	call   4010c0 <puts@plt>
  401c46:	bf 00 2e 40 00       	mov    $0x402e00,%edi
  401c4b:	e8 70 f4 ff ff       	call   4010c0 <puts@plt>
  401c50:	90                   	nop
  401c51:	5d                   	pop    %rbp
  401c52:	c3                   	ret

0000000000401c53 <main>:
  401c53:	f3 0f 1e fa          	endbr64
  401c57:	55                   	push   %rbp
  401c58:	48 89 e5             	mov    %rsp,%rbp
  401c5b:	48 83 ec 20          	sub    $0x20,%rsp
  401c5f:	be 0c 00 00 00       	mov    $0xc,%esi
  401c64:	bf 80 50 40 00       	mov    $0x405080,%edi
  401c69:	e8 be f6 ff ff       	call   40132c <init_students>
  401c6e:	ba 60 52 40 00       	mov    $0x405260,%edx
  401c73:	be 80 50 40 00       	mov    $0x405080,%esi
  401c78:	b8 39 00 00 00       	mov    $0x39,%eax
  401c7d:	48 89 d7             	mov    %rdx,%rdi
  401c80:	48 89 c1             	mov    %rax,%rcx
  401c83:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  401c86:	bf 28 2e 40 00       	mov    $0x402e28,%edi
  401c8b:	e8 30 f4 ff ff       	call   4010c0 <puts@plt>
  401c90:	be b8 20 40 00       	mov    $0x4020b8,%esi
  401c95:	bf 6d 2e 40 00       	mov    $0x402e6d,%edi
  401c9a:	b8 00 00 00 00       	mov    $0x0,%eax
  401c9f:	e8 3c f4 ff ff       	call   4010e0 <printf@plt>
  401ca4:	ba 08 00 00 00       	mov    $0x8,%edx
  401ca9:	be 0c 00 00 00       	mov    $0xc,%esi
  401cae:	bf 88 2e 40 00       	mov    $0x402e88,%edi
  401cb3:	b8 00 00 00 00       	mov    $0x0,%eax
  401cb8:	e8 23 f4 ff ff       	call   4010e0 <printf@plt>
  401cbd:	be 0c 00 00 00       	mov    $0xc,%esi
  401cc2:	bf 80 50 40 00       	mov    $0x405080,%edi
  401cc7:	e8 4a f8 ff ff       	call   401516 <computeAverageScore>
  401ccc:	bf b8 2e 40 00       	mov    $0x402eb8,%edi
  401cd1:	e8 ea f3 ff ff       	call   4010c0 <puts@plt>
  401cd6:	e8 36 fa ff ff       	call   401711 <print_table_header>
  401cdb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%rbp)
  401ce2:	eb 1b                	jmp    401cff <main+0xac>
  401ce4:	8b 45 e8             	mov    -0x18(%rbp),%eax
  401ce7:	48 98                	cltq
  401ce9:	48 6b c0 26          	imul   $0x26,%rax,%rax
  401ced:	48 05 80 50 40 00    	add    $0x405080,%rax
  401cf3:	48 89 c7             	mov    %rax,%rdi
  401cf6:	e8 c3 fa ff ff       	call   4017be <print_student>
  401cfb:	83 45 e8 01          	addl   $0x1,-0x18(%rbp)
  401cff:	83 7d e8 0b          	cmpl   $0xb,-0x18(%rbp)
  401d03:	7e df                	jle    401ce4 <main+0x91>
  401d05:	ba 40 54 40 00       	mov    $0x405440,%edx
  401d0a:	be 60 52 40 00       	mov    $0x405260,%esi
  401d0f:	b8 39 00 00 00       	mov    $0x39,%eax
  401d14:	48 89 d7             	mov    %rdx,%rdi
  401d17:	48 89 c1             	mov    %rax,%rcx
  401d1a:	f3 48 a5             	rep movsq (%rsi),(%rdi)
  401d1d:	be 40 0d 03 00       	mov    $0x30d40,%esi
  401d22:	bf 0c 00 00 00       	mov    $0xc,%edi
  401d27:	e8 1d fb ff ff       	call   401849 <time_average_us>
  401d2c:	66 48 0f 7e c0       	movq   %xmm0,%rax
  401d31:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
  401d35:	be a0 86 01 00       	mov    $0x186a0,%esi
  401d3a:	bf 0c 00 00 00       	mov    $0xc,%edi
  401d3f:	e8 97 fb ff ff       	call   4018db <time_sort_us>
  401d44:	66 48 0f 7e c0       	movq   %xmm0,%rax
  401d49:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  401d4d:	be 0c 00 00 00       	mov    $0xc,%esi
  401d52:	bf 80 50 40 00       	mov    $0x405080,%edi
  401d57:	e8 45 f8 ff ff       	call   4015a1 <sortByAverage>
  401d5c:	bf f0 2e 40 00       	mov    $0x402ef0,%edi
  401d61:	e8 5a f3 ff ff       	call   4010c0 <puts@plt>
  401d66:	e8 a6 f9 ff ff       	call   401711 <print_table_header>
  401d6b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%rbp)
  401d72:	eb 1b                	jmp    401d8f <main+0x13c>
  401d74:	8b 45 ec             	mov    -0x14(%rbp),%eax
  401d77:	48 98                	cltq
  401d79:	48 6b c0 26          	imul   $0x26,%rax,%rax
  401d7d:	48 05 80 50 40 00    	add    $0x405080,%rax
  401d83:	48 89 c7             	mov    %rax,%rdi
  401d86:	e8 33 fa ff ff       	call   4017be <print_student>
  401d8b:	83 45 ec 01          	addl   $0x1,-0x14(%rbp)
  401d8f:	83 7d ec 0b          	cmpl   $0xb,-0x14(%rbp)
  401d93:	7e df                	jle    401d74 <main+0x121>
  401d95:	bf 48 2f 40 00       	mov    $0x402f48,%edi
  401d9a:	e8 21 f3 ff ff       	call   4010c0 <puts@plt>
  401d9f:	f2 0f 10 4d f0       	movsd  -0x10(%rbp),%xmm1
  401da4:	f2 0f 10 05 2c 13 00 	movsd  0x132c(%rip),%xmm0        # 4030d8 <_IO_stdin_used+0x10d8>
  401dab:	00 
  401dac:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
  401db0:	f2 0f 10 0d 28 13 00 	movsd  0x1328(%rip),%xmm1        # 4030e0 <_IO_stdin_used+0x10e0>
  401db7:	00 
  401db8:	f2 0f 5e c1          	divsd  %xmm1,%xmm0
  401dbc:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  401dc0:	66 0f 28 c8          	movapd %xmm0,%xmm1
  401dc4:	66 48 0f 6e c0       	movq   %rax,%xmm0
  401dc9:	be 40 0d 03 00       	mov    $0x30d40,%esi
  401dce:	bf 80 2f 40 00       	mov    $0x402f80,%edi
  401dd3:	b8 02 00 00 00       	mov    $0x2,%eax
  401dd8:	e8 03 f3 ff ff       	call   4010e0 <printf@plt>
  401ddd:	f2 0f 10 4d f8       	movsd  -0x8(%rbp),%xmm1
  401de2:	f2 0f 10 05 ee 12 00 	movsd  0x12ee(%rip),%xmm0        # 4030d8 <_IO_stdin_used+0x10d8>
  401de9:	00 
  401dea:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
  401dee:	f2 0f 10 0d f2 12 00 	movsd  0x12f2(%rip),%xmm1        # 4030e8 <_IO_stdin_used+0x10e8>
  401df5:	00 
  401df6:	f2 0f 5e c1          	divsd  %xmm1,%xmm0
  401dfa:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  401dfe:	66 0f 28 c8          	movapd %xmm0,%xmm1
  401e02:	66 48 0f 6e c0       	movq   %rax,%xmm0
  401e07:	be a0 86 01 00       	mov    $0x186a0,%esi
  401e0c:	bf f0 2f 40 00       	mov    $0x402ff0,%edi
  401e11:	b8 02 00 00 00       	mov    $0x2,%eax
  401e16:	e8 c5 f2 ff ff       	call   4010e0 <printf@plt>
  401e1b:	bf 60 30 40 00       	mov    $0x403060,%edi
  401e20:	e8 9b f2 ff ff       	call   4010c0 <puts@plt>
  401e25:	e8 d0 fb ff ff       	call   4019fa <print_debug_release_analysis>
  401e2a:	b8 00 00 00 00       	mov    $0x0,%eax
  401e2f:	c9                   	leave
  401e30:	c3                   	ret

Disassembly of section .fini:

0000000000401e34 <_fini>:
  401e34:	f3 0f 1e fa          	endbr64
  401e38:	48 83 ec 08          	sub    $0x8,%rsp
  401e3c:	48 83 c4 08          	add    $0x8,%rsp
  401e40:	c3                   	ret
