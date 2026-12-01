from pathlib import Path
import json
import re
import struct

WORK=Path(__file__).resolve().parent
ROOT=WORK.parents[1]
EVIDENCE=ROOT/'report_evidence'
SHOTS=EVIDENCE/'screenshots'

figures=[
 {'name':'01_run','commands':['./main_sub',"printf 'exit_code=%d\\n' $?",'cmp 01_run.txt 02_run_reverse.txt && cmp 01_run.txt 03_run_static.txt && cmp 01_run.txt 03_run_lazy.txt && cat 16_validation.txt']},
 {'name':'02_globals_assembly','commands':["sed -n '8,39p' main.s"]},
 {'name':'03_nops_locals','commands':['objdump -dr --start-address=0x10d --stop-address=0x15a main.o']},
 {'name':'04_function_calls','commands':['objdump -dr --start-address=0x1a4 --stop-address=0x1e1 main.o']},
 {'name':'05_sections','commands':['readelf -SW main.o']},
 {'name':'06_data_bss','commands':['readelf -x .data main.o',"readelf -sW main.o | awk 'NR==3 || $7==3 || $7==4'",'readelf -x .bss main.o']},
 {'name':'07_pointer_relocations','commands':['readelf -x .data.rel.local -x .data.rel main.o',"readelf -rW main.o | sed -n '/Relocation section.*rela.data.rel.local/,/Relocation section.*rela.debug_info/p' | head -n -1"]},
 {'name':'08_string_table','commands':['readelf -p .strtab main.o']},
 {'name':'09_text_bytes','commands':["readelf -x .text main.o | tail -n 11",'objdump -dr --start-address=0x1a4 --stop-address=0x1cb main.o']},
 {'name':'10_text_relocations','commands':["readelf -rW main.o | sed -n '/Relocation section.*rela.text/,/Relocation section.*rela.data.rel.local/p' | head -n -1"]},
 {'name':'11_symbols','commands':['readelf -sW main.o']},
 {'name':'12_rodata_printf','commands':['readelf -x .rodata main.o','objdump -dr --start-address=0x186 --stop-address=0x1a4 main.o']},
 {'name':'13_link_order','commands':["nm -n main_sub | grep -E ' (fcount|fsub|main|fadd|check_gcc_condition|init_gv1|extern_int|uninit_gv2|count\\.0)$'","nm -n sub_main | grep -E ' (fcount|fsub|main|fadd|check_gcc_condition|init_gv1|extern_int|uninit_gv2|count\\.0)$'"]},
 {'name':'14_before_after_link','commands':['objdump -dr --start-address=0x1a4 --stop-address=0x1cb main.o','objdump -d --start-address=0x136d --stop-address=0x1394 main_sub']},
 {'name':'15_static_dynamic','commands':["stat -c '%n: %s bytes' main_sub main_static","readelf -h main_sub main_static | grep -E 'File:|Type:'","readelf -l main_sub main_static | grep -E 'File:|INTERP|DYNAMIC|interpreter'","readelf -d main_sub main_static | grep -E 'File:|NEEDED|BIND_NOW|FLAGS_1|no dynamic'",'cmp 01_run.txt 03_run_static.txt && echo STATIC_OUTPUT_MATCHES']},
 {'name':'16_printf_dynamic','commands':["readelf -rW main_sub | grep -E 'Offset|printf'","readelf -d main_sub | grep -E 'NEEDED|BIND_NOW|FLAGS_1'","objdump -d -j .plt.sec main_sub | sed -n '/<printf@plt>/,+3p'",'ldd ./main_sub']},
 {'name':'17_printf_now','commands':['gdb -q -batch -x binding.gdb ./main_sub']},
 {'name':'18_printf_lazy','commands':['gdb -q -batch -x binding.gdb ./main_lazy']},
 {'name':'19_elf_header','commands':['readelf -h main.o']},
 {'name':'20_exec_symbols','commands':["readelf -sW main_sub | sed -n '/Symbol table.*symtab/,$p' | awk 'NR<=2 || $8 ~ /^(main$|fcount$|fsub$|fadd$|check_gcc_condition$|init_|uninit_|extern_int$|gv$|count[.]0$|printf@)/'"]},
]
script=(SHOTS/'capture_terminal.cjs').read_text(encoding='utf-8')
start=script.index('    const figures=[')
end=script.index('    const metadata=[];',start)
script=script[:start]+'    const figures='+json.dumps(figures,ensure_ascii=False,indent=2)+';\n'+script[end:]
(SHOTS/'capture_terminal.cjs').write_text(script,encoding='utf-8')

