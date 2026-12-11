#!/usr/bin/env python3
"""Lossless, labeled IFix source assembler. No game/native code is executed."""
import copy
import hashlib
import json
from pathlib import Path
import re
import struct
from vm_decode import records
from verify_swift_logic import lqmb_parse,lqmb_serialize

NAMES={int(k):v for k,v in json.loads((Path(__file__).parent/'opcode_names.json').read_text()).items()}
OPS={v:k for k,v in NAMES.items()}
BRANCHES={'Br','Brtrue','Brfalse','Beq','Bne_Un','Bge','Bgt','Ble','Blt','Bge_Un','Bgt_Un','Ble_Un','Blt_Un'}
TYPES={'Initobj','Newarr','Box','Unbox','Unbox_Any','Castclass','Isinst','Ldtype','Constrained','Ldobj','Stobj'}
FIELDS={'Ldfld','Ldflda','Stfld','Ldsfld','Ldsflda','Stsfld'}
ROLES_HS4={2:'Startup_AutoLogin',3:'DecodeHexXorUtf8',4:'HexNibble',5:'LoadSavedCredential',
 6:'HashUtf8EmptySafe',7:'LicenseExchange',8:'BuildRequestForm',9:'BytesToLowerHex',10:'WrapExchangeKeyRSA',
 11:'BigEndianBytesToLimbs',12:'HexTo64Limbs',13:'MontgomeryMultiply64',14:'LimbsToBigEndianBytes',15:'ComputeHMAC',
 16:'SendHttpRequest',17:'PercentEncodeNonAsciiUrl',18:'DecodeResponseAndRunLua',19:'VerifyAndDecryptResponse',
 20:'HashUtf8',21:'StoreLicenseMetadata',22:'ReadJsonQuotedString',23:'SaveCredential',
 24:'ClearPreferenceLock',25:'ApplyPreferenceObject',26:'IsProtectedPreference',27:'IsPreferenceLocked',28:'ClearSavedCredential',
 29:'FindKeyFile',30:'FindKeyFilePath',31:'ReadKeyFromClipboard',32:'IsLicenseKeyShape',33:'ShowMessage',
 34:'EscapeLuaString',35:'ExplainAuthError',36:'BuildLoginGui',38:'HandleKeyCommand',39:'ParseKeyCommand',40:'ShowAuthResult'}
# Hand-assigned roles are annotations, not recovered original method names.

def restore(x):
 if isinstance(x,dict):
  if set(x)=={'bytes_hex'}:return bytes.fromhex(x['bytes_hex'])
  out={k:restore(v)for k,v in x.items()}
  if 'fsvm'in out:out['fsvm']=[tuple(pair)for pair in out['fsvm']]
  return out
 return [restore(v)for v in x]if isinstance(x,list)else x
def jsonable(x):
 if isinstance(x,bytes):return{'bytes_hex':x.hex()}
 if isinstance(x,dict):return{k:jsonable(v)for k,v in x.items()}
 return[jsonable(v)for v in x]if isinstance(x,(list,tuple))else x
def signed(x):return x if x<0x80000000 else x-0x100000000
def label(pc):return 'L'+str(pc).zfill(5)
def preview(value):return json.dumps(value,ensure_ascii=False).replace('\n',' ')[:220]
def format_lua_fragment(text,inside_quote=None):
 assert ';\n'not in text,'SOURCE_ALREADY_HAS_SEMICOLON_NEWLINE'
 result=[];quote=inside_quote;escaped=False
 for char in text:
  result.append(char)
  if quote:
   if escaped:escaped=False
   elif char=='\\':escaped=True
   elif char==quote:quote=None
  elif char in "'\"":quote=char
  elif char==';':result.append('\n')
 formatted=''.join(result);assert formatted.replace(';\n',';')==text
 return formatted
def role(module,bid,signatures):
 hooks=[h for h in signatures['hooks']if h['vm']==bid]
 return hooks[0]['name']if hooks else ROLES_HS4.get(bid,'Helper')if module=='HeroSkin_4'else 'Helper'

