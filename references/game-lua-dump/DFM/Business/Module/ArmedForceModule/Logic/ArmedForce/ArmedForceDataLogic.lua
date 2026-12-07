-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDataLogic
-- Debug source: @ArmedForceDataLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceDataLogic.lua
-- Native chunk: module_bytecode/000185_ArmedForceDataLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceDataLogic = {}
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ECarrayItemsType = import("ECarrayItemsType")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local SlotConfig = require("DFM.Business.DataStruct.InventoryStruct.SlotConfig")
local UGunPresetTableManager = import("GunPresetTableManager")
local UAmmoDataManager = import("AmmoDataManager")
local ammoMgr = UAmmoDataManager.Get()
require("DFM.Business.DataStruct.GoodsStruct.GoodsItemStruct")
local EComp = CommonWidgetConfig.EIVWarehouseTempComponent
local EIVSlotPos = CommonWidgetConfig.EIVSlotPos
local EIVCompOrder = CommonWidgetConfig.EIVCompOrder

function ArmedForceDataLogic.InitArmedForceData()
  ArmedForceDataLogic.GenArmedForceHeroIdList()
  ArmedForceDataLogic.GenAssemblyPresetInfoTable()
  ArmedForceDataLogic.GenEquipmentCheckTable()
  ArmedForceDataLogic.GenInvPresetItemDataMap()
  ArmedForceDataLogic.GenRaidBulletCheckTable()
end

function ArmedForceDataLogic.GenAssemblyPresetInfoTable()
  local mapPlanKey2AssemblyPresetInfo = {}
  local mapPlanKey2DrugPresetInfo = {}
  local assemblyPresetTable = Module.ArmedForce.Config.assemblyPresetTable
  for k, v in pairs(assemblyPresetTable) do
    local pos = v.Position
    local bEquipment = pos > ESlotType.EquipmentStart and pos < ESlotType.EquipmentEnd
    local planKey = ""
    if bEquipment then
      planKey = string.format("%s_%s", tostring(pos), tostring(v.ID))
      declare_if_nil(mapPlanKey2AssemblyPresetInfo, "Equipment", {})
      mapPlanKey2AssemblyPresetInfo.Equipment[planKey] = v
    else
      declare_if_nil(mapPlanKey2AssemblyPresetInfo, "Drug", {})
      declare_if_nil(mapPlanKey2AssemblyPresetInfo.Drug, tostring(v.ID), {})
      table.insert(mapPlanKey2AssemblyPresetInfo.Drug[tostring(v.ID)], v)
    end
  end
  local equipmentOutfitAmmoTable = Module.ArmedForce.Config.equipmentOutfitAmmoTable
  local mapAmmoPresetInfo = {
    [1] = {},
    [2] = {},
    [3] = {}
  }
  for weaponItemType, row in pairs(equipmentOutfitAmmoTable) do
    for i = 1, 3 do
      local plan = string.split(row["Plan" .. i], ":")
      mapAmmoPresetInfo[i][tonumber(weaponItemType)] = {
        level = tonumber(plan[1]),
        num = tonumber(plan[2])
      }
    end
  end
  if mapPlanKey2AssemblyPresetInfo.Equipment then
    for i = 1, 3 do
      local leftWeaponAssemblyPresetInfo = mapPlanKey2AssemblyPresetInfo.Equipment[string.format("%s_%s", tostring(ESlotType.MainWeaponLeft), tostring(i))]
      local rightWeaponAssemblyPresetInfo = mapPlanKey2AssemblyPresetInfo.Equipment[string.format("%s_%s", tostring(ESlotType.MainWeaponRight), tostring(i))]
      local pistrolAssemblyPresetInfo = mapPlanKey2AssemblyPresetInfo.Equipment[string.format("%s_%s", tostring(ESlotType.Pistrol), tostring(i))]
      if leftWeaponAssemblyPresetInfo then
        local type = ItemHelperTool.GetSubTypeById(leftWeaponAssemblyPresetInfo.ItemId)
        local ammoInfo = mapAmmoPresetInfo[i][type]
        if ammoInfo then
          local planKey = string.format("%s_%s", tostring(ESlotType.MainWeaponLeft), tostring(i))
          declare_if_nil(mapPlanKey2AssemblyPresetInfo, "Bullet", {})
          mapPlanKey2AssemblyPresetInfo.Bullet[planKey] = {
            ID = i,
            Position = ESlotType.MainWeaponLeft,
            Level = ammoInfo.level,
            ItemNum = ammoInfo.num,
            WeaponType = type
          }
        end
      end
      if rightWeaponAssemblyPresetInfo then
        local type = ItemHelperTool.GetSubTypeById(rightWeaponAssemblyPresetInfo.ItemId)
        local ammoInfo = mapAmmoPresetInfo[i][type]
        if ammoInfo then
          local planKey = string.format("%s_%s", tostring(ESlotType.MainWeaponRight), tostring(i))
          declare_if_nil(mapPlanKey2AssemblyPresetInfo, "Bullet", {})
          mapPlanKey2AssemblyPresetInfo.Bullet[planKey] = {
            ID = i,
            Position = ESlotType.MainWeaponRight,
            Level = ammoInfo.level,
            ItemNum = ammoInfo.num,
            WeaponType = type
          }
        end
      end
      if pistrolAssemblyPresetInfo then
        local type = ItemHelperTool.GetSubTypeById(pistrolAssemblyPresetInfo.ItemId)
        local ammoInfo = mapAmmoPresetInfo[i][type]
        if ammoInfo then
          local planKey = string.format("%s_%s", tostring(ESlotType.Pistrol), tostring(i))
          declare_if_nil(mapPlanKey2AssemblyPresetInfo, "Bullet", {})
          mapPlanKey2AssemblyPresetInfo.Bullet[planKey] = {
            ID = i,
            Position = ESlotType.Pistrol,
            Level = ammoInfo.level,
            ItemNum = ammoInfo.num,
            WeaponType = type
          }
        end
      end
    end
  end
  Module.ArmedForce.Field:SetMapPlanKey2AssemblyPresetInfo(mapPlanKey2AssemblyPresetInfo)
