-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDJumpItem
-- Debug sources: @SystemSettingHDJumpItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDJumpItem = {}

-- Original source @SystemSettingHDJumpItem.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDJumpItem][string:Ctor]
SystemSettingHDJumpItem.Ctor = function(self)
  self._wtJumpBtn = self:Wnd("_wtJumpBtn", UIButton)
  self._wtTextBlock = self:Wnd("TextBlock", UITextBlock)
  if CommonSettingLogicHD.IsValidID(self.ID) then
    self:RegistJumpOnClick()
  end
end

-- Original source @SystemSettingHDJumpItem.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDJumpItem][string:OnOpen]
SystemSettingHDJumpItem.OnOpen = function(self)
  self:Super().OnOpen(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
end

-- Original source @SystemSettingHDJumpItem.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDJumpItem][string:_OnJump]
SystemSettingHDJumpItem.OnJump = function(self)
  SettingRegLogicHD.RunJump(self.ID)
end

-- Original source @SystemSettingHDJumpItem.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDJumpItem][string:RegistJumpOnClick]
SystemSettingHDJumpItem.RegistJumpOnClick = function(self)
  self._wtJumpBtn:Event("OnClicked", self._OnJump, self)
end

-- Original source @SystemSettingHDJumpItem.lua, lines 38-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDJumpItem][string:OnReloadSetting]
SystemSettingHDJumpItem.OnReloadSetting = function(self)
end

-- Original source @SystemSettingHDJumpItem.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDJumpItem][string:SetTxt]
SystemSettingHDJumpItem.SetTxt = function(self, txt)
  if txt then
    self._wtTextBlock:SetText(txt)
  end
end

return SystemSettingHDJumpItem
