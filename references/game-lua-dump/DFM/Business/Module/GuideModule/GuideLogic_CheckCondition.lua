-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideLogic_CheckCondition
-- Debug sources: @GuideLogic_CheckCondition.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideLogic_CheckCondition = {}

-- Original source @GuideLogic_CheckCondition.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolBlackSiteUpgradeCollectionRoomGuide].<upvalue:log>
GuideLogic_CheckCondition.CanStartSolBlackSiteUpgradeCollectionRoomGuide = function(...)
  loginfo("[GuideLogic_CheckCondition]", ...)
end

-- Original source @GuideLogic_CheckCondition.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolBlackSiteUpgradeCollectionRoomGuide].<upvalue:err>
GuideLogic_CheckCondition.CanStartSolBlackSiteUpgradeCollectionRoomGuide__L14_16 = function(...)
  logerror("[GuideLogic_CheckCondition]", ...)
end

-- Original source @GuideLogic_CheckCondition.lua, lines 25-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:IsCurHaveItemAddHP]
GuideLogic_CheckCondition.IsCurHaveItemAddHP = function()
  local hpItemList = {
    14020000001,
    14020000002,
    14020000003,
    14020000004
  }
  local num
  for _, itemId in ipairs(hpItemList) do
    num = Server.InventoryServer:GetItemNumById(itemId)
    if 0 < num then
      return true, itemId
    end
  end
  return false, -1
end

-- Original source @GuideLogic_CheckCondition.lua, lines 45-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:GetCurHaveMedItemInRoulette]
GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette = function(checkItemIdList)
  local curMedItemsInOrder = Module.HUDToolBar:GetMedItemsInOrder()
  if not curMedItemsInOrder then
    return false, nil
  end
  local tempDict = {}
  for _, medItem in ipairs(curMedItemsInOrder) do
    tempDict[medItem.id] = medItem
  end
  for _, itemId in ipairs(checkItemIdList) do
    if tempDict[itemId] then
      return true, tempDict[itemId]
    end
  end
  return false, nil
end

-- Original source @GuideLogic_CheckCondition.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CheckHaveTwoWeapon]
GuideLogic_CheckCondition.CheckHaveTwoWeapon = function()
  return Module.ArmedForce:GetEquipWeaponCount() == 2
end

-- Original source @GuideLogic_CheckCondition.lua, lines 66-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:NeedLowAmorDurabilityGuide]
GuideLogic_CheckCondition.NeedLowAmorDurabilityGuide = function(cfgPercent)
  local percent, bCanRepair
  percent, bCanRepair = GuideLogic.GetPlayerEquipSlotDurabilityPercent(ESlotType.BreastPlate)
  if percent and cfgPercent >= percent and bCanRepair then
    return true
  end
  percent = nil
  bCanRepair = nil
  percent, bCanRepair = GuideLogic.GetPlayerEquipSlotDurabilityPercent(ESlotType.Helmet)
  if percent and cfgPercent >= percent and bCanRepair then
    return true
  end
  return false
end

-- Original source @GuideLogic_CheckCondition.lua, lines 89-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSafeBoxGuide]
GuideLogic_CheckCondition.CanStartSafeBoxGuide = function(itemMoveInfo)
  local itemType = itemMoveInfo.item.itemMainType
  local currentInSlot = itemMoveInfo.NewLoc.ItemSlot.SlotType
  log("Logic.CanStartSafeBoxGuide", itemType, currentInSlot)
  if not Module.Guide.Field.lootingInGameOpenState == true then
    log("Logic.CanStartSafeBoxGuide lootingInGameOpenState is false")
    return false
  end
  if itemType ~= EItemType.CollectableItem then
    return false
  end
  if table.contains({
    ESlotType.BagContainer,
    ESlotType.ChestHangingContainer,
    ESlotType.Pocket
  }, currentInSlot) then
    local item = itemMoveInfo.item
    local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer, ESlotGroup.Player)
    if not safeBoxSlot:IsContainerSlotFull() then
      return false
    end
    local wx, hx = item:GetSizeInSlot()
    local wy, hy = safeBoxSlot:GetSlotSize()
    log("Logic.CanStartSafeBoxGuide safeBox full ", wx, hx, wy, hy)
    if wx > wy or hx > hy then
      return false
    end
    local maxQuality = -1
    for _, safeBoxItem in pairs(safeBoxSlot:GetItems()) do
      local quality = safeBoxItem.quality
      if maxQuality < quality then
        maxQuality = quality
      end
    end
    loginfo("Logic.CanStartSafeBoxGuide maxQuality", maxQuality, item.quality)
    if maxQuality >= item.quality then
      return false
    end
    local oneBlockPrice = item:GetTotalSellPrice() / (wx * hx)
    local maxOneBlockPrice = -1
    for _, itemInfo in pairs(safeBoxSlot:GetItems()) do
      local x, y = itemInfo:GetSizeInSlot()
      local p = itemInfo:GetTotalSellPrice() / (x * y)
      if maxOneBlockPrice < p then
        maxOneBlockPrice = p
      end
    end
    loginfo("Logic.CanStartSafeBoxGuide oneBlockPrice", oneBlockPrice, maxOneBlockPrice)
    if oneBlockPrice <= maxOneBlockPrice then
      return false
    end
    return true
  end
  return false
