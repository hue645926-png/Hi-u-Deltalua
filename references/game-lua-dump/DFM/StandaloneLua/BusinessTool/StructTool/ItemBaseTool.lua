-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool
-- Debug sources: @ItemBaseTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemBaseTool = {}

-- Original source @ItemBaseTool.lua, lines 31-72.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:BuildPropInfoByItem]
ItemBaseTool.BuildPropInfoByItem = function(item, bUseNewGid)
  bUseNewGid = setdefault(bUseNewGid, false)
  local propInfo = {}
  propInfo.id = item.id
  if bUseNewGid then
    propInfo.gid = GetGid()
  else
    propInfo.gid = item.instanceId
  end
  local curDurability, maxDurability = 0, 0
  local itemFeature = item:GetFeature()
  if itemFeature and itemFeature.GetDurabilityValue then
    curDurability, maxDurability = itemFeature:GetDurabilityValue()
  end
  propInfo.num = item.num
  propInfo.position = item.InSlot and item.InSlot.SlotType
  propInfo.source = 0
  propInfo.reason = 0
  propInfo.length = item.length
  propInfo.width = item.width
  propInfo.health = curDurability
  propInfo.health_max = maxDurability
  propInfo.aging_type = item.aginType
  propInfo.aging_begin_time = item.aginBeginTime
  propInfo.aging_duration = item.aginDuration
  propInfo.use_cnt = item.useCnt
  propInfo.components = clone(item.components) or {}
  propInfo.loc = {
    space_id = 1,
    x = 1,
    y = 1,
    start_x = 0,
    start_y = 0,
    rotate = false,
    pos = item.InSlot and item.InSlot.SlotType
  }
  return propInfo
end

-- Original source @ItemBaseTool.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:SetQualityColor]
ItemBaseTool.SetQualityColor = function(imageWidget, item)
  ItemConfigTool.SetQualityColorByQuality(imageWidget, item.quality)
end

-- Original source @ItemBaseTool.lua, lines 81-98.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:CompareItem]
ItemBaseTool.CompareItem = function(aItem, bItem)
  if aItem and bItem == nil or bItem and aItem == nil then
    return false
  elseif aItem == nil and bItem == nil then
    return true
  elseif aItem:IsAssemblyItem() and bItem:IsAssemblyItem() then
    local bIsSame = aItem.id == bItem.id
    if not bIsSame then
      return false
    else
      return ItemBaseTool.CompareComponent(aItem.components, bItem.components)
    end
  else
    return aItem.id == bItem.id
  end
end

-- Original source @ItemBaseTool.lua, lines 103-133.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:CompareComponent]
ItemBaseTool.CompareComponent = function(aComponent, bComponent)
  local mapPos2Id = {}
  if aComponent then
    for _, component in ipairs(aComponent) do
      mapPos2Id[component.slot] = component.prop_data.id
    end
  end
  if bComponent then
    for _, component in ipairs(bComponent) do
      local compareId = mapPos2Id[component.slot]
      if not compareId then
        return false
      elseif compareId ~= component.prop_data.id then
        return false
      else
        mapPos2Id[component.slot] = nil
      end
    end
  end
  if table.isempty(mapPos2Id) then
    return true
  else
    return false
  end
end

-- Original source @ItemBaseTool.lua, lines 138-170.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:CheckItemCanCombine]
ItemBaseTool.CheckItemCanCombine = function(srcItem, tarItem)
  if srcItem.id ~= tarItem.id then
    return false
  end
  if srcItem.maxStackCount == 1 or tarItem.maxStackCount == 1 then
    return false
  end
  if tarItem.num == tarItem.maxStackCount then
    return false
  end
  local bToBulletSpace = tarItem.InSlot:IsBulletSlot()
  if bToBulletSpace then
    return true
  end
  local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if srcItem.bindType ~= tarItem.bindType then
      return false
    end
    if srcItem.bindPlayerId == 0 or tarItem.bindPlayerId == 0 then
      return true
    end
    if srcItem.bindPlayerId ~= tarItem.bindPlayerId then
      return false
    end
  else
    if ItemOperaTool.bIsInCollectionRoom then
      return false
    end
    local character = Facade.GameFlowManager:GetCharacter()
    if not iscppvalid(character) then
      return false
    end
    local newBindPlayerId = 0
    return UInventoryUtil.CheckTwoItemsCanCombine_Client(character, srcItem:GetRawCppInfo(), tarItem:GetRawCppInfo(), newBindPlayerId)
  end
  return true
end

