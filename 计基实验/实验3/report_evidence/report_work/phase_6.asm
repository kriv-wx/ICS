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
