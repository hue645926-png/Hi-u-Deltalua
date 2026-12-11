#!/usr/bin/env python3
"""Three independent source builds; export only after exact original-payload verification."""
import argparse
import copy
import getpass
import hashlib
import json
from pathlib import Path
import plistlib
import sys
import tempfile
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT));sys.path.insert(0,str(ROOT/'tools'))
from build import build_resources,load,write_json
from codec5013 import decode,encode,PackageError

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--input',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
 assert not a.output.exists(),'OUTPUT_EXISTS';cfg=load(ROOT/'config/project.json');raw=a.input.read_bytes()
 assert hashlib.sha256(raw).hexdigest()==cfg['original_package_sha256'],'WRONG_ORIGINAL'
 password=getpass.getpass('Package password: ');original,check=decode(raw,password)
 runs=[];previous_source=None;previous_envelope=None;last=None;expected={r['replacementFilename']:r['replacementData']for r in original['project']['rules']}
 for index in range(3):
  with tempfile.TemporaryDirectory(prefix='lq-v7-build-')as temp:
   resources,report=build_resources(Path(temp))
   assert resources==expected,'RESOURCE_BYTES_DIFFER_FROM_ORIGINAL'
   if previous_source:assert previous_source==report['source_tree_sha256'],'SOURCE_DRIFT_DURING_BUILD'
   previous_source=report['source_tree_sha256']
   # All replacement bytes come from build_resources. Original is only the project manifest/reference.
   payload=copy.deepcopy(original)
   for rule in payload['project']['rules']:
    rebuilt=resources[rule['replacementFilename']];rule['replacementData']=rebuilt;payload['replacementDigests'][rule['id']]=hashlib.sha256(rebuilt).digest()
   assert payload==original,'PROJECT_OR_PAYLOAD_DRIFT'
   envelope=encode(payload,password);decoded,verified=decode(envelope,password)
   assert decoded==original and verified['payload_gcm_authenticated']
   assert envelope!=raw and envelope!=previous_envelope,'FRESH_ENCRYPTION_REQUIRED'
   # Corruption must fail before accepting a decoded project.
   corrupted=bytearray(envelope);corrupted[-20]^=1
   try:decode(bytes(corrupted),password)
   except (PackageError,ValueError,KeyError):pass
   else:raise AssertionError('CORRUPTION_ACCEPTED')
   runs.append({'run':index+1,'source_tree_sha256':report['source_tree_sha256'],'all_six_resources_equal_original':True,
    'all_payload_values_equal_original':True,'gcm_authenticated':True,'tamper_rejected':True,
    'package_sha256':verified['package_sha256'],'resource_build_seconds':report['elapsed_seconds']})
   previous_envelope=envelope;last=envelope
   print(json.dumps(runs[-1]),flush=True)
 password=None
 a.output.parent.mkdir(parents=True,exist_ok=True);a.output.write_bytes(last)
 (ROOT/'evidence/final-payload-authenticated.plist').write_bytes(plistlib.dumps(original,fmt=plistlib.FMT_BINARY,sort_keys=False))
 write_json(ROOT/'evidence/three-builds.json',{'runs':runs,'delivered_file':a.output.name,'delivered_sha256':hashlib.sha256(last).hexdigest(),
  'original_package_sha256':check['package_sha256'],'original_login_preserved':True,'nvh_adapter_included':False,
  'test_runtime':'offline source/format verification','iphone_runtime_verified':False})
 print(json.dumps({'output':str(a.output),'bytes':len(last),'sha256':hashlib.sha256(last).hexdigest(),'independent_source_builds':3}))

if __name__=='__main__':main()
