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
