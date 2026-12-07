-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDKeySe<truncated>
-- Debug sources: @SystemSettingHDKeySettingFunctionItemDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDKeySe_truncated = {}

-- Original source @SystemSettingHDKeySettingFunctionItemDesc.lua, lines 14-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDKeySe<truncated>][string:Ctor]
SystemSettingHDKeySe_truncated.Ctor = function(self)
  self._wtTextTitle = self:Wnd("Title", UITextBlock)
  self._wtText = self:Wnd("TextBlock_3", UITextBlock)
  self._wtTextConflict = self:Wnd("TextBlock_Conflict", UITextBlock)
  self._wtImage = self:Wnd("Image_537", UIImage)
  self._wtText:SetText("")
  self._wtTextConflict:SetText("")
  self._wtImage:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @SystemSettingHDKeySettingFunctionItemDesc.lua, lines 26-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDKeySe<truncated>][string:OnInitContent]
SystemSettingHDKeySe_truncated.OnInitContent = function(self, data)
  self._wtTextTitle:SetText(data.title)
  self._wtText:SetText(data.descText)
  if data.conflictRows and #data.conflictRows > 0 then
    local conflictTipsTxt = Module.SystemSetting.Config.Loc.HDSetting.KeySettingItemConflictTxt
    for index, row in ipairs(data.conflictRows) do
      if index == 1 then
        conflictTipsTxt = conflictTipsTxt .. row.FunctionName
      else
        conflictTipsTxt = conflictTipsTxt .. string.format(Module.SystemSetting.Config.Loc.HDSetting.DUNHAOTxt, row.FunctionName)
      end
    end
    self._wtTextConflict:SetText(conflictTipsTxt)
  end
  if data.descImage.AssetPathName == "None" then
    self._wtImage:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtImage:SetVisibility(ESlateVisibility.Visible)
    self._wtImage:AsyncSetImagePath(data.descImage)
  end
end

-- Original source @SystemSettingHDKeySettingFunctionItemDesc.lua, lines 50-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDKeySe<truncated>][string:OnReleaseContent]
SystemSettingHDKeySe_truncated.OnReleaseContent = function(self)
  self._wtTextTitle:SetText("")
  self._wtText:SetText("")
  self._wtTextConflict:SetText("")
  self._wtImage:SetBrushResourceObject(nil)
  self._wtImage.usingImagePath = nil
end

return SystemSettingHDKeySe_truncated
