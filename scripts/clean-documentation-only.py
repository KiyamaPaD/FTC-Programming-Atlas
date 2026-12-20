"""Clean fresh local corpus snapshots; snapshot outputs may contain private team data and must not be committed."""
import json,re,html,hashlib,collections
from pathlib import Path
import sys
BASE=Path(sys.argv[1]).resolve();REPORT=BASE/'docs-only-review';REPORT.mkdir(exist_ok=True)
def plain(s):return re.sub(r'\s+',' ',html.unescape(re.sub('<[^>]+>',' ',s))).strip()
# Keep worked analytical examples; remove the separate learner assignment sections.
worked={'2. Laboratorul cu 27 de secvențe':'2. Exemplu cu 27 de secvențe','2. The 27-sequence lab':'2. Example with 27 sequences','Laborator 1D — distribuirea corecției':'Exemplu 1D — distribuirea corecției','1D correction distribution lab':'1D correction distribution example','Exerciții cu rezultat':'Exemple rezolvate','Worked exercises':'Worked examples','Laborator de fizică: două motoare, un ax comun':'Exemplu de fizică: două motoare, un ax comun','Lab: two motors on one shaft':'Example: two motors on one shaft','Laborator: când apare trapezul și când apare triunghiul?':'Exemplu: profil trapezoidal și profil triunghiular','Lab: when does a profile become triangular?':'Example: trapezoidal and triangular profiles','Laborator PIDF: ce face fiecare termen, pe aceeași roată':'Exemplu PIDF: contribuția termenilor pe aceeași roată','PIDF Lab: Compare Terms on the Same Flywheel':'PIDF example: terms on the same flywheel','Laborator: un feedforward pentru mai multe viteze':'Exemplu: feedforward pentru mai multe viteze','Lab: one feedforward for several speeds':'Example: feedforward for several speeds','Laborator: un salt în țintă sau o sarcină reală?':'Exemplu: salt în țintă și variația sarcinii','Lab: reference jump or changing load?':'Example: reference jump and changing load','Laborator: cât a pierdut și când e gata din nou?':'Exemplu: scăderea vitezei și recuperarea','Lab: quantify the drop and confirm recovery':'Example: speed drop and recovery','Curs GitHub în cinci laboratoare, din Android Studio':'Flux GitHub în Android Studio','Five GitHub labs in Android Studio':'GitHub workflow in Android Studio','Laborator: două implementări cu același package':'Exemplu: două implementări cu același package','Laborator: PRESENT, ABSENT și UNKNOWN':'Exemplu: PRESENT, ABSENT și UNKNOWN','Lab: PRESENT, ABSENT, and UNKNOWN':'Example: PRESENT, ABSENT, and UNKNOWN','Laborator: când documentația și versiunea instalată diferă':'Exemplu: diferența dintre documentație și versiunea instalată','Lab: follow the installed dependency':'Example: installed dependency and documentation'}
rename={'Ce predai către PR și generația următoare':'Transferul informațiilor către PR și generația următoare','Ce predai între CAD, atelier, electronică și software':'Transferul informațiilor între departamente','Predare, evaluare și continuare':'Documentație și continuare','Limitele validării':'Domeniul exemplelor','Documentație verificată și continuare':'Documentație și continuare','Verifică singur cu patru segmente':'Exemplu cu patru segmente','Check with four segments':'Example with four segments','Testează poziția polilor':'Poziția polilor și răspunsul sistemului','Verifică Jacobianul cu un al doilea pas':'Jacobianul într-un al doilea pas','Check with a second step':'Jacobian at a second step','Calculează indicatorii din aceleași șase probe':'Indicatori calculați din șase probe','Testează unde aplici limita':'Efectul poziției limitării','Verifică unghiul la mijlocul cursei':'Unghiul la mijlocul cursei','Check an independent midpoint':'Angle at an independent midpoint','Ce poți afla local și ce rămâne de testat':'Domeniul observațiilor locale','6. Ce poți afla local și ce rămâne de testat':'6. Domeniul observațiilor locale','6. What you can find out locally and what remains to be tested':'6. Scope of local observations','Passive laboratory and remaining visual tour':'Documented interface overview'}
def taskhead(t):
 if t in worked:return False
 if re.search(r'robot mini.lab|passive mini.lab|CSE-\d+ laborator|CSE-\d+ laboratory|local laboratory|intake mini.lab',t,re.I):return True
 if re.search(r'^(?:\d+[.)]\s*)?(?:mini[- ]?lab|verific[ăa][- ]te|check your understanding|check it out|verifică dacă ai înțeles|temă de echipă|proiect final|ce verifici singur|audit de laborator|laboratory audit|laborator(?:ul)?\b|laboratory\b|passive laboratory|lab\b|first lab\b|primul laborator|practical course|curs practic|a three.stage lab|a three.stage laboratory)',t,re.I):return True
 if 'checklist' in t.lower() and not re.search(r'de ce|why',t,re.I):return True
 return False