end

function ArmedForceDataLogic.GenInvPresetItemDataMap()
  logwarning("[ ArmedForce ]-------------Data@@@ArmedForceDataLogic.GenInvPresetItemDataMap")
  local invFeatureTypeList = {
    EFeatureType.Weapon,
    EFeatureType.Equipment
  }
  local invPresetItemDataMap = {}
  local targetGroup = ESlotGroup.Player
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    local feature = item:GetFeature()
    if feature then
      local featureType = feature:GetFeatureType()
      if table.contains(invFeatureTypeList, featureType) then
        local targetSlot = Server.InventoryServer:GetEquipmentDefaultSlot(item)
        if targetSlot then
          targetSlotType = targetSlot.SlotType
        elseif featureType == EFeatureType.Bullet then
          targetSlotType = ESlotType.BulletLeft
        else
          targetSlotType = ESlotType.MainContainer
        end
        declare_if_nil(invPresetItemDataMap, targetSlotType, {})
        declare_if_nil(invPresetItemDataMap[targetSlotType], "Id", {})
        declare_if_nil(invPresetItemDataMap[targetSlotType].Id, item.id, {})
        declare_if_nil(invPresetItemDataMap[targetSlotType], "Quality", {})
        table.insert(invPresetItemDataMap[targetSlotType].Id[item.id], item)
        if item.quality then
          declare_if_nil(invPresetItemDataMap[targetSlotType].Quality, item.quality, {})
          table.insert(invPresetItemDataMap[targetSlotType].Quality[item.quality], item)
        end
        if featureType == EFeatureType.Bullet then
          declare_if_nil(invPresetItemDataMap[targetSlotType], "Level", {})
          declare_if_nil(invPresetItemDataMap[targetSlotType].Level, feature.bulletType, {})
          declare_if_nil(invPresetItemDataMap[targetSlotType].Level[feature.bulletType], feature.penetrateLevel, {})
          table.insert(invPresetItemDataMap[targetSlotType].Level[feature.bulletType][feature.penetrateLevel], item)
        end
      end
    end
  end
  
  local function ItemSort(list)
    table.sort(list, function(aItem, bItem)
      local aSingleDynamicGuidePrice = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(aItem)
      local bSingleDynamicGuidePrice = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(bItem)
      if aSingleDynamicGuidePrice ~= bSingleDynamicGuidePrice then
        return aSingleDynamicGuidePrice > bSingleDynamicGuidePrice
      end
      if aItem.priority ~= bItem.priority then
        return aItem.priority > bItem.priority
      end
      return false
    end)
  end
  
  for pos, posList in pairs(invPresetItemDataMap) do
    for type, typeList in pairs(posList) do
      if type == "Id" then
        for id, idList in pairs(typeList) do
          ItemSort(idList)
        end
      elseif type == "Quality" then
        for quality, qualityList in pairs(typeList) do
          ItemSort(qualityList)
        end
      elseif type == "Level" then
        for bulletType, bulletTypeList in pairs(typeList) do
          for level, levelList in pairs(bulletTypeList) do
            ItemSort(levelList)
          end
        end
      end
    end
  end
  Module.ArmedForce.Field:SetMapPos2InvPresetItemData(invPresetItemDataMap)
