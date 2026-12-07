-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootPriceDetail
-- Debug sources: @LootPriceDetail.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootPriceDetail = {}

-- Original source @LootPriceDetail.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceDetail][string:SetCoinType].<upvalue:log>
LootPriceDetail.SetCoinType = function(...)
  loginfo("[LootPriceDetail]", ...)
end

-- Original source @LootPriceDetail.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceDetail][string:Ctor]
LootPriceDetail.Ctor = function(self)
end

-- Original source @LootPriceDetail.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceDetail][string:OnShow]
LootPriceDetail.OnShow = function(self)
  self:RefreshView()
  self:AddLuaEvent(Module.Looting.Config.Events.evtOnInvMgrRepData, self._OnInvMgrRepData, self)
  self:SetCoinType()
end

-- Original source @LootPriceDetail.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceDetail][string:OnHide]
LootPriceDetail.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @LootPriceDetail.lua, lines 33-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceDetail][string:RefreshView]
LootPriceDetail.RefreshView = function(self)
  local RepData
  local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
  local invMgr = InGameController:Get():GetGPCharacterInventoryMgr()
  if isvalid(obInvMgr) then
    RepData = obInvMgr.InventoryRepData
  elseif invMgr then
    RepData = invMgr.RepData
  end
  if RepData then
    local currentValue = CurrencyHelperTool.GetCurrencyNumFormatStr(RepData.CurrentValue)
    local currencyValue = CurrencyHelperTool.GetCurrencyNumFormatStr(RepData.CurrencyValue)
    local consumeValue = CurrencyHelperTool.GetCurrencyNumFormatStr(RepData.ConsumeValue)
    self.wtCarryValue.wtPriceText:SetText(currentValue)
    self.wtCurrencyValue.wtPriceText:SetText(currencyValue)
    self.wtConsumeValue.wtPriceText:SetText(consumeValue)
    if IsHD() then
    else
      local gainValue = CurrencyHelperTool.GetCurrencyNumFormatStr(LootingLogic.GetPlayerGainValue())
      self.wtGainValueText:SetText(gainValue)
    end
  end
end

-- Original source @LootPriceDetail.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceDetail][string:_OnInvMgrRepData]
LootPriceDetail.OnInvMgrRepData = function(self)
  self:RefreshView()
end

-- Original source @LootPriceDetail.lua, lines 64-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceDetail][string:SetCoinType]
LootPriceDetail.SetCoinType__L64_99 = function(self)
  log("LootPriceDetail:SetCoinType")
  local Controller = InGameController:Get()
  if Controller == nil then
    log("LootPriceDetail:SetCoinType Controller nil")
    return
  end
  local localPlayerState = Controller:GetPlayerState()
  if localPlayerState == nil then
    log("LootPriceDetail:SetCoinType localPlayerState nil")
    return
  end
  if not localPlayerState.GetCoinType then
    log("LootPriceDetail:SetCoinType GetCoinType nil")
    return
  end
  local coinType = localPlayerState:GetCoinType()
  if coinType == UE.ECoinType.Trials then
    log("LootPriceDetail:SetCoinType: Trials")
    if self.CoinImage_Trials then
      self.wtCarryValue.Image_Coin:AsyncSetImagePath(self.CoinImage_Trials)
      self.wtCurrencyValue.Image_Coin:AsyncSetImagePath(self.CoinImage_Trials)
      self.wtConsumeValue.Image_Coin:AsyncSetImagePath(self.CoinImage_Trials)
    end
  elseif coinType == UE.ECoinType.Common then
    log("LootPriceDetail:SetCoinType: Common")
    if self.CoinImage_Common then
      self.wtCarryValue.Image_Coin:AsyncSetImagePath(self.CoinImage_Common)
      self.wtCurrencyValue.Image_Coin:AsyncSetImagePath(self.CoinImage_Common)
      self.wtConsumeValue.Image_Coin:AsyncSetImagePath(self.CoinImage_Common)
    end
  end
end

return LootPriceDetail
