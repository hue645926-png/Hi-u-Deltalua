-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.CollectionModule
-- Debug sources: @CollectionModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionModule = {}

-- Original source @CollectionModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:Ctor]
CollectionModule.Ctor = function(self)
end

-- Original source @CollectionModule.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnInitModule]
CollectionModule.OnInitModule = function(self)
  CollectionEventLogic.AddListeners()
  Module.Collection.Field:GenTabInfo()
end

-- Original source @CollectionModule.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnDestroyModule]
CollectionModule.OnDestroyModule = function(self)
  CollectionEventLogic.RemoveListeners()
  self:CloseMainPanel()
end

-- Original source @CollectionModule.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnGameFlowChangeLeave]
CollectionModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @CollectionModule.lua, lines 48-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnGameFlowChangeEnter]
CollectionModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
  if gameFlowType == EGameFlowStageType.ModeHallToSafeHouse or gameFlowType == EGameFlowStageType.ModeHallToLobby or gameFlowType == EGameFlowStageType.ModeHallToLobbySOLChallenge then
    Server.CollectionServer:FetchCamouflageStatusInfo()
  end
end

-- Original source @CollectionModule.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnLoadingLogin2Frontend]
CollectionModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  CollectionLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @CollectionModule.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnLoadingGame2Frontend]
CollectionModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  CollectionLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @CollectionModule.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnLoadingFrontend2Game]
CollectionModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  CollectionLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @CollectionModule.lua, lines 76-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnSubStageChangeEnter]
CollectionModule.OnSubStageChangeEnter = function(self, curSubStageType)
  if curSubStageType == ESubStage.PendantCabinet or curSubStageType == ESubStage.CollectionDeathBox then
    if curSubStageType == ESubStage.PendantCabinet then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.PendantCabinet, "SetCanInteract", true)
    end
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(curSubStageType, "OnDisplayCtrlInit")
    LuaGlobalEvents.evtSceneLoaded:Invoke(curSubStageType)
  end
end

-- Original source @CollectionModule.lua, lines 86-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OnSubStageChangeLeave]
CollectionModule.OnSubStageChangeLeave = function(self, preSubStageType)
  if preSubStageType == ESubStage.PendantCabinet or preSubStageType == ESubStage.CollectionDeathBox then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(preSubStageType, "OnDisplayCtrlUnInit")
  end
end

-- Original source @CollectionModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowMainPanel]
CollectionModule.ShowMainPanel = function(self, tabID)
  return CollectionLogic.ShowMainPanelProcess(tabID)
end

-- Original source @CollectionModule.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:CloseMainPanel]
CollectionModule.CloseMainPanel = function(self)
  return CollectionLogic.CloseMainPanelProcess()
end

-- Original source @CollectionModule.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:DoSomeThing]
CollectionModule.DoSomeThing = function(self, ...)
  return CollectionLogic.DoSomeThingProcess(...)
end

-- Original source @CollectionModule.lua, lines 105-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:Jump]
CollectionModule.Jump = function(self)
  local openUINavIdList = {}
  self:ShowMainPanel()
  table.insert(openUINavIdList, UIName2ID.CollectionMainPanel)
  return openUINavIdList
end

-- Original source @CollectionModule.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:GetOwnedBlueprintItems]
CollectionModule.GetOwnedBlueprintItems = function(self)
  return CollectionLogic.GetOwnedBlueprintItems()
end

-- Original source @CollectionModule.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowWeaponSkinDetailPage]
CollectionModule.ShowWeaponSkinDetailPage = function(self, item, hidePopUpCallback, bAutoShowPresetParts, extraSkinItem, lastStackUIId)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionWeaponSkinDetailPage, nil, nil, item, hidePopUpCallback, bAutoShowPresetParts, extraSkinItem, lastStackUIId)
end

-- Original source @CollectionModule.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowDeathBoxSkinDetailPage]
CollectionModule.ShowDeathBoxSkinDetailPage = function(self, item)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionDeathBoxSkinDetailPage, nil, nil, item)
end

-- Original source @CollectionModule.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowHangingDetailPage]
CollectionModule.ShowHangingDetailPage = function(self, item, hidePopUpCallback, bAutoShowPresetParts, extraSkinItem)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionHangingDetailPage, nil, nil, item, hidePopUpCallback, bAutoShowPresetParts, extraSkinItem)
end

-- Original source @CollectionModule.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowPendandCabinetPage]
CollectionModule.ShowPendandCabinetPage = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionPendantCabinetPage, nil, nil)
end