end

function ArmedForceDataLogic.GenArmedForceHeroIdList()
  ArmedForceDataLogic.GenSOLArmedForceHeroIdList()
  ArmedForceDataLogic.GenMPArmedForceHeroGidList()
end

function ArmedForceDataLogic.GenSOLArmedForceHeroIdList()
  local mapArmId2HeroIdList = {}
  local targetGroup = ESlotGroup.Player
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    local heroFeature = item:GetFeature(EFeatureType.Hero)
    if heroFeature and Server.HeroServer:IsHeroUserSelectable(item.id) and Server.ArmedForceServer:CheckIsFitCurArmRule(item.id, ESlotType.Hero) then
      local armId = heroFeature:GetArmId()
      declare_if_nil(mapArmId2HeroIdList, armId, {})
      table.insert(mapArmId2HeroIdList[armId], item.id)
    end
  end
  Module.ArmedForce.Field:SetMapArmId2HeroIdList(mapArmId2HeroIdList)
end

function ArmedForceDataLogic.GenMPArmedForceHeroGidList()
  local mapArmId2HeroGidList = {}
  local targetGroup = ESlotGroup.MPApply
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    local heroFeature = item:GetFeature(EFeatureType.Hero)
    if heroFeature and Server.HeroServer:IsHeroUserSelectable(item.id) and Server.ArmedForceServer:CheckIsFitCurArmRule(item.id, ESlotType.Hero) then
      local armId = heroFeature:GetArmId()
      declare_if_nil(mapArmId2HeroGidList, armId, {})
      table.insert(mapArmId2HeroGidList[armId], item.gid)
    end
  end
  Module.ArmedForce.Field:SetMPMapArmId2HeroGidList(mapArmId2HeroGidList)
end

function ArmedForceDataLogic.GenMeleeWeaponSkinInfoList()
  local tbMeleeWeaponSkin = Facade.TableManager:GetTable("WeaponSkin/MeleeWeaponSkinDataTable")
  local mapMeleeId2SkinInfoList = {}
  local meleeSkinCollectionsAll = Server.CollectionServer:GetAllMeleeSkins()
  loginfo("[ MeleeWeapon Debug ] 从藏品初始化皮肤列表 开始！")
  for meleeSkinId, collectionItem in pairs(meleeSkinCollectionsAll) do
    local skinWeaponRow = tbMeleeWeaponSkin[meleeSkinId]
    if skinWeaponRow then
      local weaponId = skinWeaponRow.MeleeWeaponID
      declare_if_nil(mapMeleeId2SkinInfoList, weaponId, {})
      local bUnlock = Server.CollectionServer:IsOwnedMeleeSkin(meleeSkinId)
      local meleeSkinInfo = {
        meleeSkinId = meleeSkinId,
        meleeWeaponId = weaponId,
        skinAppearanceId = skinWeaponRow.SkinApperaranceId,
        bUnlock = bUnlock
      }
      table.insert(mapMeleeId2SkinInfoList[weaponId], meleeSkinInfo)
      loginfo("[ MeleeWeapon Debug ] 从藏品初始化皮肤列表, 皮肤id:, ", meleeSkinId, "武器id:", weaponId, "是否已解锁:", bUnlock)
    end
  end
  loginfo("[ MeleeWeapon Debug ] 从藏品初始化皮肤列表 结束！")
  Module.ArmedForce.Field:SetMapMeleeId2SkinInfoList(mapMeleeId2SkinInfoList)
