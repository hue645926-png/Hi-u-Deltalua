-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.InventoryStruct.ItemMoveCmd
-- Debug source: @ItemMoveCmd.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/InventoryStruct/ItemMoveCmd.lua
-- Native chunk: module_bytecode/000068_ItemMoveCmd.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local LogAnalysisTool = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.LogAnalysisTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local LootingAudioLogic = require("DFM.Business.Module.LootingModule.LootingAudioLogic")
local ItemSortTool = require("DFM.StandaloneLua.BusinessTool.ItemSortTool")
local EItemInfoUpdatedReason = import("EItemInfoUpdatedReason")

local function log(...)
  loginfo("[ItemMoveCmd]", ...)
end

ItemMoveCmd = class("ItemMoveCmd", Object)
ItemMoveCmd.EFromOperation = {
  None = 0,
  ItemViewDoubleClick = 1,
  ItemViewPreciseDrag = 2,
  ItemViewDragSnap = 3,
  ItemDetailPanelBtnClick = 4,
  InteractionBtnClick = 5,
  ShortKey = 6,
  ItemViewCtrlClickL = 7,
  ItemViewAltClickL = 8,
  ClearBag = 9
}
ItemMoveCmd.EClientMoveResult = {
  Success = 0,
  NotEnoughSpace = 1,
  Other = 2
}
ItemMoveCmd.MatchForbidSlots = {
  [ESlotType.MainWeaponLeft] = true,
  [ESlotType.MainWeaponRight] = true,
  [ESlotType.Helmet] = true,
  [ESlotType.BreastPlate] = true,
  [ESlotType.Bag] = true,
  [ESlotType.ChestHanging] = true,
  [ESlotType.Pistrol] = true,
  [ESlotType.ChestHangingContainer] = true,
  [ESlotType.Pocket] = true,
  [ESlotType.BagContainer] = true,
  [ESlotType.KeyChainContainer] = true,
  [ESlotType.SafeBoxContainer] = true
}
ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.None

function ItemMoveCmd.RecordMoveOperation(operation)
  ItemMoveCmd.LastMoveOperation = operation
end

ItemMoveCmd.bDumpLootBehavior = IsInEditor()
ItemMoveCmd.ENABLE_PREBEHAVE = true
ItemMoveCmd.ENABLE_CHECK_FOR_AUTOLOOT = true
ItemMoveCmd.bIgnoreTargetItems = false
local accumulateGid = 0
local allItemMoveTip = {
  ParamsNotValid = NSLOCTEXT("GlobalText", "Lua_Operaton_ParamsInvalid", "ItemMoveCmd参数错误"),
  NoEnoughSpace = NSLOCTEXT("GlobalText", "Lua_Operation_NoEnoughSpace", "%s空间不足，需要容量"),
  NoEnoughSpaceForReplace = NSLOCTEXT("GlobalText", "Lua_Operation_NoEnoughSpaceForReplace", "空间不足，无法完成替换"),
  NoEnoughSpaceForItemPutBack = NSLOCTEXT("GlobalText", "Lua_Operation_NoEnoughSpaceForItemPutBack", "无法容纳被放回的道具"),
  PositonNotValid = NSLOCTEXT("GlobalText", "Lua_Operaton_PositonNotValid", "位置不可用"),
  KeySpaceCellNotUnlock = NSLOCTEXT("GlobalText", "Lua_Operation_KeySpaceCellNotUnlock", "槽位未解锁"),
  UnequipItemNotAllowed = NSLOCTEXT("GlobalText", "Lua_ItemOperation_UnequipItemNotAllowed", "不允许卸下%s"),
  InMatching = NSLOCTEXT("GlobalText", "Lua_ItemOperation_InMatching", "匹配中状态下，禁止道具操作"),
  InReadying = NSLOCTEXT("GlobalText", "Lua_ItemOperation_InReadying", "准备中状态下，禁止道具操作"),
  ItemBeingUsed = NSLOCTEXT("GlobalText", "Lua_ItemOperation_ItemBeingUsed", "物品正在被使用"),
  ItemBeingUsedByOtherPlayer = NSLOCTEXT("GlobalText", "Lua_ItemOperation_ItemBeingUsedByOtherPlayer", "其他玩家正在使用"),
  ItemNotSearch = NSLOCTEXT("GlobalText", "Lua_ItemOperation_ItemNotSearch", "物品未搜索"),
  DiscardSafeboxNotAllowed = NSLOCTEXT("GlobalText", "Lua_ItemOperation_DiscardSafeboxNotAllowed", "安全箱不能被丢弃"),
  DiscardKeyChainNotAllowed = NSLOCTEXT("GlobalText", "Lua_ItemOperation_DiscardKeyChainNotAllowed", "钥匙扣不能被丢弃"),
  TeammateBindingItemTip = NSLOCTEXT("GlobalText", "Lua_ItemOperation_TeammateBindingItemTip", "队友道具无法进行任何操作"),
  TeammateBindingContainerExistsTip = NSLOCTEXT("GlobalText", "Lua_ItemOperation_TeammateBindingContainerExistsTip", "背包内有队友绑定道具，无法卸下"),
  TeammateBindingWeaponExistsTip = NSLOCTEXT("GlobalText", "Lua_ItemOperation_TeammateBindingWeaponExistsTip", "武器内有队友绑定配件，无法进行任何操作"),
  TeammateBindingSlotItemTip = NSLOCTEXT("GlobalText", "Lua_ItemOperation_TeammateBindingSlotItemTip", "槽位有队友绑定道具，无法进行切换"),
  RentalStateMoveNotAllowd = NSLOCTEXT("GlobalText", "Lua_ItemOperation_RentalStateMoveNotAllowd", "正在使用制式套装，无法进行该操作"),
  ExpireContainerNotAllowed = NSLOCTEXT("GlobalText", "Lua_ItemOperation_ExpireContainerNotAllowed", "目标容器已过期，无法放入")
}
ItemMoveCmd.allItemMoveTip = allItemMoveTip

