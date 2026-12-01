"""Complete the retained experiment 2 taskbook using measured runtime evidence."""
from pathlib import Path
from copy import deepcopy
from zipfile import ZipFile
from lxml import etree as E
from PIL import Image
import hashlib
import json
import re

WORK = Path(__file__).resolve().parent
ROOT = WORK.parents[1]
EVIDENCE = ROOT / 'report_evidence'
SHOTS = EVIDENCE / 'screenshots'
TEMPLATE = ROOT / '计算机系统基础_实验任务书_2_汇编和C的混合编程及优化.docx'
OUTPUT = ROOT / '实验2_汇编和C的混合编程及优化_实验报告书.docx'
EXPECTED_TEMPLATE_HASH = '972f11fed7fbda58267d48452b00872066d03c1ae2b298c0e21e748fdba202f6'
assert hashlib.sha256(TEMPLATE.read_bytes()).hexdigest() == EXPECTED_TEMPLATE_HASH
assert (WORK / 'artifact.md').is_file()

W = 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'
R = 'http://schemas.openxmlformats.org/officeDocument/2006/relationships'
WP = 'http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing'
A = 'http://schemas.openxmlformats.org/drawingml/2006/main'
PIC = 'http://schemas.openxmlformats.org/drawingml/2006/picture'
PKG = 'http://schemas.openxmlformats.org/package/2006/relationships'
CT = 'http://schemas.openxmlformats.org/package/2006/content-types'
NS = {'w': W, 'r': R, 'wp': WP, 'a': A, 'pic': PIC}

def q(tag): return '{%s}%s' % (W, tag)

def el(tag, **atts):
    node = E.Element(q(tag))
    for k, v in atts.items(): node.set(q(k), str(v))
    return node

def p(text='', size=11, bold=False, font='宋体', first=0, after=80,
      before=0, keep=False, page=False, center=False, single=False, outline=None):
    node = el('p'); pp = el('pPr'); node.append(pp)
    pp.append(el('snapToGrid', val=0))
    pp.append(el('spacing', before=before, after=after, line=240 if single else 300, lineRule='auto'))
    pp.append(el('ind', firstLine=first, left=0, right=0))
    pp.append(el('jc', val='center' if center else 'left'))
    pp.append(el('widowControl')); pp.append(el('keepLines'))
    if keep: pp.append(el('keepNext'))
    if page: pp.append(el('pageBreakBefore'))
    if outline is not None: pp.append(el('outlineLvl', val=outline))
    run = el('r'); rp = el('rPr'); run.append(rp)
    rp.append(el('rFonts', ascii=font, hAnsi=font, eastAsia='宋体' if font=='Consolas' else font, cs=font))
    rp.append(el('sz', val=round(size*2))); rp.append(el('szCs', val=round(size*2)))
    rp.append(el('color', val='000000'))
    if bold: rp.append(el('b'))
    t = el('t'); t.set('{http://www.w3.org/XML/1998/namespace}space', 'preserve'); t.text = text
    run.append(t); node.append(run)
    return node

def body(text): return p(text, first=440)
def sub(text): return p(text, bold=True, before=110, keep=True, outline=2)
def task(text): return p(text, size=12, bold=True, font='黑体', before=180, after=110, keep=True, outline=1)
def code(text): return [p(line, size=9.5, font='Consolas', after=0, single=True) for line in text.splitlines()]

def table(headers, rows, widths, left_cols=(0,)):
    assert sum(widths) == 9360
    node = el('tbl'); pr = el('tblPr'); node.append(pr)
    pr.append(el('tblW', w=sum(widths), type='dxa')); pr.append(el('tblLayout', type='fixed'))
    borders = el('tblBorders')
    for side in ['top','left','bottom','right','insideH','insideV']:
        borders.append(el(side, val='single', sz=4, color='D9D9D9'))
    pr.append(borders)
    margins = el('tblCellMar')
    for side, value in [('top',85),('bottom',85),('left',95),('right',95)]:
        margins.append(el(side, w=value, type='dxa'))
    pr.append(margins)
    grid = el('tblGrid')
    for width in widths: grid.append(el('gridCol', w=width))
    node.append(grid)
    for ri, row in enumerate([headers] + rows):
        tr = el('tr'); trpr = el('trPr'); trpr.append(el('cantSplit'))
        if ri == 0: trpr.append(el('tblHeader'))
        tr.append(trpr)
        for ci, (value, width) in enumerate(zip(row, widths)):
            tc = el('tc'); cp = el('tcPr'); tc.append(cp)
            cp.append(el('tcW', w=width, type='dxa')); cp.append(el('vAlign', val='center'))
            if ri == 0: cp.append(el('shd', val='clear', fill='F2F2F2'))
            tc.append(p(str(value), size=10.5, bold=ri==0, after=0, single=True, center=ci not in left_cols or ri==0))
            tr.append(tc)
        node.append(tr)
    return node

