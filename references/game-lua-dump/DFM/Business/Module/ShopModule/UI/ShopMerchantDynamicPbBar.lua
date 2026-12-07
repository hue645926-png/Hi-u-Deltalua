-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.ShopMerchantDynamicPbBar
-- Debug sources: @ShopMerchantDynamicPbBar.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMerchantDynamicPbBar = {}

-- Original source @ShopMerchantDynamicPbBar.lua, lines 12-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.ShopMerchantDynamicPbBar][string:Ctor]
ShopMerchantDynamicPbBar.Ctor = function(self)
  self._wtCanvasPbBar = self:Wnd("Can_PbBar", UIWidgetBase)
  self._wtImgPbBar = self:Wnd("Image_pb", UIImage)
  self._wtTbTodayValue = self:Wnd("TextBlock_tody", UITextBlock)
  self._wtTbTodayLv = self:Wnd("TextBlock_todaylv", UITextBlock)
  self._wtTbCurValue = self:Wnd("TextBlock_curValue", UITextBlock)
  self._wtIntiFavorAnimWT = self:Wnd("WBP_MaxFavorAnim", UIWidgetBase)
  self._wtIntiFavorAnimWT:Collapsed()
  self._wtImgUpLine = self:Wnd("Image_upline", UIImage)
  self._wtImgDownLine = self:Wnd("Image_downline", UIImage)
end

-- Original source @ShopMerchantDynamicPbBar.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.ShopMerchantDynamicPbBar][string:OnOpen]
ShopMerchantDynamicPbBar.OnOpen = function(self)
end

-- Original source @ShopMerchantDynamicPbBar.lua, lines 27-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.ShopMerchantDynamicPbBar][string:FreshMerchantByMid]
ShopMerchantDynamicPbBar.FreshMerchantByMid = function(self, merchant_id)
  local merchant = Server.ShopServer:GetMerchantDataById(merchant_id)
  self._wtTbTodayValue:SetText(string.format(Module.Shop.Config.Loc.TodayMerchant, merchant.today_intimacy, Module.Shop.Config.DailyMaxFavorabilityIncrease))
  if merchant.intimacy_lvl >= 0 then
    self._wtTbTodayLv:SetText(Module.Shop.Config.Loc["FavorabilityNameLv" .. merchant.intimacy_lvl])
  else
    local lvlabs = math.abs(merchant.intimacy_lvl)
    self._wtTbTodayLv:SetText(Module.Shop.Config.Loc["FavorabilityNameLvN" .. lvlabs])
  end
  self._wtTbCurValue:SetText(merchant.intimacy)
  self:FreshPercentShow(merchant)
end

-- Original source @ShopMerchantDynamicPbBar.lua, lines 40-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.ShopMerchantDynamicPbBar][string:FreshPercentShow]
ShopMerchantDynamicPbBar.FreshPercentShow = function(self, merchant)
  local percent = MerchantLogic.GetIntimacyPercent(merchant)
  self:_SetPbPercent(percent)
  if merchant.today_intimacy >= Module.Shop.Config.DailyMaxFavorabilityIncrease then
    self._wtTbTodayValue:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_Green"))
    self._wtIntiFavorAnimWT:PlayAnimation(self._wtIntiFavorAnimWT.MaxLoopAnim, 0, 0, 0, 1, true)
  else
    self._wtTbTodayValue:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
  self._wtCanvasPbBar.Slot:SetAlignment(FVector2D(0, 1 - percent))
  local localPos2D = self._wtImgPbBar.Slot:GetPosition()
  local total = MerchantLogic.GetIntimacyMax(merchant)
  local todayMin = merchant.intimacy - merchant.today_intimacy
  local todayMax = math.min(todayMin + Module.Shop.Config.DailyMaxFavorabilityIncrease, total)
  print("total:", total, " todayMin:", todayMin, "  todayMax:", todayMax)
  local upY = localPos2D.Y * MerchantLogic.GetIntimacyPercent(merchant, todayMax)
  local downY = localPos2D.Y * MerchantLogic.GetIntimacyPercent(merchant, todayMin)
  localPos2D.Y = upY
  self._wtImgUpLine.Slot:SetPosition(localPos2D)
  localPos2D.Y = downY
  self._wtImgDownLine.Slot:SetPosition(localPos2D)
end

-- Original source @ShopMerchantDynamicPbBar.lua, lines 66-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.ShopMerchantDynamicPbBar][string:_SetPbPercent]
ShopMerchantDynamicPbBar.SetPbPercent = function(self, percent)
  self._wtIntiFavorAnimWT:StopAllAnimations()
  local matPb = self._wtImgPbBar:GetDynamicMaterial()
  if matPb then
    matPb:SetScalarParameterValue("Percent", percent)
    if 0.5 <= percent then
      matPb:SetVectorParameterValue("FillColor", self.BP_ColorGood)
    else
      matPb:SetVectorParameterValue("FillColor", self.BP_ColorBad)
    end
  end
end

return ShopMerchantDynamicPbBar
