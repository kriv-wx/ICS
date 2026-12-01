
bomb_U8:     file format elf64-x86-64


Disassembly of section .init:

0000000000001000 <_init>:
    1000:	f3 0f 1e fa          	endbr64
    1004:	48 83 ec 08          	sub    $0x8,%rsp
    1008:	48 8b 05 d9 2f 00 00 	mov    0x2fd9(%rip),%rax        # 3fe8 <__gmon_start__>
    100f:	48 85 c0             	test   %rax,%rax
    1012:	74 02                	je     1016 <_init+0x16>
    1014:	ff d0                	call   *%rax
    1016:	48 83 c4 08          	add    $0x8,%rsp
    101a:	c3                   	ret

Disassembly of section .plt:

0000000000001020 <.plt>:
    1020:	ff 35 42 2f 00 00    	push   0x2f42(%rip)        # 3f68 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 44 2f 00 00    	jmp    *0x2f44(%rip)        # 3f70 <_GLOBAL_OFFSET_TABLE_+0x10>
    102c:	0f 1f 40 00          	nopl   0x0(%rax)
    1030:	f3 0f 1e fa          	endbr64
    1034:	68 00 00 00 00       	push   $0x0
    1039:	e9 e2 ff ff ff       	jmp    1020 <_init+0x20>
    103e:	66 90                	xchg   %ax,%ax
    1040:	f3 0f 1e fa          	endbr64
    1044:	68 01 00 00 00       	push   $0x1
    1049:	e9 d2 ff ff ff       	jmp    1020 <_init+0x20>
    104e:	66 90                	xchg   %ax,%ax
    1050:	f3 0f 1e fa          	endbr64
    1054:	68 02 00 00 00       	push   $0x2
    1059:	e9 c2 ff ff ff       	jmp    1020 <_init+0x20>
    105e:	66 90                	xchg   %ax,%ax
    1060:	f3 0f 1e fa          	endbr64
    1064:	68 03 00 00 00       	push   $0x3
    1069:	e9 b2 ff ff ff       	jmp    1020 <_init+0x20>
    106e:	66 90                	xchg   %ax,%ax
    1070:	f3 0f 1e fa          	endbr64
    1074:	68 04 00 00 00       	push   $0x4
    1079:	e9 a2 ff ff ff       	jmp    1020 <_init+0x20>
    107e:	66 90                	xchg   %ax,%ax
    1080:	f3 0f 1e fa          	endbr64
    1084:	68 05 00 00 00       	push   $0x5
    1089:	e9 92 ff ff ff       	jmp    1020 <_init+0x20>
    108e:	66 90                	xchg   %ax,%ax
    1090:	f3 0f 1e fa          	endbr64
    1094:	68 06 00 00 00       	push   $0x6
    1099:	e9 82 ff ff ff       	jmp    1020 <_init+0x20>
    109e:	66 90                	xchg   %ax,%ax
    10a0:	f3 0f 1e fa          	endbr64
    10a4:	68 07 00 00 00       	push   $0x7
    10a9:	e9 72 ff ff ff       	jmp    1020 <_init+0x20>
    10ae:	66 90                	xchg   %ax,%ax
    10b0:	f3 0f 1e fa          	endbr64
    10b4:	68 08 00 00 00       	push   $0x8
    10b9:	e9 62 ff ff ff       	jmp    1020 <_init+0x20>
    10be:	66 90                	xchg   %ax,%ax
    10c0:	f3 0f 1e fa          	endbr64
    10c4:	68 09 00 00 00       	push   $0x9
    10c9:	e9 52 ff ff ff       	jmp    1020 <_init+0x20>
    10ce:	66 90                	xchg   %ax,%ax
    10d0:	f3 0f 1e fa          	endbr64
    10d4:	68 0a 00 00 00       	push   $0xa
    10d9:	e9 42 ff ff ff       	jmp    1020 <_init+0x20>
    10de:	66 90                	xchg   %ax,%ax
    10e0:	f3 0f 1e fa          	endbr64
    10e4:	68 0b 00 00 00       	push   $0xb
    10e9:	e9 32 ff ff ff       	jmp    1020 <_init+0x20>
    10ee:	66 90                	xchg   %ax,%ax

Disassembly of section .plt.got:

00000000000010f0 <__cxa_finalize@plt>:
    10f0:	f3 0f 1e fa          	endbr64
    10f4:	ff 25 fe 2e 00 00    	jmp    *0x2efe(%rip)        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    10fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

Disassembly of section .plt.sec:

0000000000001100 <getenv@plt>:
    1100:	f3 0f 1e fa          	endbr64
    1104:	ff 25 6e 2e 00 00    	jmp    *0x2e6e(%rip)        # 3f78 <getenv@GLIBC_2.2.5>
    110a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001110 <strcpy@plt>:
    1110:	f3 0f 1e fa          	endbr64
    1114:	ff 25 66 2e 00 00    	jmp    *0x2e66(%rip)        # 3f80 <strcpy@GLIBC_2.2.5>
    111a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001120 <__isoc23_sscanf@plt>:
    1120:	f3 0f 1e fa          	endbr64
    1124:	ff 25 5e 2e 00 00    	jmp    *0x2e5e(%rip)        # 3f88 <__isoc23_sscanf@GLIBC_2.38>
    112a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001130 <puts@plt>:
    1130:	f3 0f 1e fa          	endbr64
    1134:	ff 25 56 2e 00 00    	jmp    *0x2e56(%rip)        # 3f90 <puts@GLIBC_2.2.5>
    113a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001140 <strlen@plt>:
    1140:	f3 0f 1e fa          	endbr64
    1144:	ff 25 4e 2e 00 00    	jmp    *0x2e4e(%rip)        # 3f98 <strlen@GLIBC_2.2.5>
    114a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001150 <__stack_chk_fail@plt>:
    1150:	f3 0f 1e fa          	endbr64
    1154:	ff 25 46 2e 00 00    	jmp    *0x2e46(%rip)        # 3fa0 <__stack_chk_fail@GLIBC_2.4>
    115a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001160 <printf@plt>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	ff 25 3e 2e 00 00    	jmp    *0x2e3e(%rip)        # 3fa8 <printf@GLIBC_2.2.5>
    116a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001170 <fgets@plt>:
    1170:	f3 0f 1e fa          	endbr64
    1174:	ff 25 36 2e 00 00    	jmp    *0x2e36(%rip)        # 3fb0 <fgets@GLIBC_2.2.5>
    117a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001180 <__isoc99_sscanf@plt>:
    1180:	f3 0f 1e fa          	endbr64
    1184:	ff 25 2e 2e 00 00    	jmp    *0x2e2e(%rip)        # 3fb8 <__isoc99_sscanf@GLIBC_2.7>
    118a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000001190 <fopen@plt>:
    1190:	f3 0f 1e fa          	endbr64
    1194:	ff 25 26 2e 00 00    	jmp    *0x2e26(%rip)        # 3fc0 <fopen@GLIBC_2.2.5>
    119a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000000011a0 <exit@plt>:
    11a0:	f3 0f 1e fa          	endbr64
    11a4:	ff 25 1e 2e 00 00    	jmp    *0x2e1e(%rip)        # 3fc8 <exit@GLIBC_2.2.5>
    11aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000000011b0 <__ctype_b_loc@plt>:
    11b0:	f3 0f 1e fa          	endbr64
    11b4:	ff 25 16 2e 00 00    	jmp    *0x2e16(%rip)        # 3fd0 <__ctype_b_loc@GLIBC_2.3>
    11ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

Disassembly of section .text:

00000000000011c0 <_start>:
    11c0:	f3 0f 1e fa          	endbr64
    11c4:	31 ed                	xor    %ebp,%ebp
    11c6:	49 89 d1             	mov    %rdx,%r9
    11c9:	5e                   	pop    %rsi
    11ca:	48 89 e2             	mov    %rsp,%rdx
    11cd:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
    11d1:	50                   	push   %rax
    11d2:	54                   	push   %rsp
    11d3:	45 31 c0             	xor    %r8d,%r8d
    11d6:	31 c9                	xor    %ecx,%ecx
    11d8:	48 8d 3d c1 01 00 00 	lea    0x1c1(%rip),%rdi        # 13a0 <main>
    11df:	ff 15 f3 2d 00 00    	call   *0x2df3(%rip)        # 3fd8 <__libc_start_main@GLIBC_2.34>
    11e5:	f4                   	hlt
    11e6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
    11ed:	00 00 00 

