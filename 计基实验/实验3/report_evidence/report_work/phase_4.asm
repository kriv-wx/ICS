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
