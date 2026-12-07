-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.ShopModule
-- Debug sources: @ShopModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopModule = {}

-- Original source @ShopModule.lua, lines 25-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:Ctor]
ShopModule.Ctor = function(self)
end

-- Original source @ShopModule.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:OnInitModule]
ShopModule.OnInitModule = function(self)
  Module.Shop.Field:GenMid2PageInfoList()
end

-- Original source @ShopModule.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:OnLoadModule]
ShopModule.OnLoadModule = function(self)
  loginfo("ShopModule:OnLoadModule")
end

-- Original source @ShopModule.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:OnGameFlowChangeLeave]
ShopModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    ShopEventLogic.RemoveLobbyShopListeners()
  end
end

-- Original source @ShopModule.lua, lines 48-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:OnGameFlowChangeEnter]
ShopModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    ShopEventLogic.AddLobbyShopListeners()
  end
  Module.Shop.Config.EUnlockId2MerchantId[5] = SwitchModuleID.ModuleMallResearchStore
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType, EMainFlowStageType.SOLChallenge) then
    Module.Shop.Config.EUnlockId2MerchantId[5] = SwitchModuleID.ModuleMallSOLChallengeResearchStore
    Module.Shop.Field:SetShopType(Server.ShopServer.ShopType.Arena)
  elseif Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType, EMainFlowStageType.SOL) then
    Module.Shop.Field:SetShopType(Server.ShopServer.ShopType.Normal)
  end
end

-- Original source @ShopModule.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:OnLoadingLogin2Frontend]
ShopModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  ShopLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @ShopModule.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:OnLoadingGame2Frontend]
ShopModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  ShopLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @ShopModule.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:OnLoadingFrontend2Game]
ShopModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  ShopLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @ShopModule.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:ShowChooseMerchantPanel]
ShopModule.ShowChooseMerchantPanel = function(self)
  return ShopViewLogic.ShowChooseMerchantPanelProcess()
end

-- Original source @ShopModule.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:ShowMainPanel]
ShopModule.ShowMainPanel = function(self, merchantId, bForceFresh, fCallback)
  return ShopViewLogic.ShowMainPanelProcess(merchantId, bForceFresh, fCallback)
end

-- Original source @ShopModule.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:ShowMainPanelByFlitFunc]
ShopModule.ShowMainPanelByFlitFunc = function(self, fFilterFunc, fLoadCallbck)
  return ShopViewLogic.ShowMainPanelByFlitFuncProcess(fFilterFunc, fLoadCallbck)
end

-- Original source @ShopModule.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:ShowMainPanelByExchangeId]
ShopModule.ShowMainPanelByExchangeId = function(self, exchangeId, bForceSelect, fCallback)
  return ShopViewLogic.ShowMainPanelByExchangeIdProcess(exchangeId, bForceSelect, fCallback)
end

-- Original source @ShopModule.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:ShowPrestigeUsagePanel]
ShopModule.ShowPrestigeUsagePanel = function(self, merchantId, needGoBtn)
  return ShopViewLogic.ShowPrestigeUsagePanelProcess(merchantId, needGoBtn)
end

-- Original source @ShopModule.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:Jump]
ShopModule.Jump = function(self, eShopJumpType, ...)
  return ShopJumpLogic.JumpProcess(eShopJumpType, ...)
end

-- Original source @ShopModule.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoShopProp]
ShopModule.DoShopProp = function(self, shopItem, curBuyNum, targetSlotType, entranceType)
  return ShopLogic.DoShopPropProcess(shopItem, curBuyNum, targetSlotType, entranceType)
end

-- Original source @ShopModule.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoShopPropWithCallback]
ShopModule.DoShopPropWithCallback = function(self, shopItem, curBuyNum, targetSlotType, fCallbackIns, entranceType)
  return ShopLogic.DoShopPropCallbackProcess(shopItem, curBuyNum, targetSlotType, fCallbackIns, entranceType)
end

-- Original source @ShopModule.lua, lines 141-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoShopPropWithPromise]
ShopModule.DoShopPropWithPromise = function(self, shopItem, curBuyNum, targetSlotType, entranceType)
  return Promise.New(function(resolve)
    ShopLogic.DoShopPropCallbackProcess(shopItem, curBuyNum, targetSlotType, resolve, entranceType)
  end)
end

-- Original source @ShopModule.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoShopMultiProp]
ShopModule.DoShopMultiProp = function(self, shopItemBuyInfoList, fCallbackIns, entranceType, bShowErrTip)
  return ShopLogic.DoShopMultiPropProcess(shopItemBuyInfoList, fCallbackIns, entranceType, bShowErrTip)
end

-- Original source @ShopModule.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoDesignatedProp]
ShopModule.DoDesignatedProp = function(self, shopItem, curBuyNum, finalPriceList, targetSlotType, entranceType)
  return ShopLogic.DoDesignatedPropProcess(shopItem, curBuyNum, finalPriceList, targetSlotType, entranceType)
end

-- Original source @ShopModule.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoAssemblyWeaponProp]
ShopModule.DoAssemblyWeaponProp = function(self, assemblyItem, targetSlotType, fCallbackIns)
  return ShopLogic.DoAssemblyWeaponPropProcess(assemblyItem, targetSlotType, fCallbackIns)
end

-- Original source @ShopModule.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoSendGift]
ShopModule.DoSendGift = function(self, targetMerchantId, itemStuct, curSliderNum)
  return MerchantLogic.DoSendGiftProcess(targetMerchantId, itemStuct, curSliderNum)
