-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.RewardModule
-- Debug sources: @RewardModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardModule = {}

-- Original source @RewardModule.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:Ctor]
RewardModule.Ctor = function(self)
end

-- Original source @RewardModule.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OnInitModule]
RewardModule.OnInitModule = function(self)
  RewardEventLogic.AddRewardListeners()
  RewardEventLogic.AddBlindBoxListeners()
end

-- Original source @RewardModule.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OnDestroyModule]
RewardModule.OnDestroyModule = function(self)
  RewardEventLogic.RemoveRewardListeners()
  RewardEventLogic.RemoveBlindBoxListeners()
  self:CloseSyetemOpenPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @RewardModule.lua, lines 35-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OnGameFlowChangeLeave]
RewardModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:EnablePopUI(false)
  self:CloseSyetemOpenPanel()
end

-- Original source @RewardModule.lua, lines 48-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OnGameFlowChangeEnter]
RewardModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  self:EnablePopUI(true)
end

-- Original source @RewardModule.lua, lines 68-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenRewardPanel]
RewardModule.OpenRewardPanel = function(self, title, tip, items, qualities, bShowOnlyInMP, bUseCustomSort, bShowSpecialPanels, ignoreSpecialPanelTypes, backgroundType)
  if items and 0 < #items then
    local legalItems = {}
    local itemStr = ""
    for index, item in ipairs(items) do
      itemStr = string.format("%s,%s", itemStr, item.id)
      if RewardViewLogic.CheckIslegalItemId(item.id) then
        table.insert(legalItems, item)
      end
    end
    loginfo("OpenRewardPanel", itemStr, title, tip, bShowOnlyInMP, bUseCustomSort, bShowSpecialPanels, ignoreSpecialPanelTypes, backgroundType)
    if bShowSpecialPanels == true then
      self:OpenSpecialRewardPanel(legalItems, ignoreSpecialPanelTypes)
    end
    RewardViewLogic.ShowRewardPanel(title, tip, legalItems, qualities, bShowOnlyInMP, bUseCustomSort, backgroundType)
  end
end

-- Original source @RewardModule.lua, lines 86-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenSpecialRewardPanel]
RewardModule.OpenSpecialRewardPanel = function(self, inItems, ignoreSpecialPanelTypes)
  if inItems and 0 < #inItems then
    local bHasMoreWeaponSkin = false
    local bDisableHeroLine = self:IsNTFCallEnabled("HeroLine") == false
    local items = inItems
    table.sort(items, RewardViewLogic.UniversalSort)
    for index, item in ipairs(items) do
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.WeaponSkinGain) then
        self:OpenWeaponSkinGainPop(item, bHasMoreWeaponSkin)
        if RewardViewLogic.CheckIsWeaponSkin(item.id) then
          bHasMoreWeaponSkin = true
        end
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.VehicleSkinGain) then
        self:OpenVehicleSkinGainPop(item)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.PendantGain) then
        self:OpenPendantGainPop(item)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.HeroUnlock) then
        self:OpenHeroStuffUnlockPanel(item.id)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.WatchUnlock) then
        self:OpenWatchUnlockPanel(item.id)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.StuffUnlock) then
        self:OpenHeroCardUnlockPanel(item.id)
        self:OpenProfilePhotoUnlockPanel(item.id)
        self:OpenExecutionUnlockPanel(item.id)
        self:OpenGestureUnlockPanel(item.id)
        if not bDisableHeroLine then
          self:OpenKillLineUnlockPanel(item.id)
        end
        self:OpenBrandUnlockPanel(item.id)
        self:OpenSprayPaintUnlockPanel(item.id)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.VehicleGain) then
        self:OpenVehicleGainPop(item)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.SafeBoxGain) then
        self:OpenSafeBoxGainPop(item.id)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.BestCollectableGain) then
        self:OpenBestCollectableGainPop(item)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.HeroWeapon) then
        self:OpenHeroWeaponGainPop(item)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.PlayerTitleGain) then
        self:OpenPlayerTitleGainPop(item)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.HonorMarkGain) then
        self:OpenHonorMarkGainPop(item)
      end
      if not ignoreSpecialPanelTypes or not table.contains(ignoreSpecialPanelTypes, Module.Reward.Config.EShowPopPanelType.DeathBoxSkinGain) then
        self:OpenDeathBoxSkinGainPop(item)
      end
    end
    if bDisableHeroLine then
      self:EnableNTFCall("HeroLine", true)
    end
  end
