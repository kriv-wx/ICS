from pathlib import Path

ROOT=Path(__file__).resolve().parents[2]
EVIDENCE=ROOT/'report_evidence'
prefix='''set pagination off
set confirm off
set debuginfod enabled off
set width 0
set inferior-tty /dev/null
'''
suffix='run answers_all.txt\nquit\n'
scripts={
1:r'''break *phase_1+0x53
commands
silent
printf "\nphase_1: student ID and selected index\n"
x/s studentid
p/d (int)(studentid[9]-'0')
printf "input and actual comparison target\n"
x/s $rdi
x/s $rsi
printf "comparison call and success branch\n"
x/4i $pc
continue
end
''',
2:r'''break *phase_2+0x32
commands
silent
printf "\nphase_2: parsed six integers\n"
x/6dw $rbp-0x20
printf "initial values from student ID\n"
p/d (int)(studentid[9]-'0')
p/d (int)(studentid[8]-'0')
continue
end
break *phase_2+0x9c
commands
silent
printf "loop i=%d: actual=%d, previous_sum=%d\n", *(int*)($rbp-0x24), $edx, $eax
continue
end
''',
3:r'''break *phase_3+0x9c
commands
silent
set $base=(char*)phase_3-0x1ade
printf "\nphase_3: format and parsed inputs\n"
x/s $base+0x23c0
x/2dw $rbp-0x18
printf "relative jump-table entries\n"
x/10dw $base+0x23c8
printf "selected relative offset\n"
p/d (long)$rax-((long)$base+0x23c8)
printf "computed case target\n"
x/2i $rax
continue
end
''',
4:r'''break func4
commands
silent
printf "func4: x=%d, low=%d, high=%d\n", $edi, $esi, $edx
continue
end
break *phase_4+0x77
commands
silent
printf "\nphase_4: parsed inputs and actual return code\n"
x/2dw $rbp-0x1c
p/d $eax
continue
end
''',
5:r'''break *phase_5+0x92
commands
silent
set $base=(char*)phase_5-0x1d20
printf "\nphase_5: input and 16-byte mapping array\n"
x/s *(char**)($rbp-0x28)
x/16cb $base+0x4330
printf "target and actual transformed string\n"
x/s $base+0x23f0
x/s $rbp-0xf
printf "strings_not_equal return code\n"
p/d $eax
continue
end
''',
6:r'''break *phase_6+0x46
commands
silent
printf "\nphase_6: input permutation\n"
x/6dw $rbp-0x60
printf "original nodes: value and index\n"
x/2dw &node1
x/2dw &node2
x/2dw &node3
x/2dw &node4
x/2dw &node5
x/2dw &node6
continue
end
break *phase_6+0x146
commands
silent
printf "relinked list: index, value, next pointer\n"
set $node=*(char**)($rbp-0x68)
while $node
printf "index=%d value=%d next=%p\n", *(int*)($node+4), *(int*)$node, *(void**)($node+8)
set $node=*(char**)($node+8)
end
continue
end
'''
}
for n,body in scripts.items():
    (EVIDENCE/f'p{n}.gdb').write_text(prefix+body+suffix,encoding='utf-8',newline='\n')
print('Six read-only GDB observation scripts prepared.')