00000000000011f0 <deregister_tm_clones>:
    11f0:	48 8d 3d 71 32 00 00 	lea    0x3271(%rip),%rdi        # 4468 <__TMC_END__>
    11f7:	48 8d 05 6a 32 00 00 	lea    0x326a(%rip),%rax        # 4468 <__TMC_END__>
    11fe:	48 39 f8             	cmp    %rdi,%rax
    1201:	74 15                	je     1218 <deregister_tm_clones+0x28>
    1203:	48 8b 05 d6 2d 00 00 	mov    0x2dd6(%rip),%rax        # 3fe0 <_ITM_deregisterTMCloneTable>
    120a:	48 85 c0             	test   %rax,%rax
    120d:	74 09                	je     1218 <deregister_tm_clones+0x28>
    120f:	ff e0                	jmp    *%rax
    1211:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
    1218:	c3                   	ret
    1219:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000001220 <register_tm_clones>:
    1220:	48 8d 3d 41 32 00 00 	lea    0x3241(%rip),%rdi        # 4468 <__TMC_END__>
    1227:	48 8d 35 3a 32 00 00 	lea    0x323a(%rip),%rsi        # 4468 <__TMC_END__>
    122e:	48 29 fe             	sub    %rdi,%rsi
    1231:	48 89 f0             	mov    %rsi,%rax
    1234:	48 c1 ee 3f          	shr    $0x3f,%rsi
    1238:	48 c1 f8 03          	sar    $0x3,%rax
    123c:	48 01 c6             	add    %rax,%rsi
    123f:	48 d1 fe             	sar    $1,%rsi
    1242:	74 14                	je     1258 <register_tm_clones+0x38>
    1244:	48 8b 05 a5 2d 00 00 	mov    0x2da5(%rip),%rax        # 3ff0 <_ITM_registerTMCloneTable>
    124b:	48 85 c0             	test   %rax,%rax
    124e:	74 08                	je     1258 <register_tm_clones+0x38>
    1250:	ff e0                	jmp    *%rax
    1252:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
    1258:	c3                   	ret
    1259:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000001260 <__do_global_dtors_aux>:
    1260:	f3 0f 1e fa          	endbr64
    1264:	80 3d 1d 32 00 00 00 	cmpb   $0x0,0x321d(%rip)        # 4488 <completed.0>
    126b:	75 2b                	jne    1298 <__do_global_dtors_aux+0x38>
    126d:	55                   	push   %rbp
    126e:	48 83 3d 82 2d 00 00 	cmpq   $0x0,0x2d82(%rip)        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    1275:	00 
    1276:	48 89 e5             	mov    %rsp,%rbp
    1279:	74 0c                	je     1287 <__do_global_dtors_aux+0x27>
    127b:	48 8b 3d 86 2d 00 00 	mov    0x2d86(%rip),%rdi        # 4008 <__dso_handle>
    1282:	e8 69 fe ff ff       	call   10f0 <__cxa_finalize@plt>
    1287:	e8 64 ff ff ff       	call   11f0 <deregister_tm_clones>
    128c:	c6 05 f5 31 00 00 01 	movb   $0x1,0x31f5(%rip)        # 4488 <completed.0>
    1293:	5d                   	pop    %rbp
    1294:	c3                   	ret
    1295:	0f 1f 00             	nopl   (%rax)
    1298:	c3                   	ret
    1299:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

00000000000012a0 <frame_dummy>:
    12a0:	f3 0f 1e fa          	endbr64
    12a4:	e9 77 ff ff ff       	jmp    1220 <register_tm_clones>

00000000000012a9 <initialize_bomb>:
    12a9:	f3 0f 1e fa          	endbr64
    12ad:	55                   	push   %rbp
    12ae:	48 89 e5             	mov    %rsp,%rbp
    12b1:	48 83 ec 30          	sub    $0x30,%rsp
    12b5:	48 89 7d d8          	mov    %rdi,-0x28(%rbp)
    12b9:	c7 45 e4 01 00 00 00 	movl   $0x1,-0x1c(%rbp)
    12c0:	c7 45 e8 02 00 00 00 	movl   $0x2,-0x18(%rbp)
    12c7:	c7 45 ec 03 00 00 00 	movl   $0x3,-0x14(%rbp)
    12ce:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%rbp)
    12d5:	c7 45 f4 05 00 00 00 	movl   $0x5,-0xc(%rbp)
    12dc:	c7 45 f8 06 00 00 00 	movl   $0x6,-0x8(%rbp)
    12e3:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    12e7:	48 89 c7             	mov    %rax,%rdi
    12ea:	e8 51 fe ff ff       	call   1140 <strlen@plt>
    12ef:	89 45 fc             	mov    %eax,-0x4(%rbp)
    12f2:	83 7d fc 0a          	cmpl   $0xa,-0x4(%rbp)
    12f6:	74 19                	je     1311 <initialize_bomb+0x68>
    12f8:	48 8d 05 09 0d 00 00 	lea    0xd09(%rip),%rax        # 2008 <_IO_stdin_used+0x8>
    12ff:	48 89 c7             	mov    %rax,%rdi
    1302:	e8 29 fe ff ff       	call   1130 <puts@plt>
    1307:	bf 00 00 00 00       	mov    $0x0,%edi
    130c:	e8 8f fe ff ff       	call   11a0 <exit@plt>
    1311:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    1315:	48 8d 15 7c 31 00 00 	lea    0x317c(%rip),%rdx        # 4498 <studentid>
    131c:	48 89 c6             	mov    %rax,%rsi
    131f:	48 89 d7             	mov    %rdx,%rdi
    1322:	e8 e9 fd ff ff       	call   1110 <strcpy@plt>
    1327:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    132b:	48 8d 15 10 0d 00 00 	lea    0xd10(%rip),%rdx        # 2042 <_IO_stdin_used+0x42>
    1332:	48 89 c6             	mov    %rax,%rsi
    1335:	48 89 d7             	mov    %rdx,%rdi
    1338:	b8 00 00 00 00       	mov    $0x0,%eax
    133d:	e8 1e fe ff ff       	call   1160 <printf@plt>
    1342:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1345:	48 98                	cltq
    1347:	48 8d 50 ff          	lea    -0x1(%rax),%rdx
    134b:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    134f:	48 01 d0             	add    %rdx,%rax
    1352:	0f b6 00             	movzbl (%rax),%eax
    1355:	3c 38                	cmp    $0x38,%al
    1357:	75 0e                	jne    1367 <initialize_bomb+0xbe>
    1359:	8b 45 f8             	mov    -0x8(%rbp),%eax
    135c:	c1 e0 02             	shl    $0x2,%eax
    135f:	83 c0 0a             	add    $0xa,%eax
    1362:	89 45 e4             	mov    %eax,-0x1c(%rbp)
    1365:	eb 37                	jmp    139e <initialize_bomb+0xf5>
    1367:	48 8d 05 e2 0c 00 00 	lea    0xce2(%rip),%rax        # 2050 <_IO_stdin_used+0x50>
    136e:	48 89 c7             	mov    %rax,%rdi
    1371:	e8 ba fd ff ff       	call   1130 <puts@plt>
    1376:	48 8d 05 0b 0d 00 00 	lea    0xd0b(%rip),%rax        # 2088 <_IO_stdin_used+0x88>
    137d:	48 89 c7             	mov    %rax,%rdi
    1380:	e8 ab fd ff ff       	call   1130 <puts@plt>
    1385:	48 8d 05 34 0d 00 00 	lea    0xd34(%rip),%rax        # 20c0 <_IO_stdin_used+0xc0>
    138c:	48 89 c7             	mov    %rax,%rdi
    138f:	e8 9c fd ff ff       	call   1130 <puts@plt>
    1394:	bf 00 00 00 00       	mov    $0x0,%edi
    1399:	e8 02 fe ff ff       	call   11a0 <exit@plt>
    139e:	c9                   	leave
    139f:	c3                   	ret

