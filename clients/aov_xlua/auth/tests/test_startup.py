import json
import os
from pathlib import Path
import subprocess
import unittest
ROOT=Path(__file__).resolve().parents[1]
LUA=os.environ.get('LUA',str(ROOT.parent/'vendor/lua-5.3.6/src/lua'))
from capture_startup import capture,capture_command

class StartupIntegrationTest(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.program=ROOT/'build/startup-program.json'
  cls.program.write_text(json.dumps({'startup':capture(),'submit':capture_command()},ensure_ascii=False)+'\n')
 def run_scenario(self,scenario):
  from native_vm import NativeVM
  send=None if scenario in ('timeout','close_pending')else lambda u,h:(503,b'{"message":"synthetic offline"}')
  vm=NativeVM(send)
  if scenario=='publisher_failure':vm.fail=('XLua.LuaEnv','DoString')
  if scenario=='missing_http':vm.fail=('System.Net.WebRequest','Create')
  proc=subprocess.Popen([LUA,str(ROOT/'tests/startup_driver.lua'),str(ROOT),str(self.program),scenario],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
  output=[]
  try:
   for line in proc.stdout:
    if not line.startswith('{'):output.append(line);continue
    message=json.loads(line)
    self.assertTrue('native_http'in message or'native_menu'in message)
    response={'native_reply':vm.rpc(message['native_http'])if'native_http'in message else vm.menu_rpc(message['native_menu'])}
    proc.stdin.write(json.dumps(response)+'\n');proc.stdin.flush()
   proc.stdin.close();proc.wait(timeout=15)
   self.assertEqual(proc.returncode,0,proc.stderr.read())
   self.assertIn('Original client path passed',''.join(output))
   self.assertTrue(all(h.disposes==1 for h in vm.handles if h.kind!='request'))
   self.assertTrue(all(h.aborted for h in vm.handles if h.kind=='request'))
  finally:
   if proc.poll()is None:proc.kill();proc.wait()
   for stream in (proc.stdin,proc.stdout,proc.stderr):
    if not stream.closed:stream.close()
 def test_publish_failure_reports_diagnostic_on_original_gui(self):self.run_scenario('publisher_failure')
 def test_original_delayed_gui_without_preseeded_auth(self):self.run_scenario('idle')
 def test_missing_http_preserves_original_gui(self):self.run_scenario('missing_http')
 def test_network_failure_allows_retry(self):self.run_scenario('network_failure')
 def test_invalid_key_has_no_request(self):self.run_scenario('invalid_key')
 def test_close_pending_cleans_gui_callback(self):self.run_scenario('close_pending')
 def test_request_timeout_restores_original_gui(self):self.run_scenario('timeout')

if __name__=='__main__':unittest.main()
