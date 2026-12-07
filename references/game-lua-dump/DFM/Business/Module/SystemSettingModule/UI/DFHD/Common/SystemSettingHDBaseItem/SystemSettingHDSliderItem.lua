-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem
-- Debug sources: @SystemSettingHDSliderItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDBaseItem = {}

-- Original source @SystemSettingHDSliderItem.lua, lines 281-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:_OnInputTypeChanged]
SystemSettingHDBaseItem.OnInputTypeChanged = function(self, inputType)
  if self._wtSlider.BpEnableNumInput then
    if inputType == EGPInputType.Gamepad then
      self._wtEditableText:Collapsed()
      self._wtText:SelfHitTestInvisible()
    else
      self._wtEditableText:Visible()
      self._wtText:Collapsed()
    end
  end
end

return SystemSettingHDBaseItem
