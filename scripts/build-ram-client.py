#!/usr/bin/env python3
"""Build a thin login client. Files 30/31 are markers, not a local menu fallback."""
import argparse,hashlib,json,subprocess,os
from pathlib import Path
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--config',type=Path,required=True);p.add_argument('--out',type=Path,required=True);p.add_argument('--single-file',action='store_true');p.add_argument('--device-info',action='store_true');p.add_argument('--channel');p.add_argument('--luac',default=os.environ.get('LUAC','luac5.3'));a=p.parse_args()
root=Path(__file__).resolve().parents[1];config=json.loads(a.config.read_text());assert config['payload_delivery']=='ram_v1' and config['payload_layout']=='bundle_v1' and config['login_mode']=='manual'
if a.single_file:config['inline_bootstrap']=True
if a.device_info:config['device_identity']=True
if a.channel:
 config.update(channel_id=a.channel,abi='dfm-lua53-v1',max_payload_bytes=4194304)
 for key in ['release_id','payload_sha256','payload_bytes']:config.pop(key,None)
single=bool(config.get('inline_bootstrap'))
a.out.mkdir(parents=True,exist_ok=True);(a.out/'PUBLIC_CONFIG.json').write_text(json.dumps(config,indent=2)+'\n')
runtime=a.out/'TEST/Saved/LuaDebug/LuaSource/DFM/BusinessEntrance';runtime.mkdir(parents=True,exist_ok=True)
r=subprocess.run(['python3',str(root/'scripts/build-native.py'),'--config',str(a.out/'PUBLIC_CONFIG.json'),'--out',str(runtime),'--luac',a.luac],capture_output=True,text=True,check=True);report=json.loads(r.stdout)
(runtime.parent/'bootstrap.source.lua').unlink(missing_ok=True)
if single:
 for name in ['0','30','31']:(runtime/name).unlink(missing_ok=True)
else:(runtime/'31').write_bytes(b'NVHRAM1\nNo local menu. Authenticated download to RAM only.\n')
assert {p.name for p in runtime.iterdir()}==({'EntranceFlow.lua'}if single else{'0','30','31','EntranceFlow.lua'})
report.update(boot_build='CHANNEL_V15'if config.get('channel_id')else 'DEVICE_V14'if config.get('device_identity')else('SINGLE_FILE_V13'if single else 'RAM_MENU_V12'),login_build='LOGIN_PROGRESS_V17',menu_version_display='signed token version; channel-selected release',loading_progress='completed auth stages + downloaded response + processed bytes + compile + runtime.ready; never elapsed-time progress',progress_complete_when='runtime.ready',release_id=config.get('release_id'),channel_id=config.get('channel_id'),payload_delivery='ram_v1',payload_layout='bundle_v1',payload_sha256=config.get('payload_sha256'),server_menu_bytes=config.get('payload_bytes'),client_contains_menu=False,client_has_plaintext_or_encrypted_core=False,menu_load='authenticated HTTPS POST -> memory -> signed SHA256 check -> load',transport_encoding='base64url ASCII; encoding only, no payload encryption',menu_disk_cache=False,manual_login=True,phone_tested=False,legacy_server_releases_supported=True,files={p.name:{'bytes':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}for p in sorted(runtime.iterdir())})
(a.out/'BUILD_REPORT.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({'release_id':config.get('release_id'),'channel_id':config.get('channel_id'),'boot_build':report['boot_build'],'client_contains_menu':False,'files':{k:v['bytes']for k,v in report['files'].items()}}))
