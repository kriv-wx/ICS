"""Fill the retained lab 5 taskbook with freshly verified ELF/linking work."""
from pathlib import Path
from copy import deepcopy
from zipfile import ZipFile
from lxml import etree as E
from PIL import Image
from xml.sax.saxutils import escape
import hashlib
import json

WORK = Path(__file__).resolve().parent
ROOT = WORK.parents[1]
EV = ROOT/'report_evidence'
SHOTS = EV/'screenshots'
TEMPLATE = ROOT/'链接实验任务_实验报告_202604.docx'
OUTPUT = ROOT/'实验5_ELF文件与程序链接_实验报告书.docx'
EXPECTED = '7771746dde41827cafc62e88c2317975bf36421799a6cb540ed1892d5a99e161'
assert hashlib.sha256(TEMPLATE.read_bytes()).hexdigest() == EXPECTED
assert (WORK/'artifact.md').is_file()
originals = json.loads((WORK/'original_files.json').read_text(encoding='utf-8'))
for name, info in originals.items():
    assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest() == info['sha256'], name
metrics = json.loads((WORK/'metrics.json').read_text(encoding='utf-8'))
assert metrics['direct_call']['displacement'] == 0x4b
assert metrics['bytes']['main_sub'] == 20344
assert metrics['bytes']['main_static'] == 825264
assert metrics['eight_consecutive_nops'] and metrics['four_outputs_identical']

W='http://schemas.openxmlformats.org/wordprocessingml/2006/main'
R='http://schemas.openxmlformats.org/officeDocument/2006/relationships'
WP='http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing'
A='http://schemas.openxmlformats.org/drawingml/2006/main'
PIC='http://schemas.openxmlformats.org/drawingml/2006/picture'
PKG='http://schemas.openxmlformats.org/package/2006/relationships'
CT='http://schemas.openxmlformats.org/package/2006/content-types'
NS={'w':W,'r':R,'wp':WP,'a':A,'pic':PIC}

def q(tag): return '{%s}%s'%(W,tag)
def el(tag,**atts):
    node=E.Element(q(tag))
    for k,v in atts.items(): node.set(q(k),str(v))
    return node

def p(text='',size=11,bold=False,font='宋体',first=0,after=80,before=0,
      keep=False,page=False,center=False,single=False,outline=None):
    node=el('p'); pp=el('pPr'); node.append(pp)
    pp.append(el('snapToGrid',val=0))
    pp.append(el('spacing',before=before,after=after,line=240 if single else 300,lineRule='auto'))
    pp.append(el('ind',firstLine=first,left=0,right=0))
    pp.append(el('jc',val='center' if center else 'left'))
    pp.append(el('widowControl')); pp.append(el('keepLines'))
    if keep: pp.append(el('keepNext'))
    if page: pp.append(el('pageBreakBefore'))
    if outline is not None: pp.append(el('outlineLvl',val=outline))
    run=el('r'); rp=el('rPr'); run.append(rp)
    rp.append(el('rFonts',ascii=font,hAnsi=font,eastAsia='宋体' if font=='Consolas' else font,cs=font))
    rp.append(el('sz',val=round(size*2))); rp.append(el('szCs',val=round(size*2)))
    rp.append(el('color',val='000000'))
    if bold: rp.append(el('b'))
    t=el('t'); t.set('{http://www.w3.org/XML/1998/namespace}space','preserve'); t.text=text
    run.append(t); node.append(run)
    return node

def body(text): return p(text,first=440)
def sub(text): return p(text,bold=True,before=100,keep=True,outline=2)
def task(text,page=True):
    return p(text,size=12,bold=True,font='黑体',before=120,after=110,keep=True,page=page,outline=1)
def code(text):
    lines=text.splitlines()
    return [p(line,size=9.5,font='Consolas',after=0,single=True,keep=i<len(lines)-1) for i,line in enumerate(lines)]

def table(headers,rows,widths,left_cols=(0,)):
    assert sum(widths)==8306
    node=el('tbl'); pr=el('tblPr'); node.append(pr)
    pr.append(el('tblW',w=sum(widths),type='dxa'));pr.append(el('tblLayout',type='fixed'))
    borders=el('tblBorders')
    for side in ['top','left','bottom','right','insideH','insideV']:
        borders.append(el(side,val='single',sz=4,color='D9D9D9'))
    pr.append(borders)
    mar=el('tblCellMar')
    for side,value in [('top',85),('bottom',85),('left',95),('right',95)]:mar.append(el(side,w=value,type='dxa'))
    pr.append(mar); grid=el('tblGrid')
    for width in widths:grid.append(el('gridCol',w=width))
    node.append(grid)
    for ri,row in enumerate([headers]+rows):
        tr=el('tr'); trpr=el('trPr');trpr.append(el('cantSplit'))
        if ri==0:trpr.append(el('tblHeader'))
        tr.append(trpr)
        for ci,(value,width) in enumerate(zip(row,widths)):
            tc=el('tc');cp=el('tcPr');tc.append(cp)
            cp.append(el('tcW',w=width,type='dxa'));cp.append(el('vAlign',val='center'))
            if ri==0:cp.append(el('shd',val='clear',fill='F2F2F2'))
            tc.append(p(str(value),size=10.5,bold=ri==0,after=0,single=True,center=ci not in left_cols or ri==0))
            tr.append(tc)
        node.append(tr)
    return node

