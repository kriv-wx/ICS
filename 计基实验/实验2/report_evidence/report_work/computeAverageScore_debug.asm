0000000000401516 <computeAverageScore>:
  401516:	f3 0f 1e fa          	endbr64
  40151a:	55                   	push   %rbp
  40151b:	48 89 e5             	mov    %rsp,%rbp
  40151e:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
  401522:	89 75 e4             	mov    %esi,-0x1c(%rbp)
  401525:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
  40152c:	eb 67                	jmp    401595 <computeAverageScore+0x7f>
  40152e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
  401535:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%rbp)
  40153c:	eb 27                	jmp    401565 <computeAverageScore+0x4f>
  40153e:	8b 45 f4             	mov    -0xc(%rbp),%eax
  401541:	48 98                	cltq
  401543:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  401547:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  40154b:	48 01 d0             	add    %rdx,%rax
  40154e:	8b 55 f8             	mov    -0x8(%rbp),%edx
  401551:	48 63 d2             	movslq %edx,%rdx
  401554:	48 83 c2 08          	add    $0x8,%rdx
  401558:	0f b7 44 50 04       	movzwl 0x4(%rax,%rdx,2),%eax
  40155d:	98                   	cwtl
  40155e:	01 45 fc             	add    %eax,-0x4(%rbp)
  401561:	83 45 f8 01          	addl   $0x1,-0x8(%rbp)
  401565:	83 7d f8 07          	cmpl   $0x7,-0x8(%rbp)
  401569:	7e d3                	jle    40153e <computeAverageScore+0x28>
  40156b:	8b 45 fc             	mov    -0x4(%rbp),%eax
  40156e:	8d 50 07             	lea    0x7(%rax),%edx
  401571:	85 c0                	test   %eax,%eax
  401573:	0f 48 c2             	cmovs  %edx,%eax
  401576:	c1 f8 03             	sar    $0x3,%eax
  401579:	89 c1                	mov    %eax,%ecx
  40157b:	8b 45 f4             	mov    -0xc(%rbp),%eax
  40157e:	48 98                	cltq
  401580:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  401584:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  401588:	48 01 d0             	add    %rdx,%rax
  40158b:	89 ca                	mov    %ecx,%edx
  40158d:	66 89 50 24          	mov    %dx,0x24(%rax)
  401591:	83 45 f4 01          	addl   $0x1,-0xc(%rbp)
  401595:	8b 45 f4             	mov    -0xc(%rbp),%eax
  401598:	3b 45 e4             	cmp    -0x1c(%rbp),%eax
  40159b:	7c 91                	jl     40152e <computeAverageScore+0x18>
  40159d:	90                   	nop
  40159e:	90                   	nop
  40159f:	5d                   	pop    %rbp
  4015a0:	c3                   	ret
