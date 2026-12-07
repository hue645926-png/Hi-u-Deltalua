-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.InventoryStruct.SlotConfig
-- Debug source: @SlotConfig.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/InventoryStruct/SlotConfig.lua
-- Native chunk: module_bytecode/000072_SlotConfig.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local SlotConfig = class("SlotConfig", LuaObject)
SlotConfig.ITEM_ID_LENGTH = 11
SlotConfig.DEFAULT_ALL_INDEX = 0

function SlotConfig:Ctor(slotType, name)
  self.slotType = slotType
  self.name = name or "Default Name"
  self._itemBatches = {}
  self._itemIgnoreBatches = {}
end

function SlotConfig:AddAll()
  local singleBatch = {}
  singleBatch.prefix = 0
  singleBatch.start = 0
  singleBatch.stop = 888888888888
  self._itemBatches[SlotConfig.DEFAULT_ALL_INDEX] = {singleBatch}
  return self
end

function SlotConfig:AddBatch(startPrefix, endPrefix, subTypeIndex, bIsIgnore)
  if startPrefix == nil or endPrefix == nil then
    return
  end
  local target
  if bIsIgnore then
    target = self._itemIgnoreBatches
  else
    target = self._itemBatches
  end
  local singleBatch = {}
  singleBatch.prefix = startPrefix
  local startPrefixLength = string.len(tostring(startPrefix))
  singleBatch.start = startPrefix * 10 ^ (SlotConfig.ITEM_ID_LENGTH - startPrefixLength)
  local endPrefixLength = string.len(tostring(endPrefix))
  singleBatch.stop = (endPrefix + 1) * 10 ^ (SlotConfig.ITEM_ID_LENGTH - endPrefixLength) - 1
  if subTypeIndex and subTypeIndex ~= 0 then
    if target[subTypeIndex] then
      table.insert(target[subTypeIndex], singleBatch)
    else
      target[subTypeIndex] = {singleBatch}
    end
  end
  if target[SlotConfig.DEFAULT_ALL_INDEX] then
    table.insert(target[SlotConfig.DEFAULT_ALL_INDEX], singleBatch)
  else
    target[SlotConfig.DEFAULT_ALL_INDEX] = {singleBatch}
  end
  return self
end

function SlotConfig:AddSingle(itemPrefix, subTypeIndex, bIsIgnore)
  return self:AddBatch(itemPrefix, itemPrefix, subTypeIndex, bIsIgnore)
end

function SlotConfig:IsEquipSlot()
  return self.slotType > ESlotType.EquipmentStart and self.slotType < ESlotType.EquipmentEnd or self.slotType > ESlotType.MP_Begin and self.slotType < ESlotType.MP_End or self.slotType == ESlotType.BulletLeft or self.slotType == ESlotType.BulletRight
end

function SlotConfig:IsExtendSlot()
  return self.slotType > ESlotType.ExtensionStart and self.slotType < ESlotType.ExtensionEnd
end

function SlotConfig:IsExtContainerSlot()
  return self.slotType > ESlotType.DepositoryStart and self.slotType < ESlotType.DepositoryEnd
end

function SlotConfig:IsVipExtSlot()
  return self.slotType == ESlotType.ExtensionVIP
end

function SlotConfig:IsEquipableSlot()
  return self:IsEquipSlot() or self.slotType == ESlotType.Goupai or self:IsExtendSlot() or self.slotType == ESlotType.Medicine
end

function SlotConfig:IsMedicineSlot()
  return self.slotType == ESlotType.Medicine
end

function SlotConfig:IsWeaponSlot()
  return self.slotType >= ESlotType.MainWeaponLeft and self.slotType <= ESlotType.Pistrol or self.slotType >= ESlotType.PVEMainWeaponLeft and self.slotType <= ESlotType.PVEMainWeaponRight or self.slotType >= ESlotType.MP_MainWeapon and self.slotType <= ESlotType.MP_MeleeWeapon
end

function SlotConfig:IsMainWeaponSlot()
  return self.slotType >= ESlotType.MainWeaponLeft and self.slotType <= ESlotType.MainWeaponRight or self.slotType >= ESlotType.PVEMainWeaponLeft and self.slotType <= ESlotType.PVEMainWeaponRight or self.slotType >= ESlotType.MP_MainWeapon and self.slotType <= ESlotType.MP_SecondaryWeapon
end

function SlotConfig:IsSOLWeaponSlot()
  return self.slotType >= ESlotType.MainWeaponLeft and self.slotType <= ESlotType.MainWeaponRight
end

function SlotConfig:IsSOLMeleeWeaponSlot()
  return self.slotType == ESlotType.MeleeWeapon
end

function SlotConfig:IsMpMeleeWeaponSlot()
  return self.slotType == ESlotType.MP_MeleeWeapon
end

function SlotConfig:IsPVEWeaponSlot()
  return self.slotType >= ESlotType.PVEMainWeaponLeft and self.slotType <= ESlotType.PVEMainWeaponRight
