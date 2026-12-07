-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSensitivityInstructi<truncated>
-- Debug sources: @SystemSettingSensitivityInstructions.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingSensitivityInstructi_truncated = {}

-- Original source @SystemSettingSensitivityInstructions.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSensitivityInstructi<truncated>][string:Ctor]
SystemSettingSensitivityInstructi_truncated.Ctor = function(self)
  self:Wnd("WBP_CommonPopWindowsV2", UIWidgetBase):BindCloseCallBack(CreateCallBack(self._OnCloseBtnClicked, self))
end

-- Original source @SystemSettingSensitivityInstructions.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSensitivityInstructi<truncated>][string:_OnCloseBtnClicked]
SystemSettingSensitivityInstructi_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

return SystemSettingSensitivityInstructi_truncated
