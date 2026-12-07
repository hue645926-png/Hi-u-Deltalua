-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.Logic.RewardEventLogic
-- Debug sources: @RewardEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardEventLogic = {}

-- Original source @RewardEventLogic.lua, lines 12-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:AddRewardListeners]
RewardEventLogic.AddRewardListeners = function()
  Server.RewardServer.Events.evtUseGiftSuccess:AddListener(RewardEventLogic.OnBuyAutoUseGiftSuccess)
  Server.RewardServer.Events.evtShowRewardMainView:AddListener(RewardEventLogic.OnShowRewardMainView)
  Server.RoleInfoServer.Events.evtSeasonLevelUpdate:AddListener(RewardEventLogic.OnSeasonLevelUp)
  Server.RoleInfoServer.Events.evtAccountLevelUpdate:AddListener(RewardEventLogic.OnAccountLevelUp)
  Server.CollectionServer.Events.evtWeaponSkinRenamed:AddListener(RewardEventLogic.OnWeaponSkinRenamed)
  Server.CollectionServer.Events.evtReceivedCollectionProps:AddListener(RewardEventLogic.OnReceivedCollectionProps)
  Server.RewardServer.Events.evtOpenRewardSceneView:AddListener(RewardEventLogic.OnOpenRewardSceneView)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:AddListener(RewardEventLogic.OnModuleUnlock)
  Server.RewardServer.Events.evtSetShowRewardScene:AddListener(RewardEventLogic.OnSetShowRewardScene)
  Server.RewardServer.Events.evtClearCache:AddListener(RewardEventLogic.OnClearCache)
  Server.CollectionServer.Events.evtCollectionRetrieveWeaponSkin:AddListener(RewardEventLogic.OnRetrieveWeaponSkin)
  Server.VehicleServer.Events.evtVehicleUnlock:AddListener(RewardEventLogic.OnUnlockVechile)
  Module.Settlement.Config.Events.evtEndMpSettlementPop:AddListener(RewardEventLogic.OnSettlementEnd)
  Module.Settlement.Config.Events.evtEndSolSettlementPop:AddListener(RewardEventLogic.OnSettlementEnd)
  Server.CollectionServer.Events.evtCollectionUseMissionFileExpCard:AddListener(RewardEventLogic.OnUseMissionFileExpCard)
  Server.CollectionServer.Events.evtCollectionUseMissionFileActivateCard:AddListener(RewardEventLogic.OnUseMissionFileActivateCard)
  Server.MailServer.Events.evtEnableRewardNTFCall:AddListener(RewardEventLogic.EnableNTFCall)
  Server.RoleInfoServer.Events.evtRebornBossExpChange:AddListener(RewardEventLogic.OnRebornBossLevelUp)
  Server.RewardServer.Events.evtOpenAlphaCardRewardSceneView:AddListener(RewardEventLogic.OnOpenAlphaCardRewardSceneView)
  Server.QuestServer.Events.evtInvestigationBoardCluePopup:AddListener(RewardEventLogic.OnInvestigationBoardCluePopup)
end