function ItemMoveCmd:Ctor()
  accumulateGid = accumulateGid + 1
  self.gid = accumulateGid
end

function ItemMoveCmd:InitCmd(item, originLoc, targetLoc, moveNum, moveParams)
  self.item = item
  self.targetItems = {}
  self.moveNum = moveNum or item.num
  self.moveParams = moveParams or {}
  self.originLoc = originLoc
  self.targetLoc = targetLoc
  self.bHasCheckedBagSwitch = false
  local bUsed, overlapItems = self.targetLoc:CheckLocationUsed()
  table.removebyvalue(overlapItems, self.item, true)
  self.targetItems = ItemMoveCmd.bIgnoreTargetItems and {} or overlapItems
  self.lootBehavior = nil
  self.clientMoveResult = ItemMoveCmd.EClientMoveResult.Other
  self.moveOperation = ItemMoveCmd.LastMoveOperation
  self.bPrebehave = false
  self.bIsTimeOut = false
  self.bReverted = false
  self.timeoutTimer = nil
end

function ItemMoveCmd:CheckShouldMove()
  if self.originLoc:Equal(self.targetLoc) then
    return false
  end
  if Facade.GameFlowManager:IsInOBMode() then
    return false
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() and (self.moveNum == 0 or self.item and self.moveNum >= self.item.num) and self.originLoc and self.targetLoc and self.originLoc.ItemSlot == self.targetLoc.ItemSlot and (0 > self.targetLoc.X or 0 > self.targetLoc.Y) then
    return false
  end
  return true
end

function ItemMoveCmd:GetSourceSlot()
  return self.originLoc and self.originLoc.ItemSlot or nil
end

function ItemMoveCmd:GetTargetSlot()
  return self.targetLoc and self.targetLoc.ItemSlot or nil
end

function ItemMoveCmd:CheckIsValid(bShowTip)
  bShowTip = setdefault(bShowTip, false)
  local bValid = self:_CommonCheckIsValid(bShowTip)
  if bValid then
    if ItemOperaTool.CheckRunWarehouseLogic() then
      bValid = bValid and self:_CheckIsValidInWarehouse(bShowTip)
    else
      bValid = bValid and self:_CheckIsValidInLooting(bShowTip)
    end
  end
  return bValid
end

function ItemMoveCmd:_CommonCheckIsValid(bShowTip)
  if ItemOperaTool.CheckRunWarehouseLogic() and self:_CheckIsRentalStatus(bShowTip) then
    return false
  end
  local srcSlot = self.item and self.item.InSlot or nil
  local srcSlotType = srcSlot and srcSlot.SlotType or nil
  if ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    if srcSlotType and not Module.Inventory.Config.SlotsAllowOperateInCollectionRoom[srcSlotType] then
      return false
    end
    local targetSlot = self.targetLoc and self.targetLoc.ItemSlot or nil
    local targetSlotType = targetSlot and targetSlot.SlotType or nil
    if targetSlotType and not Module.Inventory.Config.SlotsAllowOperateInCollectionRoom[targetSlotType] then
      return false
    end
  end
  local srcSlotGroup = srcSlot and srcSlot:GetSlotGroup() or nil
  if ItemMoveCmd.ENABLE_CHECK_FOR_AUTOLOOT and Module.Looting:IsInAutoLootState() then
    if srcSlotType == ESlotType.ChestHanging or srcSlotType == ESlotType.Bag then
      self:_ShowTip(Module.Looting.Config.Loc.NotAllowedOperateInAutoLoot, bShowTip)
      return false
    end
    if srcSlotGroup ~= Server.LootingServer:GetSelfSlotGroup() then
      self:_ShowTip(Module.Looting.Config.Loc.NotAllowedOperateInAutoLoot, bShowTip)
      return false
    end
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    local playerState = Facade.GameFlowManager:GetPlayerState()
    if isvalid(playerState) and playerState.bJailBreak and self.item and self.item:IsEquipableItem() then
      local targetSlot = self.targetLoc and self.targetLoc.ItemSlot or nil
      if targetSlot and targetSlot:GetSlotGroup() == ESlotGroup.Player then
        self:_ShowTip(Module.Looting.Config.Loc.LootingFail_JailBreakFobidden, bShowTip)
        return false
      end
    end
  end
  if self.item:TryGetRootGunItem() then
  elseif self.item:IsCollectionCabinetItem() then
  else
    local inSlot = self.item.InSlot
    if not inSlot then
      self:_ShowTip(allItemMoveTip.ParamsNotValid, bShowTip)
      return false
    end
    local itemLoc = inSlot:GetItemLocation(self.item)
    if not itemLoc or not self.originLoc:Equal(itemLoc) then
      self:_ShowTip(allItemMoveTip.ParamsNotValid, bShowTip)
      return false
    end
    if not self.targetLoc:CheckLocationValidInSlot() then
      self:_ShowTip(allItemMoveTip.PositonNotValid, bShowTip)
      return false
    end
  end
  if not ItemOperaTool.VerifyItemForTargetSlot(self.item, self.targetLoc.ItemSlot, bShowTip) then
    return false
  end
  if #self.targetItems > 0 then
    if self.moveParams and self.moveParams.bAllowReplace == false then
      return false
    end
    for _, targetItem in ipairs(self.targetItems) do
      if not ItemOperaTool.VerifyItemForTargetSlot(targetItem, self.originLoc.ItemSlot, bShowTip) then
        return false
      end
      local targetItemLoc = self.targetLoc.ItemSlot:GetItemLocation(targetItem)
      if not self.targetLoc:CheckSwapValid(targetItemLoc) then
        self:_ShowTip(allItemMoveTip.PositonNotValid, bShowTip)
        return false
      end
    end
  end
  if not self:_CheckHasEnoughSpace(bShowTip) then
    self.clientMoveResult = ItemMoveCmd.EClientMoveResult.NotEnoughSpace
    return false
  end
  return true
