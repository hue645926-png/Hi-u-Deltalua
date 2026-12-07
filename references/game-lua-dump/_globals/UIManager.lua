-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager = {}

-- Original source @UIManager.lua, lines 471-475.
-- First live path: PRIMARY.debug.registry[number:134]
UIManager.UIManager = function(self, newCulture)
  loginfo("[UIManager] _OnCultureChanged", newCulture)
  LocalizeTool.RefreshCulture()
  self.Events.evtOnCultureChanged:Invoke(newCulture)
end

return UIManager
