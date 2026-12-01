from pathlib import Path
from copy import deepcopy
from zipfile import ZipFile
from lxml import etree as E
import hashlib, json

ROOT = Path(__file__).resolve().parents[2]
WORK = Path(__file__).resolve().parent
TEMPLATE = WORK / 'template.docx'
OUT = ROOT / '实验1_数据表示和等效运算_实验报告书.docx'
W = 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'
NS = {'w': W}
def q(s): return '{%s}%s' % (W,s)
def el(tag, **attrs):
    n=E.Element(q(tag))
    for k,v in attrs.items(): n.set(q(k),str(v))
    return n

def para(text='', size=10.5, bold=False, font='宋体', before=0, after=70,
         first=0, keep=False, page=False, single=False, align='left'):
    p=el('p'); pp=el('pPr'); p.append(pp)
    pp.append(el('snapToGrid',val=0))
    pp.append(el('spacing',before=before,after=after,line=240 if single else 300,lineRule='auto'))
    pp.append(el('ind',firstLine=first,left=0,right=0))
    pp.append(el('jc',val=align)); pp.append(el('widowControl'))
    if keep: pp.append(el('keepNext'))
    pp.append(el('keepLines'))
    if page: pp.append(el('pageBreakBefore'))
    r=el('r'); rp=el('rPr'); r.append(rp)
    rp.append(el('rFonts',ascii=font,hAnsi=font,eastAsia=font,cs=font))
    rp.append(el('sz',val=int(size*2))); rp.append(el('szCs',val=int(size*2)))
    rp.append(el('color',val='000000'))
    if bold: rp.append(el('b'))
    t=el('t'); t.set('{http://www.w3.org/XML/1998/namespace}space','preserve'); t.text=text
    r.append(t); p.append(r); return p

def h(text,page=False): return para(text,size=12,bold=True,before=120,after=80,keep=True,page=page)
def body(text): return para(text,first=420)
def code(text): return para(text,size=10.5,after=0,single=True)
def block(text): return [code(line) for line in text.splitlines()]

def table(headers, rows, widths):
    t=el('tbl'); pr=el('tblPr'); t.append(pr)
    pr.append(el('tblW',w=sum(widths),type='dxa'))
    pr.append(el('tblLayout',type='fixed'))
    borders=el('tblBorders')
    for tag in ['top','left','bottom','right','insideH','insideV']:
        borders.append(el(tag,val='single',sz=4,color='808080'))
    pr.append(borders)
    margins=el('tblCellMar')
    for tag,n in [('top',65),('bottom',65),('left',85),('right',85)]: margins.append(el(tag,w=n,type='dxa'))
    pr.append(margins)
    grid=el('tblGrid')
    for width in widths: grid.append(el('gridCol',w=width))
    t.append(grid)
    for i,row in enumerate([headers]+rows):
        tr=el('tr'); trpr=el('trPr'); trpr.append(el('cantSplit'))
        if i==0: trpr.append(el('tblHeader'))
        tr.append(trpr)
        for txt,width in zip(row,widths):
            tc=el('tc'); tcp=el('tcPr'); tcp.append(el('tcW',w=width,type='dxa'))
            tcp.append(el('vAlign',val='center'))
            if i==0: tcp.append(el('shd',fill='F2F2F2',val='clear'))
            tc.append(tcp)
            tc.append(para(str(txt),size=10.5,bold=i==0,after=0,single=True))
            tr.append(tc)
        t.append(tr)
    return t

