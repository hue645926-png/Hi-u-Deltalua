-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement
-- Debug sources: @BattlePassSettlement.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassSettlement = {}

-- Original source @BattlePassSettlement.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:Ctor]
BattlePassSettlement.Ctor = function(self)
  self._wtBtnSecondaryAction:Event("OnClicked", self._OnBtnPayClick, self)
  self:SetIsSOLChallenge(false)
end

-- Original source @BattlePassSettlement.lua, lines 25-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:AddListeners]
BattlePassSettlement.AddListeners = function(self)
  self:AddLuaEvent(Server.BattlePassServer.Events.evtBattlePassInfoUpdate, self.OnBattlePassInfoUpdate, self)
end

-- Original source @BattlePassSettlement.lua, lines 36-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:OnShowBegin]
BattlePassSettlement.OnShowBegin = function(self)
  BattlePassSettlementBase.OnShowBegin(self)
  if IsHD() and self._wtBtnSecondaryAction then
    self._wtBtnSecondaryAction:SetDisplayInputAction("GoToUnlock", false, nil, true)
  end
end

-- Original source @BattlePassSettlement.lua, lines 50-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:RefreshOnShow]
BattlePassSettlement.RefreshOnShow = function(self)
  if self:IsServerDataReady() then
    self:_DoFullRefresh()
  else
    self:_HideSecondaryPanelNoServer()
  end
end

-- Original source @BattlePassSettlement.lua, lines 65-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:_HideSecondaryPanelNoServer]
BattlePassSettlement.HideSecondaryPanelNoServer = function(self)
  self:_HideSecondaryPanel()
  if self._gotoUnlockHandle then
    self:RemoveInputActionBinding(self._gotoUnlockHandle)
    self._gotoUnlockHandle = nil
  end
end

-- Original source @BattlePassSettlement.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:RefreshOnServerDataUpdate]
BattlePassSettlement.RefreshOnServerDataUpdate = function(self)
  self:_DoFullRefresh()
end

-- Original source @BattlePassSettlement.lua, lines 80-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:_DoFullRefresh]
BattlePassSettlement.DoFullRefresh = function(self)
  self:MakeCachedDataOfAcquiredRewards()
  self:MakeCachedDataOfSecondaryItems()
  self:RefreshSecondaryPanel()
  self:RefreshRewardList()
  self:RefreshUIIcon()
end

-- Original source @BattlePassSettlement.lua, lines 96-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:OnHideBegin]
BattlePassSettlement.OnHideBegin = function(self)
  BattlePassSettlementBase.OnHideBegin(self)
  if IsHD() and self._gotoUnlockHandle then
    self:RemoveInputActionBinding(self._gotoUnlockHandle)
    self._gotoUnlockHandle = nil
  end
end

-- Original source @BattlePassSettlement.lua, lines 110-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:_OnBtnPayClick]
BattlePassSettlement.OnBtnPayClick = function(self)
  Facade.UIManager:CloseUI(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.BattlePassUnlock, nil, nil, 0)
end

-- Original source @BattlePassSettlement.lua, lines 122-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:RefreshSecondaryPanel]
BattlePassSettlement.RefreshSecondaryPanel = function(self)
  local ePayType = Server.BattlePassServer:GetPayType()
  if ePayType ~= BattlePassType.BATTLE_PASS_TYPE_BASE or self._iSettlementStage == 0 then
    self:_HideSecondaryPanel()
    if self._gotoUnlockHandle then
      self:RemoveInputActionBinding(self._gotoUnlockHandle)
      self._gotoUnlockHandle = nil
    end
    return
  end
  self:_RevealSecondaryPanel()
  if self._wtAdvanceUnlockSubPanel then
    self._wtAdvanceUnlockSubPanel:SelfHitTestInvisible()
  end
  self._wtTxtSecondaryHint:SelfHitTestInvisible()
  self._wtTxtSecondaryHint:SetText(string.format(BattlePassConfig.Loc.SettlementAdvance, self._iSecondaryItemCount))
  local UniPrice, UniPriceOriginal = Server.BattlePassServer:GetUniversalPrice()

  local function fGetPriceString(iPrice)
    local iCurrencyItemID = Server.BattlePassServer:GetCurrencyItemID()
    return string.format(BattlePassConfig.Loc.UnlockPrice, Module.Currency:GetRichTxtImgByItemId(iCurrencyItemID), MathUtil.GetNumberFormatStr(iPrice))
  end

  if UniPriceOriginal <= UniPrice then
    if self._wtTxtSecondaryExtraA then
      self._wtTxtSecondaryExtraA:Collapsed()
    end
    if self._wtTxtSecondaryExtraB then
      self._wtTxtSecondaryExtraB:SelfHitTestInvisible()
      self._wtTxtSecondaryExtraB:SetText(fGetPriceString(UniPrice))
    end
  else
    if self._wtTxtSecondaryExtraA then
      self._wtTxtSecondaryExtraA:SelfHitTestInvisible()
      self._wtTxtSecondaryExtraA:SetText(MathUtil.GetNumberFormatStr(UniPriceOriginal))
    end
    if self._wtTxtSecondaryExtraB then
      self._wtTxtSecondaryExtraB:SelfHitTestInvisible()
      self._wtTxtSecondaryExtraB:SetText(fGetPriceString(UniPrice))
    end
  end
  if not self._gotoUnlockHandle then
    self._gotoUnlockHandle = self:AddInputActionBinding("GoToUnlock", EInputEvent.IE_Pressed, self._OnBtnPayClick, self, EDisplayInputActionPriority.UI_Pop)
  end
  if self._iSettlementStage >= 1 then
    self._wtSecondaryItemList:RefreshItemCount()
    self._wtSecondaryItemList:RefreshAllItems()
    self._wtSecondaryItemList:SelfHitTestInvisible()
  end