end

local tempLoc = ItemLocation:NewIns()

function ItemMoveCmd:_CheckHasEnoughSpace(bShowTip)
  local srcSlot = self.originLoc.ItemSlot
  local tarSlot = self.targetLoc.ItemSlot
  if self.targetLoc:IsAnywhere() and ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(self.item, tarSlot) then
    local result = ItemOperaTool.TryPlaceContainerItem(self.item, tarSlot)
    if not result then
      local failTip = string.format(allItemMoveTip.NoEnoughSpace, tarSlot:GetSlotName())
      self:_ShowTip(failTip, bShowTip)
    end
    return result
  end
  local cacheLocations = {}
  cacheLocations[self.item] = srcSlot:GetItemLocation(self.item)
  srcSlot:ClearItemPosCache(self.item)
  for _, targetItem in ipairs(self.targetItems) do
    cacheLocations[targetItem] = tarSlot:GetItemLocation(targetItem)
    tarSlot:ClearItemPosCache(targetItem)
  end
  local bValid = true
  local failTip
  local bAllowAutoSort = not self.targetLoc.ItemSlot:IsDepositorySlot() and self.targetLoc:IsAnywhere()
  if tarSlot.SlotType == ESlotType.NearbyPickups then
    bValid = true
  else
    if self.targetLoc:IsAnywhere() then
      bValid = tarSlot:TryFindLocationForItem(self.item) ~= nil
    else
      bValid = ItemMoveCmd.bIgnoreTargetItems or not self.targetLoc:CheckLocationUsed()
    end
    if not bValid and bAllowAutoSort then
      bValid = ItemOperaTool.TryPlaceItems({
        self.item
      }, tarSlot)
    end
    if not bValid and self.targetLoc:IsAnywhere() then
      local allItems = tarSlot:GetItems()
      for _, item in ipairs(allItems) do
        if ItemBaseTool.CheckItemCanCombine(self.item, item) then
          bValid = true
          break
        end
      end
    end
    if not bValid and failTip == nil then
      failTip = string.format(allItemMoveTip.NoEnoughSpace, tarSlot:GetSlotName())
    end
  end
  if bValid and #self.targetItems == 1 then
    tarSlot:SetItemPosFromLoc(self.item, self.targetLoc)
    if srcSlot.SlotType == ESlotType.NearbyPickups then
      bValid = true
    else
      local singleItem = self.targetItems[1]
      bValid = srcSlot:TryFindLocationForItem(singleItem) ~= nil
      if not bValid and bAllowAutoSort then
        bValid = ItemOperaTool.TryPlaceItems({singleItem}, srcSlot)
      end
    end
    tarSlot:ClearItemPosCache(self.item)
  end
  if not bValid and failTip == nil then
    failTip = allItemMoveTip.NoEnoughSpaceForItemPutBack
  end
  srcSlot:SetItemPosFromLoc(self.item, cacheLocations[self.item])
  for _, targetItem in ipairs(self.targetItems) do
    tarSlot:SetItemPosFromLoc(targetItem, cacheLocations[targetItem])
  end
  if not bValid then
    self:_ShowTip(failTip, bShowTip)
  end
  return bValid
end

local function fIsWarehouseForbindden(item)
  return ItemHelperTool.IsExposureItem(item.id)
end

