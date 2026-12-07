-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetDropDo<truncated>
-- Debug sources: @DisplayInputPresetDropDownItem_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplayInputPresetDropDo_truncated = {}

-- Original source @DisplayInputPresetDropDownItem_Gamepad.lua, lines 18-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetDropDo<truncated>][string:InitDropDownBox]
DisplayInputPresetDropDo_truncated.InitDropDownBox = function(self, itemsKeyTextArr, itemsRightTextArr, initIndex, ...)
  SystemSettingHDDropDownItem_Gamepad.InitDropDownBox(self, itemsKeyTextArr, itemsRightTextArr, initIndex, ...)
  local args = {
    ...
  }
  self._displayInputPreset = args[1]
  self._Outer = args[2]
  self._OnHoveredCallbck = args[3]
  self._fakeID = args[4]
end

-- Original source @DisplayInputPresetDropDownItem_Gamepad.lua, lines 32-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetDropDo<truncated>][string:_OnMouseEnter]
DisplayInputPresetDropDo_truncated.OnMouseEnter = function(self, _, _)
  if self._Outer and self._OnHoveredCallbck then
    self._OnHoveredCallbck(self._Outer, self)
  end
  Module.SystemSetting.Field:SetCurrentSettingItemId(self._fakeID)
end

-- Original source @DisplayInputPresetDropDownItem_Gamepad.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetDropDo<truncated>][string:_OnMouseLeave]
DisplayInputPresetDropDo_truncated.OnMouseLeave = function(self, _, _)
  Module.SystemSetting.Field:SetCurrentSettingItemId(nil)
end

return DisplayInputPresetDropDo_truncated
