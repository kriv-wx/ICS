set pagination off
set confirm off
set debuginfod enabled off
set width 0
set inferior-tty /dev/null
break *phase_5+0x92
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
run answers_all.txt
quit
