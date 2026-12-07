-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V3
-- Debug sources: @Assembled_CommonMessageTips_V3.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V3 = {}

-- Original source @Assembled_CommonMessageTips_V3.lua, lines 13-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V3][string:Ctor]
Assembled_CommonMessageTips_V3.Ctor = function(self)
  self._wtTextContent_1 = self:Wnd("_wtTextContent_1", UITextBlock)
  self._wtTextContent_2 = self:Wnd("_wtTextContent_2", UITextBlock)
  self.defaultFontStyleID = self._wtTextContent_1:GetFontStyleID()
  self.defaultstyleRowID = self._wtTextContent_1.TableRowID
end

-- Original source @Assembled_CommonMessageTips_V3.lua, lines 20-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V3][string:OnInitExtraData]
Assembled_CommonMessageTips_V3.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._wtTextContent_1:SetText(data.name)
  self._wtTextContent_2:SetText(data.value)
  self._wtTextContent_1:SetFontStyleID(setdefault(data.fontStyleId, self.defaultFontStyleID))
  self._wtTextContent_2:SetFontStyleID(setdefault(data.fontStyleId, self.defaultFontStyleID))
  UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent_1, setdefault(data.styleRowId, self.defaultstyleRowID))
  UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent_2, setdefault(data.styleRowId, self.defaultstyleRowID))
  if data.lineHeightPercentage then
    self._wtTextContent:SetLineHeightPercentage(data.lineHeightPercentage)
  else
  end
end

return Assembled_CommonMessageTips_V3
