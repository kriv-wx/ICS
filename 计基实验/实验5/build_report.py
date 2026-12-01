from pathlib import Path
import re, textwrap
from PIL import Image, ImageDraw, ImageFont
from docx import Document
from docx.shared import Inches, Pt
from docx.oxml import OxmlElement
from docx.oxml.ns import qn

P = Path(__file__).resolve().parent
E = P / 'evidence'
I = P / '实验截图'
I.mkdir(exist_ok=True)
out = Document()
out.styles['Normal'].font.name = '宋体'
out.styles['Normal'].font.size = Pt(10.5)
md = ['# 实验5：ELF文件与程序链接\n\n黄韦翔　U202514828　2026年11月8日\n']
fig = 0
def para(s):
    out.add_paragraph(s)
    md.append(s+'\n')
def heading(s):
    out.add_heading(s, 2)
    md.append('## '+s+'\n')
def read(n): return (E/n).read_text(encoding='utf-8',errors='replace')
def picture(title, content):
    global fig
    fig += 1
    lines=[]
    for line in content.expandtabs(4).splitlines():
        lines.extend(textwrap.wrap(line, 115, replace_whitespace=False, drop_whitespace=False) or [''])
    # Output images are deliberately labeled as log renderings, not desktop screenshots.
    font=ImageFont.truetype('C:/Windows/Fonts/consola.ttf',18)
    for page in range(0,len(lines),44):
        batch=lines[page:page+44]
        im=Image.new('RGB',(1310,64+25*len(batch)), '#14202c')
        draw=ImageDraw.Draw(im)
        draw.text((20,12), f'Experiment 5 | actual command output | figure {fig}',font=font,fill='#7ed5c4')
        for y,line in enumerate(batch):
            xpos=20
            for part in re.findall(r'[\x00-\x7f]+|[^\x00-\x7f]+',line):
                pf=font if part.isascii() else ImageFont.truetype('C:/Windows/Fonts/msyh.ttc',18)
                draw.text((xpos,50+y*25),part,font=pf,fill='#eef3f8')
                xpos+=draw.textlength(part,font=pf)
        name=f'{fig:02d}_{page//44+1}.png'; im.save(I/name)
        out.add_picture(str(I/name),width=Inches(6.2))
        out.add_paragraph(f'图{fig} {title}（实际日志排版图，第{page//44+1}部分）')
        md.append(f'![{title}](实验截图/{name})\n')
def evidence(title,name,content=None): picture(title,read(name) if content is None else content)

heading('实验环境、个人信息与验证结果')
para('本实验使用本机 WSL2 Ubuntu 26.04.1 LTS、x86-64、GCC 15.2.0，使用 GCC、GNU Binutils 与 GDB 实际完成。学号 U202514828，姓名黄韦翔，拼音 HuangWeixiang。所有编译均使用 -D U8；main.c 中学号已替换，.rept 8 生成8条 nop。姓名拼音有12个字符，连同结束符需要13字节，因此将 uninit_gstr2 从12扩为16字节。教师信息未提供，封面留空。')
para('截图说明：以下图片由本次实际执行产生的原始输出排版生成，未冒充桌面终端截屏。完整未删减日志保存在 evidence，图片保存在实验截图。run_experiment.sh 可在本目录的 Ubuntu 终端通过 bash run_experiment.sh 复现；build_report.py 负责生成本报告。')
para('main_sub、sub_main、main_static 均正常退出，三个版本的输出经 cmp 比较完全一致。fcount 两次打印 x=1，静态 count 从1变为2；fadd 调用两次，最终 sum=20。虽然 fadd 接收 x、y，但给定代码实际返回 uninit_gv2+10=20，不是 x+y。')
evidence('程序运行结果','01_run.txt')