end

-- Original source @GuideLogic_CheckCondition.lua, lines 160-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolBlackSiteUpgradeAmorPlatformGuide]
GuideLogic_CheckCondition.CanStartSolBlackSiteUpgradeAmorPlatformGuide = function()
  log("GuideEvtLogic_CheckCondition.CanStartSolBlackSiteUpgradeAmorPlatformGuide")
  local amorPlatFromData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.ArmorPlatform)
  if amorPlatFromData == nil then
    logerror("amorPlatFromData = nil")
    return false
  end
  if amorPlatFromData.level ~= 0 or amorPlatFromData:CheckIsUpgrading() then
    log("amorPlatFromData.level ~= 0 and not amorPlatFromData:CheckIsUpgrading()")
    return false
  end
  if not amorPlatFromData:IsPreconditionsEnough() then
    log("not amorPlatFromData:IsPreconditionsEnough()")
    return false
  end
  if not amorPlatFromData:IsMoneyEnough() then
    log("not amorPlatFromData:IsMoneyEnough()")
    return false
  end
  if not amorPlatFromData:IsMaterialsEnough() then
    log("not amorPlatFromData:IsMaterialsEnough()")
    return false
  end
  return true
end

-- Original source @GuideLogic_CheckCondition.lua, lines 186-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolBlackSiteProduceAmorGuide]
GuideLogic_CheckCondition.CanStartSolBlackSiteProduceAmorGuide = function()
  local amorPlatformData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.ArmorPlatform)
  if amorPlatformData == nil then
    logerror("amorPlatformData = nil")
    return false
  end
  if amorPlatformData.level == 0 then
    log("amorPlatformData.level == 0 ")
    return false
  end
  local produceLine = amorPlatformData:GetProduceLine()
  if produceLine then
    local state = produceLine:GetProdeceLineState()
    if state ~= BlackSiteDefine.EBlackSiteProduceLineState.Normal then
      log("state ~= BlackSiteDefine.EBlackSiteProduceLineState.Normal")
      return false
    end
  end
  return true
end

-- Original source @GuideLogic_CheckCondition.lua, lines 207-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolBlackSiteUpgradeCollectionRoomGuide]
GuideLogic_CheckCondition.CanStartSolBlackSiteUpgradeCollectionRoomGuide__L207_230 = function()
  local collectionRoomData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
  if collectionRoomData == nil then
    err("collectionRoomData = nil")
    return false
  end
  if collectionRoomData:IsMaxLevel() or collectionRoomData.level > 0 then
    log("collection room is max level or level > 0", collectionRoomData.level)
    return false
  end
  if not collectionRoomData:IsPreconditionsEnough() then
    log("collection room upgrade precondition is not enough!")
    return false
  end
  if not collectionRoomData:IsMaterialsEnough() then
    log("collection room upgrade materials is not enough!")
    return false
  end
  return true
end

-- Original source @GuideLogic_CheckCondition.lua, lines 232-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolBlackSiteGameplayCollectionRoomGuide]
GuideLogic_CheckCondition.CanStartSolBlackSiteGameplayCollectionRoomGuide = function()
  local collectionRoomData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
  if collectionRoomData == nil then
    err("collectionRoomData = nil")
    return false
  end
  if collectionRoomData.level == 0 then
    log("collectionRoomData.level == 0")
    return false
  end
  return true
end

