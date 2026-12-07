-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD
-- Debug sources: @CurrencyIconNumHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CurrencyIconNumHD = {}

-- Original source @CurrencyIconNumHD.lua, lines 17-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:Ctor]
CurrencyIconNumHD.Ctor = function(self)
  self._wtImgCurrency = self:Wnd("Image_Currency", UIImage)
  self._wtTbCurrencyValue = self:Wnd("wtTextBlock_value", UITextBlock)
  self._wtTbCurrencyValue:SetText("")
  self._wtAddBtn = self:Wnd("_wtAddBtn", UIButton)
  self._wtAddBtn:Event("OnClicked", self.OnCharge, self)
  if IsHD() then
    self._gamePadActionNames = {
      [ECurrencyClientId.Diamond] = "RechargeCurrency_Gamepad",
      [ECurrencyClientId.UnbindDiamond] = "RechargeCurrency_Gamepad",
      [ECurrencyClientId.MandelCoins] = "RechargeCurrency2_Gamepad",
      [ECurrencyClientId.QuantumKey] = "RechargeCurrency3_Gamepad"
    }
    if IsBuildRegionCN() then
      self._gamePadActionNames[ECurrencyClientId.LogisticsVoucher] = "Currency_Column_Left_Long"
      self._gamePadActionNames[ECurrencyClientId.ArkCoin] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.QixiCoin] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.SummerCoin] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.AppearanceCoin] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.SpecialCoin] = "Currency_Column_Right"
      self._gamePadActionNames[ECurrencyClientId.CelebrationCoin] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.ChallengeCoin] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.ZebraPoints] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.CandyToken1] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.ExplicittToken1] = "Currency_Column_Right"
      self._gamePadActionNames[ECurrencyClientId.ExplicittToken2] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.ExplicittToken3] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.PointerToken] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.TacticalToken] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.CandyToken2] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.GlacierToken] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.FireworksToken] = "Currency_Column_Right"
      self._gamePadActionNames[ECurrencyClientId.GingerbreadToken] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.AsaraCampaignToken] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.OperatorSkinZoyaToken] = "Currency_Column_Right_Long"
    else
      self._gamePadActionNames[ECurrencyClientId.LogisticsVoucher] = "Currency_Column_Left_Long"
      self._gamePadActionNames[ECurrencyClientId.HeroCoin] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.ArkCoin] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.AtSeaCoin] = "Currency_Column_Right"
      self._gamePadActionNames[ECurrencyClientId.GlobalCoin] = "Currency_Column_Right"
      self._gamePadActionNames[ECurrencyClientId.CelebrationCoin] = "Currency_Column_Right"
      self._gamePadActionNames[ECurrencyClientId.ChallengeCoin] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.ZebraPoints] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.CandyToken1] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.ExplicittToken1] = "Currency_Column_Right"
      self._gamePadActionNames[ECurrencyClientId.ExplicittToken2] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.ExplicittToken3] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.PointerToken] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.TacticalToken] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.CandyToken2] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.GlacierToken] = "Currency_Column_Left"
      self._gamePadActionNames[ECurrencyClientId.FireworksToken] = "Currency_Column_Right"
      self._gamePadActionNames[ECurrencyClientId.GingerbreadToken] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.AsaraCampaignToken] = "Currency_Column_Right_Long"
      self._gamePadActionNames[ECurrencyClientId.OperatorSkinZoyaToken] = "Currency_Column_Right_Long"
    end
    self._wtCurrencyKeyIcon = self:Wnd("CurrencyKeyIcon", UIWidgetBase)
    self._wtCurrencyKeyIcon:SetOnlyDisplayOnGamepad(true)
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 89-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:OnOpen]
CurrencyIconNumHD.OnOpen = function(self)
  if rawget(Server, "CurrencyServer") then
    self:RemoveLuaEvent(Server.CurrencyServer.Events.evtCurrencyNumChanged)
    self:AddLuaEvent(Server.CurrencyServer.Events.evtCurrencyNumChanged, self.OnEvtCurrencyNumChanged, self)
  end
  if rawget(Server, "RankingServer") then
    self:AddLuaEvent(Server.RankingServer.Events.evtSeasonMallCurrencyUpdated, self.OnEvtCurrencyNumChanged, self)
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:OnClose]
CurrencyIconNumHD.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @CurrencyIconNumHD.lua, lines 103-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:OnEvtCurrencyNumChanged]
CurrencyIconNumHD.OnEvtCurrencyNumChanged = function(self)
  local num = Module.Currency:GetRealNum(self._currencyId)
  if self._currencyId == ECurrencyClientId.ConsumerCoupon then
    num = StoreLogic.GetConsumerCouponNum()
  end
  self:SetCurrencyInfoById(self._currencyId, num)
end

