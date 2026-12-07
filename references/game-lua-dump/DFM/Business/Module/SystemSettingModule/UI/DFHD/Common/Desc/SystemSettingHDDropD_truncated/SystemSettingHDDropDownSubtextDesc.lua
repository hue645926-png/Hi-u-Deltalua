-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDDropD<truncated>
-- Debug sources: @SystemSettingHDDropDownSubtextDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDDropD_truncated = {}

-- Original source @SystemSettingHDDropDownSubtextDesc.lua, lines 14-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDDropD<truncated>][string:Ctor]
SystemSettingHDDropD_truncated.Ctor = function(self)
  self._wtTextTitle = self:Wnd("Title", UITextBlock)
  self._wtText = self:Wnd("TextBlock_3", UITextBlock)
  self._wtImage = self:Wnd("Image_537", UIImage)
  self._wtTextValue = self:Wnd("_wtTextValue", UITextBlock)
  self._wtText:SetText("")
  self._wtTextValue:SetText("")
  self._wtImage:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @SystemSettingHDDropDownSubtextDesc.lua, lines 26-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDDropD<truncated>][string:OnInitContent]
SystemSettingHDDropD_truncated.OnInitContent = function(self, data)
  self._wtTextTitle:SetText(data.title)
  self._wtText:SetText(data.descText)
  if data.descImage.AssetPathName == "None" then
    self._wtImage:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtImage:SetVisibility(ESlateVisibility.Visible)
    self._wtImage:AsyncSetImagePath(data.descImage)
  end
  self.descSubTextArr = data.descSubTextArr
end

-- Original source @SystemSettingHDDropDownSubtextDesc.lua, lines 40-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDDropD<truncated>][string:OnReleaseContent]
SystemSettingHDDropD_truncated.OnReleaseContent = function(self)
  self._wtTextTitle:SetText("")
  self._wtImage:SetBrushResourceObject(nil)
  self._wtImage.usingImagePath = nil
  self._wtTextValue:SetText("")
end

-- Original source @SystemSettingHDDropDownSubtextDesc.lua, lines 48-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDDropD<truncated>][string:OnValueUpdate]
SystemSettingHDDropD_truncated.OnValueUpdate = function(self, id, value)
  if value < #self.descSubTextArr and self.descSubTextArr[value + 1] ~= nil then
    self._wtTextValue:SetText(self.descSubTextArr[value + 1])
  end
end

return SystemSettingHDDropD_truncated
