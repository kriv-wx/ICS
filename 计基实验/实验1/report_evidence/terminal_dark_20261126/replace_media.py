from pathlib import Path
from zipfile import ZipFile
from copy import deepcopy
from PIL import Image, ImageChops
import hashlib
import json

WORK = Path(__file__).resolve().parent
reports = json.loads((WORK / 'inventory.json').read_text(encoding='utf-8'))
sha = lambda data: hashlib.sha256(data).hexdigest()
audits = []
for report in reports:
    replacements = {}
    figures = []
    for fig in report['figures']:
        original = Image.open(fig['source_png']).convert('RGB')
        white = Image.open(fig['white_png']).convert('RGB')
        dark = Image.open(fig['dark_png']).convert('RGB')
        assert original.size == white.size == dark.size == tuple(fig['pixels'])
        assert sha(Path(fig['source_png']).read_bytes()) == fig['source_sha256']
        assert sha(Path(fig['ansi']).read_bytes()) == fig['ansi_sha256']
        # Replaying in the original theme must reproduce every glyph at the
        # original location. Tiny antialiasing rounding varies by Chrome build.
        mask = lambda im: im.convert('L').point(lambda p: 255 if p < 150 else 0)
        assert ImageChops.difference(mask(original), mask(white)).getbbox() is None, fig['name']
        diff = ImageChops.difference(original, white)
        assert max(c[1] for c in diff.getextrema()) <= 5, (fig['name'], diff.getextrema())
        assert dark.getpixel((4, 82)) == (12, 12, 12)
        data = Path(fig['dark_png']).read_bytes()
        replacements[fig['member']] = data
        figures.append({'member': fig['member'], 'name': fig['name'], 'pixels': fig['pixels'],
                        'original_sha256': fig['source_sha256'], 'dark_sha256': sha(data),
                        'same_glyphs_and_positions': True, 'ansi_unchanged': True})
    output = Path(report['output'])
    output.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(report['backup']) as source:
        with ZipFile(output, 'w') as dest:
            dest.comment = source.comment
            for item in source.infolist():
                dest.writestr(deepcopy(item), replacements.get(item.filename, source.read(item.filename)))
        with ZipFile(output) as result:
            assert result.testzip() is None
            assert source.namelist() == result.namelist()
            changed = [name for name in source.namelist() if source.read(name) != result.read(name)]
            assert set(changed) == set(replacements)
            assert all(name.startswith('word/media/') and name.endswith('.png') for name in changed)
            for name in source.namelist():
                if name not in replacements:
                    assert source.read(name) == result.read(name), name
    audits.append({'lab': report['lab'], 'output': str(output), 'target': report['target'],
                   'source_sha256': report['source_sha256'], 'output_sha256': sha(output.read_bytes()),
                   'changed_parts': changed, 'figures': figures,
                   'all_other_zip_parts_byte_identical': True})
    print(f"lab{report['lab']}: {len(changed)} PNG replacements; every other part byte-identical")
(WORK / 'replacement_audit.json').write_text(json.dumps(audits, ensure_ascii=False, indent=2), encoding='utf-8')
