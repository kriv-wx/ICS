# 实验5报告模板执行约定

Reference: C:/Users/hwx/Desktop/计算机基础/计基实验/实验5/链接实验任务_实验报告_202604.docx

SHA256: 7771746dde41827cafc62e88c2317975bf36421799a6cb540ed1892d5a99e161

The reference supplies both the HUST report cover and the experiment requirements. Its four pages have been rendered and inspected in reference_render. The 25-slide 链接实验_操作指导.pptx was read as a supplementary task authority. This task continues the user's accepted lab report series, with actual execution screenshots and full answers.

## Preserved page system and parts

Preserve the final sectPr byte-for-byte: A4 portrait 11906 × 16838 twips; margins top/bottom 1440, left/right 1800; header 851, footer 992; one column; grid pitch 312. The template has one section and no active header/footer relationships. Preserve the university artwork, cover positioning, original direct typography, theme, font table, settings, numbering, custom XML, and every original embedded object. Do not add decorative rules or panels.

Direct body children 0–25 are the cover. Change only the class placeholder in child 16 to a blank, the student ID in 17 to U202514828, the name in 18 to 黄韦翔, and the date in 24 to 2026年11月15日. Teacher remains blank. Append a missing semantic Title style and apply it to the existing cover title in child 4 without changing direct appearance.

Preserve all requirement text in body children 26–82, including the prescribed tasks and commands. Pagination-only controls (widowControl, keepLines, heading keepNext) may prevent the original one-line orphan. Child 26 follows the cover using its native page flow; do not add an extra page break that leaves a blank page after the cover. These local paragraph-property additions do not change wording or fonts. Child indices refer to the original direct body sequence, which includes three bookmarkEnd nodes.

## Filled report slots

Fill the record slot beginning at child 83, replacing the instructional placeholder and blanks through child 86. Use the literal heading 三、实验记录及问题回答 with inherited list numbering removed. Fill the reflection slot at child 87 onward, retaining the final section. New content covers preparation, runtime output, all questions in tasks 1–5, build reproduction, PIC and shared code pages, and experiment reflections.

New body text follows the approved report series: black 11 pt 宋体, first-line indent 440 twips, 1.25 line spacing, 4 pt paragraph spacing. Task headings use black bold 12 pt 黑体, subheadings bold 11 pt 宋体. Commands and assembly use 9.5 pt Consolas with 宋体 CJK and single spacing. Numbered labels are plain text so they cannot inherit template numbering. Page breaks may group one or two figures with their analysis, with every caption kept with its image.

Twenty screenshots originate from actual WSL bash PTYs, rendered by xterm in an isolated browser and captured by Playwright. Store raw ANSI transcripts, exact commands, and image hashes. Embed screenshots at 14.5 cm width (maximum within the preserved 14.65 cm text area), preserve aspect ratio, center 10.5 pt captions, and supply meaningful alt text. No reconstructed terminal output is used in the report. The default immediate-binding observation and the explicitly linked lazy-binding observation are distinguished.

Tables are fixed-width 8306 twips with deliberate column widths, light-gray D9D9D9 borders, F2F2F2 header fill, repeated headers, no split rows, and 10.5 pt 宋体. No fixed row height.

## Data and preservation gates

All observed numbers must match report_evidence binaries and logs from the fresh run. Validate ELF fields and sample relocation arithmetic using metrics.json. Preserve original root files byte-for-byte using original_files.json. The original report and older evidence remain untouched.

Editable existing ZIP parts: word/document.xml; word/_rels/document.xml.rels (append image relationships); [Content_Types].xml (add PNG type only if absent); word/styles.xml (append Title only if absent). Every other original part remains identical, with twenty PNG parts added. Preserve original relationship and style nodes and exact section XML. Audit against template_package_inventory.json.

Render through canonical render_docx.py using the task-local render_word.py adapter. The authoritative Windows bundled runtime has no LibreOffice, so a separate hidden Word COM instance exports a read-only PDF; bundled Poppler performs rasterization. Do not use the user's desktop LibreOffice or close their Word session. Inspect every final page image at readable scale and correct overflow, clipped screenshots, isolated captions/headings, and awkward page breaks before delivery. QA PDF/PNGs remain internal; deliver only the final DOCX.
