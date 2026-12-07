-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeMessageTips
-- Debug sources: @Assembled_CommonTimeMessageTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonTimeMessageTips = {}

-- Original source @Assembled_CommonTimeMessageTips.lua, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeMessageTips][string:Ctor]
Assembled_CommonTimeMessageTips.Ctor = function(self)
  self._wtTextContent = self:Wnd("_wtTextContent", UITextBlock)
  self._wtLine = self:Wnd("Line_28", UIWidgetBase)
  self.defaultstyleRowID = self._wtTextContent.TableRowID
end

-- Original source @Assembled_CommonTimeMessageTips.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeMessageTips][string:OnInitExtraData]
Assembled_CommonTimeMessageTips.OnInitExtraData = function(self, data)
  self:Super().OnInitExtraData(self, data)
  self:SetContent(data)
end

-- Original source @Assembled_CommonTimeMessageTips.lua, lines 23-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeMessageTips][string:SetContent]
Assembled_CommonTimeMessageTips.SetContent = function(self, data)
  if data == nil then
    return
  end
  if data.textContent then
    local txt = data.textContent
    if data.styleRowId and string.len(data.styleRowId) > 0 then
      txt = string.format("<customstyle color=\"%s\">%s</>", data.styleRowId, data.textContent)
    end
    self._wtTextContent:SetText(txt)
  end
  if self.BP_SetCustomFontStyle then
    self:BP_SetCustomFontStyle(data.fontStyleId or "Body1_22pt")
  end
  if self._wtLine then
    self._wtLine:Collapsed()
  end
  UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent, setdefault(data.styleRowId, self.defaultstyleRowID))
end

return Assembled_CommonTimeMessageTips
