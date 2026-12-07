-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V1
-- Debug sources: @Assembled_CommonMessageTips_V1.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V1 = {}

-- Original source @Assembled_CommonMessageTips_V1.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V1][string:Ctor]
Assembled_CommonMessageTips_V1.Ctor = function(self)
  self._wtTextContent = self:Wnd("_wtTextContent", UITextBlock)
  self.defaultstyleRowID = self._wtTextContent.TableRowID
end

-- Original source @Assembled_CommonMessageTips_V1.lua, lines 20-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V1][string:OnInitExtraData]
Assembled_CommonMessageTips_V1.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._wtTextContent:SetText(data.textContent)
  if data.fontStyleId then
    self:BP_SetCustomFontStyle(data.fontStyleId)
  end
  UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent, setdefault(data.styleRowId, self.defaultstyleRowID))
end

return Assembled_CommonMessageTips_V1
