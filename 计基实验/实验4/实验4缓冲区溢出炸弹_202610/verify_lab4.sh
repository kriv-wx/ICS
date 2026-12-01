#!/bin/bash
cd "$(dirname "$0")" || exit 1
OUT=/mnt/c/Users/hwx/Desktop/bufbomb_verify.txt
{
echo "### pwd"; pwd
echo "### symbols"
nm -n bufbomb | grep -E ' (smoke|fizz|getbuf|test|global_value|cookie)$'
echo "### disas smoke/fizz/getbuf"
objdump -d bufbomb | awk '/<smoke>:/{p=1} p{print} p&&/^$/{exit}'
objdump -d bufbomb | awk '/<fizz>:/{p=1} p{print} p&&/^$/{exit}'
objdump -d bufbomb | awk '/<getbuf>:/{p=1} p{print} p&&/^$/{exit}'
echo "### stack flags"
readelf -lW bufbomb | grep -A1 GNU_STACK
echo "### smoke run under gdb"
gdb -q -batch -ex 'set pagination off' -ex 'b *0x401b9b' \
  -ex 'run U202514828 smoke_hex.txt 0' \
  -ex 'printf "RDI=%p RBP=%p RSP=%p\n", $rdi, $rbp, $rsp' \
  -ex 'x/10gx $rdi+0x20' -ex 'continue' ./bufbomb
echo "### fizz run under gdb"
gdb -q -batch -ex 'set pagination off' -ex 'b *0x401b9b' \
  -ex 'run U202514828 fizz_hex.txt 1' \
  -ex 'printf "RDI=%p RBP=%p RSP=%p\n", $rdi, $rbp, $rsp' \
  -ex 'x/12gx $rdi+0x20' -ex 'continue' ./bufbomb
} > "$OUT" 2>&1
echo done
