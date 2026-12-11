#!/usr/bin/env python3
"""Validate edited IFix instructions/strings and update the local manifest.

Changing native bindings requires a fresh metadata validation instead.
"""
import hashlib,json,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'baseline/tools'))
from ifix_source import assemble_module,jsonable,NAMES
from ifix_stack_cfg import validate

def main():
 folder=Path(__file__).parent;manifest=json.loads((folder/'manifest.json').read_text())
 updates=[]
 for rec in manifest['modules']:
  name=Path(rec['name']).stem;path=folder/'source'/name;module,plain=assemble_module(path)
  bindings={k:v for k,v in module.items()if k not in ('blocks','strings','nextAlloc')}
  digest=hashlib.sha256(json.dumps(jsonable(bindings),sort_keys=True,separators=(',',':')).encode()).hexdigest()
  assert digest==rec['bindings_sha256'],'NATIVE_BINDINGS_CHANGED_REVALIDATE:'+name
  sig=json.loads((path/'resolved-signatures.json').read_text())
  for i,block in enumerate(module['blocks']):
   report=validate(module,i,sig['methods'],NAMES)
   assert not report['errors'],(name,i,report['errors'])
   capacity=block['instrs'][1]&65535
   assert all(s['stack_height']<=capacity for s in report['states']),'STACK_CAPACITY:'+name+':'+str(i)
  updates.append((rec,hashlib.sha256(plain).hexdigest()))
 for rec,digest in updates:rec['plain_sha256']=digest
 (folder/'manifest.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n')
 print(json.dumps({'modules_checked':len(updates),'native_bindings_unchanged':True,'next':'python3 auth/build_login_patch.py'}))

if __name__=='__main__':main()
