#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."
bash report_evidence/verify.sh
gcc -O2 -Wall -Wextra -fno-pie -no-pie report_evidence/check_average.c 代码/task3.s -o report_evidence/check_average
gcc -O2 -Wall -Wextra -fno-pie -no-pie report_evidence/check_sort.c -o report_evidence/check_sort
report_evidence/check_average > report_evidence/correctness_average.txt
report_evidence/check_sort > report_evidence/correctness_sort.txt
printf 'All eight builds and supplementary validations completed.\n'
