set pagination off
set confirm off
start
printf "PLT instructions before binding:\n"
x/3i 'printf@plt'
set $plt = (char*)&'printf@plt'
if *(unsigned char*)$plt == 0xf3
 set $plt = $plt + 4
end
set $slot = $plt + 6 + *(int*)($plt+2)
printf "GOT slot before binding:\n"
x/gx $slot
break printf
continue
finish
printf "GOT slot after first printf returns:\n"
x/gx $slot
info sharedlibrary
info address printf
disable breakpoints
continue