00000000000013a0 <main>:
    13a0:	f3 0f 1e fa          	endbr64
    13a4:	55                   	push   %rbp
    13a5:	48 89 e5             	mov    %rsp,%rbp
    13a8:	48 83 ec 20          	sub    $0x20,%rsp
    13ac:	89 7d ec             	mov    %edi,-0x14(%rbp)
    13af:	48 89 75 e0          	mov    %rsi,-0x20(%rbp)
    13b3:	83 7d ec 01          	cmpl   $0x1,-0x14(%rbp)
    13b7:	75 13                	jne    13cc <main+0x2c>
    13b9:	48 8b 05 c0 30 00 00 	mov    0x30c0(%rip),%rax        # 4480 <stdin@GLIBC_2.2.5>
    13c0:	48 89 05 c9 30 00 00 	mov    %rax,0x30c9(%rip)        # 4490 <infile>
    13c7:	e9 91 00 00 00       	jmp    145d <main+0xbd>
    13cc:	83 7d ec 02          	cmpl   $0x2,-0x14(%rbp)
    13d0:	75 63                	jne    1435 <main+0x95>
    13d2:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    13d6:	48 83 c0 08          	add    $0x8,%rax
    13da:	48 8b 00             	mov    (%rax),%rax
    13dd:	48 8d 15 02 0d 00 00 	lea    0xd02(%rip),%rdx        # 20e6 <_IO_stdin_used+0xe6>
    13e4:	48 89 d6             	mov    %rdx,%rsi
    13e7:	48 89 c7             	mov    %rax,%rdi
    13ea:	e8 a1 fd ff ff       	call   1190 <fopen@plt>
    13ef:	48 89 05 9a 30 00 00 	mov    %rax,0x309a(%rip)        # 4490 <infile>
    13f6:	48 8b 05 93 30 00 00 	mov    0x3093(%rip),%rax        # 4490 <infile>
    13fd:	48 85 c0             	test   %rax,%rax
    1400:	75 5b                	jne    145d <main+0xbd>
    1402:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    1406:	48 83 c0 08          	add    $0x8,%rax
    140a:	48 8b 10             	mov    (%rax),%rdx
    140d:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    1411:	48 8b 00             	mov    (%rax),%rax
    1414:	48 8d 0d cd 0c 00 00 	lea    0xccd(%rip),%rcx        # 20e8 <_IO_stdin_used+0xe8>
    141b:	48 89 c6             	mov    %rax,%rsi
    141e:	48 89 cf             	mov    %rcx,%rdi
    1421:	b8 00 00 00 00       	mov    $0x0,%eax
    1426:	e8 35 fd ff ff       	call   1160 <printf@plt>
    142b:	bf 08 00 00 00       	mov    $0x8,%edi
    1430:	e8 6b fd ff ff       	call   11a0 <exit@plt>
    1435:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    1439:	48 8b 00             	mov    (%rax),%rax
    143c:	48 8d 15 c2 0c 00 00 	lea    0xcc2(%rip),%rdx        # 2105 <_IO_stdin_used+0x105>
    1443:	48 89 c6             	mov    %rax,%rsi
    1446:	48 89 d7             	mov    %rdx,%rdi
    1449:	b8 00 00 00 00       	mov    $0x0,%eax
    144e:	e8 0d fd ff ff       	call   1160 <printf@plt>
    1453:	bf 08 00 00 00       	mov    $0x8,%edi
    1458:	e8 43 fd ff ff       	call   11a0 <exit@plt>
    145d:	48 8d 05 bb 0c 00 00 	lea    0xcbb(%rip),%rax        # 211f <_IO_stdin_used+0x11f>
    1464:	48 89 c7             	mov    %rax,%rdi
    1467:	e8 c4 fc ff ff       	call   1130 <puts@plt>
    146c:	e8 99 03 00 00       	call   180a <read_line>
    1471:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
    1475:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
    1479:	48 89 c7             	mov    %rax,%rdi
    147c:	e8 28 fe ff ff       	call   12a9 <initialize_bomb>
    1481:	48 8d 05 b0 0c 00 00 	lea    0xcb0(%rip),%rax        # 2138 <_IO_stdin_used+0x138>
    1488:	48 89 c7             	mov    %rax,%rdi
    148b:	e8 a0 fc ff ff       	call   1130 <puts@plt>
    1490:	48 8d 05 c1 0c 00 00 	lea    0xcc1(%rip),%rax        # 2158 <_IO_stdin_used+0x158>
    1497:	48 89 c7             	mov    %rax,%rdi
    149a:	e8 91 fc ff ff       	call   1130 <puts@plt>
    149f:	e8 66 03 00 00       	call   180a <read_line>
    14a4:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    14a8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    14ac:	48 89 c7             	mov    %rax,%rdi
    14af:	e8 00 05 00 00       	call   19b4 <phase_1>
    14b4:	48 8d 05 d4 0c 00 00 	lea    0xcd4(%rip),%rax        # 218f <_IO_stdin_used+0x18f>
    14bb:	48 89 c7             	mov    %rax,%rdi
    14be:	e8 6d fc ff ff       	call   1130 <puts@plt>
    14c3:	48 8d 05 d6 0c 00 00 	lea    0xcd6(%rip),%rax        # 21a0 <_IO_stdin_used+0x1a0>
    14ca:	48 89 c7             	mov    %rax,%rdi
    14cd:	e8 5e fc ff ff       	call   1130 <puts@plt>
    14d2:	e8 33 03 00 00       	call   180a <read_line>
    14d7:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    14db:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    14df:	48 89 c7             	mov    %rax,%rdi
    14e2:	e8 31 05 00 00       	call   1a18 <phase_2>
    14e7:	48 8d 05 ee 0c 00 00 	lea    0xcee(%rip),%rax        # 21dc <_IO_stdin_used+0x1dc>
    14ee:	48 89 c7             	mov    %rax,%rdi
    14f1:	e8 3a fc ff ff       	call   1130 <puts@plt>
    14f6:	48 8d 05 f0 0c 00 00 	lea    0xcf0(%rip),%rax        # 21ed <_IO_stdin_used+0x1ed>
    14fd:	48 89 c7             	mov    %rax,%rdi
    1500:	e8 2b fc ff ff       	call   1130 <puts@plt>
    1505:	e8 00 03 00 00       	call   180a <read_line>
    150a:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    150e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1512:	48 89 c7             	mov    %rax,%rdi
    1515:	e8 c4 05 00 00       	call   1ade <phase_3>
    151a:	48 8d 05 ea 0c 00 00 	lea    0xcea(%rip),%rax        # 220b <_IO_stdin_used+0x20b>
    1521:	48 89 c7             	mov    %rax,%rdi
    1524:	e8 07 fc ff ff       	call   1130 <puts@plt>
    1529:	48 8d 05 f0 0c 00 00 	lea    0xcf0(%rip),%rax        # 2220 <_IO_stdin_used+0x220>
    1530:	48 89 c7             	mov    %rax,%rdi
    1533:	e8 f8 fb ff ff       	call   1130 <puts@plt>
    1538:	48 8d 05 39 0d 00 00 	lea    0xd39(%rip),%rax        # 2278 <_IO_stdin_used+0x278>
    153f:	48 89 c7             	mov    %rax,%rdi
    1542:	e8 e9 fb ff ff       	call   1130 <puts@plt>
    1547:	e8 be 02 00 00       	call   180a <read_line>
    154c:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    1550:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1554:	48 89 c7             	mov    %rax,%rdi
    1557:	e8 1e 07 00 00       	call   1c7a <phase_4>
    155c:	48 8d 05 40 0d 00 00 	lea    0xd40(%rip),%rax        # 22a3 <_IO_stdin_used+0x2a3>
    1563:	48 89 c7             	mov    %rax,%rdi
    1566:	e8 c5 fb ff ff       	call   1130 <puts@plt>
    156b:	48 8d 05 42 0d 00 00 	lea    0xd42(%rip),%rax        # 22b4 <_IO_stdin_used+0x2b4>
    1572:	48 89 c7             	mov    %rax,%rdi
    1575:	e8 b6 fb ff ff       	call   1130 <puts@plt>
    157a:	e8 8b 02 00 00       	call   180a <read_line>
    157f:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    1583:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1587:	48 89 c7             	mov    %rax,%rdi
    158a:	e8 91 07 00 00       	call   1d20 <phase_5>
    158f:	48 8d 05 3a 0d 00 00 	lea    0xd3a(%rip),%rax        # 22d0 <_IO_stdin_used+0x2d0>
    1596:	48 89 c7             	mov    %rax,%rdi
    1599:	e8 92 fb ff ff       	call   1130 <puts@plt>
    159e:	48 8d 05 3c 0d 00 00 	lea    0xd3c(%rip),%rax        # 22e1 <_IO_stdin_used+0x2e1>
    15a5:	48 89 c7             	mov    %rax,%rdi
    15a8:	e8 83 fb ff ff       	call   1130 <puts@plt>
    15ad:	e8 58 02 00 00       	call   180a <read_line>
    15b2:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    15b6:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    15ba:	48 89 c7             	mov    %rax,%rdi
    15bd:	e8 10 08 00 00       	call   1dd2 <phase_6>
    15c2:	48 8d 05 36 0d 00 00 	lea    0xd36(%rip),%rax        # 22ff <_IO_stdin_used+0x2ff>
    15c9:	48 89 c7             	mov    %rax,%rdi
    15cc:	e8 5f fb ff ff       	call   1130 <puts@plt>
    15d1:	48 8d 05 38 0d 00 00 	lea    0xd38(%rip),%rax        # 2310 <_IO_stdin_used+0x310>
    15d8:	48 89 c7             	mov    %rax,%rdi
    15db:	e8 50 fb ff ff       	call   1130 <puts@plt>
    15e0:	b8 00 00 00 00       	mov    $0x0,%eax
    15e5:	c9                   	leave
    15e6:	c3                   	ret

00000000000015e7 <invalid_phase>:
    15e7:	f3 0f 1e fa          	endbr64
    15eb:	55                   	push   %rbp
    15ec:	48 89 e5             	mov    %rsp,%rbp
    15ef:	48 83 ec 10          	sub    $0x10,%rsp
    15f3:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
    15f7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    15fb:	48 8d 15 3f 0d 00 00 	lea    0xd3f(%rip),%rdx        # 2341 <_IO_stdin_used+0x341>
    1602:	48 89 c6             	mov    %rax,%rsi
    1605:	48 89 d7             	mov    %rdx,%rdi
    1608:	b8 00 00 00 00       	mov    $0x0,%eax
    160d:	e8 4e fb ff ff       	call   1160 <printf@plt>
    1612:	bf 08 00 00 00       	mov    $0x8,%edi
    1617:	e8 84 fb ff ff       	call   11a0 <exit@plt>

000000000000161c <read_six_numbers>:
    161c:	f3 0f 1e fa          	endbr64
    1620:	55                   	push   %rbp
    1621:	48 89 e5             	mov    %rsp,%rbp
    1624:	48 83 ec 20          	sub    $0x20,%rsp
    1628:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
    162c:	48 89 75 e0          	mov    %rsi,-0x20(%rbp)
    1630:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    1634:	4c 8d 40 14          	lea    0x14(%rax),%r8
    1638:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    163c:	48 8d 78 10          	lea    0x10(%rax),%rdi
    1640:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    1644:	4c 8d 48 0c          	lea    0xc(%rax),%r9
    1648:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    164c:	4c 8d 50 08          	lea    0x8(%rax),%r10
    1650:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    1654:	48 8d 48 04          	lea    0x4(%rax),%rcx
    1658:	48 8b 55 e0          	mov    -0x20(%rbp),%rdx
    165c:	48 8d 35 ef 0c 00 00 	lea    0xcef(%rip),%rsi        # 2352 <_IO_stdin_used+0x352>
    1663:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
    1667:	41 50                	push   %r8
    1669:	57                   	push   %rdi
    166a:	4d 89 d0             	mov    %r10,%r8
    166d:	48 89 c7             	mov    %rax,%rdi
    1670:	b8 00 00 00 00       	mov    $0x0,%eax
    1675:	e8 a6 fa ff ff       	call   1120 <__isoc23_sscanf@plt>
    167a:	48 83 c4 10          	add    $0x10,%rsp
    167e:	89 45 fc             	mov    %eax,-0x4(%rbp)
    1681:	83 7d fc 05          	cmpl   $0x5,-0x4(%rbp)
    1685:	7f 05                	jg     168c <read_six_numbers+0x70>
    1687:	e8 07 03 00 00       	call   1993 <explode_bomb>
    168c:	90                   	nop
    168d:	c9                   	leave
    168e:	c3                   	ret

