gdb是Linux下的调试工具，可用来调试C语言、C++语言、汇编语言编写生成的可执行程序。

# 格式
命令格式：
gdb \[option\] \[可执行程序\]

常用option:
--args Arguments    Arguments作为传递给可执行程序的参数

# gdb使用过程
Linux下，汇编、链接和调试过程：
+ as -g -o hello.o hello.s
+ ld -o hello hello.o
+ gdb hello

Linux下，编译、调试过程：
+ gcc -g -o hello hello.c
+ gdb hello

# gdb使用方法
进入gdb后，可以输入命令进行调试。

设置断点：
+ b

执行：
+ r   执行
+ c   继续执行
+ n   单步执行c语句，不进入子程序
- ni   单步执行汇编指令，不进入子程序
- s   单步执行c语句，进入子程序
- si   单步执行汇编指令，进入子程序

查看：
- info r   查看寄存器
- x 地址， x/32bx 地址   查看内存

反汇编：
- disass /m
