from pathlib import Path
from zipfile import ZipFile
from io import BytesIO
from PIL import Image
import hashlib
import json
import re
import shutil

WORK = Path(__file__).resolve().parent
ROOT = WORK.parents[2]
NAMES = {
    1: '实验1_数据表示和等效运算_实验报告书_截图版.docx',
    2: '实验2_汇编和C的混合编程及优化_实验报告书.docx',
    3: '实验3_机器级语言理解与二进制炸弹拆除_实验报告书.docx',
    5: '实验5_ELF文件与程序链接_实验报告书.docx',
}
sha = lambda data: hashlib.sha256(data).hexdigest()
reports = []
for lab, name in NAMES.items():
    folder = ROOT / f'实验{lab}'
    shots = folder / 'report_evidence' / 'screenshots'
    target = folder / name
    backup = WORK / 'originals' / f'lab{lab}' / name
    backup.parent.mkdir(parents=True, exist_ok=True)
    if not backup.exists():
        shutil.copy2(target, backup)
    assert backup.read_bytes() == target.read_bytes(), 'Report changed since staging'
    manifest = json.loads((shots / 'capture_manifest.json').read_text(encoding='utf-8'))
    by_hash = {sha((shots / (x['name'] + '.png')).read_bytes()): x for x in manifest['figures']}
    figures = []
    with ZipFile(backup) as z:
        for member in z.infolist():
            if not member.filename.startswith('word/media/') or member.is_dir():
                continue
            data = z.read(member.filename)
            digest = sha(data)
            if digest not in by_hash:
                continue
            fig = dict(by_hash[digest])
            raw = shots / (fig['name'] + '.ansi.txt')
            transcript = raw.read_bytes().decode('utf-8')
            prompts = re.findall(r'\x1b\[\?2004h([^\r\n\x1b]*)', transcript)
            assert prompts and prompts[-1].endswith('$ ')
            outdir = WORK / 'screenshots' / f'lab{lab}'
            outdir.mkdir(parents=True, exist_ok=True)
            fig.update({
                'lab': lab,
                'member': member.filename,
                'source_png': str(shots / (fig['name'] + '.png')),
                'source_sha256': digest,
                'ansi': str(raw),
                'ansi_sha256': sha(raw.read_bytes()),
                'initial_prompt': prompts[-1],
                'pixels': list(Image.open(BytesIO(data)).size),
                'white_png': str(outdir / (fig['name'] + '.white.png')),
                'dark_png': str(outdir / (fig['name'] + '.png')),
            })
            figures.append(fig)
    assert len(figures) == len(manifest['figures'])
    reports.append({
        'lab': lab, 'target': str(target), 'backup': str(backup),
        'source_sha256': sha(backup.read_bytes()),
        'capture_script': str(shots / 'capture_terminal.cjs'),
        'output': str(WORK / 'revised' / f'lab{lab}' / name),
        'figures': figures,
    })
(WORK / 'inventory.json').write_text(json.dumps(reports, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps({str(r['lab']): len(r['figures']) for r in reports}, ensure_ascii=False))
