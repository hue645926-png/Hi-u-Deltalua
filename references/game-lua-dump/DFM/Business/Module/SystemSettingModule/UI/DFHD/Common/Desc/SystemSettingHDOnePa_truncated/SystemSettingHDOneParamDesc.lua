-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDOnePa<truncated>
-- Debug sources: @SystemSettingHDOneParamDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDOnePa_truncated = {}

-- Original source @SystemSettingHDOneParamDesc.lua, lines 14-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDOnePa<truncated>][string:Ctor]
SystemSettingHDOnePa_truncated.Ctor = function(self)
  self._wtText = self:Wnd("TextBlock_3", UITextBlock)
  self._wtImage = self:Wnd("Image_537", UIImage)
  self._wtTextValue = self:Wnd("_wtTextValue", UITextBlock)
  self._wtText:SetText("")
  self._wtTextValue:SetText("")
  self._wtImage:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @SystemSettingHDOneParamDesc.lua, lines 25-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDOnePa<truncated>][string:OnInitContent]
SystemSettingHDOnePa_truncated.OnInitContent = function(self, data)
  self._wtText:SetText(data.descText)
  if data.descImage.AssetPathName == "None" then
    self._wtImage:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtImage:SetVisibility(ESlateVisibility.Visible)
    self._wtImage:AsyncSetImagePath(data.descImage)
  end
end

-- Original source @SystemSettingHDOneParamDesc.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDOnePa<truncated>][string:OnReleaseContent]
SystemSettingHDOnePa_truncated.OnReleaseContent = function(self)
  self._wtImage:SetBrushResourceObject(nil)
  self._wtImage.usingImagePath = nil
end

-- Original source @SystemSettingHDOneParamDesc.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDOnePa<truncated>][string:OnValueUpdate]
SystemSettingHDOnePa_truncated.OnValueUpdate = function(self, id, value)
  self._wtTextValue:SetText(tostring(value))
end

return SystemSettingHDOnePa_truncated
