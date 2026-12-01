set pagination off
set confirm off
set debuginfod enabled off
set width 0
set inferior-tty /dev/null
break *phase_1+0x53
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
run answers_all.txt
quit
