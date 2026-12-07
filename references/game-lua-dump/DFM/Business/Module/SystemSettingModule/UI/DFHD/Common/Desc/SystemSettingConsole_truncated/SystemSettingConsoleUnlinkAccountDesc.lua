-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingConsole<truncated>
-- Debug sources: @SystemSettingConsoleUnlinkAccountDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingConsole_truncated = {}

-- Original source @SystemSettingConsoleUnlinkAccountDesc.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingConsole<truncated>][string:Ctor]
SystemSettingConsole_truncated.Ctor = function(self)
  self._wtText = self:Wnd("UnlinkHintText", UITextBlock)
  self._wtText:SetText("")
  self._wtHintTitle = self:Wnd("UnlinkHintTitle", UITextBlock)
  self._wtHintTitle:Collapsed()
end

-- Original source @SystemSettingConsoleUnlinkAccountDesc.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingConsole<truncated>][string:OnInitContent]
SystemSettingConsole_truncated.OnInitContent = function(self, data)
  self._wtText:SetText(data.descText)
end

-- Original source @SystemSettingConsoleUnlinkAccountDesc.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingConsole<truncated>][string:OnReleaseContent]
SystemSettingConsole_truncated.OnReleaseContent = function(self)
end

-- Original source @SystemSettingConsoleUnlinkAccountDesc.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingConsole<truncated>][string:OnValueUpdate]
SystemSettingConsole_truncated.OnValueUpdate = function(self, id, value)
end

return SystemSettingConsole_truncated