end

function ArmedForceDataLogic.HandleCID2MeleeWeaponProcess(meleeSkinId, slotGroupId)
  meleeSkinId = tonumber(meleeSkinId)
  if meleeSkinId ~= 0 then
    if Server.CollectionServer:IsOwnedMeleeSkin(meleeSkinId) then
      local targetSlotType = slotGroupId == ESlotGroup.MPApply and ESlotType.MP_MeleeWeapon or ESlotType.MeleeWeapon
      local fromStr = slotGroupId == ESlotGroup.MPApply and "MP" or "SOL"
      local iterator = slotGroupId == ESlotGroup.MPApply and Server.InventoryServer:GetItemsIterator(slotGroupId) or Server.InventoryServer:GetSOLMeleeWeaponItemsIterator()
      for _, findItem in iterator, nil, nil do
        local weaponFeature = findItem:GetFeature(EFeatureType.Weapon)
        if weaponFeature and weaponFeature:IsMeleeWeapon() then
          local findMeleeSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(findItem:GetRawPropInfo())
          if findMeleeSkinId == meleeSkinId then
            if slotGroupId == ESlotGroup.MPApply then
              local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
              Server.ArmedForceServer:DoSaveMPAllPresetItemByBagIdAndSlotTypeReq(expertBagId, targetSlotType, findItem)
              return true
            else
              local targetSlot = Server.InventoryServer:GetSlot(targetSlotType)
              ItemOperaTool.DoPlaceMeleeWeaponItem(findItem, targetSlot, false)
              return true
            end
          else
            logerror(string.format("ArmedForceDataLogic.HandleCID2MeleeWeaponProcess findMeleeSkinId:%s ~= meleeSkinId:%s ", findMeleeSkinId, meleeSkinId))
          end
        end
      end
    else
      logerror("ArmedForceDataLogic.HandleCID2MeleeWeaponProcess meleeSkinId IsOwnedMeleeSkin == false", meleeSkinId)
    end
  else
    logerror("ArmedForceDataLogic.HandleCID2MeleeWeaponProcess meleeSkinId error", slotGroupId, meleeSkinId)
  end
  Server.ArmedForceServer:TryCompareLocalMeleeWeaponVer()
  Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
  return false
end

function ArmedForceDataLogic.CheckCID2MeleeWeaponIsEquipedProcess(meleeSkinId, slotGroupId)
  meleeSkinId = tonumber(meleeSkinId)
  if meleeSkinId ~= 0 then
    if Server.CollectionServer:IsOwnedMeleeSkin(meleeSkinId) then
      local targetSlotType = slotGroupId == ESlotGroup.MPApply and ESlotType.MP_MeleeWeapon or ESlotType.MeleeWeapon
      local fromStr = slotGroupId == ESlotGroup.MPApply and "MP" or "SOL"
      local iterator = slotGroupId == ESlotGroup.MPApply and Server.InventoryServer:GetItemsIterator(slotGroupId) or Server.InventoryServer:GetSOLMeleeWeaponItemsIterator()
      for _, findItem in iterator, nil, nil do
        local weaponFeature = findItem:GetFeature(EFeatureType.Weapon)
        if weaponFeature and weaponFeature:IsMeleeWeapon() then
          local findMeleeSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(findItem:GetRawPropInfo())
          if findMeleeSkinId == meleeSkinId then
            if slotGroupId == ESlotGroup.MPApply then
              return findItem:IsEquipped()
            else
              local secondarySlot = Server.InventoryServer:GetSlot(targetSlotType)
              local meleeItem = secondarySlot:GetEquipItem()
              return meleeItem and meleeItem.id == findItem.id
            end
          else
            logerror(string.format("ArmedForceDataLogic.CheckCID2MeleeWeaponIsEquipedProcess findMeleeSkinId:%s ~= meleeSkinId:%s ", findMeleeSkinId, meleeSkinId))
          end
        end
      end
    else
      logerror("ArmedForceDataLogic.CheckCID2MeleeWeaponIsEquipedProcess meleeSkinId IsOwnedMeleeSkin == false", meleeSkinId)
    end
  else
    logerror("ArmedForceDataLogic.CheckCID2MeleeWeaponIsEquipedProcess meleeSkinId error", slotGroupId, meleeSkinId)
  end
  return false
