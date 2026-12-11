#!/usr/bin/env python3
"""Package source, reading views, fixed dependencies, evidence, and the test file."""
import argparse
import hashlib
import json
from pathlib import Path
import zipfile
ROOT=Path(__file__).resolve().parents[1]

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--artifact',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
 selected={}
 for path in sorted(ROOT.rglob('*')):
  if not path.is_file():continue
  relative=path.relative_to(ROOT)
  if any(part in ('__pycache__','build','.git')for part in relative.parts):continue
  if path.suffix in ('.pyc','.plist','.zip'):continue
  selected[ROOT.name+'/'+relative.as_posix()]=path.read_bytes()
 selected[ROOT.name+'/test-files/'+a.artifact.name]=a.artifact.read_bytes()
 hashes={name:hashlib.sha256(raw).hexdigest()for name,raw in selected.items()}
 selected['SHA256SUMS.json']=(json.dumps(hashes,sort_keys=True,indent=2)+'\n').encode()
 with zipfile.ZipFile(a.output,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=9)as archive:
  for name,raw in sorted(selected.items()):
   info=zipfile.ZipInfo(name,date_time=(2026,12,10,0,0,0));info.external_attr=0o100644<<16;info.compress_type=zipfile.ZIP_DEFLATED;archive.writestr(info,raw)
 with zipfile.ZipFile(a.output)as archive:
  assert archive.testzip()is None
  assert all(hashlib.sha256(archive.read(name)).hexdigest()==value for name,value in hashes.items())
 print(json.dumps({'file':str(a.output),'bytes':a.output.stat().st_size,'entries':len(selected),'sha256':hashlib.sha256(a.output.read_bytes()).hexdigest()}))

if __name__=='__main__':main()
