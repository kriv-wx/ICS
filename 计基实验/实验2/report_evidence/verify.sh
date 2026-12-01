#!/bin/bash
set -e
cd "$(dirname "$0")/.."
uname -a > report_evidence/environment.txt
gcc --version >> report_evidence/environment.txt
ldd --version >> report_evidence/environment.txt
for n in 1 2 3 4; do
  sources=("代码/task$n.c")
  if [[ "$n" == 2 || "$n" == 3 ]]; then
    sources+=("代码/task$n.s")
  fi
  gcc -O2 -Wall -Wextra -fno-pie -no-pie "${sources[@]}" -o "report_evidence/task${n}_release"
  gcc -O0 -g -Wall -Wextra -fno-pie -no-pie "${sources[@]}" -o "report_evidence/task${n}_debug"
  for mode in release debug; do
    "report_evidence/task${n}_${mode}" > "report_evidence/task${n}_${mode}.txt"
  done
done
objdump -d report_evidence/task1_debug > report_evidence/task1_debug.asm
objdump -d report_evidence/task1_release > report_evidence/task1_release.asm