heading('任务1：从C程序到汇编语言程序')
para('命令：gcc -E -D U8 main.c -o main.i；gcc -S -fverbose-asm -D U8 main.c -o main.s。源码 .c 表达算法；.i 是头文件展开和宏替换后的文本；.s 是汇编文本；.o 是含机器码、符号表及重定位表的 ET_REL 文件，尚不能独立执行；链接结果含装载信息、入口和已解析的引用。')
para('init_gstr1 是全局可写数组，初始化为非全零学号字符串，汇编中出现 .globl、.type @object、.size 12、init_gstr1 标签与 .string，进入 .data。uninit_gstr2 无显式初始化，以 .bss、.zero 16 表达。具有静态存储期的未初始化或全零初始化对象通常进入 .bss；非零普通初始化值通常进入 .data；地址初始化指针还需要重定位，见任务2。只读常量和自动变量是不同情形。现代 GCC 默认 -fno-common，因此本实验未初始化全局变量直接定义在 .bss，不是 COMMON。')
s=(P/'main.s').read_text(encoding='utf-8')
picture('main.s中的全局定义与静态局部变量',s[:s.index('\t.text',s.index('gv:'))+6] if 'gv:' in s else s[:3000])
para('调用 sum=fadd(init_gv1,lv1) 时，先读 init_gv1 和栈上的 lv1，分别送入 edi、esi，再 call fadd@PLT，返回值 eax 写回栈上 sum。本例按 System V AMD64 ABI 的前两个整型参数规则传参。反汇编采用 Intel 语法，main.s 保留 GCC 默认 AT&T 语法，两者操作数次序相反。')
para('全局 init_gv1=20 对应 mov DWORD PTR [rip+disp32],0x14，目标地址由符号重定位后确定。局部 lv1=15 对应 mov DWORD PTR [rbp-0xc],0xf；lv2 和 sum 分别在 rbp-0x8、rbp-0x4。普通局部变量没有 .symtab 中的独立 OBJECT 项，但 -g 的 DWARF 调试信息可以记录它们。static count 有整个程序的生存期，以 LOCAL OBJECT count.0 出现在 .bss。')
obj=read('07_object_disasm.txt'); mainobj=obj[obj.index('00000000000000f7 <main>:'):]
picture('main的机器码、8条nop与C语句对应',mainobj)

heading('任务2.1：ELF文件头和节头表')
para('命令：readelf -hSW main.o。ELF64、小端、X86-64、Type=REL，入口为0，无程序头表，共27个节头。节头表的 Nr 是节索引；Name 是节名（sh_name 实为 .shstrtab 内偏移）；Type 是节类型；Address 是装载地址，目标文件通常为0；Off 是文件偏移；Size 是字节大小；ES 是固定表项大小；Flg 中 W/A/X 分别表示可写、需装载、可执行；Lk 和 Inf 依节类型指明关联表及目标节；Al 是对齐要求。')
para('.text 保存指令；.data 保存普通非零初始化数据；.bss 是 NOBITS，记录内存需求而不在文件存放同量零字节；.rodata 保存只读数据；.symtab/.strtab 是符号表和符号名字串；.rela.* 为目标节记录补丁；.debug_* 及其重定位支持调试；.eh_frame 支持栈展开；.comment 记录编译器；.note.GNU-stack 标识栈属性；.note.gnu.property 记录处理器特性。')
para('例如 .rela.text 的 Lk=24 指向 .symtab，Inf=1 指向 .text；.symtab 的 Lk=25 指向 .strtab，Inf=12 表示首个非 LOCAL 符号的索引。不要把任务书示例中的固定节号套用到不同工具链。')
evidence('ELF头和节头表','04_headers.txt')

heading('任务2.2：全局变量、静态局部变量与数据重定位')
evidence('.data字节内容','section.data.txt')
para('.data 大小0x28：偏移0的 0a000000 为 int 10；偏移0x8处为学号的 ASCII 字节；12字节数组含两个结尾零字节；偏移0x18、0x1c、0x20 为11、12、13的小端整数；偏移0x24 的06000000为 gv=NUMBER=6。对象之间可能有对齐填充。符号的 Value 是该对象相对于所属输入节起点的偏移，不是文件偏移；例如 init_gstr1 文件位置为 .data 的 Off 0x248 加 Value 0x8，即0x250。')
evidence('符号表：数据、代码与未定义符号','05_symbols.txt')
para('.bss 中：uninit_gv2@0、uninit_gstr2@0x10、uninit_garr2@0x20、uninit_gp2@0x30、uninit_gfp2@0x38、静态 count.0@0x40，大小共0x44。它们初始状态为全零，装载时由系统建立零填充内存。readelf -x .bss 不会显示一块存储在文件中的零数据。')
evidence('.bss是NOBITS节','section.bss.txt')
evidence('两个指针数据节','section.data.rel.local.txt',read('section.data.rel.local.txt')+read('section.data.rel.txt'))
rel=read('06_relocations.txt'); datarel=rel[rel.index("Relocation section '.rela.data.rel.local'"):rel.index("Relocation section '.rela.debug_info'")]
picture('地址初始化数据的重定位项',datarel)
para('.data.rel.local 保存本翻译单元内定义对象地址的指针 init_gp1、init_gp2，偏移分别为0和8；对应重定位要求写入 init_gv1、uninit_gv2 的地址。.data.rel 保存 init_gfp1，引用当前文件中未定义的 fadd。.rela.data.rel 中偏移0的 R_X86_64_64 要求将 fadd 最终地址加0写入8字节指针。local 在节名中描述这种重定位分类，并不意味着 init_gp1 的符号绑定属性是 LOCAL；其实际 Bind 为 GLOBAL。目标文件里的零指针字节是待修补占位，不是最终空指针初值。')
evidence('符号名字符串表','section.strtab.txt')
para('.strtab 含全局对象、全局函数、静态函数 fsub、静态局部 count.0、外部引用函数及文件名 main.c；通常不含普通自动变量 lv1、lv2、sum 的独立符号名。NUMBER 是预处理宏，不产生链接符号；节名保存在 .shstrtab。对于 int *init_gp1=&init_gv1，数据节产生8字节槽，.symtab 产生该指针的类型/绑定/大小/节索引/偏移，.strtab 保存名字，.rela.data.rel.local 记录目标 init_gv1 及修补类型；-g 还会生成调试信息。')