end

function SlotConfig:IsMPWeaponSlot()
  return self.slotType >= ESlotType.MP_MainWeapon and self.slotType <= ESlotType.MP_MeleeWeapon
end

function SlotConfig:IsBulletSlot()
  return self.slotType == ESlotType.BulletLeft or self.slotType == ESlotType.BulletRight
end

function SlotConfig:IsPistrolSlot()
  return self.slotType == ESlotType.Pistrol
end

function SlotConfig:IsEquipmentSlot()
  return self.slotType == ESlotType.Helmet or self.slotType == ESlotType.BreastPlate
end

function SlotConfig:IsEquipContainerSlot()
  return self.slotType >= ESlotType.ChestHanging and self.slotType <= ESlotType.SafeBox or self.slotType == ESlotType.KeyChain
end

function SlotConfig:IsEquipChestAndBagSlot()
  return self.slotType == ESlotType.ChestHanging or self.slotType == ESlotType.Bag
end

function SlotConfig:IsEquipSafeBoxAndKeyChain()
  return self.slotType == ESlotType.SafeBox or self.slotType == ESlotType.KeyChain
end

function SlotConfig:IsEquipment()
  return self:IsEquipmentSlot() or self:IsEquipContainerSlot()
end

function SlotConfig:IsDepositorySlot()
  return self.slotType > ESlotType.DepositoryStart and self.slotType < ESlotType.DepositoryEnd or self:IsVipContainerSlot()
end

function SlotConfig:IsVipContainerSlot()
  return self.slotType == ESlotType.VipDepositContainer
end

function SlotConfig:IsGameNearbySlot()
  return self.slotType >= ESlotType.NearbyPickups and self.slotType <= ESlotType.NearbyContainer
end

function SlotConfig:IsKeyContainerSlot()
  return self.slotType == ESlotType.KeyChainContainer
end

function SlotConfig:IsSafeBoxContainerSlot()
  return self.slotType == ESlotType.SafeBoxContainer
end

function SlotConfig:IsContainerSlot()
  return self.slotType >= ESlotType.ContainerStart and self.slotType <= ESlotType.ContainerEnd
end

function SlotConfig:CheckItemFit(itemId)
  for k, batches in pairs(self._itemIgnoreBatches) do
    for kk, batch in ipairs(batches) do
      if itemId >= batch.start and itemId <= batch.stop then
        return false
      end
    end
  end
  for k, batches in pairs(self._itemBatches) do
    for kk, batch in ipairs(batches) do
      if itemId >= batch.start and itemId <= batch.stop then
        return true
      end
    end
  end
  return false
end

function SlotConfig:CheckItemQualityFit(qualityID)
  if not qualityID then
    return
  end
  return table.contains(self._itemQualityBatches, tostring(qualityID))
end

function SlotConfig:InitBatches(propTypesStr, ignorePropTypesStr, qualityListStr)
  self:ClearItemBatches()
  self:ClearQualityBatches()
  if propTypesStr and type(propTypesStr) == "string" then
    propTypesStr = string.gsub(propTypesStr, "%(", "")
    propTypesStr = string.gsub(propTypesStr, "%)", "")
    local types = StringUtil.StringSplit(propTypesStr, ",")
    for i, type in ipairs(types) do
      type = tonumber(type)
      if type == -1 then
        self:AddAll()
      else
        self:AddSingle(type, nil, false)
      end
    end
  end
  if ignorePropTypesStr and type(ignorePropTypesStr) == "string" then
    ignorePropTypesStr = string.gsub(ignorePropTypesStr, "%(", "")
    ignorePropTypesStr = string.gsub(ignorePropTypesStr, "%)", "")
    local types = StringUtil.StringSplit(ignorePropTypesStr, ",")
    for i, type in ipairs(types) do
      type = tonumber(type)
      self:AddSingle(type, nil, true)
    end
  end
  if qualityListStr and type(qualityListStr) == "string" then
    qualityListStr = string.gsub(qualityListStr, "%(", "")
    qualityListStr = string.gsub(qualityListStr, "%)", "")
    self._itemQualityBatches = StringUtil.StringSplit(qualityListStr, ",")
  end
end

function SlotConfig:GetItemBatches()
  return self._itemBatches
end

function SlotConfig:ClearItemBatches()
  self._itemBatches = {}
  self._itemIgnoreBatches = {}
end

function SlotConfig:ClearQualityBatches()
  self._itemQualityBatches = {}
end

function SlotConfig:AddSlotSubTypeList(propId, types)
  if self.SlotSubTypeList == nil then
    self.SlotSubTypeList = {}
  end
  self.SlotSubTypeList[propId] = types
end

function SlotConfig:GetSlotSubTypeList()
  return self.SlotSubTypeList or {}
end

