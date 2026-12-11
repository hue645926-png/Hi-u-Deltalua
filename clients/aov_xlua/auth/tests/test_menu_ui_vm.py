import unittest
from menu_ui_vm import MenuUIVM

class MenuUIExecutionTest(unittest.TestCase):
 def test_first_getter_call_builds_complete_menu_without_touch(self):
  vm=MenuUIVM();world=vm.render_frame()
  self.assertIn((24,[vm.framework]),vm.calls,'UI helper requires the real instance argument')
  for name in ['__nvhMenuCanvas','__nvhPanel','__nvhHeaderTx','__nvhClose','__nvhTab0','__nvhSw0']:
   self.assertIn(name,world)
  title=world['__nvhHeaderTx'].components['UnityEngine.UI.Text']
  self.assertTrue(title.values['text']);self.assertIsNotNone(title.values['font'])
  self.assertEqual(vm.framework.values['__mCalls'],1)
  self.assertEqual(vm.framework.values['__nvhUiCalls'],1)
 def test_getter_early_and_config_paths_both_invoke_ui_preserve_return(self):
  vm=MenuUIVM()
  for _ in range(40):vm.render_frame()
  self.assertEqual(sum(bid==24 for bid,_ in vm.calls),40)
  self.assertEqual(vm.framework.values['__mCalls'],40)
  self.assertEqual(vm.framework.values['__nvhUiCalls'],40)
 def test_ui_failure_is_observable_instead_of_only_a_generic_timeout(self):
  vm=MenuUIVM();vm.fail=('UnityEngine.GameObject','.ctor');vm.render_frame()
  self.assertEqual(vm.prefs.get('NVHMOD.AOV.menu.ui.error'),1)
  self.assertNotIn('__nvhMenuCanvas',vm.world)

if __name__=='__main__':unittest.main()
