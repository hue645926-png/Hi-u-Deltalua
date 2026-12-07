-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V6
-- Debug sources: @Assembled_CommonMessageTips_V6.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V6 = {}

-- Original source @Assembled_CommonMessageTips_V6.lua, lines 12-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V6][string:Ctor]
Assembled_CommonMessageTips_V6.Ctor = function(self)
  self._wtTextContent_1 = self:Wnd("_wtTextContent_1", UITextBlock)
  self._wtTextContent_2 = self:Wnd("_wtTextContent_2", UITextBlock)
  self.defaultnameStyleRowID = self._wtTextContent_1.TableRowID
  self.defaultdescStyleRowID = self._wtTextContent_2.TableRowID
end

-- Original source @Assembled_CommonMessageTips_V6.lua, lines 20-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V6][string:OnInitExtraData]
Assembled_CommonMessageTips_V6.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  if data.name then
    self._wtTextContent_1:SetText(data.name)
    self._wtTextContent_1:Visible()
    self._wtTextContent_1:SetFontStyleID(setdefault(data.nameFontStyleId, "Body4_28pt"))
    UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent_1, setdefault(data.nameStyleRowId, self.defaultnameStyleRowID))
  else
    self._wtTextContent_1:Collapsed()
  end
  if data.desc then
    self._wtTextContent_2:SetText(data.desc)
    self._wtTextContent_2:Visible()
    if IsHD() then
      self._wtTextContent_2:SetFontStyleID(setdefault(data.descFontStyleId, "Body0_20pt"))
    else
      self._wtTextContent_2:SetFontStyleID(setdefault(data.descFontStyleId, "Body2_24pt"))
    end
    UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent_2, setdefault(data.descStyleRowId, self.defaultdescStyleRowID))
  else
    self._wtTextContent_2:Collapsed()
  end
  if data.IsHide then
    self:SetType(true)
  else
    self:SetType(false)
  end
end

return Assembled_CommonMessageTips_V6
