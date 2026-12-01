#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
mkdir -p evidence
exec > >(tee evidence/00_build.txt) 2>&1
uname -a
cat /etc/os-release
gcc --version | head -1
gcc -E -D U8 main.c -o main.i
gcc -S -fverbose-asm -D U8 main.c -o main.s
gcc -c -g -D U8 main.c -o main.o
gcc -c -g -D U8 sub.c -o sub.o
gcc -g -D U8 main.c sub.c -o main_sub
gcc -g -D U8 sub.c main.c -o sub_main
gcc -static -g -D U8 main.c sub.c -o main_static
./main_sub > evidence/01_run.txt
./sub_main > evidence/02_run_reverse.txt
./main_static > evidence/03_run_static.txt
cmp evidence/01_run.txt evidence/02_run_reverse.txt
cmp evidence/01_run.txt evidence/03_run_static.txt
readelf -hSW main.o > evidence/04_headers.txt
readelf -sW main.o > evidence/05_symbols.txt
readelf -rW main.o > evidence/06_relocations.txt
for sec in .data .bss .data.rel.local .data.rel .rodata .strtab .text; do
 readelf -x "$sec" main.o > "evidence/section${sec}.txt" 2>&1
done
objdump -drwC -Mintel main.o > evidence/07_object_disasm.txt
objdump -dwC -Mintel main_sub > evidence/08_exec_disasm.txt
nm -n main_sub > evidence/09_order_main_sub.txt
nm -n sub_main > evidence/10_order_sub_main.txt
readelf -sW main_sub > evidence/11_exec_symbols.txt
for exe in main_sub main_static; do
 { stat -c '%n: %s bytes' "$exe"; file "$exe"; readelf -hlWd "$exe"; } > "evidence/12_${exe}.txt"
done
{ readelf -rW main_sub; objdump -d -j .plt main_sub; ldd ./main_sub; } > evidence/13_dynamic.txt
cat > evidence/lazy.gdb <<'GDB'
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
GDB
gdb -q -batch -x evidence/lazy.gdb ./main_sub > evidence/14_gdb_default.txt 2>&1
gcc -g -D U8 -Wl,-z,lazy main.c sub.c -o main_lazy
gdb -q -batch -x evidence/lazy.gdb ./main_lazy > evidence/14_gdb_lazy.txt 2>&1
LD_DEBUG=libs,bindings ./main_sub > evidence/15_loader_stdout.txt 2> evidence/15_loader_bindings.txt
printf 'ALL CHECKS COMPLETED\n'
