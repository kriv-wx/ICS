#!/bin/bash
# 在 WSL（64 位 Linux）中原地编译并运行四个任务的 Debug/Release 版本
# 不会复制源码，生成的可执行文件和 runlog.txt 都在本脚本所在目录。
# 用法（在 WSL 里进入本目录后）：bash build_wsl.sh
set -e

cd "$(dirname "$0")"

for f in task1 task2 task3 task4; do
    sources=("$f.c")
    if [[ "$f" == task2 || "$f" == task3 ]]; then
        sources+=("$f.s")
    fi
    gcc -O2 -Wall -Wextra -fno-pie -no-pie -o "$f" "${sources[@]}"
    gcc -O0 -g -Wall -Wextra -fno-pie -no-pie -o "${f}_debug" "${sources[@]}"
done

echo "编译完成：task1~task4（Release）、task1_debug~task4_debug（Debug）"

: > runlog.txt
for f in task1 task2 task3 task4; do
    echo "===== $f release (-O2) =====" >> runlog.txt
    "./$f" >> runlog.txt 2>&1
    echo >> runlog.txt
    echo "===== $f debug (-O0) =====" >> runlog.txt
    "./${f}_debug" >> runlog.txt 2>&1
    echo >> runlog.txt
done

echo "运行完成，完整输出见 runlog.txt"
