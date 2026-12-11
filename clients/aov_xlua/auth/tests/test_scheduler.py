import os
from pathlib import Path
import subprocess
import unittest
ROOT=Path(__file__).resolve().parents[1]
LUA=os.environ.get('LUA',str(ROOT.parent/'vendor/lua-5.3.6/src/lua'))

class SchedulerTest(unittest.TestCase):
 def test_idle_and_frozen_clock_budget(self):
  result=subprocess.run([LUA,str(ROOT/'tests/budget_driver.lua'),str(ROOT)],capture_output=True,text=True,timeout=10)
  self.assertEqual(result.returncode,0,result.stderr)
  self.assertIn('bounded crypto scheduling passed',result.stdout)

if __name__=='__main__':unittest.main()
