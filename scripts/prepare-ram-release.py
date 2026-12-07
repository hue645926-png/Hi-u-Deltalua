#!/usr/bin/env python3
"""Move a compiled bundle to a private Worker module, never the public assets directory."""
import argparse,base64,hashlib,json
from pathlib import Path
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--payload',type=Path,required=True);p.add_argument('--config',type=Path,required=True)
p.add_argument('--out',type=Path,required=True);p.add_argument('--release-id',required=True)
a=p.parse_args();raw=a.payload.read_bytes();assert raw.startswith(b'NVHB1') and 21<len(raw)<=1048576
sha=hashlib.sha256(raw).hexdigest();wire='NVHR1\n'+base64.urlsafe_b64encode(raw).decode().rstrip('=')
meta={'id':a.release_id,'sha256':sha,'bytes':len(raw),'wire_bytes':len(wire)}
module=Path(__file__).resolve().parents[1]/'src/runtime_payloads.mjs'
module.write_text('// Private Worker module. Never copy to public/ or the phone ZIP.\nconst meta='+json.dumps(meta,separators=(',',':'))+';\nconst wire='+json.dumps(wire)+';\nexport const runtimeMeta=id=>id===meta.id?{...meta}:null;\nexport const runtimeWire=id=>id===meta.id?wire:null;\n')
a.out.mkdir(parents=True,exist_ok=True)
config=json.loads(a.config.read_text());config.update(release_id=a.release_id,payload_sha256=sha,payload_layout='bundle_v1',payload_delivery='ram_v1',payload_bytes=len(raw),login_mode='manual',ready=True)
(a.out/'PUBLIC_CONFIG.json').write_text(json.dumps(config,indent=2)+'\n')
(a.out/'REGISTRATION.json').write_text(json.dumps({'id':a.release_id,'version':'V1 RAM','payload_sha256':sha,'delivery':'ram_v1'},indent=2)+'\n')
print(json.dumps(dict(meta,delivery='ram_v1',client_payload_file=False)))
