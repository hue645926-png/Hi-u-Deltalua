-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V5
-- Debug sources: @Assembled_CommonMessageTips_V5.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V5 = {}

-- Original source @Assembled_CommonMessageTips_V5.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V5][string:Ctor]
Assembled_CommonMessageTips_V5.Ctor = function(self)
  self._wtTextContent = self:Wnd("_wtTextContent", UITextBlock)
  self.defaultFontStyleID = self._wtTextContent:GetFontStyleID()
  self.defaultstyleRowID = self._wtTextContent.TableRowID
end

-- Original source @Assembled_CommonMessageTips_V5.lua, lines 19-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V5][string:OnInitExtraData]
Assembled_CommonMessageTips_V5.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._wtTextContent:SetText(data.textContent)
  self._wtTextContent:SetFontStyleID(setdefault(data.fontStyleId, self.defaultFontStyleID))
  UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent, setdefault(data.styleRowId, self.defaultstyleRowID))
  if data.lineHeightPercentage then
    self._wtTextContent:SetLineHeightPercentage(data.lineHeightPercentage)
  else
    self:BP_RecoverLineHeightPercentage()
  end
end

return Assembled_CommonMessageTips_V5