end

function ArmedForceDataLogic.GenEquipmentCheckTable()
  local completeEquipmentCheckConfig = Module.ArmedForce.Config.CompleteEquipmentCheckConfig
  local completeEquipmentCheckData = {}
  for key, row in pairs(completeEquipmentCheckConfig) do
    local checkMainType = row.CheckMainType
    local checkSubType = row.CheckSubType
    local checkData = {
      key = tonumber(key),
      switch = row.Switch,
      checkMainType = row.CheckMainType,
      checkSubType = row.CheckSubType,
      checkValue = row.CheckValue,
      matchModeIDList = row.MatchModeIDList,
      abnormalDesc = row.AbnormalDesc
    }
    declare_if_nil(completeEquipmentCheckData, checkMainType, {})
    completeEquipmentCheckData[checkMainType][checkSubType] = checkData
  end
  Module.ArmedForce.Field:SetEquipmentCheckData(completeEquipmentCheckData)
end

function ArmedForceDataLogic.InitCellV2ItemView(owner, initNum)
  local cellV2ItemViewUIInsPool = {}
  for i = 1, initNum do
    local itemView = ArmedForceDataLogic.CreateCellV2ItemView(owner)
    table.insert(cellV2ItemViewUIInsPool, itemView)
  end
  Module.ArmedForce.Field:InitCellV2ItemViewUIInsPool(cellV2ItemViewUIInsPool)
end

function ArmedForceDataLogic.CreateCellV2ItemView(owner)
  local itemView
  if IsHD() then
    itemView = Module.CommonWidget:CreateIVCommonItemTemplateBindOwnerBySize(owner, 664, 216)
  else
    itemView = Module.CommonWidget:CreateIVCommonItemTemplateBindOwnerBySize(owner, 568, 264)
  end
  itemView:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ShopItemView)
  local iconTextNameComp = itemView:FindOrAdd(EComp.TopLeftNewTag, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  local iconTextPriceComp = itemView:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  local iconTextPriceComp2 = itemView:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
  local maskLockComp = itemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
  local dispensingComp = itemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVDispensingComponent, EIVSlotPos.TopRight, EIVCompOrder.High)
  itemView:EnableComponent(EComp.TopRightIconText, false)
  itemView:SetPosOrder(EIVSlotPos.TopRight, EIVCompOrder.High)
  if not IsHD() then
    itemView:SetCppValue("bPreciseClick", true)
  end
  return itemView
end

function ArmedForceDataLogic.InitArmedForceGoodsId()
  local goodsIdList = {}
  for propSlotId, slotConfig in pairs(SlotConfig.AllSlotConfigs) do
    if propSlotId > ESlotType.GoodsStart and propSlotId < ESlotType.GoodsEnd and propSlotId ~= ESlotType.GoodsWeapon then
      local allPrefixs = slotConfig:GetItemIdPrefixs()
      for _, id in ipairs(allPrefixs) do
        if string.len(id) == 11 then
          if propSlotId == ESlotType.GoodsPreset then
            local presetRow = UGunPresetTableManager.Get():GetGunByItemId(id)
            local recId = presetRow.RecId
            goodsIdList[recId] = recId
          else
            goodsIdList[id] = id
          end
        end
      end
    end
  end
  Module.ArmedForce.Field:SetArmedForceGoodsIdList(table.keys(goodsIdList))
