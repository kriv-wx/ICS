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