000000000000168f <string_length>:
    168f:	f3 0f 1e fa          	endbr64
    1693:	55                   	push   %rbp
    1694:	48 89 e5             	mov    %rsp,%rbp
    1697:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
    169b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
    169f:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    16a3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
    16aa:	eb 09                	jmp    16b5 <string_length+0x26>
    16ac:	48 83 45 f8 01       	addq   $0x1,-0x8(%rbp)
    16b1:	83 45 f4 01          	addl   $0x1,-0xc(%rbp)
    16b5:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    16b9:	0f b6 00             	movzbl (%rax),%eax
    16bc:	84 c0                	test   %al,%al
    16be:	75 ec                	jne    16ac <string_length+0x1d>
    16c0:	8b 45 f4             	mov    -0xc(%rbp),%eax
    16c3:	5d                   	pop    %rbp
    16c4:	c3                   	ret

00000000000016c5 <strings_not_equal>:
    16c5:	f3 0f 1e fa          	endbr64
    16c9:	55                   	push   %rbp
    16ca:	48 89 e5             	mov    %rsp,%rbp
    16cd:	53                   	push   %rbx
    16ce:	48 83 ec 20          	sub    $0x20,%rsp
    16d2:	48 89 7d e0          	mov    %rdi,-0x20(%rbp)
    16d6:	48 89 75 d8          	mov    %rsi,-0x28(%rbp)
    16da:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    16de:	48 89 c7             	mov    %rax,%rdi
    16e1:	e8 a9 ff ff ff       	call   168f <string_length>
    16e6:	89 c3                	mov    %eax,%ebx
    16e8:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    16ec:	48 89 c7             	mov    %rax,%rdi
    16ef:	e8 9b ff ff ff       	call   168f <string_length>
    16f4:	39 c3                	cmp    %eax,%ebx
    16f6:	74 07                	je     16ff <strings_not_equal+0x3a>
    16f8:	b8 01 00 00 00       	mov    $0x1,%eax
    16fd:	eb 45                	jmp    1744 <strings_not_equal+0x7f>
    16ff:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
    1703:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
    1707:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    170b:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
    170f:	eb 23                	jmp    1734 <strings_not_equal+0x6f>
    1711:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
    1715:	0f b6 10             	movzbl (%rax),%edx
    1718:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
    171c:	0f b6 00             	movzbl (%rax),%eax
    171f:	38 c2                	cmp    %al,%dl
    1721:	74 07                	je     172a <strings_not_equal+0x65>
    1723:	b8 01 00 00 00       	mov    $0x1,%eax
    1728:	eb 1a                	jmp    1744 <strings_not_equal+0x7f>
    172a:	48 83 45 e8 01       	addq   $0x1,-0x18(%rbp)
    172f:	48 83 45 f0 01       	addq   $0x1,-0x10(%rbp)
    1734:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
    1738:	0f b6 00             	movzbl (%rax),%eax
    173b:	84 c0                	test   %al,%al
    173d:	75 d2                	jne    1711 <strings_not_equal+0x4c>
    173f:	b8 00 00 00 00       	mov    $0x0,%eax
    1744:	48 8b 5d f8          	mov    -0x8(%rbp),%rbx
    1748:	c9                   	leave
    1749:	c3                   	ret

000000000000174a <blank_line>:
    174a:	f3 0f 1e fa          	endbr64
    174e:	55                   	push   %rbp
    174f:	48 89 e5             	mov    %rsp,%rbp
    1752:	48 83 ec 10          	sub    $0x10,%rsp
    1756:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
    175a:	eb 37                	jmp    1793 <blank_line+0x49>
    175c:	e8 4f fa ff ff       	call   11b0 <__ctype_b_loc@plt>
    1761:	48 8b 08             	mov    (%rax),%rcx
    1764:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1768:	48 8d 50 01          	lea    0x1(%rax),%rdx
    176c:	48 89 55 f8          	mov    %rdx,-0x8(%rbp)
    1770:	0f b6 00             	movzbl (%rax),%eax
    1773:	48 0f be c0          	movsbq %al,%rax
    1777:	48 01 c0             	add    %rax,%rax
    177a:	48 01 c8             	add    %rcx,%rax
    177d:	0f b7 00             	movzwl (%rax),%eax
    1780:	0f b7 c0             	movzwl %ax,%eax
    1783:	25 00 20 00 00       	and    $0x2000,%eax
    1788:	85 c0                	test   %eax,%eax
    178a:	75 07                	jne    1793 <blank_line+0x49>
    178c:	b8 00 00 00 00       	mov    $0x0,%eax
    1791:	eb 10                	jmp    17a3 <blank_line+0x59>
    1793:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1797:	0f b6 00             	movzbl (%rax),%eax
    179a:	84 c0                	test   %al,%al
    179c:	75 be                	jne    175c <blank_line+0x12>
    179e:	b8 01 00 00 00       	mov    $0x1,%eax
    17a3:	c9                   	leave
    17a4:	c3                   	ret

00000000000017a5 <skip>:
    17a5:	f3 0f 1e fa          	endbr64
    17a9:	55                   	push   %rbp
    17aa:	48 89 e5             	mov    %rsp,%rbp
    17ad:	48 83 ec 10          	sub    $0x10,%rsp
    17b1:	48 8b 0d d8 2c 00 00 	mov    0x2cd8(%rip),%rcx        # 4490 <infile>
    17b8:	8b 05 42 33 00 00    	mov    0x3342(%rip),%eax        # 4b00 <num_input_strings>
    17be:	48 63 d0             	movslq %eax,%rdx
    17c1:	48 89 d0             	mov    %rdx,%rax
    17c4:	48 c1 e0 02          	shl    $0x2,%rax
    17c8:	48 01 d0             	add    %rdx,%rax
    17cb:	48 c1 e0 04          	shl    $0x4,%rax
    17cf:	48 8d 15 ea 2c 00 00 	lea    0x2cea(%rip),%rdx        # 44c0 <input_strings>
    17d6:	48 01 d0             	add    %rdx,%rax
    17d9:	48 89 ca             	mov    %rcx,%rdx
    17dc:	be 50 00 00 00       	mov    $0x50,%esi
    17e1:	48 89 c7             	mov    %rax,%rdi
    17e4:	e8 87 f9 ff ff       	call   1170 <fgets@plt>
    17e9:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    17ed:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
    17f2:	74 10                	je     1804 <skip+0x5f>
    17f4:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    17f8:	48 89 c7             	mov    %rax,%rdi
    17fb:	e8 4a ff ff ff       	call   174a <blank_line>
    1800:	85 c0                	test   %eax,%eax
    1802:	75 ad                	jne    17b1 <skip+0xc>
    1804:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1808:	c9                   	leave
    1809:	c3                   	ret