end

function ArmedForceDataLogic.ArmedForceGoodsLateUpDate()
  local armedForceGoodsIdList = Module.ArmedForce.Field:GetArmedForceGoodsIdList()
  local length = #armedForceGoodsIdList
  local curLength = Module.ArmedForce.Field:GetArmedForceGoodsCount()
  if length > curLength then
    for i = curLength + 1, curLength + 2 do
      local id = armedForceGoodsIdList[i]
      if id then
        Module.ArmedForce.Field:AddMapArmedForceGoods(id)
      end
      if i > length then
        break
      end
    end
  else
    loginfo("ArmedForceDataLogic.ArmedForceGoodsLateUpDate 生成goods 全部完成", length)
    Module.ArmedForce:RemoveSelfTick()
  end
end

function ArmedForceDataLogic.AnalyzeStartMatchingArmedForceData()
  local groupId = ESlotGroup.Player
  local mainWeaponItem = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, groupId):GetEquipItem()
  local mainWeaponValue = mainWeaponItem and Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(mainWeaponItem) or 0
  local secondWeaponItem = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight, groupId):GetEquipItem()
  local secondWeaponValue = secondWeaponItem and Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(secondWeaponItem) or 0
  local breastPlateItem = Server.InventoryServer:GetSlot(ESlotType.BreastPlate, groupId):GetEquipItem()
  local breastplateLvl = breastPlateItem and ItemConfigTool.GetItemQuality(breastPlateItem.id) or 0
  local helmetItem = Server.InventoryServer:GetSlot(ESlotType.Helmet, groupId):GetEquipItem()
  local helmetLvl = helmetItem and ItemConfigTool.GetItemQuality(helmetItem.id) or 0
  local bagItem = Server.InventoryServer:GetSlot(ESlotType.Bag, groupId):GetEquipItem()
  local bagLvl = bagItem and ItemConfigTool.GetItemQuality(bagItem.id) or 0
  local chesthangingItem = Server.InventoryServer:GetSlot(ESlotType.ChestHanging, groupId):GetEquipItem()
  local chesthangingLvl = chesthangingItem and ItemConfigTool.GetItemQuality(chesthangingItem.id) or 0
  local mapMedicineType, mapBulletQuality = ArmedForceDataLogic._AnalyzeContainerItems(groupId)
  local carryMedicineTypeStrs = ArmedForceDataLogic.GenCarryMedicineTypeStrs(mapMedicineType)
  local carryBulletLevelStr = ArmedForceDataLogic.GenCarryBulletLevelStr(mapBulletQuality)
  LogAnalysisTool.DoSendPresetMatchBeginFlowLog(mainWeaponValue, secondWeaponValue, breastplateLvl, helmetLvl, bagLvl, chesthangingLvl, carryMedicineTypeStrs, carryBulletLevelStr)
end

function ArmedForceDataLogic._AnalyzeContainerItems(groupId)
  local mapMedicineType = {}
  local mapBulletQuality = {}
  
  local function fAnalyzeSlotItems(itemList)
    if itemList then
      for _, item in pairs(itemList) do
        if item.itemMainType == EItemType.Medicine then
          local healthFeature = item:GetFeature(EFeatureType.Health)
          if healthFeature and healthFeature.medicineType then
            declare_if_nil(mapMedicineType, healthFeature.medicineType, {})
            declare_if_nil(mapMedicineType[healthFeature.medicineType], item.id, 0)
            mapMedicineType[healthFeature.medicineType][item.id] = mapMedicineType[healthFeature.medicineType][item.id] + item.num
          end
        elseif item.itemMainType == EItemType.Bullet then
          local quality = ItemConfigTool.GetItemQuality(item.id)
          declare_if_nil(mapBulletQuality, quality, 0)
          mapBulletQuality[quality] = mapBulletQuality[quality] + item.num
        end
      end
    end
  end
  
  local analyzeSlotTypeList = {
    ESlotType.BagSpaceContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.BulletLeft,
    ESlotType.BulletRight
  }
  local containerSlot, itemList
  for _, analyzeSlotType in ipairs(analyzeSlotTypeList) do
    containerSlot = Server.InventoryServer:GetSlot(analyzeSlotType, groupId)
    itemList = containerSlot:GetItems()
    fAnalyzeSlotItems(itemList)
  end
  return mapMedicineType, mapBulletQuality