def picture(name,number,caption,width_cm=14.5):
    file=SHOTS/name
    pixels=Image.open(file).size
    cx=round(width_cm*360000);cy=round(cx*pixels[1]/pixels[0])
    rid=f'rIdLab5Shot{number}'; media=f'lab5_runtime_{number:02d}.png'
    added_images['word/media/'+media]=file.read_bytes()
    rel=E.SubElement(relationships,'{%s}Relationship'%PKG)
    rel.set('Id',rid);rel.set('Type',R+'/image');rel.set('Target','media/'+media)
    node=p('',center=True,keep=True,after=0,single=True)
    drawing=E.fromstring(f'''<w:drawing xmlns:w="{W}" xmlns:r="{R}" xmlns:wp="{WP}" xmlns:a="{A}" xmlns:pic="{PIC}">
      <wp:inline distT="0" distB="0" distL="0" distR="0"><wp:extent cx="{cx}" cy="{cy}"/>
      <wp:effectExtent l="0" t="0" r="0" b="0"/><wp:docPr id="{5000+number}" name="Lab 5 runtime {number}" descr="{escape(caption)}"/>
      <wp:cNvGraphicFramePr><a:graphicFrameLocks noChangeAspect="1"/></wp:cNvGraphicFramePr>
      <a:graphic><a:graphicData uri="{PIC}"><pic:pic><pic:nvPicPr><pic:cNvPr id="0" name="{media}"/>
      <pic:cNvPicPr><a:picLocks noChangeAspect="1"/></pic:cNvPicPr></pic:nvPicPr>
      <pic:blipFill><a:blip r:embed="{rid}"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill>
      <pic:spPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="{cx}" cy="{cy}"/></a:xfrm>
      <a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr></pic:pic></a:graphicData></a:graphic>
      </wp:inline></w:drawing>''')
    run=node.find('w:r',NS)
    for old in run.findall('w:t',NS):run.remove(old)
    run.append(drawing)
    figures.append({'number':number,'caption':caption,'png':str(file),'pixels':pixels,'sha256':hashlib.sha256(file.read_bytes()).hexdigest()})
    return [node,p(f'图{number}  {caption}',size=10.5,center=True,after=120)]

