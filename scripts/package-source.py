#!/usr/bin/env python3
from pathlib import Path
import zipfile,hashlib,json,sys
root=Path(__file__).resolve().parents[1];out=Path(sys.argv[1])if len(sys.argv)>1 else root/'artifacts';out.mkdir(parents=True,exist_ok=True)
allowed=['README.md','START_HERE.md','AGENTS.md','OPEN_READABLE_ENGINE.md','package.json','package-lock.json','wrangler.jsonc','.gitignore','.gitattributes','src','migrations','public','lua','menu','compiler','client-base','scripts','tests','handoff','references','client-current']
files=[]
for name in allowed:
 p=root/name
 files.extend([p]if p.is_file()else[p for p in p.rglob('*')if p.is_file()and '__pycache__'not in p.parts])
assert not any(p.name in{'secrets.json','.dev.vars','LOCAL_ACCESS.txt','OWNER_ACCESS.txt'}or'.state'in p.parts or'node_modules'in p.parts for p in files)
release=Path(sys.argv[2]).resolve()if len(sys.argv)>2 else None
ram=bool(release and json.loads((release/'PUBLIC_CONFIG.json').read_text()).get('payload_delivery')=='ram_v1')
channel=bool(release and json.loads((release/'PUBLIC_CONFIG.json').read_text()).get('channel_id'))
device=bool(release and json.loads((release/'PUBLIC_CONFIG.json').read_text()).get('device_identity'))
report={'api_and_lua':(root/'test-all.log').read_text(),'browser':(root/'test-browser.log').read_text(),'workers_d1':(root/'test-workerd.log').read_text(),'worker_dry_run':(root/('test-deploy-channel.log'if channel else 'test-deploy-device.log'if device else('test-deploy-ram.log'if ram else 'test-deploy.log'))).read_text(),'real_phone_tested':False,'deployed':False}
production=root/('.state/production/channel-v15-smoke-report.json'if channel else '.state/production/device-v14-smoke-report.json'if device else('.state/production/ram-v12-smoke-report.json'if ram else '.state/production/smoke-report.json'))
if production.exists():
 report['production']=json.loads(production.read_text());report['deployed']=bool(report['production'].get('done'))
if channel:
 report['menu_service_validation']=(root/'test-workerd-menu.log').read_text()
 assert 'Workers/D1/Menu PASS' in report['menu_service_validation']
 if report['deployed']:assert report['production']['native_validation']['done'] and report['production']['original_active_restored']
if release:report['runtime_build']=json.loads((release/'BUILD_REPORT.json').read_text())
engine_report=root/'.state/production/engine-v16-source-report.json'
if engine_report.exists():report['readable_engine_v16']=json.loads(engine_report.read_text())
engine_repair_report=root/'.state/production/engine-v16-1-activation-report.json'
if engine_repair_report.exists():report['readable_engine_v16_1']=json.loads(engine_repair_report.read_text())
engine_render_report=root/'.state/production/engine-v16-2-activation-report.json'
if engine_render_report.exists():report['readable_engine_v16_2']=json.loads(engine_render_report.read_text())
engine_interaction_report=root/'.state/production/engine-v16-3-activation-report.json'
if engine_interaction_report.exists():report['readable_engine_v16_3']=json.loads(engine_interaction_report.read_text())
engine_dump_report=root/'.state/production/engine-v16-4-activation-report.json'
if engine_dump_report.exists():report['readable_engine_v16_4']=json.loads(engine_dump_report.read_text())
engine_ready_report=root/'.state/production/engine-v16-5-activation-report.json'
if engine_ready_report.exists():report['readable_engine_v16_5']=json.loads(engine_ready_report.read_text())
login_progress_report=root/'.state/production/login-progress-v17-native-report.json'
if login_progress_report.exists():report['login_progress_v17']=json.loads(login_progress_report.read_text())
assert 'fail 0'in report['api_and_lua'] and 'Browser PASS'in report['browser'] and 'Workers/D1 PASS'in report['workers_d1'] and '--dry-run: exiting now'in report['worker_dry_run']
checks=''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+p.relative_to(root).as_posix()+'\n'for p in sorted(files))
archive=out/'NVHMOD_V1_ONLINE_SOURCE.zip'
with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED)as z:
 for p in sorted(files):z.write(p,'NVHMOD_V1_ONLINE/'+p.relative_to(root).as_posix())
 z.writestr('NVHMOD_V1_ONLINE/TEST_REPORT.json',json.dumps(report,ensure_ascii=False,indent=2))
 z.writestr('NVHMOD_V1_ONLINE/SHA256SUMS',checks)
 if report['deployed']:z.writestr('NVHMOD_V1_ONLINE/DEPLOYED_PUBLIC_CONFIG.json',((release/'PUBLIC_CONFIG.json')if release else root/'.state/production/PUBLIC_CONFIG.json').read_text())
with zipfile.ZipFile(archive)as z:
 assert z.testzip()is None
 names=z.namelist();assert not any('/.state/'in n or'PRIVATE'in n or'.dev.vars'in n for n in names)
print(json.dumps({'archive':str(archive),'bytes':archive.stat().st_size,'files':len(files),'sha256':hashlib.sha256(archive.read_bytes()).hexdigest(),'production_secrets_included':False}))