-- Original source @GuideLogic_CheckCondition.lua, lines 247-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolSupplyVoucherGuide]
GuideLogic_CheckCondition.CanStartSolSupplyVoucherGuide = function()
  local bIsReady2Go, _ = Server.MatchServer:GetIsReadytoGo()
  if not bIsReady2Go then
    if IsHD() then
      local numVoucher = Server.CollectionServer:GetCollectionItemsNumById(Module.ArmedForce.Config.RentalConsumableID[1])
      log("Logic.CanStartSolSupplyVoucherGuide numVoucher ", id, numVoucher)
      if 0 < numVoucher then
        return true
      end
    else
      local numVoucher = Server.CollectionServer:GetCollectionItemsNumById(Module.ArmedForce.Config.RentalConsumableID[2])
      log("Logic.CanStartSolSupplyVoucherGuide numVoucher = ", numVoucher)
      if 0 < numVoucher then
        return true
      end
    end
  end
  return false
end

-- Original source @GuideLogic_CheckCondition.lua, lines 272-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolCustomVoucherGuide]
GuideLogic_CheckCondition.CanStartSolCustomVoucherGuide = function()
  local bIsReady2Go, _ = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    return false
  end
  for _, id in ipairs(Module.Guide.Config.CustomSolVoucherGuide.itemIds) do
    local numVoucher = Server.CollectionServer:GetCollectionItemsNumById(id)
    log("Logic.CanStartSolSupplyVoucherGuide numVoucher ", id, numVoucher)
    if 0 < numVoucher then
      return true
    end
  end
  return false
end

-- Original source @GuideLogic_CheckCondition.lua, lines 291-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSolSettlementGuide]
GuideLogic_CheckCondition.CanStartSolSettlementGuide = function(settlementData)
  if not settlementData then
    logerror("CanStartSolSettlementGuide settlementData is nil")
    return false
  end
  local mapId = settlementData:GetMapID()
  loginfo("CanStartSolSettlementGuide map_id = ", mapId)
  if not table.contains({2201}, mapId) then
    return false
  end
  if settlementData:PlayerInfo() == nil then
    logwarning("CanStartSolSettlementGuide settlementData:PlayerInfo() is nil")
    return false
  end
  local evacuationReason = settlementData:EscapeResultType()
  if not evacuationReason then
    logerror("CanStartSolSettlementGuide evacuationReason is nil")
    return false
  end
  local targetVideo = GuideConfig.EPlayerEscapeType2VideoId[evacuationReason]
  if targetVideo == nil then
    logwarning("CanStartSolSettlementGuide target settlement reason's video is nil", evacuationReason)
    return false
  end
  local map = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.GuideSettlementVideoPlayed)
  local strEvacuationReason = tostring(evacuationReason)
  if map[strEvacuationReason] == true then
    logwarning("video has been played", targetVideo)
    return false
  end
  return true
end

-- Original source @GuideLogic_CheckCondition.lua, lines 334-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:NeedAmorLowMaxPriorityGuide]
GuideLogic_CheckCondition.NeedAmorLowMaxPriorityGuide = function()
  log("NeedAmorLowMaxPriorityGuide")
  local requiredAmorLevel = Module.Guide.Config.LowMaxAmorDurabilityGuide.requiredAmorLevel
  local requiredCurPercent = Module.Guide.Config.LowMaxAmorDurabilityGuide.requiredCurPercent
  local requiredCurMaxPercent = Module.Guide.Config.LowMaxAmorDurabilityGuide.requiredCurMaxPercent
  local feature
  feature = GuideLogic.GetEquipmentFeature(ESlotType.BreastPlate)
  if feature then
    log(":CheckWhichAmorMatchLowMaxDurability breastPlate", feature.ArmorLevel, feature.curDurability, feature.maxDurability, feature.maxDurabilityOriginal)
    if requiredAmorLevel <= feature.ArmorLevel then
      local cur = feature.curDurability or 0
      local max = feature.maxDurability or 1
      local originMax = feature.maxDurabilityOriginal or 1
      if requiredCurPercent >= cur / max and requiredCurMaxPercent >= max / originMax then
        return true
      end
    end
  end
  feature = nil
  feature = GuideLogic.GetEquipmentFeature(ESlotType.Helmet)
  if feature then
    log("CheckWhichAmorMatchLowMaxDurability helmet", feature.ArmorLevel, feature.curDurability, feature.maxDurability, feature.maxDurabilityOriginal)
    if requiredAmorLevel <= feature.ArmorLevel then
      local cur = feature.curDurability or 0
      local max = feature.maxDurability or 1
      local originMax = feature.maxDurabilityOriginal or 1
      if requiredCurPercent >= cur / max and requiredCurMaxPercent >= max / originMax then
        return true
      end
    end
  end
  return false