def picture(name, number, caption):
    filename = SHOTS / name
    pixels = Image.open(filename).size
    cx = 5940000; cy = round(cx*pixels[1]/pixels[0])
    rid = f'rIdExperiment2Shot{number}'
    media = f'experiment2_screenshot_{number}.png'
    added_images['word/media/'+media] = filename.read_bytes()
    rel = E.SubElement(relationships, '{%s}Relationship' % PKG)
    rel.set('Id',rid); rel.set('Type',R+'/image'); rel.set('Target','media/'+media)
    node = p('', center=True, keep=True, after=0)
    drawing = E.fromstring(f'''<w:drawing xmlns:w="{W}" xmlns:r="{R}" xmlns:wp="{WP}" xmlns:a="{A}" xmlns:pic="{PIC}">
      <wp:inline distT="0" distB="0" distL="0" distR="0"><wp:extent cx="{cx}" cy="{cy}"/>
      <wp:effectExtent l="0" t="0" r="0" b="0"/><wp:docPr id="{2000+number}" name="Experiment 2 runtime {number}" descr="{caption}"/>
      <wp:cNvGraphicFramePr><a:graphicFrameLocks noChangeAspect="1"/></wp:cNvGraphicFramePr>
      <a:graphic><a:graphicData uri="{PIC}"><pic:pic><pic:nvPicPr><pic:cNvPr id="0" name="{media}"/>
      <pic:cNvPicPr><a:picLocks noChangeAspect="1"/></pic:cNvPicPr></pic:nvPicPr>
      <pic:blipFill><a:blip r:embed="{rid}"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill>
      <pic:spPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="{cx}" cy="{cy}"/></a:xfrm>
      <a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr></pic:pic></a:graphicData></a:graphic>
      </wp:inline></w:drawing>''')
    run=node.find('w:r',NS)
    for old in run.findall('w:t',NS): run.remove(old)
    run.append(drawing)
    figures.append({'number':number,'caption':caption,'png':str(filename),'pixels':pixels,
                    'sha256':hashlib.sha256(filename.read_bytes()).hexdigest()})
    return [node,p(f'图{number}  {caption}',size=10.5,center=True,after=130)]

def lines(task_no, mode):
    return (EVIDENCE/f'task{task_no}_{mode}.txt').read_text(encoding='utf-8').splitlines()

def simple_timings(task_no, mode):
    out=[]
    for line in lines(task_no,mode):
        match=re.search(r'重复\s+(\d+)\s+次，总耗时\s+([\d.]+)\s+us，平均每次\s+([\d.]+)\s+ns',line)
        if match: out.append({'repeat':int(match[1]),'us':float(match[2]),'ns':float(match[3])})
    assert len(out)==(2 if task_no==1 else 3)
    return out

def multi_timings(task_no, mode):
    out=[]
    for line in lines(task_no,mode):
        pattern=r'^(.+?)\s+(\d+)\s+([\d.]+)\s+([\d.]+)x\s+([\d.]+)x\s*$' if task_no==3 else r'^(.+?)\s+([\d.]+)\s+([\d.]+)x\s*$'
        m=re.match(pattern,line)
        if m: out.append({'name':m[1].strip(),'us':float(m[2]),'ns':float(m[3]) if task_no==3 else None})
    assert len(out)==(5 if task_no==3 else 6)
    return out

timings = {f'task{n}_{mode}':simple_timings(n,mode) if n<3 else multi_timings(n,mode)
           for n in range(1,5) for mode in ['debug','release']}
