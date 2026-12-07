-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.EquipmentFeature
-- Debug source: @EquipmentFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/EquipmentFeature.lua
-- Native chunk: module_bytecode/000076_EquipmentFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local EquipmentFeature = class("EquipmentFeature", FeatureBase)
local LOW_DURABILITY_PERCENT = 0.3
EquipmentFeature.MIN_CAN_REPAIR_DURABILITY = 10

function EquipmentFeature:Ctor()
  self._featureType = EFeatureType.Equipment
  self.originDurability = -1
  self.curDurability = 0.0
  self.maxDurability = 0.0
  self.maxDurabilityOriginal = 0
  self.totalCapacity = 0
  self.curArmorHealth = 0
  self.maxArmorHealth = 0
  self.materialText = ""
  self.maxArmorValue = 0
  self.ArmorLevel = 0
  self.ricochetText = ""
end

function EquipmentFeature:_DurabilityFormat()
  if self.curDurability and self.curDurability ~= 0 then
    self.curDurability = MathUtil.GetPreciseDecimal(self.curDurability, 1)
  end
  if self.maxDurability and self.maxDurability ~= 0 then
    self.maxDurability = MathUtil.GetPreciseDecimal(self.maxDurability, 1)
  end
end

function EquipmentFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  self:_InitFromEquipmentTable(id)
  self:_InitFromPermissionItemTable(self._id)
end

function EquipmentFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
  self:_InitFromEquipmentTable(self._id)
  local _data = Server.SettlementServer:GetCachedSOLData()
  local durabilityGidMap = _data and _data:CarryOutHealthList()
  if durabilityGidMap then
    for _, v in pairs(durabilityGidMap) do
      if v.prop.gid == self._gid then
        self.originDurability = v.origin_health
      end
    end
  end
  self.curDurability = propData.health or self.curDurability
  self.maxDurability = propData.health_max or self.maxDurability
  self:UpdateArmorInfo()
  self.curArmorHealth = self.maxArmorValue
  if self:IsKeyChain() or self:IsSafeBox() then
    self._expireTimes = propData.expire_timestamp
  end
  self:_DurabilityFormat()
end

function EquipmentFeature:InitFromCppInfo(cppInfo)
  FeatureBase.InitFromCppInfo(self, cppInfo)
  self:_InitFromEquipmentTable(self._id)
  if cppInfo then
    self.curDurability = cppInfo.ItemDurability or 0.0
    self.maxDurability = cppInfo.ItemDurabilityMax or 0.0
    self.curArmorHealth = math.floor(cppInfo.ItemArmorHealth) or 0
    self.maxArmorHealth = math.floor(cppInfo.ItemArmorHealthMax) or 0
  end
  self:UpdateArmorInfo()
  self:_DurabilityFormat()
end

function EquipmentFeature:IsDamaged()
  if self._itemSubType == EEquipmentType.BreastPlate then
    local bodyArmorInfo = ItemConfigTool.GetBodyArmorFunctionById(self._id)
    if bodyArmorInfo and self.curDurability <= bodyArmorInfo.MaxDurability * bodyArmorInfo.DamagedDurabilityRate then
      return true
    end
  elseif self._itemSubType == EEquipmentType.Helmet then
    local helmetArmorInfo = ItemConfigTool.GetHelmetArmorFunctionById(self._id)
    if helmetArmorInfo and self.curDurability <= helmetArmorInfo.MaxDurability * helmetArmorInfo.DamagedDurabilityRate then
      return true
    end
  end
  return false
end

function EquipmentFeature:IsCantRepair()
  if self._itemSubType == EEquipmentType.BreastPlate then
    local bodyArmorInfo = ItemConfigTool.GetBodyArmorFunctionById(self._id)
    if bodyArmorInfo and self.maxDurability <= bodyArmorInfo.MaxDurability * bodyArmorInfo.DamagedDurabilityRate then
      return true
    end
  elseif self._itemSubType == EEquipmentType.Helmet then
    local helmetArmorInfo = ItemConfigTool.GetHelmetArmorFunctionById(self._id)
    if helmetArmorInfo and self.maxDurability <= helmetArmorInfo.MaxDurability * helmetArmorInfo.DamagedDurabilityRate then
      return true
    end
  end
  return false
end