end

function ArmedForceDataLogic.GenCarryMedicineTypeStrs(mapMedicineType)
  local carryMedicineTypeStrs = {}
  for medicineType, Id2Nums in pairs(mapMedicineType) do
    local typeMedicineCombinedTable = {}
    for id, num in pairs(Id2Nums) do
      table.insert(typeMedicineCombinedTable, id .. ":" .. num)
    end
    carryMedicineTypeStrs[medicineType] = table.concat(typeMedicineCombinedTable, ";")
  end
  return carryMedicineTypeStrs
end

function ArmedForceDataLogic.GenCarryBulletLevelStr(mapBulletQuality)
  local carryBulletLevelStr
  local levelBulletCombinedTable = {}
  for quality, num in pairs(mapBulletQuality) do
    table.insert(levelBulletCombinedTable, quality .. ":" .. num)
  end
  carryBulletLevelStr = table.concat(levelBulletCombinedTable, ";")
  return carryBulletLevelStr
end

function ArmedForceDataLogic.GenRentalTable()
  local rentalPriceTable = Module.ArmedForce.Config.equipmentPresetPriceDataTable
  local rentalDataPriceTable = {}
  for _, row in pairs(rentalPriceTable) do
    local typeID = row.TypeID
    local presetID = row.PresetID
    local planKey = string.format("%s_%s", tostring(typeID), tostring(presetID))
    rentalDataPriceTable[planKey] = row.PresetPrice
  end
  local rentalTable = Module.ArmedForce.Config.equipmentPresetDataTable
  local rentalDataTable = {}
  for _, row in pairs(rentalTable) do
    local typeID = row.TypeID
    local presetID = row.PresetID
    local position = row.Position
    local planKey = string.format("%s_%s", tostring(typeID), tostring(presetID))
    if not rentalDataTable[planKey] then
      rentalDataTable[planKey] = {
        typeID = typeID,
        presetID = presetID,
        presetTitle = row.PresetTitle,
        consumableID = row.ConsumableID,
        refreshPrice = row.RefreshPrice,
        presetPrice = rentalDataPriceTable[planKey] or 0,
        itemDataList = {}
      }
    end
    declare_if_nil(rentalDataTable[planKey].itemDataList, position, {})
    table.insert(rentalDataTable[planKey].itemDataList[position], {
      key = row.Key,
      id = row.ItemId,
      num = row.ItemNum,
      position = position
    })
  end
  for key, rentalData in pairs(rentalDataTable) do
    for pos, itemDatas in pairs(rentalData.itemDataList) do
      table.sort(itemDatas, function(a, b)
        return a.key < b.key
      end)
    end
  end
  Module.ArmedForce.Field:SetRentalDataTable(rentalDataTable)
end

function ArmedForceDataLogic.FindSOLEventRow(solEventId)
  loginfo("ArmedForceDataLogic.FindSOLEventRow", solEventId)
  return Module.ArmedForce.Config.SOLEventDynamicQuestLevelConfigTable[solEventId]
end

function ArmedForceDataLogic.FindMediaResRow(mediaName)
  loginfo("ArmedForceDataLogic.FindMediaResRow", mediaName)
  return Module.ArmedForce.Config.MediaResTable[mediaName]
end

function ArmedForceDataLogic.GenRaidBulletCheckTable()
  local raidBulletCheckTable = Module.ArmedForce.Config.RaidBulletCheckTable
  local raidBulletCheckDataTable = {}
  for _, row in pairs(raidBulletCheckTable) do
    local matchModeID = row.MatchModeID
    local weaponPrefixID = row.WeaponPrefixID
    local bulletNum = row.BulletNum
    declare_if_nil(raidBulletCheckDataTable, matchModeID, {})
    raidBulletCheckDataTable[matchModeID][weaponPrefixID] = tonumber(bulletNum)
  end
  Module.ArmedForce.Field:SetRaidBulletCheckDataTable(raidBulletCheckDataTable)
