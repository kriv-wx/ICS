# 任务2：计算平均成绩的独立汇编模块
# Linux x86-64 / System V ABI: RDI = students, ESI = count
# struct student: size=38, scores=20, average=36

.text
.globl computeAverageScore
.type computeAverageScore, @function
computeAverageScore:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L2_itest
.L2_iloop:
	movl	-4(%rbp), %eax
	imull	$38, %eax, %eax
	cltq
	movq	-24(%rbp), %rdx
	addq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movl	$0, -12(%rbp)
	movl	$0, -8(%rbp)
	jmp	.L2_jtest
.L2_jloop:
	movq	-40(%rbp), %rax
	movslq	-8(%rbp), %rdx
	movswl	20(%rax,%rdx,2), %ecx
	addl	%ecx, -12(%rbp)
	addl	$1, -8(%rbp)
.L2_jtest:
	movl	-8(%rbp), %eax
	cmpl	$8, %eax
	jl	.L2_jloop
	movl	-12(%rbp), %eax
	cltd
	movl	$8, %ecx
	idivl	%ecx
	movq	-40(%rbp), %rdx
	movw	%ax, 36(%rdx)
	addl	$1, -4(%rbp)
.L2_itest:
	movl	-4(%rbp), %eax
	cmpl	-28(%rbp), %eax
	jl	.L2_iloop
	leave
	ret
.size computeAverageScore, .-computeAverageScore

.section .note.GNU-stack,"",@progbits