function EquipmentFeature:UpdateArmorInfo()
  if self._itemSubType == EEquipmentType.BreastPlate then
    local bodyArmorInfo = ItemConfigTool.GetBodyArmorFunctionById(self._id)
    if self:IsDamaged() and bodyArmorInfo then
      self.ArmorLevel = bodyArmorInfo.DamageArmorLevel
      self.maxArmorValue = bodyArmorInfo.DamageMaxArmorValue
      self.maxArmorHealth = self.maxArmorValue
    end
  elseif self._itemSubType == EEquipmentType.Helmet then
    local helmetArmorInfo = ItemConfigTool.GetHelmetArmorFunctionById(self._id)
    if self:IsDamaged() and helmetArmorInfo then
      self.ArmorLevel = helmetArmorInfo.DamageArmorLevel
      self.headDamagesReduction = helmetArmorInfo.DamageHeadDamagesReduction
    end
  end
  if self.curDurability == 0 then
    self.headDamagesReduction = 0
    self.curArmorHealth = 0
    self.maxArmorHealth = 0
    self.maxArmorValue = 0
  end
end

function EquipmentFeature:_InitFromEquipmentTable(id)
  self.protectionBones = {}
  self.protectionPartText = ""
  self.baseProtectionPartText = ""
  self.speedReduction = 0
  self.gainEquipPosLength = 0
  self.gainEquipPosWidth = 0
  self.totalCapacity = 0
  self.bagCapacityExtension = 0
  self.headDamagesReduction = 0
  if self._itemSubType == EEquipmentType.BreastPlate then
    local bodyArmorInfo = ItemConfigTool.GetBodyArmorFunctionById(id)
    if bodyArmorInfo then
      self.maxArmorValue = bodyArmorInfo.MaxArmorValue
      self.curArmorHealth = self.maxArmorValue
      self.maxArmorHealth = self.maxArmorValue
      self.materialText = bodyArmorInfo.MaterialText
      self.curDurability = bodyArmorInfo.MaxDurability
      self.maxDurability = bodyArmorInfo.MaxDurability
      self.maxDurabilityOriginal = bodyArmorInfo.MaxDurability
      self.protectionPartText = bodyArmorInfo.ProtectionPartText
      self.baseProtectionPartText = bodyArmorInfo.BaseProtectionPartText
      self.ArmorLevel = bodyArmorInfo.ArmorLevel
      self.durabilityReduction = bodyArmorInfo.DurabilityReductionRepair
      self.repairPricePer = bodyArmorInfo.RepairPricePerDurability
      self.baseRepairPrice = bodyArmorInfo.BaseRepairPrice
      self.damagedDurability = bodyArmorInfo.DamagedDurabilityRate
    else
      self.maxArmorValue = 0
      self.curArmorHealth = 0
      self.maxArmorHealth = 0
      self.materialText = ""
      self.curDurability = 0.0
      self.maxDurability = 0.0
      self.maxDurabilityOriginal = 0
      self.protectionPartText = ""
      self.baseProtectionPartText = ""
      self.ArmorLevel = 0
      self.durabilityReduction = 0
      self.repairPricePer = 0
      self.baseRepairPrice = 0
      self.damagedDurability = 0
    end
  elseif self._itemSubType == EEquipmentType.Helmet then
    local helmetArmorInfo = ItemConfigTool.GetHelmetArmorFunctionById(id)
    if helmetArmorInfo then
      self.headDamagesReduction = helmetArmorInfo.HeadDamagesReduction
      self.ricochet = helmetArmorInfo.Ricochet
      self.ricochetDamage = helmetArmorInfo.RicochetDamage
      self.ricochetText = helmetArmorInfo.RicochetText
      self.soundReduction = helmetArmorInfo.SoundReduction
      self.soundReductionText = helmetArmorInfo.SoundReductionText
      self.materialText = helmetArmorInfo.MaterialText
      self.curDurability = helmetArmorInfo.MaxDurability
      self.maxDurability = helmetArmorInfo.MaxDurability
      self.maxDurabilityOriginal = helmetArmorInfo.MaxDurability
      self.protectionPartText = helmetArmorInfo.ProtectionPartText
      self.baseProtectionPartText = helmetArmorInfo.BaseProtectionPartText
      self.ArmorLevel = helmetArmorInfo.ArmorLevel
      self.durabilityReduction = helmetArmorInfo.DurabilityReductionRepair
      self.repairPricePer = helmetArmorInfo.RepairPricePerDurability
      self.baseRepairPrice = helmetArmorInfo.BaseRepairPrice
      self.damagedDurability = helmetArmorInfo.DamagedDurabilityRate
    else
      self.headDamagesReduction = 0
      self.ricochet = 0
      self.ricochetDamage = 0
      self.ricochetText = ""
      self.soundReduction = 0
      self.soundReductionText = ""
      self.materialText = ""
      self.curDurability = 0.0
      self.maxDurability = 0.0
      self.maxDurabilityOriginal = 0
      self.protectionPartText = ""
      self.baseProtectionPartText = ""
      self.ArmorLevel = 0
      self.durabilityReduction = 0
      self.repairPricePer = 0
      self.baseRepairPrice = 0
      self.damagedDurability = 0
    end
  else
    local spaceData = ItemBaseTool.GetSpaceDataByEquipmentId(id)
    if spaceData then
      self.gainEquipPosLength = spaceData.Length
      self.gainEquipPosWidth = spaceData.Height
      self.totalCapacity = spaceData.TotalCapacity
    end
    self.bagCapacityExtension = ItemHelperTool.GetBagCapacityExtendValue(id)
  end
  self:_DurabilityFormat()
