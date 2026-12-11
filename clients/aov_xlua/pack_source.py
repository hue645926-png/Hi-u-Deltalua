#!/usr/bin/env python3
"""Archive the complete source and protected input, excluding transient build data."""
import argparse
import hashlib
import json
from pathlib import Path
import zipfile
ROOT=Path(__file__).resolve().parent

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--artifact',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
 files={}
 for path in sorted(ROOT.rglob('*')):
  if not path.is_file():continue
  rel=path.relative_to(ROOT)
  if '__pycache__'in rel.parts or rel.parts[0]=='build':continue
  if rel.as_posix()=='auth/build/debug_driver.lua':continue
  if any(k in rel.parts for k in ('.state','owner-backup','.git')):raise ValueError('PRIVATE_PATH_IN_SOURCE')
  if path.suffix in ('.pyc','.o','.a','.plist','.zip'):continue
  if rel.parts[:2]==('vendor','lua-5.3.6')and path.name in ('lua','luac'):continue
  files[ROOT.name+'/'+rel.as_posix()]=path.read_bytes()
 files[ROOT.name+'/test-files/'+a.artifact.name]=a.artifact.read_bytes()
 manifest={name:hashlib.sha256(raw).hexdigest()for name,raw in sorted(files.items())}
 files['SHA256SUMS.json']=(json.dumps(manifest,indent=2,sort_keys=True)+'\n').encode()
 with zipfile.ZipFile(a.output,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=9)as z:
  for name,raw in sorted(files.items()):
   info=zipfile.ZipInfo(name,date_time=(2026,12,11,0,0,0));info.external_attr=0o100644<<16;info.compress_type=zipfile.ZIP_DEFLATED;z.writestr(info,raw)
 with zipfile.ZipFile(a.output)as z:
  assert z.testzip()is None
  assert all(hashlib.sha256(z.read(name)).hexdigest()==digest for name,digest in manifest.items())
 print(json.dumps({'file':str(a.output),'bytes':a.output.stat().st_size,'entries':len(files),'sha256':hashlib.sha256(a.output.read_bytes()).hexdigest()}))

if __name__=='__main__':main()
