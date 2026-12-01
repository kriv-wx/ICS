set pagination off
set confirm off
set debuginfod enabled off
set width 0
set inferior-tty /dev/null
break *phase_2+0x32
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
run answers_all.txt
quit