TASK1=[]
def a(n): TASK1.append(n)
a(h('1 实验环境与编译运行'))
a(body('实验于2026年11月14日在本机WSL2的Linux x86-64环境验证，编译器为GCC 15.2.0，调试器为GDB 17.1。该环境中char、short、int、float分别占1、2、4、4字节，数值采用小端存储，float采用IEEE 754单精度格式。任务1由main.c、pack.c、restore.c和definition.h组成，分别负责调用与显示、两种压缩、解压和接口定义。'))
a(body('采用下列命令构建并运行。-O0便于观察内存和对应源码；-fwrapv明确有符号加法的回绕行为，-fno-strict-aliasing用于当前按地址转换的实验写法。'))
TASK1 += block('gcc -std=c11 -O0 -g -fwrapv -fno-strict-aliasing \\\n    任务1/main.c 任务1/pack.c 任务1/restore.c -o task1\n./task1')
a(h('2 紧凑存储格式与算法思想'))
a(body('每条记录依次写入name字符串及终止符、2字节age、4字节score、remark字符串及终止符。字符串只保留strlen+1字节，不复制固定数组中的空闲部分；不复制结构体对齐填充。记录长度为strlen(name)+1+2+4+strlen(remark)+1，记录之间紧接排列。'))
a(body('逐字节函数通过char指针依次写入所有字段。对于short和float，先取得对象的字节地址，再分别复制2字节和4字节。整体函数以strcpy写入两个字符串，以*(short*)buf=s[i].age和*(float*)buf=s[i].score各一条语句写入数值，并移动写指针。两个函数都返回写指针与起始地址之差。'))
TASK1 += block('len1 = pack_student_bytebybyte(old_s, 2, message);\nlen2 = pack_student_whole(old_s + 2, 3, message + len1);\nn = restore_student(message, len1 + len2, new_s);')
a(body('主程序仅调用一次逐字节压缩函数处理前2人，仅调用一次整体压缩函数处理后3人。解压函数不预先使用人数N，而是依据buf、len、s顺序读取字段；遇到字符串终止符即可确定下一字段位置，每完成一条记录使人数加1，直至读取完len字节，返回实际人数。'))
a(h('3 运行结果与长度比较'))
a(body('第0条姓名采用本人姓名的拼音缩写huangwx，分数为学号U202514828的末两位28。输入及解压后的5条记录如下，两次打印的姓名、年龄、分数和备注逐项一致。'))
a(table(['序号','姓名','年龄','分数','备注','字节数'],[
    ['0','huangwx','19','28','very good','24'],
    ['1','zhang','22','96','Do a good job','26'],
    ['2','wangwu','23','64','just so so','24'],
    ['3','lisi','19','32.25','be careful','22'],
    ['4','nl234','25','1234.5','this is a test','27'],
], [600,1450,650,1000,3200,900]))
a(body('5条紧凑记录分别为8+2+4+10=24、6+2+4+14=26、7+2+4+11=24、5+2+4+11=22、6+2+4+15=27字节。它们在message中的起始偏移依次为0、24、50、74、96，最终写指针停在偏移123。'))
a(table(['项目','实测结果'],[
    ['sizeof(struct student)','216字节'],['sizeof(old_s)','1080字节'],
    ['pack_student_bytebybyte返回值','50字节'],['pack_student_whole返回值','73字节'],
    ['total_len与解压人数','123字节；5人'],['数据长度减少','1080−123=957字节，减少约88.61%']
],[4200,3600]))
a(body('123字节表示紧凑格式的有效数据长度，为原结构数组长度的约11.39%。message实际仍声明为2048字节，因此该比例衡量数据表示的紧凑程度，不代表程序实际分配的缓冲区总量减少到123字节。'))
a(h('4 message前40字节与调试内存比较'))
a(body('程序按十六进制输出的前40字节如下。左侧为相对message首地址的十进制偏移。第0条记录占偏移0至23，第1条从偏移24开始。'))
TASK1 += block('00  68 75 61 6E 67 77 78 00 13 00 00 00 E0 41 76 65\n16  72 79 20 67 6F 6F 64 00 7A 68 61 6E 67 00 16 00\n32  00 00 C0 42 44 6F 20 61')
a(body('在完成压缩和解压后，于main.c第119行设置断点，执行x/40xb message。GDB显示message首地址为0x7fffffffd8c0，内存内容如下；与程序输出逐字节一致。调试地址仅表示本次运行的位置。'))
TASK1 += block('0x7fffffffd8c0: 68 75 61 6E 67 77 78 00\n0x7fffffffd8c8: 13 00 00 00 E0 41 76 65\n0x7fffffffd8d0: 72 79 20 67 6F 6F 64 00\n0x7fffffffd8d8: 7A 68 61 6E 67 00 16 00\n0x7fffffffd8e0: 00 00 C0 42 44 6F 20 61')
a(body('偏移0至7为huangwx和终止符；8至9为age=19的13 00；10至13为score=28的00 00 E0 41；14至23为very good和终止符。偏移24至29为zhang及终止符，30至31为22的16 00，32至35为96的00 00 C0 42，36至39为备注开头Do a。'))
a(h('5 第0个学生分数的浮点编码'))
a(body('28的二进制为11100，规格化后为1.11×2⁴。符号位S=0；实际指数为4，加偏置127得到阶码E=131，即10000011；隐含的最高位1不存储，23位尾数字段为11000000000000000000000，即0x600000。'))
TASK1 += block('S | E        | M\n0 | 10000011 | 11000000000000000000000\n完整编码：01000001111000000000000000000000\n十六进制：0x41E00000\n低地址至高地址：00 00 E0 41')
a(body('按公式(−1)^S×(1+M/2²³)×2^(E−127)，可还原为1.75×16=28。程序提取到的S、E、M以及调试观察的字节均与推导一致。压缩记录中的score位于偏移10至13；原结构体中的score位于偏移12至15，两处字节相同，但地址偏移不同。'))
a(h('6 结构数组与各数据类型的存放规律'))
a(table(['成员','相对偏移','长度','第0条的表示或作用'],[
    ['name','0','8','68 75 61 6E 67 77 78 00'],
    ['age','8','2','13 00，即19'],['填充','10','2','为后面的float对齐'],
    ['score','12','4','00 00 E0 41，即28.0f'],
    ['remark','16','200','very good及终止符，后面为未用容量'],
],[1450,1050,850,4450]))
a(body('结构体成员按声明顺序排列，age结束于偏移9，随后插入2字节填充，使score从4的倍数偏移12开始。remark占偏移16至215，结构体总长216字节。数组元素连续等距存放，第i个元素地址为基址加216×i；GDB实测相邻元素地址之差为216。'))
a(body('char数组逐字节连续存放，字符串以空字符结束；多字节数值的小端存放表现为低有效字节处于低地址。short的19为13 00，float的28.0为00 00 E0 41。字符串终止符后的容量和结构体填充不属于需要还原的字段内容，验证解压结果应比较各字段，而不是对整个结构体做memcmp。'))

