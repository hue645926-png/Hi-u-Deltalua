-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V10
-- Debug sources: @Assembled_CommonMessageTips_V10.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V10 = {}

-- Original source @Assembled_CommonMessageTips_V10.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V10][string:Ctor]
Assembled_CommonMessageTips_V10.Ctor = function(self)
  self._wtTextContent_1 = self:Wnd("_wtTextContent", UITextBlock)
end

-- Original source @Assembled_CommonMessageTips_V10.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V10][string:OnInitExtraData]
Assembled_CommonMessageTips_V10.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self._wtTextContent_1:SetText(data.textContent)
end

return Assembled_CommonMessageTips_V10
