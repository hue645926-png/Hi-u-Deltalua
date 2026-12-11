#!/usr/bin/env python3
"""Register a separate fixed auth release and test using a disposable license.

No Worker deploy, no stable-channel change, no owner phone key, no credential output.
"""
import argparse
import base64
import http.cookiejar
import json
from pathlib import Path
import secrets
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import zipfile

HERE=Path(__file__).resolve().parent

class NoRedirect(urllib.request.HTTPRedirectHandler):
 def redirect_request(self,*args,**kwargs):raise RuntimeError('HTTPS_REDIRECT_REJECTED')

def main():
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument('--owner-backup',type=Path)
 p.add_argument('--test-password-stdin',action='store_true')
 p.add_argument('--lua',type=Path,required=True)
 p.add_argument('--report',type=Path,default=HERE/'production-smoke-report.json')
 args=p.parse_args()
 config=json.loads((HERE/'client-config.json').read_text())
 assert config['endpoint']=='https://nvhmod-license-v1.nguyenhieu1842006.workers.dev'or config.get('test_only')and config['endpoint'].startswith('http://127.0.0.1:')
 # Check that the compiled source and the release hash are still the same candidate.
 from build_login_patch import core_manifest
 _,digest=core_manifest(config);assert digest==config['payload_sha256'],'REBUILD_CLIENT_FIRST'
 base=config['endpoint'];csrf=None;license_id=None;proc=None;logged_in=False;blocked=False;created=False;result=None;report=None;successful=False
 events=[]
 opener=urllib.request.build_opener(NoRedirect(),urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar()))
 def request(path,data=None,admin=False,extra_headers=None):
  assert path.startswith('/api/')and not path.startswith('//')
  headers={'User-Agent':'NVHMOD-AOV-XLua/1.0','Accept':'application/json','Origin':base}
  if extra_headers:headers.update(extra_headers)
  if admin and data is not None:headers['X-CSRF-Token']=csrf
  body=None if data is None else json.dumps(data,separators=(',',':')).encode()
  if body is not None:headers['Content-Type']='application/json'
  req=urllib.request.Request(base+path,data=body,headers=headers)
  try:
   with opener.open(req,timeout=25)as r:status=r.status;raw=r.read(1048577)
  except urllib.error.HTTPError as e:status=e.code;raw=e.read(1048577)
  assert len(raw)<=1048576,'RESPONSE_SIZE'
  try:result=json.loads(raw)
  except Exception:raise RuntimeError('NON_JSON_RESPONSE')from None
  assert isinstance(result,dict),'RESPONSE_TYPE'
  events.append({'path':path,'status':status})
  return status,result
 def require(status,body,expected):
  if status!=expected:raise RuntimeError('UNEXPECTED_HTTP_'+str(status)+'_'+str(body.get('code','UNKNOWN')))
 try:
  status,info=request('/api/aov/v1/config')
  require(status,info,200)
  assert info.get('game')=='aov'and info.get('client_abi')==config['client_abi'],'AOV_MODULE_MISMATCH'
  for field in ('issuer','audience','public_key'):assert info[field]==config[field],'AOV_SERVER_IDENTITY_CHANGED'
  if args.test_password_stdin:
   assert config.get('test_only')and base.startswith('http://127.0.0.1:')
   password=sys.stdin.readline().strip()
  else:
   assert args.owner_backup,'OWNER_BACKUP_REQUIRED'
   with zipfile.ZipFile(args.owner_backup)as z:password=json.loads(z.read('.state/production/secrets.json'))['password']
  status,body=request('/api/admin/login',{'password':password});password=None
  require(status,body,200);csrf=body['csrf'];logged_in=True
  status,body=request('/api/admin/settings',admin=True);require(status,body,200)
  for field in ('endpoint','issuer','audience','public_key'):assert body[field]==config[field],'SERVER_IDENTITY_CHANGED'
  status,body=request('/api/admin/releases',admin=True);require(status,body,200)
  existing=next((r for r in body['releases']if r['id']==config['release_id']),None)
  if existing:
   assert existing['payload_sha256']==config['payload_sha256']and existing.get('enabled'),'RELEASE_CONFLICT'
  else:
   def random_key():return base64.urlsafe_b64encode(secrets.token_bytes(32)).decode().rstrip('=')
   version='AOV-XLUA-V14-RUNTIME-REBUILD'if config.get('runtime_menu_required')else 'AOV-XLUA-V1'
   status,body=request('/api/admin/releases',{'id':config['release_id'],'version':version,'payload_sha256':config['payload_sha256'],'enc':random_key(),'mac':random_key()},admin=True)
   require(status,body,201);created=True
  status,body=request('/api/admin/licenses',{'days':1,'device_limit':1,'label':'AOV5013 auth smoke '+config['release_id']},admin=True)
  require(status,body,201);license_id=body['id'];test_key=body['key'];body=None
  # Exercise the actual VM-produced startup strings, delayed GUI and lazy SDK.
  sys.path.insert(0,str(HERE/'tests'))
  from capture_startup import capture,capture_command
  program=HERE/'build/startup-program.json'
  program.write_text(json.dumps({'startup':capture(),'submit':capture_command()},ensure_ascii=False)+'\n')
  proc=subprocess.Popen([str(args.lua),str(HERE/'tests/startup_driver.lua'),str(HERE),str(program),'live'],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
  proc.stdin.write(json.dumps({'key':test_key})+'\n');proc.stdin.flush();test_key=None
  result=None;authenticated=False;refresh_count=0
  from native_vm import NativeVM
  def native_send(url,headers):
   nonlocal refresh_count
   assert url.startswith(base+'/api/aov/v1/auth/')
   path=url[len(base):]
   status,body=request(path,extra_headers=headers)
   if path.endswith('/refresh')and status==200:refresh_count+=1
   return status,json.dumps(body,ensure_ascii=False).encode()
  native_vm=NativeVM(native_send)
  for line in proc.stdout:
   message=json.loads(line)
   if message.get('done'):result=message;break
   if 'native_http'in message:
    reply={'native_reply':native_vm.rpc(message['native_http'])}
    proc.stdin.write(json.dumps(reply,ensure_ascii=False)+'\n');proc.stdin.flush()
    continue
   if 'native_menu'in message:
    reply={'native_reply':native_vm.menu_rpc(message['native_menu'])}
    proc.stdin.write(json.dumps(reply,ensure_ascii=False)+'\n');proc.stdin.flush();continue
   path=message['path']
   if path=='/test/authorized':authenticated=True;status,body=200,{'ok':True}
   elif path=='/test/block':
    assert authenticated and refresh_count>=1,'REFRESH_NOT_OBSERVED'
    status,body=request('/api/admin/licenses/'+license_id+'/block',{},admin=True);require(status,body,200);blocked=True
   else:
    assert path in ('/api/auth/install','/api/auth/challenge','/api/auth/login','/api/auth/refresh')
    status,body=request(path,message['data'])
    if path.endswith('/refresh')and status==200:refresh_count+=1
   proc.stdin.write(json.dumps({'status':status,'body':body},ensure_ascii=False)+'\n');proc.stdin.flush()
  proc.stdin.close();proc.wait(timeout=20)
  stderr=proc.stderr.read()
  # Lua assertions contain only fixed test messages or the service's user-facing status.
  if proc.returncode!=0:raise RuntimeError('LUA_SMOKE_FAILED: '+stderr[-1000:])
  assert result and result['signature_verified']and result['revocation_verified']and result['startup_gui_verified']and result['login_gui_closed_on_verified_success']and refresh_count>=1
  assert all(h.disposes==1 for h in native_vm.handles if h.kind!='request')and all(h.aborted for h in native_vm.handles if h.kind=='request'),'NATIVE_REQUEST_NOT_DISPOSED'
  successful=True
  report={'endpoint':base,'release_id':config['release_id'],'payload_sha256':config['payload_sha256'],'release_created':created,'synthetic_license_id':license_id,'synthetic_license_blocked':blocked,'observed':result,'successful_refreshes':refresh_count,'requests':events,'worker_deployed_by_this_script':False,'production_aov_api_reachable':not config.get('test_only',False),'dedicated_aov_api':True,'test_only':config.get('test_only',False),'stable_channel_changed':False,'ios_game_tested':False}
  args.report.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
  print(json.dumps({k:report[k]for k in ('release_id','release_created','synthetic_license_blocked','successful_refreshes','ios_game_tested')}))
 finally:
  if proc:
   if proc.poll()is None:proc.kill();proc.wait()
   for s in (proc.stdin,proc.stdout,proc.stderr):
    if s and not s.closed:s.close()
  if license_id and not blocked:
   status,body=request('/api/admin/licenses/'+license_id+'/block',{},admin=True)
   if status!=200:raise RuntimeError('SYNTHETIC_KEY_CLEANUP_FAILED')
  if logged_in and created and not successful:
   status,body=request('/api/admin/releases/'+config['release_id']+'/disable',{},admin=True)
   if status!=200:raise RuntimeError('CANDIDATE_RELEASE_CLEANUP_FAILED')
  if logged_in:
   status,body=request('/api/admin/logout',{},admin=True)
   if status!=200:raise RuntimeError('ADMIN_LOGOUT_FAILED')
   if report is not None:
    report['admin_logged_out']=True;report['requests']=events
    args.report.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')

if __name__=='__main__':main()