-- Original source @ItemBaseTool.lua, lines 173-184.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:BuildItemFromPerkInfo]
ItemBaseTool.BuildItemFromPerkInfo = function(perkInfo)
  local perkId = perkInfo:GetItemId()
  local perkGid = perkInfo:GetGid()
  local newPerkItem = ItemBase:NewIns(perkId, 1, perkGid)
  return newPerkItem
end

-- Original source @ItemBaseTool.lua, lines 187-204.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:BuildPerkItemFromWeapon]
ItemBaseTool.BuildPerkItemFromWeapon = function(weaponItem)
  local weaponFeature = weaponItem:GetFeature(EFeatureType.Weapon)
  if weaponFeature then
    local perkInfo = weaponFeature:GetPerkInfo()
    if perkInfo then
      local perkItem = ItemBaseTool.BuildItemFromPerkInfo(perkInfo)
      local perkFeature = perkItem:GetFeature(EFeatureType.WeaponPerk)
      if perkFeature then
        perkFeature:BindWeapon(weaponItem.gid)
      end
      return perkItem
    end
  end
  return nil
end

-- Original source @ItemBaseTool.lua, lines 207-214.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:IsExtendItem]
ItemBaseTool.IsExtendItem = function(item)
  local isExtendItem = false
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature then
    isExtendItem = equipmentFeature:IsExtendItem()
  end
  return isExtendItem
end

-- Original source @ItemBaseTool.lua, lines 216-230.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:IsContractItem]
ItemBaseTool.IsContractItem = function(item)
  if not item then
    return false
  end
  local questSystem = ASOLPlayerQuestSystem.GetInstance(GetWorld())
  local playerQuestComp = questSystem:GetPlayerQuestComponent()
  if playerQuestComp then
    return playerQuestComp:CheckIsContractPropID(item.id)
  else
    return false
  end
end

-- Original source @ItemBaseTool.lua, lines 233-263.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetBulletDefaultEquipSlot]
ItemBaseTool.GetBulletDefaultEquipSlot = function(item)
  if not item:IsBullet() then
    return nil
  end
  local defaultEquipSlot, canStackNum
  local leftBulletSlot = Server.InventoryServer:GetSlot(ESlotType.BulletLeft)
  local rightBulletSlot = Server.InventoryServer:GetSlot(ESlotType.BulletRight)
  local lEquipItem = leftBulletSlot:GetEquipItem()
  local rEquipItem = rightBulletSlot:GetEquipItem()
  local bLeftFit = leftBulletSlot:CheckItemFitSlot(item)
  local bRightFit = rightBulletSlot:CheckItemFitSlot(item)
  bLeftFit = bLeftFit and (not lEquipItem or ItemBaseTool.CheckItemCanCombine(item, lEquipItem))
  bRightFit = bRightFit and (not rEquipItem or ItemBaseTool.CheckItemCanCombine(item, rEquipItem))
  if bLeftFit and not lEquipItem then
    defaultEquipSlot = leftBulletSlot
    canStackNum = item.num
  elseif bLeftFit then
    defaultEquipSlot = leftBulletSlot
    canStackNum = lEquipItem.maxStackCount - lEquipItem.num
  elseif bRightFit and not rEquipItem then
    defaultEquipSlot = rightBulletSlot
    canStackNum = item.num
  elseif bRightFit then
    defaultEquipSlot = rightBulletSlot
    canStackNum = rEquipItem.maxStackCount - rEquipItem.num
  end
  return defaultEquipSlot, canStackNum
end

-- Original source @ItemBaseTool.lua, lines 265-279.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetBulletEquipSlotAndMoveNum]
ItemBaseTool.GetBulletEquipSlotAndMoveNum = function(item)
  if not item and not item:IsBullet() then
    return nil
  end
  local targetSlot = Server.InventoryServer:GetItemAvaiableCarrySlot(item)
  local moveParams = {}
  local moveNum
  if targetSlot then
    moveNum = not targetSlot:TryFindLocationForItem(item) and targetSlot:GetStackCount(item) or nil
    moveParams.bAutoMerge = true
    moveParams.allow_partly = true
  end
  return targetSlot, moveNum, moveParams
end