function SlotConfig:GetItemIdPrefixs(subTypeIndex)
  local ret = {}
  if self.bHasSubTab and subTypeIndex then
    local batches = self._itemBatches[subTypeIndex]
    if batches then
      for k, batch in ipairs(batches) do
        table.insert(ret, batch.prefix)
      end
    end
  else
    for k, Batches in pairs(self._itemBatches) do
      for kk, Batch in ipairs(Batches) do
        table.insert(ret, Batch.prefix)
      end
    end
  end
  return ret
end

SlotConfig.AllSlotConfigs = {}
SlotConfig.AllChallengeSlotConfigs = {}

local function InitSlotSubConfig(slotConfig)
  local propSlotSubConfig = Facade.TableManager:GetTable("PropSlotSubConfig")
  for propSubId, propSubInfo in pairs(propSlotSubConfig) do
    local propId, subIndex = StringUtil.Split(propSubId, "_")
    propId = tonumber(propId)
    subIndex = tonumber(subIndex)
    if slotConfig.slotType == propId and propSubInfo.PagePropTypes and type(propSubInfo.PagePropTypes) == "string" then
      local types = StringUtil.StringSplit(propSubInfo.PagePropTypes, ",")
      for i, type in ipairs(types) do
        slotConfig:AddSingle(tonumber(type), subIndex, false)
      end
      slotConfig:AddSlotSubTypeList(propSubId, types)
      if not slotConfig.MapIndex2Name then
        slotConfig.MapIndex2Name = {}
      end
      slotConfig.MapIndex2Name[propId] = propSubInfo.DisplayName
    end
  end
end

local function InitSlotConfig()
  local propSlotConfig = Facade.TableManager:GetTable("PropSlotConfig")
  for propId, propInfo in pairs(propSlotConfig) do
    propId = tonumber(propId)
    local slotConfig = SlotConfig:New(propId, propInfo.DisplayName)
    slotConfig.Length = propInfo.PageLength
    slotConfig.Width = propInfo.PageWidth
    slotConfig:InitBatches(propInfo.PagePropTypes, propInfo.IgnorePropTypes)
    slotConfig.bHasSubTab = propInfo.bHasSubTab
    if propInfo.bHasSubTab then
      InitSlotSubConfig(slotConfig)
    end
    slotConfig.AllSlotConfigs[propId] = slotConfig
  end
end

local function InitSOLChallengeSlotConfig()
  local propSlotConfig = Facade.TableManager:GetTable("SOLChallengePropSlotConfig")
  for propId, propInfo in pairs(propSlotConfig) do
    propId = tonumber(propId)
    local slotConfig = SlotConfig:New(propId, propInfo.DisplayName)
    slotConfig.Length = propInfo.PageLength
    slotConfig.Width = propInfo.PageWidth
    slotConfig:InitBatches(propInfo.PagePropTypes, propInfo.IgnorePropTypes)
    slotConfig.bHasSubTab = propInfo.bHasSubTab
    if propInfo.bHasSubTab then
      InitSlotSubConfig(slotConfig)
    end
    SlotConfig.AllChallengeSlotConfigs[propId] = slotConfig
  end
end

InitSlotConfig()
InitSOLChallengeSlotConfig()

function SlotConfig.GetSlotConfigByType(slotType)
  slotType = setdefault(slotType, -1)
  if not SlotConfig.AllSlotConfigs then
    SlotConfig.AllSlotConfigs = {}
    InitSlotConfig()
  end
  if slotType > ESlotType.DepositoryStart and slotType < ESlotType.DepositoryEnd then
    return SlotConfig.AllSlotConfigs[ESlotType.MainContainer]
  elseif slotType == ESlotType.VipDepositContainer then
    return SlotConfig.AllSlotConfigs[ESlotType.MainContainer]
  elseif slotType > ESlotType.ExtensionStart and slotType < ESlotType.ExtensionEnd then
    return SlotConfig.AllSlotConfigs[ESlotType.ExtensionDefault]
  else
    return SlotConfig.AllSlotConfigs[slotType]
  end
end

function SlotConfig.GetSOLChallengeConfigByType(slotType)
  slotType = setdefault(slotType, -1)
  if not SlotConfig.AllChallengeSlotConfigs then
    SlotConfig.AllChallengeSlotConfigs = {}
    InitSOLChallengeSlotConfig()
  end
  if slotType > ESlotType.DepositoryStart and slotType < ESlotType.DepositoryEnd then
    return SlotConfig.AllChallengeSlotConfigs[ESlotType.MainContainer]
  elseif slotType == ESlotType.VipDepositContainer then
    return SlotConfig.AllChallengeSlotConfigs[ESlotType.MainContainer]
  elseif slotType > ESlotType.ExtensionStart and slotType < ESlotType.ExtensionEnd then
    return SlotConfig.AllChallengeSlotConfigs[ESlotType.ExtensionDefault]
  else
    return SlotConfig.AllChallengeSlotConfigs[slotType]
  end
end

return SlotConfig
