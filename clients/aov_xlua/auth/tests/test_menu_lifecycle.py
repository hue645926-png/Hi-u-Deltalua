import os,subprocess,unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
class MenuLifecycleTest(unittest.TestCase):
 def test_canvas_alone_never_counts_as_a_ready_menu(self):
  lua=os.environ.get('LUA',str(ROOT.parent/'vendor/lua-5.3.6/src/lua'))
  r=subprocess.run([lua,str(ROOT/'tests/menu_lifecycle_driver.lua'),str(ROOT)],capture_output=True,text=True,timeout=10)
  self.assertEqual(r.returncode,0,r.stderr);self.assertIn('Menu lifecycle passed',r.stdout)
 def test_menu_error_survives_the_cleanup_logout_notification(self):
  lua=os.environ.get('LUA',str(ROOT.parent/'vendor/lua-5.3.6/src/lua'))
  r=subprocess.run([lua,str(ROOT/'tests/menu_error_runtime_driver.lua'),str(ROOT)],capture_output=True,text=True,timeout=10)
  self.assertEqual(r.returncode,0,r.stderr);self.assertIn('Menu runtime error passed',r.stdout)
if __name__=='__main__':unittest.main()
