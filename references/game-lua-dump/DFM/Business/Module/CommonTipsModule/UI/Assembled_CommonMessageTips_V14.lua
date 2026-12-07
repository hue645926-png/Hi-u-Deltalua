-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V14
-- Debug sources: @Assembled_CommonMessageTips_V14.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V14 = {}

-- Original source @Assembled_CommonMessageTips_V14.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V14][string:Ctor]
Assembled_CommonMessageTips_V14.Ctor = function(self)
  self._wtCurrentEquipmentValue = self:Wnd("DFTextBlock_91", UITextBlock)
  self._wtCurrentPropValue = self:Wnd("DFTextBlock", UITextBlock)
end

-- Original source @Assembled_CommonMessageTips_V14.lua, lines 16-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V14][string:OnInitExtraData]
Assembled_CommonMessageTips_V14.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  if data then
    self._wtCurrentEquipmentValue:SetText(data.currentEquipValue or "0")
    self._wtCurrentPropValue:SetText(data.currentPropValue or "0")
  else
    self._wtCurrentEquipmentValue:SetText("--")
    self._wtCurrentPropValue:SetText("--")
  end
end

-- Original source @Assembled_CommonMessageTips_V14.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V14][string:OnShowBegin]
Assembled_CommonMessageTips_V14.OnShowBegin = function(self)
  Assembled_CommonTipsItem.OnShowBegin(self)
end

return Assembled_CommonMessageTips_V14