end

-- Original source @RewardModule.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenSafehouseLevelUpRewardPanel]
RewardModule.OpenSafehouseLevelUpRewardPanel = function(self, deviceId, fCallbackIns)
  RewardViewLogic.ShowSafehouseLevelUpRewardPanel(deviceId, fCallbackIns)
end

-- Original source @RewardModule.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenModuleUnlockPanel]
RewardModule.OpenModuleUnlockPanel = function(self, moduleId)
  RewardViewLogic.ShowModuleUnlockPanel(moduleId)
end

-- Original source @RewardModule.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenBHDUnlockPop]
RewardModule.OpenBHDUnlockPop = function(self)
  RewardViewLogic.ShowBHDUnlockPop()
end

-- Original source @RewardModule.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenReputationLevelUpPanel]
RewardModule.OpenReputationLevelUpPanel = function(self, unlockedItems, merchantId)
  RewardViewLogic.ShowReputationLevelUpPanel(unlockedItems, merchantId)
end

-- Original source @RewardModule.lua, lines 189-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenSyetemOpenPanel]
RewardModule.OpenSyetemOpenPanel = function(self, title, name, systemImg, fCloseCb, questLineInfo, factOpen)
  RewardViewLogic.ShowSystemOpenPanelProcess(title, name, systemImg, fCloseCb, questLineInfo, factOpen)
end

-- Original source @RewardModule.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenQuestDetailNewPanel]
RewardModule.OpenQuestDetailNewPanel = function(self, title, fCloseCb, questInfos)
  RewardViewLogic.ShowQuestDetailOpenPanelProcess(title, fCloseCb, questInfos)
end

-- Original source @RewardModule.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenInvestigationBoardCluePopProcess]
RewardModule.OpenInvestigationBoardCluePopProcess = function(self, popupItems)
  RewardViewLogic.ShowInvestigationBoardCluePopProcess(popupItems)
end

-- Original source @RewardModule.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:CloseSyetemOpenPanel]
RewardModule.CloseSyetemOpenPanel = function(self)
  RewardViewLogic.CloseSystemOpenPanelProcess()
end

-- Original source @RewardModule.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenSOLPathOfGrowthLevelUpPanel]
RewardModule.OpenSOLPathOfGrowthLevelUpPanel = function(self, currentLv, preLv, solData)
  RewardViewLogic.ShowSOLPathOfGrowthLevelUpPanel(currentLv, preLv, solData)
end

-- Original source @RewardModule.lua, lines 213-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenSOLPathOfGrowthLevelUpPanelV2]
RewardModule.OpenSOLPathOfGrowthLevelUpPanelV2 = function(self, currentLv, preLv, solData)
  if Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_SOL then
    RewardViewLogic.ShowSOLPathOfGrowthLevelUpPanelV2(currentLv, preLv, solData)
  end
end

-- Original source @RewardModule.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenSOLRebornPathOfGrowthLevelUpPanel]
RewardModule.OpenSOLRebornPathOfGrowthLevelUpPanel = function(self, solData)
  RewardViewLogic.ShowSOLRebornPathOfGrowthLevelUpPanel(solData)
end

-- Original source @RewardModule.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenMPPathOfGrowthLevelUpPanel]
RewardModule.OpenMPPathOfGrowthLevelUpPanel = function(self, currentLv, preLv, tdmData)
  RewardViewLogic.ShowMPPathOfGrowthLevelUpPanel(currentLv, preLv, tdmData)
end

-- Original source @RewardModule.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenBPSettlementPanel]
RewardModule.OpenBPSettlementPanel = function(self, iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, iExpSourceType, iExpChgNum, bCache)
  RewardViewLogic.OpenBPSettlementPanel(iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, iExpSourceType, iExpChgNum, bCache)
end

-- Original source @RewardModule.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenBPUnlockPanel]
RewardModule.OpenBPUnlockPanel = function(self, eType)
  RewardViewLogic.OpenBPUnlockPanel(eType)
end

-- Original source @RewardModule.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenGameletPop]
RewardModule.OpenGameletPop = function(self, nameID, fLoadFinish, args)
  RewardViewLogic.OpenGameletPop(nameID, fLoadFinish, args)
end