-- Original source @RewardEventLogic.lua, lines 37-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:RemoveRewardListeners]
RewardEventLogic.RemoveRewardListeners = function()
  Server.RewardServer.Events.evtUseGiftSuccess:RemoveListener(RewardEventLogic.OnBuyAutoUseGiftSuccess)
  Server.RewardServer.Events.evtShowRewardMainView:RemoveListener(RewardEventLogic.OnShowRewardMainView)
  Server.RoleInfoServer.Events.evtSeasonLevelUpdate:RemoveListener(RewardEventLogic.OnSeasonLevelUp)
  Server.RoleInfoServer.Events.evtAccountLevelUpdate:RemoveListener(RewardEventLogic.OnAccountLevelUp)
  Server.CollectionServer.Events.evtWeaponSkinRenamed:RemoveListener(RewardEventLogic.OnWeaponSkinRenamed)
  Server.CollectionServer.Events.evtReceivedCollectionProps:RemoveListener(RewardEventLogic.OnReceivedCollectionProps)
  Server.RewardServer.Events.evtOpenRewardSceneView:RemoveListener(RewardEventLogic.OnOpenRewardSceneView)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:RemoveListener(RewardEventLogic.OnModuleUnlock)
  Server.RewardServer.Events.evtSetShowRewardScene:RemoveListener(RewardEventLogic.OnSetShowRewardScene)
  Server.RewardServer.Events.evtClearCache:RemoveListener(RewardEventLogic.OnClearCache)
  Server.CollectionServer.Events.evtCollectionRetrieveWeaponSkin:RemoveListener(RewardEventLogic.OnRetrieveWeaponSkin)
  Server.VehicleServer.Events.evtVehicleUnlock:RemoveListener(RewardEventLogic.OnUnlockVechile)
  Module.Settlement.Config.Events.evtEndMpSettlementPop:RemoveListener(RewardEventLogic.OnSettlementEnd)
  Module.Settlement.Config.Events.evtEndSolSettlementPop:RemoveListener(RewardEventLogic.OnSettlementEnd)
  Server.CollectionServer.Events.evtCollectionUseMissionFileExpCard:RemoveListener(RewardEventLogic.OnUseMissionFileExpCard)
  Server.CollectionServer.Events.evtCollectionUseMissionFileActivateCard:RemoveListener(RewardEventLogic.OnUseMissionFileActivateCard)
  Server.MailServer.Events.evtEnableRewardNTFCall:RemoveListener(RewardEventLogic.EnableNTFCall)
  Server.RoleInfoServer.Events.evtRebornBossExpChange:RemoveListener(RewardEventLogic.OnRebornBossLevelUp)
  Server.QuestServer.Events.evtInvestigationBoardCluePopup:RemoveListener(RewardEventLogic.OnInvestigationBoardCluePopup)
end

-- Original source @RewardEventLogic.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:AddBlindBoxListeners]
RewardEventLogic.AddBlindBoxListeners = function()
end

-- Original source @RewardEventLogic.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnBuyAutoUseGiftSuccess]
RewardEventLogic.OnBuyAutoUseGiftSuccess = function(rewardData)
  Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.BuyAutoUseGiftSuccess)
end

-- Original source @RewardEventLogic.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnShowRewardMainView]
RewardEventLogic.OnShowRewardMainView = function(title, itemList)
  Module.Reward:OpenRewardPanel(title, nil, itemList, nil, false, false, true)
end

-- Original source @RewardEventLogic.lua, lines 81-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnSeasonLevelUp]
RewardEventLogic.OnSeasonLevelUp = function(seasonLv, preSeasonLv, bActive)
  if Server.SettlementServer:GetSettlementInfoSource() ~= ESettlementNtf.SNTF_SOL and preSeasonLv < seasonLv and bActive == true and Server.RoleInfoServer.deltaExp > 0 then
    Module.Reward:OpenSOLPathOfGrowthLevelUpPanel(seasonLv, preSeasonLv)
  end
end

-- Original source @RewardEventLogic.lua, lines 87-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnRebornBossLevelUp]
RewardEventLogic.OnRebornBossLevelUp = function()
  if Server.SettlementServer:GetSettlementInfoSource() ~= ESettlementNtf.SNTF_SOL then
    Module.Reward:OpenSOLRebornPathOfGrowthLevelUpPanel()
  end
end

-- Original source @RewardEventLogic.lua, lines 94-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnAccountLevelUp]
RewardEventLogic.OnAccountLevelUp = function(accountLv, preaccountLv)
  if Server.SettlementServer:GetSettlementInfoSource() ~= ESettlementNtf.SNTF_TDM and preaccountLv < accountLv and Server.RoleInfoServer.accountDeltaExp > 0 then
    Module.Reward:OpenMPPathOfGrowthLevelUpPanel(accountLv, preaccountLv)
  end
end

-- Original source @RewardEventLogic.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnSafehouseDeviceUpgrade]
RewardEventLogic.OnSafehouseDeviceUpgrade = function(deviceID)
  Module.Reward:OpenSafehouseLevelUpRewardPanel(deviceID, nil)
end

