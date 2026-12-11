#!/usr/bin/env python3
"""Recheck recorded RVA byte ranges in the pinned arm64 Mach-O (Python stdlib)."""
import argparse,hashlib,json,struct
from pathlib import Path
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('binary',type=Path)
p.add_argument('--out',type=Path)
a=p.parse_args()
report=json.loads((Path(__file__).parent/'native-runtime-evidence.json').read_text())
raw=a.binary.read_bytes()
assert hashlib.sha256(raw).hexdigest()==report['native_sha256'],'WRONG_GAME_BINARY'
assert struct.unpack_from('<I',raw)[0]==0xfeedfacf,'MACHO64_REQUIRED'
segments=[];offset=32
for _ in range(struct.unpack_from('<I',raw,16)[0]):
 command,size=struct.unpack_from('<II',raw,offset)
 if command==0x19:
  va,vsize,fileoff,filesize=struct.unpack_from('<QQQQ',raw,offset+24)
  segments.append((va,fileoff,filesize))
 offset+=size
for region in report['regions']:
 start,end=int(region['rva_start'],16),int(region['rva_end_exclusive'],16)
 va,fileoff,filesize=next(s for s in segments if s[0]<=start and end<=s[0]+s[2])
 data=raw[fileoff+start-va:fileoff+end-va]
 assert hashlib.sha256(data).hexdigest()==region['sha256'],region['name']
 if a.out:
  a.out.mkdir(parents=True,exist_ok=True)
  (a.out/(region['name']+'.bin')).write_bytes(data)
print('PASS:',len(report['regions']),'recorded native regions; no target execution')
