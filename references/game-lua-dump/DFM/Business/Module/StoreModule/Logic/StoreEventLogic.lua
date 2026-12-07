-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoreModule.Logic.StoreEventLogic
-- Debug sources: @StoreEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreEventLogic = {}

-- Original source @StoreEventLogic.lua, lines 12-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreEventLogic][string:AddLobbyListeners]
StoreEventLogic.AddLobbyListeners = function(...)
  Server.RewardServer.Events.evtOpenBlindBoxFinished:AddListener(StoreEventLogic.OnOpenBlindBoxFinished)
  Server.StoreServer.Events.evtStoreBuyHotRecommendationSuc:AddListener(StoreEventLogic.OnStoreBuyHotRecommendationSuc)
  Server.StoreServer.Events.evtStoreBuyMallGiftSuc:AddListener(StoreEventLogic.OnStoreBuyHotRecommendationSuc)
  Module.Store.Config.evtStaffLotteryPurchasePopSuccess:AddListener(StoreEventLogic.OnStaffLotteryPurchasePopSuccess)
end

-- Original source @StoreEventLogic.lua, lines 20-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreEventLogic][string:RemoveLobbyListeners]
StoreEventLogic.RemoveLobbyListeners = function(...)
  Server.RewardServer.Events.evtOpenBlindBoxFinished:RemoveListener(StoreEventLogic.OnOpenBlindBoxFinished)
  Server.StoreServer.Events.evtStoreBuyHotRecommendationSuc:RemoveListener(StoreEventLogic.OnStoreBuyHotRecommendationSuc)
  Server.StoreServer.Events.evtStoreBuyMallGiftSuc:RemoveListener(StoreEventLogic.OnStoreBuyHotRecommendationSuc)
  Module.Store.Config.evtStaffLotteryPurchasePopSuccess:RemoveListener(StoreEventLogic.OnStaffLotteryPurchasePopSuccess)
end

-- Original source @StoreEventLogic.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreEventLogic][string:OnStoreChanged]
StoreEventLogic.OnStoreChanged = function()
end

-- Original source @StoreEventLogic.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreEventLogic][string:OnOpenBlindBoxFinished]
StoreEventLogic.OnOpenBlindBoxFinished = function()
  Module.Store.Field:SetIsOpeningBox(false)
end

-- Original source @StoreEventLogic.lua, lines 35-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreEventLogic][string:OnStoreBuyHotRecommendationSuc]
StoreEventLogic.OnStoreBuyHotRecommendationSuc = function(dataChange)
end

-- Original source @StoreEventLogic.lua, lines 72-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreEventLogic][string:OnStaffLotteryPurchasePopSuccess]
StoreEventLogic.OnStaffLotteryPurchasePopSuccess = function(res)
  if res and res.change then
    StoreEventLogic.OnStoreBuyHotRecommendationSuc(res.change)
  end
end

return StoreEventLogic