def elf(path):
    data=path.read_bytes()
    assert data[:6]==b'\x7fELF\x02\x01'
    shoff=struct.unpack_from('<Q',data,0x28)[0]
    entsize,count,strindex=struct.unpack_from('<HHH',data,0x3a)
    raw=[struct.unpack_from('<IIQQQQIIQQ',data,shoff+i*entsize) for i in range(count)]
    strings=data[raw[strindex][4]:raw[strindex][4]+raw[strindex][5]]
    sections={}
    for i,s in enumerate(raw):
        name=strings[s[0]:].split(b'\0',1)[0].decode()
        sections[name]={'index':i,'type':s[1],'address':s[3],'offset':s[4],'size':s[5],'link':s[6],'info':s[7]}
    return data,sections

obj,osec=elf(EVIDENCE/'main.o')
exe,esec=elf(EVIDENCE/'main_sub')
def syms(filename):
    result={}
    for line in (EVIDENCE/filename).read_text().splitlines():
        m=re.match(r'([0-9a-f]+)\s+(\S)\s+(\S+)$',line)
        if m:result.setdefault(m[3],[]).append(int(m[1],16))
    return result

symbols=syms('09_order_main_sub.txt');reverse=syms('10_order_sub_main.txt')
textbase=symbols['fcount'][0]
call_p=textbase+0x1b2
disp=struct.unpack_from('<i',exe,esec['.text']['offset']+call_p-esec['.text']['address'])[0]
assert disp==symbols['fadd'][0]-4-call_p==0x4b
assert obj[osec['.text']['offset']+0x1b2:osec['.text']['offset']+0x1b6]==b'\0'*4
assert obj[osec['.text']['offset']+0x11c:osec['.text']['offset']+0x124]==b'\x90'*8
# GCC materializes strcpy through overlapping 8-byte immediate stores here.
# The whole string need not occur contiguously in the on-disk executable.
assert b'HuangWei' in exe and b'eixiang\x00' in exe
source=(ROOT/'main.c').read_text(encoding='utf-8')
capacity=int(re.search(r'char\s+uninit_gstr2\[(\d+)\]', source)[1])
assert capacity >= len('HuangWeixiang')+1
binds={}
for name in ['now','lazy','lazy_forced_now']:
    txt=(EVIDENCE/f'14_gdb_{name}.txt').read_text(encoding='utf-8')
    values=re.findall(r'<printf@got.plt>:\s+(0x[0-9a-f]+)',txt)
    assert len(values)==2,(name,values)
    binds[name]=values
    assert (values[0]!=values[1])==(name=='lazy')
metrics={'object_sections':osec,'executable_sections':esec,'symbols_main_sub':symbols,'symbols_sub_main':reverse,
         'bytes':{name:(EVIDENCE/name).stat().st_size for name in ['main.o','main_sub','sub_main','main_static','main_lazy']},
         'direct_call':{'field':call_p,'target':symbols['fadd'][0],'addend':-4,'displacement':disp},
         'binding':binds,'eight_consecutive_nops':True,'four_outputs_identical':True}
(WORK/'metrics.json').write_text(json.dumps(metrics,ensure_ascii=False,indent=2),encoding='utf-8')
print(f'Prepared {len(figures)} terminal captures; ELF call relocation, 8 NOPs and all binding modes verified.')
