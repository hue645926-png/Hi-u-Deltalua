-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_DrugOccupanc<truncated>
-- Debug sources: @Assembled_CommonMessageTips_DrugOccupancy.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_DrugOccupanc_truncated = {}

-- Original source @Assembled_CommonMessageTips_DrugOccupancy.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_DrugOccupanc<truncated>][string:Ctor]
Assembled_CommonMessageTips_DrugOccupanc_truncated.Ctor = function(self)
  self._wtTextContent = self:Wnd("wtDFTextBlock", UITextBlock)
  self._wtItemSpaceGrid = self:Wnd("wtItemSpaceGrid", UIWidgetBase)
  self.defaultFontStyleID = self._wtTextContent:GetFontStyleID()
  self.defaultstyleRowID = self._wtTextContent.TableRowID
end

-- Original source @Assembled_CommonMessageTips_DrugOccupancy.lua, lines 21-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_DrugOccupanc<truncated>][string:OnInitExtraData]
Assembled_CommonMessageTips_DrugOccupanc_truncated.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._wtTextContent:SetText(data.textContent)
  self._wtTextContent:SetFontStyleID(setdefault(data.fontStyleId, self.defaultFontStyleID))
  UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent, setdefault(data.styleRowId, self.defaultstyleRowID))
  local item = data.item
  local length, height = item.length, item.width
  for idx = 0, 5 do
    local grid = self._wtItemSpaceGrid:GetChildAt(idx)
    grid:Collapsed()
  end
  for h = 1, height do
    local sIdx = 3 * (h - 1)
    for idx = sIdx, sIdx + length - 1 do
      local grid = self._wtItemSpaceGrid:GetChildAt(idx)
      if grid then
        grid:SelfHitTestInvisible()
      end
    end
  end
end

return Assembled_CommonMessageTips_DrugOccupanc_truncated
