-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHitEf<truncated>
-- Debug sources: @SystemSettingHDHitEffectDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDHitEf_truncated = {}

-- Original source @SystemSettingHDHitEffectDesc.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHitEf<truncated>][string:Ctor]
SystemSettingHDHitEf_truncated.Ctor = function(self)
  self._wtTitle = self:Wnd("Title", UITextBlock)
  self._wtText = self:Wnd("TextBlock_3", UITextBlock)
  self._wtTitle:SetText("")
  self._wtText:SetText("")
end

-- Original source @SystemSettingHDHitEffectDesc.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHitEf<truncated>][string:OnInitContent]
SystemSettingHDHitEf_truncated.OnInitContent = function(self, data)
  self._wtTitle:SetText(data.title)
  self._wtText:SetText(data.descText)
end

-- Original source @SystemSettingHDHitEffectDesc.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHitEf<truncated>][string:OnReleaseContent]
SystemSettingHDHitEf_truncated.OnReleaseContent = function(self)
end

-- Original source @SystemSettingHDHitEffectDesc.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDHitEf<truncated>][string:OnValueUpdate]
SystemSettingHDHitEf_truncated.OnValueUpdate = function(self, id, value)
  self:SetColor(value)
end

return SystemSettingHDHitEf_truncated
