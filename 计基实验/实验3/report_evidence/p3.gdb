set pagination off
set confirm off
set debuginfod enabled off
set width 0
set inferior-tty /dev/null
break *phase_3+0x9c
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
run answers_all.txt
quit