heading('任务2.3：代码节与重定位节')
evidence('.text原始字节','section.text.txt')
picture('.rela.text完整条目',rel[:rel.index("Relocation section '.rela.data.rel.local'")])
para('重定位的 Offset 是需修改字段相对于目标节的偏移；Info 高32位为符号索引、低32位为类型；Symbol Value/Name 来自符号表；Addend 是显式加数。R_X86_64_64 写 S+A；R_X86_64_PC32 写 S+A-P；R_X86_64_PLT32 按相应目标或PLT入口写 L+A-P。S是符号地址，P是待修补字段地址，L是PLT入口地址。最终目的地址由 CPU 将位移加到下一条指令地址得到，因此常见 Addend=-4；若位移字段后还有4字节立即数，会看到-8。')
para('例如 main.o 的 call fadd 位于0x1b1，机器码 e8 00000000，待修补字段从0x1b2开始，重定位引用 fadd-4；同节 static fsub 的相对位置可由汇编器确定，所以 call 位于0x1c3 时已是 e8 80 fe ff ff，无需对应链接重定位。不是每条 call 都需要重定位。.text 中定义 fcount@0（72字节）、fsub@0x48（175字节）、main@0xf7（266字节）；fsub 是 LOCAL，其余两个是 GLOBAL。')

heading('任务2.4：符号表解释')
para('readelf -sW 的 Num 是符号序号；Value 是值；Size 是对象大小或函数机器码长度；Type 有 OBJECT/FUNC/SECTION/FILE/NOTYPE；Bind 有 LOCAL/GLOBAL/WEAK；Vis 是可见性；Ndx 是定义节，UND 表示未定义，ABS 表示绝对符号；Name 经 st_name 索引 .strtab。符号表第0项为保留空项。')
para('main.o 的非空 UND 有 fadd、check_gcc_condition、extern_int（由 sub.c 定义），printf（由 libc 提供），__stack_chk_fail（编译器为 fsub 的局部字符数组插入栈保护后引入的运行库引用）。strcpy 被编译器展开为直接字节写入，本次没有 strcpy 的 UND。仅有 extern 声明却从未被引用的标识符也未必生成符号表项。')

heading('任务2.5：只读节与printf格式串地址')
evidence('.rodata中的三个格式串','section.rodata.txt')
para('.rodata 偏移0是 fcount 的格式串，0x20为 display init_gstr1 : %s 的格式串，0x3a为 sum 的格式串。全局字符数组 init_gstr1 是可写副本，因此放 .data。fsub 的 char fmt[] 是栈上可写数组，本次编译使用 movabs 常数逐段写入栈，未在 .rodata 中形成该字符串；姓名常量的 strcpy 同样被展开，不能假定所有源码字面字符串都单独出现在 .rodata。')
para('display 的格式串取址指令在 .text+0x18d，位移字段0x190对应 .rodata+0x1c 重定位。由于计算中 A 已减4，CPU 使用下一条指令地址时，真正指向 .rodata+0x20。格式串地址最终送 rdi，学号数组地址送 rsi，eax 清0后调用 printf@PLT。')

