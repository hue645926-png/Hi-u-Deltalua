-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.ItemDetail_SecondWeap<truncated>
-- Debug sources: @ItemDetail_SecondWeaponDetaill_Item.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetail_SecondWeap_truncated = {}

-- Original source @ItemDetail_SecondWeaponDetaill_Item.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.ItemDetail_SecondWeap<truncated>][string:Ctor]
ItemDetail_SecondWeap_truncated.Ctor = function(self)
  self._wtValuePre = self:Wnd("DFTextBlock", UITextBlock)
  self._wtValuePost = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtArrowImage = self:Wnd("DFImage_69", UIImage)
end

-- Original source @ItemDetail_SecondWeaponDetaill_Item.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.ItemDetail_SecondWeap<truncated>][string:OnInitExtraData]
ItemDetail_SecondWeap_truncated.OnInitExtraData = function(self)
end

-- Original source @ItemDetail_SecondWeaponDetaill_Item.lua, lines 19-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.ItemDetail_SecondWeap<truncated>][string:SetItemStyle]
ItemDetail_SecondWeap_truncated.SetItemStyle = function(self, preValue, postValue, bDebuff, slateNegative, slatePositive)
  slateNegative = slateNegative or Facade.ColorManager:GetSlateColor("LightNegative")
  slatePositive = slatePositive or Facade.ColorManager:GetSlateColor("LightPositive")
  if bDebuff then
    local temp = preValue
    preValue = postValue
    postValue = temp
  end
  if preValue > postValue then
    self._wtValuePost:SetColorAndOpacity(slateNegative)
    self._wtArrowImage:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
  elseif preValue < postValue then
    self._wtValuePost:SetColorAndOpacity(slatePositive)
    self._wtArrowImage:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightPositive"))
  else
    self._wtValuePost:SetVisibility(ESlateVisibility.Collapsed)
    self._wtArrowImage:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetail_SecondWeaponDetaill_Item.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.ItemDetail_SecondWeap<truncated>][string:SetPreValueText]
ItemDetail_SecondWeap_truncated.SetPreValueText = function(self, text)
  self._wtValuePre:SetText(text)
end

-- Original source @ItemDetail_SecondWeaponDetaill_Item.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.ItemDetail_SecondWeap<truncated>][string:SetPostValueText]
ItemDetail_SecondWeap_truncated.SetPostValueText = function(self, text)
  self._wtValuePost:SetText(text)
end

return ItemDetail_SecondWeap_truncated
