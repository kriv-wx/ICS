# 实验2报告模板执行约定

Reference: C:/Users/hwx/Desktop/计算机基础/计基实验/实验2/计算机系统基础_实验任务书_2_汇编和C的混合编程及优化.docx

SHA256: 972f11fed7fbda58267d48452b00872066d03c1ae2b298c0e21e748fdba202f6

The read-only reference has 3 rendered pages and 1 portrait section. Reference PNGs and PDF are in `reference_render`; `template_package_inventory.json` and `template_styles.json` record package and style evidence.

## Page system and recurring elements

Preserve the section XML exactly: page 11906 × 16838 twips; margins top/bottom 1157, left/right 1123; header 851, footer 992; one column, no gutter; first-page header/footer suppressed with titlePg; footer page numbers use numberInDash beginning at 0. Keep the existing university image, cover, header rule, header text, footer fields, theme, custom XML and font table.

The cover uses the existing centered 42 pt bold 宋体 title, 18 pt labels and the source's underlined metadata fields. Source body content and purpose headings use the original 宋体 and 黑体 formatting. The rendered reference's second page contains all four task requirements; the final page contains expandable report slots.

## Editable slots and content flow

Stable locators use word/document.xml, direct w:body/w:p index (zero based) and verified text. Paragraph 17 is student ID U202514828; paragraph 18 is name 黄韦翔; paragraph 24 holds date 2026年11月14日. Professional class and teacher remain blank because no values are supplied. All other cover elements stay in place. Paragraph 4 may receive the semantic Title style, retaining all direct visual formatting. The styles part permits only appending the missing Title style; existing styles remain identical.

Paragraphs 27–52 contain experiment purposes and all four requirements and are preserve-only. Paragraph 53 is 三、实验记录及问题回答; retain its typography and start the completed records on a new page. Replace paragraphs 54–60 with four ordered task records. The combined task 2/3 source placeholder is intentionally split into separate task headings. Paragraph 61 is 四、体会; preserve it and fill following blank paragraphs with reflections. Keep the ending sectPr exactly.

New body text uses the source's 宋体 family, black, 11 pt, first-line indent 440 twips, 1.25 line spacing, 4 pt after. Task headings use bold 黑体 12 pt, subheadings bold 宋体 11 pt, kept with the next paragraph. Code uses 9.5 pt Consolas, 宋体 for CJK, single spacing. Every displayed code excerpt must match the original source or actual disassembly; omissions must be indicated or excerpts described in text. Complete source remains in 代码.

Screenshots are actual WSL PTY output captured in Chrome through xterm and Playwright. Use eight inline, aspect-preserving PNGs at 16.5 cm width, each kept with a centered 宋体 10.5 pt caption. Do not regenerate terminal text as a picture. Add meaningful alt descriptions and independent relationship IDs.

Tables are for data layout and numeric comparison, 9360 twips total width, fixed deliberate column grids, repeating header row, no splitting rows, light gray borders D9D9D9 and light gray header fill. Use 10.5 pt 宋体 and adequate cell padding. No callout boxes or new decorative components.

## Preservation and fidelity gates

Editable original ZIP parts: document.xml, document.xml.rels (add screenshot relationships only), [Content_Types].xml (PNG type only), styles.xml (Title style append only). Every other member must remain byte-for-byte equal to the reference. All existing relationships, original style nodes and sectPr remain unchanged. Preserve source code files byte-for-byte, recording hashes in the build audit. Retain reference hash and all original task requirements. Refresh fields by rendering with an isolated hidden Word instance without saving over the template. Render the final DOCX with canonical render_docx.py using the task-local Word PDF conversion adapter and bundled Poppler; visually inspect every page and compare unchanged cover/requirements positioning to the reference.