-- Original source @CurrencyIconNumHD.lua, lines 111-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:SetCurrencyInfoById]
CurrencyIconNumHD.SetCurrencyInfoById = function(self, currencyId, num)
  self._currencyId = currencyId
  local numStr = ShopHelperTool.GetCurrencyNumFormatStr(num)
  self._wtTbCurrencyValue:SetText(numStr)
  if Facade.ModuleManager:IsModuleValid("Currency") then
    local currencyImgPath = Module.Currency:GetImgPath(self._currencyId)
    self._wtImgCurrency:AsyncSetImagePath(currencyImgPath)
  end
  if Module.CommonBar.Config.MapCurrencyCID2CanRecharge[self._currencyId] then
    self._wtAddBtn:Visible()
    if IsHD() and WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad then
      self._wtCurrencyKeyIcon:SelfHitTestInvisible()
    end
  else
    self._wtAddBtn:Collapsed()
    if IsHD() then
      self._wtCurrencyKeyIcon:Collapsed()
    end
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 139-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:OnHideBegin]
CurrencyIconNumHD.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 146-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:OnHide]
CurrencyIconNumHD.OnHide = function(self)
  self._wtImgCurrency.usingImagePath = nil
  self._wtImgCurrency.loadingImagePath = nil
end

-- Original source @CurrencyIconNumHD.lua, lines 201-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:_ActTestCoin]
CurrencyIconNumHD.ActTestCoin = function(self, itemId)
  local curkey
  for key, value in pairs(ECurrencyClientId or {}) do
    if itemId == value then
      curkey = key
      break
    end
  end
  for key, value in pairs(ECurrencyItemId or {}) do
    if curkey == key then
      Module.Activity:OpenLogisticsVoucherPanel(value)
      return true
    end
  end
  return false
end

-- Original source @CurrencyIconNumHD.lua, lines 220-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:SetGamepadFeature]
CurrencyIconNumHD.SetGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtCurrencyKeyIcon then
    self._wtCurrencyKeyIcon:Collapsed()
    self._wtCurrencyKeyIcon:SetOnlyDisplayOnGamepad(false)
  end
  if self._gamePadActionNames == nil then
    return
  end
  if self._gamePadActionNames[self._currencyId] == nil then
    return
  end
  self:_DisableGamepadFeature()
  if self._wtCurrencyKeyIcon then
    local actionName = self._gamePadActionNames[self._currencyId]
    if actionName == "RechargeCurrency3_Gamepad" or actionName == "RechargeCurrency_Gamepad" then
    else
      self:_SetLongPressAction(actionName)
    end
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
    self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 268-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:_SetLongPressAction]
CurrencyIconNumHD.SetLongPressAction = function(self, InActionName)
  if not IsHD() then
    return
  end
  self._wtCurrencyKeyIcon:SetOnlyDisplayOnGamepad(true)
  self._wtCurrencyKeyIcon:InitByDisplayInputActionName(InActionName, true, 0, true)
  self._wtCurrencyKeyIcon:BP_ShowHoldProgressBarTips(true)
  if not self._CurrencyLongPress then
    self._CurrencyLongPress = self:AddHoldInputActionBinding(InActionName, self.OnCharge, self, EDisplayInputActionPriority.UI_Stack)
    self:AddHoldInputActionProgressedBinding(self._CurrencyLongPress, self.OnConfirmBtnInLongPressing, self)
    self:AddHoldInputActionReleaseBinding(self._CurrencyLongPress, self.OnConfirmBtnLongPressFinished, self)
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 284-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:_DisableGamepadFeature]
CurrencyIconNumHD.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._CurrencyLongPress then
    self:RemoveHoldInputActionBinding(self._CurrencyLongPress)
    self._CurrencyLongPress = nil
  end
  if self._CurrencyPress then
    self:RemoveInputActionBinding(self._CurrencyPress)
    self._CurrencyPress = nil
  end
  if self._wtCurrencyKeyIcon and self._wtCurrencyKeyIcon.BP_ShowHoldProgressBarTips then
    self._wtCurrencyKeyIcon:BP_ShowHoldProgressBarTips(false)
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 304-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:OnConfirmBtnInLongPressing]
CurrencyIconNumHD.OnConfirmBtnInLongPressing = function(self, Percent)
  if self._wtCurrencyKeyIcon then
    self._wtCurrencyKeyIcon:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 310-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:OnConfirmBtnLongPressFinished]
CurrencyIconNumHD.OnConfirmBtnLongPressFinished = function(self)
  if self._wtCurrencyKeyIcon then
    self._wtCurrencyKeyIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @CurrencyIconNumHD.lua, lines 316-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.CurrencyIconNumHD][string:_HandleInputTypeChanged]
CurrencyIconNumHD.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType == EGPInputType.Gamepad and self._gamePadActionNames and self._gamePadActionNames[self._currencyId] then
    self._wtCurrencyKeyIcon:SelfHitTestInvisible()
    self._wtCurrencyKeyIcon:InitAllKeyIcons()
  else
    self._wtCurrencyKeyIcon:Collapsed()
  end
end

return CurrencyIconNumHD