TASK2=[]
def b(n): TASK2.append(n)
b(h('1 等效运算的算法思想'))
b(body('任务2按32位补码整数和算术右移模型实现。以下次数按源码中实际使用的运算符出现次数统计，不计赋值、类型转换和常量；所有规定了次数上限的函数均满足要求。addOK按本任务书的定义，在发生溢出时返回1，未溢出时返回0。'))
algorithms=[
('absVal','令s=x>>31，非负数的s为0，负数的s为全1。返回(x+s)^s，分别得到原值或补码取负结果。共3次运算，不超过10次。'),
('negate','利用补码关系−x=~x+1，不使用负号，共2次运算。'),
('bitAnd','由德摩根律得到~(~x | ~y)，仅使用~和|，共4次运算。'),
('bitOr','由德摩根律得到~(~x & ~y)，仅使用~和&，共4次运算。'),
('bitXor','异或对应“x与y中恰有一位为1”。将(x & ~y) | (~x & y)中的或运算改写，得到~( ~(x & ~y) & ~(~x & y) )，仅使用~和&，共8次运算。'),
('isTmax','检验!(~x ^ (x+1))。最大正整数和−1均满足该等式，再以!!~x排除−1，最后按位与合并结果，共8次运算，使用的运算符均在允许范围内。'),
('bitCount','使用0x55555555、0x33333333、0x0F0F0F0F、0x00FF00FF、0x0000FFFF作掩码，按2、4、8、16、32位分组逐级累加。每级含2次&、1次>>和1次+，5级共20次，不超过40次。源码注释中的25次为误计。'),
('bitMask','lo=~0u<<lowbit，hi=(~0u<<highbit)<<1，返回lo^hi，得到闭区间[lowbit,highbit]内全1的掩码。分两次左移避免highbit=31时单次移位32位，共6次，不超过16次。有效输入为0≤lowbit≤highbit≤31。'),
('addOK','计算sum=x+y，分别右移31位得到sx、sy、ss。~(sx^sy)表示两加数同号，sx^ss表示结果变号，返回!!(~(sx^sy)&(sx^ss))。共10次，不超过20次。'),
('byteSwap','将n、m各左移3位转换为位偏移，右移并与0xFF提取两字节，异或得差异diff，再将diff移回两个位置并与原值异或。共11次，不超过25次；n=m时diff=0，原值保持不变。'),
('bang','当x非零时，x与~x+1至少有一个最高位为1；按位或后算术右移31位，非零得到−1、零得到0，再加1得到逻辑非。表达式为((x | (~x+1))>>31)+1，共5次，不超过12次。'),
('bitParity','依次将x与右移16、8、4、2、1位的值异或折叠，再与1取得最低位。共11次，不超过20次。32位总数为偶数，因此0的个数与1的个数具有相同奇偶性。')]
for i,(name,desc) in enumerate(algorithms,1):
    b(para(f'{i}  {name}',bold=True,before=70,after=30,keep=True))
    b(body(desc))
