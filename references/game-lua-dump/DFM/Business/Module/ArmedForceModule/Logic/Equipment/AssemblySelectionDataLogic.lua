-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.Equipment.AssemblySelectionDataLogic
-- Debug source: @AssemblySelectionDataLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/Equipment/AssemblySelectionDataLogic.lua
-- Native chunk: module_bytecode/000197_AssemblySelectionDataLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local AssemblySelectionDataLogic = {}
local ItemSortTool = require("DFM.StandaloneLua.BusinessTool.ItemSortTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
local AssemblySelectionDataStruct = require("DFM.Business.Module.ArmedForceModule.Data.AssemblySelectionDataStruct")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local SlotConfig = require("DFM.Business.DataStruct.InventoryStruct.SlotConfig")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ArmedForceExpiredLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic")
local UGunPresetTableManager = import("GunPresetTableManager")
require("DFM.Business.DataStruct.GoodsStruct.GoodsItemStruct")
local UAssembleWeaponDataLibrary = import("AssembleWeaponDataLibrary")
local ArmedForceSelectionCommonLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Selection.ArmedForceSelectionCommonLogic")
local ArmedForceField = Module.ArmedForce.Field

function AssemblySelectionDataLogic._CreateSelectionData(id, selectionDataType, data, targetSlotType)
  local assemblySelectionDataIns = AssemblySelectionDataStruct:NewIns(id, selectionDataType, data, targetSlotType)
  return assemblySelectionDataIns
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionDataList(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  local assemblySelectionDataList = {}
  Module.ArmedForce.Field:SetCurPropSlotSubType(subType)
  if slotGroupId == ESlotGroup.OutFit or Module.Range:IsRangeSlot(slotGroupId) then
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionDataList_Custom(itemSlot, subType, slotGroupId, isGun)
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionDataList_SOLChallenge(itemSlot, subType, slotGroupId, isGun)
  else
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionDataList_Player(itemSlot, subType, slotGroupId, isGun)
  end
  return assemblySelectionDataList
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionDataList_Player(itemSlot, subType, slotGroupId, isGun)
  local assemblySelectionDataList = {}
  if itemSlot:GetSelfSlotConfig():IsSOLMeleeWeaponSlot() then
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Melee(itemSlot, subType, slotGroupId, isGun)
  else
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Normal(itemSlot, subType, slotGroupId, isGun)
  end
  return assemblySelectionDataList
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionDataList_SOLChallenge(itemSlot, subType, slotGroupId, isGun)
  local assemblySelectionDataList = {}
  if itemSlot:GetSelfSlotConfig():IsSOLMeleeWeaponSlot() then
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Melee(itemSlot, subType, slotGroupId, isGun)
  else
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionData_SOLChallenge_Normal(itemSlot, subType, slotGroupId, isGun)
  end
  return assemblySelectionDataList
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionDataList_Custom(itemSlot, subType, slotGroupId, isGun)
  local assemblySelectionDataList = {}
  if itemSlot:GetSelfSlotConfig():IsSOLMeleeWeaponSlot() or itemSlot:GetSelfSlotConfig():IsMpMeleeWeaponSlot() then
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Custom_Melee(itemSlot, subType, slotGroupId, isGun)
  else
    assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Custom_Normal(itemSlot, subType, slotGroupId, isGun)
  end
  return assemblySelectionDataList
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Custom_Melee(itemSlot, subType, slotGroupId, isGun)
  local function fGetFindItems(meleeWeaponId)
    return Server.InventoryServer:GetSOLMeleeWeaponsItemsById(meleeWeaponId)
  end
  
  local fCheckItemFitCondition
  if slotGroupId == ESlotGroup.SafeHouseRange or slotGroupId == ESlotGroup.SOLChallengeRange then
    fCheckItemFitCondition = ItemMatchConditionTool.CheckItemMatchSOLCondition
  elseif slotGroupId == ESlotGroup.SafeHouseRangeMP then
    fCheckItemFitCondition = ItemMatchConditionTool.CheckItemMatchMPCondition
  end
  
  local function fCreateSelectionData(id, selectionDataType, data, slotType)
    return AssemblySelectionDataLogic._CreateSelectionData(id, AssemblySelectionDataStruct.ESelectionDataType.CItemData, data, slotType)
  end
  
  local meleeItem
  if slotGroupId == ESlotGroup.SafeHouseRange or slotGroupId == ESlotGroup.SOLChallengeRange then
    local secondarySlot = Server.InventoryServer:GetSlot(ESlotType.MeleeWeapon, slotGroupId)
    meleeItem = secondarySlot:GetEquipItem()
  elseif slotGroupId == ESlotGroup.SafeHouseRangeMP then
    local secondarySlot = Server.InventoryServer:GetSlot(ESlotType.MP_MeleeWeapon, slotGroupId)
    meleeItem = secondarySlot:GetEquipItem()
  end
  
  local function fSortSelectionData(Lhs, Rhs)
    if meleeItem then
      local bLhsInUsed = meleeItem.id == Lhs.itemId
      local bRhsInUsed = meleeItem.id == Rhs.itemId
      if bLhsInUsed ~= bRhsInUsed then
        if bLhsInUsed then
          return true
        else
          return false
        end
      end
    end
    local bLhsUnLock = Server.CollectionServer:IsOwnedMeleeSkin(Lhs.itemId)
    local bRhsUnLock = Server.CollectionServer:IsOwnedMeleeSkin(Rhs.itemId)
    if bLhsUnLock ~= bRhsUnLock then
      if bLhsUnLock then
        return true
      else
        return false
      end
    end
    return Lhs.itemId < Rhs.itemId
  end
  
  local selectionDataList = ArmedForceSelectionCommonLogic.CommonGenMeleeMergeDataListV2(itemSlot, subType, slotGroupId, isGun, fGetFindItems, fCheckItemFitCondition, fCreateSelectionData, fSortSelectionData)
  return selectionDataList
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Melee(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  
  local function fGetFindItems(meleeWeaponId)
    return Server.InventoryServer:GetSOLMeleeWeaponsItemsById(meleeWeaponId)
  end
  
  local fCheckItemFitCondition = ItemMatchConditionTool.CheckItemMatchSOLCondition
  
  local function fCreateSelectionData(id, selectionDataType, data, slotType)
    return AssemblySelectionDataLogic._CreateSelectionData(id, selectionDataType, data, slotType)
  end
  
  local fSortSelectionData = AssemblySelectionDataLogic.SortSelectionMeleeItem
  local selectionDataList = ArmedForceSelectionCommonLogic.CommonGenMeleeMergeDataListV2(itemSlot, subType, slotGroupId, isGun, fGetFindItems, fCheckItemFitCondition, fCreateSelectionData, fSortSelectionData)
  if selectionDataList[1] then
    local first = selectionDataList[1]
    local firstCopy = AssemblySelectionDataLogic._CreateSelectionData(first.itemId, first.type, first.inventoryItem, first.targetSlotType)
    firstCopy.isRandom = true
    table.insert(selectionDataList, 1, firstCopy)
  end
  return selectionDataList
end

function AssemblySelectionDataLogic.SortSelectionMeleeItem(Lhs, Rhs)
  local secondarySlot = Server.InventoryServer:GetSlot(ESlotType.MeleeWeapon, Server.ArmedForceServer:GetCurSlotGroupId())
  local meleeItem = secondarySlot:GetEquipItem()
  local bLhsInUsed = meleeItem.id == Lhs.itemId
  local bRhsInUsed = meleeItem.id == Rhs.itemId
  if bLhsInUsed ~= bRhsInUsed then
    if bLhsInUsed then
      return true
    else
      return false
    end
  end
  local bLhsUnLock = Server.CollectionServer:IsOwnedMeleeSkin(Lhs.itemId)
  local bRhsUnLock = Server.CollectionServer:IsOwnedMeleeSkin(Rhs.itemId)
  if bLhsUnLock ~= bRhsUnLock then
    if bLhsUnLock then
      return true
    else
      return false
    end
  end
  return Lhs.itemId < Rhs.itemId
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Bullet(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  local bIsOutfit = slotGroupId == ESlotGroup.OutFit
  local selectionDataList = {}
  local mapId2Item = {}
  local bIsStack = Module.ArmedForce.Field:GetCurOperationType() == Module.ArmedForce.Config.ESelectionOperationType.Batch
  local weaponAmmoType
  if itemSlot.SlotType == ESlotType.BulletLeft then
    local leftWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, slotGroupId)
    local leftWeaponItem = leftWeaponSlot:GetEquipItem()
    if leftWeaponItem then
      weaponAmmoType = WeaponHelperTool.GetWeaponAttributeConfig(leftWeaponItem.id).AmmoType
    end
  elseif itemSlot.SlotType == ESlotType.BulletRight then
    local rightWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight, slotGroupId)
    local rightWeaponItem = rightWeaponSlot:GetEquipItem()
    if rightWeaponItem then
      weaponAmmoType = WeaponHelperTool.GetWeaponAttributeConfig(rightWeaponItem.id).AmmoType
    end
  end
  local matchIds = {}
  local typeInfo = Module.ArmedForce.Config.SlotType2Type[itemSlot.SlotType]
  if typeInfo then
    matchIds = Server.AuctionServer:GetSaleIdListFromType(typeInfo.mainType, typeInfo.subType)
  end
  if not table.isempty(matchIds) then
    Server.AuctionServer:DoBatchFetchSaleList(matchIds)
  end
  for _, id in ipairs(matchIds) do
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
    if goods and ItemMatchConditionTool.CheckItemMatchSOLCondition(goods:GetItem(), itemSlot, subType) then
      local selectionData = AssemblySelectionDataLogic._CreateSelectionData(id, AssemblySelectionDataStruct.ESelectionDataType.GItemData, goods, itemSlot.SlotType)
      table.insert(selectionDataList, selectionData)
    end
  end
  table.sort(selectionDataList, ItemSortTool.SortAssemblySelectionDatas)
  AssemblySelectionDataLogic._SetMergeDataSplitTag(selectionDataList, Module.ArmedForce.Config.SelectionDataTag.Goods)
  return selectionDataList
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionData_SOLChallenge_Normal(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  local selectionDataList = {}
  for _, item in Server.InventoryServer:GetItemsIterator(slotGroupId) do
    if ItemMatchConditionTool.CheckItemMatchSOLCondition(item, itemSlot, subType, true) then
      local selectionData = AssemblySelectionDataLogic._CreateSelectionData(item.id, AssemblySelectionDataStruct.ESelectionDataType.IItemData, item, itemSlot.SlotType)
      table.insert(selectionDataList, selectionData)
    end
  end
  local matchIds = {}
  if isGun then
    if itemSlot.SlotType == ESlotType.Pistrol then
      local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
      table.walk(typeShopItems, function(v, k)
        local subType2 = ItemHelperTool.GetSubTypeById(v.item.id)
        if subType2 == ItemConfig.EWeaponItemType.Pistol or subType2 == ItemConfig.EWeaponItemType.Shotgun then
          table.insert(matchIds, v.item.id)
        end
      end)
    else
      local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
      table.walk(typeShopItems, function(v, k)
        local subType2 = ItemHelperTool.GetSubTypeById(v.item.id)
        if subType2 ~= ItemConfig.EWeaponItemType.Pistol then
          table.insert(matchIds, v.item.id)
        end
      end)
    end
  else
    local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
    table.walk(typeShopItems, function(v, k)
      table.insert(matchIds, v.item.id)
    end)
  end
  for _, id in ipairs(matchIds) do
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
    if goods and ItemMatchConditionTool.CheckItemMatchSOLCondition(goods:GetItem(), itemSlot, subType, true) then
      local selectionData = AssemblySelectionDataLogic._CreateSelectionData(id, AssemblySelectionDataStruct.ESelectionDataType.GItemData, goods, itemSlot.SlotType)
      table.insert(selectionDataList, selectionData)
    end
  end
  if isGun then
    table.sort(selectionDataList, ItemSortTool.SortAssemblySelectionGunDatas)
    local equipItem = Server.InventoryServer:GetSlot(itemSlot.SlotType, slotGroupId):GetEquipItem()
    if equipItem then
      do
        local selectMergeData = table.find(selectionDataList, function(v, _)
          local item = v:GetRepresentativeItem()
          return equipItem.gid == item.gid and equipItem.id == item.id
        end)
        if selectMergeData and table.first(selectionDataList) ~= selectMergeData then
          table.removebyvalue(selectionDataList, selectMergeData)
          table.insert(selectionDataList, 1, selectMergeData)
        end
      end
    end
  else
    table.sort(selectionDataList, ItemSortTool.SortAssemblySelectionDatas)
  end
  AssemblySelectionDataLogic._SetMergeDataSplitTag(selectionDataList, Module.ArmedForce.Config.SelectionDataTag.Goods)
  return selectionDataList
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Normal(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  local selectionDataList = {}
  for _, item in Server.InventoryServer:GetItemsIterator(slotGroupId) do
    if ItemMatchConditionTool.CheckItemMatchSOLCondition(item, itemSlot, subType, true) then
      local bWeaponExpired, bCauseByPart = ArmedForceExpiredLogic.CheckExpired(item)
      if isGun and bWeaponExpired and not bCauseByPart and not item:IsEquipped() then
        logwarning(string.format("[AssemblySelectionDataLogic] GenTotalAssemblySelectionData_Normal 过滤过期且未装备武器 name=%s, id=%s", item.name, item.id))
      else
        local selectionData = AssemblySelectionDataLogic._CreateSelectionData(item.id, AssemblySelectionDataStruct.ESelectionDataType.IItemData, item, itemSlot.SlotType)
        table.insert(selectionDataList, selectionData)
      end
    end
  end
  local matchIds = {}
  local bAuctionFailover = Server.ComparePriceServer:GetIsInAuctionFailover()
  if bAuctionFailover then
    if isGun then
      if itemSlot.SlotType == ESlotType.Pistrol then
        local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
        local slotConfig = SlotConfig.GetSlotConfigByType(itemSlot.SlotType)
        table.walk(typeShopItems, function(v, k)
          local subType2 = ItemHelperTool.GetSubTypeById(v.item.id)
          if subType2 == ItemConfig.EWeaponItemType.Pistol or subType2 == ItemConfig.EWeaponItemType.Shotgun then
            local itemMainType = ItemHelperTool.GetMainTypeById(v.item.id)
            if itemMainType == EItemType.Receiver then
              if slotConfig:CheckItemFit(v.item.id) then
                table.insert(matchIds, v.item.id)
              end
            else
              local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(v.item.id)
              if PresetRow and slotConfig:CheckItemFit(PresetRow.RecId) then
                table.insert(matchIds, v.item.id)
              end
            end
          end
        end)
      else
        local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
        table.walk(typeShopItems, function(v, k)
          local subType2 = ItemHelperTool.GetSubTypeById(v.item.id)
          if subType2 ~= ItemConfig.EWeaponItemType.Pistol then
            table.insert(matchIds, v.item.id)
          end
        end)
      end
    else
      local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
      table.walk(typeShopItems, function(v, k)
        table.insert(matchIds, v.item.id)
      end)
    end
  else
    if isGun then
      if itemSlot.SlotType == ESlotType.Pistrol then
        local saleIdList = Server.AuctionServer:GetSaleIdListFromType(EItemType.Weapon, ItemConfig.EWeaponItemType.Pistol)
        table.append(saleIdList, Server.AuctionServer:GetSaleIdListFromType(EItemType.Weapon, ItemConfig.EWeaponItemType.Shotgun))
        local slotConfig = SlotConfig.GetSlotConfigByType(itemSlot.SlotType)
        for _, id in ipairs(saleIdList) do
          local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(id)
          if PresetRow and slotConfig:CheckItemFit(PresetRow.RecId) then
            table.insert(matchIds, id)
          end
        end
      else
        local allWeaponIds = Server.AuctionServer:GetSaleIdListFromType(EItemType.Weapon)
        for i, id in ipairs(allWeaponIds) do
          local subType2 = ItemHelperTool.GetSubTypeById(id)
          if subType2 ~= ItemConfig.EWeaponItemType.Pistol then
            table.insert(matchIds, id)
          end
        end
      end
    else
      local typeInfo = Module.ArmedForce.Config.SlotType2Type[itemSlot.SlotType]
      matchIds = Server.AuctionServer:GetSaleIdListFromType(typeInfo.mainType, typeInfo.subType)
    end
    if not table.isempty(matchIds) and subType == 0 then
      local limits
      if isGun then
        limits = {}
        for i = 1, #matchIds do
          limits[i] = 3
        end
        Server.AuctionServer:DoBatchFetchSaleList(matchIds, nil, limits)
      else
        Server.AuctionServer:DoBatchFetchSaleList(matchIds)
      end
    end
  end
  if isGun then
    local receiverIds = {}
    for _, id in pairs(matchIds) do
      local mainType = ItemHelperTool.GetMainTypeById(id)
      if mainType == EItemType.Receiver then
        table.insert(receiverIds, id)
      elseif mainType == EItemType.Weapon then
        local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(id)
        if PresetRow then
          local recId = PresetRow.RecId
          table.insert(receiverIds, recId)
        end
      end
    end
    matchIds = receiverIds
  end
  for _, id in ipairs(matchIds) do
    local testItemMainType = ItemHelperTool.GetMainTypeById(id)
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
    if goods and ItemMatchConditionTool.CheckItemMatchSOLCondition(goods:GetItem(), itemSlot, subType, true) then
      local selectionData = AssemblySelectionDataLogic._CreateSelectionData(id, AssemblySelectionDataStruct.ESelectionDataType.GItemData, goods, itemSlot.SlotType)
      table.insert(selectionDataList, selectionData)
    end
  end
  local blackSiteIds = Module.BlackSite:GetBlackSiteOnlyProductIDList()
  for _, id in ipairs(blackSiteIds) do
    local bCanProduce = false
    local itemMainType = ItemHelperTool.GetMainTypeById(id)
    local itemSubType = ItemHelperTool.GetSubTypeById(id)
    if isGun then
      if itemMainType == EItemType.Receiver then
        local bBothPistrol = itemSlot.SlotType == ESlotType.Pistrol and itemSubType == ItemConfig.EWeaponItemType.Pistol
        local bBothWeapon = itemSlot.SlotType ~= ESlotType.Pistrol and itemSubType ~= ItemConfig.EWeaponItemType.Pistol
        bCanProduce = bBothPistrol or bBothWeapon
      end
    elseif itemMainType == EItemType.Equipment then
      local bBothHelmet = itemSlot.SlotType == ESlotType.Helmet and itemSubType == EEquipmentType.Helmet
      local bBothBreastPlate = itemSlot.SlotType == ESlotType.BreastPlate and itemSubType == EEquipmentType.BreastPlate
      local bBothChestHanging = itemSlot.SlotType == ESlotType.ChestHanging and itemSubType == EEquipmentType.ChestHanging
      local bBothBag = itemSlot.SlotType == ESlotType.Bag and itemSubType == EEquipmentType.Bag
      bCanProduce = bBothHelmet or bBothBreastPlate or bBothChestHanging or bBothBag
    end
    if bCanProduce then
      local product = AssemblySelectionDataLogic.CreateItemByProductId(id)
      if product then
        local selectionData = AssemblySelectionDataLogic._CreateSelectionData(id, AssemblySelectionDataStruct.ESelectionDataType.BlackSiteData, product, itemSlot.SlotType)
        table.insert(selectionDataList, selectionData)
      end
    end
  end
  if isGun then
    table.sort(selectionDataList, ItemSortTool.SortAssemblySelectionGunDatas)
    local equipItem = Server.InventoryServer:GetSlot(itemSlot.SlotType, slotGroupId):GetEquipItem()
    if equipItem then
      do
        local selectMergeData = table.find(selectionDataList, function(v, _)
          local item = v:GetRepresentativeItem()
          return equipItem.gid == item.gid and equipItem.id == item.id
        end)
        if selectMergeData and table.first(selectionDataList) ~= selectMergeData then
          table.removebyvalue(selectionDataList, selectMergeData)
          table.insert(selectionDataList, 1, selectMergeData)
        end
      end
    end
  else
    table.sort(selectionDataList, ItemSortTool.SortAssemblySelectionDatas)
  end
  AssemblySelectionDataLogic._SetMergeDataSplitTag(selectionDataList, Module.ArmedForce.Config.SelectionDataTag.BlackSite)
  return selectionDataList
end

function AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Custom_Normal(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  local curPresetItem = Server.InventoryServer:GetSlot(itemSlot.SlotType, slotGroupId):GetEquipItem()
  local selectionDataList = {}
  local bSample = false
  if slotGroupId == ESlotGroup.OutFit and isGun and curPresetItem and ItemMatchConditionTool.CheckItemMatchSOLCondition(curPresetItem, itemSlot, subType, true) then
    local selectionData = AssemblySelectionDataLogic._CreateSelectionData(curPresetItem.id, AssemblySelectionDataStruct.ESelectionDataType.CItemData, curPresetItem, itemSlot.SlotType)
    selectionData.bSample = true
    selectionData.bCurPlan = true
    bSample = true
    table.insert(selectionDataList, selectionData)
  end
  local matchIds = {}
  local bAuctionFailover = Server.ComparePriceServer:GetIsInAuctionFailover()
  if isGun then
    if itemSlot.SlotType == ESlotType.Pistrol then
      local saleIdList
      if bAuctionFailover then
        saleIdList = {}
        local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
        table.walk(typeShopItems, function(v, k)
          local subType2 = ItemHelperTool.GetSubTypeById(v.item.id)
          if subType2 == ItemConfig.EWeaponItemType.Pistol or subType2 == ItemConfig.EWeaponItemType.Shotgun then
            table.insert(saleIdList, v.item.id)
          end
        end)
      else
        saleIdList = Server.AuctionServer:GetSaleIdListFromType(EItemType.Weapon, ItemConfig.EWeaponItemType.Pistol)
        table.append(saleIdList, Server.AuctionServer:GetSaleIdListFromType(EItemType.Weapon, ItemConfig.EWeaponItemType.Shotgun))
      end
      local slotConfig = SlotConfig.GetSlotConfigByType(itemSlot.SlotType)
      for _, id in ipairs(saleIdList) do
        local itemMainType = ItemHelperTool.GetMainTypeById(id)
        if itemMainType == EItemType.Receiver then
          if slotConfig:CheckItemFit(id) then
            table.insert(matchIds, id)
          end
        else
          local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(id)
          if PresetRow and slotConfig:CheckItemFit(PresetRow.RecId) then
            table.insert(matchIds, id)
          end
        end
      end
    else
      local allWeaponIds
      if bAuctionFailover then
        allWeaponIds = {}
        local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
        table.walk(typeShopItems, function(v, k)
          table.insert(allWeaponIds, v.item.id)
        end)
      else
        allWeaponIds = Server.AuctionServer:GetSaleIdListFromType(EItemType.Weapon)
      end
      for i, id in ipairs(allWeaponIds) do
        local subType2 = ItemHelperTool.GetSubTypeById(id)
        if subType2 ~= ItemConfig.EWeaponItemType.Pistol then
          table.insert(matchIds, id)
        end
      end
    end
  elseif Module.Range:IsRangeSlot(slotGroupId) then
    local armorFunctionTable
    if itemSlot.SlotType == ESlotType.Helmet then
      armorFunctionTable = Facade.TableManager:GetTable("Armor/HelmetArmorFunction")
    elseif itemSlot.SlotType == ESlotType.BreastPlate then
      armorFunctionTable = Facade.TableManager:GetTable("Armor/BodyArmorFunction")
    end
    if armorFunctionTable then
      for _, value in pairs(armorFunctionTable) do
        local id = value.ItemId
        local bInRange = value.bInRange
        if bInRange then
          table.insert(matchIds, tonumber(id))
        end
      end
    end
  elseif bAuctionFailover then
    local typeShopItems = Server.ShopServer:GetShopItemsForSlotType(itemSlot.SlotType)
    table.walk(typeShopItems, function(v, k)
      table.insert(matchIds, v.item.id)
    end)
  else
    local typeInfo = Module.ArmedForce.Config.SlotType2Type[itemSlot.SlotType]
    matchIds = Server.AuctionServer:GetSaleIdListFromType(typeInfo.mainType, typeInfo.subType)
  end
  if not bAuctionFailover and not table.isempty(matchIds) and subType == 0 then
    local limits
    local ids = {}
    if isGun then
      limits = {}
      for i = 1, #matchIds do
        limits[i] = 3
      end
      deepcopy(ids, matchIds)
      Server.AuctionServer:DoBatchFetchSaleList(ids, nil, limits)
    else
      deepcopy(ids, matchIds)
      Server.AuctionServer:DoBatchFetchSaleList(ids)
    end
  end
  if isGun then
    local receiverIds = {}
    for _, id in pairs(matchIds) do
      local mainType = ItemHelperTool.GetMainTypeById(id)
      if mainType == EItemType.Receiver then
        receiverIds[id] = id
      elseif mainType == EItemType.Weapon then
        local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(id)
        local recId = PresetRow.RecId
        receiverIds[recId] = recId
      end
    end
    matchIds = table.keys(receiverIds)
  end
  matchIds = table.tolist(matchIds)
  for _, id in ipairs(matchIds) do
    local item = ItemBase:New(id)
    if isGun then
      local recPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(id))
      if recPropInfo then
        item:SetRawPropInfo(recPropInfo)
      else
        logerror("AssemblySelectionDataLogic.GenTotalAssemblySelectionData_Custom_Normal 预设id desc为nil!!!", WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(id))
      end
    end
    if ItemMatchConditionTool.CheckItemMatchSOLCondition(item, itemSlot, subType, true) then
      if curPresetItem and curPresetItem.id == id then
        local itemMainType = ItemHelperTool.GetMainTypeById(id)
        local itemSubType = ItemHelperTool.GetSubTypeById(id)
        if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
          local prop = pb.PropInfo:New()
          prop.bind_type = PropBindingType.BindingBinded
          prop.id = id
          prop.num = 1
          prop.gid = GetGid()
          local equipmentFeature = curPresetItem:GetFeature(EFeatureType.Equipment)
          if equipmentFeature then
            local curDurability, maxDurability = equipmentFeature:GetDurabilityValue()
            prop.health = curDurability
            prop.health_max = maxDurability
          end
          item:SetRawPropInfo(prop)
        end
      end
      local selectionData = AssemblySelectionDataLogic._CreateSelectionData(id, AssemblySelectionDataStruct.ESelectionDataType.CItemData, item, itemSlot.SlotType)
      selectionData.bSample = false
      if not bSample and curPresetItem and curPresetItem.id == id then
        selectionData.bSample = true
        bSample = true
      end
      table.insert(selectionDataList, selectionData)
    end
  end
  table.sort(selectionDataList, AssemblySelectionDataLogic.SortSelectionCommonOutfitDatas)
  AssemblySelectionDataLogic._SetMergeDataSplitTag(selectionDataList, Module.ArmedForce.Config.SelectionDataTag.OptionalList)
  return selectionDataList
end

function AssemblySelectionDataLogic.CreateItemByProductId(productId)
  local item = ItemBase:New(productId)
  local prop = pb.PropInfo:New()
  prop.bind_type = PropBindingType.BindingBinded
  prop.id = productId
  prop.num = 1
  prop.gid = GetGid()
  item:SetRawPropInfo(prop)
  return item
end

function AssemblySelectionDataLogic.SortSelectionCommonOutfitDatas(LhsCommonData, RhsCommonData)
  local LhsSItem = LhsCommonData:GetSItem()
  local LhsSaleInfo = LhsCommonData:GetSaleInfo()
  local RhsSItem = RhsCommonData:GetSItem()
  local RhsSaleInfo = RhsCommonData:GetSaleInfo()
  local Lhs = LhsCommonData:GetRepresentativeItem()
  local Rhs = RhsCommonData:GetRepresentativeItem()
  if LhsCommonData.bSample ~= RhsCommonData.bSample then
    return LhsCommonData.bSample == true
  end
  if LhsCommonData.type ~= RhsCommonData.type then
    return LhsCommonData.type < RhsCommonData.type
  end
  local isTrueWeapon = ItemSortTool.IsTrueWeapon(Lhs)
  local isTrueWeapon1 = ItemSortTool.IsTrueWeapon(Rhs)
  if isTrueWeapon and isTrueWeapon1 and ItemSortTool.GetGunClassOrder(Lhs) ~= ItemSortTool.GetGunClassOrder(Rhs) then
    if isGun then
      local LhsSortType = EWeaponItemTypeSort[ItemSortTool.GetGunClassOrder(Lhs)]
      local RhsSortType = EWeaponItemTypeSort[ItemSortTool.GetGunClassOrder(Rhs)]
      if LhsSortType and RhsSortType then
        return LhsSortType < RhsSortType
      elseif LhsSortType and not RhsSortType then
        return true
      elseif not LhsSortType and RhsSortType then
        return false
      else
        return ItemSortTool.GetGunClassOrder(Lhs) < ItemSortTool.GetGunClassOrder(Rhs)
      end
    else
      return ItemSortTool.GetGunClassOrder(Lhs) < ItemSortTool.GetGunClassOrder(Rhs)
    end
  end
  local bAscending = true
  if Lhs.quality ~= Rhs.quality then
    if bAscending then
      return Lhs.quality < Rhs.quality
    else
      return Lhs.quality > Rhs.quality
    end
  end
  local aPriority = Lhs.priority
  local bPriority = Rhs.priority
  if aPriority ~= bPriority then
    return aPriority > bPriority
  end
  local aPrice = Lhs:GetSingleSellPrice()
  local bPrice = Rhs:GetSingleSellPrice()
  if aPrice ~= bPrice then
    if bAscending then
      return aPrice < bPrice
    else
      return aPrice > bPrice
    end
  end
  local aIsBind = Lhs:CheckIsBind()
  local bIsBind = Rhs:CheckIsBind()
  if aIsBind ~= bIsBind then
    if aIsBind then
      return true
    else
      return false
    end
  end
  if Lhs.instanceId ~= Rhs.instanceId then
    return Lhs.instanceId < Rhs.instanceId
  end
  return false
end

function AssemblySelectionDataLogic.SortSelectionDeposGunOutfitItem(Lhs, Rhs)
  local EWeaponItemTypeSort = {
    [ItemConfig.EWeaponItemType.Rifle] = 1,
    [ItemConfig.EWeaponItemType.Submachine] = 2,
    [ItemConfig.EWeaponItemType.Sniper] = 3,
    [ItemConfig.EWeaponItemType.Shotgun] = 4
  }
  local bLhsInUsed = AssemblySelectionDataLogic.IsOutfitEquiped(Lhs)
  local bRhsInUsed = AssemblySelectionDataLogic.IsOutfitEquiped(Rhs)
  if bLhsInUsed ~= bRhsInUsed then
    if bLhsInUsed then
      return true
    else
      return false
    end
  end
  local weaponFeature = Lhs:GetFeature(EFeatureType.Weapon)
  if weaponFeature then
    local bLhsFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(Lhs)
    local bRhsFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(Rhs)
    if bLhsFitArm ~= bRhsFitArm then
      if bLhsFitArm then
        return true
      else
        return false
      end
    end
  end
  local isTrueWeapon = ItemSortTool.IsTrueWeapon(Lhs)
  local isTrueWeapon1 = ItemSortTool.IsTrueWeapon(Rhs)
  if isTrueWeapon and isTrueWeapon1 and ItemSortTool.GetGunClassOrder(Lhs) ~= ItemSortTool.GetGunClassOrder(Rhs) then
    local LhsSortType = EWeaponItemTypeSort[ItemSortTool.GetGunClassOrder(Lhs)]
    local RhsSortType = EWeaponItemTypeSort[ItemSortTool.GetGunClassOrder(Rhs)]
    if LhsSortType and RhsSortType then
      return LhsSortType < RhsSortType
    elseif LhsSortType and not RhsSortType then
      return true
    elseif not LhsSortType and RhsSortType then
      return false
    else
      return ItemSortTool.GetGunClassOrder(Lhs) < ItemSortTool.GetGunClassOrder(Rhs)
    end
  end
  local bAscending = true
  if Lhs.quality ~= Rhs.quality then
    if bAscending then
      return Lhs.quality < Rhs.quality
    else
      return Lhs.quality > Rhs.quality
    end
  end
  local aPriority = Lhs.priority
  local bPriority = Rhs.priority
  if aPriority ~= bPriority then
    return aPriority > bPriority
  end
  local aPrice = Lhs:GetSingleSellPrice()
  local bPrice = Rhs:GetSingleSellPrice()
  if aPrice ~= bPrice then
    if bAscending then
      return aPrice < bPrice
    else
      return aPrice > bPrice
    end
  end
  local aIsBind = Lhs:CheckIsBind()
  local bIsBind = Rhs:CheckIsBind()
  if aIsBind ~= bIsBind then
    if aIsBind then
      return true
    else
      return false
    end
  end
  if Lhs.instanceId ~= Rhs.instanceId then
    return Lhs.instanceId < Rhs.instanceId
  end
  return false
end

function AssemblySelectionDataLogic.IsOutfitEquiped(item)
  local mapPos2FitSampleItem = Module.ArmedForce.Field:GetMapPos2FitSampleItem()
  for slotType, fitSampleItemInfo in pairs(mapPos2FitSampleItem) do
    local fitSampleItem = fitSampleItemInfo.fitSampleItem
    if fitSampleItem and item == fitSampleItem then
      return true
    end
  end
  return false
end

function AssemblySelectionDataLogic._SetMergeDataSplitTag(selectionDataList, endTag)
  local tag
  for _, mergeDataInfo in ipairs(selectionDataList) do
    local curTag = AssemblySelectionDataLogic._GetTag(mergeDataInfo)
    if tag ~= curTag then
      mergeDataInfo.bFirst = true
      tag = curTag
    end
    if tag == endTag then
      break
    end
  end
end

function AssemblySelectionDataLogic._GetTag(mergeDataInfo)
  if mergeDataInfo:GetIsDeposData() then
    return Module.ArmedForce.Config.SelectionDataTag.Depos
  elseif mergeDataInfo:GetIsGoodsData() then
    if mergeDataInfo:GetArenaShopLimitType() > 0 then
      return Module.ArmedForce.Config.SelectionDataTag.LimitGroup
    else
      return Module.ArmedForce.Config.SelectionDataTag.Goods
    end
  elseif mergeDataInfo:GetIsCustomData() then
    if mergeDataInfo.bCurPlan then
      return Module.ArmedForce.Config.SelectionDataTag.CurPlan
    else
      return Module.ArmedForce.Config.SelectionDataTag.OptionalList
    end
  elseif mergeDataInfo:GetIsBlackSiteData() then
    return Module.ArmedForce.Config.SelectionDataTag.BlackSite
  end
end

function AssemblySelectionDataLogic.RefreshCurMergeDataDurability(itemSlot, durability)
  local curMergeDataInfo = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  if not curMergeDataInfo then
    return
  end
  if curMergeDataInfo:GetIsDeposData() then
    curMergeDataInfo:SetDurability(durability)
    AssemblySelectionDataLogic.RefreshCurMergeData_Depos(itemSlot)
  end
end

function AssemblySelectionDataLogic.RefreshCurMergeData(itemSlot)
  local curMergeDataInfo = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  if not curMergeDataInfo then
    return
  end
  if curMergeDataInfo:GetIsDeposData() then
    AssemblySelectionDataLogic.RefreshCurMergeData_Depos(itemSlot)
  else
    AssemblySelectionDataLogic.RefreshCurMergeData_Shop(itemSlot)
  end
end

function AssemblySelectionDataLogic.RefreshCurMergeData_Depos(itemSlot)
  local targetGroup = ESlotGroup.Player
  local curMergeDataInfo = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  if not curMergeDataInfo then
    return
  end
  if Module.ArmedForce.Field:GetCurOperationType() == Module.ArmedForce.Config.ESelectionOperationType.Batch then
    AssemblySelectionDataLogic._RefetchBatchMergeData(curMergeDataInfo, itemSlot)
  else
    AssemblySelectionDataLogic._RefetchSingleMergeData(curMergeDataInfo, itemSlot)
  end
end

function AssemblySelectionDataLogic._RefetchBatchMergeData(mergeDataInfo, itemSlot)
  local targetGroup = ESlotGroup.Player
  local specifyItemList = {}
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    if ItemMatchConditionTool.CheckItemMatchSOLCondition(item, itemSlot) and AssemblySelectionDataLogic.CheckFilterFunc(mergeDataInfo, item) then
      table.insert(specifyItemList, item)
    end
  end
  
  local function sortFunc(lhs, rhs)
    local bLhsInUsed = lhs:IsAdapterInGun() or lhs.InSlot == nil or not lhs.InSlot:IsDepositorySlot()
    local bRhsInUsed = rhs:IsAdapterInGun() or rhs.InSlot == nil or not rhs.InSlot:IsDepositorySlot()
    if bLhsInUsed ~= bRhsInUsed then
      if bLhsInUsed then
        return true
      else
        return false
      end
    end
    return false
  end
  
  if specifyItemList and 0 < #specifyItemList then
    table.sort(specifyItemList, sortFunc)
    mergeDataInfo:RefetchDataInsList(specifyItemList)
    Module.ArmedForce.Config.evtMergeDataInfoChanged:Invoke(mergeDataInfo)
  else
  end
end

function AssemblySelectionDataLogic._RefetchSingleMergeData(mergeDataInfo, itemSlot)
  Module.ArmedForce.Config.evtMergeDataInfoChanged:Invoke(mergeDataInfo)
end

function AssemblySelectionDataLogic.RefreshCurMergeData_Shop(itemSlot)
  local curMergeDataInfo = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  if not curMergeDataInfo then
    return
  end
  local selectionDataList = Module.ArmedForce.Field:GetAssemblySelectionDataList()
  local item = curMergeDataInfo:GetRepresentativeItem()
  local bOwn = false
  if selectionDataList and next(selectionDataList) then
    for idx, mergeDataInfo in ipairs(selectionDataList) do
      if mergeDataInfo:GetIsDeposData() and AssemblySelectionDataLogic.CheckFilterFunc(mergeDataInfo, item) then
        AssemblySelectionDataLogic._RefetchBatchMergeData(mergeDataInfo, itemSlot)
        bOwn = true
        return
      end
    end
  end
  if not bOwn then
    local subType = Module.ArmedForce.Field:GetCurPropSlotSubType()
    local bIsGun = itemSlot.SlotType == ESlotType.MainWeaponLeft or itemSlot.SlotType == ESlotType.MainWeaponRight
    local assemblySelectionDataList = AssemblySelectionDataLogic.GenTotalAssemblySelectionDataList(itemSlot, subType, Server.ArmedForceServer:GetCurSlotGroupId(), bIsGun)
    Module.ArmedForce.Field:SetAssemblySelectionDataList(assemblySelectionDataList)
  end
end

function AssemblySelectionDataLogic.CheckFilterFunc(mergeDataInfo, checkItem)
  local itemFeature = checkItem:GetFeature()
  local curDurability
  if itemFeature and itemFeature.curDurability then
    curDurability = itemFeature.curDurability
  end
  local checkDurability = curDurability and curDurability or 0
  if mergeDataInfo.itemId == checkItem.id and mergeDataInfo.bBind == checkItem:CheckIsBind() and mergeDataInfo.durability == checkDurability then
    return true
  else
    return false
  end
end

return AssemblySelectionDataLogic