-- Original source @RewardModule.lua, lines 247-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenHeroStuffUnlockPanel]
RewardModule.OpenHeroStuffUnlockPanel = function(self, heroStuffId)
  if RewardViewLogic.CheckIsHero(heroStuffId) or RewardViewLogic.CheckIsHeroFashion(heroStuffId) or RewardViewLogic.CheckIsHeroAnim(heroStuffId) then
    RewardViewLogic.ShowHeroStuffUnlockPanel(heroStuffId)
  end
end

-- Original source @RewardModule.lua, lines 253-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenWatchUnlockPanel]
RewardModule.OpenWatchUnlockPanel = function(self, watchId)
  if RewardViewLogic.CheckIsWatch(watchId) then
    RewardViewLogic.ShowWatchUnlockPanel(watchId)
  end
end

-- Original source @RewardModule.lua, lines 259-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenHeroCardUnlockPanel]
RewardModule.OpenHeroCardUnlockPanel = function(self, heroCardId)
  if RewardViewLogic.CheckIsHeroCard(heroCardId) then
    RewardViewLogic.ShowStuffGainPop(0, heroCardId)
  end
end

-- Original source @RewardModule.lua, lines 265-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenKillLineUnlockPanel]
RewardModule.OpenKillLineUnlockPanel = function(self, killLineId)
  if RewardViewLogic.CheckIsKillline(killLineId) then
    RewardViewLogic.ShowStuffGainPop(1, killLineId)
  end
end

-- Original source @RewardModule.lua, lines 271-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenSprayPaintUnlockPanel]
RewardModule.OpenSprayPaintUnlockPanel = function(self, sprayPaintId)
  if RewardViewLogic.CheckIsSprayPaint(sprayPaintId) then
    RewardViewLogic.ShowStuffGainPop(2, sprayPaintId)
  end
end

-- Original source @RewardModule.lua, lines 277-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenProfilePhotoUnlockPanel]
RewardModule.OpenProfilePhotoUnlockPanel = function(self, profilePhotoId)
  if RewardViewLogic.CheckIsProfilePhoto(profilePhotoId) then
    RewardViewLogic.ShowStuffGainPop(3, profilePhotoId)
  end
end

-- Original source @RewardModule.lua, lines 283-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenBrandUnlockPanel]
RewardModule.OpenBrandUnlockPanel = function(self, brandId)
  if RewardViewLogic.CheckIsBrand(brandId) then
    RewardViewLogic.ShowStuffGainPop(4, brandId)
  end
end

-- Original source @RewardModule.lua, lines 290-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenGestureUnlockPanel]
RewardModule.OpenGestureUnlockPanel = function(self, gestureId)
  if RewardViewLogic.CheckIsGesture(gestureId) then
    RewardViewLogic.ShowStuffGainPop(6, gestureId)
  end
end

-- Original source @RewardModule.lua, lines 296-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenExecutionUnlockPanel]
RewardModule.OpenExecutionUnlockPanel = function(self, executionId)
  if RewardViewLogic.CheckIsExecution(executionId) then
    RewardViewLogic.ShowStuffGainPop(6, executionId)
  end
end

-- Original source @RewardModule.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenMandelBrickGainPop]
RewardModule.OpenMandelBrickGainPop = function(self, mandelBrickId, settlementData)
  RewardViewLogic.ShowMandelBrickGainPop(mandelBrickId, settlementData)
end

-- Original source @RewardModule.lua, lines 308-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenPendantGainPop]
RewardModule.OpenPendantGainPop = function(self, pendantItem)
  if RewardViewLogic.CheckIsPendant(pendantItem.id) then
    RewardViewLogic.ShowPendantGainPop(pendantItem)
  end
end

-- Original source @RewardModule.lua, lines 314-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenWeaponSkinGainPop]
RewardModule.OpenWeaponSkinGainPop = function(self, weaponSkinItem, bHasMore)
  if RewardViewLogic.CheckIsWeaponSkin(weaponSkinItem.id) then
    RewardViewLogic.ShowWeaponSkinGainPop(weaponSkinItem, bHasMore)
  end
end

-- Original source @RewardModule.lua, lines 320-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenWeaponSkinRenamedPage]
RewardModule.OpenWeaponSkinRenamedPage = function(self, weaponSkinItem)
  if RewardViewLogic.CheckIsWeaponSkin(weaponSkinItem.id) then
    RewardViewLogic.ShowWeaponSkinRenamedPage(weaponSkinItem)
  end