000000000000180a <read_line>:
    180a:	f3 0f 1e fa          	endbr64
    180e:	55                   	push   %rbp
    180f:	48 89 e5             	mov    %rsp,%rbp
    1812:	48 83 ec 10          	sub    $0x10,%rsp
    1816:	e8 8a ff ff ff       	call   17a5 <skip>
    181b:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    181f:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
    1824:	0f 85 81 00 00 00    	jne    18ab <read_line+0xa1>
    182a:	48 8b 15 5f 2c 00 00 	mov    0x2c5f(%rip),%rdx        # 4490 <infile>
    1831:	48 8b 05 48 2c 00 00 	mov    0x2c48(%rip),%rax        # 4480 <stdin@GLIBC_2.2.5>
    1838:	48 39 c2             	cmp    %rax,%rdx
    183b:	75 19                	jne    1856 <read_line+0x4c>
    183d:	48 8d 05 20 0b 00 00 	lea    0xb20(%rip),%rax        # 2364 <_IO_stdin_used+0x364>
    1844:	48 89 c7             	mov    %rax,%rdi
    1847:	e8 e4 f8 ff ff       	call   1130 <puts@plt>
    184c:	bf 08 00 00 00       	mov    $0x8,%edi
    1851:	e8 4a f9 ff ff       	call   11a0 <exit@plt>
    1856:	48 8d 05 25 0b 00 00 	lea    0xb25(%rip),%rax        # 2382 <_IO_stdin_used+0x382>
    185d:	48 89 c7             	mov    %rax,%rdi
    1860:	e8 9b f8 ff ff       	call   1100 <getenv@plt>
    1865:	48 85 c0             	test   %rax,%rax
    1868:	74 0a                	je     1874 <read_line+0x6a>
    186a:	bf 00 00 00 00       	mov    $0x0,%edi
    186f:	e8 2c f9 ff ff       	call   11a0 <exit@plt>
    1874:	48 8b 05 05 2c 00 00 	mov    0x2c05(%rip),%rax        # 4480 <stdin@GLIBC_2.2.5>
    187b:	48 89 05 0e 2c 00 00 	mov    %rax,0x2c0e(%rip)        # 4490 <infile>
    1882:	e8 1e ff ff ff       	call   17a5 <skip>
    1887:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    188b:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
    1890:	75 19                	jne    18ab <read_line+0xa1>
    1892:	48 8d 05 cb 0a 00 00 	lea    0xacb(%rip),%rax        # 2364 <_IO_stdin_used+0x364>
    1899:	48 89 c7             	mov    %rax,%rdi
    189c:	e8 8f f8 ff ff       	call   1130 <puts@plt>
    18a1:	bf 00 00 00 00       	mov    $0x0,%edi
    18a6:	e8 f5 f8 ff ff       	call   11a0 <exit@plt>
    18ab:	8b 05 4f 32 00 00    	mov    0x324f(%rip),%eax        # 4b00 <num_input_strings>
    18b1:	48 63 d0             	movslq %eax,%rdx
    18b4:	48 89 d0             	mov    %rdx,%rax
    18b7:	48 c1 e0 02          	shl    $0x2,%rax
    18bb:	48 01 d0             	add    %rdx,%rax
    18be:	48 c1 e0 04          	shl    $0x4,%rax
    18c2:	48 8d 15 f7 2b 00 00 	lea    0x2bf7(%rip),%rdx        # 44c0 <input_strings>
    18c9:	48 01 d0             	add    %rdx,%rax
    18cc:	48 89 c7             	mov    %rax,%rdi
    18cf:	e8 6c f8 ff ff       	call   1140 <strlen@plt>
    18d4:	89 45 f4             	mov    %eax,-0xc(%rbp)
    18d7:	83 7d f4 4e          	cmpl   $0x4e,-0xc(%rbp)
    18db:	7e 59                	jle    1936 <read_line+0x12c>
    18dd:	48 8d 05 a9 0a 00 00 	lea    0xaa9(%rip),%rax        # 238d <_IO_stdin_used+0x38d>
    18e4:	48 89 c7             	mov    %rax,%rdi
    18e7:	e8 44 f8 ff ff       	call   1130 <puts@plt>
    18ec:	8b 05 0e 32 00 00    	mov    0x320e(%rip),%eax        # 4b00 <num_input_strings>
    18f2:	8d 50 01             	lea    0x1(%rax),%edx
    18f5:	89 15 05 32 00 00    	mov    %edx,0x3205(%rip)        # 4b00 <num_input_strings>
    18fb:	48 63 d0             	movslq %eax,%rdx
    18fe:	48 89 d0             	mov    %rdx,%rax
    1901:	48 c1 e0 02          	shl    $0x2,%rax
    1905:	48 01 d0             	add    %rdx,%rax
    1908:	48 c1 e0 04          	shl    $0x4,%rax
    190c:	48 8d 15 ad 2b 00 00 	lea    0x2bad(%rip),%rdx        # 44c0 <input_strings>
    1913:	48 01 d0             	add    %rdx,%rax
    1916:	48 be 2a 2a 2a 74 72 	movabs $0x636e7572742a2a2a,%rsi
    191d:	75 6e 63 
    1920:	48 bf 61 74 65 64 2a 	movabs $0x2a2a2a64657461,%rdi
    1927:	2a 2a 00 
    192a:	48 89 30             	mov    %rsi,(%rax)
    192d:	48 89 78 08          	mov    %rdi,0x8(%rax)
    1931:	e8 5d 00 00 00       	call   1993 <explode_bomb>
    1936:	8b 05 c4 31 00 00    	mov    0x31c4(%rip),%eax        # 4b00 <num_input_strings>
    193c:	8b 55 f4             	mov    -0xc(%rbp),%edx
    193f:	83 ea 01             	sub    $0x1,%edx
    1942:	48 63 ca             	movslq %edx,%rcx
    1945:	48 63 d0             	movslq %eax,%rdx
    1948:	48 89 d0             	mov    %rdx,%rax
    194b:	48 c1 e0 02          	shl    $0x2,%rax
    194f:	48 01 d0             	add    %rdx,%rax
    1952:	48 c1 e0 04          	shl    $0x4,%rax
    1956:	48 8d 14 08          	lea    (%rax,%rcx,1),%rdx
    195a:	48 8d 05 5f 2b 00 00 	lea    0x2b5f(%rip),%rax        # 44c0 <input_strings>
    1961:	48 01 d0             	add    %rdx,%rax
    1964:	c6 00 00             	movb   $0x0,(%rax)
    1967:	8b 05 93 31 00 00    	mov    0x3193(%rip),%eax        # 4b00 <num_input_strings>
    196d:	8d 50 01             	lea    0x1(%rax),%edx
    1970:	89 15 8a 31 00 00    	mov    %edx,0x318a(%rip)        # 4b00 <num_input_strings>
    1976:	48 63 d0             	movslq %eax,%rdx
    1979:	48 89 d0             	mov    %rdx,%rax
    197c:	48 c1 e0 02          	shl    $0x2,%rax
    1980:	48 01 d0             	add    %rdx,%rax
    1983:	48 c1 e0 04          	shl    $0x4,%rax
    1987:	48 8d 15 32 2b 00 00 	lea    0x2b32(%rip),%rdx        # 44c0 <input_strings>
    198e:	48 01 d0             	add    %rdx,%rax
    1991:	c9                   	leave
    1992:	c3                   	ret

0000000000001993 <explode_bomb>:
    1993:	f3 0f 1e fa          	endbr64
    1997:	55                   	push   %rbp
    1998:	48 89 e5             	mov    %rsp,%rbp
    199b:	48 8d 05 06 0a 00 00 	lea    0xa06(%rip),%rax        # 23a8 <_IO_stdin_used+0x3a8>
    19a2:	48 89 c7             	mov    %rax,%rdi
    19a5:	e8 86 f7 ff ff       	call   1130 <puts@plt>
    19aa:	bf 08 00 00 00       	mov    $0x8,%edi
    19af:	e8 ec f7 ff ff       	call   11a0 <exit@plt>

00000000000019b4 <phase_1>:
    19b4:	f3 0f 1e fa          	endbr64
    19b8:	55                   	push   %rbp
    19b9:	48 89 e5             	mov    %rsp,%rbp
    19bc:	48 83 ec 20          	sub    $0x20,%rsp
    19c0:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
    19c4:	0f b6 05 d6 2a 00 00 	movzbl 0x2ad6(%rip),%eax        # 44a1 <studentid+0x9>
    19cb:	83 e8 30             	sub    $0x30,%eax
    19ce:	88 45 fb             	mov    %al,-0x5(%rbp)
    19d1:	0f be 45 fb          	movsbl -0x5(%rbp),%eax
    19d5:	89 45 fc             	mov    %eax,-0x4(%rbp)
    19d8:	8b 55 fc             	mov    -0x4(%rbp),%edx
    19db:	48 89 d0             	mov    %rdx,%rax
    19de:	48 c1 e0 02          	shl    $0x2,%rax
    19e2:	48 01 d0             	add    %rdx,%rax
    19e5:	48 8d 14 85 00 00 00 	lea    0x0(,%rax,4),%rdx
    19ec:	00 
    19ed:	48 01 d0             	add    %rdx,%rax
    19f0:	48 01 c0             	add    %rax,%rax
    19f3:	48 8d 15 26 26 00 00 	lea    0x2626(%rip),%rdx        # 4020 <special>
    19fa:	48 01 c2             	add    %rax,%rdx
    19fd:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
    1a01:	48 89 d6             	mov    %rdx,%rsi
    1a04:	48 89 c7             	mov    %rax,%rdi
    1a07:	e8 b9 fc ff ff       	call   16c5 <strings_not_equal>
    1a0c:	85 c0                	test   %eax,%eax
    1a0e:	74 05                	je     1a15 <phase_1+0x61>
    1a10:	e8 7e ff ff ff       	call   1993 <explode_bomb>
    1a15:	90                   	nop
    1a16:	c9                   	leave
    1a17:	c3                   	ret