-- Original source @ItemBaseTool.lua, lines 285-305.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:PrepareSpaceDatas]
ItemBaseTool.PrepareSpaceDatas = function()
  local targetTableNames = {
    "ChestHangingFunc",
    "BagFunc",
    "SafeBoxFunc"
  }
  for _, name in ipairs(targetTableNames) do
    local table = Facade.TableManager:GetTable(name)
    for k, v in pairs(table) do
      local id = tonumber(k)
      local spaceData = FItemSpaceRepData()
      local bSuccess = false
      bSuccess, spaceData = UInventoryUtil.GenerateSpaceDataByEquipmentId(id, spaceData)
      assert(bSuccess)
      mapEquipmentId2SpaceData[id] = spaceData
    end
  end
  pocketSpaceData = FItemSpaceRepData()
  local bSuccess = false
  bSuccess, pocketSpaceData = UInventoryUtil.GenerateSpaceDataForPocket(pocketSpaceData)
  assert(bSuccess)
  bSpaceDataInit = true
end

-- Original source @ItemBaseTool.lua, lines 307-313.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetSpaceDataByEquipmentId]
ItemBaseTool.GetSpaceDataByEquipmentId = function(id)
  if not bSpaceDataInit then
    ItemBaseTool.PrepareSpaceDatas()
  end
  return mapEquipmentId2SpaceData[id]
end

-- Original source @ItemBaseTool.lua, lines 315-322.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetCapacityByEquipmentId]
ItemBaseTool.GetCapacityByEquipmentId = function(id)
  local spaceData = ItemBaseTool.GetSpaceDataByEquipmentId(id)
  if spaceData then
    return spaceData.TotalCapacity
  end
  return 0
end

-- Original source @ItemBaseTool.lua, lines 324-330.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetPocketSpaceData]
ItemBaseTool.GetPocketSpaceData = function()
  if not bSpaceDataInit then
    ItemBaseTool.PrepareSpaceDatas()
  end
  return pocketSpaceData
end

-- Original source @ItemBaseTool.lua, lines 332-339.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetItemExpiredState]
ItemBaseTool.GetItemExpiredState = function(item)
  if item then
    return item.expireTimesTamp == 0 or TimeUtil.GetServerRemainTime2Seconds(item.expireTimesTamp) == 0
  end
end

-- Original source @ItemBaseTool.lua, lines 345-386.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:CheckSupportNightBattleBySpeicalType]
ItemBaseTool.CheckSupportNightBattleBySpeicalType = function(item, speicalType)
  if not item then
    logerror("ItemBaseTool.CheckSupportNightBattleBySpeicalType item is nil!!!")
    return false
  end
  if not speicalType then
    logerror("ItemBaseTool.CheckSupportNightBattleBySpeicalType speicalType is nil!!!")
    return false
  end
  if not ItemBaseTool.ItemSpeicalTypeMap then
    ItemBaseTool.InitItemSpeicalTypeMap()
  end
  if ItemBaseTool.ItemSpeicalTypeMap then
    local id = item.id
    local itemMainType = ItemHelperTool.GetMainTypeById(id)
    if itemMainType == EItemType.Receiver then
      local propInfo = item:GetRawPropInfo()
      if propInfo then
        local adapterIds = WeaponAssemblyTool.GetItemIDsByPropInfo(propInfo, false, false, true)
        if not table.isempty(adapterIds) then
          for _, adapterId in ipairs(adapterIds) do
            local adapterSpeicalType = ItemBaseTool.ItemSpeicalTypeMap[adapterId] or 0
            if adapterSpeicalType & speicalType ~= 0 then
              return true
            end
          end
        end
      end
    else
      local itemSpeicalType = ItemBaseTool.ItemSpeicalTypeMap[id] or 0
      if itemSpeicalType & speicalType ~= 0 then
        return true
      end
    end
  else
    logerror("ItemBaseTool.CheckSupportNightBattleBySpeicalType ItemSpeicalTypeMap is nil!!!", speicalType)
    return false
  end
  return false
end

-- Original source @ItemBaseTool.lua, lines 389-391.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:ClearItemSpeicalTypeMap]
ItemBaseTool.ClearItemSpeicalTypeMap = function()
  ItemBaseTool.ItemSpeicalTypeMap = nil
end

-- Original source @ItemBaseTool.lua, lines 394-415.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:InitItemSpeicalTypeMap]
ItemBaseTool.InitItemSpeicalTypeMap = function()
  logwarning("ItemBaseTool.InitItemSpeicalTypeMap 初始化ItemSpeicalTypeMap")
  ItemBaseTool.ItemSpeicalTypeMap = {}
  local itemSpeicalTypeTable = Facade.TableManager:GetTable("ItemSpeicalTypeTable")
  if itemSpeicalTypeTable then
    for _, data in pairs(itemSpeicalTypeTable) do
      local id = data.ItemID
      local speicalType = ItemBaseTool.EItemSpeicalType.None
      if data.NightVision then
        speicalType = speicalType | ItemBaseTool.EItemSpeicalType.NightVision
      end
      if data.ThermalImagine then
        speicalType = speicalType | ItemBaseTool.EItemSpeicalType.ThermalImagine
      end
      if data.Flashlight then
        speicalType = speicalType | ItemBaseTool.EItemSpeicalType.Flashlight
      end
      ItemBaseTool.ItemSpeicalTypeMap[id] = speicalType
    end
  end
