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
