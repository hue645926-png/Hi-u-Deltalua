import base64,json,unittest
from native_vm import NativeVM

def wire(data):return base64.urlsafe_b64encode(json.dumps(data).encode()).decode().rstrip('=')
class AovNativeHttpTest(unittest.TestCase):
 def result(self,v,op,payload):return v.parse(v.step(op,payload))
 def finish(self,v,id):
  for _ in range(100):
   r=self.result(v,'poll',id)
   if r['code']!=-1:return r
  self.fail('native read did not finish')
 def test_async_get_header_native_state_and_scalar_lua_result(self):
  v=NativeVM();r=self.result(v,'login',wire({'key':'SYNTHETIC-ONLY'}));self.assertEqual(r['code'],-1)
  h=v.handles[0];self.assertEqual(h.method,'GET');self.assertIsNone(h.proxy)
  self.assertNotIn('SYNTHETIC',h.url);self.assertIn('/api/aov/v1/auth/login',h.url)
  self.assertEqual(json.loads(base64.urlsafe_b64decode(h.headers['X-Resource-Manifest-Context']+'==')),{'key':'SYNTHETIC-ONLY'})
  self.assertEqual(self.result(v,'poll',r['id'])['code'],-1)
  payload={'message':"Tiếng Việt ' \\ \n rawset(_G,'ATTACK',1)"}
  h.ready=True;h.code=200;h.body=json.dumps(payload,ensure_ascii=False).encode()
  done=self.finish(v,r['id']);self.assertEqual(done['code'],200);self.assertEqual(json.loads(done['text']),payload)
  self.assertIsNone(v.static_fields[0]);self.assertTrue(h.aborted)
  self.assertTrue(all(x.disposes==1 for x in v.handles if x.kind!='request'))
 def test_http_errors_retain_status_and_response(self):
  for code in [401,403,429,500]:
   v=NativeVM(lambda u,h:(code,b'{"message":"fixture"}'))
   r=self.result(v,'refresh',wire({}));done=self.finish(v,r['id'])
   self.assertEqual(done['code'],code);self.assertEqual(json.loads(done['text'])['message'],'fixture')
 def test_stale_ids_and_busy_start_do_not_abort_another_request(self):
  v=NativeVM();r=self.result(v,'install',wire({}));h=v.handles[0]
  self.assertEqual(self.result(v,'install',wire({}))['code'],0)
  self.assertEqual(self.result(v,'poll','bad-id')['code'],0);self.assertFalse(h.aborted)
  self.assertEqual(self.result(v,'cancel',r['id'])['code'],0);self.assertTrue(h.aborted);self.assertIsNone(v.static_fields[0])
  self.assertEqual(self.result(v,'poll',r['id'])['code'],0)
 def test_partial_failure_and_write_fallback_cleanup(self):
  for owner,name in [('System.Net.WebRequest','Create'),('System.Net.WebRequest','BeginGetResponse'),('System.IO.Stream','BeginRead'),('XLua.LuaEnv','DoString')]:
   with self.subTest(name=name):
    v=NativeVM(lambda u,h:(200,b'{}'));v.fail=(owner,name)
    packet=v.step('install',wire({}))
    if name=='DoString':self.assertIn('NVH-AOV-WRITE',packet['error'])
    else:
     r=v.parse(packet)
     if r['code']==-1:r=self.finish(v,r['id'])
     self.assertEqual(r['code'],0);self.assertIn('MissingMethodException',r['error'])
    self.assertIsNone(v.static_fields[0]);self.assertTrue(all(h.aborted for h in v.handles if h.kind=='request'))
 def test_response_size_cap(self):
  v=NativeVM(lambda u,h:(200,b'x'*131073));r=self.result(v,'install',wire({}));done=self.finish(v,r['id'])
  self.assertEqual(done['code'],0);self.assertIn('SIZE',done['error']);self.assertIsNone(v.static_fields[0])