end

function ArmedForceDataLogic.GenTabListWithAll(fFliterCheckFunc)
  local weaponTabTxtList = {}
  local weaponImgPathList = {}
  local realWeaponTypeList = {}
  local txtList = ItemConfig.WeaponTabTxtList
  local imgList = ItemConfig.WeaponImgPathList
  if next(txtList) and next(imgList) then
    for idx, v in ipairs(txtList) do
      if fFliterCheckFunc(idx) then
        local weaponType = Module.ArmedForce.Config.TabWeaponTypeList[idx] or 0
        table.insert(weaponTabTxtList, txtList[idx])
        table.insert(weaponImgPathList, imgList[idx])
        table.insert(realWeaponTypeList, weaponType)
      end
    end
  end
  return weaponTabTxtList, weaponImgPathList, realWeaponTypeList
end

function ArmedForceDataLogic.TryGetHeroId4GunMPProcess(itemId, slotType)
  if itemId == nil then
    return nil
  end
  if slotType and Server.ArmedForceServer:CheckIsFitCurMPArmRule(itemId, slotType) then
    local curUsedHeroId = Server.HeroServer:GetCurUsedHeroId()
    return curUsedHeroId
  end
  local fitExpertIdList = Server.InventoryServer:GetMPFitExpertIdListByItemId(itemId)
  for idx, fitExpertId in ipairs(fitExpertIdList) do
    local firstHeroId = Server.HeroServer:GetFirstHeroIdByExpertId(fitExpertId)
    if firstHeroId and Server.HeroServer:IsCanUseHero(firstHeroId) then
      loginfo("[ TempHeroId ] ArmedForceDataLogic.TryGetHeroId4GunMPProcess - Find Gun Match ExpertId FirstHeroID - Owning", itemId, firstHeroId)
      return firstHeroId
    end
    local heroIdList = Server.HeroServer:GetHeroIdListByExpertId(fitExpertId)
    for key, findHeroId in ipairs(heroIdList) do
      if Server.HeroServer:IsCanUseHero(findHeroId) then
        loginfo("[ TempHeroId ] ArmedForceDataLogic.TryGetHeroId4GunMPProcess - Find Gun Match ExpertId HeroID - CanUse ", itemId, findHeroId)
        return findHeroId
      end
    end
  end
  return nil
end

function ArmedForceDataLogic.TryUseHeroIdAfterGunAssemblyMPProcess(toUseHeroId)
  local bResult = false
  toUseHeroId = tostring(toUseHeroId)
  local curUsedHeroId = Server.HeroServer:GetCurUsedHeroId()
  if toUseHeroId and toUseHeroId ~= curUsedHeroId and Server.HeroServer:IsCanUseHero(toUseHeroId) then
    loginfo("[ TempHeroId ] ArmedForceDataLogic.TryUseHeroIdAfterGunAssemblyMPProcess - Use After Gun Match ExpertId FirstHeroID", toUseHeroId)
    Module.Hero:UseHeroById(toUseHeroId)
    bResult = true
  end
  if not bResult then
    local curShowHeroId = Module.Hero:GetCurShowHeroId()
    if curShowHeroId == nil or not Server.HeroServer:IsCanUseHero(toUseHeroId) then
      local curUsedHeroId = Server.HeroServer:GetCurUsedHeroId()
      curUsedHeroId = tostring(curUsedHeroId)
      if curUsedHeroId ~= curShowHeroId then
        loginfo("[ TempHeroId ] ArmedForceDataLogic.TryUseHeroIdAfterGunAssemblyMPProcess - Reset To CurUsed", curUsedHeroId)
        Module.Hero:ResetShowHeroId()
      end
    end
  end
  return bResult
end

return ArmedForceDataLogic
