from pathlib import Path
from zipfile import ZipFile
from lxml import etree
from hashlib import sha256
import json
from docx import Document
from pypdf import PdfReader

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent.parent / '计算机系统基础_实验任务书_1_数据表示和等效运算.docx'
REFERENCE = HERE / 'template.docx'
d = Document(REFERENCE)
ns = {'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
with ZipFile(REFERENCE) as z:
    inventory = [dict(path=i.filename, size=i.file_size, sha256=sha256(z.read(i.filename)).hexdigest(),
                      treatment='editable' if i.filename == 'word/document.xml' else 'preserve-only')
                 for i in z.infolist()]
    parts = {i['path']: i for i in inventory}
    document = etree.fromstring(z.read('word/document.xml'))
    pkg = {
        'reference': str(SOURCE), 'copy': str(REFERENCE),
        'reference_sha256': sha256(REFERENCE.read_bytes()).hexdigest(),
        'page_count': len(PdfReader(HERE / 'template_render' / 'template.pdf').pages),
        'section_count': len(d.sections),
        'inventory': inventory,
        'paragraphs': [dict(index=i, text=p.text, style=p.style.name,
                            pPr=etree.tostring(p._p.pPr,encoding='unicode') if p._p.pPr is not None else '',
                            runs=[dict(text=r.text, rPr=etree.tostring(r._r.rPr,encoding='unicode') if r._r.rPr is not None else '') for r in p.runs])
                        for i,p in enumerate(d.paragraphs)],
        'section_xml': [etree.tostring(s._sectPr,encoding='unicode') for s in d.sections],
        'feature_counts': {x:len(document.findall('.//w:'+x,ns)) for x in ['tbl','sdt','fldChar','instrText','drawing','pict','txbxContent','bookmarkStart','commentRangeStart']},
    }
    (HERE/'template_audit.json').write_text(json.dumps(pkg,ensure_ascii=False,indent=2),encoding='utf-8')

md = f'''# Experiment 1 retained template contract

## Reference and evidence

- Original retained reference: `{SOURCE}`
- Read-only working copy: `{REFERENCE}`
- SHA-256: `{pkg['reference_sha256']}`
- Original/reference render: `template_render/template.pdf` and `page-1.png` through `page-4.png`; all four pages visually inspected.
- Full exact XML role evidence, paragraph/run formatting, section XML and package hashes: `template_audit.json` beside this contract.
- 4 pages, 1 section. Source has no content controls, tables, comments or table styles in use; 1 inline school-name image on cover. Header/footer contain recurrent title and page numbering.

## Page system

- One A4 portrait section, `w:pgSz w:w="11906" w:h="16838"`, default single column.
- Margins in twips: top=1156, bottom=1156, left=1122, right=1122, header=851, footer=992, gutter=0.
- Section start NEW_PAGE, `titlePg` enabled, so cover has distinct empty header/footer; subsequent pages use supplied recurrent title header and centered page numbering format. Preserve all header/footer references and parts.
- Preserve section properties exactly; body expansion can produce additional pages.
- Cover's blank paragraph rhythm, image, 42pt bold Song title, 18pt course/experiment names, 14pt metadata lines and original underline fields stay in place.

## Typography and components

- All source paragraphs use Normal; distinct roles are direct-formatted. Normal font: Times New Roman for ASCII/hAnsi/cs, 宋体 for eastAsia; 10.5pt, fully justified, widowControl=0.
- Source first-page title is bold 宋体 42pt, centered, interspersed 22pt spaces. Retain its real runs and paragraph formatting.
- Main body original requirements use source font/runs, mostly 1.25 line spacing and first-line indentation. Preserve paragraphs 27 through 81 exactly.
- Later main headings 82, 87, 89: 黑体 14pt, bold, left, line spacing 1.25. Cloning these for any further equivalent heading is allowed.
- Task record labels 83 and 85: 黑体 12pt, bold, left, line spacing 1.25. Their wording may be kept; record content is inserted immediately after each.
- New prose may clone blank record slots 84/86/88 with 宋体 and Times New Roman 12pt or source Normal 10.5pt, explicit black text, line spacing 1.25. New numerical/record tables, if used, must fit the existing usable page width of 9662 twips, retain simple black borders, repeat header rows and avoid row splitting. This is an extension required by source field expansion, not a global redesign.
- Source listings requirement is single line spacing, 5号宋体=10.5pt. Clone slot 91/92 and set exact source font and single spacing, zero paragraph before/after, left aligned; source text must remain complete.
- No changes to headers, footers, numbering, existing image or relationships. All untouched parts preserve-only.

## Content flow and editable slots

Stable locator for each is `/w:document/w:body/w:p[n]` (XPath 1-based); the inventory's paragraph index is zero-based.

| Paragraph index | XPath p[n] | Purpose | Allowed change |
|---|---|---|---|
| 17 | p[18] | Student ID | Fill existing underlined blank with U202514828, retain label/underline/font |
| 18 | p[19] | Name | Fill existing underlined blank with 黄韦翔, retain label/underline/font |
| 16,19 | p[17],p[20] | Class and supervisor | Leave blank unless provided |
| 24 | p[25] | Date | Fill current report date only if root elects to, preserve formatting |
| 82 | p[83] | Record section heading | Preserve; optional page break before allowed to keep record section together |
| 84 | p[85] | Task 1 response slot | Replace/expand by cloned paragraphs/tables containing algorithm, output, sizes, 40 bytes, float encoding and layout answers |
| 86 | p[87] | Task 2 response slot | Replace/expand by cloned paragraphs/tables containing all 12 functions' principles, restrictions/counts, tests and results |
| 88 | p[89] | Reflection slot | Replace/expand by connected first-person paragraphs based on actual experiment |
| 90 | p[91] | Source listing instruction | Preserve or replace with concise source file listing introductory sentence |
| 91,92 | p[92],p[93] | Source listing slots | Replace/expand with complete source listings, 10.5pt 宋体 single line spacing |

- All capacity is expandable vertically; never shrink fonts to fit an artificial page count.
- Keep required numbered structure 一 through 五 and preserve original requirements.
- Root may set keep-with-next on section headings and add page breaks for complete source files to prevent stranded headings. These are localized flow changes necessary for filled content.
- No unsupported personal facts may be invented.

## Coverage and package preservation

- Entire document.xml text, runs and paragraph properties inventoried; header/footer and drawing relationships included in package inventory.
- Exact inventory is `template_audit.json` -> `inventory`: path, byte size, SHA-256 and treatment for every ZIP member.
- `word/document.xml` is editable. Every other package member is preserve-only, including `[Content_Types].xml`, relationships, styles, settings, numbering, all headers/footers, image, custom XML, and document properties. Prefer writing the document.xml part directly into a copied ZIP to prevent incidental rewrites.
- Source contains field instructions in footers; original Word COM PDF export computes displayed page numbers for QA without saving the DOCX. Preserve field XML in final DOCX. Do not save through Word or LibreOffice.

## Fidelity and shipping gates

- Retained original SHA-256 must remain equal to the value above; copied reference also unchanged.
- Exactly the intended cover text and record/source slots may change; requirements and preserved parts must match reference byte-for-byte.
- Section count and geometry must match reference. Cover and original header/footer remain visually source-derived.
- After build, run `render_word.py` using bundled Python, with a new output directory and `--emit_pdf`; this imports the canonical render_docx.py and only adapts PDF conversion to a separate hidden read-only Word COM instance (runtime has no bundled LibreOffice).
- Inspect every final page PNG. Pass requires no clipping, overlap, missing glyphs, incomplete source listing, broken tables, empty spill pages or stranded headings. Review actual rendered page numbers.
- Deliver final DOCX only; QA PDF/PNG/scripts stay internal.
'''
(HERE/'artifact.md').write_text(md,encoding='utf-8')
print(f"SHA256 {pkg['reference_sha256']} parts={len(inventory)} features={pkg['feature_counts']}")
