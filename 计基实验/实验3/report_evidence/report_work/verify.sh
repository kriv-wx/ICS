#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../../实验3二进制炸弹破解_202610"
gcc -g -o ../report_evidence/bomb_U8 -D U8 bomb.c support.c phases.o
cd ../report_evidence
{
  uname -a
  head -n 2 /etc/os-release
  gcc --version | head -n 1
  gdb --version | head -n 1
  file bomb_U8
  sha256sum ../实验3二进制炸弹破解_202610/phases.o ../实验3二进制炸弹破解_202610/bomb bomb_U8
} > 00_environment.txt
objdump -d bomb_U8 > bomb_U8.asm
nm -n bomb_U8 > bomb_U8_symbols.txt
readelf -rW ../实验3二进制炸弹破解_202610/phases.o > phases_relocations.txt
./bomb_U8 answers_all.txt > 02_run_all.txt
printf 'exit_code=%d\n' "$?" >> 02_run_all.txt
gdb -q -batch -x inspect.gdb > 01_inspect.txt 2>&1
gdb -q -batch -x verify.gdb > 03_gdb_verify.txt 2>&1
grep -q 'Congratulations! You have passed all the tests!' 02_run_all.txt
printf 'Six stages passed; GDB inspection and validation completed.\n'
