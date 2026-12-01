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