def dump_module(patch,signatures,dest):
 dest.mkdir(parents=True,exist_ok=True)
 module=dest.name
 meta=copy.deepcopy(patch);blocks=meta.pop('blocks');strings=meta.pop('strings')
 meta['source_format']='ifix-source-v1';meta['block_sources']=[];meta['string_sources']=[]
 (dest/'strings').mkdir(exist_ok=True);(dest/'methods').mkdir(exist_ok=True)
 string_decoded={}
 if module=='HeroSkin_4':
  key=bytes.fromhex('39b7b450cb9faa0987e11d05d45f0a3fcc1580ff07e98de41b3fa396a22730d5')
  for i,s in enumerate(strings):
   if re.fullmatch('[0-9a-fA-F]+',s or '')and len(s)%2==0:
    try:string_decoded[i]=bytes(v^key[j%32]for j,v in enumerate(bytes.fromhex(s))).decode()
    except UnicodeDecodeError:pass
 for i,s in enumerate(strings):
  ext='.lua.fragment'if len(s)>200 and('local 'in s or 'function' in s)else '.txt'
  path=f'strings/S{i:05d}'+ext
  if ext=='.lua.fragment'and ';\n'not in s:
   rendered=format_lua_fragment(s,"'"if module=='HeroSkin_4'and i==123 else None)
   meta['string_sources'].append({'path':path,'format':'semicolon-lines-v1'})
  else:rendered=s;meta['string_sources'].append(path)
  (dest/path).write_bytes(rendered.encode('utf-8'))
 (dest/'resolved-signatures.json').write_text(json.dumps(signatures,ensure_ascii=False,indent=2)+'\n')
 funcs=[]
 for bid,block in enumerate(blocks):
  purpose=role(module,bid,signatures);path=f'methods/M{bid:05d}_{re.sub("[^A-Za-z0-9_]","_",purpose)}.ifx';meta['block_sources'].append(path)
  rows=records(block,NAMES);count=len(block['instrs'])//2
  lines=[f'# {module} · VM {bid} · tên vai trò tổng hợp: {purpose}',
    '# File này được assembler đọc khi build. PC tính theo slot 8 byte, không phải RVA.',
    '# C# để đọc ở reference/CSharp; chữ ký ngoài đã đối chiếu đúng metadata.',f'.function M{bid:05d}', '']
  for h in signatures['hooks']:
   if h['vm']==bid:lines.insert(3,'# HOOK: '+h['signature'])
  for h in block['handlers']:
   k,t,ts,te,hs,he=h
   lines.append(f'.handler kind={k} type={"none"if t==-1 else "T"+str(t).zfill(4)} try={label(ts)}:{label(te)} body={label(hs)}:{label(he)}')
  for rec in rows:
   pc,name,arg=rec['pc'],rec['name'],rec['operand'];comment='';operand=str(arg)
   if name=='StackSpace':operand=f'locals={(arg&0xffffffff)>>16} stack={arg&65535}'
   elif name in BRANCHES:operand=label(pc+arg)
   elif name=='Leave':operand=label(arg);comment='leavePoint tuyệt đối; VM vẫn đi tiếp vào finally'
   elif name in ('Ldc_I8','Ldc_R8'):operand='bits=0x'+bytes.fromhex(rec['inline_hex'])[::-1].hex()+f' arg={arg}';comment='Giá trị: '+str(rec['value'])
   elif name=='Ldc_R4':operand=f'bits=0x{arg&0xffffffff:08x}';comment='Giá trị float: '+str(struct.unpack('<f',struct.pack('<I',arg&0xffffffff))[0])
   elif name=='Switch':
    operand='['+','.join(label(t)for t in rec['targets'])+']'
    if arg%2:operand+=' pad='+str(block['instrs'][(pc+1)*2+arg])
   elif name=='Ldstr':operand=f'S{arg:05d}';comment=preview(strings[arg]);comment+=(' · XOR giải ra: '+preview(string_decoded[arg]))if arg in string_decoded else ''
   elif name in ('Call','Callvirt'):operand=f'M{arg&65535:05d} argc={(arg&0xffffffff)>>16}';comment=role(module,arg&65535,signatures)
   elif name in ('CallExtern','Newobj'):
    index=arg&65535;operand=f'E{index:04d} argc={(arg&0xffffffff)>>16}';s=signatures['methods'][index]
    comment=s.get('signature')or f"Chưa chốt binding: {s.get('owner')}::{s.get('name')}; xem resolved-signatures.json"
   elif name in TYPES:operand=f'T{arg:04d}';comment=patch['types'][arg]
   elif name in FIELDS:
    if arg<0:operand=f'A{-arg-1:04d}';comment=('Virtual static field; slot = -(operand+1)'if name in ('Ldsfld','Ldsflda','Stsfld')else 'Trường anonymous storey; slot = -(operand+1)')
    else:
     operand=f'F{arg:04d}';comment=signatures['fields'][arg].get('signature',patch['fields'][arg]['name'])
   lines.append(label(pc)+':')
   lines.append(f'    {name:<14} {operand}'+('  # '+comment if comment else ''))
  lines.extend([label(count)+':','.end',''])
  (dest/path).write_text('\n'.join(lines))
  funcs.append({'vm':bid,'name':purpose,'source':path,'instructions':len(rows),'slots':count,'handlers':len(block['handlers'])})
 (dest/'module.json').write_text(json.dumps(jsonable(meta),ensure_ascii=False,indent=2)+'\n')
 (dest/'functions.json').write_text(json.dumps(funcs,ensure_ascii=False,indent=2)+'\n')
 return funcs

