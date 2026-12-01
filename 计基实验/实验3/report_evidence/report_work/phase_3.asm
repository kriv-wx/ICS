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
