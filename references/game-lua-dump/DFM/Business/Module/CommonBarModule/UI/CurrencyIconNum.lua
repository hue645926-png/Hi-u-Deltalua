-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum
-- Debug sources: @CurrencyIconNum.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CurrencyIconNum = {}

-- Original source @CurrencyIconNum.lua, lines 11-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:Ctor]
CurrencyIconNum.Ctor = function(self)
  self._currencyId = ECurrencyClientId.Tina
  self._wtImgCurrency = self:Wnd("Image_Currency", UIImage)
  self._wtTbCurrencyValue = self:Wnd("wtTextBlock_value", UITextBlock)
  self._wtTbCurrencyValue:SetText("")
  self._wtBtnCurrencyTip = self:Wnd("ButtonCurrency", UIButton)
  self._wtBtnCurrencyTip:Event("OnClicked", self.OnCurrencyTipBtnClick, self)
  self._wtBtnCurrencyAdd = self:Wnd("Button_44", UIButton)
  self._wtBtnCurrencyAdd:Event("OnClicked", self.OnCurrencyAddBtnClick, self)
  self._wtBtnCurrencyAdd:Collapsed()
end

-- Original source @CurrencyIconNum.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:OnOpen]
CurrencyIconNum.OnOpen = function(self)
  self:AddLuaEvent(Server.CurrencyServer.Events.evtCurrencyNumChanged, self.OnEvtCurrencyNumChanged, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._ShowModuleNtf, self)
  self:AddLuaEvent(Server.RankingServer.Events.evtSeasonMallCurrencyUpdated, self.OnEvtCurrencyNumChanged, self)
  self:_CheckShowModule()
end

-- Original source @CurrencyIconNum.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:OnClose]
CurrencyIconNum.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @CurrencyIconNum.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:OnEvtCurrencyNumChanged]
CurrencyIconNum.OnEvtCurrencyNumChanged = function(self)
  local num = Module.Currency:GetRealNum(self._currencyId)
  self:SetCurrencyInfoById(self._currencyId, num)
end

-- Original source @CurrencyIconNum.lua, lines 48-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:SetCurrencyInfoById]
CurrencyIconNum.SetCurrencyInfoById = function(self, currencyId, num)
  self._currencyId = setdefault(currencyId, ECurrencyClientId.Tina)
  local numStr = ShopHelperTool.GetCurrencyNumFormatStr(num)
  local currencyImgPath = Module.Currency:GetImgPath(self._currencyId)
  self._wtTbCurrencyValue:SetText(numStr)
  self._wtImgCurrency:AsyncSetImagePath(currencyImgPath)
  local bShowAddBtn = Module.CommonBar.Config.MapCurrencyCID2CanRecharge[self._currencyId] or false
  if bShowAddBtn then
    self._wtBtnCurrencyAdd:Visible()
  else
    self._wtBtnCurrencyAdd:Collapsed()
  end
end

-- Original source @CurrencyIconNum.lua, lines 72-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:OnCurrencyTipBtnClick]
CurrencyIconNum.OnCurrencyTipBtnClick = function(self)
  if self._currencyId == ECurrencyClientId.Diamond then
    Module.CommonBar.Config.evtShowCurrencyTip:Invoke(self, self._currencyId)
  else
    Module.CommonBar.Config.evtShowCurrencyTip:Invoke(self, self._currencyId)
  end
end

-- Original source @CurrencyIconNum.lua, lines 81-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:OnCurrencyAddBtnClick]
CurrencyIconNum.OnCurrencyAddBtnClick = function(self)
  Module.CommonBar.Config.evtOnChangeButtonClicked:Invoke()
  if self._currencyId == ECurrencyClientId.Diamond or self._currencyId == ECurrencyClientId.UnbindDiamond then
    Module.Store:ShowStoreRechargeMainPanle()
  elseif self._currencyId == ECurrencyClientId.MandelCoins then
    Facade.UIManager:AsyncShowUI(UIName2ID.ExchangeMandelCoins, nil, nil, 17888808887, nil, nil, true)
  elseif self._currencyId == ECurrencyClientId.QuantumKey then
    local buyManderKeysConfig = Server.StoreServer:GetSpecialItemInfoByPresentItemId(32320000001)
    Module.Store.OpenStoreMandelBuyKeysPanel(nil, buyManderKeysConfig, 0, 0, 1, 1)
  elseif self._currencyId == ECurrencyClientId.Reinvention then
    local mysticalLotteryId = Module.Hero:GetCurShowHeroPropsMysticalLotteryId()
    if mysticalLotteryId then
      Facade.UIManager:AsyncShowUI(UIName2ID.HeroPropMysticalSkinPurchasePop, nil, nil, nil, ECurrencyItemId.Reinvention, 1, mysticalLotteryId)
    end
  elseif self._currencyId == ECurrencyClientId.EsportsTeamSupportToken then
    Facade.UIManager:AsyncShowUI(UIName2ID.EsportsTeamSupportTokenGetPop, nil, nil)
  else
    if self:_ActTestCoin(self._currencyId) then
      return
    end
    Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.CommingSoon)
  end
end

-- Original source @CurrencyIconNum.lua, lines 106-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:_ActTestCoin]
CurrencyIconNum.ActTestCoin = function(self, itemId)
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

-- Original source @CurrencyIconNum.lua, lines 125-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:_CheckShowModule]
CurrencyIconNum.CheckShowModule = function(self)
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemStore) == EFirstLockResult.Open then
    self._wtBtnCurrencyAdd:Visible()
  else
    self._wtBtnCurrencyAdd:Collapsed()
  end
end

-- Original source @CurrencyIconNum.lua, lines 133-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.CurrencyIconNum][string:_ShowModuleNtf]
CurrencyIconNum.ShowModuleNtf = function(self, moduleId, isUnlock)
  if moduleId == SwitchSystemID.SwitchSyetemStore then
    if isUnlock then
      self._wtBtnCurrencyAdd:Visible()
    else
      self._wtBtnCurrencyAdd:Collapsed()
    end
  end
end

return CurrencyIconNum
