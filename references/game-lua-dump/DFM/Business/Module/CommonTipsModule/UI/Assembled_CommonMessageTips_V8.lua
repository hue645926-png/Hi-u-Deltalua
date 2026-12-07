-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V8
-- Debug sources: @Assembled_CommonMessageTips_V8.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V8 = {}

-- Original source @Assembled_CommonMessageTips_V8.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V8][string:Ctor]
Assembled_CommonMessageTips_V8.Ctor = function(self)
  self._wtTextContent_1 = self:Wnd("_wtTextContent", UITextBlock)
  self._wtLineIcon = self:Wnd("Line_28", UIWidgetBase)
end

-- Original source @Assembled_CommonMessageTips_V8.lua, lines 18-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V8][string:OnInitExtraData]
Assembled_CommonMessageTips_V8.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._wtTextContent_1:SetText(data.textContent)
  if data and data.isLine ~= nil then
    if data.isLine then
      self._wtLineIcon:SelfHitTestInvisible()
    else
      self._wtLineIcon:Collapsed()
    end
  end
end

return Assembled_CommonMessageTips_V8