b(h('2 自动对照测试与运行结果'))
b(body('每个受限函数均有对应标准函数：直接使用算术、逻辑运算或循环实现同一功能。ck比较两者返回值，累计通过与失败次数，发现差异时输出函数、参数和两个结果。测试数据覆盖零、正负整数、最大最小整数、交替位模式与单字节边界。'))
b(body('基础整数集共20个值：0、1、2、3、5、7、255、256、12345、−1、−2、−3、−12345、0x7FFFFFFF、0x80000000、0x55555555、0xAAAAAAAA、0x0F0F0F0F、0xDEADBEEF、0x01010101。单参数函数各测试20组；二元整数函数覆盖20×20组；bitMask遍历全部528个有效区间；byteSwap覆盖20个整数与4×4种位置组合。'))
b(table(['函数','对照组数','结果','实际运算次数与上限'],[
    ['absVal','20','通过','3 / 10'],['negate','20','通过','2 / 未规定'],
    ['bitAnd','400','通过','4 / 未规定'],['bitOr','400','通过','4 / 未规定'],
    ['bitXor','400','通过','8 / 未规定'],['isTmax','20','通过','8 / 未规定'],
    ['bitCount','20','通过','20 / 40'],['bitMask','528','通过','6 / 16'],
    ['addOK','400','通过','10 / 20'],['byteSwap','320','通过','11 / 25'],
    ['bang','20','通过','5 / 12'],['bitParity','20','通过','11 / 20'],
    ['合计','2568','全部通过','不一致0组'],
],[1800,1500,1500,3000]))
b(body('编译命令为gcc -std=c11 -O0 -g -fwrapv 任务2/main.c -o task2。实际运行最终输出“总计比对2568组：一致2568组，不一致0组”，12个函数均与对应标准函数一致。'))
b(h('3 典型结果与边界分析'))
b(table(['调用或输入','结果'],[
    ['absVal(−12345)；negate(12345)','12345；−12345'],
    ['bitAnd(0x55555555,0xAAAAAAAA)','0x00000000'],
    ['同上两数的bitOr、bitXor','均为0xFFFFFFFF'],
    ['isTmax(0x7FFFFFFF)；isTmax(−1)','1；0'],
    ['bitCount(0)；bitCount(−1)','0；32'],
    ['bitMask(5,3)；bitMask(31,0)','0x00000038；0xFFFFFFFF'],
    ['addOK(0x7FFFFFFF,1)；addOK(−1,1)','1；0'],
    ['byteSwap(0x12345678,1,3)','0x56341278'],
    ['byteSwap(0xDEADBEEF,0,2)','0xDEEFBEAD'],
    ['bang(0)；bang(3)','1；0'],
    ['bitParity(5)；bitParity(7)','0；1'],
],[5000,2800]))
b(body('表中包含典型输入的结果说明；自动对照的2568组按上述固定整数集和参数范围统计，不表示穷举所有32位整数。INT_MIN的数学绝对值2147483648无法由32位有符号int表示；本次回绕模型下absVal和negate对它都保留0x80000000位模式，不能据此认为得到了可表示的正绝对值。'))
b(body('本次结果与32位补码、负数算术右移及GCC的编译条件有关。-fwrapv明确了有符号加减的回绕，但byteSwap中可能移入符号位的有符号左移，以及部分无符号到有符号转换，仍依赖实现规则。若迁移到不同平台或优化配置，应进一步以无符号中间量和更明确的边界条件验证。'))

