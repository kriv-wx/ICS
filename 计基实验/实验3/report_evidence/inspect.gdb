set pagination off
set confirm off
set debuginfod enabled off
file bomb_U8
start
set $base=(char *)phase_5-0x1d20
printf "\nphase1 special[8]\n"
x/s (char *)&special+400
printf "\nphase3 format and jump table\n"
x/s $base+0x23c0
x/10dw $base+0x23c8
printf "\nphase5 table and target\n"
x/16cb (char *)&special+784
x/s $base+0x23f0
printf "\nlinked nodes value and index\n"
x/2dw &node1
x/2dw &node2
x/2dw &node3
x/2dw &node4
x/2dw &node5
x/2dw &node6
quit
