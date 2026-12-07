#!/usr/bin/env python3
"""Index literal native call names against supplied Lua text; never execute dump files."""
from pathlib import Path
import argparse,re,json,collections
root=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--dump',type=Path,required=True);p.add_argument('--legacy',type=Path,default=root/'menu/reading/menu.decompiled.lua.txt');a=p.parse_args()
base=root/'menu/engine_source';calls=[];dynamic=0
pattern=re.compile(r':\s*(methodValue|method|staticValue|static|call)\s*\(')
def arguments(text,start):
 depth=1;quote=None;escaped=False;part=start;result=[]
 for i in range(start,len(text)):
  c=text[i]
  if quote:
   if escaped:escaped=False
   elif c=='\\':escaped=True
   elif c==quote:quote=None
   continue
  if c in ('"',"'"):quote=c
  elif c in '({[':depth+=1
  elif c in ')}]':
   depth-=1
   if depth==0:result.append(text[part:i].strip());return result
  elif c==','and depth==1:result.append(text[part:i].strip());part=i+1
 return []
for file in sorted((base/'nvhmod').rglob('*.lua')):
 text=file.read_text()
 for m in pattern.finditer(text):
  args=arguments(text,m.end())
  literal=re.fullmatch(r'([\'"])([A-Za-z_]\w*)\1',args[1])if len(args)>1 else None
  if literal:calls.append({'api':literal.group(2),'module':file.relative_to(base).as_posix(),'line':text.count('\n',0,m.start())+1})
  else:dynamic+=1
symbols={v['api']for v in calls};evidence={}
for file in sorted(a.dump.rglob('*.lua')):
 for line,text in enumerate(file.read_text(errors='replace').splitlines(),1):
  for word in set(re.findall(r'\b[A-Za-z_]\w*\b',text))&symbols:
   if word not in evidence:evidence[word]={'kind':'dump_symbol','file':file.relative_to(a.dump).as_posix(),'line':line}
legacy={}
if a.legacy.exists():
 for line,text in enumerate(a.legacy.read_text(errors='replace').splitlines(),1):
  for word in set(re.findall(r'\b[A-Za-z_]\w*\b',text))&symbols:
   if word not in legacy:legacy[word]={'kind':'legacy_symbol','file':a.legacy.name,'line':line}
for item in calls:item['evidence']=evidence.get(item['api'])or legacy.get(item['api'])or{'kind':'native_runtime_required'}
counts=collections.Counter((evidence.get(name)or legacy.get(name)or{'kind':'native_runtime_required'})['kind']for name in symbols)
report={'version':'V16.5','modules_reviewed':len(list((base/'nvhmod').rglob('*.lua'))),'literal_calls':len(calls),'unique_symbols':len(symbols),'dynamic_calls_not_resolved':dynamic,'evidence_counts':dict(counts),'note':'Symbol presence is evidence of a name, not proof of its C++ signature or runtime behavior. Dump is reconstructed Lua and lacks complete native definitions. Dynamic calls require separate review. No dump code executed.','calls':calls}
(base/'API_AUDIT_V16_5.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
print(json.dumps({k:v for k,v in report.items()if k not in ('calls','note')},ensure_ascii=False))