end

-- Original source @ShopModule.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoExchangeProp]
ShopModule.DoExchangeProp = function(self, shopItem, curBuyNum, targetSlotType, fConfirmCallback, entranceType)
  return ExchangeLogic.DoExchangePropProcess(shopItem, curBuyNum, targetSlotType, fConfirmCallback, entranceType)
end

-- Original source @ShopModule.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoExchangeMysteryPropProcess]
ShopModule.DoExchangeMysteryPropProcess = function(self, mysteryItem, fConfirmCallback)
  return MysteryExchangeLogic.DoExchangeMysteryPropProcess(mysteryItem, targetSlotType, fConfirmCallback)
end

-- Original source @ShopModule.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:ShowConfirmDoExchange]
ShopModule.ShowConfirmDoExchange = function(self, shopItem, curBuyNum, confirmHandle)
  return ExchangeLogic._ShowConfirmDoExchange(shopItem, curBuyNum, confirmHandle)
end

-- Original source @ShopModule.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:GetJumpBuyDataById]
ShopModule.GetJumpBuyDataById = function(self, itemId)
  return ShopJumpLogic.GetJumpBuyDataByIdProcess(itemId)
end

-- Original source @ShopModule.lua, lines 219-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:JumpToPurchaseShopItemViewByItemId]
ShopModule.JumpToPurchaseShopItemViewByItemId = function(self, itemId, bForceSelect)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(itemId)
  if shopItem then
    return ShopJumpLogic.JumpToShopItemViewByExchangeIdProcess(shopItem.exchangeId, nil, bForceSelect)
  end
end

-- Original source @ShopModule.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:GetJumpExchangeDataListById]
ShopModule.GetJumpExchangeDataListById = function(self, itemId)
  return ShopJumpLogic.GetJumpExchangeDataListByIdProcess(itemId)
end

-- Original source @ShopModule.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:JumpToShopItemViewByExchangeId]
ShopModule.JumpToShopItemViewByExchangeId = function(self, exchangeId, priorCostItemGid, bForceSelect, fCallback)
  return ShopJumpLogic.JumpToShopItemViewByExchangeIdProcess(exchangeId, priorCostItemGid, bForceSelect, fCallback)
end

-- Original source @ShopModule.lua, lines 241-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:GetCanExchangeIdListById]
ShopModule.GetCanExchangeIdListById = function(self, itemId)
  return ShopJumpLogic.GetCanExchangeIdListByIdProcess(itemId)
end

-- Original source @ShopModule.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:TryCompleteExchangeCostItemList]
ShopModule.TryCompleteExchangeCostItemList = function(self, shopItem, curBuyNum, fOnConfirmCallback)
  return ExchangeLogic.TryCompleteExchangeCostItemList(shopItem, curBuyNum, fOnConfirmCallback)
end

-- Original source @ShopModule.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:TryCompleteMysteryExchangeCostItemList]
ShopModule.TryCompleteMysteryExchangeCostItemList = function(self, mysteryItem, fOnConfirmCallback)
  return MysteryExchangeLogic.TryCompleteMysteryExchangeCostItemList(mysteryItem, fOnConfirmCallback)
end

-- Original source @ShopModule.lua, lines 253-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:GMShowShopItem]
ShopModule.GMShowShopItem = function(self, args)
  local argsNum = args:Num()
  local mode = argsNum == 1 and 1 or args:Get(0)
  local id = argsNum == 1 and args:Get(0) or args:Get(1)
  self.Config.evtGMShowShopItem:Invoke(tonumber(mode), tonumber(id))
end

-- Original source @ShopModule.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:OpenChooseDepartmentView]
ShopModule.OpenChooseDepartmentView = function(self, departmentType, questType)
  ShopViewLogic.ShowChooseDepartmentView(departmentType, questType)
end

-- Original source @ShopModule.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:CheckBatchExchangeChannel]
ShopModule.CheckBatchExchangeChannel = function(self, itemIdList)
  return ShopLogic.CheckBatchExchangeChannel(itemIdList)
end

-- Original source @ShopModule.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:CheckExchangeChannel]
ShopModule.CheckExchangeChannel = function(self, itemDataList, fCallback, bIncludePurchase)
  ShopLogic.CheckExchangeChannel(itemDataList, fCallback, bIncludePurchase)
end

-- Original source @ShopModule.lua, lines 295-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:ShowShopPopWindow]
ShopModule.ShowShopPopWindow = function(self, itemDataList, fExchangeFinished, entranceType)
  itemDataList = setdefault(itemDataList, {})
  ShopViewLogic.ShowShopPopWindow(itemDataList, fExchangeFinished, entranceType)
end

-- Original source @ShopModule.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:SetShopEntranceType]
ShopModule.SetShopEntranceType = function(self, entranceType)
  self.Field:SetTargetEntranceType(entranceType)
end

-- Original source @ShopModule.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoArenaShopProp]
ShopModule.DoArenaShopProp = function(self, shopItem, curBuyNum, cheapBuyScene, fBuyResultCallback)
  return ShopArenaLogic.DoShopPropProcess(shopItem, curBuyNum, cheapBuyScene, fBuyResultCallback)
end

-- Original source @ShopModule.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopModule][string:DoArenaShopMultiProp]
ShopModule.DoArenaShopMultiProp = function(self, shopItemBuyInfoList, cheapBuyScene, fCallbackIns)
  return ShopArenaLogic.DoShopMultiPropProcess(shopItemBuyInfoList, cheapBuyScene, fCallbackIns)
end

return ShopModule