function ItemMoveCmd:_CheckIsValidInWarehouse(bShowTip)
  local sourceSlot = self.originLoc and self.originLoc.ItemSlot
  local targetSlot = self.targetLoc and self.targetLoc.ItemSlot
  if not sourceSlot or not targetSlot then
    loginfo("ItemMoveCmd:_CheckIsValidInWarehouse: sourceSlot or targetSlot is nil")
    return false
  end
  local sourceSlotGroup = sourceSlot and sourceSlot:GetSlotGroup()
  local targetSlotGroup = targetSlot and targetSlot:GetSlotGroup()
  local sourceSlotType = sourceSlot and sourceSlot.SlotType
  local targetSlotType = targetSlot and targetSlot.SlotType
  local bSourceForbidInMatch = ItemMoveCmd.MatchForbidSlots[sourceSlotType]
  local bTargetForbidInMatch = ItemMoveCmd.MatchForbidSlots[targetSlotType]
  local bInternal = sourceSlotType == targetSlotType
  local bValidInMatch = bInternal or not bSourceForbidInMatch and not bTargetForbidInMatch
  local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
  if bReady and not bValidInMatch then
    if readyState == 1 then
      self:_ShowTip(allItemMoveTip.InMatching, bShowTip)
    elseif readyState == 2 then
      self:_ShowTip(allItemMoveTip.InReadying, bShowTip)
    end
    return false
  end
  if (sourceSlotGroup == ESlotGroup.Player or targetSlotGroup == ESlotGroup.Player) and Server.ArmedForceServer:CheckIsRentalStatus() and (Server.ArmedForceServer:IsRentalReferenceSlot(sourceSlotType) or Server.ArmedForceServer:IsRentalReferenceSlot(targetSlotType)) then
    self:_ShowTip(allItemMoveTip.RentalStateMoveNotAllowd, bShowTip)
    return false
  end
  if ItemOperaTool.CheckRunWarehouseLogic() and (targetSlotType == ESlotType.KeyChainContainer or targetSlotType == ESlotType.SafeBoxContainer) then
    local slot = Server.InventoryServer:GetSlot(math.floor(targetSlotType / 1000), self.targetLoc.ItemSlot:GetSlotGroup())
    if slot then
      local equipItem = slot:GetEquipItem()
      if equipItem then
        local equipmentFeature = equipItem:GetFeature(EFeatureType.Equipment)
        if equipmentFeature and equipmentFeature:PermissionNotExpired() then
          self:_ShowTip(Module.Inventory.Config.Loc.ExpiredTips, bShowTip)
          return false
        end
      end
    end
  end
  local itemSlotSubIndex = self.targetLoc and self.targetLoc.SubIndex
  local isInKeySlotView = self.targetLoc and self.targetLoc.ItemSlot.SlotType == ESlotType.KeyChainContainer
  if itemSlotSubIndex and isInKeySlotView and not ItemOperaTool.CheckKeyMatchIndex(self.item, itemSlotSubIndex) then
    self:_ShowTip(Module.Inventory.Config.Loc.KeyIndexNotMatch, bShowTip)
  end
  if self:_CheckItemHaveTeammateBindCondition(bShowTip) then
    return false
  end
  local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
  local fromSlotType = self.originLoc.ItemSlot.SlotType
  if not (equipmentFeature and (equipmentFeature:IsKeyChain() or equipmentFeature:IsSafeBox())) or #self.targetItems > 0 then
  elseif fromSlotType == ESlotType.KeyChain or fromSlotType == ESlotType.SafeBox then
    local tip = string.format(allItemMoveTip.UnequipItemNotAllowed, self.item.name)
    self:_ShowTip(tip, bShowTip)
    return false
  end
  return true
end

function ItemMoveCmd:_CheckIsValidInLooting(bShowTip)
  if not self.item:TryGetRootGunItem() then
    local inSlot = self.item.InSlot
    local slotType = inSlot.SlotType
    if slotType == ESlotType.KeyChain then
      self:_ShowTip(allItemMoveTip.DiscardKeyChainNotAllowed)
      return false
    elseif slotType == ESlotType.SafeBox then
      self:_ShowTip(allItemMoveTip.DiscardSafeboxNotAllowed)
      return false
    end
  end
  if self.originLoc and self.originLoc.ItemSlot and self.originLoc.ItemSlot:IsSOLMeleeWeaponSlot() then
    return false
  end
  if self.targetLoc and self.targetLoc.ItemSlot and self.targetLoc.ItemSlot:IsSOLMeleeWeaponSlot() then
    return false
  end
  if self:_CheckItemBeingUsed(self.item, false) then
    if Facade.GameFlowManager:GetPlayerUin() ~= self.item:GetItemUsingPlayerUin() then
      self:_ShowTip(allItemMoveTip.ItemBeingUsedByOtherPlayer, bShowTip)
    else
      self:_ShowTip(allItemMoveTip.ItemBeingUsed, bShowTip)
    end
    return false
  end
  if self.item:NeedSearchByLocalPlayer() then
    self:_ShowTip(allItemMoveTip.ItemNotSearch, bShowTip)
    return false
  end
  if #self.targetItems > 0 then
    for _, targetItem in ipairs(self.targetItems) do
      if self:_CheckItemBeingUsed(targetItem, false) then
        self:_ShowTip(allItemMoveTip.ItemBeingUsed, bShowTip)
        return false
      end
      if self:_CheckItemNeedSearch(targetItem) then
        self:_ShowTip(allItemMoveTip.ItemNotSearch, bShowTip)
        return false
      end
    end
  end
  local srcSlot = self.originLoc.ItemSlot
  local tarSlot = self.targetLoc.ItemSlot
  if srcSlot and tarSlot and not srcSlot:IsEquipableSlot() and tarSlot:GetEquipItem() and tarSlot:GetContainerSlot() then
    local targetSlotGroup = tarSlot:GetSlotGroup()
    local targetEquipItem = tarSlot:GetEquipItem()
    local targetContainerSlot = tarSlot:GetContainerSlot()
    local items = table.append({}, targetContainerSlot:GetItems())
    if srcSlot == targetContainerSlot then
      table.insert(items, targetEquipItem)
      for index, item in ipairs(items) do
        if item == self.item then
          table.remove(items, index)
          break
        end
      end
    end
    local tempSlot = Server.InventoryServer:GetSlot(ESlotType.TempContainer, targetSlotGroup)
    tempSlot:ResetSlot()
    tempSlot:InitSlot(targetContainerSlot.SlotType, targetSlotGroup, self.item.id)
    local slots = {}
    table.insert(slots, tempSlot)
    for _, SlotType in ipairs(Module.Inventory.Config.ReplaceContainerShellCheckSlots) do
      if SlotType ~= targetContainerSlot.SlotType then
        table.insert(slots, Server.InventoryServer:GetSlot(SlotType, targetSlotGroup))
      end
    end
    local bValid = false
    for _, slot in ipairs(slots) do
      local typeFitItems = {}
      local typeUnfitItems = {}
      for _, item in ipairs(items) do
        if ItemOperaTool.VerifyItemForTargetSlot(item, slot, false) then
          table.insert(typeFitItems, item)
        else
          table.insert(typeUnfitItems, item)
        end
      end
      local _, _, unfitItems = ItemOperaTool.TryPlaceItems(typeFitItems, slot)
      table.append(unfitItems, typeUnfitItems)
      if #unfitItems == 0 then
        bValid = true
        break
      else
        items = unfitItems
      end
    end
    if not bValid then
      self:_ShowTip(allItemMoveTip.NoEnoughSpaceForReplace, bShowTip)
    end
    if not bValid then
      return false
    end
  end
  return true
