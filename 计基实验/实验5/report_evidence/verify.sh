#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
unset LD_BIND_NOW LD_PRELOAD LD_LIBRARY_PATH || true
cd "$(dirname "$0")/.."
out=report_evidence
{
    date -u '+UTC run time: %Y-%m-%d %H:%M:%S'
    uname -a
    head -n 2 /etc/os-release
    gcc --version | head -n 1
    gdb --version | head -n 1
    ld --version | head -n 1
    sha256sum main.c sub.c
    gcc -E -D U8 main.c -o "$out/main.i"
    gcc -S -fverbose-asm -D U8 main.c -o "$out/main.s"
    gcc -c -g -D U8 main.c -o "$out/main.o"
    gcc -c -g -D U8 sub.c -o "$out/sub.o"
    gcc -g -D U8 main.c sub.c -o "$out/main_sub"
    gcc -g -D U8 sub.c main.c -o "$out/sub_main"
    gcc -static -g -D U8 main.c sub.c -o "$out/main_static"
    gcc -g -D U8 -Wl,-z,lazy main.c sub.c -o "$out/main_lazy"
    echo 'BUILD PASS: preprocessing, assembly, objects and four executables'
} > "$out/00_build.txt" 2>&1
cd "$out"
./main_sub > 01_run.txt
./sub_main > 02_run_reverse.txt
./main_static > 03_run_static.txt
./main_lazy > 03_run_lazy.txt
cmp 01_run.txt 02_run_reverse.txt
cmp 01_run.txt 03_run_static.txt
cmp 01_run.txt 03_run_lazy.txt
grep -q 'student id : U202514828' 01_run.txt
grep -q 'sum = 20' 01_run.txt
test "$(grep -c 'auto x = 1' 01_run.txt)" -eq 2
grep -q 'static count =1' 01_run.txt
grep -q 'static count =2' 01_run.txt
grep -q 'enter into fadd count = 2' 01_run.txt
readelf -hSW main.o > 04_headers.txt
readelf -sW main.o > 05_symbols.txt
readelf -rW main.o > 06_relocations.txt
for sec in .data .bss .data.rel.local .data.rel .rodata .strtab .text; do
    readelf -x "$sec" main.o > "section${sec}.txt" 2>&1
done
readelf -p .strtab main.o > 06_strtab.txt
objcopy -O binary --only-section=.data main.o data.bin
hexdump -C data.bin > 06_data_hexdump.txt
objdump -drwC main.o > 07_object_disasm.txt
objdump -dwC main_sub > 08_exec_disasm.txt
nm -n main_sub > 09_order_main_sub.txt
nm -n sub_main > 10_order_sub_main.txt
readelf -sW main_sub > 11_exec_symbols.txt
for exe in main_sub main_static main_lazy; do
    { stat -c '%n: %s bytes' "$exe"; file "$exe"; readelf -hlWd "$exe"; } > "12_${exe}.txt"
done
{ readelf -rW main_sub; objdump -d -j .plt -j .plt.sec main_sub; ldd ./main_sub; } > 13_dynamic.txt
gdb -q -batch -x binding.gdb ./main_sub > 14_gdb_now.txt 2>&1
gdb -q -batch -x binding.gdb ./main_lazy > 14_gdb_lazy.txt 2>&1
LD_BIND_NOW=1 gdb -q -batch -x binding.gdb ./main_lazy > 14_gdb_lazy_forced_now.txt 2>&1
LD_DEBUG=libs,bindings ./main_sub > 15_loader_stdout.txt 2> 15_loader_bindings.txt
cmp 01_run.txt 15_loader_stdout.txt
printf 'PASS: four executable outputs match; x/count/fadd/sum checks passed\n' > 16_validation.txt
printf 'PASS: default, lazy and LD_BIND_NOW GDB observations saved\n' >> 16_validation.txt
cat 16_validation.txt
