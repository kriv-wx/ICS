set pagination off
set confirm off
set debuginfod enabled off
file bomb_U8
break *phase_1+0x53
commands
silent
printf "\n[phase1] actual compared strings\n"
x/s $rdi
x/s $rsi
continue
end
break *phase_2+0x32
commands
silent
printf "\n[phase2] six parsed integers\n"
x/6dw $rbp-0x20
continue
end
break *phase_3+0x9c
commands
silent
printf "\n[phase3] jump-table target for index8\n"
x/i $rax
continue
end
break *phase_4+0x77
commands
silent
printf "\n[phase4] func4 return code\n"
p/d $eax
continue
end
break *phase_5+0x92
commands
silent
printf "\n[phase5] transformed string and comparison result\n"
x/s $rbp-0xf
p/d $eax
continue
end
run answers_all.txt
quit