0000000000001a18 <phase_2>:
    1a18:	f3 0f 1e fa          	endbr64
    1a1c:	55                   	push   %rbp
    1a1d:	48 89 e5             	mov    %rsp,%rbp
    1a20:	48 83 ec 40          	sub    $0x40,%rsp
    1a24:	48 89 7d c8          	mov    %rdi,-0x38(%rbp)
    1a28:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
    1a2f:	00 00 
    1a31:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    1a35:	31 c0                	xor    %eax,%eax
    1a37:	48 8d 55 e0          	lea    -0x20(%rbp),%rdx
    1a3b:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
    1a3f:	48 89 d6             	mov    %rdx,%rsi
    1a42:	48 89 c7             	mov    %rax,%rdi
    1a45:	e8 d2 fb ff ff       	call   161c <read_six_numbers>
    1a4a:	8b 45 e0             	mov    -0x20(%rbp),%eax
    1a4d:	85 c0                	test   %eax,%eax
    1a4f:	79 05                	jns    1a56 <phase_2+0x3e>
    1a51:	e8 3d ff ff ff       	call   1993 <explode_bomb>
    1a56:	8b 45 e0             	mov    -0x20(%rbp),%eax
    1a59:	0f b6 15 41 2a 00 00 	movzbl 0x2a41(%rip),%edx        # 44a1 <studentid+0x9>
    1a60:	0f be d2             	movsbl %dl,%edx
    1a63:	83 ea 30             	sub    $0x30,%edx
    1a66:	39 d0                	cmp    %edx,%eax
    1a68:	74 05                	je     1a6f <phase_2+0x57>
    1a6a:	e8 24 ff ff ff       	call   1993 <explode_bomb>
    1a6f:	8b 45 e4             	mov    -0x1c(%rbp),%eax
    1a72:	0f b6 15 27 2a 00 00 	movzbl 0x2a27(%rip),%edx        # 44a0 <studentid+0x8>
    1a79:	0f be d2             	movsbl %dl,%edx
    1a7c:	83 ea 30             	sub    $0x30,%edx
    1a7f:	39 d0                	cmp    %edx,%eax
    1a81:	74 05                	je     1a88 <phase_2+0x70>
    1a83:	e8 0b ff ff ff       	call   1993 <explode_bomb>
    1a88:	c7 45 dc 02 00 00 00 	movl   $0x2,-0x24(%rbp)
    1a8f:	eb 30                	jmp    1ac1 <phase_2+0xa9>
    1a91:	8b 45 dc             	mov    -0x24(%rbp),%eax
    1a94:	48 98                	cltq
    1a96:	8b 54 85 e0          	mov    -0x20(%rbp,%rax,4),%edx
    1a9a:	8b 45 dc             	mov    -0x24(%rbp),%eax
    1a9d:	83 e8 01             	sub    $0x1,%eax
    1aa0:	48 98                	cltq
    1aa2:	8b 4c 85 e0          	mov    -0x20(%rbp,%rax,4),%ecx
    1aa6:	8b 45 dc             	mov    -0x24(%rbp),%eax
    1aa9:	83 e8 02             	sub    $0x2,%eax
    1aac:	48 98                	cltq
    1aae:	8b 44 85 e0          	mov    -0x20(%rbp,%rax,4),%eax
    1ab2:	01 c8                	add    %ecx,%eax
    1ab4:	39 c2                	cmp    %eax,%edx
    1ab6:	74 05                	je     1abd <phase_2+0xa5>
    1ab8:	e8 d6 fe ff ff       	call   1993 <explode_bomb>
    1abd:	83 45 dc 01          	addl   $0x1,-0x24(%rbp)
    1ac1:	83 7d dc 05          	cmpl   $0x5,-0x24(%rbp)
    1ac5:	7e ca                	jle    1a91 <phase_2+0x79>
    1ac7:	90                   	nop
    1ac8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1acc:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
    1ad3:	00 00 
    1ad5:	74 05                	je     1adc <phase_2+0xc4>
    1ad7:	e8 74 f6 ff ff       	call   1150 <__stack_chk_fail@plt>
    1adc:	c9                   	leave
    1add:	c3                   	ret

0000000000001ade <phase_3>:
    1ade:	f3 0f 1e fa          	endbr64
    1ae2:	55                   	push   %rbp
    1ae3:	48 89 e5             	mov    %rsp,%rbp
    1ae6:	48 83 ec 30          	sub    $0x30,%rsp
    1aea:	48 89 7d d8          	mov    %rdi,-0x28(%rbp)
    1aee:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
    1af5:	00 00 
    1af7:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    1afb:	31 c0                	xor    %eax,%eax
    1afd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%rbp)
    1b04:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
    1b0b:	48 8d 4d ec          	lea    -0x14(%rbp),%rcx
    1b0f:	48 8d 55 e8          	lea    -0x18(%rbp),%rdx
    1b13:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    1b17:	48 8d 35 a2 08 00 00 	lea    0x8a2(%rip),%rsi        # 23c0 <_IO_stdin_used+0x3c0>
    1b1e:	48 89 c7             	mov    %rax,%rdi
    1b21:	b8 00 00 00 00       	mov    $0x0,%eax
    1b26:	e8 55 f6 ff ff       	call   1180 <__isoc99_sscanf@plt>
    1b2b:	89 45 f4             	mov    %eax,-0xc(%rbp)
    1b2e:	83 7d f4 01          	cmpl   $0x1,-0xc(%rbp)
    1b32:	7f 05                	jg     1b39 <phase_3+0x5b>
    1b34:	e8 5a fe ff ff       	call   1993 <explode_bomb>
    1b39:	0f b6 05 5f 29 00 00 	movzbl 0x295f(%rip),%eax        # 449f <studentid+0x7>
    1b40:	0f be c0             	movsbl %al,%eax
    1b43:	8d 50 d0             	lea    -0x30(%rax),%edx
    1b46:	8b 45 e8             	mov    -0x18(%rbp),%eax
    1b49:	39 c2                	cmp    %eax,%edx
    1b4b:	74 05                	je     1b52 <phase_3+0x74>
    1b4d:	e8 41 fe ff ff       	call   1993 <explode_bomb>
    1b52:	8b 45 e8             	mov    -0x18(%rbp),%eax
    1b55:	83 f8 09             	cmp    $0x9,%eax
    1b58:	77 7d                	ja     1bd7 <phase_3+0xf9>
    1b5a:	89 c0                	mov    %eax,%eax
    1b5c:	48 8d 14 85 00 00 00 	lea    0x0(,%rax,4),%rdx
    1b63:	00 
    1b64:	48 8d 05 5d 08 00 00 	lea    0x85d(%rip),%rax        # 23c8 <_IO_stdin_used+0x3c8>
    1b6b:	8b 04 02             	mov    (%rdx,%rax,1),%eax
    1b6e:	48 98                	cltq
    1b70:	48 8d 15 51 08 00 00 	lea    0x851(%rip),%rdx        # 23c8 <_IO_stdin_used+0x3c8>
    1b77:	48 01 d0             	add    %rdx,%rax
    1b7a:	3e ff e0             	notrack jmp *%rax
    1b7d:	c7 45 f0 ea 07 00 00 	movl   $0x7ea,-0x10(%rbp)
    1b84:	eb 56                	jmp    1bdc <phase_3+0xfe>
    1b86:	c7 45 f0 0a 00 00 00 	movl   $0xa,-0x10(%rbp)
    1b8d:	eb 4d                	jmp    1bdc <phase_3+0xfe>
    1b8f:	c7 45 f0 09 00 00 00 	movl   $0x9,-0x10(%rbp)
    1b96:	eb 44                	jmp    1bdc <phase_3+0xfe>
    1b98:	c7 45 f0 8e 02 00 00 	movl   $0x28e,-0x10(%rbp)
    1b9f:	eb 3b                	jmp    1bdc <phase_3+0xfe>
    1ba1:	c7 45 f0 1c 01 00 00 	movl   $0x11c,-0x10(%rbp)
    1ba8:	eb 32                	jmp    1bdc <phase_3+0xfe>
    1baa:	c7 45 f0 7b 00 00 00 	movl   $0x7b,-0x10(%rbp)
    1bb1:	eb 29                	jmp    1bdc <phase_3+0xfe>
    1bb3:	c7 45 f0 c8 01 00 00 	movl   $0x1c8,-0x10(%rbp)
    1bba:	eb 20                	jmp    1bdc <phase_3+0xfe>
    1bbc:	c7 45 f0 15 03 00 00 	movl   $0x315,-0x10(%rbp)
    1bc3:	eb 17                	jmp    1bdc <phase_3+0xfe>
    1bc5:	c7 45 f0 64 00 00 00 	movl   $0x64,-0x10(%rbp)
    1bcc:	eb 0e                	jmp    1bdc <phase_3+0xfe>
    1bce:	c7 45 f0 63 00 00 00 	movl   $0x63,-0x10(%rbp)
    1bd5:	eb 05                	jmp    1bdc <phase_3+0xfe>
    1bd7:	e8 b7 fd ff ff       	call   1993 <explode_bomb>
    1bdc:	8b 45 ec             	mov    -0x14(%rbp),%eax
    1bdf:	39 45 f0             	cmp    %eax,-0x10(%rbp)
    1be2:	74 05                	je     1be9 <phase_3+0x10b>
    1be4:	e8 aa fd ff ff       	call   1993 <explode_bomb>
    1be9:	90                   	nop
    1bea:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1bee:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
    1bf5:	00 00 
    1bf7:	74 05                	je     1bfe <phase_3+0x120>
    1bf9:	e8 52 f5 ff ff       	call   1150 <__stack_chk_fail@plt>
    1bfe:	c9                   	leave
    1bff:	c3                   	ret

0000000000001c00 <func4>:
    1c00:	f3 0f 1e fa          	endbr64
    1c04:	55                   	push   %rbp
    1c05:	48 89 e5             	mov    %rsp,%rbp
    1c08:	48 83 ec 20          	sub    $0x20,%rsp
    1c0c:	89 7d ec             	mov    %edi,-0x14(%rbp)
    1c0f:	89 75 e8             	mov    %esi,-0x18(%rbp)
    1c12:	89 55 e4             	mov    %edx,-0x1c(%rbp)
    1c15:	8b 45 e4             	mov    -0x1c(%rbp),%eax
    1c18:	2b 45 e8             	sub    -0x18(%rbp),%eax
    1c1b:	89 c2                	mov    %eax,%edx
    1c1d:	c1 ea 1f             	shr    $0x1f,%edx
    1c20:	01 d0                	add    %edx,%eax
    1c22:	d1 f8                	sar    $1,%eax
    1c24:	89 c2                	mov    %eax,%edx
    1c26:	8b 45 e8             	mov    -0x18(%rbp),%eax
    1c29:	01 d0                	add    %edx,%eax
    1c2b:	89 45 fc             	mov    %eax,-0x4(%rbp)
    1c2e:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1c31:	3b 45 ec             	cmp    -0x14(%rbp),%eax
    1c34:	7e 19                	jle    1c4f <func4+0x4f>
    1c36:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1c39:	8d 50 ff             	lea    -0x1(%rax),%edx
    1c3c:	8b 4d e8             	mov    -0x18(%rbp),%ecx
    1c3f:	8b 45 ec             	mov    -0x14(%rbp),%eax
    1c42:	89 ce                	mov    %ecx,%esi
    1c44:	89 c7                	mov    %eax,%edi
    1c46:	e8 b5 ff ff ff       	call   1c00 <func4>
    1c4b:	01 c0                	add    %eax,%eax
    1c4d:	eb 29                	jmp    1c78 <func4+0x78>
    1c4f:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1c52:	3b 45 ec             	cmp    -0x14(%rbp),%eax
    1c55:	7d 1c                	jge    1c73 <func4+0x73>
    1c57:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1c5a:	8d 48 01             	lea    0x1(%rax),%ecx
    1c5d:	8b 55 e4             	mov    -0x1c(%rbp),%edx
    1c60:	8b 45 ec             	mov    -0x14(%rbp),%eax
    1c63:	89 ce                	mov    %ecx,%esi
    1c65:	89 c7                	mov    %eax,%edi
    1c67:	e8 94 ff ff ff       	call   1c00 <func4>
    1c6c:	01 c0                	add    %eax,%eax
    1c6e:	83 c0 01             	add    $0x1,%eax
    1c71:	eb 05                	jmp    1c78 <func4+0x78>
    1c73:	b8 00 00 00 00       	mov    $0x0,%eax
    1c78:	c9                   	leave
    1c79:	c3                   	ret

