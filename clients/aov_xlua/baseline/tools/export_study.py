#!/usr/bin/env python3
"""Export all measured resources into a readable, lossless source workspace."""
import argparse
import collections
import hashlib
import json
from pathlib import Path
import re
import shutil
import struct
import zipfile
from ifix_source import dump_module,assemble_module,restore,jsonable,role

def sha(b):return hashlib.sha256(b).hexdigest()
def hexfile(path,data):
 path.parent.mkdir(parents=True,exist_ok=True)
 path.write_text('\n'.join(f'{i:08x}: '+data[i:i+32].hex(' ')for i in range(0,len(data),32))+'\n')
def copy(src,dst):dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst)

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--analysis',type=Path,required=True);p.add_argument('--project',type=Path,required=True);a=p.parse_args();r=a.analysis;out=a.project
 expected={};functions=[];readonly={}
 for name in ('HeroSkin_1','HeroSkin_2','HeroSkin_3','HeroSkin_4'):
  patch=json.loads((r/'readable-v5/IFix'/name/'patch.json').read_text());signatures=json.loads((r/'readable-v6/IFix'/name/'resolved-signatures.json').read_text())
  directory=out/'source/IFix'/name
  fns=dump_module(patch,signatures,directory);assembled,body=assemble_module(directory)
  assert assembled==restore(patch),'EXPORTED_SOURCE_DIFFERS:'+name
  expected[name+'.bytes']=sha((r/'files'/(name+'.bytes')).read_bytes())
  decoded={}
  if name=='HeroSkin_4':
   key=bytes.fromhex('39b7b450cb9faa0987e11d05d45f0a3fcc1580ff07e98de41b3fa396a22730d5')
   for i,s in enumerate(patch['strings']):
    if re.fullmatch(r'[0-9a-fA-F]+',s or '')and len(s)%2==0:
     try:decoded[s]=bytes(v^key[j%32]for j,v in enumerate(bytes.fromhex(s))).decode('utf-8')
     except UnicodeDecodeError:pass
   data=[{'string_index':i,'encoded':s,'decoded':decoded[s]}for i,s in enumerate(patch['strings'])if s in decoded]
   target=out/'reading/DecodedStrings.json';target.parent.mkdir(parents=True,exist_ok=True);target.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n')
  for fn in fns:
   bid=fn['vm'];fn['module']=name;functions.append(fn)
   src=r/'readable-v6/IFix'/name/'blocks'/f'VM_{bid:05d}.typed.cs';dest=out/'reading/CSharp'/name/(Path(fn['source']).stem+'.reading.cs')
   text=src.read_text()
   if name=='HeroSkin_4':
    for encoded,plain in decoded.items():
     text=text.replace('VM_00003('+json.dumps(encoded,ensure_ascii=False)+')',json.dumps(plain,ensure_ascii=False)+' /* hằng đã giải bằng VM3 */')
   for i,value in enumerate(patch['strings']):
    if len(value)>400 and('local 'in value or 'function'in value):
     text=text.replace(json.dumps(value,ensure_ascii=False),f'LuaFragment_S{i:05d} /* source/IFix/{name}/strings/S{i:05d}.lua.fragment */')
   for i in range(len(patch['blocks'])):
    text=text.replace(f'VM_{i:05d}',f'M{i:05d}_{role(name,i,signatures)}')
   banner=f'// {name} / {fn["name"]}: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/{name}/{fn["source"]}.\n// CFG: {Path(fn["source"]).stem}.cfg.json\n'
   dest.parent.mkdir(parents=True,exist_ok=True);dest.write_text(banner+text)
   copy(r/'readable-v6/IFix'/name/'blocks'/f'VM_{bid:05d}.cfg.json',dest.with_name(Path(fn['source']).stem+'.cfg.json'))
   readonly[dest.relative_to(out).as_posix()]=sha(dest.read_bytes())
  copy(r/'readable-v6/IFix'/name/'resolved-signatures.json',out/'evidence/signatures'/name/'resolved-signatures.json')
 packages=[];rows=json.loads((r/'readable-v5/recovery-report.json').read_text());by_name={(x['package'],x['entry']):x for x in rows}
 for name in ('KernelLua.pkg.bytes','TS.pkg.bytes'):
  expected[name]=sha((r/'files'/name).read_bytes());entries=[];root=out/'source/Packages'/name
  with zipfile.ZipFile(r/'files'/name)as archive:
   for info in archive.infolist():
    row=by_name[(name,info.filename)];wire=archive.read(info);plain=(r/'readable-v5/Decoded'/name/info.filename).read_bytes();magic,tag,size=struct.unpack_from('<HHI',wire)
    assert magic==0x4a22 and size==len(plain)
    rel=Path(info.filename);stem=rel.with_suffix('');entry={'name':info.filename,'tag':tag,'decoded_sha256':sha(plain),'wrapped_sha256':sha(wire),'kind':row['kind']}
    entry['zip']={k:getattr(info,k)for k in ('date_time','compress_type','create_system','create_version','extract_version','reserved','flag_bits','volume','internal_attr','external_attr')}
    entry['zip']['extra_hex']=info.extra.hex();entry['zip']['comment_hex']=info.comment.hex()
    if tag==0xef00:
     path=Path('frames')/Path(str(rel)+'.zstd.hex');hexfile(root/path,wire[8:]);entry['frame']=path.as_posix()
    if row['kind']=='lua':
     path=Path('LuaAssembly')/stem.with_suffix('.lasm');copy(r/'readable-v5/LuaBytecode'/rel.with_suffix('.normalized.disassembly.txt'),root/path);entry['source']=path.as_posix()
     prefix=Path('LuaAssembly')/Path(str(stem)+'.signature-prefix.hex');hexfile(root/prefix,plain[:128]);entry['prefix']=prefix.as_posix()
     human=out/'reading/Lua'/stem.with_suffix('.lua');copy(r/'readable-v5/LuaSources'/rel.with_suffix('.lua'),human);entry['reading']=human.relative_to(out).as_posix()
    elif row['kind']=='quickjs':
     path=Path('QuickJSBytecode')/Path(str(stem)+'.qbc.hex');hexfile(root/path,plain[16:]);entry['source']=path.as_posix();entry['header_hex']=plain[:16].hex()
     human=out/'reading/JavaScript'/(rel if rel.suffix=='.mjs'else Path(str(rel)+'.mjs'));copy(r/'readable-v5/QuickJS'/Path(str(rel)+'.recovered.mjs'),human);entry['reading']=human.relative_to(out).as_posix()
     for suffix in ('.disassembly.txt','.instructions.json'):
      copy(r/'readable-v5/QuickJS'/Path(str(rel)+suffix),out/'reading/QuickJSBytecode'/Path(str(rel)+suffix))
    elif row['kind']=='text_source':
     path=Path('Text')/rel;target=root/path;target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(plain);entry['source']=path.as_posix()
    elif row['kind']=='tdr_binary':
     path=Path('TDR')/Path(str(stem)+'.hex');hexfile(root/path,plain);entry['source']=path.as_posix()
    else:raise ValueError(row['kind'])
    if entry.get('reading'):readonly[entry['reading']]=sha((out/entry['reading']).read_bytes())
    entries.append(entry)
  manifest={'format':'resource-package-v1','name':name,'entries':entries,'original_sha256':expected[name]}
  (root/'package.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n');packages.append(manifest)
 copy(r/'ipa-inspection/aov-zstd-0B4355E7.dict',out/'config/aov-zstd.dict')
 for src in (r/'readable-v5/TDR').rglob('*'):
  if src.is_file()and src.suffix in ('.json','.hpp'):copy(src,out/'reading/TDR'/src.relative_to(r/'readable-v5/TDR'))
 # Native proof and CFG diagnostics remain evidence, not build inputs that alter logic.
 for name in ('metadata-recovery.json',):copy(r/'readable-v6'/name,out/'evidence'/name)
 for src in (r/'readable-v6/NativeEvidence').rglob('*'):
  if src.is_file():copy(src,out/'evidence/IFixNative'/src.name)
 cfg=[]
 for name in ('HeroSkin_1','HeroSkin_2','HeroSkin_3','HeroSkin_4'):
  for file in (r/'readable-v6/IFix'/name/'blocks').glob('*.cfg.json'):
   x=json.loads(file.read_text())
   if x['errors']:cfg.append({'module':name,'block':x['block'],'errors':x['errors']})
 settings={'format':'study-build-v7','game_build':'1.64.1.1810130','bundle_id':'com.garena.game.kgvn',
   'original_package_sha256':'38acf5517d64f077b90f221c348bbb4c28d6ed0412f032ae10db865d2833d67e',
   'resource_sha256':expected,'dictionary_sha256':sha((out/'config/aov-zstd.dict').read_bytes()),
   'reading_only_hashes':readonly,'known_static_diagnostics':cfg,
   'dependencies':{'cryptography':'50.0.0','zstandard':'0.25.0','unluac_jar_sha256':sha((out/'tools/unluac.jar').read_bytes()),'java_major':21}}
 (out/'config/project.json').write_text(json.dumps(settings,ensure_ascii=False,indent=2)+'\n')
 (out/'reading/functions.json').write_text(json.dumps(functions,ensure_ascii=False,indent=2)+'\n')
 counts=collections.Counter(e['kind']for pack in packages for e in pack['entries'])
 report={'ifix_methods':len(functions),'ifix_hooks':sum(len(json.loads((out/'source/IFix'/n/'module.json').read_text())['interpret'])for n in ('HeroSkin_1','HeroSkin_2','HeroSkin_3','HeroSkin_4')),
   'package_entries':sum(counts.values()),'package_kinds':dict(counts),'source_ifix_equals_original_ir':True,
   'high_level_csharp_compiled':False,'quickjs_high_level_compiled':False,'readable_lua_files':27,'known_static_diagnostics':cfg}
 (out/'evidence/export-report.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
 print(json.dumps({k:v for k,v in report.items()if k!='known_static_diagnostics'}))

if __name__=='__main__':main()