end

function EquipmentFeature:_InitFromPermissionItemTable(id)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow == EGameFlowStageType.LobbyToGame or curGameFlow == EGameFlowStageType.Game then
    return
  end
  if self._itemSubType == EEquipmentType.SafeBox or self._itemSubType == EEquipmentType.KeyChain then
    local permissionInfoCfg = ItemHelperTool.FindPermissonInfo(id)
    if permissionInfoCfg then
      self._permissionId = permissionInfoCfg.ID
      self._permissionName = permissionInfoCfg.Name
      self._type = permissionInfoCfg.Type
      self._slot = permissionInfoCfg.Slot
      self._isValid = permissionInfoCfg.IsValid
      self._horizontalLength = permissionInfoCfg.HorizontalLength
      self._vertialLength = permissionInfoCfg.VerticalLengt
      self._totalLength = permissionInfoCfg.TotalLength
      self._price = permissionInfoCfg.Price
      self._externalItemNumber = permissionInfoCfg.ExternalItemNumber
      self.currencyType = permissionInfoCfg.Currency
      self._isFree = permissionInfoCfg.IsFree
      self._maxTime = permissionInfoCfg.MaxTime
      self._itemID = permissionInfoCfg.VirtualItemID
    end
  end
end

function EquipmentFeature:IsHelmet()
  return self._itemMainType == EItemType.Equipment and self._itemSubType == EEquipmentType.Helmet
end

function EquipmentFeature:IsBreastPlate()
  return self._itemMainType == EItemType.Equipment and self._itemSubType == EEquipmentType.BreastPlate
end

function EquipmentFeature:IsBag()
  return self._itemMainType == EItemType.Equipment and self._itemSubType == EEquipmentType.Bag
end

function EquipmentFeature:IsChestHanging()
  return self._itemMainType == EItemType.Equipment and self._itemSubType == EEquipmentType.ChestHanging
end

function EquipmentFeature:IsKeyChain()
  return self._itemMainType == EItemType.Equipment and self._itemSubType == EEquipmentType.KeyChain
end

function EquipmentFeature:IsSafeBox()
  return self._itemMainType == EItemType.Equipment and self._itemSubType == EEquipmentType.SafeBox
end

function EquipmentFeature:IsPermissionItem()
  return self:IsKeyChain() or self:IsSafeBox()
end

function EquipmentFeature:GetDurabilityAfterRepair()
  return math.floor(self.maxDurability - self.durabilityReduction)
end

function EquipmentFeature:GetDurabilityPercent()
  if self.maxDurability == 0 then
    return 0
  else
    return self.curDurability / self.maxDurability
  end
end

function EquipmentFeature:IsLowDurability()
  local percent = self:GetDurabilityPercent()
  if percent == 0 then
    return false
  else
    return percent <= LOW_DURABILITY_PERCENT
  end
end

