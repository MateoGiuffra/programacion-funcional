# Genera 07-parcial-de-referencia.pdf (B/N, A4) desde el .md del mismo nombre.
# Uso: python build_pdf.py   (requiere: markdown, pymupdf, Edge o Chrome)
import os, pathlib, re, subprocess, sys, tempfile, time
import markdown, fitz

HERE = pathlib.Path(__file__).resolve().parent
NAME = "07-parcial-de-referencia"
TITLE = "Recetas: parcial de referencia"
BROWSERS = [r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
            r"C:\Program Files\Google\Chrome\Application\chrome.exe"]
BROWSER = next(b for b in BROWSERS if os.path.exists(b))

CSS = r"""
@page { size: A4; margin: 1.4cm 1.5cm 1.9cm 1.5cm; }
* { color:#000 !important; background:transparent !important; box-shadow:none !important; }
html { background:#fff !important; }
body { font-family: "Segoe UI", Arial, sans-serif; font-size:9.8pt; line-height:1.3; margin:0; }
h1 { font-size:16pt; border-bottom:2px solid #000; padding-bottom:3pt; margin:0 0 6pt; }
h2 { font-size:13pt; border-bottom:1.2px solid #000; margin:14pt 0 5pt; break-after:avoid; }
h3 { font-size:11pt; margin:9pt 0 3pt; break-after:avoid; }
p { margin:3.5pt 0; } ul,ol { margin:3pt 0; padding-left:16pt; } li { margin:1.2pt 0; }
code { font-family: Consolas, "Courier New", monospace; font-size:8.8pt; }
pre { border:0.8pt solid #000; background:#f2f2f2 !important; padding:4pt 6pt; margin:4pt 0;
      white-space:pre-wrap; overflow-wrap:anywhere; break-inside:avoid; }
pre code { font-size:8.3pt; line-height:1.25; }
table { border-collapse:collapse; width:100%; margin:5pt 0; font-size:9pt; }
th, td { border:0.8pt solid #000; padding:2pt 4pt; text-align:left; vertical-align:top; }
th { font-weight:bold; background:#e8e8e8 !important; }
tr { break-inside:avoid; }
"""

md = (HERE / f"{NAME}.md").read_text(encoding="utf-8")
md = re.sub(r"(?m)^(?!\s*(?:- |\* |\d+\. |[|`#>]))(\S[^\n]*)\n(?=\s*(?:- |\* |\d+\. ))", r"\1\n\n", md)
html = markdown.markdown(md, extensions=["fenced_code", "tables"])
page = f'<!doctype html><html lang="es"><head><meta charset="utf-8"><title>{TITLE}</title><style>{CSS}</style></head><body>{html}</body></html>'
tmp = pathlib.Path(tempfile.gettempdir()) / f"{NAME}.html"
tmp.write_text(page, encoding="utf-8")
raw = HERE / f"{NAME}.raw.pdf"; out = HERE / f"{NAME}.pdf"
subprocess.run([BROWSER, "--headless", "--disable-gpu", "--no-pdf-header-footer",
                f"--user-data-dir={tempfile.mkdtemp(prefix='pfref')}",
                f"--print-to-pdf={raw}", tmp.as_uri()], check=True, capture_output=True, timeout=120)
for _ in range(120):
    if raw.exists() and raw.stat().st_size > 0: break
    time.sleep(0.5)
if not raw.exists(): sys.exit("Falló la impresión del navegador")
d = fitz.open(raw); n = len(d)
for i, p in enumerate(d):
    r = p.rect
    p.insert_text((42, r.height - 28), f"{TITLE}  -  Programación Funcional UNQ", fontsize=8, fontname="helv")
    t = f"Página {i+1} de {n}"
    p.insert_text((r.width - 42 - fitz.get_text_length(t, "helv", 8), r.height - 28), t, fontsize=8, fontname="helv")
    p.draw_line((42, r.height - 38), (r.width - 42, r.height - 38), width=0.5)
d.save(out); d.close(); raw.unlink()
print(out, n, "páginas")