end

-- Original source @ItemBaseTool.lua, lines 417-433.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:SetMysticalSkinItemBestAppearance]
ItemBaseTool.SetMysticalSkinItemBestAppearance = function(mysticalSkinItem)
  if not mysticalSkinItem then
    return
  end
  if mysticalSkinItem.id and not ItemHelperTool.IsMysticalSkin(mysticalSkinItem.id) then
    logerror("[ItemBaseTool:SetMysticalSkinItemBestAppearance] item is not mystical skin", mysticalSkinItem.id)
    return
  end
  if not mysticalSkinItem:GetRawPropInfo() then
    return
  end
  ItemBaseTool.SetMysticalSkinPropBestAppearance(mysticalSkinItem:GetRawPropInfo())
end

-- Original source @ItemBaseTool.lua, lines 435-456.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:SetMysticalSkinPropBestAppearance]
ItemBaseTool.SetMysticalSkinPropBestAppearance = function(mysticalSkinProp)
  if not mysticalSkinProp or not mysticalSkinProp.id then
    return
  end
  if not ItemHelperTool.IsMysticalSkin(mysticalSkinProp.id) then
    logerror("[ItemBaseTool:SetMysticalSkinPropBestAppearance] prop is not mystical skin", mysticalSkinProp.id)
    return
  end
  local floorAppearanceId = 0
  if UFMysticalSkinColorMaterialManager.GetBestAppearance then
    floorAppearanceId = UFMysticalSkinColorMaterialManager.GetBestAppearance(mysticalSkinProp.id)
  end
  if floorAppearanceId == 0 then
    return
  end
  local mysticalSkinInfo = pb.MysticalSkinInfo:New()
  mysticalSkinInfo.appearance = pb.MysticalAppearanceInfo:New()
  mysticalSkinInfo.appearance.id = floorAppearanceId
  ItemBase.SetWeaponMysticalSkinInfo2PropInfo(mysticalSkinProp, mysticalSkinInfo)
end

-- Original source @ItemBaseTool.lua, lines 459-482.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetSpecifyAppearanceMysticalSkin]
ItemBaseTool.GetSpecifyAppearanceMysticalSkin = function(mysticalSkinId, appearanceId, seed)
  if not mysticalSkinId or not appearanceId then
    return
  end
  if not ItemHelperTool.IsMysticalSkin(mysticalSkinId) then
    logerror("[ItemBaseTool:GetSpecifyAppearanceMysticalSkin] prop is not mystical skin", mysticalSkinId)
    return
  end
  seed = seed or 1
  propInfo = {id = mysticalSkinId, gid = 1}
  local mysticalSkinItem = ItemHelperTool.CreateItemByPropInfo(propInfo)
  local mysticalSkinProp = mysticalSkinItem:GetRawPropInfo()
  local mysticalSkinInfo = pb.MysticalSkinInfo:New()
  mysticalSkinInfo.appearance = pb.MysticalAppearanceInfo:New()
  mysticalSkinInfo.appearance.id = appearanceId
  mysticalSkinInfo.appearance.seed = seed
  mysticalSkinInfo.rarity = ItemConfigTool.GetItemRatityID(appearanceId) or MysticalSkinRarityType.RarityNone
  ItemBase.SetWeaponMysticalSkinInfo2PropInfo(mysticalSkinProp, mysticalSkinInfo)
  return mysticalSkinItem
end

-- Original source @ItemBaseTool.lua, lines 485-493.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetIconPath_Item]
ItemBaseTool.GetIconPath_Item = function(Item, RTIParamData)
  if RTIParamData.bIsFoldedIcon == true and UInventoryUtil.IsSoftObjectPathNull(Item.itemFoldedIconPath) == false then
    return Item.itemFoldedIconPath
  else
    return Item.itemIconPath
  end
end

-- Original source @ItemBaseTool.lua, lines 496-505.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool][string:GetIconPath_SoftObjectPath]
ItemBaseTool.GetIconPath_SoftObjectPath = function(IconPath)
  if type(IconPath) == "string" then
    local SoftObjectPath = FSoftObjectPath()
    SoftObjectPath:SetPath(IconPath)
    IconPath = SoftObjectPath
  end
  return IconPath
end

return ItemBaseTool
