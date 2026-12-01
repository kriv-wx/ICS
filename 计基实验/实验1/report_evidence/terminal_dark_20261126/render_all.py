from pathlib import Path
import json
import subprocess
import sys

WORK = Path(__file__).resolve().parent
reports = json.loads((WORK / 'inventory.json').read_text(encoding='utf-8'))
for report in reports:
    print(f"Rendering lab{report['lab']}", flush=True)
    subprocess.run([
        sys.executable, '-X', 'utf8', str(WORK / 'render_word.py'), report['output'],
        '--output_dir', str(WORK / 'rendered' / f"lab{report['lab']}"), '--emit_pdf',
    ], check=True)
    print(f"Finished lab{report['lab']}", flush=True)
