-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GuideMainUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideMainUI = {}

-- Original source @GuideMainUI.lua, lines 14-16.
-- First live path: PRIMARY.debug.registry[number:5264].<upvalue:log>
GuideMainUI.log = function(...)
  loginfo("[GuideMainUI]", ...)
end

-- Original source @GuideMainUI.lua, lines 87-99.
-- First live path: PRIMARY.debug.registry[number:5264]
GuideMainUI.GuideMainUI = function(self, inputType)
  log("_OnInputTypeChanged", inputType)
  if IsHD() and WidgetUtil.IsGamepad() then
    Facade.LuaFramingManager:RegisterFrameTask(function()
      if self._navWidgetCount > 0 then
        WidgetUtil.TryFocusDefaultWidgetByGroup(self.wtNavGroup)
      end
    end)
  end
end

return GuideMainUI