REFLECTIONS=[
    body('通过两种压缩函数和GDB观察，我理解了字段值与内存布局的区别。sizeof包含固定数组的空闲容量和结构体填充，不能等同于有效信息长度。由28.0的编码与内存字节对照，我也掌握了浮点位编码和小端字节序的区别。'),
    body('位运算使我掌握了符号掩码、德摩根律、分组累加和异或折叠的方法。2568组自动对照提高了验证效率，但仍须检查允许的运算符、实际次数及边界条件，不能只看普通输入的结果。'),
    body('当前程序针对本机和合法输入。整体写入可能未对齐，工程中宜采用memcpy；解压外部数据时还应检查字符串长度、剩余字节和输出容量。位运算应明确整数位宽、INT_MIN、溢出和移位规则，迁移平台后需重新验证。')
]

def fill_slot(p,text):
    ts=p.findall('.//w:t',NS)
    if ts:
        ts[0].text=text
        for t in ts[1:]: t.text=''
    else:
        p.append(para(text)[-1])

with ZipFile(TEMPLATE) as zin:
    raw=zin.read('word/document.xml'); root=E.fromstring(raw); body_xml=root.find('w:body',NS)
    ps=body_xml.findall('w:p',NS)
    assert ''.join(ps[82].itertext()).find('三、实验记录')>=0
    for idx,value in [(17,'U202514828'),(18,'黄韦翔')]:
        ts=ps[idx].findall('.//w:t',NS)
        ts[1].text=' '+value+' '
    ts=ps[24].findall('.//w:t',NS)
    for i,value in [(0,'2026 '),(2,'11 '),(4,'14 ')]: ts[i].text=value
    # Keep source title's visual formatting while marking its semantic title role.
    pp=ps[4].find('w:pPr',NS); pp.insert(0,el('pStyle',val='Title'))
    for idx in [82,85,87,89]:
        pp=ps[idx].find('w:pPr',NS)
        pp.append(el('keepNext'))
        if idx in [82,89]: pp.append(el('pageBreakBefore'))
    # Insert each complete answer into its existing blank slot.
    replacements={84:TASK1,86:TASK2,88:REFLECTIONS}
    for idx,nodes in replacements.items():
        position=body_xml.index(ps[idx]); body_xml.remove(ps[idx])
        for k,n in enumerate(nodes): body_xml.insert(position+k,n)
    # Fully reproduce all five source files with mandated 10.5 pt Songti and single spacing.
    appendix=[]
    for label,rel in [('任务1 头文件','任务1/definition.h'),('任务1 压缩函数','任务1/pack.c'),
                      ('任务1 解压函数','任务1/restore.c'),('任务1 主程序','任务1/main.c'),
                      ('任务2 等效运算与自动测试','任务2/main.c')]:
        appendix.append(h(label))
        appendix.append(para(rel,size=10.5,after=60,keep=True))
        source_lines=(ROOT/rel).read_text(encoding='utf-8-sig').splitlines()
        source_paras=[code(line) for line in source_lines]
        for k,p in enumerate(source_paras[:-1]):
            if source_lines[k+1]=='}': p.find('w:pPr',NS).append(el('keepNext'))
        appendix += source_paras
    position=body_xml.index(ps[91]); body_xml.remove(ps[91]); body_xml.remove(ps[92])
    for k,n in enumerate(appendix): body_xml.insert(position+k,n)
    output_xml=E.tostring(root,encoding='UTF-8',xml_declaration=True,standalone=True)
    with ZipFile(OUT,'w') as zout:
        for item in zin.infolist():
            zout.writestr(deepcopy(item),output_xml if item.filename=='word/document.xml' else zin.read(item.filename))
    untouched=[]
    with ZipFile(OUT) as check:
        for item in zin.infolist():
            if item.filename!='word/document.xml':
                assert check.read(item.filename)==zin.read(item.filename),item.filename
                untouched.append(item.filename)
        tree=E.fromstring(check.read('word/document.xml'))
        assert E.tostring(tree.find('.//w:body/w:sectPr',NS))==E.tostring(E.fromstring(raw).find('.//w:body/w:sectPr',NS))
    (WORK/'build_audit.json').write_text(json.dumps({'output':str(OUT),'preserved_parts':untouched,
        'source_sha256':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in [ROOT/'任务1/definition.h',ROOT/'任务1/pack.c',ROOT/'任务1/restore.c',ROOT/'任务1/main.c',ROOT/'任务2/main.c']}},ensure_ascii=False,indent=2),encoding='utf-8')
print(OUT)
print('All package parts except word/document.xml preserved byte-for-byte.')
