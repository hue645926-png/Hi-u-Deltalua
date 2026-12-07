-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonMessageTipsText
-- Debug sources: @CommonMessageTipsText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonMessageTipsText = {}

-- Original source @CommonMessageTipsText.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTipsText][string:Ctor]
CommonMessageTipsText.Ctor = function(self)
  self._wtTextContent = self:Wnd("_wtTextContent", UITextBlock)
  self._defaultPadding = self.BP_DefaultPadding
end

-- Original source @CommonMessageTipsText.lua, lines 16-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTipsText][string:SetData]
CommonMessageTipsText.SetData = function(self, data)
  self.data = data
  if data.textContent then
    self._wtTextContent:SelfHitTestInvisible()
    self._wtTextContent:SetText(data.textContent)
    if data.fontStyleId then
      self._wtTextContent:SetFontStyleID(data.fontStyleId)
    end
    if data.styleRowId then
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent, data.styleRowId)
    end
    local slot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(self)
    if slot then
      slot:SetPadding(data.padding and data.padding or self._defaultPadding)
    end
  else
    self._wtTextContent:Collapsed()
  end
end

-- Original source @CommonMessageTipsText.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTipsText][string:OnHide]
CommonMessageTipsText.OnHide = function(self)
end

return CommonMessageTipsText