stats=collections.Counter();details=[]
def clean(s,kind,nid):
 original=s
 # Headed learner tasks, bounded by the next heading of the same or higher level.
 for _ in range(100):
  hs=list(re.finditer(r'<h([234])\b[^>]*>(.*?)</h\1>',s,re.S|re.I));hit=False
  for i,m in enumerate(hs):
   t=plain(m[2])
   if not taskhead(t):continue
   end=next((x.start() for x in hs[i+1:] if int(x[1])<=int(m[1])),len(s))
   close=re.search(r'</?(?:section|article)\b[^>]*>',s[m.end():end],re.I)
   if close:end=m.end()+close.start()
   details.append(dict(kind=kind,id=nid,type='assignment_section',heading=t,characters=end-m.start()))
   s=s[:m.start()]+s[end:];stats['assignment_sections']+=1;hit=True;break
  if not hit:break
 # Editorial project bookkeeping does not belong in the learner documentation.
 def paragraph(m):
  t=plain(m[0])
  status=bool(re.match(r'^(?:Limitele validării|Stare editorială|Execuție hardware|Device validation|Editorial status|Validation limits|Hardware execution|Translation status|EN pending|Obiective|Objectives|Acoperire)\s*[:.]',t,re.I))
  assignment=bool(re.match(r'^(?:Ce predai[.:]|Proba este terminată când|Test mic de făcut|Temă[.:]|Sarcina ta|Your task|Deliverable[s]?\s*:|What you submit|The exercise is complete when|Exercițiu\s*[:.]|Verifică-te|Check yourself|Check your understanding|Assignment[.:]|Test deliverable[.:]|Probă[.:]|Probă de (?:inventar|atelier)|Proba de replicare|Completează nodul|Verifică[.:])',t,re.I))
  pending=bool(re.search(r'\b(?:DEVICE VALIDATION PENDING|MEDIA REQUIRED|EXAM NOT ADMINISTERED)\b|(?:rămân|raman|remains?) (?:de |to be )?(?:executat|făcut|testat|validated|tested|done)',t,re.I))
  fictive_task=bool(re.match(r'^(?:Dosar fictiv|Dosar suplimentar|Caz didactic|Fișă de predare|Ce predai)',t,re.I) and re.search(r'completează|enumeră|explică|identifică|cere.i|coleg',t,re.I))
  if status or assignment or pending or fictive_task or t.startswith(('Un exemplu de fișă, fără valori inventate:', 'Pentru fiecare produs suplimentar trebuie adăugate sursa, versiunea și capturi proprii')):
   details.append(dict(kind=kind,id=nid,type='assignment_or_editorial_paragraph',excerpt=t[:160]));stats['assignment_or_status_paragraphs']+=1;return ''
  return m[0]
 s=re.sub(r'<p\b[^>]*>.*?</p>',paragraph,s,flags=re.S|re.I)
 def heading(m):
  t=plain(m[2]);new=worked.get(t,rename.get(t))
  if new:stats['documentary_headings']+=1;return '<h'+m[1]+'>'+new+'</h'+m[1]+'>'
  return m[0]
 s=re.sub(r'<h([234])\b[^>]*>(.*?)</h\1>',heading,s,flags=re.S|re.I)
 # Link labels remain useful navigation but do not assign an activity.
 labels={'Încearcă aceleași câștiguri lângă limita liftului':'Simulator: câștiguri și limita liftului','Simulează cele două frânări':'Simulator pentru cele două frânări','Încearcă':'Exemplu interactiv','Reglează funcția de cost':'Funcția de cost','Check it out':'Related documentation'}
 for a,b in labels.items():s=s.replace('>'+a+'<','>'+b+'<')
 # Remove standalone homework lists not protected by a named heading.
 s=re.sub(r'<(?:ul|ol)>\s*</(?:ul|ol)>','',s,flags=re.I)
 # Remove audit execution bookkeeping and learner deliverables embedded in prose.
 def prose(m):
  block=m[0]
  if re.match(r'<(?:pre|code)\b',block,re.I):return block
  block=block.replace('Capturile meniurilor și verificarea fizică rămân de completat.','').replace('Menu captures and physical verification remain to be completed.','')
  block=re.sub(r'(?:În acest audit|În audit|Nu sunt executate)[^<.!?]*(?:[.!?]|$)\s*','',block,flags=re.I)
  block=re.sub(r'(?:Completează fiecare nivel separat în fișa CSE-25\.|Pentru mașina de probă predă[^<.!?]*[.!?])\s*','',block)
  block=block.replace('În prima zi exersezi pe o piesă de probă: identifici două filete, măsori o placă, montezi două profile și depistezi o prindere care are joc. Apoi vezi cine răspunde de scule, unde sunt piesele neconforme și cum se predă robotul. ','')
  block=block.replace('Pregătește o fișă de configurare verificabilă și demonstrează revenirea fără mișcare după o problemă. ','')
  block=block.replace('Pentru proba de începători înlocuiește operația pe utilaj cu o piesă deja pregătită.','O piesă pregătită anterior permite ilustrarea operației fără utilizarea utilajului.')
  return block
 s=re.sub(r'<pre\b[^>]*>.*?</pre>|<code\b[^>]*>.*?</code>|<p\b[^>]*>.*?</p>',prose,s,flags=re.S|re.I)
 # Activity shortcuts must not leave detached homework links after section removal.
 def nav(m):
  t=plain(m[1])
  if re.match(r'(?:Predă |Completează harta|Dedu eroarea|Schimbă raportul de scară|Compară timpul estimat|Încearcă|Exersează|Consolidează)',t,re.I):return ''
  return m[0]
 s=re.sub(r'<a\b[^>]*>(.*?)</a>',nav,s,flags=re.S|re.I)
 s=re.sub(r'(?:\s*·\s*){2,}',' · ',s)
 s=re.sub(r'(<p[^>]*>)\s*·\s*',r'\1',s)
 s=re.sub(r'\s*·\s*(</p>)',r'\1',s)
 for _ in range(3):s=re.sub(r'<(section|article|ul|ol|p)\b[^>]*>\s*</\1>','',s,flags=re.I)
 return s
