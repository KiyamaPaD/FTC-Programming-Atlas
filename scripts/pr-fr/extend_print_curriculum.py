"""Extend the frozen PR/FR foundation source with PR07; leaves original lessons intact."""
from pathlib import Path
import json
ROOT=Path(__file__).resolve().parents[2]
p=ROOT/'docs/pr-fr/curriculum-ro.json';rows=json.loads(p.read_text())
content=(ROOT/'docs/pr-fr/ro/pr07-source.html').read_text().strip()
new=dict(key='pr07',title='Bannere, afișe și sisteme de expunere — dimensiuni, vectorizare și QR pentru print',en_title='Banners, Posters and Display Systems — Dimensions, Vectorization and Print QR Codes',departments=[5],content=content)
rows=[r for r in rows if r['key']!='pr07']+[new]
marker='<!-- atlas-pr-print-v1 -->'
for r in rows:
 if r['key']=='pr04' and marker not in r['content']:
  r['content']+='\n'+marker+'<p>Continuă cu <a href="{{node:pr07}}">bannere, afișe, roll-up-uri, spider și QR pentru print</a>, cu dimensiuni fizice și grile editabile.</p>'
  (ROOT/'docs/pr-fr/ro/pr04.html').write_text(r['content']+'\n')
p.write_text(json.dumps(rows,ensure_ascii=False,indent=2)+'\n')
(ROOT/'docs/pr-fr/ro/pr07.html').write_text(content+'\n')
print('PR07 added; original source records preserved except the PR04 continuation link.')
