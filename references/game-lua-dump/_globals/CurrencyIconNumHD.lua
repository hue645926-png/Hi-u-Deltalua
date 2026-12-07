-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CurrencyIconNumHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CurrencyIconNumHD = {}

-- Original source @CurrencyIconNumHD.lua, lines 167-198.
-- First live path: PRIMARY.debug.registry[number:23277]
CurrencyIconNumHD.CurrencyIconNumHD = function(self)
  Module.CommonBar.Config.evtOnChangeButtonClicked:Invoke()
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    LogAnalysisTool.SignButtonClicked(10120025)
  else
    LogAnalysisTool.SignButtonClicked(10030023)
  end
  if self._currencyId == ECurrencyClientId.Diamond or self._currencyId == ECurrencyClientId.UnbindDiamond then
    Module.Store:ShowStoreRechargeMainPanle()
  elseif self._currencyId == ECurrencyClientId.Lucky then
    Module.Store:ShowBuyLuckyCoinWindow()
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

return CurrencyIconNumHD