end

function ItemMoveCmd:_CheckItemNeedSearch(item)
  return item:NeedSearchByLocalPlayer()
end

function ItemMoveCmd:_CheckItemBeingUsed(item, bIncludeInside)
  local bItemBeingUsed = item:CheckItemBeingUsed()
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if bItemBeingUsed then
    return true
  elseif bIncludeInside and equipmentFeature and equipmentFeature:IsContainerItem() and item:IsEquipped() then
    local refSlot = item.InSlot
    local containerSlot = Server.InventoryServer:GetRefContainerSlot(refSlot)
    local allItemsInside = containerSlot:GetItems()
    for _, itemInside in ipairs(allItemsInside) do
      local checkItemBeingUsedState2 = itemInside:CheckItemBeingUsed()
      if checkItemBeingUsedState2 then
        return true
      end
    end
  end
  return false
end

function ItemMoveCmd:_ShowTip(tip, bShowTip)
  if bShowTip then
    LuaGlobalEvents.evtServerShowTip:Invoke(tip)
  end
end

function ItemMoveCmd:CheckLocalMove()
  local group = self:GetSourceSlot():GetSlotGroup()
  return group == ESlotGroup.Preset or group == ESlotGroup.OutFit
end

function ItemMoveCmd:TryMove(bShowTip)
  if not self:CheckIsValid(bShowTip) or not self:CheckShouldMove() then
    self:SendLootBebavior()
    return false
  end
  self:PlayMoveAudio()
  self.clientMoveResult = ItemMoveCmd.EClientMoveResult.Success
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if self:CheckLocalMove() then
      return self:ProcessLocally(false)
    end
    if self.originLoc.ItemSlot:IsExtendSlot() or self.targetLoc.ItemSlot:IsExtendSlot() then
      return Server.InventoryServer:ProcessExtItemMoveCmd(self)
    else
      return Server.InventoryServer:ProcessItemMoveCmd(self)
    end
  else
    return Server.LootingServer:ProcessItemMoveCmd(self)
  end
end

function ItemMoveCmd:PlayMoveAudio()
  local sourceItemSlot = self.originLoc and self.originLoc.ItemSlot
  local targetItemSlot = self.targetLoc and self.targetLoc.ItemSlot
  if self.item and sourceItemSlot and targetItemSlot then
    if sourceItemSlot.SlotType == ESlotType.NearbyPickups then
      if targetItemSlot.SlotType == ESlotType.NearbyPickups then
        LootingAudioLogic.PlayDropAudio(self.item.id)
      end
      return
    end
    if sourceItemSlot:IsEquipableSlot() and targetItemSlot.SlotType == ESlotType.NearbyPickups and LootingAudioLogic.HasDiscardFromEquipSlot3PAudio(self.item.id) then
      return
    end
    if sourceItemSlot:IsEquipableSlot() and sourceItemSlot:GetSlotGroup() == ESlotGroup.Nearby and targetItemSlot:IsEquipableSlot() and targetItemSlot:GetSlotGroup() == ESlotGroup.Player and LootingAudioLogic.HasInGameEquip3PAudio(self.item.id) then
      return
    end
    if targetItemSlot.SlotType == ESlotType.NearbyPickups then
      if sourceItemSlot:IsEquipableSlot() then
        LootingAudioLogic.PlayDiscardFromEquipSlotAudio(self.item.id)
      else
        LootingAudioLogic.PlayDiscardFromGridAudio(self.item.id)
      end
      return
    end
    local mainSlot
    local bMainSlotIsSource = false
    if sourceItemSlot:GetSlotGroup() == ESlotGroup.DeadBody and targetItemSlot:GetSlotGroup() == ESlotGroup.Player then
      mainSlot = targetItemSlot
      bMainSlotIsSource = false
    elseif targetItemSlot:GetSlotGroup() == ESlotGroup.DeadBody and sourceItemSlot:GetSlotGroup() == ESlotGroup.Player then
      mainSlot = sourceItemSlot
      bMainSlotIsSource = true
    end
    if mainSlot and mainSlot:IsEquipableSlot() then
      if bMainSlotIsSource then
        LootingAudioLogic.PlayUnEquipAudio(self.item.id)
      else
        LootingAudioLogic.PlayEquipAudio(self.item.id)
      end
    elseif targetItemSlot:IsEquipableSlot() and targetItemSlot:GetSlotGroup() ~= ESlotGroup.DeadBody then
      LootingAudioLogic.PlayEquipAudio(self.item.id)
    elseif sourceItemSlot:IsEquipableSlot() and sourceItemSlot:GetSlotGroup() ~= ESlotGroup.DeadBody then
      LootingAudioLogic.PlayUnEquipAudio(self.item.id)
    elseif targetItemSlot.SlotType ~= ESlotType.SafeBoxContainer then
      if LootingAudioLogic.ConsumeIgnoreNextDropAudio() then
        return
      end
      LootingAudioLogic.PlayDropAudio(self.item.id)
    else
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveSafetyBox)
    end
  end
