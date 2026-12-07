-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDSimpl<truncated>
-- Debug sources: @SystemSettingHDSimpleDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDSimpl_truncated = {}

-- Original source @SystemSettingHDSimpleDesc.lua, lines 12-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDSimpl<truncated>][string:Ctor]
SystemSettingHDSimpl_truncated.Ctor = function(self)
  self._wtTextTitle = self:Wnd("Title", UITextBlock)
  self._wtText = self:Wnd("TextBlock_3", UITextBlock)
  self._wtImage = self:Wnd("Image_537", UIImage)
  self._wtText:SetText("")
  self._wtImage:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @SystemSettingHDSimpleDesc.lua, lines 21-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDSimpl<truncated>][string:OnInitContent]
SystemSettingHDSimpl_truncated.OnInitContent = function(self, data)
  self._wtTextTitle:SelfHitTestInvisible()
  self._wtTextTitle:SetText(data.title)
  self._wtText:SelfHitTestInvisible()
  self._wtText:SetText(data.descText)
  if data.descImage.AssetPathName == "None" then
    self._wtImage:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtImage:SetVisibility(ESlateVisibility.Visible)
    self._wtImage:AsyncSetImagePath(data.descImage)
  end
end

-- Original source @SystemSettingHDSimpleDesc.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDSimpl<truncated>][string:OnReleaseContent]
SystemSettingHDSimpl_truncated.OnReleaseContent = function(self)
  self._wtTextTitle:SetText("")
  self._wtText:SetText("")
  self._wtImage:SetBrushResourceObject(nil)
  self._wtImage.usingImagePath = nil
end

return SystemSettingHDSimpl_truncated