0000000000001c7a <phase_4>:
    1c7a:	f3 0f 1e fa          	endbr64
    1c7e:	55                   	push   %rbp
    1c7f:	48 89 e5             	mov    %rsp,%rbp
    1c82:	48 83 ec 30          	sub    $0x30,%rsp
    1c86:	48 89 7d d8          	mov    %rdi,-0x28(%rbp)
    1c8a:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
    1c91:	00 00 
    1c93:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    1c97:	31 c0                	xor    %eax,%eax
    1c99:	48 8d 4d e8          	lea    -0x18(%rbp),%rcx
    1c9d:	48 8d 55 e4          	lea    -0x1c(%rbp),%rdx
    1ca1:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    1ca5:	48 8d 35 14 07 00 00 	lea    0x714(%rip),%rsi        # 23c0 <_IO_stdin_used+0x3c0>
    1cac:	48 89 c7             	mov    %rax,%rdi
    1caf:	b8 00 00 00 00       	mov    $0x0,%eax
    1cb4:	e8 c7 f4 ff ff       	call   1180 <__isoc99_sscanf@plt>
    1cb9:	89 45 ec             	mov    %eax,-0x14(%rbp)
    1cbc:	83 7d ec 02          	cmpl   $0x2,-0x14(%rbp)
    1cc0:	75 0f                	jne    1cd1 <phase_4+0x57>
    1cc2:	8b 45 e4             	mov    -0x1c(%rbp),%eax
    1cc5:	85 c0                	test   %eax,%eax
    1cc7:	78 08                	js     1cd1 <phase_4+0x57>
    1cc9:	8b 45 e4             	mov    -0x1c(%rbp),%eax
    1ccc:	83 f8 0e             	cmp    $0xe,%eax
    1ccf:	7e 05                	jle    1cd6 <phase_4+0x5c>
    1cd1:	e8 bd fc ff ff       	call   1993 <explode_bomb>
    1cd6:	c7 45 f0 07 00 00 00 	movl   $0x7,-0x10(%rbp)
    1cdd:	8b 45 e4             	mov    -0x1c(%rbp),%eax
    1ce0:	ba 0e 00 00 00       	mov    $0xe,%edx
    1ce5:	be 00 00 00 00       	mov    $0x0,%esi
    1cea:	89 c7                	mov    %eax,%edi
    1cec:	e8 0f ff ff ff       	call   1c00 <func4>
    1cf1:	89 45 f4             	mov    %eax,-0xc(%rbp)
    1cf4:	8b 45 f4             	mov    -0xc(%rbp),%eax
    1cf7:	3b 45 f0             	cmp    -0x10(%rbp),%eax
    1cfa:	75 08                	jne    1d04 <phase_4+0x8a>
    1cfc:	8b 45 e8             	mov    -0x18(%rbp),%eax
    1cff:	39 45 f0             	cmp    %eax,-0x10(%rbp)
    1d02:	74 05                	je     1d09 <phase_4+0x8f>
    1d04:	e8 8a fc ff ff       	call   1993 <explode_bomb>
    1d09:	90                   	nop
    1d0a:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1d0e:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
    1d15:	00 00 
    1d17:	74 05                	je     1d1e <phase_4+0xa4>
    1d19:	e8 32 f4 ff ff       	call   1150 <__stack_chk_fail@plt>
    1d1e:	c9                   	leave
    1d1f:	c3                   	ret

0000000000001d20 <phase_5>:
    1d20:	f3 0f 1e fa          	endbr64
    1d24:	55                   	push   %rbp
    1d25:	48 89 e5             	mov    %rsp,%rbp
    1d28:	48 83 ec 30          	sub    $0x30,%rsp
    1d2c:	48 89 7d d8          	mov    %rdi,-0x28(%rbp)
    1d30:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
    1d37:	00 00 
    1d39:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    1d3d:	31 c0                	xor    %eax,%eax
    1d3f:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    1d43:	48 89 c7             	mov    %rax,%rdi
    1d46:	e8 44 f9 ff ff       	call   168f <string_length>
    1d4b:	89 45 ec             	mov    %eax,-0x14(%rbp)
    1d4e:	83 7d ec 06          	cmpl   $0x6,-0x14(%rbp)
    1d52:	74 05                	je     1d59 <phase_5+0x39>
    1d54:	e8 3a fc ff ff       	call   1993 <explode_bomb>
    1d59:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%rbp)
    1d60:	eb 30                	jmp    1d92 <phase_5+0x72>
    1d62:	8b 45 e8             	mov    -0x18(%rbp),%eax
    1d65:	48 63 d0             	movslq %eax,%rdx
    1d68:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
    1d6c:	48 01 d0             	add    %rdx,%rax
    1d6f:	0f b6 00             	movzbl (%rax),%eax
    1d72:	0f be c0             	movsbl %al,%eax
    1d75:	83 e0 0f             	and    $0xf,%eax
    1d78:	48 98                	cltq
    1d7a:	48 8d 15 af 25 00 00 	lea    0x25af(%rip),%rdx        # 4330 <array.0>
    1d81:	0f b6 14 10          	movzbl (%rax,%rdx,1),%edx
    1d85:	8b 45 e8             	mov    -0x18(%rbp),%eax
    1d88:	48 98                	cltq
    1d8a:	88 54 05 f1          	mov    %dl,-0xf(%rbp,%rax,1)
    1d8e:	83 45 e8 01          	addl   $0x1,-0x18(%rbp)
    1d92:	83 7d e8 05          	cmpl   $0x5,-0x18(%rbp)
    1d96:	7e ca                	jle    1d62 <phase_5+0x42>
    1d98:	c6 45 f7 00          	movb   $0x0,-0x9(%rbp)
    1d9c:	48 8d 45 f1          	lea    -0xf(%rbp),%rax
    1da0:	48 8d 15 49 06 00 00 	lea    0x649(%rip),%rdx        # 23f0 <_IO_stdin_used+0x3f0>
    1da7:	48 89 d6             	mov    %rdx,%rsi
    1daa:	48 89 c7             	mov    %rax,%rdi
    1dad:	e8 13 f9 ff ff       	call   16c5 <strings_not_equal>
    1db2:	85 c0                	test   %eax,%eax
    1db4:	74 05                	je     1dbb <phase_5+0x9b>
    1db6:	e8 d8 fb ff ff       	call   1993 <explode_bomb>
    1dbb:	90                   	nop
    1dbc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1dc0:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
    1dc7:	00 00 
    1dc9:	74 05                	je     1dd0 <phase_5+0xb0>
    1dcb:	e8 80 f3 ff ff       	call   1150 <__stack_chk_fail@plt>
    1dd0:	c9                   	leave
    1dd1:	c3                   	ret

