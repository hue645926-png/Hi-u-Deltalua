"""Device report and touch geometry regressions, using assembled Menu34 code."""
import unittest
from menu_ui_vm import MenuUIVM


class TouchAudit(unittest.TestCase):
    def setUp(self):
        self.vm = MenuUIVM()
        self.vm.render_frame()

    def touch(self, x, y):
        self.vm.touches = [{'phase': 0, 'position': (640 + x, 420 + y)}]
        self.vm.render_frame()

    def test_tab_center(self):
        self.touch(-351, 97.5)
        self.assertEqual(self.vm.prefs.get('__nvhTab'), 1)

    def test_close_center(self):
        self.touch(394, 230.5)
        self.assertEqual(self.vm.prefs.get('__nvhMenuOpen'), 0)

    def test_close_inside_left_edge(self):
        # UI center 394, width 56. x=375 lies nine units inside.
        self.touch(375, 230.5)
        self.assertEqual(self.vm.prefs.get('__nvhMenuOpen'), 0)


class LobbyTimerAudit(unittest.TestCase):
    def test_timer_paints_handles_touch_and_stops_on_unmount(self):
        from native_vm import NativeVM
        vm = NativeVM()
        challenge = vm.parse(vm.menu_rpc({'operation': 'mount'}), 'NVH_AOV_MENU_RESULT')
        result = vm.parse(vm.menu_rpc({'operation': 'mount_ok:' + challenge['challenge']}), 'NVH_AOV_MENU_RESULT')
        self.assertTrue(result['ok'])
        vm.menu_rpc({'operation': 'paint'})
        ui = vm.menu_ui
        self.assertIn('__nvhMenuCanvas', ui.world)
        ui.touches = [{'phase': 0, 'position': (640 + 375, 420 + 230.5)}]
        vm.menu_rpc({'operation': 'paint'})
        self.assertEqual(ui.prefs['__nvhMenuOpen'], 0)
        self.assertEqual([bid for bid, _ in ui.calls], [51, 51])
        vm.menu_rpc({'operation': 'unmount'})
        vm.run(42, [object(), '/__nvh_aov_menu_v1:paint'])
        self.assertIsNone(vm.menu_ui)
        self.assertFalse(vm.game_messages)
