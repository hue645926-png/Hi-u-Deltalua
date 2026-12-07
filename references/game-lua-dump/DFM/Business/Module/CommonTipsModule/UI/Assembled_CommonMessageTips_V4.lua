-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V4
-- Debug sources: @Assembled_CommonMessageTips_V4.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V4 = {}

-- Original source @Assembled_CommonMessageTips_V4.lua, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V4][string:Ctor]
Assembled_CommonMessageTips_V4.Ctor = function(self)
  self._wtIcon = self:Wnd("wtIcon", UIImage)
  self._wtTextContent = self:Wnd("wtTextContent", UITextBlock)
  self.defaultFontStyleID = self._wtTextContent:GetFontStyleID()
  self.defaultstyleRowID = self._wtTextContent.TableRowID
  self._wtLineImg = self:Wnd("DFImage_26", UIImage)
end

-- Original source @Assembled_CommonMessageTips_V4.lua, lines 21-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V4][string:OnInitExtraData]
Assembled_CommonMessageTips_V4.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._wtIcon:AsyncSetImagePath(data.iconPath)
  self._wtTextContent:SetText(data.textContent)
  self._wtTextContent:SetFontStyleID(setdefault(data.fontStyleId, self.defaultFontStyleID))
  UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextContent, setdefault(data.styleRowId, self.defaultstyleRowID))
  if data.lineHeightPercentage then
    self._wtTextContent:SetLineHeightPercentage(data.lineHeightPercentage)
  else
  end
end

-- Original source @Assembled_CommonMessageTips_V4.lua, lines 35-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V4][string:SetIconLine]
Assembled_CommonMessageTips_V4.SetIconLine = function(self, data, isBool)
  if self._wtLineImg and data then
    if data.isLineIcon then
      if isBool then
        self._wtLineImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      else
        self._wtLineImg:SetVisibility(ESlateVisibility.Collapsed)
      end
      if self.SetStyle then
        self:SetStyle(1)
      end
    elseif self.SetStyle then
      self:SetStyle(0)
    end
  end
end

-- Original source @Assembled_CommonMessageTips_V4.lua, lines 54-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V4][string:PlayUpdateAnim]
Assembled_CommonMessageTips_V4.PlayUpdateAnim = function(self, data)
  if data and data.bUpdateAnim then
    local animName = self.WBP_CommonMessageTips_V4_update
    if animName then
      self:PlayAnimation(animName, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  end
end

return Assembled_CommonMessageTips_V4