def assemble_method(path):
 pending=[];labels={};handlers=[];pc=0;begun=False;ended=False
 for line_no,line in enumerate(path.read_text().splitlines(),1):
  text=line.split('#',1)[0].strip()
  if not text:continue
  if text.startswith('.function '):
   if begun or not re.fullmatch(r'\.function M\d+',text):raise ValueError(f'{path}:{line_no}: function không hợp lệ')
   begun=True;continue
  if text=='.end':
   if not begun or ended:raise ValueError(f'{path}:{line_no}: end không hợp lệ')
   ended=True;continue
  if not begun or ended:raise ValueError(f'{path}:{line_no}: nội dung ngoài function')
  if text.startswith('.handler '):handlers.append((line_no,text));continue
  if text.endswith(':'):
   name=text[:-1];assert re.fullmatch(r'[A-Za-z_]\w*',name)and name not in labels,(path,line_no,'invalid/duplicate label')
   labels[name]=pc;continue
  parts=text.split(None,1);name=parts[0];operand=parts[1]if len(parts)==2 else '0'
  if name not in OPS:raise ValueError(f'{path}:{line_no}: opcode không tồn tại: {name}')
  width=2 if name in ('Ldc_I8','Ldc_R8')else 1
  if name=='Switch':
   m=re.fullmatch(r'\[([^]]*)\](?:\s+pad=(-?\d+))?',operand);assert m,(path,line_no,operand)
   size=0 if not m[1]else len(m[1].split(','));width=1+(size+1)//2
  pending.append((pc,name,operand,line_no));pc+=width
 code=[]
 def target(name):
  if name not in labels:raise ValueError(f'{path}: nhãn không tồn tại: {name}')
  return labels[name]
 for at,name,operand,line_no in pending:
  extra=[]
  try:
   if name=='StackSpace':
    m=re.fullmatch(r'locals=(\d+) stack=(\d+)',operand);assert m
    a,b=map(int,m.groups());assert a<=65535 and b<=65535;arg=signed((a<<16)|b)
   elif name in BRANCHES:arg=target(operand)-at
   elif name=='Leave':arg=target(operand)
   elif name in ('Ldc_I8','Ldc_R8'):
    m=re.fullmatch(r'bits=(0x[0-9a-fA-F]{16})(?: arg=(-?\d+))?',operand);assert m
    extra=list(struct.unpack('<ii',int(m[1],16).to_bytes(8,'little')));arg=int(m[2]or 0)
   elif name=='Ldc_R4':
    if operand.startswith('bits='):arg=signed(int(operand[5:],0))
    else:arg=struct.unpack('<i',struct.pack('<f',float(operand)))[0]
   elif name=='Switch':
    m=re.fullmatch(r'\[([^]]*)\](?:\s+pad=(-?\d+))?',operand);values=[]if not m[1]else m[1].split(',');arg=len(values)
    extra=[target(v)-at for v in values]
    if arg%2:extra.append(int(m[2]or '0'))
   elif name in ('Call','Callvirt','CallExtern','Newobj'):
    m=re.fullmatch(r'([ME])(\d+) argc=(\d+)',operand);assert m
    assert m[1]==('M'if name in ('Call','Callvirt')else 'E');i,c=int(m[2]),int(m[3]);assert i<=65535 and c<=65535;arg=signed(c<<16|i)
   elif name=='Ldstr':assert re.fullmatch(r'S\d+',operand);arg=int(operand[1:])
   elif name in TYPES:assert re.fullmatch(r'T\d+',operand);arg=int(operand[1:])
   elif name in FIELDS:assert re.fullmatch(r'[AF]\d+',operand);arg=-int(operand[1:])-1 if operand[0]=='A'else int(operand[1:])
   else:arg=int(operand,0)
   assert -2147483648<=arg<=2147483647
  except (AssertionError,ValueError,OverflowError,struct.error)as e:raise ValueError(f'{path}:{line_no}: toán hạng không hợp lệ: {operand}')from e
 # Inline data and the original opcode operand are both preserved.
  code.extend([OPS[name],arg]);code.extend(extra)
 eh=[]
 for line_no,text in handlers:
  m=re.fullmatch(r'\.handler kind=(\d+) type=(none|T\d+) try=(\w+):(\w+) body=(\w+):(\w+)',text)
  if not m:raise ValueError(f'{path}:{line_no}: handler không hợp lệ')
  k,t,ts,te,hs,he=m.groups();eh.append([int(k),-1 if t=='none'else int(t[1:]),target(ts),target(te),target(hs),target(he)])
 if not begun or not ended:raise ValueError(f'{path}: thiếu function/end')
 return {'instrs':code,'handlers':eh}

def assemble_module(folder):
 meta=json.loads((folder/'module.json').read_text());assert meta.pop('source_format')=='ifix-source-v1'
 sources=meta.pop('block_sources');strings=meta.pop('string_sources')
 actual={p.relative_to(folder).as_posix()for p in(folder/'methods').glob('*.ifx')}
 if actual!=set(sources):raise ValueError('Unreferenced/missing IFix source: '+str(actual^set(sources)))
 def local(relative):
  path=(folder/relative).resolve();assert path.is_relative_to(folder.resolve()),'PATH_TRAVERSAL';return path
 meta['blocks']=[assemble_method(local(name))for name in sources]
 def read_string(item):
  if isinstance(item,str):return local(item).read_bytes().decode('utf-8')
  assert item['format']=='semicolon-lines-v1'
  return local(item['path']).read_bytes().decode('utf-8').replace(';\n',';')
 meta['strings']=[read_string(name)for name in strings]
 result=restore(meta);raw=lqmb_serialize(result);assert lqmb_parse(raw)==result
 return result,raw
