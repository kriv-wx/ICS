"""Complete experiment 3 using fresh GDB and WSL runtime observations."""
from pathlib import Path
from copy import deepcopy
from zipfile import ZipFile
from lxml import etree as E
from PIL import Image
import hashlib
import json

WORK = Path(__file__).resolve().parent
ROOT = WORK.parents[1]
EVIDENCE = ROOT/'report_evidence'
SHOTS = EVIDENCE/'screenshots'
TEMPLATE = ROOT.parent/'实验2'/'计算机系统基础_实验任务书_2_汇编和C的混合编程及优化.docx'
OUTPUT = ROOT/'实验3_机器级语言理解与二进制炸弹拆除_实验报告书.docx'
EXPECTED_TEMPLATE_HASH = '972f11fed7fbda58267d48452b00872066d03c1ae2b298c0e21e748fdba202f6'
assert hashlib.sha256(TEMPLATE.read_bytes()).hexdigest() == EXPECTED_TEMPLATE_HASH
assert (WORK/'artifact.md').is_file()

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
    rid = f'rIdExperiment3Shot{number}'
    media = f'experiment3_screenshot_{number}.png'
    added_images['word/media/'+media] = filename.read_bytes()
    rel = E.SubElement(relationships, '{%s}Relationship' % PKG)
    rel.set('Id',rid); rel.set('Type',R+'/image'); rel.set('Target','media/'+media)
    node = p('', center=True, keep=True, after=0)
    drawing = E.fromstring(f'''<w:drawing xmlns:w="{W}" xmlns:r="{R}" xmlns:wp="{WP}" xmlns:a="{A}" xmlns:pic="{PIC}">
      <wp:inline distT="0" distB="0" distL="0" distR="0"><wp:extent cx="{cx}" cy="{cy}"/>
      <wp:effectExtent l="0" t="0" r="0" b="0"/><wp:docPr id="{3000+number}" name="Experiment 3 runtime {number}" descr="{caption}"/>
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


content = json.loads((ROOT/'report_content.json').read_text(encoding='utf-8'))
sections = content['sections']
source_hashes = json.loads((WORK/'source_hashes.json').read_text(encoding='utf-8'))
for name, digest in source_hashes.items():
    assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest() == digest, name
run_text = (EVIDENCE/'02_run_all.txt').read_text(encoding='utf-8')
assert all(f'Phase {i} passed!' in run_text for i in range(1,7))
assert 'Congratulations! You have passed all the tests!' in run_text
assert run_text.rstrip().endswith('exit_code=0')
assert hashlib.sha256((EVIDENCE/'bomb_U8').read_bytes()).digest() == hashlib.sha256((ROOT/'实验3二进制炸弹破解_202610'/'bomb').read_bytes()).digest()

added_images = {}; figures = []
with ZipFile(TEMPLATE) as src:
    document = E.fromstring(src.read('word/document.xml'))
    document_body = document.find('w:body',NS)
    paragraphs = document_body.findall('w:p',NS)
    relationships = E.fromstring(src.read('word/_rels/document.xml.rels'))
    content_types = E.fromstring(src.read('[Content_Types].xml'))
    styles = E.fromstring(src.read('word/styles.xml'))
    original_styles = [E.tostring(n) for n in styles]
    original_relationships = [E.tostring(n) for n in relationships]
    original_section = E.tostring(document_body.find('w:sectPr',NS))
    preserved_cover = [E.tostring(n) for n in paragraphs[:27]]

    # Change only the verified text slots on the retained report cover.
    paragraphs[10].findall('.//w:t',NS)[2].text = '机器级语言理解与二进制炸弹拆除'
    for index,value in [(17,'U202514828'),(18,'黄韦翔')]:
        paragraphs[index].findall('.//w:t',NS)[1].text = ' '+value+' '
    ts = paragraphs[24].findall('.//w:t',NS)
    for i,value in [(0,'2026 '),(2,'11 '),(4,'14 ')]: ts[i].text=value
    default = styles.xpath('./w:style[@w:type="paragraph"][@w:default="1"]/@w:styleId',namespaces=NS)[0]
    title = el('style',type='paragraph',styleId='Title')
    title.append(el('name',val='Title')); title.append(el('basedOn',val=default)); title.append(el('qFormat'))
    styles.append(title)
    paragraphs[4].find('w:pPr',NS).insert(0,el('pStyle',val='Title'))

    for child in list(document_body)[27:]:
        if child.tag != q('sectPr'): document_body.remove(child)
    records = []
    def add(node): records.append(node)
    def add_code(text): records.extend(code(text))
    def fig(name,number,caption): records.extend(picture(name,number,caption))
    def heading(text,page=False):
        node=task(text)
        if page: node.find('w:pPr',NS).append(el('pageBreakBefore'))
        add(node)
    def paras(values):
        for value in values:
            value=value.replace('special 的第8项','special中下标为8（从0计数）的字符串')
            value=value.replace('第7号字符','下标7（从0计数）处的字符')
            add(body(value))

    heading('一、实验目的与要求',page=True)
    add(body('通过逆向分析二进制炸弹的机器代码，理解字符串比较、循环、switch条件分支、递归调用、数组访问和链表操作的机器级表示，掌握反汇编、断点设置、寄存器与内存查看的方法。按任务书要求完成前三关，并进一步完成第四至第六关选做内容。'))
    add(body('使用学号U202514828，以-D U8编译。以下输入均经实际运行验证；完整程序六关通过并以0退出。'))
    answers=sections[0]['tables'][0]
    add(table(answers['headers'],answers['rows'],[1000,6660,1700],left_cols=(1,)))

    heading('二、实验环境与分析方法')
    add(body(sections[1]['paragraphs'][0]))
    add(body('bomb.c组织主流程；support.c提供读行、整数解析、字符串比较和失败处理；support.h定义链表结构；phases.o包含各关机器代码。保留原文件，在report_evidence中生成调试用bomb_U8。其SHA-256与给定bomb相同，本次编译结果与给定程序一致。'))
    add_code('# 在实验3目录的WSL终端中执行\ncd 实验3二进制炸弹破解_202610\ngcc -g -o ../report_evidence/bomb_U8 -D U8 bomb.c support.c phases.o\nobjdump -d ../report_evidence/bomb_U8')
    add(body('分析时先读main确认输入顺序，再结合反汇编确定成功分支，用GDB查看关键数据并验证。AT&T语法为“源、目的”；cmp按目的减源设置标志。整型或指针参数经RDI、RSI、RDX等寄存器传入，整数返回值在EAX。比例寻址中的4和8分别用于int数组与指针数组。'))
    add(body('未链接的phases.o存在重定位占位值，不能直接当作最终调用地址；可用readelf -rW查看重定位。下文0x19b4等数值为链接虚拟地址，PIE运行地址还需加装载基址。调试优先使用“函数名+偏移”断点，仅观察内存与寄存器，依据程序本身的约束推导输入。'))

    heading('三、实验记录与分析',page=True)
    heading('（1）第一关：字符串比较（必做）')
    paras(sections[3]['paragraphs'])
    add(sub('由汇编还原的等价伪代码'))
    add_code(sections[3]['code'].replace('/* 根据汇编还原的等价逻辑，非教师 phases.c 源码 */\n',''))
    fig('01_phase1_strings.png',1,'第一关：学号索引、实际比较目标与成功分支')
    add(body('图1中目标位于special+400，输入串与目标串一致；call后test与je对应“比较结果为0则通过”。此处的字符串表行宽由地址运算推得，而非由句子长度猜测。'))

    heading('（2）第二关：六个整数与循环（必做）',page=True)
    paras(sections[4]['paragraphs'][:3])
    add(sub('由汇编还原的等价伪代码'))
    add_code(sections[4]['code'])
    add(body('在*phase_2+0x32查看解析后的6个整数，在*phase_2+0x9c逐次观察循环比较。图2记录了i=2至5时当前项与前两项之和，四次均相等。'))
    fig('02_phase2_loop.png',2,'第二关：六个输入整数及四次循环的实际比较值')
    add(body('因此第二关输入为8 2 10 12 22 34。首两项取自学号，后四项由递推约束唯一确定。'))

    heading('（3）第三关：条件分支与跳转表（必做）',page=True)
    paras(sections[5]['paragraphs'])
    add(sub('实际反汇编中的跳转表寻址（节选）'))
    add_code('lea    0x0(,%rax,4),%rdx\nlea    0x85d(%rip),%rax       # 表基址0x23c8\nmov    (%rdx,%rax,1),%eax\ncltq\nlea    0x851(%rip),%rdx       # 同一表基址\nadd    %rdx,%rax\nnotrack jmp *%rax')
    add(table(['case']+[str(i) for i in range(10)],
              [['常数','2026','10','9','654','284','123','456','789','100','99']],
              [930]+[843]*10,left_cols=()))
    add(p('各case对应常数；本学号另受x=8约束，因此只能选择8 100。',size=10.5,after=100))
    fig('03_phase3_switch.png',3,'第三关：格式串、相对跳转表与case 8的目标指令')

    heading('（4）第四关：递归调用与路径编码（选做）',page=True)
    paras(sections[6]['paragraphs'])
    add(sub('由汇编还原的func4等价伪代码'))
    add_code(sections[6]['code'])
    fig('04_phase4_recursion.png',4,'第四关：四层递归的实际区间及返回值7')
    add(body('图4中递归区间依次为[0,14]、[8,14]、[12,14]、[14,14]，与连续右分支的推导相符；最后读取的两个输入为14与7，func4的实际返回值也为7。'))

    heading('（5）第五关：低四位索引与数组映射（选做）',page=True)
    paras(sections[7]['paragraphs'][:2])
    mapping=sections[7]['tables'][0]
    add(table(mapping['headers'],mapping['rows'],[2000,1900,2560,2900],left_cols=()))
    add(body(sections[7]['paragraphs'][2]))
    fig('05_phase5_array.png',5,'第五关：16字节映射数组、变换结果bruins及比较返回值0')
    add(sub('由汇编还原的变换过程'))
    add_code('char out[7];\nfor (int i = 0; i < 6; ++i)\n    out[i] = table[(unsigned char)input[i] & 0xf];\nout[6] = \'\\0\';\nif (strings_not_equal(out, "bruins")) explode_bomb();')

    heading('（6）第六关：链表结构与结点重排（选做）',page=True)
    paras(sections[8]['paragraphs'][:3])
    add(body('按结点值降序得到907、824、528、322、281、121，对应输入2 5 6 3 1 4。在*phase_6+0x46读取原结点，在*phase_6+0x146遍历实际重接后的链表，结果如下。'))
    fig('06_phase6_list.png',6,'第六关：原结点值与实际重排后的链表，末指针为NULL')

    heading('四、完整输入与运行结果',page=True)
    add(body('answers_all.txt第一行为学号，随后六关各占一行，文件末尾保留换行符。图7先显示完整输入文件，再直接执行./bomb_U8 answers_all.txt，记录了六关通过提示、最终祝贺信息和退出码0。'))
    fig('07_all_passed.png',7,'完整输入文件、六关全部通过与程序正常退出')
    add(body('main在第三关后提示实验已完成，但仍继续读取第四至第六关，没有在该提示之后return。本次提供完整六关输入，使程序执行到正常结束。第四关提示提到额外字符串，实际phase_4只解析两个整数，14 7即可满足其判断。'))
    add(body('输入文件、完整运行文本及调试结果保存在report_evidence中；本次验证没有改动phases.o，也没有跳过失败函数、改写返回值或修改判断分支。'))

    heading('五、调试要点与实验体会',page=True)
    add(sub('1 从机器指令恢复高级语言结构'))
    add(body('第一关的lea、移位和加法是在计算字符串表的行偏移；第二关的4倍寻址对应int数组；第三关的cltq说明跳转表中保存的是有符号32位偏移。分析时必须同时跟踪数据类型、地址计算和条件标志，才能还原正确逻辑。单看某个常数或跳转助记符不足以确定答案。'))
    add(body('第四关让我把递归参数、局部栈帧和返回值联系起来，路径编码在回退时逐层形成。第五关体现按位运算与数组索引的结合，字符低4位相同就可能得到相同映射。第六关则说明，链表顺序由next决定，结点地址的大小不能代替逻辑顺序；结构体偏移和指针宽度是理解汇编访存的基础。'))
    add(sub('2 用静态分析与动态观察相互验证'))
    add(body('我先沿比较与失败分支写出输入约束，再用断点验证目标字符串、循环值、跳转目标、递归返回值和重接后的链表。程序提示与实际实现不一致时，以格式串、解析返回值和比较指令为依据。完整运行证明答案能通过，各关中间状态进一步说明了通过的原因。'))
    add(body('调试还需要区分链接虚拟地址与PIE运行地址，并正确解释cmp的操作数顺序及有符号、无符号跳转。本次截图中的地址包含运行装载基址；使用函数名加偏移设置断点，可避免直接套用某次运行的绝对地址。'))
    add(sub('3 复现与验证材料'))
    add(body('report_evidence中的bomb_U8.asm保存完整反汇编，bomb_U8_symbols.txt保存符号表，phases_relocations.txt保存重定位表。00_environment.txt记录环境与校验值，02_run_all.txt记录完整运行输出，p1.gdb至p6.gdb及相应p1_gdb.txt至p6_gdb.txt记录截图所用的只读观察过程。screenshots保存7张原始运行截图。'))
    add_code('# 在实验3目录的WSL终端中复现构建及完整验证\nbash report_evidence/report_work/verify.sh\n# 查看某关的截图对应调试过程\ncd report_evidence\ngdb -q -batch -x p3.gdb ./bomb_U8')
    add(body('通过本实验，我把C语言中的控制结构和数据结构与机器指令对应起来，掌握了“反汇编提出约束、GDB核对状态、完整输入验证结果”的分析方法。后续阅读机器代码时，应先明确调用约定和数据布局，再判断每条分支的含义，逐步形成可解释、可复现的结论。'))

    insert_at=document_body.index(document_body.find('w:sectPr',NS))
    for i,node in enumerate(records): document_body.insert(insert_at+i,node)
    if not any(n.get('Extension')=='png' for n in content_types):
        E.SubElement(content_types,'{%s}Default'%CT,Extension='png',ContentType='image/png')
    assert [E.tostring(n) for n in styles][:-1] == original_styles
    assert [E.tostring(n) for n in relationships][:len(original_relationships)] == original_relationships
    assert E.tostring(document_body.find('w:sectPr',NS)) == original_section
    # Verify all untouched cover paragraph structures.
    for index in set(range(27))-{4,10,17,18,24}:
        assert E.tostring(paragraphs[index]) == preserved_cover[index], index
    changed={
        'word/document.xml':E.tostring(document,encoding='UTF-8',xml_declaration=True,standalone=True),
        'word/_rels/document.xml.rels':E.tostring(relationships,encoding='UTF-8',xml_declaration=True,standalone=True),
        '[Content_Types].xml':E.tostring(content_types,encoding='UTF-8',xml_declaration=True,standalone=True),
        'word/styles.xml':E.tostring(styles,encoding='UTF-8',xml_declaration=True,standalone=True),
    }
    with ZipFile(OUTPUT,'w') as out:
        for info in src.infolist(): out.writestr(deepcopy(info),changed.get(info.filename,src.read(info.filename)))
        for name,data in added_images.items(): out.writestr(name,data)
    with ZipFile(OUTPUT) as out:
        assert out.testzip() is None
        for name in src.namelist():
            if name not in changed: assert out.read(name)==src.read(name), name
        for figure in figures:
            embedded=out.read(f'word/media/experiment3_screenshot_{figure["number"]}.png')
            assert hashlib.sha256(embedded).hexdigest()==figure['sha256']
        fulltext=''.join(document_body.itertext())
        assert '汇编和C的混合编程及优化' not in fulltext
        assert len(document_body.findall('w:sectPr',NS))==1

assert hashlib.sha256(TEMPLATE.read_bytes()).hexdigest()==EXPECTED_TEMPLATE_HASH
for name,digest in source_hashes.items():
    assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==digest,name
audit={'output':str(OUTPUT),'template_sha256':EXPECTED_TEMPLATE_HASH,'figures':figures,
       'source_hashes':source_hashes,'preserved_original_members':True,
       'unchanged_template_parts':len(src.namelist())-4,'six_phases_passed':True,'exit_code':0}
(WORK/'build_audit.json').write_text(json.dumps(audit,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'output':str(OUTPUT),'bytes':OUTPUT.stat().st_size,'figures':len(figures)},ensure_ascii=False))

