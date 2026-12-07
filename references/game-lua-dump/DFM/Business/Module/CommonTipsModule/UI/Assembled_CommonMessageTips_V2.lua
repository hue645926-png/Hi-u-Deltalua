-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V2
-- Debug sources: @Assembled_CommonMessageTips_V2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V2 = {}

-- Original source @Assembled_CommonMessageTips_V2.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V2][string:Ctor]
Assembled_CommonMessageTips_V2.Ctor = function(self)
  self._wtTextContent = self:Wnd("_wtTextContent", UITextBlock)
  self.defaultFontStyleID = self._wtTextContent:GetFontStyleID()
  self.defaultstyleRowID = self._wtTextContent.TableRowID
end

-- Original source @Assembled_CommonMessageTips_V2.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V2][string:OnInitExtraData]
Assembled_CommonMessageTips_V2.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._data = data
end

-- Original source @Assembled_CommonMessageTips_V2.lua, lines 24-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V2][string:OnShowBegin]
Assembled_CommonMessageTips_V2.OnShowBegin = function(self)
  local data = self._data
  if data then
    self._wtTextContent:SetText(data.textContent or "")
    if IsHD() then
      self._wtTextContent:SetFontStyleID(setdefault(data.fontStyleId, "Body0_20pt"))
    else
      self._wtTextContent:SetFontStyleID(setdefault(data.fontStyleId, "Body2_24pt"))
    end
    UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent, setdefault(data.styleRowId, self.defaultstyleRowID))
    if data.lineHeightPercentage then
      self._wtTextContent:SetLineHeightPercentage(data.lineHeightPercentage)
    else
      self:BP_RecoverLineHeightPercentage()
    end
  end
end

return Assembled_CommonMessageTips_V2
