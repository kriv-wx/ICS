set pagination off
set confirm off
set debuginfod enabled off
set width 0
set inferior-tty /dev/null
start
echo printf PLT instructions at main entry:\n
x/3i 'printf@plt'
set $jmp = (char*)&'printf@plt'
if *(unsigned char*)$jmp == 0xf3
    set $jmp = $jmp + 4
end
set $slot = $jmp + 6 + *(int*)($jmp+2)
echo GOT slot before first printf:\n
p/x $slot
x/gx $slot
break printf
continue
finish
echo GOT slot after first printf returns:\n
x/gx $slot
echo Resolved symbol:\n
info address printf
disable breakpoints
continue
quit