added_images={};figures=[]
with ZipFile(TEMPLATE) as src:
    document=E.fromstring(src.read('word/document.xml'))
    b=document.find('w:body',NS);original_nodes=list(b)
    original_cover=[E.tostring(n) for n in original_nodes[:26]]
    requirement_text=[''.join(n.itertext()) for n in original_nodes[26:83]]
    section=b.find('w:sectPr',NS);section_xml=E.tostring(section)
    relationships=E.fromstring(src.read('word/_rels/document.xml.rels'))
    content_types=E.fromstring(src.read('[Content_Types].xml'))
    styles=E.fromstring(src.read('word/styles.xml'))
    old_styles=[E.tostring(n) for n in styles]
    old_rels=[E.tostring(n) for n in relationships]

    # Fill existing runs so the cover artwork and original formatting survive.
    ts=original_nodes[16].findall('.//w:t',NS)
    ts[6].text='              '
    for i in range(7,12):ts[i].text=''
    original_nodes[17].findall('.//w:t',NS)[6].text=' U202514828 '
    original_nodes[18].findall('.//w:t',NS)[6].text=' 黄韦翔 '
    ts=original_nodes[24].findall('.//w:t',NS)
    for i,value in [(0,'2026 '),(3,'11 '),(6,'15')]:ts[i].text=value
    if not styles.xpath('./w:style[@w:styleId="Title"]',namespaces=NS):
        default=styles.xpath('./w:style[@w:type="paragraph"][@w:default="1"]/@w:styleId',namespaces=NS)[0]
        title=el('style',type='paragraph',styleId='Title');title.append(el('name',val='Title'))
        title.append(el('basedOn',val=default));title.append(el('qFormat'));styles.append(title)
    original_nodes[4].find('w:pPr',NS).insert(0,el('pStyle',val='Title'))
    for node in original_nodes[26:83]:
        if node.tag!=q('p'):continue
        pp=node.find('w:pPr',NS)
        if pp is None:pp=el('pPr');node.insert(0,pp)
        for key in ['widowControl','keepLines']:
            old=pp.find('w:'+key,NS)
            if old is not None:pp.remove(old)
            pp.append(el(key))
        text=''.join(node.findall('.//w:t',NS)[0].itertext()) if node.findall('.//w:t',NS) else ''
        if text.startswith(('一、','二、','任务')):pp.append(el('keepNext'))
    # Fill the two report sections after the retained task requirements.
    for node in list(b)[83:]:
        if node.tag!=q('sectPr'):b.remove(node)
    records=[]
    def add(node):records.append(node)
    def para(text):add(body(text))
    def heading(text,page=True):add(task(text,page=page))
    def add_code(text):records.extend(code(text))
    def fig(name,number,caption,width_cm=14.5):records.extend(picture(name,number,caption,width_cm))

    add(p('三、实验记录及问题回答',size=14,bold=True,font='黑体',page=True,keep=True,outline=0))
    add(sub('实验准备与整体运行结果'))
    para('本实验围绕main.c、sub.c完成汇编生成、可重定位ELF解析、两种链接顺序比较、静态链接，以及printf运行时地址定位。四种可执行程序均编译成功，运行输出完全一致，最终输出sum = 20并正常退出。以下截图和数值来自本次实际执行。')
    para('实验环境为WSL 2中的Ubuntu 26.04.1 LTS，x86-64小端系统；GCC 15.2.0、GNU Binutils 2.46、GDB 17.1。使用readelf、objdump、nm、objcopy、hexdump分析文件；反汇编统一采用AT&T语法，操作数顺序为“源、目的”。')
    para('个人化设置为学号U202514828、姓名拼音HuangWeixiang，内联汇编使用.rept 8，所有编译命令均带-D U8。uninit_gstr2容量为16字节，可容纳12个姓名字母及结尾空字符。生成文件统一放在report_evidence中。')
    fig('01_run.png',1,'程序实际输出、退出码0与四种构建结果一致')
    para('fcount中的自动变量x每次进入函数都从0开始，因此两次输出均为1；静态count保留前次值，依次为1、2。fadd中返回值由uninit_gv2 + 10形成，并未计算形参x + y：它先将uninit_gv2置10，所以两次返回均为20。main先求15 + 17，随后多次覆盖sum，最后一次通过函数指针调用fadd得到20。')

    heading('任务1  从C程序到汇编语言程序')
    add(sub('1.1 全局变量与.data、.bss的表示'))
    add_code('gcc -S -fverbose-asm -D U8 main.c -o report_evidence/main.s')
    para('init_gstr1是可写字符数组，带非零初值，编译到.data。图2中的标签给出对象起点，.globl使该符号可参与跨文件链接，.type说明OBJECT类型，.size给出12字节大小，.align表示对齐要求。.string写入学号及结尾空字符，随后.zero 1补足数组容量。')
    fig('02_globals_assembly.png',2,'全局整数、已初始化字符串和未初始化字符串的汇编表示')
    para('uninit_gstr2具有静态存储期，未显式初始化，按C规则在程序开始时为全零；本次用.bss中的.zero 16描述其空间。.bss属于NOBITS节，目标文件不保存这16个零字节的有效载荷，装载时分配并清零。显式初始化为0的静态存储期对象通常也可放入.bss，如fcount的static int count=0；是否带有等号并不能单独决定节归属。')

    heading('任务1  全局变量与自动局部变量')
    add(sub('1.2 同一段C代码中的不同寻址方式'))
    para('main中的lv1=15、lv2=17、sum=0分别对应图3中0x124、0x12b、0x132处的movl；其位置是-0xc(%rbp)、-0x8(%rbp)、-0x4(%rbp)，属于本次调用的栈帧。sum=lv1+lv2对应0x139至0x141的两次读取、add及写回。这里的偏移是本次未优化构建的结果。')
    fig('03_nops_locals.png',3,'8条NOP、自动局部变量的栈访问与全局变量的RIP相对访问')
    para('init_gv1=20对应0x144处movl $0x14,0x0(%rip)，uninit_gv2=init_gv1对应0x14e、0x154处读写。全局对象以符号和节中存储空间表示，经RIP相对位移访问；此时位移尚未确定，旁边列出重定位记录。自动局部变量经栈帧偏移访问，不需要为它们分配.data或.bss对象。静态局部count是例外：作用域在函数内，但存储期贯穿整个程序。')
    para('0x11c至0x123连续8个字节均为90，反汇编为8条nop，与学号末位8一致。它们不读写程序变量，仅用于在机器代码中验证个人化设置。')

    heading('任务1  C函数调用与机器指令')
    add(sub('1.3 直接调用、内部静态函数与函数指针调用'))
    para('x86-64 System V调用约定中，前两个int形参通过EDI、ESI传入，int返回值在EAX。图4的0x1a4读取init_gv1，0x1aa读取lv1，0x1ad、0x1af把两者放入ESI、EDI，0x1b1的call对应sum=fadd(init_gv1,lv1)，随后把EAX写回sum。')
    fig('04_function_calls.png',4,'main中三种函数调用的实测机器码与重定位')
    para('sum=fsub(50,30)对应ESI=0x1e、EDI=0x32和0x1c3的直接call。fsub为本文件的static函数，同处输入.text节，汇编阶段即可计算相对距离，机器码为e8 80 fe ff ff，调用处没有重定位项。')
    para('sum=init_gfp1(50,30)先在0x1cb读取全局函数指针，再通过call *%rax间接调用；对init_gfp1存储位置的访问需要重定位，间接call指令本身不携带fadd的相对位移。fadd的地址另由指针初值对应的.rela.data.rel记录确定。')

    heading('任务2  可重定位目标文件解析')
    add(sub('2.1 ELF文件头'))
    add_code('gcc -c -g -D U8 main.c -o report_evidence/main.o\nreadelf -h report_evidence/main.o')
    fig('19_elf_header.png',5,'main.o的ELF文件头及节头表入口')
    para('文件魔数以7f 45 4c 46开头；Class=ELF64、Data=little endian说明64位小端格式；Type=REL表示可重定位文件，Machine为x86-64。Version为1，OS/ABI为System V，ABI Version为0，Flags为0。')
    para('Entry=0，程序头表起点、条目大小和数量均为0，说明main.o尚未形成可装载执行映像。ELF头大小为64字节；节头表从文件偏移6352（0x18d0）开始，共27项，每项64字节；节名字符串表索引26指向.shstrtab。文件头给出各表的位置，节头表再给出每个节的位置和性质。')
    add(sub('节与装载段的区别'))
    para('节服务于编译和链接，如.text、.data、.symtab；程序头描述运行装载的段，如PT_LOAD、PT_INTERP。可执行文件会把若干属性相近的节组织到装载段中。readelf -S查看节，readelf -l查看段，两种视角的条目不能混为一谈。')
    add(sub('调试与附加信息节'))
    para('-g还产生.debug_info、.debug_abbrev、.debug_line、.debug_str等DWARF信息及相应重定位；.eh_frame记录栈展开信息；.comment记录编译器标识；.note.GNU-stack与.note.gnu.property提供栈及体系结构属性说明。这些信息的用途不同，并非所有节都要装载到运行地址空间。')

    heading('任务2  节头表及各列含义')
    fig('05_sections.png',6,'main.o全部27个节头及属性')
    para('Nr为节索引，Name为节名；Type为节类型（PROGBITS存放字节，NOBITS只描述空间，RELA存放带显式加数的重定位项）；Address为节虚拟地址，Off为文件内偏移，Size为节字节数，ES为固定条目大小。main.o中各节Address均为0，最终虚拟地址尚待链接。')
    para('Flg是属性：A表示装载时分配，W表示可写，X表示可执行，M/S表示可合并的字符串数据；Lk为关联节索引，Inf含义随类型变化，Al为对齐要求。例如.rela.text的Lk=24关联.symtab，Inf=1表示修补.text；.symtab的Lk=25关联.strtab，Inf=12表示首个非LOCAL符号的索引。')
    para('本次.text保存513字节代码；.data保存普通非零初值；.bss保存零初始化空间；.data.rel.local与.data.rel保存需重定位的指针初值，配套.rela节说明如何填址；.rodata保存只读常量；.symtab、.strtab、.shstrtab分别保存符号条目、符号名、节名。')

    heading('任务2  全局变量和静态局部变量')
    add(sub('2.2 .data的字节、初值与符号偏移'))
    fig('06_data_bss.png',7,'.data十六进制内容、数据对象符号与.bss无文件数据')
    add(table(['对象','Value（节内偏移）','大小','对应内容'],[
        ['init_gv1','0x00','4','0a 00 00 00，即10'],
        ['init_gstr1','0x08','12','学号ASCII串及两个00'],
        ['init_garr1','0x18','12','11、12、13，分别占4字节'],
        ['gv','0x24','4','06 00 00 00，即宏展开后的6'],
    ],[1800,1850,750,3906],left_cols=(0,3)))
    para('readelf左端的0x00、0x10、0x20是节内行起点，每行16字节，右端是可打印字符。.data总长0x28；0x04至0x07、0x14至0x17等空隙用于对齐。Value与.data中的对象起点相同；例如init_garr1的文件位置为.data文件偏移0x248 + 0x18 = 0x260。')
    add(sub('2.3 .bss中的符号及放置原因'))
    para('Ndx=4的OBJECT包括uninit_gv2(0x00/4)、uninit_gstr2(0x10/16)、uninit_garr2(0x20/12)、uninit_gp2(0x30/8)、uninit_gfp2(0x38/8)、count.0(0x40/4)；括号为节内偏移/字节数。它们均按规则零初始化，count.0是fcount中的静态局部变量，绑定为LOCAL。.bss总长0x44而无可转储数据，对齐空隙同样计入空间大小。')

    heading('任务2  指针初值及配套重定位')
    add(sub('2.4 .data.rel.local与.data.rel'))
    fig('07_pointer_relocations.png',8,'两种指针数据节及R_X86_64_64重定位条目')
    add(table(['指针对象','存储节与偏移','重定位目标'],[
        ['init_gp1','.data.rel.local + 0','init_gv1 + 0'],
        ['init_gp2','.data.rel.local + 8','uninit_gv2 + 0'],
        ['init_gfp1','.data.rel + 0','fadd + 0'],
    ],[1800,3400,3106],left_cols=(0,1,2)))
    para('两个数据节分别占16、8字节，每个指针8字节。转储中初值均为0，并提示尚未应用重定位：这些0是待填地址的占位，不能解释为源程序初始化成NULL。对应的.rela.data.rel.local有两项，.rela.data.rel有一项。')
    para('本次GCC把指向本文件定义对象的init_gp1、init_gp2放到.data.rel.local，把指向外部定义函数fadd的init_gfp1放到.data.rel。“local”是节命名中的分类；init_gp1、init_gp2自身在符号表中仍是GLOBAL，不等同于LOCAL绑定。')
    para('Offset给出需要改写的指针槽在目标数据节中的位置；Type=R_X86_64_64要求写入64位地址，值为符号地址加Addend，本例Addend均为0。链接器先确定目标符号位置，再填入各指针初值。对于PIE，涉及装载基址的地址仍可能保留为动态重定位，运行装载时再完成调整。')

    heading('任务2  字符串表与全局定义的信息分布')
    add(sub('2.5 .strtab中有哪些名称'))
    fig('08_string_table.png',9,'.strtab中的文件名、全局名称、静态局部名称和外部引用')
    para('.strtab保存以空字符结束的符号名字符串。左侧方括号数字是十六进制字符串偏移，如init_gv1位于0x15、init_gstr1位于0x29；.symtab条目的st_name保存该偏移，再到.strtab取出名称。它不是变量运行值的存储区，学号本身位于.data，printf格式串位于.rodata。')
    para('这里既有全局对象名、全局函数名，也有static函数fsub和静态局部count.0，以及未在本文件定义的fadd、printf、extern_int等引用名；还包含main.c文件名。自动局部x、lv1、lv2、sum等没有作为独立OBJECT进入本文件的.symtab，调试名称可保存在DWARF中。NUMBER已被预处理为6，也不是链接符号。.shstrtab则专门保存节名。')
    add(sub('2.6 一个全局定义如何影响多个节'))
    para('int init_gv1=10在.data写入4字节初值，在.symtab产生Value=0、Size=4、OBJECT/GLOBAL、Ndx=3的定义，在.strtab保存init_gv1名称；-g还记录其类型及源代码位置。代码访问它时生成.rela.text记录，另一个指针以&init_gv1初始化时生成.rela.data.rel.local记录。数据、符号属性、名称、引用修补信息由这些节配合表达。')

    heading('任务2  代码节与机器码')
    add(sub('2.7 .text及重定位字段的位置'))
    fig('09_text_bytes.png',10,'.text机器码节选与两种直接调用的反汇编')
    para('.text中的字节按指令编码排列，原始转储本身不区分“操作码”“立即数”“位移”；需结合objdump反汇编解释。以0x1b1处e8 00 00 00 00为例，e8是相对call操作码，随后0x1b2至0x1b5的4字节位移待重定位。objdump临时显示的1b6只是零位移导致的下一条地址，并非fadd的最终入口。')
    para('图10中fsub调用的e8 80 fe ff ff则包含已知的负位移：目标0x48减去下一条地址0x1c8，得到-0x180。它与调用指令一起移动时距离不变，故该调用不需要.rela.text条目。')
    add(table(['在.text定义的函数','Value','Size（字节）','绑定'],[
        ['fcount','0x000','72','GLOBAL'],['fsub','0x048','175','LOCAL'],['main','0x0f7','266','GLOBAL'],
    ],[3400,1500,1700,1706],left_cols=(0,)))
    para('三个函数的起点和长度与图12的完整符号表相符，72 + 175 + 266 = 513，即.text的0x201字节。fadd与check_gcc_condition只在本文件被引用，其定义位于sub.o。')

    heading('任务2  .rela.text与代码的对应关系')
    fig('10_text_relocations.png',11,'.rela.text的全部29条重定位记录')
    para('Offset是.text内待修补字段的起点，通常不等于指令首地址；Info高32位是.symtab符号索引，低32位是重定位类型；Type说明计算方式；Symbol’s Value是输入符号表中的值；Name + Addend给出被引用符号及显式加数。RELA将加数单独保存在条目中，本次每项24字节，29项共0x2b8字节。')
    para('例如Offset=0x1b2、Info=0x0000001600000004表示引用第22号符号fadd，类型4即R_X86_64_PLT32，加数为-4；图10相应4字节为0。PLT32按PLT入口地址加Addend再减字段地址计算；目标在本可执行文件中可直接绑定时，链接器可把该调用解析为fadd入口。R_X86_64_PC32则按符号地址加Addend减字段地址计算。')
    para('图3中0x146的init_gv1 - 8对应带立即数的movl：4字节位移之后还有4字节立即数，因此下一条RIP比位移字段地址多8；普通RIP相对mov/lea及call常见加数为-4。0x19、0x22、0x28等.bss + 0x3c实际访问count.0：对象偏移0x40减去RIP修正4，形成显式加数0x3c。')

    heading('任务2  符号表')
    add(sub('2.8 各列的含义与绑定属性'))
    fig('11_symbols.png',12,'main.o的完整31项符号表')
    para('Num是符号序号；Value在可重定位文件中通常是所属节内偏移；Size是对象或函数占用字节数；Type区分OBJECT、FUNC、SECTION、FILE、NOTYPE；Bind表示LOCAL、GLOBAL、WEAK等链接绑定；Vis为可见性；Ndx为定义所在节索引或UND、ABS等特殊标记；Name通过st_name到.strtab取得。')
    para('本例所有Vis均为DEFAULT。LOCAL只在当前目标文件的符号范围内参与匹配，static函数fsub和静态局部count.0属于此类；GLOBAL定义可用于解决其他文件的外部引用。FILE main.c用ABS标记文件信息，SECTION条目描述节，不能把它们当作普通变量。')
    para('Value=0并不等于“未定义”：init_gv1的Ndx=3、Value=0，是.data起点的已定义对象；fcount位于.text偏移0。是否未定义必须看Ndx=UND。第0项是ELF规定的空符号条目，另有5个具名的UND引用在下一页逐一说明。')

    heading('任务2  未定义符号与只读数据')
    add(sub('2.9 main.o中的全部具名UND符号'))
    para('图12中的fadd、check_gcc_condition、extern_int在sub.c中定义，编译main.c时尚不能填入最终地址；printf由C库提供。__stack_chk_fail是GCC为fsub局部字符数组生成栈保护检查而引入的运行库引用，正常路径不会调用它。声明或使用一个外部名称不等于在本文件中定义该名称，UND在中间目标文件中是正常状态。')
    add(sub('2.10 .rodata与printf格式串的首地址'))
    fig('12_rodata_printf.png',13,'只读格式串与printf调用前的地址装入过程')
    para('.rodata长0x45字节：偏移0x00处为fcount的格式串，0x20处为“display init_gstr1 : %s \n”，0x3a处为“sum = %d \n”。这些字符串由编译器生成匿名只读常量。init_gstr1是可写数组，仍在.data；fsub的局部fmt数组由本次编译生成的立即数写入栈中，不能把所有C字符串内容都一概归为.rodata。')
    para('0x186的lea取得init_gstr1地址，经RDX移到RSI；0x18d的lea取得格式串地址，经RAX移到RDI，随后EAX清零满足可变参数调用约定，再call printf。格式串重定位位于0x190，写为.rodata + 0x1c；因为下一条RIP在字段地址之后4字节，最终目标正是.rodata + 0x20，而不是+0x1c。')

    heading('任务3  可执行目标文件解析')
    add(sub('3.1 链接顺序对函数与全局变量布局的影响'))
    add_code('gcc -g -D U8 main.c sub.c -o report_evidence/main_sub\ngcc -g -D U8 sub.c main.c -o report_evidence/sub_main')
    fig('13_link_order.png',14,'按地址排序的两种链接顺序及主要符号位置')
    para('nm -n按地址排序；T/t表示.text中的全局/局部符号，D表示已初始化数据，B/b表示.bss中的全局/局部符号。main_sub先出现fcount、fsub、main，再出现fadd、check_gcc_condition；交换输入后，sub.c的两个函数排在main.c的函数之前。')
    para('main_sub中init_gv1=0x4010、extern_int=0x4050；sub_main中extern_int=0x4010、init_gv1=0x4018。链接器按输出节规则合并同类输入节，并考虑启动代码、输入次序和对齐，故不能把所有符号按源代码声明顺序简单串接。uninit_gv2在两者中都为0x4070，说明改变输入顺序并不要求每个地址都变化。')
    para('两个count.0分别来自fcount和fadd，各是独立LOCAL对象，同名也不冲突；它们的相对位置随输入.bss合并顺序变化。两种程序运行结果相同，说明引用随布局正确重定位，程序语义不依赖这里的具体排列。')

    heading('任务3  可执行符号表与地址含义')
    add(sub('3.2 从输入节内偏移到链接虚拟地址'))
    fig('20_exec_symbols.png',15,'main_sub的可执行符号表节选及已解决的跨文件定义')
    para('main.o中main的Value=0xf7、Ndx=1；main_sub中main的Value=0x12c0、Ndx=14。该输入.text在输出中的起点为0x11c9，故0x11c9 + 0xf7 = 0x12c0。init_gstr1则从.data偏移0x08变为链接地址0x4018。输出.text在0x10e0开始，还包含启动代码，不能把0x11c9误当成整个输出.text的起点。')
    para('main.o中未定义的fadd、check_gcc_condition、extern_int分别得到0x13ca、0x1422、0x4050的定义。printf仍是带GLIBC版本的UND，由运行时动态链接处理；所以动态可执行文件的符号表中仍可有UND。main_sub为PIE，运行地址还需在链接虚拟地址上加实际装载基址。')
    add(sub('3.3 定义、绑定、引用和重定位'))
    para('符号定义为名称提供存储对象或函数实现及所在节，如sub.c中int extern_int=5。符号引用是在代码或数据中使用该名称，如main中给extern_int赋值。符号绑定一方面由LOCAL/GLOBAL/WEAK限定匹配范围，另一方面由链接器把外部引用与选定定义关联起来；重定位再根据最终布局计算并改写地址字段。')

    heading('任务3  main的机器码在链接前后如何变化')
    fig('14_before_after_link.png',16,'同一段main机器码在main.o与main_sub中的对照')
    para('链接前0x1b1处为e8 00 00 00 00，链接后0x137a处为e8 4b 00 00 00，反汇编目标明确为0x13ca <fadd>。令S为fadd地址，P为位移字段地址，A为加数，本次直接解析后有：')
    add_code('S = 0x13ca    P = 0x11c9 + 0x1b2 = 0x137b    A = -4\nS + A - P = 0x13ca - 4 - 0x137b = 0x4b')
    para('对init_gv1的读取也从0位移改为0x2c9d(%rip)，目标为0x4010。局部变量栈偏移、参数常数和算术指令保持不变；fsub的相对call仍为e8 80 fe ff ff，因为同一输入节内的调用点和目标一起平移。改变的是需要布局信息的字段，而不是把全部机器码重新生成。')

    heading('任务3  生成可执行程序的完整过程')
    add(sub('3.4 预处理、编译、汇编、链接及装载'))
    add_code('gcc -E -D U8 main.c -o report_evidence/main.i\ngcc -S -fverbose-asm -D U8 main.c -o report_evidence/main.s\ngcc -c -g -D U8 main.c -o report_evidence/main.o\ngcc -c -g -D U8 sub.c -o report_evidence/sub.o\ngcc -g -D U8 main.c sub.c -o report_evidence/main_sub')
    para('预处理展开#include、NUMBER和U8条件分支，生成.i；编译将C语言结构转换为汇编.s；汇编将指令编码为.o，同时产生节、符号表与重定位表。.o虽然含机器码，但仍缺少部分引用的最终地址，不可直接作为本实验的完整程序执行。')
    para('链接器收集两个目标文件和必要的启动文件、运行库，选择符号定义，合并输入节，安排输出节与段的布局，应用可在此阶段完成的重定位，生成入口、程序头和动态链接信息。GCC驱动上述步骤，直接输入两个.c也会先编译成临时目标文件再链接。')
    para('运行时内核依据程序头映射可执行文件，并按PT_INTERP启动动态装载器；装载器装入libc、处理动态重定位及符号解析，随后经启动代码调用main。此过程说明：编译期决定指令结构，链接期决定文件间关系，装载期补上与实际进程地址空间有关的信息。')
    add(sub('本次构建产物及验证'))
    add(table(['文件','字节数','作用'],[
        ['main.o','8 080','可重定位目标，保留调试与重定位信息'],
        ['main_sub / sub_main','各20 344','两种输入顺序的默认动态PIE'],
        ['main_static','825 264','静态链接程序'],
        ['main_lazy','20 456','显式-z lazy的对照程序'],
    ],[2300,1550,4456],left_cols=(0,2)))
    para('图1用cmp核对四份完整标准输出，均相同；同时检查学号、自动变量、静态计数和sum。验证材料与新生成的目标文件在同一report_evidence目录，便于从观察结果追溯到对应构建。')

    heading('任务4  静态链接与动态链接的比较')
    add_code('gcc -static -g -D U8 main.c sub.c -o report_evidence/main_static')
    fig('15_static_dynamic.png',17,'文件大小、ELF类型、解释器与动态依赖的实测比较')
    add(table(['比较项','main_sub','main_static'],[
        ['文件大小','20 344字节','825 264字节，约40.6倍'],
        ['本次ELF类型','DYN，PIE','EXEC'],
        ['PT_INTERP','ld-linux-x86-64.so.2','无'],
        ['动态依赖','NEEDED libc.so.6','无动态节与DT_NEEDED'],
        ['运行结果','sum = 20','与动态版本完整输出相同'],
    ],[2200,3050,3056],left_cols=(0,1,2)))
    para('动态版本主要保存本程序代码及对共享库的引用，运行时装载libc；静态链接从库归档中取出所需代码并合入程序，因此文件明显增大。静态链接减少对本机同版本共享库的依赖，动态链接便于多个程序共享库代码及统一更新。类型差异是本次构建选项和工具链默认值共同造成的，不是所有静态或动态程序必须具备的固定类型。')
    para('静态链接也不等于ELF中绝对没有任何重定位记录；库内部IFUNC等机制仍可能保留启动时处理的信息。本实验区分的关键证据是共享库依赖与动态解释器，而不是只凭文件后缀、大小或某一种重定位项下结论。')

    heading('任务5  动态库函数printf的定位')
    add(sub('5.1 从PLT入口找到GOT槽'))
    fig('16_printf_dynamic.png',18,'printf的JUMP_SLOT、动态依赖、PLT入口和实际装载库')
    para('main_sub在0x10c0处具有printf@plt。endbr64之后的0x10c4是jmp *0x2efe(%rip)，下一条地址0x10ca加位移0x2efe得到0x3fc8，正好对应R_X86_64_JUMP_SLOT重定位的Offset。PLT代码先通过这个GOT槽间接跳转，装载器按动态符号表和版本信息在libc中查找printf并写入真实函数地址。')
    para('ldd显示本次libc来自/usr/lib/x86_64-linux-gnu/libc.so.6，动态解释器为/lib64/ld-linux-x86-64.so.2。readelf -d同时显示BIND_NOW和FLAGS_1中的NOW、PIE，因此默认程序在进入main前已经进行立即绑定，不能预期第一次printf之后GOT才发生变化。')
    add(sub('5.2 GDB观察方法'))
    para('binding.gdb先用start停在main入口，反汇编printf@plt；跳过endbr64后读取jmp的有符号32位位移，按“下一条RIP + 位移”计算槽地址，用x/gx读取8字节内容。然后break printf、continue、finish，再读取同一槽，并用info address printf核对。调试只设置断点和读取状态，没有向GOT或程序变量写值。')
    add_code('cd report_evidence\ngdb -q -batch -x binding.gdb ./main_sub\ncd ..\n# 延迟绑定对照（在实验5目录编译）\ngcc -g -D U8 -Wl,-z,lazy main.c sub.c -o report_evidence/main_lazy')

    heading('任务5  默认程序的立即绑定验证')
    fig('17_printf_now.png',19,'进入main时printf的GOT槽已经指向libc')
    para('图19中GOT槽运行地址为0x555555557fc8，在首次printf调用前已保存0x7ffff7c64080，返回后仍为同一数值。断点命中/usr/lib/x86_64-linux-gnu/libc.so.6中的printf，info address给出的函数地址也为0x7ffff7c64080，与槽内内容一致。')
    para('程序的第一次printf发生在check_gcc_condition中，用于显示学号，而不是main中显示init_gstr1的那一行。因此必须在main入口、进入check_gcc_condition之前读取槽，才是真正的“首次调用前”观察。')
    para('本次GDB下主程序装载基址为0x555555554000，加链接时槽偏移0x3fc8得到0x555555557fc8。运行地址受装载布局影响，换一次进程或调试设置可能变化，复现时应重新从PLT计算，不能把截图中的绝对地址写死。')

    heading('任务5  延迟绑定对照与PIC')
    fig('18_printf_lazy.png',20,'显式启用延迟绑定后首次printf前后的GOT变化')
    para('显式加入-Wl,-z,lazy后，printf槽位于运行地址0x555555558018。首次调用前槽值为0x555555555060，指向本程序的PLT解析路径；首次调用触发装载器查找并修补，返回后变为0x7ffff7c64080，此后可直接经GOT跳到libc实现。另用LD_BIND_NOW=1执行该版本时，首次调用前后均为libc地址，文本记录见14_gdb_lazy_forced_now.txt。')
    para('PIC通过RIP相对寻址、PLT和GOT减少代码中与绝对装载地址相关的修改。同一共享库在不同进程中可以映射到不同虚拟地址，未被改写的只读代码页可映射到相同物理页；各进程的可写数据和需要修补的GOT按进程处理。共享的是相应代码页，不要求虚拟地址相同，也不是把各进程的全局变量混在一起。')

    heading('四、体会')
    add(sub('1 从源程序到地址与字节的联系'))
    para('通过对照C定义、汇编指示、节内容和符号表，我能把一个变量的初值、空间、名称和引用区分开来。init_gv1的值在.data，名称在.strtab，类型与位置在.symtab，指令对它的访问则由.rela.text描述。只看其中一个节不能完整解释这个对象。')
    para('静态局部count说明作用域和存储期是两件事；它虽然只在函数内使用，仍有独立的.bss存储，并在两次调用间保持数值。自动局部变量则由当前栈帧访问。今后阅读汇编时，应结合存储期、对象类型、节索引和寻址方式判断变量位置。')
    add(sub('2 用实际重定位计算验证链接原理'))
    para('fadd调用从0位移变成0x4b，使重定位从抽象概念变成可核算的字节修改。与此同时，fsub内部相对调用的字节不变，说明是否需要修补取决于引用关系和布局信息。对调链接顺序后，函数和数据地址变化而程序输出保持一致，验证了符号绑定与重定位共同维持跨文件引用。')
    add(sub('3 动态绑定应以本机证据为依据'))
    para('默认工具链已启用BIND_NOW，第一次printf前GOT就已填好。检查动态标志后，再用显式-z lazy对照观察首次调用前后的变化，才能把立即绑定与延迟绑定解释清楚。GDB中的函数地址、GOT内容与动态符号记录相互印证，比仅看到程序输出更能说明库函数定位过程。')
    add(sub('4 复现材料'))
    para('在实验5目录的WSL终端执行下列命令，可重建全部程序、重新保存节与符号信息，并运行三种绑定方式的GDB观察。report_evidence/screenshots保留20张实际终端截图及对应命令和ANSI输出，原始源程序与任务书保留在实验5目录。')
    add_code('bash report_evidence/verify.sh\ncd report_evidence\ngdb -q -batch -x binding.gdb ./main_sub\ngdb -q -batch -x binding.gdb ./main_lazy\nLD_BIND_NOW=1 gdb -q -batch -x binding.gdb ./main_lazy')

    insert=b.index(section)
    for i,node in enumerate(records):b.insert(insert+i,node)
    if not any(n.get('Extension')=='png' for n in content_types):
        E.SubElement(content_types,'{%s}Default'%CT,Extension='png',ContentType='image/png')
    assert E.tostring(section)==section_xml
    assert [''.join(n.itertext()) for n in original_nodes[26:83]]==requirement_text
    for index in set(range(26))-{4,16,17,18,24}:assert E.tostring(original_nodes[index])==original_cover[index],index
    assert [E.tostring(n) for n in styles][:len(old_styles)]==old_styles
    assert [E.tostring(n) for n in relationships][:len(old_rels)]==old_rels
    assert len(figures)==20
    changed={name:E.tostring(node,encoding='UTF-8',xml_declaration=True,standalone=True) for name,node in {
        'word/document.xml':document,'word/_rels/document.xml.rels':relationships,
        '[Content_Types].xml':content_types,'word/styles.xml':styles}.items()}
    with ZipFile(OUTPUT,'w') as out:
        for info in src.infolist():out.writestr(deepcopy(info),changed.get(info.filename,src.read(info.filename)))
        for name,data in added_images.items():out.writestr(name,data)
    with ZipFile(OUTPUT) as out:
        assert out.testzip() is None
        for name in src.namelist():
            if name not in changed:assert out.read(name)==src.read(name),name
        for figure in figures:
            data=out.read(f'word/media/lab5_runtime_{figure["number"]:02d}.png')
            assert hashlib.sha256(data).hexdigest()==figure['sha256']
    unchanged_count=len(src.namelist())-len(changed)

for name,info in originals.items():assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==info['sha256'],name
audit={'output':str(OUTPUT),'template_sha256':EXPECTED,'figures':figures,'unchanged_template_parts':unchanged_count,
       'original_files_unchanged':True,'requirements_text_preserved':True,'sectPr_identical':True,'four_outputs_identical':True,
       'output_sha256':hashlib.sha256(OUTPUT.read_bytes()).hexdigest()}
(WORK/'build_audit.json').write_text(json.dumps(audit,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'output':str(OUTPUT),'bytes':OUTPUT.stat().st_size,'figures':len(figures)},ensure_ascii=False))