function EquipmentFeature:IsDurabilityFull()
  return self.curDurability == self.maxDurability
end

function EquipmentFeature:IsContainerItem()
  return self._itemMainType == EItemType.Equipment and (self._itemSubType >= EEquipmentType.ChestHanging and self._itemSubType <= EEquipmentType.SafeBox or self._itemSubType == EEquipmentType.KeyChain)
end

function EquipmentFeature:IsPlayerEquipment()
  return self._itemMainType == EItemType.Equipment
end

function EquipmentFeature:IsDurabilityItem()
  return self.maxDurability > 0
end

function EquipmentFeature:GetDurabilityValueOriginal()
  return self.curDurability, self.maxDurabilityOriginal
end

function EquipmentFeature:GetDurabilityValue()
  return self.curDurability, self.maxDurability
end

function EquipmentFeature:GetDurabilityCurValue()
  return self.curDurability
end

function EquipmentFeature:GetDurabilityMaxValue()
  return self.maxDurability
end

function EquipmentFeature:GetDurabilityRatio()
  if self.maxDurability <= 0 then
    return 0
  end
  return math.clamp(self.curDurability / self.maxDurability, 0, 1)
end

function EquipmentFeature:IsExtendItem()
  return self._itemMainType == EItemType.ExtendItem and self._itemSubType ~= 11
end

function EquipmentFeature:GetContainerSize()
  if self:IsContainerItem() or self:IsExtendItem() then
    return self.totalCapacity
  elseif self:IsExtendItem() then
    return self.gainEquipPosLength * self.gainEquipPosWidth
  else
    return 0
  end
end

function EquipmentFeature:GetRealLengthAndHeight()
  if self._itemSubType == EEquipmentType.Bag or self._itemSubType == EEquipmentType.ChestHanging then
    return ItemConfig.DEFAULT_BAG_SPACE_WIDTH, self.bagCapacityExtension
  else
    return self.gainEquipPosLength, self.gainEquipPosWidth
  end
end

function EquipmentFeature:GetGainEquipCapacity()
  if self._itemSubType == EEquipmentType.Bag or self._itemSubType == EEquipmentType.ChestHanging then
    return ItemConfig.DEFAULT_BAG_SPACE_WIDTH * self.bagCapacityExtension
  else
    return self.gainEquipPosLength * self.gainEquipPosWidth
  end
end

function EquipmentFeature:GetMaxArmorValue()
  return self.maxArmorValue
end

function EquipmentFeature:GetHeadDamagesReduction()
  return self.headDamagesReduction
end

function EquipmentFeature:GetOriginDurability()
  if self.originDurability ~= -1 then
    return self.originDurability
  end
end

function EquipmentFeature:GetItemExpiredTime()
  return self._expireTimes
end

function EquipmentFeature:GetExpiredStatus()
  if self._expireTimes then
    return self._expireTimes > 0 and TimeUtil.GetServerRemainTime2Seconds(self._expireTimes) == 0
  end
end

function EquipmentFeature:PermissionItemIsFree()
  if self._expireTimes then
    return self._expireTimes < 0
  end
end

function EquipmentFeature:PermissionCanUse()
  if not self._expireTimes then
    return false
  end
  return (self:PermissionItemIsFree() or not self:GetExpiredStatus()) and not self:CheckNetBarSafeBoxIsInvalid()
end

function EquipmentFeature:PermissionNotExpired()
  return self._expireTimes == nil or not self:PermissionCanUse()
end

function EquipmentFeature:CanRenewal()
  if self:PermissionItemIsFree() then
    return false
  end
  local canRenewal = tonumber(self.currencyType) == ECurrencyItemId.UnBindBankNote
  local remainTime = self._expireTimes and TimeUtil.GetServerRemainTime2Seconds(self._expireTimes) or 0
  local isMaxTime = self._maxTime * 24 * 3600 - remainTime > 604800
  return canRenewal and isMaxTime
end

function EquipmentFeature:IsNetBarSafeBox()
  return self._id == 11090000993
end

function EquipmentFeature:CheckNetBarSafeBoxIsInvalid()
  if self:IsNetBarSafeBox() then
    return Server.RoleInfoServer:GetNetBarPrivilegeLevel() < 4
  end
end

return EquipmentFeature
