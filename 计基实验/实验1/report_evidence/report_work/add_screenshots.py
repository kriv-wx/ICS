"""Patch only the affected OOXML parts of the user's latest saved report."""
from pathlib import Path
from copy import deepcopy
from zipfile import ZipFile
from lxml import etree as E
from PIL import Image
import json, hashlib

WORK=Path(__file__).resolve().parent
ROOT=WORK.parents[1]
SOURCE=WORK/'report_before_screenshots.docx'
OUTPUT=ROOT/'实验1_数据表示和等效运算_实验报告书_截图版.docx'
SHOTS=ROOT/'report_evidence/screenshots'
W='http://schemas.openxmlformats.org/wordprocessingml/2006/main'
R='http://schemas.openxmlformats.org/officeDocument/2006/relationships'
WP='http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing'
A='http://schemas.openxmlformats.org/drawingml/2006/main'
PIC='http://schemas.openxmlformats.org/drawingml/2006/picture'
PKG='http://schemas.openxmlformats.org/package/2006/relationships'
CT='http://schemas.openxmlformats.org/package/2006/content-types'
NS={'w':W,'r':R,'wp':WP,'a':A,'pic':PIC}
def q(tag):return '{%s}%s'%(W,tag)
def text(n):return ''.join(n.xpath('.//w:t/text()',namespaces=NS))
def el(tag,**atts):
    n=E.Element(q(tag))
    for k,v in atts.items():n.set(q(k),str(v))
    return n
def paragraph(s='',center=False,keep=False):
    p=el('p'); pp=el('pPr');p.append(pp)
    pp.append(el('snapToGrid',val=0))
    pp.append(el('spacing',before=0,after=70,line=300,lineRule='auto'))
    pp.append(el('jc',val='center' if center else 'left'))
    pp.append(el('ind',firstLine=0 if center else 420))
    pp.append(el('keepLines'))
    if keep: pp.append(el('keepNext'))
    r=el('r');rp=el('rPr');r.append(rp)
    rp.append(el('rFonts',ascii='宋体',hAnsi='宋体',eastAsia='宋体',cs='宋体'))
    rp.append(el('sz',val=21));rp.append(el('szCs',val=21));rp.append(el('color',val='000000'))
    t=el('t');t.set('{http://www.w3.org/XML/1998/namespace}space','preserve');t.text=s;r.append(t);p.append(r)
    return p
def replace_text(p,s):
    ts=p.xpath('.//w:t',namespaces=NS)
    assert ts
    ts[0].text=s
    for t in ts[1:]:t.text=''
def find_p(prefix):
    found=[p for p in document_body.findall('w:p',NS) if text(p).startswith(prefix)]
    assert len(found)==1,(prefix,len(found))
    return found[0]
def picture(file,number,caption,width_cm=16.5):
    image_file=SHOTS/file
    width,height=Image.open(image_file).size
    cx=round(width_cm*360000);cy=round(cx*height/width)
    rid='rIdRunScreenshot'+str(number)
    media='run_screenshot_'+str(number)+'.png'
    added_images['word/media/'+media]=image_file.read_bytes()
    rel=E.SubElement(relationships,'{%s}Relationship'%PKG)
    rel.set('Id',rid);rel.set('Type',R+'/image');rel.set('Target','media/'+media)
    p=paragraph('',center=True,keep=True)
    p.find('w:pPr/w:spacing',NS).set(q('after'),'0')
    # An inline drawing keeps the evidence and its caption in the main reading order.
    drawing=E.fromstring(f'''<w:drawing xmlns:w="{W}" xmlns:r="{R}" xmlns:wp="{WP}" xmlns:a="{A}" xmlns:pic="{PIC}">
      <wp:inline distT="0" distB="0" distL="0" distR="0">
        <wp:extent cx="{cx}" cy="{cy}"/>
        <wp:effectExtent l="0" t="0" r="0" b="0"/>
        <wp:docPr id="{1000+number}" name="Run screenshot {number}" descr="{caption}"/>
        <wp:cNvGraphicFramePr><a:graphicFrameLocks noChangeAspect="1"/></wp:cNvGraphicFramePr>
        <a:graphic><a:graphicData uri="{PIC}"><pic:pic>
          <pic:nvPicPr><pic:cNvPr id="0" name="{media}"/><pic:cNvPicPr><a:picLocks noChangeAspect="1" noChangeArrowheads="1"/></pic:cNvPicPr></pic:nvPicPr>
          <pic:blipFill><a:blip r:embed="{rid}"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill>
          <pic:spPr bwMode="auto"><a:xfrm><a:off x="0" y="0"/><a:ext cx="{cx}" cy="{cy}"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr>
        </pic:pic></a:graphicData></a:graphic>
      </wp:inline></w:drawing>''')
    run=p.find('w:r',NS)
    for t in run.findall('w:t',NS):run.remove(t)
    run.append(drawing)
    cap=paragraph(f'图{number}  {caption}',center=True)
    cap.find('w:pPr/w:spacing',NS).set(q('after'),'120')
    audit_figures.append({'number':number,'caption':caption,'source_png':str(image_file),'pixel_size':[width,height],
                         'width_cm':width_cm,'height_cm':cy/360000,'sha256':hashlib.sha256(image_file.read_bytes()).hexdigest()})
    return [p,cap]