0000000000001dd2 <phase_6>:
    1dd2:	f3 0f 1e fa          	endbr64
    1dd6:	55                   	push   %rbp
    1dd7:	48 89 e5             	mov    %rsp,%rbp
    1dda:	48 81 ec 90 00 00 00 	sub    $0x90,%rsp
    1de1:	48 89 bd 78 ff ff ff 	mov    %rdi,-0x88(%rbp)
    1de8:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
    1def:	00 00 
    1df1:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
    1df5:	31 c0                	xor    %eax,%eax
    1df7:	48 8d 05 82 25 00 00 	lea    0x2582(%rip),%rax        # 4380 <node1>
    1dfe:	48 89 45 98          	mov    %rax,-0x68(%rbp)
    1e02:	48 8d 55 a0          	lea    -0x60(%rbp),%rdx
    1e06:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
    1e0d:	48 89 d6             	mov    %rdx,%rsi
    1e10:	48 89 c7             	mov    %rax,%rdi
    1e13:	e8 04 f8 ff ff       	call   161c <read_six_numbers>
    1e18:	c7 45 88 00 00 00 00 	movl   $0x0,-0x78(%rbp)
    1e1f:	eb 54                	jmp    1e75 <phase_6+0xa3>
    1e21:	8b 45 88             	mov    -0x78(%rbp),%eax
    1e24:	48 98                	cltq
    1e26:	8b 44 85 a0          	mov    -0x60(%rbp,%rax,4),%eax
    1e2a:	85 c0                	test   %eax,%eax
    1e2c:	7e 0e                	jle    1e3c <phase_6+0x6a>
    1e2e:	8b 45 88             	mov    -0x78(%rbp),%eax
    1e31:	48 98                	cltq
    1e33:	8b 44 85 a0          	mov    -0x60(%rbp,%rax,4),%eax
    1e37:	83 f8 06             	cmp    $0x6,%eax
    1e3a:	7e 05                	jle    1e41 <phase_6+0x6f>
    1e3c:	e8 52 fb ff ff       	call   1993 <explode_bomb>
    1e41:	8b 45 88             	mov    -0x78(%rbp),%eax
    1e44:	83 c0 01             	add    $0x1,%eax
    1e47:	89 45 8c             	mov    %eax,-0x74(%rbp)
    1e4a:	eb 1f                	jmp    1e6b <phase_6+0x99>
    1e4c:	8b 45 88             	mov    -0x78(%rbp),%eax
    1e4f:	48 98                	cltq
    1e51:	8b 54 85 a0          	mov    -0x60(%rbp,%rax,4),%edx
    1e55:	8b 45 8c             	mov    -0x74(%rbp),%eax
    1e58:	48 98                	cltq
    1e5a:	8b 44 85 a0          	mov    -0x60(%rbp,%rax,4),%eax
    1e5e:	39 c2                	cmp    %eax,%edx
    1e60:	75 05                	jne    1e67 <phase_6+0x95>
    1e62:	e8 2c fb ff ff       	call   1993 <explode_bomb>
    1e67:	83 45 8c 01          	addl   $0x1,-0x74(%rbp)
    1e6b:	83 7d 8c 05          	cmpl   $0x5,-0x74(%rbp)
    1e6f:	7e db                	jle    1e4c <phase_6+0x7a>
    1e71:	83 45 88 01          	addl   $0x1,-0x78(%rbp)
    1e75:	83 7d 88 05          	cmpl   $0x5,-0x78(%rbp)
    1e79:	7e a6                	jle    1e21 <phase_6+0x4f>
    1e7b:	c7 45 88 00 00 00 00 	movl   $0x0,-0x78(%rbp)
    1e82:	eb 41                	jmp    1ec5 <phase_6+0xf3>
    1e84:	48 8b 45 98          	mov    -0x68(%rbp),%rax
    1e88:	48 89 45 90          	mov    %rax,-0x70(%rbp)
    1e8c:	c7 45 8c 01 00 00 00 	movl   $0x1,-0x74(%rbp)
    1e93:	eb 10                	jmp    1ea5 <phase_6+0xd3>
    1e95:	48 8b 45 90          	mov    -0x70(%rbp),%rax
    1e99:	48 8b 40 08          	mov    0x8(%rax),%rax
    1e9d:	48 89 45 90          	mov    %rax,-0x70(%rbp)
    1ea1:	83 45 8c 01          	addl   $0x1,-0x74(%rbp)
    1ea5:	8b 45 88             	mov    -0x78(%rbp),%eax
    1ea8:	48 98                	cltq
    1eaa:	8b 44 85 a0          	mov    -0x60(%rbp,%rax,4),%eax
    1eae:	39 45 8c             	cmp    %eax,-0x74(%rbp)
    1eb1:	7c e2                	jl     1e95 <phase_6+0xc3>
    1eb3:	8b 45 88             	mov    -0x78(%rbp),%eax
    1eb6:	48 98                	cltq
    1eb8:	48 8b 55 90          	mov    -0x70(%rbp),%rdx
    1ebc:	48 89 54 c5 c0       	mov    %rdx,-0x40(%rbp,%rax,8)
    1ec1:	83 45 88 01          	addl   $0x1,-0x78(%rbp)
    1ec5:	83 7d 88 05          	cmpl   $0x5,-0x78(%rbp)
    1ec9:	7e b9                	jle    1e84 <phase_6+0xb2>
    1ecb:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
    1ecf:	48 89 45 98          	mov    %rax,-0x68(%rbp)
    1ed3:	48 8b 45 98          	mov    -0x68(%rbp),%rax
    1ed7:	48 89 45 90          	mov    %rax,-0x70(%rbp)
    1edb:	c7 45 88 01 00 00 00 	movl   $0x1,-0x78(%rbp)
    1ee2:	eb 22                	jmp    1f06 <phase_6+0x134>
    1ee4:	8b 45 88             	mov    -0x78(%rbp),%eax
    1ee7:	48 98                	cltq
    1ee9:	48 8b 54 c5 c0       	mov    -0x40(%rbp,%rax,8),%rdx
    1eee:	48 8b 45 90          	mov    -0x70(%rbp),%rax
    1ef2:	48 89 50 08          	mov    %rdx,0x8(%rax)
    1ef6:	48 8b 45 90          	mov    -0x70(%rbp),%rax
    1efa:	48 8b 40 08          	mov    0x8(%rax),%rax
    1efe:	48 89 45 90          	mov    %rax,-0x70(%rbp)
    1f02:	83 45 88 01          	addl   $0x1,-0x78(%rbp)
    1f06:	83 7d 88 05          	cmpl   $0x5,-0x78(%rbp)
    1f0a:	7e d8                	jle    1ee4 <phase_6+0x112>
    1f0c:	48 8b 45 90          	mov    -0x70(%rbp),%rax
    1f10:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
    1f17:	00 
    1f18:	48 8b 45 98          	mov    -0x68(%rbp),%rax
    1f1c:	48 89 45 90          	mov    %rax,-0x70(%rbp)
    1f20:	c7 45 88 00 00 00 00 	movl   $0x0,-0x78(%rbp)
    1f27:	eb 29                	jmp    1f52 <phase_6+0x180>
    1f29:	48 8b 45 90          	mov    -0x70(%rbp),%rax
    1f2d:	8b 10                	mov    (%rax),%edx
    1f2f:	48 8b 45 90          	mov    -0x70(%rbp),%rax
    1f33:	48 8b 40 08          	mov    0x8(%rax),%rax
    1f37:	8b 00                	mov    (%rax),%eax
    1f39:	39 c2                	cmp    %eax,%edx
    1f3b:	7d 05                	jge    1f42 <phase_6+0x170>
    1f3d:	e8 51 fa ff ff       	call   1993 <explode_bomb>
    1f42:	48 8b 45 90          	mov    -0x70(%rbp),%rax
    1f46:	48 8b 40 08          	mov    0x8(%rax),%rax
    1f4a:	48 89 45 90          	mov    %rax,-0x70(%rbp)
    1f4e:	83 45 88 01          	addl   $0x1,-0x78(%rbp)
    1f52:	83 7d 88 04          	cmpl   $0x4,-0x78(%rbp)
    1f56:	7e d1                	jle    1f29 <phase_6+0x157>
    1f58:	90                   	nop
    1f59:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1f5d:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
    1f64:	00 00 
    1f66:	74 05                	je     1f6d <phase_6+0x19b>
    1f68:	e8 e3 f1 ff ff       	call   1150 <__stack_chk_fail@plt>
    1f6d:	c9                   	leave
    1f6e:	c3                   	ret

0000000000001f6f <fun7>:
    1f6f:	f3 0f 1e fa          	endbr64
    1f73:	55                   	push   %rbp
    1f74:	48 89 e5             	mov    %rsp,%rbp
    1f77:	48 83 ec 10          	sub    $0x10,%rsp
    1f7b:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
    1f7f:	89 75 f4             	mov    %esi,-0xc(%rbp)
    1f82:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
    1f87:	75 07                	jne    1f90 <fun7+0x21>
    1f89:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
    1f8e:	eb 50                	jmp    1fe0 <fun7+0x71>
    1f90:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1f94:	8b 00                	mov    (%rax),%eax
    1f96:	39 45 f4             	cmp    %eax,-0xc(%rbp)
    1f99:	7d 19                	jge    1fb4 <fun7+0x45>
    1f9b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1f9f:	48 8b 40 08          	mov    0x8(%rax),%rax
    1fa3:	8b 55 f4             	mov    -0xc(%rbp),%edx
    1fa6:	89 d6                	mov    %edx,%esi
    1fa8:	48 89 c7             	mov    %rax,%rdi
    1fab:	e8 bf ff ff ff       	call   1f6f <fun7>
    1fb0:	01 c0                	add    %eax,%eax
    1fb2:	eb 2c                	jmp    1fe0 <fun7+0x71>
    1fb4:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1fb8:	8b 00                	mov    (%rax),%eax
    1fba:	39 45 f4             	cmp    %eax,-0xc(%rbp)
    1fbd:	75 07                	jne    1fc6 <fun7+0x57>
    1fbf:	b8 00 00 00 00       	mov    $0x0,%eax
    1fc4:	eb 1a                	jmp    1fe0 <fun7+0x71>
    1fc6:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
    1fca:	48 8b 40 10          	mov    0x10(%rax),%rax
    1fce:	8b 55 f4             	mov    -0xc(%rbp),%edx
    1fd1:	89 d6                	mov    %edx,%esi
    1fd3:	48 89 c7             	mov    %rax,%rdi
    1fd6:	e8 94 ff ff ff       	call   1f6f <fun7>
    1fdb:	01 c0                	add    %eax,%eax
    1fdd:	83 c0 01             	add    $0x1,%eax
    1fe0:	c9                   	leave
    1fe1:	c3                   	ret

Disassembly of section .fini:

0000000000001fe4 <_fini>:
    1fe4:	f3 0f 1e fa          	endbr64
    1fe8:	48 83 ec 08          	sub    $0x8,%rsp
    1fec:	48 83 c4 08          	add    $0x8,%rsp
    1ff0:	c3                   	ret