end

-- Original source @RewardModule.lua, lines 326-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenWeaponGainPop]
RewardModule.OpenWeaponGainPop = function(self, weaponItems)
  local validWeaponItems = {}
  for index, weaponItem in ipairs(weaponItems) do
    if RewardViewLogic.CheckIsWeapon(weaponItem.id) then
      table.insert(validWeaponItems, weaponItem)
    end
  end
  RewardViewLogic.ShowWeaponGainPop(validWeaponItems)
end

-- Original source @RewardModule.lua, lines 336-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenWeaponAdapterGainPop]
RewardModule.OpenWeaponAdapterGainPop = function(self, adapterItem)
  if RewardViewLogic.CheckIsWeaponAdapter(adapterItem.id) then
    RewardViewLogic.ShowWeaponAdapterGainPop(adapterItem)
  end
end

-- Original source @RewardModule.lua, lines 342-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenVehicleGainPop]
RewardModule.OpenVehicleGainPop = function(self, vehicleItem)
  if RewardViewLogic.CheckIsVehicle(vehicleItem.id) then
    RewardViewLogic.OpenVehicleSkinGainPop(vehicleItem)
  end
end

-- Original source @RewardModule.lua, lines 348-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenSafeBoxGainPop]
RewardModule.OpenSafeBoxGainPop = function(self, safeBoxId)
  if RewardViewLogic.CheckIsSafeBox(safeBoxId) then
    RewardViewLogic.ShowSafeBoxGainPop(safeBoxId)
  end
end

-- Original source @RewardModule.lua, lines 354-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenBestCollectableGainPop]
RewardModule.OpenBestCollectableGainPop = function(self, propItem)
  if RewardViewLogic.CheckIsBestCollectable(propItem.id, propItem.quality) then
    RewardViewLogic.ShowBestCollectableGainPop(propItem)
  end
end

-- Original source @RewardModule.lua, lines 360-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenHeroWeaponGainPop]
RewardModule.OpenHeroWeaponGainPop = function(self, item)
  if RewardViewLogic.CheckIsHeroWeapon(item.id) then
    RewardViewLogic.ShowHeroWeaponGainPop(item)
  end
end

-- Original source @RewardModule.lua, lines 366-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenPlayerTitleGainPop]
RewardModule.OpenPlayerTitleGainPop = function(self, item)
  if RewardViewLogic.CheckIsPlayerTitle(item.id) then
    RewardViewLogic.ShowPlayerTitleGainPop(item)
  end
end

-- Original source @RewardModule.lua, lines 372-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenHonorMarkGainPop]
RewardModule.OpenHonorMarkGainPop = function(self, item)
  if RewardViewLogic.CheckIsHonorMark(item.id) then
    RewardViewLogic.ShowHonorMarkGainPop(item)
  end
end

-- Original source @RewardModule.lua, lines 378-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenDeathBoxSkinGainPop]
RewardModule.OpenDeathBoxSkinGainPop = function(self, item)
  if RewardViewLogic.CheckIsDeathBoxSkin(item.id) then
    RewardViewLogic.ShowDeathBoxSkinGainPop(item)
  end
end

-- Original source @RewardModule.lua, lines 385-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:DoCachePopAction]
RewardModule.DoCachePopAction = function(self, delayTime)
  delayTime = setdefault(delayTime, 1)

  local function fCallBack()
    RewardViewLogic.DoCachePopAction()
  end

  if delayTime and 0 < delayTime then
    Timer.DelayCall(delayTime, function()
      if fCallBack then
        fCallBack()
      end
    end)
  elseif fCallBack then
    fCallBack()
  end
end

-- Original source @RewardModule.lua, lines 403-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:ClearCachePopAction]
RewardModule.ClearCachePopAction = function(self)
  RewardViewLogic.ClearCachePopAction()
end

-- Original source @RewardModule.lua, lines 409-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:ShowRewardsIfPossible]
RewardModule.ShowRewardsIfPossible = function(self)
  RewardViewLogic.ShowRewardsIfPossible()
end

-- Original source @RewardModule.lua, lines 414-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:ShowNextRewards]
RewardModule.ShowNextRewards = function(self, bStopPopup, bAlreadyClosed, callerUIIns)
  RewardViewLogic.ShowNextRewards(bStopPopup, bAlreadyClosed, callerUIIns)