d1=timings['task1_debug']; r1=timings['task1_release']
d2=timings['task2_debug']; r2=timings['task2_release']
d3=timings['task3_debug']; r3=timings['task3_release']
d4=timings['task4_debug']; r4=timings['task4_release']
f2=lambda n:f'{n:.2f}'
added_images={}; figures=[]

with ZipFile(TEMPLATE) as src:
    document=E.fromstring(src.read('word/document.xml'))
    document_body=document.find('w:body',NS)
    paragraphs=document_body.findall('w:p',NS)
    relationships=E.fromstring(src.read('word/_rels/document.xml.rels'))
    content_types=E.fromstring(src.read('[Content_Types].xml'))
    styles=E.fromstring(src.read('word/styles.xml'))
    original_styles=[E.tostring(n) for n in styles]
    original_relationships=[E.tostring(n) for n in relationships]
    original_requirements=[E.tostring(n) for n in paragraphs[27:53]]
    section=E.tostring(document_body.find('w:sectPr',NS))
    source_hashes={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest()
                   for f in sorted((ROOT/'代码').glob('*')) if f.suffix in {'.c','.s','.md','.sh'}}

    # Fill cover text only, retaining each source run's underline and typography.
    for index,value in [(17,'U202514828'),(18,'黄韦翔')]:
        ts=paragraphs[index].findall('.//w:t',NS)
        ts[1].text=' '+value+' '
    ts=paragraphs[24].findall('.//w:t',NS)
    for i,value in [(0,'2026 '),(2,'11 '),(4,'14 ')]:ts[i].text=value
    default=styles.xpath('./w:style[@w:type="paragraph"][@w:default="1"]/@w:styleId',namespaces=NS)[0]
    title=el('style',type='paragraph',styleId='Title')
    title.append(el('name',val='Title'));title.append(el('basedOn',val=default));title.append(el('qFormat'))
    styles.append(title)
    paragraphs[4].find('w:pPr',NS).insert(0,el('pStyle',val='Title'))
    pp=paragraphs[53].find('w:pPr',NS);pp.append(el('pageBreakBefore'));pp.append(el('keepNext'))

    records=[]
    def add(node):records.append(node)
    def add_code(text):records.extend(code(text))
    def fig(name,no,caption):records.extend(picture(name,no,caption))

    add(sub('实验环境与共同约定'))
    add(body('本实验完成学生成绩管理、C与汇编混合编程、求平均函数的指令优化及排序算法优化。运行结果表明，基础手写汇编并不自动快于优化C；寄存器分配、循环展开和SSE能减少求平均的执行开销，而利用0至100的小整数值域进行计数排序，能明显降低排序成本。以下按四个任务记录实现、运行结果和原因分析。'))
    add(body('实验于2026年11月14日在本机WSL2的Linux x86-64环境验证，处理器为Intel Core i7-14650HX，编译器GCC 15.2.0，glibc 2.43。Debug采用-O0 -g，Release采用-O2；两者均使用-Wall -Wextra -fno-pie -no-pie。各版本输入数据由固定规则生成。所有时间均为本次运行值，截图与保存的运行文本对应。'))
    add(table(['任务','源文件','比较内容'],[
        ['任务1','代码/task1.c','C求平均与冒泡排序的Debug、Release'],
        ['任务2','代码/task2.c、task2.s','独立汇编求平均与C参考'],
        ['任务3','代码/task3.c、task3.s','基础汇编、寄存器、展开、SSE'],
        ['任务4','代码/task4.c','六种排序实现及正确性'],
    ],[1100,3300,4960],left_cols=(1,2)))
    add(body('C文件通过extern声明汇编接口，汇编文件以.globl导出同名符号；GCC分别编译后由链接器解析引用。代码采用GNU汇编器AT&T语法和System V AMD64调用约定，RDI传递学生数组指针，ESI传递人数。本实验使用现有64位模块，编译时不使用-m32。'))

    add(task('（1）实验任务1 C语言学生成绩管理'))
    add(sub('1 数据布局与基本算法'))
    add(body('程序设置N=12，每人8门课。name[8]位于偏移0，sid[11]位于偏移8，偏移19为对齐填充；scores[8]从偏移20开始，average位于偏移36，sizeof(struct student)=38。求平均时将8个short符号扩展并累加到int，再除以8，避免用short累加导致中间值溢出。'))
    add(body('第0人采用姓名拼音缩写huangwx和学号U202514828。8门成绩为58、95、89、83、77、71、65、59，总分597，整数平均分74。姓名缩写连同结束符恰好占8字节。整数除法按C语义向零截断，本实验非负分数表现为舍去小数部分。'))
    add_code('void computeAverageScore(struct student *s, int n) {\n    for (int i = 0; i < n; ++i) {\n        int sum = 0;\n        for (int j = 0; j < 8; ++j) sum += s[i].scores[j];\n        s[i].average = (short)(sum / 8);\n    }\n}')
    add(body('排序使用基础冒泡法：若相邻前一人的平均分小于后一人，交换两个完整结构体。平均分相同不交换，因而保持相对次序。比较次数为N(N−1)/2，N=12时为66次；求平均时间复杂度O(N)，排序为O(N²)。'))
    add(sub('2 排序前后完整记录'))
    fig('01_task1_before.png',1,'任务1 排序前的12名学生及8门成绩')
    fig('02_task1_after.png',2,'任务1 按平均分降序排列后的完整记录')
    add(body('排序后的平均分依次为89、88、87、74、71、70、69、68、65、64、63、59。本人记录从第0行移至第3行，学号及8门成绩随结构整体移动；平均分与对应学生保持一致。'))
    add(sub('3 Debug与Release效率对比'))
    add(body('求平均连续执行200000次，排序连续执行100000次。程序用gettimeofday取得微秒时间，再将批量总时间除以调用次数换算为平均单次纳秒。排序每轮恢复同一份乱序数据，并以“恢复加排序”减“仅恢复”的差值估计排序时间；循环用volatile结果出口保留可观察操作。'))
    fig('03_task1_timing.png',3,'任务1 Debug与Release的函数计时')
    add(body(f'求平均由Debug的{f2(d1[0]["ns"])} ns降至Release的{f2(r1[0]["ns"])} ns，速度约为原来的{f2(d1[0]["us"]/r1[0]["us"])}倍；冒泡排序由{f2(d1[1]["ns"])} ns降至{f2(r1[1]["ns"])} ns，约快{f2(d1[1]["us"]/r1[1]["us"])}倍。这里的“单次纳秒”是批量平均估计，不代表计时器具有纳秒分辨率。差值法及短函数计时还会受到调度、缓存和频率变化影响。'))
    add(sub('4 反汇编差异与提速原因'))
    add(body('用objdump分别检查两个可执行文件。Debug把i、j、sum放在RBP相对栈槽中，课程循环反复加载和写回变量，并在访问学生时用imul乘0x26计算38字节步长。Release将循环状态保存在寄存器，预先计算终止地址，每处理一个学生将指针增加38，减少循环中的访存和地址重算。'))
    add(body('Release求平均出现movdqu一次加载8个short，psraw构造符号扩展信息，经punpcklwd、punpckhwd扩展到32位，再以paddd和psrldq完成横向求和。实际观察到的是SSE整数归约指令；不能将它概括为本次使用了AVX或paddw。关键指令摘录如下，省略了中间的寄存器复制和部分归约步骤。'))
    add_code('# Release computeAverageScore 实际指令节选\nmovdqu    0x14(%rdi), %xmm0\npsraw     $0xf, %xmm1\npunpcklwd %xmm1, %xmm2\npunpckhwd %xmm1, %xmm0\npaddd     %xmm2, %xmm0\npsrldq    $0x8, %xmm1\n# ... 继续横向归约\nadd       $0x26, %rdi')
    add(body('本次GCC在-O0和-O2下均把sum/8转换为“负数先加7，再算术右移3位”，两个C版本都没有idiv。因此不能把任务1的加速解释为Debug使用idiv、Release改用sar；idiv实际出现在任务2的手写基础汇编中。负数偏置保证结果符合C的向零截断。'))
    add_code('# Debug中实际的有符号除8序列\nlea    0x7(%rax), %edx\ntest   %eax, %eax\ncmovs  %edx, %eax\nsar    $0x3, %eax')
    add(body('Release排序仍保留冒泡比较过程，复杂度没有改变，但使用连续指针、寄存器和XMM指令搬移结构。该函数仍有栈空间及栈保护检查，不能认为Release一定完全取消栈操作。求平均的固定长度数值循环更适合SIMD，因此其提速幅度比冒泡排序更明显。'))

    add(task('（2）实验任务2 C与汇编混合编程'))
    add(sub('1 接口替换与汇编实现'))
    add(body('保留C初始化、显示、冒泡排序及计时流程，将computeAverageScore的定义移入独立task2.s，C参考函数命名为computeAverageScore_c用于核对。C端接口仍为void computeAverageScore(struct student *s, int n)，主流程不需要了解汇编内部的寄存器安排。'))
    add_code('gcc -O0 -g -Wall -Wextra -fno-pie -no-pie \\\n    代码/task2.c 代码/task2.s -o report_evidence/task2_debug\ngcc -O2 -Wall -Wextra -fno-pie -no-pie \\\n    代码/task2.c 代码/task2.s -o report_evidence/task2_release')
    add(body('基础汇编通过pushq %rbp、movq %rsp,%rbp建立栈帧，保存参数、i、j和sum。按i×38定位记录，按20+2×j读取课程分数，movswl将short符号扩展到32位后累加。cltd将EAX符号扩展至EDX:EAX，idivl以8作有符号除法，最后movw写回偏移36的average。leave和ret恢复调用者执行环境。'))
    add_code('# task2.s 求平均及写回的原始指令\nmovl  -12(%rbp), %eax\ncltd\nmovl  $8, %ecx\nidivl %ecx\nmovq  -40(%rbp), %rdx\nmovw  %ax, 36(%rdx)')
    add(sub('2 正确性与运行效率'))
    fig('04_task2_timing.png',4,'任务2 汇编与C参考的正确性及两种构建的计时')
    add(body(f'两种构建中，12名学生的汇编平均分均与C参考一致。Debug下基础汇编平均{f2(d2[0]["ns"])} ns，C参考{f2(d2[1]["ns"])} ns，二者接近；Release下基础汇编{f2(r2[0]["ns"])} ns，优化C为{f2(r2[1]["ns"])} ns，基础汇编约慢{f2(r2[0]["us"]/r2[1]["us"])}倍。直接逐句翻译为汇编仍保留了大量栈访存、循环控制和整数除法，难以胜过编译器的寄存器分配与SIMD优化。'))
    add(body('GCC的-O2会优化C模块，独立.s文件中的指令由汇编器直接编码，并不会被自动改写。Debug与Release的基础汇编时间差反映外围计时循环和运行条件变化，不能解释为该汇编函数获得了自动指令优化。'))

    add(task('（3）实验任务3 汇编求平均的优化'))
    add(sub('1 寄存器与变量绑定'))
    add(body('任务3以64名学生比较C参考、基础汇编和三个优化汇编版本，每个版本重复100000次，测3轮取总时间最小值。寄存器版将剩余人数放R8、当前记录指针放R10、总分放R9D、课程索引放R11，通过20(%r10,%r11,2)寻址，每名学生处理后R10增加38。去除栈上循环变量的反复读写，并以sar替代idiv，但仍保留8次课程循环。'))
    add(sub('2 内层完全展开与外层成对处理'))
    add(body('展开版将8门课程的读取和累加写成固定指令序列，取消内层比较和跳转；外层每次处理2名学生，进一步摊薄循环控制开销。人数为奇数时由尾部代码处理最后1人，人数为0时直接返回。代码体积增加，但分支数量和循环变量维护减少。展开后是否快于优化C，需要通过相同输入和次数的计时判断。'))
    add(sub('3 SSE向量求和'))
    add(body('每名学生8个short恰好16字节，SSE版用movdqu加载到XMM0。先将XMM2设置为8个16位的1，再用pmaddwd得到4组相邻两门课之和，pshufd与paddd将4个32位部分和归约为总分，movd取出后右移3位并写回。记录步长38和scores偏移20不能保证16字节对齐，因此采用允许未对齐地址的movdqu。'))
    add_code('# task3.s 中SSE循环的核心代码\nmovdqu  20(%r10), %xmm0\npmaddwd %xmm2, %xmm0\npshufd  $0x4E, %xmm0, %xmm1\npaddd   %xmm1, %xmm0\npshufd  $0xB1, %xmm0, %xmm1\npaddd   %xmm1, %xmm0\nmovd    %xmm0, %eax\nsarl    $3, %eax\nmovw    %ax, 36(%r10)')
    add(sub('4 测试结果与性能比较'))
    fig('05_task3_optimizations.png',5,'任务3 Release下各实现的正确性及运行时间')
    add(p('表1  任务3两种构建的计时对比',size=10.5,center=True,keep=True))
    add(table(['实现','Debug总时间 μs','Debug单次 ns','Release总时间 μs','Release单次 ns'],[
        [name,f'{d["us"]:.0f}',f2(d['ns']),f'{r["us"]:.0f}',f2(r['ns'])]
        for name,d,r in zip(['C参考','基础汇编','寄存器优化','循环展开','SSE优化'],d3,r3)
    ],[2100,1815,1815,1815,1815]))
    add(body(f'表中“单次”指完成64名学生的一遍求平均。Release下寄存器、展开、SSE相对基础汇编分别约快{f2(r3[1]["us"]/r3[2]["us"])}、{f2(r3[1]["us"]/r3[3]["us"])}、{f2(r3[1]["us"]/r3[4]["us"])}倍，SSE比优化C快约{f2(r3[0]["us"]/r3[4]["us"])}倍。展开版与优化C接近，但本次仍略慢，说明手工减少分支不一定胜过编译器生成的向量化代码。'))
    add(body('四个手写汇编函数的函数体不因-O0与-O2而改变。表中部分Debug汇编值比Release略小，属于计时条件、外围代码和取最小值方法的影响。这些结果支持本机本次输入上的比较，不能把小幅差异推广为所有平台的固定结论。'))
    add(sub('5 边界校验与等价范围'))
    add(body('补充程序check_average.c将四个汇编版本分别用于人数0、1、2、3、63、64、65，以及全0、全100、固定种子的0至100伪随机成绩，共4×7×3=84组。每组逐字节比较完整记录和前后保护记录，检查平均值、其他字段及写入边界。84组全部通过，并验证结构大小38、scores偏移20、average偏移36。'))
    fig('07_average_validation.png',6,'求平均的84组边界校验及负数反例')
    add(body('三个优化版直接使用sar除8，适用于本实验0至100的非负分数。补充反例中总分为−1，C与基础idiv汇编结果为0，三个优化版结果为−1，因为算术右移对负数相当于向负无穷取整。若要支持任意有符号成绩，需在移位前对负总分加7；当前运行正确性结论以非负成绩为前提。'))

    add(task('（4）实验任务4 排序函数的优化'))
    add(sub('1 算法与程序优化方法'))
    add(body('任务4沿用38字节学生记录，要求平均分降序。显示和原程序校验用12人；性能测试单独使用4096人。每种算法每轮都先恢复相同输入，恢复复制在计时区间外，排序测7轮取单轮最小微秒值。六种实现的优化思路如下。'))
    add(body('基础冒泡逐对比较并交换完整结构，比较规模O(N²)。增加提前退出标志后，如果某一趟没有交换便结束，已排序数据可只扫描一趟；本次固定乱序输入下仍需大量比较，因此提速有限。'))
    add(body('选择排序每趟扫描剩余记录，使用局部变量保存当前最大平均分和下标，结束时至多交换一次。比较仍是O(N²)，但结构交换从二次数量级降为线性数量级。每次交换都要搬移38字节记录，减少交换可以明显降低实际时间。'))
    add(body('qsort结构体版由比较函数按average降序比较，直接排序整个记录数组。指针版先建立学生指针数组，只排序8字节指针，再按结果顺序将完整记录复制到临时数组并写回，减少排序过程中搬移的数据量，同时增加索引构建、间接读取和最后复制的成本。qsort是通用库接口，函数名不保证内部一定使用快速排序，也不保证稳定性。'))
    add(body('计数排序利用平均分只有0至100共101种整数值：先统计每个分数的人数，再从100向0计算每个分数的输出起点，按原输入顺序将学生放入暂存数组，最后复制回。时间复杂度O(N+101)，额外空间O(N+101)，本实现保留同分学生的原相对顺序。'))
    add_code('// task4.c 计数排序的核心步骤\nfor (v = 0; v <= MAX_AVERAGE; v++) cnt[v] = 0;\nfor (i = 0; i < n; i++) cnt[s[i].average]++;\npos = 0;\nfor (v = MAX_AVERAGE; v >= 0; v--) {\n    int c = cnt[v];\n    cnt[v] = pos;\n    pos += c;\n}\nfor (i = 0; i < n; i++) g_tmp[cnt[s[i].average]++] = s[i];\nmemcpy(s, g_tmp, sizeof(struct student) * n);')
    add(sub('2 运行结果与加速原因'))
    fig('06_task4_algorithms.png',7,'任务4 Release下六种排序的校验和计时')
    add(p('表2  任务4排序耗时与Release加速比',size=10.5,center=True,keep=True))
    add(table(['排序实现','Debug μs','Release μs','Release相对冒泡'],[
        [name,f'{d["us"]:.0f}',f'{r["us"]:.0f}',f'{r4[0]["us"]/r["us"]:.2f}倍']
        for name,d,r in zip(['基础冒泡','冒泡提前退出','选择排序','qsort结构体','qsort指针','计数排序'],d4,r4)
    ],[2700,1800,1800,3060]))
    add(body(f'Release下冒泡提前退出仅约快{f2(r4[0]["us"]/r4[1]["us"])}倍，当前输入并未提供明显的提前终止机会。选择排序约快{f2(r4[0]["us"]/r4[2]["us"])}倍，主要收益来自减少完整记录交换。qsort结构体和指针版分别为{r4[3]["us"]:.0f} μs与{r4[4]["us"]:.0f} μs，指针版仅略快，额外复制及间接访问抵消了部分收益。'))
    add(body(f'计数排序为{r4[5]["us"]:.0f} μs，相对基础冒泡约快{f2(r4[0]["us"]/r4[5]["us"])}倍，是本次最快的实现。4096人时基础冒泡固定进行8386560次相邻比较，而计数排序只进行记录扫描和101个计数项的处理。这说明利用值域约束改变算法，比单纯减少冒泡循环中的机器指令更有效。该加速比基于短时间最小值，适用于此次数据与实现。'))
    add(sub('3 正确性与适用条件'))
    add(body('原程序对12人的校验确认平均分序列与基准一致，学生身份无重复和遗漏；其“顺序完全一致”提示不等于同分记录的相对次序必然相同。补充check_sort.c分别使用4096条原始数据、已排序数据和全部同分数据，对六种算法共检查18组。每组核对降序条件，并将完整38字节记录规范化排序后比较多重集合，确认所有字段没有丢失、重复或被修改。'))
    fig('08_sort_validation.png',8,'六种排序在三类4096人数据上的18组完整记录校验')
    add(table(['方案','时间规模','额外空间','适用条件或特点'],[
        ['基础冒泡','O(N²)','O(1)','稳定，结构搬移较多'],
        ['提前退出冒泡','最好O(N)，最坏O(N²)','O(1)','有序输入可提前结束'],
        ['选择排序','O(N²)','O(1)','交换少，通常不稳定'],
        ['qsort结构体','依运行库实现','依运行库实现','通用比较接口，不保证稳定'],
        ['qsort指针','排序加O(N)复制','O(N)','减少搬移，增加间接访问'],
        ['计数排序','O(N+K)，K=101','O(N+K)','小整数值域，本实现稳定'],
    ],[1700,2550,1650,3460],left_cols=(0,1,3)))
    add(body('计数排序要求average在0至100内，且当前静态临时数组最多容纳4096条记录；扩展数据规模或允许任意实数平均分时需要调整存储及算法。稳定性与“是否降序、是否保留全部记录”是不同属性，不能仅凭排序校验通过便断言所有实现稳定。'))

    add(sub('验证材料与复现'))
    add(body('完整源文件保存在代码文件夹。report_evidence中的task1至task4各自的_debug.txt、_release.txt保存8次构建运行输出；task1_debug.asm、task1_release.asm保存实际反汇编，correctness_average.txt与correctness_sort.txt保存补充校验，screenshots保存运行截图。verify.sh可重新构建并运行四个任务；重新运行后的耗时会随系统状态变化。'))
    add_code('# 在WSL中进入实验2目录后复现\nbash report_evidence/verify.sh\nobjdump -d report_evidence/task1_debug\nobjdump -d report_evidence/task1_release')

    reflections=[
        body('通过本实验，我掌握了C调用独立汇编模块的接口组织方法。调用约定决定参数所在寄存器，结构体大小和字段偏移决定汇编寻址是否正确；只有同时明确这些约束，C与汇编才能处理同一份记录。'),
        body('求平均的实验让我认识到，使用汇编语言并不自然带来性能优势。逐句翻译仍可能保留重复访存和昂贵操作；寄存器分配、固定循环展开与SIMD归约才是实际减少工作的手段。反汇编也纠正了仅凭经验判断Debug一定使用idiv的看法。'),
        body('排序比较说明，程序优化与算法优化的收益不同。选择排序减少了结构搬移，计数排序进一步利用小整数值域减少整体工作量；提前退出和指针排序则受输入特征及额外开销影响，不能仅凭名称判断更快。'),
        body('我也体会到，计时之前必须验证语义与边界。84组求平均校验和18组完整记录排序校验提高了可信度，而负总分反例表明sar除8存在适用前提。后续改进应明确输入范围，对负数加入截断修正，并以更长测量、多轮统计和单调时钟降低性能比较的不确定性。'),
    ]
    # Replace only the expandable report slots, preserving all task requirements.
    anchor=paragraphs[61]
    start=document_body.index(paragraphs[54]);end=document_body.index(anchor)
    for old in list(document_body)[start:end]:document_body.remove(old)
    pos=document_body.index(anchor)
    for offset,node in enumerate(records):document_body.insert(pos+offset,node)
    pos=document_body.index(anchor)+1
    for old in list(document_body)[pos:]:
        if old.tag!=q('sectPr'):document_body.remove(old)
    for offset,node in enumerate(reflections):document_body.insert(pos+offset,node)
    anchor.find('w:pPr',NS).append(el('keepNext'))

    if not any(n.get('Extension')=='png' for n in content_types):
        E.SubElement(content_types,'{%s}Default'%CT,Extension='png',ContentType='image/png')
    assert [E.tostring(n) for n in styles][:-1]==original_styles
    assert [E.tostring(n) for n in relationships][:len(original_relationships)]==original_relationships
    assert [E.tostring(n) for n in document_body.findall('w:p',NS)[27:53]]==original_requirements
    assert E.tostring(document_body.find('w:sectPr',NS))==section
    changed={
        'word/document.xml':E.tostring(document,encoding='UTF-8',xml_declaration=True,standalone=True),
        'word/_rels/document.xml.rels':E.tostring(relationships,encoding='UTF-8',xml_declaration=True,standalone=True),
        '[Content_Types].xml':E.tostring(content_types,encoding='UTF-8',xml_declaration=True,standalone=True),
        'word/styles.xml':E.tostring(styles,encoding='UTF-8',xml_declaration=True,standalone=True),
    }
    with ZipFile(OUTPUT,'w') as out:
        for info in src.infolist():out.writestr(deepcopy(info),changed.get(info.filename,src.read(info.filename)))
        for name,data in added_images.items():out.writestr(name,data)
    with ZipFile(OUTPUT) as out:
        for name in src.namelist():
            if name not in changed:assert out.read(name)==src.read(name),name
        assert out.testzip() is None

assert hashlib.sha256(TEMPLATE.read_bytes()).hexdigest()==EXPECTED_TEMPLATE_HASH
for name,digest in source_hashes.items():assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==digest
assert 'PASS: 4 implementations x 7 sizes x 3 datasets' in (EVIDENCE/'correctness_average.txt').read_text()
assert (EVIDENCE/'correctness_sort.txt').read_text().count('PASS:')==18
audit={'output':str(OUTPUT),'template_sha256':EXPECTED_TEMPLATE_HASH,'figures':figures,'timings':timings,
       'source_hashes':source_hashes,'preserved_original_members':True,'average_validation_cases':84,'sort_validation_cases':18}
(WORK/'build_audit.json').write_text(json.dumps(audit,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'output':str(OUTPUT),'bytes':OUTPUT.stat().st_size,'figures':len(figures)},ensure_ascii=False))
