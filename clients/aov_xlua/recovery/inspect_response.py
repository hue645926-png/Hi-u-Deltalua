#!/usr/bin/env python3
"""Authenticate and export a captured original response; never execute its code."""
import argparse,hashlib,json,sys
from pathlib import Path
from original_runtime import ExchangeContext,decode_runtime_response
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'baseline/tools'))
from verify_swift_logic import lqmb_parse,lqmb_serialize
from ifix_source import jsonable,dump_module,assemble_module

def export_response(wire,context,destination,analysis_time=None):
 sections=decode_runtime_response(wire,context,analysis_time)
 destination=Path(destination)
 destination.mkdir(mode=0o700,parents=True,exist_ok=False)
 def write(name,raw):
  path=destination/name;path.write_bytes(raw);path.chmod(0o600)
 def field_name(patch,p):return p['name']if p['isName']else patch['types'][p['id']]
 result={'version':sections.version,'valid_until':sections.valid_until,'wire_sha256':hashlib.sha256(wire).hexdigest(),
  'execution_order':sections.execution_order(),'downloaded_code_executed':False,'parts':{}}
 for name in ['metadata','lua','ifix_first','ifix_second']:
  raw=getattr(sections,name)
  entry={'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()};result['parts'][name]=entry
  if not raw:continue
  write(name+'.bin',raw)
  if name=='lua':
   if raw.startswith(b'\x1bLua'):entry['kind']='lua-bytecode; raw retained for build-specific decoder'
   else:
    try:raw.decode('utf-8');is_text=b'\0'not in raw
    except UnicodeDecodeError:is_text=False
    if is_text:write('runtime.lua',raw);entry['kind']='lua-text'
    else:entry['kind']='unclassified; raw retained'
  elif name.startswith('ifix'):
   try:
    patch=lqmb_parse(raw)
    if lqmb_serialize(patch)!=raw:raise ValueError('IFIX_ROUNDTRIP')
    signatures={'methods':[{'resolved':False,'owner':patch['types'][m['declType']],'name':m['name'],'parameters':[field_name(patch,p)for p in m['params']]}for m in patch['methods']],
     'fields':[{'resolved':False}for _ in patch['fields']],'hooks':[]}
    dest=destination/name
    dump_module(patch,signatures,dest)
    if assemble_module(dest)[1]!=raw:raise ValueError('IFIX_SOURCE_ROUNDTRIP')
    write(name+'.json',(json.dumps(jsonable(patch),ensure_ascii=False,indent=2)+'\n').encode())
    entry.update(kind='IFix',editable_source=name,methods=len(patch['blocks']),trailer_bytes=len(patch['trailer']),resolved_against_game_metadata=False)
   except Exception as error:entry.update(kind='unparsed IFix; raw retained',error_type=type(error).__name__)
 # Metadata can contain session credentials. It is deliberately not printed.
 write('manifest.json',(json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode())
 for path in destination.rglob('*'):path.chmod(0o700 if path.is_dir()else 0o600)
 return result

def main():
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument('--response',type=Path,required=True)
 p.add_argument('--context',type=Path,required=True,help='Private JSON: exchange_key_hex, nonce, device_id')
 p.add_argument('--output',type=Path,required=True)
 p.add_argument('--analysis-time',type=int,help='Unix time for historical static analysis; does not activate anything')
 a=p.parse_args();raw=json.loads(a.context.read_text());context=ExchangeContext(**{k:raw[k]for k in ['exchange_key_hex','nonce','device_id']})
 report=export_response(a.response.read_bytes(),context,a.output,a.analysis_time)
 print(json.dumps({'version':report['version'],'section_bytes':{k:v['bytes']for k,v in report['parts'].items()},'code_executed':False}))

if __name__=='__main__':main()