end

-- Original source @BattlePassSettlement.lua, lines 189-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:RefreshUIIcon]
BattlePassSettlement.RefreshUIIcon = function(self)
  self._wtImgMode:SelfHitTestInvisible()
  local eType = Server.BattlePassServer:GetPayType()
  if eType == BattlePassType.BATTLE_PASS_TYPE_UNIVERSAL then
    self._wtImgMode:AsyncSetImagePath(Server.BattlePassServer:GetUnlockDFIconPath())
  elseif eType == BattlePassType.BATTLE_PASS_TYPE_SOL then
    self._wtImgMode:AsyncSetImagePath(Server.BattlePassServer:GetUnlockSOLIconPath())
  elseif eType == BattlePassType.BATTLE_PASS_TYPE_MP then
    self._wtImgMode:AsyncSetImagePath(Server.BattlePassServer:GetUnlockMPIconPath())
  elseif eType == BattlePassType.BATTLE_PASS_TYPE_BASE then
    self._wtImgMode:AsyncSetImagePath(Server.BattlePassServer:GetUnlockFreeIconPath())
  else
    self._wtImgMode:Collapsed()
  end
end

-- Original source @BattlePassSettlement.lua, lines 208-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:ShowSpecialReward]
BattlePassSettlement.ShowSpecialReward = function(self)
  local tRewardSummary = BattlePassLogic.GetRewardSummaryByCurrPayType(self._iBaseLevel + 1, self._iUpToLevel)
  local itemList = {}
  for iID, iCount in pairs(tRewardSummary) do
    if iID ~= nil and iCount ~= nil then
      local item = {iID = iID, iCount = iCount}
      table.insert(itemList, item)
    end
  end
  BattlePassLogic.BattlePassOpenReward(itemList, false, nil, true)
end

-- Original source @BattlePassSettlement.lua, lines 224-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:MakeCachedDataOfAcquiredRewards]
BattlePassSettlement.MakeCachedDataOfAcquiredRewards = function(self)
  self._iRewardCount = 0
  self._tReward = {}
  local tRewardSummary = BattlePassLogic.GetRewardSummaryByCurrPayType(self._iBaseLevel + 1, self._iUpToLevel)
  for iID, iCount in pairs(tRewardSummary) do
    if iID ~= nil and iCount ~= nil then
      self._iRewardCount = self._iRewardCount + 1
      self._tReward[self._iRewardCount] = {iID = iID, iCount = iCount}
    end
  end
end

-- Original source @BattlePassSettlement.lua, lines 236-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:MakeCachedDataOfSecondaryItems]
BattlePassSettlement.MakeCachedDataOfSecondaryItems = function(self)
  local tRewardSummary = Server.BattlePassServer:GetRewardSummary(1, self._iUpToLevel, {
    [EBattlePassRewardType.Pay] = 1,
    [EBattlePassRewardType.SOL] = 1,
    [EBattlePassRewardType.MP] = 1
  })
  self._tSecondaryItems = {}
  self._iSecondaryItemCount = 0
  local index = 1
  for iID, iCount in pairs(tRewardSummary) do
    if iID ~= nil and iCount ~= nil then
      self._iSecondaryItemCount = iCount + self._iSecondaryItemCount
      self._tSecondaryItems[index] = {iID = iID, iCount = iCount}
      index = index + 1
    end
  end
end

-- Original source @BattlePassSettlement.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:FormatExpDisplay]
BattlePassSettlement.FormatExpDisplay = function(self, iExp)
  return string.format(BattlePassConfig.Loc.ExpSource, BattlePassConfig.Loc.ExpSourceBattle, MathUtil.GetNumberFormatStr(iExp))
end

-- Original source @BattlePassSettlement.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:GetTitleText]
BattlePassSettlement.GetTitleText = function(self)
  return BattlePassConfig.Loc.SettlementTitle
end

-- Original source @BattlePassSettlement.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:GetExpPerLevel]
BattlePassSettlement.GetExpPerLevel = function(self)
  return Server.BattlePassServer:GetExpPerLevel()
end

-- Original source @BattlePassSettlement.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:IsServerDataReady]
BattlePassSettlement.IsServerDataReady = function(self)
  return Server.BattlePassServer:IsServerDataInfoInit()
end

-- Original source @BattlePassSettlement.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:FetchServerData]
BattlePassSettlement.FetchServerData = function(self)
  Server.BattlePassServer:FetchServerData(true)
end

-- Original source @BattlePassSettlement.lua, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:IsExpBonusValid]
BattlePassSettlement.IsExpBonusValid = function(self)
  return Server.BattlePassServer:IsExpBonusValid()
end

-- Original source @BattlePassSettlement.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlement][string:IsLevelRangeIncludeCircle]
BattlePassSettlement.IsLevelRangeIncludeCircle = function(self, iLevelA, iLevelB)
  return Server.BattlePassServer:IsLevelRangeIncludeCircle(iLevelA, iLevelB)
end

return BattlePassSettlement