end

function ItemMoveCmd:SendLootBebavior()
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return
  end
  if not self.lootBehavior then
    self:GenerateLootBehavior()
  end
  if ItemMoveCmd.bDumpLootBehavior then
    logtable(self.lootBehavior)
  end
  LogAnalysisTool.AddTglog(self.lootBehavior)
end

function ItemMoveCmd:GenerateLootBehavior(serverMoveResult)
  local lootBehavior = pb.PlayerLootBehavior:New()
  lootBehavior.RoomID = Server.MatchServer:GetDsRoomId()
  lootBehavior.ItemID = self.item.id
  lootBehavior.ItemQuality = self.item.quality
  lootBehavior.ItemMoveWay = self.moveOperation
  if serverMoveResult then
    self.clientMoveResult = serverMoveResult
  end
  if self.clientMoveResult == ItemMoveCmd.EClientMoveResult.Success then
    lootBehavior.Result = 0
    lootBehavior.FailReason = 0
  else
    lootBehavior.Result = 1
    lootBehavior.FailReason = self.clientMoveResult
  end
  lootBehavior.SourceSlotID = self.originLoc.ItemSlot.SlotType
  lootBehavior.TargetSlotID = self.targetLoc.ItemSlot.SlotType
  lootBehavior.IsReplaced = 0 < #self.targetItems and 1 or 0
  local bagContainerSlot = Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer)
  local safeBoxContainerSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer)
  lootBehavior.PlayerCapacity = bagContainerSlot:GetUsedCapacity() + safeBoxContainerSlot:GetUsedCapacity()
  lootBehavior.PlayerTotalCapacity = bagContainerSlot:GetTotalCapacity() + safeBoxContainerSlot:GetTotalCapacity()
  local keyChainContainerSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  lootBehavior.KeyChainCapacity = keyChainContainerSlot:GetUsedCapacity()
  lootBehavior.KeyChainTotalCapacity = keyChainContainerSlot:GetTotalCapacity()
  self.lootBehavior = lootBehavior
  if ItemMoveCmd.LastMoveOperation ~= ItemMoveCmd.EFromOperation.ItemViewDoubleClick then
    ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.None
  else
    Timer.DelayCall(0.2, function()
      ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.None
    end)
  end
end

function ItemMoveCmd:GetAllowContainerReplaceFailBackup()
  return self.moveOperation == ItemMoveCmd.EFromOperation.ItemViewDoubleClick or self.moveOperation == ItemMoveCmd.EFromOperation.ShortKey
end

function ItemMoveCmd:IsDropItemsFromContainer()
  return self.moveParams and self.moveParams.bDropItemsFromContainer or false
end

function ItemMoveCmd:IsForceReplaceShell()
  return self.moveParams and self.moveParams.bForceReplaceShell or false
end

function ItemMoveCmd:IsAllowRelocate()
  return self.moveParams and self.moveParams.bAllowRelocate or false
end

function ItemMoveCmd:CheckPrebehaveAvailable(bPrebehave)
  if not ItemMoveCmd.ENABLE_PREBEHAVE then
    return false
  end
  if self.moveOperation == ItemMoveCmd.EFromOperation.ClearBag then
    return false
  end
  if bPrebehave and not ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() then
    return false
  end
  if self.originLoc.ItemSlot:IsEquipContainerSlot() or self.targetLoc.ItemSlot:IsEquipContainerSlot() then
    return false
  end
  if ItemOperaTool.CheckRunWarehouseLogic() and Server.GuideServer:IsGuideItemDisableOp(self.item.id) then
    return false
  end
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bPrebehave then
    if #self.targetItems == 1 then
      local item = self.targetItems[1]
      if ItemBaseTool.CheckItemCanCombine(self.item, item) then
        return false
      end
    end
    if self.moveNum < self.item.num then
      return false
    end
    if bRunWarehouseLogic and #self.targetItems > 0 then
      if #self.targetItems == 1 then
        local item = self.targetItems[1]
        if item.length ~= self.item.length or item.width ~= self.item.width then
          return false
        end
      else
        return false
      end
    end
    if not bRunWarehouseLogic and (self.originLoc.ItemSlot.SlotType == ESlotType.NearbyPickups or self.targetLoc.ItemSlot.SlotType == ESlotType.NearbyPickups) then
      return false
    end
  end
  if self.targetLoc:IsAnywhere() then
    if bPrebehave and (not self.moveParams or not self.moveParams.bAutoMerge) then
      local exactLoc = ItemOperaTool.FindExactLocation(self.item, self.moveNum, self.targetLoc.ItemSlot)
      self.targetLoc = exactLoc or self.targetLoc
      return exactLoc ~= nil
    end
    return false
  end
  return true
end

