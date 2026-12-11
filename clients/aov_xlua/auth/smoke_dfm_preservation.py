#!/usr/bin/env python3
"""Check the existing DFM channel after an AOV backend deployment.

Uses one disposable license, always blocks it, never executes downloaded Lua.
"""
import argparse,base64,hashlib,http.cookiejar,json,secrets,time,urllib.error,urllib.request,zipfile
from pathlib import Path
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import padding,rsa
from smoke_aov import NoRedirect

def unb64(value):return base64.urlsafe_b64decode(value+'='*(-len(value)%4))

def main():
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument('--owner-backup',type=Path,required=True)
 p.add_argument('--before',type=Path,required=True)
 p.add_argument('--report',type=Path,required=True)
 args=p.parse_args()
 config=json.loads((Path(__file__).parent/'client-config.json').read_text())
 before=json.loads(args.before.read_text());base=config['endpoint']
 assert base=='https://nvhmod-license-v1.nguyenhieu1842006.workers.dev'
 opener=urllib.request.build_opener(NoRedirect(),urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar()))
 csrf=None;logged=False;license_id=None;blocked=False;report=None;events=[]
 def request(path,data=None):
  assert path.startswith('/api/')and not path.startswith('//')
  headers={'User-Agent':'NVHMOD-DFM-Regression/1.0','Accept':'application/json','Origin':base}
  if csrf and data is not None:headers['X-CSRF-Token']=csrf
  raw=None if data is None else json.dumps(data).encode()
  if raw is not None:headers['Content-Type']='application/json'
  try:
   with opener.open(urllib.request.Request(base+path,data=raw,headers=headers),timeout=25)as r:
    code=r.status;mime=r.headers.get('Content-Type','');cache=r.headers.get('Cache-Control','');raw=r.read(8*1024*1024+1)
  except urllib.error.HTTPError as e:code=e.code;mime=e.headers.get('Content-Type','');cache=e.headers.get('Cache-Control','');raw=e.read(8*1024*1024+1)
  assert len(raw)<=8*1024*1024,'RESPONSE_SIZE'
  events.append({'path':path,'status':code})
  if 'application/json'in mime:body=json.loads(raw)
  else:body=raw.decode('ascii')
  return code,body,cache
 def ok(path,data=None):
  status,body,_=request(path,data)
  if status not in (200,201):raise RuntimeError('HTTP_'+str(status))
  return body
 try:
  with zipfile.ZipFile(args.owner_backup)as z:password=json.loads(z.read('.state/production/secrets.json'))['password']
  auth=ok('/api/admin/login',{'password':password});password=None;csrf=auth['csrf'];logged=True
  settings=ok('/api/admin/settings')
  for field in ('endpoint','issuer','audience','public_key'):assert settings[field]==config[field],'SERVER_IDENTITY_CHANGED'
  listing=ok('/api/admin/menu-versions');assert listing['channel']==before['channel'],'STABLE_CHANGED'
  release=before['channel']['active_release_id']
  current=next(v for v in listing['versions']if v['id']==release)
  assert current['source_sha256']==before['active_version']['source_sha256'],'STABLE_SOURCE_CHANGED'
  created=ok('/api/admin/licenses',{'days':1,'device_limit':1,'label':'AOV deployment DFM regression; blocked afterward'})
  license_id=created['id'];test_key=created['key'];created=None
  device=ok('/api/auth/install',{})['device_id'];assert len(device)==43
  native_hash=hashlib.sha256(secrets.token_bytes(32)).hexdigest()
  profile={'version':1,'platform':'android','platform_source':'fixture','model':'Synthetic test device','os_version':'test','native_hash':native_hash,'id_source':'ULuaExtension.GetDeviceID','client_build':'AOV_DEPLOY_REGRESSION','package_name':'com.garena.game.dfvn'}
  def challenge(refresh=None):
   nonce=secrets.token_urlsafe(32);data={'device_id':device,'channel_id':'stable','client_nonce':nonce}
   if refresh:data['refresh_token']=refresh
   reply=ok('/api/auth/challenge',data);assert reply['release_id']==release
   return reply,nonce
  key=config['public_key'];public=rsa.RSAPublicNumbers(int.from_bytes(unb64(key['e']),'big'),int.from_bytes(unb64(key['n']),'big')).public_key()
  def claims(token,challenge,client_nonce):
   h,b,s=token.split('.');header=json.loads(unb64(h));value=json.loads(unb64(b))
   assert header['alg']=='RS256'and header['kid']==key['kid']
   public.verify(unb64(s),(h+'.'+b).encode(),padding.PKCS1v15(),hashes.SHA256())
   assert value['iss']==config['issuer']and value['aud']==config['audience']
   assert value['rid']==release and value['channel']=='stable'and value['abi']=='dfm-lua53-v1'
   assert value['nonce']==challenge['nonce']and value['cnonce']==client_nonce
   assert value['did']==hashlib.sha256(device.encode()).hexdigest()and value['dhw']==native_hash
   assert value['nbf']<=time.time()<value['exp']and value['delivery']=='ram_v1'
   assert 'game'not in value and 'client_abi'not in value
   return value
  c,n=challenge();session=ok('/api/auth/login',{'key':test_key,'device_id':device,'release_id':release,'challenge_id':c['challenge_id'],'nonce':c['nonce'],'device_info':profile});test_key=None
  token=claims(session['token'],c,n)
  code,wire,cache=request('/api/runtime/menu',{'token':session['token'],'device_id':device,'device_info':profile})
  assert code==200 and wire.startswith('NVHR1\n')and 'no-store'in cache
  bundle=unb64(wire[6:]);assert len(bundle)==token['pbytes']and hashlib.sha256(bundle).hexdigest()==token['psha']
  wrong={**profile,'native_hash':hashlib.sha256(secrets.token_bytes(32)).hexdigest()}
  code,denied,_=request('/api/runtime/menu',{'token':session['token'],'device_id':device,'device_info':wrong})
  assert code==403 and denied['code']=='DEVICE_MISMATCH'
  c,n=challenge(session['refresh_token'])
  renewed=ok('/api/auth/refresh',{'device_id':device,'device_info':profile,'refresh_token':session['refresh_token'],'challenge_id':c['challenge_id'],'nonce':c['nonce']})
  refreshed=claims(renewed['token'],c,n);assert refreshed['psha']==token['psha']
  ok('/api/admin/licenses/'+license_id+'/block',{});blocked=True
  code,_,_=request('/api/runtime/menu',{'token':renewed['token'],'device_id':device,'device_info':profile});assert code in (401,403)
  after=ok('/api/admin/menu-versions');assert after['channel']==before['channel'],'STABLE_CHANGED'
  report={'endpoint':base,'stable_release':release,'stable_version':current['version'],'stable_source_sha256':current['source_sha256'],'stable_unchanged':True,'public_identity_unchanged':True,'signed_login':True,'download_sha256_verified':True,'download_bytes':len(bundle),'native_device_mismatch_rejected':True,'refresh':True,'revocation':True,'synthetic_license_id':license_id,'synthetic_license_blocked':True,'downloaded_code_executed':False,'ios_game_tested':False}
 finally:
  if license_id and not blocked:ok('/api/admin/licenses/'+license_id+'/block',{})
  if logged:ok('/api/admin/logout',{})
  if report:
   report['admin_logged_out']=True;report['requests']=events;args.report.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
 if report:print(json.dumps({k:report[k]for k in ('stable_release','stable_unchanged','signed_login','refresh','revocation','synthetic_license_blocked')}))

if __name__=='__main__':main()