-- Original source @CollectionModule.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowCommonVideoListView]
CollectionModule.ShowCommonVideoListView = function(self, videoNames, videoDescs, videoPaths, BottomInfos, videoImages)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionCommonVideoListView, nil, nil, videoNames, videoDescs, videoPaths, BottomInfos, videoImages)
end

-- Original source @CollectionModule.lua, lines 153-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ApplyWeaponSkin]
CollectionModule.ApplyWeaponSkin = function(self, itemStruct)
  local skinDataRow = CollectionLogic.GetWeaponSkinDataRow(itemStruct.id)
  if skinDataRow and skinDataRow.BaseWeaponId then
    CollectionLogic.ApplyWeaponSkin(skinDataRow.BaseWeaponId, itemStruct.id, itemStruct.gid)
  end
end

-- Original source @CollectionModule.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:EquipPendant]
CollectionModule.EquipPendant = function(self, itemStruct)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionHangingDefaultPanel, nil, self, itemStruct.id, itemStruct.gid)
end

-- Original source @CollectionModule.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:AddWorkshopItemToTargetPool]
CollectionModule.AddWorkshopItemToTargetPool = function(self, itemStruct)
  Module.Collection.Config.Events.evtOnAddWorkshopItemToTargetPool:Invoke(itemStruct)
end

-- Original source @CollectionModule.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:RemoveWorkshopItemFromTargetPool]
CollectionModule.RemoveWorkshopItemFromTargetPool = function(self, itemStruct)
  Module.Collection.Config.Events.evtOnRemoveWorkshopItemFromTargetPool:Invoke(itemStruct)
end

-- Original source @CollectionModule.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:RemoveRedDots]
CollectionModule.RemoveRedDots = function(self, items)
  CollectionLogic.RemoveRedDots(items)
end

-- Original source @CollectionModule.lua, lines 181-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OpenReNameCard]
CollectionModule.OpenReNameCard = function(self, isJump)
  if isJump then
    local nick = Module.Collection.Field:JumpBuyRecharge()
    if nick then
      Facade.UIManager:AsyncShowUI(UIName2ID.CollectionChangeNameView, nil, nil, nick)
      Facade.UIManager:AsyncShowUI(UIName2ID.BuyReNameCardView)
    end
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionChangeNameView)
end

-- Original source @CollectionModule.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:GetMandelBrickIdByPendantId]
CollectionModule.GetMandelBrickIdByPendantId = function(self, pendantId)
  return CollectionLogic.GetMandelBrickIdByPendantId(pendantId)
end

-- Original source @CollectionModule.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:GetMandelBrickIdBySkinId]
CollectionModule.GetMandelBrickIdBySkinId = function(self, skinID)
  return CollectionLogic.GetMandelBrickIdBySkinId(skinID)
end

-- Original source @CollectionModule.lua, lines 201-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowMandelBrickPageByPendantID]
CollectionModule.ShowMandelBrickPageByPendantID = function(self, pendantId)
  local manderBrick = CollectionLogic.GetMandelBrickIdByPendantId(pendantId)
  CollectionLogic.ShowMandelBrickPage(manderBrick, 1)
end

-- Original source @CollectionModule.lua, lines 206-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowMandelBrickPageBySkinID]
CollectionModule.ShowMandelBrickPageBySkinID = function(self, skinID)
  local manderBrick = CollectionLogic.GetMandelBrickIdBySkinId(skinID)
  CollectionLogic.ShowMandelBrickPage(manderBrick)
end

-- Original source @CollectionModule.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowMandelBrickPage]
CollectionModule.ShowMandelBrickPage = function(self, mandelBrickItemID)
  CollectionLogic.ShowMandelBrickPage(mandelBrickItemID)
end

-- Original source @CollectionModule.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowMarketPage]
CollectionModule.ShowMarketPage = function(self)
  CollectionLogic.ShowMarketPage()
end

-- Original source @CollectionModule.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:ShowMysticalWorkshopPage]
CollectionModule.ShowMysticalWorkshopPage = function(self)
  CollectionLogic.ShowMainPanelProcess(6)
end

-- Original source @CollectionModule.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:GetWeaponSkinsCarring]
CollectionModule.GetWeaponSkinsCarring = function(self)
  return CollectionLogic.GetWeaponSkinsCarring()
end

-- Original source @CollectionModule.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OpenRandomSkinUI]
CollectionModule.OpenRandomSkinUI = function(self, weaponID)
  CollectionLogic.OpenRandomSkinUI(weaponID)
