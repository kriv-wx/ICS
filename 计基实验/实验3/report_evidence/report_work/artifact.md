# 实验3报告模板执行约定

Reference: C:/Users/hwx/Desktop/计算机基础/计基实验/实验2/计算机系统基础_实验任务书_2_汇编和C的混合编程及优化.docx

SHA256: 972f11fed7fbda58267d48452b00872066d03c1ae2b298c0e21e748fdba202f6

The retained visual reference has three rendered pages and one portrait section. Its rendered pages were inspected in 实验2/report_evidence/report_work/reference_render. The lab 3 taskbook is the content authority: 实验3二进制炸弹破解_202610/2026年_计算机系统基础_实验任务书_3_机器级语言理解(二进制炸弹拆除).docx; SHA256 9a2ec24800ded44a22938c4b6ff7ae09d0395b6289326ec2575deaa2b9849ba8. Its two pages were rendered and inspected in taskbook_render. The lab 3 taskbook supplies requirements, with no report cover or fill-in report slots. Continuing the user's approved report series permits retaining the previous cover and visual system while replacing experiment-specific body content.

## Page system and recurring elements

Preserve sectPr byte-for-byte: page 11906 × 16838 twips; margins top/bottom 1157, left/right 1123; header 851, footer 992; one column, titlePg, footer numberInDash starting at 0. Preserve university image, cover furniture, original header text and rule, footer fields, theme, custom XML and font table. The preserved header rule belongs to the reference, rather than a newly added decoration.

## Editable slots

In word/document.xml direct body paragraph indices, zero based: paragraph 10 third text node changes experiment name to 机器级语言理解与二进制炸弹拆除; paragraph 17 second text node receives U202514828; paragraph 18 second text node receives 黄韦翔; paragraph 24 date fields receive 2026, 11, 14. Class and teacher stay blank. Paragraph 4 may receive a semantic Title style while keeping direct formatting. Existing styles stay identical; only the missing Title style may be appended.

Keep cover paragraphs 0–26 in place. The body from paragraph 27 onward is replaced with this experiment's purposes and requirements, environment and methods, six phase analyses, complete-run evidence, reproduction notes and reflections. The first three phases are identified as required and the last three as optional, in agreement with the taskbook. No experiment 2 task requirements belong in the new body. Each phase may start a new page for its explanation and screenshot. The final sectPr stays in place.

New body text follows the approved previous report: black 11 pt 宋体, 440 twip first-line indent, 1.25 line spacing, 4 pt after. Major/task headings use bold 12 pt 黑体, subheadings bold 11 pt 宋体 and keepNext. Code is 9.5 pt Consolas with 宋体 CJK, single spaced. Inferred pseudocode is explicitly distinguished from original source; actual assembly excerpts match the freshly linked binary. Full disassembly and read-only GDB scripts remain in report_evidence.

Seven inline runtime screenshots at 16.5 cm width, aspect ratio preserved, use centered 10.5 pt 宋体 captions and meaningful alt text. They show real WSL PTY output delivered through xterm to an isolated browser and captured with Playwright. No terminal text is reconstructed as an image. Relationship and drawing IDs are unique.

Tables use 9360 twips total width, fixed column widths, repeated header rows, no split rows, gray D9D9D9 borders, F2F2F2 header fill and 10.5 pt 宋体. No new decorative panels or horizontal rules.

## Preservation and fidelity gates

Editable original ZIP parts: word/document.xml; word/_rels/document.xml.rels, adding screenshot relationships; [Content_Types].xml, adding PNG type only; word/styles.xml, appending Title only. Preserve every other original part byte-for-byte. Record comparisons against template_package_inventory.json, keep original relationship/style nodes identical and section XML exact. Preserve all nine original experiment 3 files using source_hashes.json and verify both reference and taskbook hashes before delivery.

Use canonical render_docx.py through render_word.py, an isolated hidden Word PDF-export adapter, and bundled Poppler. Do not use desktop LibreOffice. Word updates the exported page fields without saving the reference or final DOCX. Inspect every final page PNG, compare retained cover geometry and recurring header/footer positioning with the reference, and fix all clipping, overflow, broken captions or tables. Deliver only the final DOCX; QA PDFs and images remain internal.
