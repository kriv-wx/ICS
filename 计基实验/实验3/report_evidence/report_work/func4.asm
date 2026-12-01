0000000000001c00 <func4>:
    1c00:	f3 0f 1e fa          	endbr64
    1c04:	55                   	push   %rbp
    1c05:	48 89 e5             	mov    %rsp,%rbp
    1c08:	48 83 ec 20          	sub    $0x20,%rsp
    1c0c:	89 7d ec             	mov    %edi,-0x14(%rbp)
    1c0f:	89 75 e8             	mov    %esi,-0x18(%rbp)
    1c12:	89 55 e4             	mov    %edx,-0x1c(%rbp)
    1c15:	8b 45 e4             	mov    -0x1c(%rbp),%eax
    1c18:	2b 45 e8             	sub    -0x18(%rbp),%eax
    1c1b:	89 c2                	mov    %eax,%edx
    1c1d:	c1 ea 1f             	shr    $0x1f,%edx
    1c20:	01 d0                	add    %edx,%eax
    1c22:	d1 f8                	sar    $1,%eax
    1c24:	89 c2                	mov    %eax,%edx
    1c26:	8b 45 e8             	mov    -0x18(%rbp),%eax
    1c29:	01 d0                	add    %edx,%eax
    1c2b:	89 45 fc             	mov    %eax,-0x4(%rbp)
    1c2e:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1c31:	3b 45 ec             	cmp    -0x14(%rbp),%eax
    1c34:	7e 19                	jle    1c4f <func4+0x4f>
    1c36:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1c39:	8d 50 ff             	lea    -0x1(%rax),%edx
    1c3c:	8b 4d e8             	mov    -0x18(%rbp),%ecx
    1c3f:	8b 45 ec             	mov    -0x14(%rbp),%eax
    1c42:	89 ce                	mov    %ecx,%esi
    1c44:	89 c7                	mov    %eax,%edi
    1c46:	e8 b5 ff ff ff       	call   1c00 <func4>
    1c4b:	01 c0                	add    %eax,%eax
    1c4d:	eb 29                	jmp    1c78 <func4+0x78>
    1c4f:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1c52:	3b 45 ec             	cmp    -0x14(%rbp),%eax
    1c55:	7d 1c                	jge    1c73 <func4+0x73>
    1c57:	8b 45 fc             	mov    -0x4(%rbp),%eax
    1c5a:	8d 48 01             	lea    0x1(%rax),%ecx
    1c5d:	8b 55 e4             	mov    -0x1c(%rbp),%edx
    1c60:	8b 45 ec             	mov    -0x14(%rbp),%eax
    1c63:	89 ce                	mov    %ecx,%esi
    1c65:	89 c7                	mov    %eax,%edi
    1c67:	e8 94 ff ff ff       	call   1c00 <func4>
    1c6c:	01 c0                	add    %eax,%eax
    1c6e:	83 c0 01             	add    $0x1,%eax
    1c71:	eb 05                	jmp    1c78 <func4+0x78>
    1c73:	b8 00 00 00 00       	mov    $0x0,%eax
    1c78:	c9                   	leave
    1c79:	c3                   	ret