end

-- Original source @CollectionModule.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:CheckAreAnySkinsInRandomPool]
CollectionModule.CheckAreAnySkinsInRandomPool = function(self, weaponID)
  return CollectionLogic.CheckAreAnySkinsInRandomPool(weaponID)
end

-- Original source @CollectionModule.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:CheckIsRandomPoolEnabled]
CollectionModule.CheckIsRandomPoolEnabled = function(self, weaponID)
  return CollectionLogic.CheckIsRandomPoolEnabled(weaponID)
end

-- Original source @CollectionModule.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:EnableRandomSkin]
CollectionModule.EnableRandomSkin = function(self, weaponID, bEnable, fCustomCallback)
  return CollectionLogic.EnableRandomSkin(weaponID, bEnable, fCustomCallback)
end

-- Original source @CollectionModule.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OpenRandomMeleeSkinUI]
CollectionModule.OpenRandomMeleeSkinUI = function(self)
  CollectionLogic.OpenRandomMeleeSkinUI()
end

-- Original source @CollectionModule.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:CheckAreAnyMeleeSkinsInRandomPool]
CollectionModule.CheckAreAnyMeleeSkinsInRandomPool = function(self)
  return CollectionLogic.CheckAreAnyMeleeSkinsInRandomPool()
end

-- Original source @CollectionModule.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:CheckIsMeleeRandomPoolEnabled]
CollectionModule.CheckIsMeleeRandomPoolEnabled = function(self)
  return CollectionLogic.CheckIsMeleeRandomPoolEnabled()
end

-- Original source @CollectionModule.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:EnableRandomMeleeSkin]
CollectionModule.EnableRandomMeleeSkin = function(self, bEnable, fCustomCallback)
  return CollectionLogic.EnableRandomMeleeSkin(bEnable, fCustomCallback)
end

-- Original source @CollectionModule.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:UpdateRandomMeleeSkin]
CollectionModule.UpdateRandomMeleeSkin = function(self, skinId, bAppend, fCustomCallback)
  return CollectionLogic.UpdateRandomMeleeSkin(skinId, bAppend, fCustomCallback)
end

-- Original source @CollectionModule.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:GetExpireTimeTextByTimestamp]
CollectionModule.GetExpireTimeTextByTimestamp = function(self, expireTimestamp)
  return CollectionLogic.GetExpireTimeTextByTimestamp(expireTimestamp)
end

-- Original source @CollectionModule.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:GetMandelBrickTopPrizeItemId]
CollectionModule.GetMandelBrickTopPrizeItemId = function(self, mandelBrickId)
  return CollectionLogic.GetMandelBrickTopPrizeItemId(mandelBrickId)
end

-- Original source @CollectionModule.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:GetProcessedPropExpireInfo]
CollectionModule.GetProcessedPropExpireInfo = function(self, propId)
  return CollectionLogic.GetProcessedPropExpireInfo(propId)
end

-- Original source @CollectionModule.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:SetBackgroundImg]
CollectionModule.SetBackgroundImg = function(self, imageWidgets, bShow, eCdnTagEnum, CDNPathPrefix, CDNImagePaths, transformBoxWidget, imageTransforms)
  CollectionLogic.SetBackgroundImg(imageWidgets, bShow, eCdnTagEnum, CDNPathPrefix, CDNImagePaths, transformBoxWidget, imageTransforms)
end

-- Original source @CollectionModule.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:SetBackgroundImgByPropId]
CollectionModule.SetBackgroundImgByPropId = function(self, imageWidgets, bShow, eCdnTagEnum, CDNPathPrefix, propId, transformBoxWidget, imageTransforms)
  CollectionLogic.SetBackgroundImgByPropId(imageWidgets, bShow, eCdnTagEnum, CDNPathPrefix, propId, transformBoxWidget, imageTransforms)
end

-- Original source @CollectionModule.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:UseCollectionProp]
CollectionModule.UseCollectionProp = function(self, item, prizes, bEquipWhenUnboxing, equipItemGroups)
  CollectionLogic.UseCollectionProp(item, prizes, bEquipWhenUnboxing, equipItemGroups)
end

-- Original source @CollectionModule.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.CollectionModule][string:OpenLuckyChestMainPanel]
CollectionModule.OpenLuckyChestMainPanel = function(self, luckyChestID, remainTimes)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionLuckyChest, nil, nil, luckyChestID, remainTimes)
end

return CollectionModule
