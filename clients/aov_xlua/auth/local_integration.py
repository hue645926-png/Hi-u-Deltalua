#!/usr/bin/env python3
"""Exercise compiled AOV bridge, actual Lua output and the real Worker locally."""
import argparse,json,os,shutil,subprocess,tempfile,urllib.request
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--server-root',type=Path,required=True);a=p.parse_args()
node=subprocess.Popen(['node',str(a.server_root/'scripts/aov-local-fixture.mjs')],cwd=a.server_root,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
try:
 info=json.loads(node.stdout.readline())
 with urllib.request.urlopen(info['endpoint']+'/api/aov/v1/config',timeout=10)as r:public=json.load(r)
 with tempfile.TemporaryDirectory(prefix='aov-local-')as directory:
  target=Path(directory)/'client'
  def ignore(path,names):return [n for n in names if n=='__pycache__'or path==str(ROOT)and n in ['build','source']]
  shutil.copytree(ROOT,target,ignore=ignore)
  settings={k:public[k]for k in ['issuer','audience','public_key']};settings.update(endpoint=info['endpoint'],test_only=True)
  config=target/'auth/panel-settings.json';config.write_text(json.dumps(settings))
  build=subprocess.run(['python3',str(target/'auth/build_login_patch.py')],cwd=target,capture_output=True,text=True)
  assert build.returncode==0,build.stderr
  report=target/'auth/local-report.json'
  run=subprocess.run(['python3',str(target/'auth/smoke_aov.py'),'--lua',str(target/'vendor/lua-5.3.6/src/lua'),'--test-password-stdin','--report',str(report)],input=info['password']+'\n',text=True,capture_output=True,timeout=90)
  if run.returncode:raise RuntimeError(run.stderr[-3000:])
  result=json.loads(report.read_text())
  assert result['synthetic_license_blocked']and result['admin_logged_out']and result['dedicated_aov_api']
  (ROOT/'auth/local-integration-report.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n')
  print(json.dumps({'worker':'real local Worker/D1','native_ifix':'interpreted; C# APIs modeled','lua_output':'executed by Lua5.3','signed_login':result['observed']['signature_verified'],'refresh':result['successful_refreshes'],'revocation':result['observed']['revocation_verified'],'synthetic_key_blocked':True,'ios_game_tested':False}))
finally:
 node.terminate()
 try:node.wait(timeout=5)
 except subprocess.TimeoutExpired:node.kill();node.wait()