end

-- Original source @RewardModule.lua, lines 418-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:CloseAndStopPopUp]
RewardModule.CloseAndStopPopUp = function(self)
  Module.Reward.Config.Events.evtCloseAndStopPopUp:Invoke()
end

-- Original source @RewardModule.lua, lines 422-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:ClearActionByType]
RewardModule.ClearActionByType = function(self, showPopPanelType)
  RewardViewLogic.ClearActionByType(showPopPanelType)
end

-- Original source @RewardModule.lua, lines 426-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:ContainsSpecialPanelInQueue]
RewardModule.ContainsSpecialPanelInQueue = function(self)
  return RewardViewLogic.ContainsSpecialPanelInQueue()
end

-- Original source @RewardModule.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:HasActionInQueue]
RewardModule.HasActionInQueue = function(self, showPopPanelType)
  return RewardViewLogic.HasActionInQueue(showPopPanelType)
end

-- Original source @RewardModule.lua, lines 434-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:SkipAllSpecialPanels]
RewardModule.SkipAllSpecialPanels = function(self)
  RewardViewLogic.SkipAllSpecialPanels()
end

-- Original source @RewardModule.lua, lines 439-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:PushShowPopUIAction]
RewardModule.PushShowPopUIAction = function(self, showPopPanelType, action)
  Module.Reward.Field:PushShowPopUIAction(showPopPanelType, action)
end

-- Original source @RewardModule.lua, lines 444-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:GetPendingPopUINum]
RewardModule.GetPendingPopUINum = function(self)
  return RewardViewLogic.GetPendingPopUINum()
end

-- Original source @RewardModule.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:GetPendingPopUINumByType]
RewardModule.GetPendingPopUINumByType = function(self, showPopPanelType)
  return RewardViewLogic.GetPendingPopUINumByType(showPopPanelType)
end

-- Original source @RewardModule.lua, lines 452-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenRewardSceneView]
RewardModule.OpenRewardSceneView = function(self, fCallback, itemTable, bTenDraws, iType)
  if Module.Reward:GetShowRewardScenePure() then
    logerror("RewardModule:OpenRewardSceneView ManDelBrick Drawing, cannot open reward scene")
    return
  end
  Module.Reward:SetShowRewardScenePure(true)
  if IsHD() or Module.Reward.Field:GetShowTenSceneInMobile() then
    if bTenDraws then
      Facade.UIManager:AsyncShowUI(UIName2ID.RewardSceneViewTen, nil, nil, fCallback, itemTable, bTenDraws, iType)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.RewardSceneView, nil, nil, fCallback, itemTable, bTenDraws, iType)
    end
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.RewardSceneView, nil, nil, fCallback, itemTable, bTenDraws, iType)
  end
end

-- Original source @RewardModule.lua, lines 471-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OnOpenAlphaCardRewardSceneView]
RewardModule.OnOpenAlphaCardRewardSceneView = function(self, fCallback, maxQuality)
  Facade.UIManager:AsyncShowUI(UIName2ID.AlphaCardRewardSceneView, nil, nil, fCallback, maxQuality)
end

-- Original source @RewardModule.lua, lines 475-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:EnableNTFCall]
RewardModule.EnableNTFCall = function(self, key, bEnable)
  RewardViewLogic.EnableNTFCall(key, bEnable)
end

-- Original source @RewardModule.lua, lines 479-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:IsNTFCallEnabled]
RewardModule.IsNTFCallEnabled = function(self, key)
  return RewardViewLogic.IsNTFCallEnabled(key)
end

-- Original source @RewardModule.lua, lines 483-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:EnablePopUI]
RewardModule.EnablePopUI = function(self, bEnable)
  RewardViewLogic.EnablePopUI(bEnable)
end

-- Original source @RewardModule.lua, lines 487-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:IsShowingPopUI]
RewardModule.IsShowingPopUI = function(self)
  return RewardViewLogic.GetPendingPopUINum() > 0 or self.Field:IsCurrentPopHandleValid()
end

-- Original source @RewardModule.lua, lines 495-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:CanShowReward]
RewardModule.CanShowReward = function(self)
  return RewardViewLogic.CanShowReward()
end

-- Original source @RewardModule.lua, lines 502-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:IsPopupIdle]
RewardModule.IsPopupIdle = function(self)
  if self.Field:IsCurrentPopHandleValid() then
    return false
  end
  if RewardViewLogic.GetPendingPopUINum() == 0 then
    return true
  end
  return self.Field:CheckCanPopUp() == false
