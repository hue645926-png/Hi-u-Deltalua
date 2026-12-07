-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DiplayInputPresetHighlig<truncated>
-- Debug sources: @DiplayInputPresetHighlight_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DiplayInputPresetHighlig_truncated = {}

-- Original source @DiplayInputPresetHighlight_Gamepad.lua, lines 16-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DiplayInputPresetHighlig<truncated>][string:ShowHighlights]
DiplayInputPresetHighlig_truncated.ShowHighlights = function(self, inputTrigger)
  self:HideAllHighlights()
  if inputTrigger then
    local key1 = inputTrigger:GetKey1()
    local key2 = inputTrigger:GetKey2()
    if key1.KeyName ~= "None" then
      self:HighlightIconByKeyName(key1.KeyName)
    end
    if key2.KeyName ~= "None" then
      self:HighlightIconByKeyName(key2.KeyName)
    end
  end
end

return DiplayInputPresetHighlig_truncated
