from pathlib import Path
from zipfile import ZipFile
from lxml import etree as E
import hashlib,json,re
from pypdf import PdfReader

WORK=Path(__file__).resolve().parent
ROOT=WORK.parents[1]
OUT=ROOT/'实验1_数据表示和等效运算_实验报告书.docx'
NS={'w':'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
with ZipFile(WORK/'template.docx') as z: before=E.fromstring(z.read('word/document.xml'))
with ZipFile(OUT) as z:
    assert z.testzip() is None
    after=E.fromstring(z.read('word/document.xml'))
bp=before.findall('w:body/w:p',NS)
ap=after.findall('w:body/w:p',NS)
def txt(p):return ''.join(p.xpath('.//w:t/text()',namespaces=NS))
pt=[txt(p) for p in ap]
for i in range(27,82):
    assert E.tostring(bp[i])==E.tostring(ap[i]),('requirements changed',i)
source_counts={}
for rel in ['任务1/definition.h','任务1/pack.c','任务1/restore.c','任务1/main.c','任务2/main.c']:
    i=pt.index(rel)
    expected=(ROOT/rel).read_text(encoding='utf-8-sig').splitlines()
    assert pt[i+1:i+1+len(expected)]==expected,rel
    for p in ap[i+1:i+1+len(expected)]:
        assert p.xpath('string(w:pPr/w:spacing/@w:line)',namespaces=NS)=='240'
        assert p.xpath('string(w:r/w:rPr/w:sz/@w:val)',namespaces=NS)=='21'
        assert p.xpath('string(w:r/w:rPr/w:rFonts/@w:eastAsia)',namespaces=NS)=='宋体'
    source_counts[rel]=len(expected)
assert 'U202514828' in ''.join(pt) and '黄韦翔' in ''.join(pt)
run=(WORK/'task1_run.txt').read_text(encoding='utf-8')
gdb=(WORK/'task1_gdb.txt').read_text(encoding='utf-8')
expected_hex='68 75 61 6E 67 77 78 00 13 00 00 00 E0 41 76 65 72 79 20 67 6F 6F 64 00 7A 68 61 6E 67 00 16 00 00 00 C0 42 44 6F 20 61'
gdb_bytes=[]
for line in gdb.splitlines():
    if line.startswith('0x') and ':' in line:
        gdb_bytes += re.findall(r'0x([0-9a-fA-F]{2})\b',line.split(':',1)[1])
assert ' '.join(gdb_bytes[:40]).upper()==expected_hex
assert '总计比对 2568 组：一致 2568 组，不一致 0 组' in (WORK/'task2_run.txt').read_text(encoding='utf-8')
pdf=next((WORK/'final_render_v3').glob('*.pdf'))
reader=PdfReader(pdf)
page_summary=[{'page':i+1,'characters':len(p.extract_text()),'start':p.extract_text()[:100]} for i,p in enumerate(reader.pages)]
result={'output':str(OUT),'pages':len(reader.pages),'source_line_counts':source_counts,
        'requirements_unchanged':True,'complete_source_listings':True,'all_source_font_songti_10_5_single':True,
        'message_gdb_first40_matches':True,'task2_comparisons':2568,'task2_failures':0,
        'template_sha256':hashlib.sha256((WORK/'template.docx').read_bytes()).hexdigest(),
        'output_sha256':hashlib.sha256(OUT.read_bytes()).hexdigest(),'page_summary':page_summary}
(WORK/'verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({k:v for k,v in result.items() if k!='page_summary'},ensure_ascii=False,indent=2))