end

-- Original source @RewardModule.lua, lines 517-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:WaitForPopupIdle]
RewardModule.WaitForPopupIdle = function(self)
  if self:IsPopupIdle() then
    loginfo("RewardModule:WaitForPopupIdle: Already idle")
    return Promise.NewResolved()
  end
  local p = Promise.New()
  local logToken = tostring(p)
  loginfo("RewardModule:WaitForPopupIdle: Async start ", logToken)
  local weakSelf = makeweak(self)
  local event = self.Config.Events.evtRewardPopupIdle
  local handle

  local function subscribe()
    local strongSelf = getfromweak(weakSelf)
    if not strongSelf then
      loginfo("RewardModule:WaitForPopupIdle: Module destroyed at +1 tick ", logToken)
      p:Resolve()
      return
    end
    if strongSelf:IsPopupIdle() then
      loginfo("RewardModule:WaitForPopupIdle: Idle at +1 tick ", logToken)
      p:Resolve()
      return
    end
    handle = ListenerHandle.New(event, function()
      loginfo("RewardModule:WaitForPopupIdle: Async return ", logToken)
      if handle then
        handle:Remove()
      end
      p:Resolve()
    end, strongSelf)
  end

  Timer.DelayCall(0, subscribe, self)
  return p
end

-- Original source @RewardModule.lua, lines 552-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:SetShowRewardScene]
RewardModule.SetShowRewardScene = function(self, bShowRewardScene)
  Module.Reward.Field:SetShowRewardScene(bShowRewardScene)
end

-- Original source @RewardModule.lua, lines 556-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:GetShowRewardScene]
RewardModule.GetShowRewardScene = function(self)
  return Module.Reward.Field:GetShowRewardScene()
end

-- Original source @RewardModule.lua, lines 560-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:SetShowRewardScenePure]
RewardModule.SetShowRewardScenePure = function(self, bShowRewardScene)
  Module.Reward.Field:SetShowRewardScenePure(bShowRewardScene)
end

-- Original source @RewardModule.lua, lines 564-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:GetShowRewardScenePure]
RewardModule.GetShowRewardScenePure = function(self)
  return Module.Reward.Field:GetShowRewardScenePure()
end

-- Original source @RewardModule.lua, lines 569-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenVehicleSkinGainPop]
RewardModule.OpenVehicleSkinGainPop = function(self, vehicleItem)
  if RewardViewLogic.CheckIsVehicleSkin(vehicleItem.id) then
    RewardViewLogic.OpenVehicleSkinGainPop(vehicleItem)
  end
end

-- Original source @RewardModule.lua, lines 575-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:MysticalUnboxingAudioEvent]
RewardModule.MysticalUnboxingAudioEvent = function(self, stage)
  Module.Reward.Config.Events.evtMysticalUnboxingAudio:Invoke(stage)
end

-- Original source @RewardModule.lua, lines 579-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:ToggleStackUI]
RewardModule.ToggleStackUI = function(self, bEnable)
  RewardViewLogic.ToggleStackUI(bEnable)
end

-- Original source @RewardModule.lua, lines 583-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:ToggleStackUILayer]
RewardModule.ToggleStackUILayer = function(self, bEnable)
  RewardViewLogic.ToggleStackUILayer(bEnable)
end

-- Original source @RewardModule.lua, lines 587-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:HasStoreStackUILevel]
RewardModule.HasStoreStackUILevel = function(self)
  return RewardViewLogic.HasStoreStackUILevel()
end

-- Original source @RewardModule.lua, lines 606-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:ShowFakeGainPop]
RewardModule.ShowFakeGainPop = function(self, ...)
  local rawDataList = {
    ...
  }
  local items = {}
  for i, data in ipairs(rawDataList) do
    if type(data) == "table" then
      local item = ItemBase:New(data.id)
      item.src_id = data.src_id
      item.num = data.num
      table.insert(items, item)
    else
      table.insert(items, ItemBase:New(data))
    end
  end
  local bShowSpecialPanels = true
  self:OpenRewardPanel("test", "tip", items, qualities, bShowOnlyInMP, bUseCustomSort, bShowSpecialPanels, ignoreSpecialPanelTypes, backgroundType)
end

return RewardModule
