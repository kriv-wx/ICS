# 任务3：计算平均成绩的独立汇编模块
# Linux x86-64 / System V ABI: RDI = students, ESI = count
# struct student: size=38, scores=20, average=36

.text
.globl computeAverageScore_asm
.type computeAverageScore_asm, @function
computeAverageScore_asm:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L3b_itest
.L3b_iloop:
	movl	-4(%rbp), %eax
	imull	$38, %eax, %eax
	cltq
	movq	-24(%rbp), %rdx
	addq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movl	$0, -12(%rbp)
	movl	$0, -8(%rbp)
	jmp	.L3b_jtest
.L3b_jloop:
	movq	-40(%rbp), %rax
	movslq	-8(%rbp), %rdx
	movswl	20(%rax,%rdx,2), %ecx
	addl	%ecx, -12(%rbp)
	addl	$1, -8(%rbp)
.L3b_jtest:
	movl	-8(%rbp), %eax
	cmpl	$8, %eax
	jl	.L3b_jloop
	movl	-12(%rbp), %eax
	cltd
	movl	$8, %ecx
	idivl	%ecx
	movq	-40(%rbp), %rdx
	movw	%ax, 36(%rdx)
	addl	$1, -4(%rbp)
.L3b_itest:
	movl	-4(%rbp), %eax
	cmpl	-28(%rbp), %eax
	jl	.L3b_iloop
	leave
	ret
.size computeAverageScore_asm, .-computeAverageScore_asm
.globl computeAverageScore_asm_reg
.type computeAverageScore_asm_reg, @function
computeAverageScore_asm_reg:
	testl	%esi, %esi
	jle	.L3r_done
	movslq	%esi, %r8
	movq	%rdi, %r10
.L3r_next:
	xorl	%r9d, %r9d
	xorl	%r11d, %r11d
.L3r_sum:
	movswl	20(%r10,%r11,2), %eax
	addl	%eax, %r9d
	incq	%r11
	cmpq	$8, %r11
	jl	.L3r_sum
	movl	%r9d, %eax
	sarl	$3, %eax
	movw	%ax, 36(%r10)
	addq	$38, %r10
	decq	%r8
	jnz	.L3r_next
.L3r_done:
	ret
.size computeAverageScore_asm_reg, .-computeAverageScore_asm_reg
.globl computeAverageScore_asm_unroll
.type computeAverageScore_asm_unroll, @function
computeAverageScore_asm_unroll:
	testl	%esi, %esi
	jle	.L3u_done
	movslq	%esi, %r8
	movq	%rdi, %r10
	movq	%r8, %r11
	shrq	$1, %r11
	jz	.L3u_tail
.L3u_pair:
	xorl	%r9d, %r9d
	movswl	20(%r10), %eax
	addl	%eax, %r9d
	movswl	22(%r10), %eax
	addl	%eax, %r9d
	movswl	24(%r10), %eax
	addl	%eax, %r9d
	movswl	26(%r10), %eax
	addl	%eax, %r9d
	movswl	28(%r10), %eax
	addl	%eax, %r9d
	movswl	30(%r10), %eax
	addl	%eax, %r9d
	movswl	32(%r10), %eax
	addl	%eax, %r9d
	movswl	34(%r10), %eax
	addl	%eax, %r9d
	movl	%r9d, %eax
	sarl	$3, %eax
	movw	%ax, 36(%r10)
	addq	$38, %r10
	xorl	%r9d, %r9d
	movswl	20(%r10), %eax
	addl	%eax, %r9d
	movswl	22(%r10), %eax
	addl	%eax, %r9d
	movswl	24(%r10), %eax
	addl	%eax, %r9d
	movswl	26(%r10), %eax
	addl	%eax, %r9d
	movswl	28(%r10), %eax
	addl	%eax, %r9d
	movswl	30(%r10), %eax
	addl	%eax, %r9d
	movswl	32(%r10), %eax
	addl	%eax, %r9d
	movswl	34(%r10), %eax
	addl	%eax, %r9d
	movl	%r9d, %eax
	sarl	$3, %eax
	movw	%ax, 36(%r10)
	addq	$38, %r10
	decq	%r11
	jnz	.L3u_pair
.L3u_tail:
	testb	$1, %r8b
	jz	.L3u_done
	xorl	%r9d, %r9d
	movswl	20(%r10), %eax
	addl	%eax, %r9d
	movswl	22(%r10), %eax
	addl	%eax, %r9d
	movswl	24(%r10), %eax
	addl	%eax, %r9d
	movswl	26(%r10), %eax
	addl	%eax, %r9d
	movswl	28(%r10), %eax
	addl	%eax, %r9d
	movswl	30(%r10), %eax
	addl	%eax, %r9d
	movswl	32(%r10), %eax
	addl	%eax, %r9d
	movswl	34(%r10), %eax
	addl	%eax, %r9d
	movl	%r9d, %eax
	sarl	$3, %eax
	movw	%ax, 36(%r10)
.L3u_done:
	ret
.size computeAverageScore_asm_unroll, .-computeAverageScore_asm_unroll
.globl computeAverageScore_asm_sse
.type computeAverageScore_asm_sse, @function
computeAverageScore_asm_sse:
	testl	%esi, %esi
	jle	.L3s_done
	movslq	%esi, %r8
	movq	%rdi, %r10
	pcmpeqd	%xmm2, %xmm2
	psrlw	$15, %xmm2
.L3s_next:
	movdqu	20(%r10), %xmm0
	pmaddwd	%xmm2, %xmm0
	pshufd	$0x4E, %xmm0, %xmm1
	paddd	%xmm1, %xmm0
	pshufd	$0xB1, %xmm0, %xmm1
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	sarl	$3, %eax
	movw	%ax, 36(%r10)
	addq	$38, %r10
	decq	%r8
	jnz	.L3s_next
.L3s_done:
	ret
.size computeAverageScore_asm_sse, .-computeAverageScore_asm_sse

.section .note.GNU-stack,"",@progbits
