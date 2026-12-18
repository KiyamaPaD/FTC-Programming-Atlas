import json,re,collections,html,sys,argparse
from pathlib import Path
from html.parser import HTMLParser
parser=argparse.ArgumentParser(description='Extract eligible math text from Atlas HTML corpus exports')
for name in ['nodes','translations','snippets','output']:parser.add_argument('--'+name,required=True,type=Path)
args=parser.parse_args()
SKIP={'pre','code','kbd','samp','script','style','textarea','a'}
BLOCK={'p','h1','h2','h3','h4','h5','li','td','th','div','section','article','blockquote','ul','ol','details','summary','pre'}
class Extract(HTMLParser):
 def __init__(self):super().__init__(convert_charrefs=True);self.stack=[];self.segments=[];self.all=[];self.blocks=[];self.current=''
 def flush(self):
  if self.current.strip():self.blocks.append(self.current)
  self.current=''
 def handle_starttag(self,t,a):
  if t in BLOCK:self.flush()
  if t not in {'br','hr','img','input','meta','link','wbr','source'}:self.stack.append(t)
  if t=='br':self.current+='\n'
 def handle_endtag(self,t):
  if t in BLOCK:self.flush()
  if t in self.stack:
   i=len(self.stack)-1-self.stack[::-1].index(t);self.stack=self.stack[:i]
 def handle_data(self,s):
  self.all.append(s)
  if not any(t in SKIP for t in self.stack):self.segments.append(s);self.current+=s
nodes=json.loads(args.nodes.read_text());trans=json.loads(args.translations.read_text());snips=json.loads(args.snippets.read_text())
docs=[]
for kind,rows,key in [('node',nodes,'content'),('translation',trans,'value')]:
 for r in rows:
  if kind=='translation' and r['entity_type']!='node':continue
  p=Extract();p.feed(r[key]);p.flush()
  docs.append(dict(kind=kind,id=r['id'],node_id=r.get('entity_id',r['id']),title=r.get('title',''),language=r.get('language','ro'),segments=p.segments,blocks=p.blocks,controls=[(m.start(),ord(m.group()),r[key][max(0,m.start()-50):m.start()+70]) for m in re.finditer('[\x00-\x08\x0b\x0c\x0e-\x1f]',r[key])]))
for r in snips:
 if r['language']=='text':docs.append(dict(kind='snippet',id=r['id'],node_id=r['node_id'],title=r['title'],language='text',segments=[r['code']],blocks=[r['code']],controls=[]))
args.output.write_text(json.dumps(docs,ensure_ascii=False))
print(json.dumps({'documents':len(docs),'control_characters':sum(len(d['controls']) for d in docs)}))