end

-- Original source @GuideLogic_CheckCondition.lua, lines 376-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:NeedSkillAgainstGuide]
GuideLogic_CheckCondition.NeedSkillAgainstGuide = function()
  local count = GuideLogic.GetStageDayPlayCount(GuideConfig.EGuideStage.solSkillAgainstPopWindow)
  log("NeedSkillAgainstGuide count = ", count)
  return count < 3
end

-- Original source @GuideLogic_CheckCondition.lua, lines 382-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:NeedMpQuitOrFailedGuide]
GuideLogic_CheckCondition.NeedMpQuitOrFailedGuide = function()
  local _tdmData = Server.SettlementServer:GetTDMData()
  if _tdmData and _tdmData:IsLeave() then
    log("NeedMpQuitOrFailedGuide leave")
    return true
  end
  local tdmResult = _tdmData and _tdmData.MyResult and _tdmData:MyResult()
  log("NeedMpQuitOrFailedGuide tdmResult = ", tdmResult)
  if not tdmResult or tdmResult == -1 then
    return false
  end
  if tdmResult == 0 then
    return true
  end
end

-- Original source @GuideLogic_CheckCondition.lua, lines 401-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartNewPlayerLevelFreeSafeBoxLootingGuide]
GuideLogic_CheckCondition.CanStartNewPlayerLevelFreeSafeBoxLootingGuide = function(lootData)
  log("CanStartNewPlayerLevelFreeSafeBoxLootingGuide")
  assert(lootData ~= nil, "lootData is nil")
  local id, redRadio = GuideLogic.GetNewPlayerLevelSafeBoxLootItems()
  log("CanStartNewPlayerLevelFreeSafeBoxLootingGuide id = ", id, "red=", redRadio)
  local containerView = GuideLogic.GetLootingContainerView(ESlotType.NearbyContainer, false)
  if not containerView then
    log("CanStartNewPlayerLevelFreeSafeBoxLootingGuide containerView is nil")
    return false
  end
  local slotView = containerView:GetContainerSlotView()
  if not slotView then
    log("CanStartNewPlayerLevelFreeSafeBoxLootingGuide slotView is nil")
    return false
  end
  local itemSlotView
  for item, itemView in pairs(slotView:GetAllItemViews() or {}) do
    if not hasdestroy(item) and not hasdestroy(itemView) and (item.id == id or item.id == redRadio) then
      itemSlotView = itemView
      break
    end
  end
  if not itemSlotView then
    log("CanStartNewPlayerLevelFreeSafeBoxLootingGuide itemSlotView is nil")
    return false
  end
  return true
end

-- Original source @GuideLogic_CheckCondition.lua, lines 441-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:IsWarehouseContainDoorKey]
GuideLogic_CheckCondition.IsWarehouseContainDoorKey = function()
  for _, item in Server.InventoryServer:GetItemsIterator() do
    if item:GetFeatureType() == EFeatureType.Key then
      local itemSlot = item.InSlot
      if itemSlot and itemSlot.SlotType == ESlotType.MainContainer then
        log("IsWarehouseContainDoorKey true", item.id)
        return true
      end
    end
  end
  log("IsWarehouseContainDoorKey false")
  return false
end

-- Original source @GuideLogic_CheckCondition.lua, lines 457-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic_CheckCondition][string:CanStartSOLPeakLegueGuide]
GuideLogic_CheckCondition.CanStartSOLPeakLegueGuide = function()
  if not Server.GameModeServer:CheckPeakRankIsUnlock() then
    log("CanStartSOLPeakLegueGuide false")
    return false
  end
  local l = Server.GameModeServer:GetPeakRankUnlockLevel()
  if l and l ~= 0 then
    local seaonLevel = Server.RoleInfoServer.seasonLevel
    log("CanStartSOLPeakLegueGuide", seaonLevel, l)
    if l > seaonLevel then
      return false
    end
  end
  return true
end

return GuideLogic_CheckCondition