function ItemMoveCmd:ProcessLocally(bPrebehave)
  if not self:CheckPrebehaveAvailable(bPrebehave) then
    return false
  end
  log(string.format("ProcessLocally bPrebehave=%s, item=%s", bPrebehave and "TRUE" or "FALSE", self.item.name))
  local moveCmd = self
  local bRunwarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  local bForceRevert = false
  local sourceSlot = moveCmd.originLoc.ItemSlot
  local targetSlot = moveCmd.targetLoc.ItemSlot
  self.itemSourceLocationsForRevert = {}
  self.itemSourceLocationsForRevert[moveCmd.item] = moveCmd.originLoc
  self.itemTargetLocationsForRevert = {}
  self.itemTargetLocationsForRevert[moveCmd.item] = moveCmd.targetLoc
  if not bPrebehave and #moveCmd.targetItems == 1 then
    local targetItem = moveCmd.targetItems[1]
    if ItemBaseTool.CheckItemCanCombine(moveCmd.item, targetItem) then
      local moveNum = math.min(targetItem.maxStackCount - targetItem.num, moveCmd.item.num)
      targetItem.num = targetItem.num + moveNum
      moveCmd.item.num = moveCmd.item.num - moveNum
      if moveCmd.item.num == 0 then
        sourceSlot:RemoveItem(moveCmd.item)
      end
      if not moveCmd.bPrebehave then
        Server.InventoryServer.Events.evtLocalMoveResult:Invoke(moveCmd)
      end
      return true
    end
  end
  local offsets = {}
  local targetLoc = moveCmd.targetLoc
  for _, item in ipairs(moveCmd.targetItems) do
    local inSlot = item.InSlot
    local loc = inSlot:GetItemLocation(item)
    local offset = {
      x = loc.X - targetLoc.X,
      y = loc.Y - targetLoc.Y,
      bRotated = loc.bRotated
    }
    offsets[item.gid] = offset
    self.itemSourceLocationsForRevert[item] = loc
  end
  sourceSlot:RemoveItem(moveCmd.item)
  for _, item in ipairs(moveCmd.targetItems) do
    targetSlot:RemoveItem(item)
  end
  targetSlot:AddItem(moveCmd.item)
  local loc = ItemLocation:NewIns()
  local length, height = moveCmd.item:GetSizeInSlot(targetLoc.ItemSlot.SlotType)
  loc:Init(targetLoc.ItemSlot, targetLoc.X, targetLoc.Y, length, height, targetLoc.SubIndex)
  if targetLoc.bRotated then
    loc.Length = height
    loc.Height = length
    loc:SetRotation(targetLoc.bRotated)
  end
  if not (not loc:IsAnywhere() and loc:CheckLocationValidInSlot()) or loc:CheckLocationUsed() then
    loc = targetSlot:TryFindLocationForItem(moveCmd.item)
    if bPrebehave then
      bForceRevert = true
    end
  end
  if not loc or bForceRevert then
    self:RevertLocalProcess(bPrebehave, false, false)
    return false
  end
  Server.InventoryServer:AddItemToList(moveCmd.item, targetSlot)
  targetSlot:SetItemPosFromLoc(moveCmd.item, loc)
  if bRunwarehouseLogic then
    moveCmd.item:FreshRawPropInfoByLoc(loc)
  end
  local originLoc = moveCmd.originLoc
  for _, item in ipairs(moveCmd.targetItems) do
    local loc = ItemLocation:NewIns()
    local length, height = item:GetSizeInSlot(originLoc.ItemSlot.SlotType)
    loc:Init(originLoc.ItemSlot, originLoc.X, originLoc.Y, length, height, originLoc.SubIndex)
    local offset = offsets[item.gid]
    if offset.bRotated then
      loc.Length = height
      loc.Height = length
      loc:SetRotation(offset.bRotated)
    end
    if offset then
      loc:SetPosition(loc.X + offset.x, loc.Y + offset.y)
    end
    if not (not loc:IsAnywhere() and loc:CheckLocationValidInSlot()) or loc:CheckLocationUsed() then
      loc = sourceSlot:TryFindLocationForItem(item)
      if bPrebehave then
        bForceRevert = true
      end
    end
    if not loc or bForceRevert then
      self:RevertLocalProcess(bPrebehave, false, false)
      return false
    end
    Server.InventoryServer:AddItemToList(item, sourceSlot)
    sourceSlot:AddItem(item)
    sourceSlot:SetItemPosFromLoc(item, loc)
    if bRunwarehouseLogic then
      item:FreshRawPropInfoByLoc(loc)
    end
    self.itemTargetLocationsForRevert[item] = loc
  end
  moveCmd.bPrebehave = bPrebehave
  if moveCmd.bPrebehave then
    local allMoveItems = {
      moveCmd.item
    }
    table.append(allMoveItems, moveCmd.targetItems)
    local itemMoveInfos = {}
    for i, item in ipairs(allMoveItems) do
      if not bRunwarehouseLogic and item:GetRawCppInfo() and item:GetRawCppInfo().LastUpdateReason then
        item:GetRawCppInfo().LastUpdateReason = EItemInfoUpdatedReason.Location
      end
      local itemMoveInfo = {
        item = item,
        OldLoc = self.itemSourceLocationsForRevert[item],
        NewLoc = self.itemTargetLocationsForRevert[item],
        Reason = PropChangeType.Move,
        bNeedScrollTo = true
      }
      table.insert(itemMoveInfos, itemMoveInfo)
    end
    local itemGidsNeedScrollTo = ItemOperaTool.GetItemGidsNeedScrollTo(itemMoveInfos)
    for i, itemMoveInfo in ipairs(itemMoveInfos) do
      itemMoveInfo.bNeedScrollTo = itemMoveInfo.item and itemGidsNeedScrollTo[itemMoveInfo.item.gid] or false
      if bRunwarehouseLogic then
        Server.InventoryServer.Events.evtItemMove:Invoke(itemMoveInfo, i)
      else
        Server.LootingServer.Events.evtLootingItemMove:Invoke(itemMoveInfo)
      end
    end
  else
    Server.InventoryServer.Events.evtLocalMoveResult:Invoke(moveCmd)
  end
  ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.None
  return true
