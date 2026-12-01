"""Use the canonical DOCX renderer with Word PDF export on Windows.

This runtime has no bundled LibreOffice. A separate hidden Word COM instance
exports a read-only document; the canonical renderer and bundled Poppler do
all remaining rasterization work. No desktop LibreOffice is used.
"""
import importlib.util
import os
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
DEPENDENCIES = Path(r"C:\Users\hwx\.cache\codex-runtimes\codex-primary-runtime\dependencies")
SKILL = Path(r"C:\Users\hwx\.codex\plugins\cache\openai-primary-runtime\documents\26.1112.11217\skills\documents")
POPLER = DEPENDENCIES / "native" / "poppler" / "Library" / "bin"
os.environ["PATH"] = str(POPLER) + os.pathsep + os.environ.get("PATH", "")

spec = importlib.util.spec_from_file_location("canonical_render_docx", SKILL / "render_docx.py")
renderer = importlib.util.module_from_spec(spec)
spec.loader.exec_module(renderer)

def word_convert_to_pdf(doc_path, user_profile, convert_tmp_dir, stem, verbose):
    pdf = str(Path(convert_tmp_dir) / (stem + ".pdf"))
    proc = subprocess.run(
        ["powershell.exe", "-NoLogo", "-NoProfile", "-NonInteractive",
         "-ExecutionPolicy", "Bypass", "-File", str(HERE / "export_word_pdf.ps1"),
         "-InputDocx", str(Path(doc_path).resolve()), "-OutputPdf", pdf],
        capture_output=True, text=True, errors='replace', timeout=180,
        creationflags=subprocess.CREATE_NO_WINDOW,
    )
    debug = f"Word COM export exit={proc.returncode}\n{proc.stdout}\n{proc.stderr}"
    if verbose:
        print(debug)
    if proc.returncode == 0 and Path(pdf).is_file() and Path(pdf).stat().st_size:
        return pdf, debug
    return "", debug

renderer.convert_to_pdf = word_convert_to_pdf
if __name__ == "__main__":
    renderer.main()
