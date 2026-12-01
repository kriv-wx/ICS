00000000004015a1 <sortByAverage>:
  4015a1:	f3 0f 1e fa          	endbr64
  4015a5:	55                   	push   %rbp
  4015a6:	48 89 e5             	mov    %rsp,%rbp
  4015a9:	53                   	push   %rbx
  4015aa:	48 83 ec 58          	sub    $0x58,%rsp
  4015ae:	48 89 7d a8          	mov    %rdi,-0x58(%rbp)
  4015b2:	89 75 a4             	mov    %esi,-0x5c(%rbp)
  4015b5:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4015bc:	00 00 
  4015be:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
  4015c2:	31 c0                	xor    %eax,%eax
  4015c4:	c7 45 b8 00 00 00 00 	movl   $0x0,-0x48(%rbp)
  4015cb:	e9 17 01 00 00       	jmp    4016e7 <sortByAverage+0x146>
  4015d0:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%rbp)
  4015d7:	e9 f5 00 00 00       	jmp    4016d1 <sortByAverage+0x130>
  4015dc:	8b 45 bc             	mov    -0x44(%rbp),%eax
  4015df:	48 98                	cltq
  4015e1:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  4015e5:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  4015e9:	48 01 d0             	add    %rdx,%rax
  4015ec:	0f b7 50 24          	movzwl 0x24(%rax),%edx
  4015f0:	8b 45 bc             	mov    -0x44(%rbp),%eax
  4015f3:	48 98                	cltq
  4015f5:	48 83 c0 01          	add    $0x1,%rax
  4015f9:	48 6b c8 26          	imul   $0x26,%rax,%rcx
  4015fd:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  401601:	48 01 c8             	add    %rcx,%rax
  401604:	0f b7 40 24          	movzwl 0x24(%rax),%eax
  401608:	66 39 c2             	cmp    %ax,%dx
  40160b:	0f 8d bc 00 00 00    	jge    4016cd <sortByAverage+0x12c>
  401611:	8b 45 bc             	mov    -0x44(%rbp),%eax
  401614:	48 98                	cltq
  401616:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  40161a:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  40161e:	48 01 d0             	add    %rdx,%rax
  401621:	48 8b 08             	mov    (%rax),%rcx
  401624:	48 8b 58 08          	mov    0x8(%rax),%rbx
  401628:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  40162c:	48 89 5d c8          	mov    %rbx,-0x38(%rbp)
  401630:	48 8b 48 10          	mov    0x10(%rax),%rcx
  401634:	48 8b 58 18          	mov    0x18(%rax),%rbx
  401638:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  40163c:	48 89 5d d8          	mov    %rbx,-0x28(%rbp)
  401640:	48 8b 40 1e          	mov    0x1e(%rax),%rax
  401644:	48 89 45 de          	mov    %rax,-0x22(%rbp)
  401648:	8b 45 bc             	mov    -0x44(%rbp),%eax
  40164b:	48 98                	cltq
  40164d:	48 83 c0 01          	add    $0x1,%rax
  401651:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  401655:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  401659:	48 01 c2             	add    %rax,%rdx
  40165c:	8b 45 bc             	mov    -0x44(%rbp),%eax
  40165f:	48 98                	cltq
  401661:	48 6b c8 26          	imul   $0x26,%rax,%rcx
  401665:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  401669:	48 01 c8             	add    %rcx,%rax
  40166c:	48 8b 0a             	mov    (%rdx),%rcx
  40166f:	48 8b 5a 08          	mov    0x8(%rdx),%rbx
  401673:	48 89 08             	mov    %rcx,(%rax)
  401676:	48 89 58 08          	mov    %rbx,0x8(%rax)
  40167a:	48 8b 4a 10          	mov    0x10(%rdx),%rcx
  40167e:	48 8b 5a 18          	mov    0x18(%rdx),%rbx
  401682:	48 89 48 10          	mov    %rcx,0x10(%rax)
  401686:	48 89 58 18          	mov    %rbx,0x18(%rax)
  40168a:	48 8b 52 1e          	mov    0x1e(%rdx),%rdx
  40168e:	48 89 50 1e          	mov    %rdx,0x1e(%rax)
  401692:	8b 45 bc             	mov    -0x44(%rbp),%eax
  401695:	48 98                	cltq
  401697:	48 83 c0 01          	add    $0x1,%rax
  40169b:	48 6b d0 26          	imul   $0x26,%rax,%rdx
  40169f:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  4016a3:	48 01 d0             	add    %rdx,%rax
  4016a6:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  4016aa:	48 8b 5d c8          	mov    -0x38(%rbp),%rbx
  4016ae:	48 89 08             	mov    %rcx,(%rax)
  4016b1:	48 89 58 08          	mov    %rbx,0x8(%rax)
  4016b5:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  4016b9:	48 8b 5d d8          	mov    -0x28(%rbp),%rbx
  4016bd:	48 89 48 10          	mov    %rcx,0x10(%rax)
  4016c1:	48 89 58 18          	mov    %rbx,0x18(%rax)
  4016c5:	48 8b 55 de          	mov    -0x22(%rbp),%rdx
  4016c9:	48 89 50 1e          	mov    %rdx,0x1e(%rax)
  4016cd:	83 45 bc 01          	addl   $0x1,-0x44(%rbp)
  4016d1:	8b 45 a4             	mov    -0x5c(%rbp),%eax
  4016d4:	83 e8 01             	sub    $0x1,%eax
  4016d7:	2b 45 b8             	sub    -0x48(%rbp),%eax
  4016da:	39 45 bc             	cmp    %eax,-0x44(%rbp)
  4016dd:	0f 8c f9 fe ff ff    	jl     4015dc <sortByAverage+0x3b>
  4016e3:	83 45 b8 01          	addl   $0x1,-0x48(%rbp)
  4016e7:	8b 45 a4             	mov    -0x5c(%rbp),%eax
  4016ea:	83 e8 01             	sub    $0x1,%eax
  4016ed:	39 45 b8             	cmp    %eax,-0x48(%rbp)
  4016f0:	0f 8c da fe ff ff    	jl     4015d0 <sortByAverage+0x2f>
  4016f6:	90                   	nop
  4016f7:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  4016fb:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  401702:	00 00 
  401704:	74 05                	je     40170b <sortByAverage+0x16a>
  401706:	e8 c5 f9 ff ff       	call   4010d0 <__stack_chk_fail@plt>
  40170b:	48 8b 5d f8          	mov    -0x8(%rbp),%rbx
  40170f:	c9                   	leave
  401710:	c3                   	ret
