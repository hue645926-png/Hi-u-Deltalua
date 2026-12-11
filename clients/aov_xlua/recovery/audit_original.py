#!/usr/bin/env python3
"""Authenticate the original .5013 and rebuild all six resources for coverage."""
import argparse,collections,getpass,hashlib,importlib.util,json,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'baseline/tools'))
from codec5013 import decode
from ifix_source import assemble_module,NAMES
from vm_decode import records
spec=importlib.util.spec_from_file_location('original_build',ROOT/'baseline/build.py')
builder=importlib.util.module_from_spec(spec);spec.loader.exec_module(builder)

def audit(original,password):
 raw=Path(original).read_bytes();payload,envelope=decode(raw,password)
 resources,built=builder.build_resources()
 expected=json.loads((ROOT/'baseline/config/project.json').read_text())
 if hashlib.sha256(raw).hexdigest()!=expected['original_package_sha256']:raise ValueError('WRONG_ORIGINAL')
 rules=[]
 for rule in payload['project']['rules']:
  name=rule['replacementFilename'];data=rule['replacementData']
  if data!=resources[name]:raise ValueError('ORIGINAL_RESOURCE_DIFFERS:'+name)
  rules.append({'name':name,'path':rule.get('relativePath',rule.get('targetPath')),'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest(),'rebuilt_byte_exact':True})
 if len(rules)!=6:raise ValueError('EXPECTED_SIX_RULES')
 modules=[];runtime_calls=[]
 for directory in sorted((ROOT/'baseline/source/IFix').iterdir()):
  patch,plain=assemble_module(directory);sig=json.loads((directory/'resolved-signatures.json').read_text())
  modules.append({'name':directory.name,'methods':len(patch['blocks']),'plain_bytes':len(plain),'opaque_trailer_bytes':len(patch['trailer']),
   'instruction_count':sum(len(records(b,NAMES))for b in patch['blocks'])})
  for bid,block in enumerate(patch['blocks']):
   for record in records(block,NAMES):
    if record['name']in ('CallExtern','Newobj'):
     method=sig['methods'][record['operand']&65535]
     if method.get('owner')in ['System.Net.WebRequest','XLua.LuaEnv','IFix.Core.PatchManager']:
      runtime_calls.append({'module':directory.name,'vm':bid,'pc_slot':record['pc'],'signature':method.get('signature')})
 packages=[]
 for name in ['KernelLua.pkg.bytes','TS.pkg.bytes']:
  manifest=json.loads((ROOT/'baseline/source/Packages'/name/'package.json').read_text())
  packages.append({'name':name,'entries':len(manifest['entries']),'kinds':dict(collections.Counter(e['kind']for e in manifest['entries'])),
   'text_sources':[e['name']for e in manifest['entries']if e['kind']=='text_source']})
 quickjs=[]
 for path in sorted((ROOT/'baseline/reading/QuickJSBytecode').rglob('*.instructions.json')):
  listing=json.loads(path.read_text());functions=listing['functions']
  quickjs.append({'path':path.relative_to(ROOT/'baseline/reading').as_posix(),'functions':len(functions),'instructions':sum(len(f['instructions'])for f in functions)})
 return {'original_package_sha256':envelope['package_sha256'],'authenticated':True,'six_resources_rebuilt_byte_exact':built['all_six_resources_match_original'],
  'rules':rules,'ifix_modules':modules,'ifix_methods':sum(m['methods']for m in modules),'all_ifix_trailers_empty':all(not m['opaque_trailer_bytes']for m in modules),
  'packages':packages,'quickjs_listings':len(quickjs),'quickjs_functions':sum(q['functions']for q in quickjs),'quickjs_instruction_count':sum(q['instructions']for q in quickjs),
  'quickjs_high_level_recompiled':False,'runtime_calls':runtime_calls,'ios_game_executed':False,
  'scope':'byte completeness and build reproducibility; does not prove absence of arbitrary encrypted behavior or reconstruct unavailable server response bytes'}

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--input',type=Path,default=ROOT/'inputs/original.5013');p.add_argument('--report',type=Path,required=True);a=p.parse_args()
 password=getpass.getpass('Package password: ')
 result=audit(a.input,password);password=None
 a.report.parent.mkdir(parents=True,exist_ok=True);a.report.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n')
 print(json.dumps({k:result[k]for k in ['authenticated','six_resources_rebuilt_byte_exact','ifix_methods','all_ifix_trailers_empty','quickjs_listings','quickjs_functions']}))