changes=[];sources={}
for kind in ['global','en','team']:
 rows=sum([json.loads(p.read_text()) for p in (BASE/'docs-only-input').glob(kind+'-*.json')],[])
 for r in rows:
  old=r['content'];new=clean(old,kind,r['id'])
  if new!=old:changes.append(dict(kind=kind,id=r['id'],node_id=r.get('entity_id',r['id']),field_name=r.get('field_name','content'),old=old,new=new,before_md5=hashlib.md5(old.encode()).hexdigest(),after_md5=hashlib.md5(new.encode()).hexdigest()))
  r['content']=new
 sources[kind]=rows
 (REPORT/(kind+'-after.json')).write_text(json.dumps(rows,ensure_ascii=False))
(REPORT/'changes.json').write_text(json.dumps(changes,ensure_ascii=False));(REPORT/'details.json').write_text(json.dumps(details,ensure_ascii=False,indent=2))
summary=dict(scanned={k:len(v) for k,v in sources.items()},changed=dict(collections.Counter(x['kind'] for x in changes)),actions=dict(stats))
(REPORT/'summary.json').write_text(json.dumps(summary,indent=2));print(json.dumps(summary,indent=2))
# Short residual inventory for review. Technical procedures are not matched just for saying test/check.
res=[]
for kind,rows in sources.items():
 for r in rows:
  for m in re.finditer(r'<h([234])\b[^>]*>(.*?)</h\1>|<p\b[^>]*>.*?</p>',r['content'],re.S|re.I):
   t=plain(m[0])
   if re.search(r'\b(?:TODO|PENDING|de făcut|de executat|rămâne de testat|ce predai|your task|homework|assignment|check your understanding|verifică.te|temă de|livrabil|predă|completează|demonstrează|proba este terminată)\b',t,re.I):res.append(dict(kind=kind,id=r['id'],text=t[:700]))
(REPORT/'residual.json').write_text(json.dumps(res,ensure_ascii=False,indent=2));print('Residual paragraphs:',len(res))