end

function ItemMoveCmd:RevertLocalProcess(bPrebehave, bRefreshView, bUseDiffRevert)
  bUseDiffRevert = setdefault(bUseDiffRevert, true)
  log(string.format("ProcessLocally REVERT bPrebehave=%s, item=%s gid=%d bReverted=%s", bPrebehave and "TRUE" or "FALSE", self.item.name, self.item.instanceId, self.bReverted and "TRUE" or "FALSE"))
  if self.bReverted then
    return
  end
  local bRunwarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if not bRunwarehouseLogic and Server.LootingServer.USE_DIFF_REVERT_PREBEHAVE and bUseDiffRevert then
    Server.LootingServer:MarkNeedReloadAllItems("RevertPrebehave")
    return
  end
  self.bReverted = true
  local allMoveItems = {
    self.item
  }
  table.append(allMoveItems, self.targetItems)
  for _, item in ipairs(allMoveItems) do
    item:RemoveSelf()
  end
  for _, item in ipairs(allMoveItems) do
    local loc = self.itemSourceLocationsForRevert[item]
    local targetSlot = loc.ItemSlot
    Server.InventoryServer:AddItemToList(item, targetSlot)
    targetSlot:AddItem(item)
    targetSlot:SetItemPosFromLoc(item, loc)
    if bRunwarehouseLogic then
      item:FreshRawPropInfoByLoc(loc)
    end
  end
  if bRefreshView then
    for i, item in ipairs(allMoveItems) do
      local itemMoveInfo = {
        item = item,
        OldLoc = self.itemTargetLocationsForRevert[item],
        NewLoc = self.itemSourceLocationsForRevert[item],
        Reason = PropChangeType.Move
      }
      if bRunwarehouseLogic then
        Server.InventoryServer.Events.evtItemMove:Invoke(itemMoveInfo, i)
      else
        Server.LootingServer.Events.evtLootingItemMove:Invoke(itemMoveInfo)
      end
    end
  end
end

function ItemMoveCmd:_ShowItemHaveTeammateBindConditionTip(bShowTip, teammateBindConditionReason)
  if teammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.SelfTeammateBind then
    self:_ShowTip(allItemMoveTip.TeammateBindingItemTip, bShowTip)
  elseif teammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.HaveTeammateBind then
    self:_ShowTip(allItemMoveTip.TeammateBindingContainerExistsTip, bShowTip)
  elseif teammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.HaveTeammateBindAdapter then
    self:_ShowTip(allItemMoveTip.TeammateBindingWeaponExistsTip, bShowTip)
  elseif teammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.TeammateBindingSlotItem then
    self:_ShowTip(allItemMoveTip.TeammateBindingSlotItemTip, bShowTip)
  end
end

function ItemMoveCmd:_CheckItemHaveTeammateBindCondition(bShowTip)
  local bItemHaveTeammateBindCondition, itemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(self.item)
  local bSlotHaveTeammateBindCondition, slotTeammateBindConditionReason = ItemOperaTool.CheckSlotHaveTeammateBindCondition(self.targetLoc.ItemSlot)
  if bItemHaveTeammateBindCondition then
    self:_ShowItemHaveTeammateBindConditionTip(bShowTip, itemTeammateBindConditionReason)
    return true
  elseif bSlotHaveTeammateBindCondition then
    self:_ShowItemHaveTeammateBindConditionTip(bShowTip, slotTeammateBindConditionReason)
    return true
  end
  if #self.targetItems > 0 then
    for _, targetItem in ipairs(self.targetItems) do
      local bTargetItemHaveTeammateBindCondition, targetItemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(targetItem)
      if bTargetItemHaveTeammateBindCondition then
        self:_ShowItemHaveTeammateBindConditionTip(bShowTip, targetItemTeammateBindConditionReason)
        return true
      end
    end
  end
  return false
end

function ItemMoveCmd:_CheckIsRentalStatus(bShowTip)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return false
  end
  local sourceSlot = self.originLoc and self.originLoc.ItemSlot
  local targetSlot = self.targetLoc and self.targetLoc.ItemSlot
  if not sourceSlot or not targetSlot then
    return false
  end
  local sourceSlotGroup = sourceSlot and sourceSlot:GetSlotGroup()
  local targetSlotGroup = targetSlot and targetSlot:GetSlotGroup()
  local sourceSlotType = sourceSlot and sourceSlot.SlotType
  local targetSlotType = targetSlot and targetSlot.SlotType
  if (sourceSlotGroup == ESlotGroup.Player or targetSlotGroup == ESlotGroup.Player) and Server.ArmedForceServer:CheckIsRentalStatus() and (Server.ArmedForceServer:IsRentalReferenceSlot(sourceSlotType) or Server.ArmedForceServer:IsRentalReferenceSlot(targetSlotType)) then
    self:_ShowTip(allItemMoveTip.RentalStateMoveNotAllowd, bShowTip)
    return true
  end
end

function ItemMoveCmd:CheckItemCanMove(bShowTip)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return self:_CheckIsValidInWarehouse(bShowTip)
  else
    return self:_CheckIsValidInLooting(bShowTip)
  end
end

return ItemMoveCmd