def insert_before(anchor,nodes):
    i=document_body.index(anchor)
    for j,n in enumerate(nodes):document_body.insert(i+j,n)
def remove_between(start,end):
    i=document_body.index(start);j=document_body.index(end)
    for n in list(document_body)[i+1:j]:document_body.remove(n)

added_images={};audit_figures=[]
with ZipFile(SOURCE) as zin:
    original_xml=zin.read('word/document.xml')
    document=E.fromstring(original_xml);document_body=document.find('w:body',NS)
    relationships=E.fromstring(zin.read('word/_rels/document.xml.rels'))
    content_types=E.fromstring(zin.read('[Content_Types].xml'))
    # Replace two repeated data tables with one actual pack/restore runtime view.
    section3=find_p('3 运行结果与长度比较')
    section4=find_p('4 message前40字节与调试内存比较')
    remove_between(section3,section4)
    insert_before(section4,[
        paragraph('第0条姓名采用本人姓名的拼音缩写huangwx，分数为学号U202514828的末两位28。图1为程序重新运行的输出，包含压缩前记录、两种压缩函数的返回长度和解压后的全部5条记录。'),
        *picture('01_task1_pack_restore.png',1,'任务1 压缩前后长度及解压结果'),
        paragraph('两种压缩函数分别返回50字节和73字节，总长123字节；解压得到5人，各字段与输入一致。5条紧凑记录分别占24、26、24、22、27字节，起始偏移为0、24、50、74、96。'),
        paragraph('相较原结构数组的1080字节，紧凑表示少957字节，减少约88.61%。123字节是有效数据长度；message实际仍声明为2048字节，该比例不代表程序总分配内存降到123字节。'),
    ])
    # Show program hex dump and debugger memory in the same actual terminal session.
    section5=find_p('5 第0个学生分数的浮点编码')
    remove_between(section4,section5)
    insert_before(section5,[
        paragraph('图2上部为程序打印的message前40字节，下部为GDB在main.c第119行断点处执行x/40xb message等命令的结果。两者逐字节一致；图中$1、$2、$3依次为结构体大小216、数组大小1080和相邻元素地址差216，$4至$6为age、score、remark的偏移8、12、16。'),
        *picture('02_message_gdb.png',2,'message前40字节与GDB内存观察对照'),
        paragraph('偏移0至7为huangwx及终止符；8至9为年龄19的13 00；10至13为分数28的00 00 E0 41；14至23为very good及终止符。偏移24开始第1条记录，其年龄为16 00、分数为00 00 C0 42。调试内存地址仅表示本次运行的位置。'),
    ])
    # Replace the transcribed five-line encoding output with its actual runtime view.
    encoding_start=find_p('S | E')
    encoding_end=find_p('按公式(−1)^S')
    i=document_body.index(encoding_start);j=document_body.index(encoding_end)
    for n in list(document_body)[i:j]:document_body.remove(n)
    insert_before(encoding_end,picture('03_float_encoding.png',3,'score为28时的浮点编码和小端字节'))
    # Algorithms retain all actual operation counts; the run screenshot replaces the copied pass table.
    test_heading=find_p('2 自动对照测试与运行结果')
    examples_heading=find_p('3 典型结果与边界分析')
    nodes=list(document_body)
    between=nodes[document_body.index(test_heading)+1:document_body.index(examples_heading)]
    test_table=[n for n in between if n.tag==q('tbl')]
    assert len(test_table)==1
    document_body.remove(test_table[0])
    compilation=find_p('编译命令为gcc -std=c11 -O0 -g -fwrapv 任务2/main.c')
    replace_text(compilation,'编译命令为gcc -std=c11 -O0 -g -fwrapv 任务2/main.c -o task2。图4为12个受限函数与标准函数的自动对照结果：总计2568组，一致2568组，不一致0组。')
    insert_before(examples_heading,picture('04_task2_tests.png',4,'任务2 全部12个等效运算自动对照通过'))

    # Continue the source appendix after the short reflection instead of leaving most of a page empty.
    source_heading=find_p('五、源码')
    source_heading_properties=source_heading.find('w:pPr',NS)
    for forced_break in source_heading_properties.findall('w:pageBreakBefore',NS):
        source_heading_properties.remove(forced_break)

    if not any(n.get('Extension')=='png' for n in content_types):
        n=E.SubElement(content_types,'{%s}Default'%CT);n.set('Extension','png');n.set('ContentType','image/png')
    editable={
        'word/document.xml':E.tostring(document,encoding='UTF-8',xml_declaration=True,standalone=True),
        'word/_rels/document.xml.rels':E.tostring(relationships,encoding='UTF-8',xml_declaration=True,standalone=True),
        '[Content_Types].xml':E.tostring(content_types,encoding='UTF-8',xml_declaration=True,standalone=True),
    }
    with ZipFile(OUTPUT,'w') as zout:
        for item in zin.infolist():zout.writestr(deepcopy(item),editable.get(item.filename,zin.read(item.filename)))
        for name,data in added_images.items():zout.writestr(name,data)
    with ZipFile(OUTPUT) as z:
        assert z.testzip() is None
        for item in zin.infolist():
            if item.filename not in editable:assert z.read(item.filename)==zin.read(item.filename),item.filename
        assert E.tostring(document.find('.//w:body/w:sectPr',NS))==E.tostring(E.fromstring(original_xml).find('.//w:body/w:sectPr',NS))
    # Source listings and all original task requirements remain the latest saved version.
    old=E.fromstring(original_xml).find('w:body',NS)
    def descendants_from_heading(container,prefix):
        ns=list(container);i=next(i for i,n in enumerate(ns) if n.tag==q('p') and text(n).startswith(prefix));return ns[i:]
    old_code=descendants_from_heading(old,'五、源码')
    new_code=descendants_from_heading(document_body,'五、源码')
    assert text(old_code[0])==text(new_code[0])
    assert [E.tostring(x) for x in old_code[1:]]==[E.tostring(x) for x in new_code[1:]]
    old_reqs=old.findall('w:p',NS)
    new_reqs=document_body.findall('w:p',NS)
    assert [E.tostring(x) for x in old_reqs[:84]]==[E.tostring(x) for x in new_reqs[:84]]
    audit={'source':str(SOURCE),'output':str(OUTPUT),'changed_existing_parts':list(editable),
           'preserved_source_appendix':True,'preserved_requirements_and_cover':True,
           'added_images':audit_figures,'output_sha256':hashlib.sha256(OUTPUT.read_bytes()).hexdigest()}
    (WORK/'screenshots_audit.json').write_text(json.dumps(audit,ensure_ascii=False,indent=2),encoding='utf-8')
print(OUTPUT)
print('Inserted 4 actual runtime screenshots; preserved cover, requirements, and full source appendix.')
