set pagination off
set confirm off
set debuginfod enabled off
set width 0
set inferior-tty /dev/null
break *phase_6+0x46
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
run answers_all.txt
quit
