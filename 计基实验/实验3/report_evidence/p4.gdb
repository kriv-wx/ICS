set pagination off
set confirm off
set debuginfod enabled off
set width 0
set inferior-tty /dev/null
break func4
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
run answers_all.txt
quit
