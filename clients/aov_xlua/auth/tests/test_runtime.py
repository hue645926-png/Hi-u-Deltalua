import base64
import hashlib
import json
import os
from pathlib import Path
import secrets
import subprocess
import time
import unittest
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import padding,rsa

ROOT=Path(__file__).resolve().parents[1]
LUA=os.environ.get('LUA',str(ROOT.parent/'vendor/lua-5.3.6/src/lua'))
def b64(data):return base64.urlsafe_b64encode(data).decode().rstrip('=')

class RuntimeTest(unittest.TestCase):
 def test_signed_login_lifecycle(self):
  key=rsa.generate_private_key(public_exponent=65537,key_size=2048)
  modulus=b64(key.public_key().public_numbers().n.to_bytes(256,'big'))
  config={'endpoint':'https://owned.example','issuer':'test-nvh','audience':'NVHMOD','game':'aov','client_abi':'aov-xlua-5013-v1','public_key':{'e':'AQAB','n':modulus,'kid':'local-fixture'},'release_id':'aov-5013-local-test','payload_sha256':'1'*64,'test_key':'NVH-LOCAL-TEST-KEY-ONLY','now':int(time.time())}
  proc=subprocess.Popen([LUA,str(ROOT/'tests/runtime_driver.lua'),str(ROOT)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
  def reply(value):proc.stdin.write(json.dumps(value)+'\n');proc.stdin.flush()
  reply(config)
  mode='normal';challenge=None;device='AOV1_'+b64(secrets.token_bytes(32));refresh=b64(secrets.token_bytes(32));logins=renewals=0
  try:
   while True:
    line=proc.stdout.readline()
    if not line:break
    msg=json.loads(line)
    if msg.get('done'):
     self.assertEqual(msg['checks'],24);break
    path,data,t=msg['path'],msg['data'],msg['t'];status,body=200,{}
    if path=='/test/mode':mode=data['value']
    elif mode=='offline':status,body=0,{'message':'network unavailable'}
    elif path=='/api/auth/install':body={'ok':True,'device_id':device}
    elif path=='/api/auth/challenge':
     self.assertEqual(data['device_id'],device)
     challenge={**data,'nonce':b64(secrets.token_bytes(32)),'challenge_id':secrets.token_hex(16)}
     body={'ok':True,'nonce':challenge['nonce'],'challenge_id':challenge['challenge_id']}
    elif path in ('/api/auth/login','/api/auth/refresh'):
     self.assertEqual(data['device_id'],device);self.assertEqual(data['nonce'],challenge['nonce'])
     if mode=='blocked':status,body=403,{'code':'KEY_BLOCKED','message':'Key đã bị khóa.'}
     else:
      if path.endswith('login'):self.assertEqual(data['key'],config['test_key']);logins+=1
      else:self.assertEqual(data['refresh_token'],refresh);renewals+=1
      now=int(config['now']+t)
      claims={'game':'aov','client_abi':'aov-xlua-5013-v1','iss':config['issuer'],'aud':config['audience'],'kid':'local-fixture','sub':'1234567890abcdef','sid':'session-local','did':hashlib.sha256(device.encode()).hexdigest(),'rid':config['release_id'],'nonce':data['nonce'],'cnonce':challenge['client_nonce'],'iat':now,'nbf':now,'exp':now+240,'lexp':now+86400,'features':['core'],'psha':config['payload_sha256'],'pk_enc':b64(secrets.token_bytes(32)),'pk_mac':b64(secrets.token_bytes(32))}
      if mode=='bad_game':claims['game']='dfm'
      if mode=='bad_abi':claims['client_abi']='dfm-lua53-v1'
      if mode=='bad_audience':claims['aud']='other'
      if mode=='bad_device':claims['did']='0'*64
      if mode=='bad_nonce':claims['nonce']='bad'
      if mode=='bad_cnonce':claims['cnonce']='bad'
      if mode=='bad_hash':claims['psha']='0'*64
      if mode=='expired':claims['exp']=now-1
      header={'alg':'RS256','typ':'JWT','kid':'wrong'if mode=='bad_kid'else 'local-fixture'}
      signed=b64(json.dumps(header).encode())+'.'+b64(json.dumps(claims).encode())
      sig=key.sign(signed.encode(),padding.PKCS1v15(),hashes.SHA256())
      if mode=='tamper_signature':sig=bytes([sig[0]^1])+sig[1:]
      refresh=b64(secrets.token_bytes(32))
      body={'ok':True,'token':signed+'.'+b64(sig),'refresh_token':refresh}
    else:raise AssertionError(path)
    reply({'status':status,'body':body})
   proc.stdin.close();proc.wait(timeout=15)
   self.assertEqual(proc.returncode,0,proc.stderr.read())
   self.assertGreaterEqual(logins,10);self.assertGreaterEqual(renewals,1)
  finally:
   if proc.poll()is None:proc.kill();proc.wait()
   if not proc.stdin.closed:proc.stdin.close()
   proc.stdout.close();proc.stderr.close()

if __name__=='__main__':unittest.main()