heading('任务3：可执行目标文件解析')
para('命令：gcc -g -D U8 main.c sub.c -o main_sub；gcc -g -D U8 sub.c main.c -o sub_main。对照下面 nm -n 输出可见，前者函数顺序 fcount(0x11c9)、fsub(0x1211)、main(0x12c0)、fadd(0x13ca)、check_gcc_condition(0x1422)；后者为 fadd(0x11c9)、check_gcc_condition(0x1221)、fcount(0x1302)、fsub(0x134a)、main(0x13f9)。')
names={'fcount','fsub','main','fadd','check_gcc_condition','init_gv1','init_gstr1','init_garr1','gv','extern_int','uninit_gv2','init_gp1','init_gp2','init_gfp1','count.0'}
for f in ['09_order_main_sub.txt','10_order_sub_main.txt']:
    picture(f,'\n'.join(x for x in read(f).splitlines() if x.split()[-1] in names))
para('前者 init_gv1=0x4010，extern_int=0x4050；后者 extern_int=0x4010，init_gv1=0x4018。链接器依据链接脚本合并同类输入节，再按输入顺序和对齐要求分配。此规律适用于本实验默认配置，不能推广为所有符号严格按源码出现顺序排列；不同输入节、启动文件及链接脚本均有影响。.bss 中两个 count.0 属于不同文件的 LOCAL 符号，不冲突。')
exe=read('08_exec_disasm.txt'); exmain=exe[exe.index('00000000000012c0 <main>:'):exe.index('00000000000013ca <fadd>:')]
picture('链接后main的机器码与地址',exmain)
para('main.o 的 main Value=0xf7 是输入 .text 节偏移；main_sub 的 main=0x12c0 是链接虚拟地址。本机 GCC 默认生成 PIE（ELF Type=DYN），运行时真实地址还需加装载基址，GDB 中本次 main 为0x5555555552c0。不能把 PIE 当作 ET_EXEC 或宣称这些地址永不改变。完整可执行符号表见 evidence/11_exec_symbols.txt。')
evidence('可执行符号表（相关条目）','11_exec_symbols.txt','\n'.join(x for x in read('11_exec_symbols.txt').splitlines() if x.split() and (x.split()[-1] in names or 'Num:' in x)))
para('main_sub 的 .text 起点0x11c9，所以待修补字段 fadd call 的 P=0x11c9+0x1b2=0x137b；S=0x13ca，A=-4，故位移为0x4b，机器码变成 e8 4b 00 00 00。格式串在可执行文件中为0x2020，字段 P=0x11c9+0x190=0x1359，结果0x2020-4-0x1359=0xcc3，lea 位移变为 c3 0c 00 00。未涉及重定位的局部运算通常保持原机器码，函数指令地址整体改变。')
para('符号定义：为名字提供实体及存储或函数代码；符号引用：使用该名字对应实体；符号绑定：决定名字的链接范围及同名定义的选择，LOCAL局限本文件、GLOBAL跨模块、WEAK允许被强定义覆盖；重定位：根据最终布局修补机器码或数据中的地址/位移。构建顺序为预处理、编译、汇编，再由链接器收集输入、解析符号、合并布局、应用重定位并写出入口、程序头及动态信息；装载时映射各段并完成剩余动态重定位。')

heading('任务4：静态链接与动态链接比较')
picture('静态与动态文件大小及类型','\n'.join(read('12_main_sub.txt').splitlines()[:2]+read('12_main_static.txt').splitlines()[:2]))
para('命令：gcc -static -g -D U8 main.c sub.c -o main_static。本次动态版本20344字节，静态版本825312字节，约40.57倍。两者均保留调试信息。动态版本依赖 libc.so.6，含 INTERP、DYNAMIC、NEEDED、.dynsym、.rela.plt；静态版本把所需库成员复制到程序，Type=EXEC，无 PT_INTERP 和 DT_NEEDED，不需要运行时动态链接器为 printf 搜索 libc。静态文件仍可包含 .symtab、重定位相关运行机制，不能简单说所有表和所有重定位都消失。')
picture('程序头和动态信息的关键对照','dynamic:\n'+'\n'.join(x for x in read('12_main_sub.txt').splitlines() if any(k in x for k in ['Type:','INTERP','DYNAMIC','NEEDED','BIND_NOW','FLAGS']))+'\nstatic:\n'+'\n'.join(x for x in read('12_main_static.txt').splitlines() if any(k in x for k in ['Type:','There is no dynamic'])))
para('动态版本磁盘体积较小，多个进程可共享同一动态库的只读代码页，库可独立更新；静态版本较大，部署时较少依赖目标机器的共享库，但库修复通常需要重新链接。PIC 通过 RIP 相对寻址、GOT/PLT 间接访问避免在每个进程中修改共享代码页；库的可写数据/GOT 需要每进程保持独立状态，不能理解为不同进程共享所有库数据。')

