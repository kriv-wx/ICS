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
