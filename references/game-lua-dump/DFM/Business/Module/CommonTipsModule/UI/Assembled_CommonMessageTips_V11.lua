-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V11
-- Debug sources: @Assembled_CommonMessageTips_V11.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V11 = {}

-- Original source @Assembled_CommonMessageTips_V11.lua, lines 9-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V11][string:Ctor]
Assembled_CommonMessageTips_V11.Ctor = function(self)
  self._wtTitle = self:Wnd("DFText_Title", UITextBlock)
  self._wtContent = self:Wnd("DFRichText_Coin", UITextBlock)
  self._wtBottomLine = self:Wnd("DFImage_112", UIImage)
end

-- Original source @Assembled_CommonMessageTips_V11.lua, lines 15-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V11][string:OnInitExtraData]
Assembled_CommonMessageTips_V11.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._wtTitle:SetText(data.textTitle)
  self._wtContent:SetText(data.textContent)
  if data.useBigFont then
    self:SetFontType(1)
  else
    self:SetFontType(0)
  end
  if data.hideBottomLine then
    self._wtBottomLine:Collapsed()
  else
    self._wtBottomLine:SelfHitTestInvisible()
  end
end

-- Original source @Assembled_CommonMessageTips_V11.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V11][string:OnShowBegin]
Assembled_CommonMessageTips_V11.OnShowBegin = function(self)
  if self.data and self.data.useBigFont then
    self:SetFontType(1)
  else
    self:SetFontType(0)
  end
  Assembled_CommonTipsItem.OnShowBegin(self)
end

return Assembled_CommonMessageTips_V11
