#!/usr/bin/env python3
"""Export every core prototype/constant/instruction to editable Lua assembly source."""
import sys,json,hashlib,struct
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent/'vendor'))
from lua53_codec import Reader,walk,dump,CUSTOM
root=Path(__file__).resolve().parents[1];out=root/'menu';out.mkdir(exist_ok=True);assets=out/'assets';assets.mkdir(exist_ok=True)
original=(root/'client-base/core.custom.luac').read_bytes();c=Reader(original).chunk()
for p in walk(c['proto']):p.update(source=None,first=0,last=0,lines=[],locals=[],upnames=[])
canonical=dump(c);entries=[]
def visit(p,path):
 item={'id':len(entries),'path':path,'proto':p};entries.append(item)
 item['children']=[visit(s,path+'/'+str(i))for i,s in enumerate(p['subs'])];return item['id']
visit(c['proto'],'root');pngs={};lines=['-- Full current NVHMOD V1 core, exported from bytecode; not original variable names.','-- This is editable Lua assembly. scripts/build-menu-source.py rebuilds the exact core.','-- R[n] are VM registers; K[n] constants; U[n] captured upvalues; indices start at 0.','local P = {}',''];index=[]
def literal(value):
 try:text=value.decode('utf8')
 except UnicodeDecodeError:raise ValueError('unexpected non-UTF8 non-asset constant')
 result='"'
 for ch in text:
  n=ord(ch)
  if ch=='"':result+='\\"'
  elif ch=='\\':result+='\\\\'
  elif ch=='\n':result+='\\n'
  elif ch=='\r':result+='\\r'
  elif ch=='\t':result+='\\t'
  elif n<32 or n==127:result+='\\%03d'%n
  else:result+=ch
 return result+'"'
def constant(tag,value):
 if tag==0:return 'Nil()'
 if tag==1:return 'Bool('+('true'if value else 'false')+')'
 if tag in(3,19):
  number=struct.unpack('<d'if tag==3 else '<q',value)[0]
  return ('F64'if tag==3 else'I64')+'("'+value.hex()+'") -- '+repr(number)
 if value.startswith(b'\x89PNG\r\n\x1a\n'):
  digest=hashlib.sha256(value).hexdigest();name='image_'+digest[:16]+'.png';(assets/name).write_bytes(value);pngs[name]=digest
  return f'Str(asset("{name}"), {tag})'
 return f'Str({literal(value)}, {tag})'
def rk(v):return ('K[%d]'%(v-256))if v>=256 else('R[%d]'%v)
def hint(name,a,b,cc,pc,p):
 if name=='move':return f'R[{a}] = R[{b}]'
 if name=='loadk':return f'R[{a}] = K[{b}]'
 if name=='getupval':return f'R[{a}] = U[{b}]'
 if name=='gettable':return f'R[{a}] = R[{b}][{rk(cc)}]'
 if name=='gettabup':return f'R[{a}] = U[{b}][{rk(cc)}]'
 if name=='settable':return f'R[{a}][{rk(b)}] = {rk(cc)}'
 if name=='settabup':return f'U[{a}][{rk(b)}] = {rk(cc)}'
 if name=='setupval':return f'U[{b}] = R[{a}]'
 if name=='closure':return f'R[{a}] = child[{b}] closure'
 if name=='jmp':return f'goto PC {pc+1+b}; close registers >= {a-1}'if a else f'goto PC {pc+1+b}'
 if name=='call':return f'call R[{a}], args={b-1 if b else "top"}, results={cc-1 if cc else "all"}'
 if name=='return':return f'return R[{a}].. count={b-1 if b else "top"}'
 operators={'add':'+','sub':'-','mul':'*','div':'/','idiv':'//','mod':'%','pow':'^','band':'&','bor':'|','bxor':'~','shl':'<<','shr':'>>'}
 if name in operators:return f'R[{a}] = {rk(b)} {operators[name]} {rk(cc)}'
 return ''
for e in reversed(entries):
 p=e['proto'];start=len(lines)+1;lines+=['-- '+e['path']+f' (prototype {e["id"]})',f'P[{e["id"]}] = Proto {{',f'  params={p["params"]}, vararg={p["vararg"]}, stack={p["stack"]}, tag={p["tag"]},','  upvalues={'+','.join('{%d,%d}'%u for u in p['ups'])+'},','  constants={']
 for i,(tag,value)in enumerate(p['constants']):
  expression=constant(tag,value);parts=expression.split(' -- ',1);lines.append('    '+parts[0]+', -- K[%d]'%i+(' = '+parts[1]if len(parts)>1 else''))
 lines+=['  },','  code={'];firstcode=len(lines)+1
 for pc,w in enumerate(p['code'],1):
  name=CUSTOM[w&63];a=(w>>6)&255;b=(w>>23)&511;cc=(w>>14)&511
  if name=='extraarg':expr=f'EXTRAARG {{ Ax={w>>6} }}';h=''
  elif name in{'loadk','loadkx','closure'}:b=w>>14;expr=f'{name.upper()} {{ A={a}, Bx={b} }}';h=hint(name,a,b,cc,pc,p)
  elif name in{'jmp','forloop','forprep','tforloop'}:b=(w>>14)-131071;expr=f'{name.upper()} {{ A={a}, sBx={b} }}';h=hint(name,a,b,cc,pc,p)
  else:expr=f'{name.upper()} {{ A={a}, B={b}, C={cc} }}';h=hint(name,a,b,cc,pc,p)
  lines.append('    '+expr+f', -- PC {pc}'+(': '+h if h else''))
 lines+=['  },','  children={'+','.join('P[%d]'%x for x in e['children'])+'},','}','']
 strings=[]
 for tag,v in p['constants']:
  if tag in(4,20)and not v.startswith(b'\x89PNG'):
   text=v.decode('utf8');
   if len(text)<140:strings.append(text)
 index.append({'id':e['id'],'path':e['path'],'source_line':start,'code_line':firstcode,'instructions':len(p['code']),'constants':len(p['constants']),'strings':strings})
lines+=['return Chunk { format=1, size_t=4, nups='+str(c['nups'])+', root=P[0] }',''];(out/'core.lua').write_text('\n'.join(lines))
manifest={'kind':'complete editable Lua assembly + separate high-level reading/decompiled source','core_origin':'client-base/core.custom.luac','original_core_sha256':hashlib.sha256(original).hexdigest(),'canonical_core_sha256':hashlib.sha256(canonical).hexdigest(),'prototypes':len(entries),'instructions':sum(len(e['proto']['code'])for e in entries),'constants':sum(len(e['proto']['constants'])for e in entries),'png_assets':pngs,'high_level_reading':'reading/menu.decompiled.lua.txt','high_level_reading_is_build_input':False,'recovered_original_variable_names':False,'ui_sources':['ui/cyber_ui.lua','ui/cyber_launcher.lua']}
(out/'MANIFEST.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n');(out/'PROTOTYPES.json').write_text(json.dumps(sorted(index,key=lambda p:p['id']),ensure_ascii=False,indent=2)+'\n');print(json.dumps({k:v for k,v in manifest.items()if k!='png_assets'}))