-- Original source @RewardEventLogic.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnWeaponSkinRenamed]
RewardEventLogic.OnWeaponSkinRenamed = function(weaponSkinItem)
  Module.Reward:OpenWeaponSkinRenamedPage(weaponSkinItem)
end

-- Original source @RewardEventLogic.lua, lines 109-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnReceivedCollectionProps]
RewardEventLogic.OnReceivedCollectionProps = function(items)
  if 60 < #items then
    return
  end
  Module.Reward:OpenRewardPanel(Module.Reward.Config.Loc.PropReward, nil, items, nil, false, false, true)
end

-- Original source @RewardEventLogic.lua, lines 116-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnModuleUnlock]
RewardEventLogic.OnModuleUnlock = function(moduleId, bIsInitUnlock, bIsNeedPopup)
  if bIsInitUnlock ~= true or bIsNeedPopup == true then
  end
end

-- Original source @RewardEventLogic.lua, lines 122-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnHeroUnlock]
RewardEventLogic.OnHeroUnlock = function(heroIds)
  for index, heroId in ipairs(heroIds) do
    Module.Reward:OpenHeroStuffUnlockPanel(heroId)
  end
end

-- Original source @RewardEventLogic.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnOpenRewardSceneView]
RewardEventLogic.OnOpenRewardSceneView = function(fCallback, itemTable, bTenDraws, iType)
  Module.Reward:OpenRewardSceneView(fCallback, itemTable, bTenDraws, iType)
end

-- Original source @RewardEventLogic.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnOpenAlphaCardRewardSceneView]
RewardEventLogic.OnOpenAlphaCardRewardSceneView = function(fCallback, maxQuality)
  Module.Reward:OnOpenAlphaCardRewardSceneView(fCallback, maxQuality)
end

-- Original source @RewardEventLogic.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnSetShowRewardScene]
RewardEventLogic.OnSetShowRewardScene = function(bShowRewardScene)
  Module.Reward:SetShowRewardScene(bShowRewardScene)
end

-- Original source @RewardEventLogic.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnClearCache]
RewardEventLogic.OnClearCache = function()
  Module.Reward:ClearCachePopAction()
end

-- Original source @RewardEventLogic.lua, lines 150-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnRetrieveWeaponSkin]
RewardEventLogic.OnRetrieveWeaponSkin = function(skinItem)
  if skinItem then
    Module.Reward:OpenRewardPanel(ServerTipCode.GetItemTitle, nil, {skinItem}, nil, false, false, true)
  end
end

-- Original source @RewardEventLogic.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnUnlockVechile]
RewardEventLogic.OnUnlockVechile = function(vehicleItem)
  Module.Reward:OpenRewardPanel(ServerTipCode.GetItemTitle, nil, vehicleItem, nil, false, false, true)
end

-- Original source @RewardEventLogic.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnSettlementEnd]
RewardEventLogic.OnSettlementEnd = function()
  Module.Reward:DoCachePopAction(1)
end

-- Original source @RewardEventLogic.lua, lines 164-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnUseMissionFileExpCard]
RewardEventLogic.OnUseMissionFileExpCard = function(res)
  if res.result == 0 and res.info and res.info.main_line then
    Server.BattlePassServer:BattlePassInfoChangeSettleByLevelInfo(Server.BattlePassServer:GetOldLeveInfo(), res.info.main_line.level_info)
  end
end

-- Original source @RewardEventLogic.lua, lines 170-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnUseMissionFileActivateCard]
RewardEventLogic.OnUseMissionFileActivateCard = function(res)
  if res.result == 0 and res.info and res.info.type then
    Module.Reward:OpenBPUnlockPanel(res.info.type)
  end
end

-- Original source @RewardEventLogic.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:EnableNTFCall]
RewardEventLogic.EnableNTFCall = function(key, bEnable)
  Module.Reward:EnableNTFCall(key, bEnable)
end

-- Original source @RewardEventLogic.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardEventLogic][string:OnInvestigationBoardCluePopup]
RewardEventLogic.OnInvestigationBoardCluePopup = function(popupItems)
  Module.Reward:OpenInvestigationBoardCluePopProcess(popupItems)
end

return RewardEventLogic
