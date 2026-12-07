-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsTextHD
-- Debug sources: @CommonHoverTipsTextHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonHoverTipsTextHD = {}

-- Original source @CommonHoverTipsTextHD.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsTextHD][string:Ctor]
CommonHoverTipsTextHD.Ctor = function(self)
  self._wtTextContent = self:Wnd("_wtTextContent", UITextBlock)
  self._defaultPadding = self.BP_DefaultPadding
end

-- Original source @CommonHoverTipsTextHD.lua, lines 16-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsTextHD][string:SetData]
CommonHoverTipsTextHD.SetData = function(self, data)
  self.data = data
  if data.smallTip then
    self._wtTextContent:SelfHitTestInvisible()
    self._wtTextContent:SetText(data.smallTip)
    if data.styleRowId then
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent, data.styleRowId)
    end
    if data.fontStyleId then
      self._wtTextContent:SetFontStyleID(data.fontStyleId)
    end
    local slot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(self)
    if slot then
      slot:SetPadding(data.padding and data.padding or self._defaultPadding)
    end
  else
    self._wtTextContent:Collapsed()
  end
end

-- Original source @CommonHoverTipsTextHD.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsTextHD][string:OnHide]
CommonHoverTipsTextHD.OnHide = function(self)
end

return CommonHoverTipsTextHD