heading('任务5：动态库printf的定位与绑定')
evidence('动态重定位和PLT','13_dynamic.txt')
para('运行时内核依据 PT_INTERP 启动 ld-linux，加载 DT_NEEDED 的 libc.so.6；动态链接器结合动态符号表、字符串表、哈希查找、版本信息和查找作用域解析 printf@GLIBC_2.2.5，并将其实际地址写入 R_X86_64_JUMP_SLOT 指定的 GOT 槽。本次默认 main_sub 的槽偏移是0x3fc8；代码中的 call printf@plt 跳到PLT桩，再通过GOT间接转移到 libc。')
evidence('默认版本：启动时即已绑定','14_gdb_default.txt')
para('本机默认动态信息含 BIND_NOW，GDB 在 main 入口时 GOT 已为 libc 的0x7ffff7c64080，第一次 printf 返回后仍相同。它不是首次调用才解析。由于工具链启用 CET，printf@plt 首条为 endbr64，真正的 RIP 相对间接 jmp 在+4；调试脚本先识别 endbr64，再从 jmp 指令解码 GOT 地址，避免硬套旧版PLT布局。')
evidence('显式延迟绑定：首次调用改写GOT','14_gdb_lazy.txt')
para('额外命令：gcc -g -D U8 -Wl,-z,lazy main.c sub.c -o main_lazy。GDB 中 printf GOT 槽为0x555555558018，首次调用前内容0x555555555060（程序内解析路径），第一次调用返回后为0x7ffff7c64080（libc printf）。延迟绑定时，PLT解析路径把重定位索引交给动态链接器，解析后回填槽，后续调用直接间接跳转；LD_BIND_NOW 可使延迟版本在启动时绑定。完整 LD_DEBUG=libs,bindings 跟踪见 evidence/15_loader_bindings.txt。地址仅为本次调试实例，正常执行受 ASLR 影响。')

heading('复现与文件索引')
para('进入实验5目录后运行 bash run_experiment.sh，可重新生成 main.i、main.s、main.o、sub.o、main_sub、sub_main、main_static、main_lazy 及 evidence。原任务书与指导PPT保留；本报告另存为 实验5报告_U202514828_黄韦翔.docx，另有同内容Markdown便于检索。main_sub 等是 Linux ELF 文件，应在 Ubuntu/WSL 下运行。生成报告需要 Windows Python 的 python-docx、Pillow。')

template=Document(P/'链接实验任务_实验报告_202604.docx')
for p in template.paragraphs:
    if '学    号' in p.text: p.text='       学    号 ： U202514828'
    elif '姓    名' in p.text: p.text='       姓    名 ： 黄韦翔'
    elif '年     月' in p.text: p.text='2026 年 11 月 8 日'
anchor=next(p for p in template.paragraphs if p.text.startswith('四、体会'))
# Copy image relationships while transferring content to the original task-book template.
image_ids={}
for rel in out.part.rels.values():
    if 'image' in rel.reltype:
        image_ids[rel.rId]=template.part.relate_to(rel.target_part,rel.reltype)
for node in out.element.body.iter():
    old_id=node.get(qn('r:embed'))
    if old_id in image_ids: node.set(qn('r:embed'),image_ids[old_id])
for child in list(out.element.body):
    if child.tag!=qn('w:sectPr'): anchor._p.addprevious(child)
reflection='通过本实验，我把C定义、汇编标签、ELF节、符号表和重定位条目联系起来，理解了符号的节内偏移如何在链接后成为虚拟地址。直接观察到 .bss 不占对应文件数据空间，指针初始化需要重定位，以及链接顺序和对齐对地址的影响。通过比较立即绑定与延迟绑定，认识到具体行为应以当前二进制和GDB结果为依据。姓名拼音数组的容量修正也说明，个性化修改时必须同时检查字符串结束符所需空间。'
template.add_paragraph(reflection)
template.save(P/'实验5报告_U202514828_黄韦翔.docx')
md.append('## 四、体会\n'+reflection+'\n')
(P/'实验5报告_U202514828_黄韦翔.md').write_text('\n'.join(md),encoding='utf-8')
print(f'Generated report with {fig} figures')
