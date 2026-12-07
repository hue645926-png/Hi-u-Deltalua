-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.HealthFeature
-- Debug source: @HealthFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/HealthFeature.lua
-- Native chunk: module_bytecode/000079_HealthFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local EItemState = import("EItemState")
local HealthFeature = class("HealthFeature", FeatureBase)

function HealthFeature:Ctor()
  self._featureType = EFeatureType.Health
  self._itemUsingState = EItemState.ItemState_None
  self._useFinishTime = -1
  self._preUseAnimSeconds = 0
  self.curDurability = 0
  self.maxDurability = 0
end

function HealthFeature:_MakeRounding()
  if self.curDurability and self.curDurability ~= 0 then
    self.curDurability = math.floor(self.curDurability)
  end
  if self.maxDurability and self.maxDurability ~= 0 then
    self.maxDurability = math.floor(self.maxDurability)
  end
end

function HealthFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  self:_InitFromHealthTable(id)
end

function HealthFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
  self.curDurability = propData.health and propData.health ~= 0 and propData.health or self.curDurability
  self.maxDurability = propData.health_max and propData.health_max ~= 0 and propData.health_max or self.maxDurability
  self:_MakeRounding()
end

function HealthFeature:InitFromCppInfo(cppInfo)
  FeatureBase.InitFromCppInfo(self, cppInfo)
  if cppInfo then
    self.curDurability = cppInfo.ItemDurability or 0
    self.maxDurability = cppInfo.ItemDurabilityMax or 0
  end
  self:_MakeRounding()
end

function HealthFeature:_InitFromHealthTable(id)
  local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(self._id)
  self.healAmount = 0
  self.healArmor = 0
  self.cureBodyPartNum = 0
  self.addBuffs = {}
  self.removeBuffs = {}
  self.allBuffs = {}
  self.displayAddBuffs = {}
  self.displayRemoveBuffs = {}
  self.timeToUse = 0
  self.functionTags = {}
  self.isDurabilityItem = false
  if ItemHealthInfo then
    self.functionTags = ItemHealthInfo.FunctionTags
    self.healAmount = ItemHealthInfo.HealAmount
    self.healArmor = ItemHealthInfo.HealArmor
    self.cureBodyPartNum = ItemHealthInfo.CureBodyPartNum
    self.timeToUse = ItemHealthInfo.TimeToUse
    self.preUseTime = ItemHealthInfo.PreUseTime
    self.curDurability = ItemHealthInfo.Durability
    self.maxDurability = ItemHealthInfo.Durability
    self.isDurabilityItem = ItemHealthInfo.isDurabilityItem ~= 0
    self.medicineType = ItemHealthInfo.MedicineType
    for _, BuffId in ipairs(ItemHealthInfo.AddBuffs) do
      table.insert(self.addBuffs, BuffId)
      table.insert(self.allBuffs, BuffId)
    end
    for _, BuffId in ipairs(ItemHealthInfo.DisplayAddBuffs) do
      table.insert(self.displayAddBuffs, BuffId)
    end
    for _, BuffId in ipairs(ItemHealthInfo.DisplayRemoveBuffs) do
      table.insert(self.displayRemoveBuffs, BuffId)
    end
  end
  self.itemDurableType = ItemHelperTool.GetMedicalDurableTypeById(self._id)
  self:_MakeRounding()
end

function HealthFeature:IsMedicine()
  return self._itemMainType == EItemType.Medicine
end

function HealthFeature:IsDragMedicine()
  return self._itemMainType == EItemType.Medicine and self.medicineType == EDispensingMedicineType.HP
end

function HealthFeature:IsArmorMedicine()
  return self._itemMainType == EItemType.Medicine and self.medicineType == EDispensingMedicineType.Armor
end

function HealthFeature:IsBUFFMedicine()
  return self._itemMainType == EItemType.Medicine and self.medicineType == EDispensingMedicineType.BUFF
end

function HealthFeature:IsDurabilityMedicine()
  return self:IsDragMedicine() or self:IsArmorMedicine()
end

function HealthFeature:IsSingleUseMedicalItem()
  return self:IsMedicine() and self._itemSubType ~= EMedicineType.TimeMedicine and self.itemDurableType == 0
end

local EUseItemFunctionType = import("EUseItemFunctionType")

function HealthFeature:IsHealthSystemItem()
  return HealthFeature.CheckIsHealthSystemItem(self.functionTags)
end

function HealthFeature.CheckIsHealthSystemItem(functionTags)
  for key, tag in pairs(functionTags) do
    if tag == EUseItemFunctionType.Health or tag == EUseItemFunctionType.BUFF or tag == EUseItemFunctionType.Bleeding or tag == EUseItemFunctionType.Fracture then
      return true
    end
  end
  return false
end

function HealthFeature:GetBasicEffectInfo()
  local basicInfo = {}
  self:AddUseTime(basicInfo)
  for key, tag in pairs(self.functionTags) do
    if tag == EUseItemFunctionType.HP then
      table.insert(basicInfo, {
        tag = tag,
        extra = self.healAmount
      })
    elseif tag == EUseItemFunctionType.HelmetArmor then
      table.insert(basicInfo, {tag = tag})
    elseif tag == EUseItemFunctionType.BodyArmor then
      table.insert(basicInfo, {tag = tag})
    elseif tag == EUseItemFunctionType.Health then
      table.insert(basicInfo, {
        tag = tag,
        extra = self.cureBodyPartNum
      })
    elseif tag == EUseItemFunctionType.PartHealth then
      table.insert(basicInfo, {tag = tag})
    elseif tag == EUseItemFunctionType.Bleeding then
      table.insert(basicInfo, {tag = tag})
    end
  end
  return basicInfo
end

function HealthFeature:AddUseTime(basicInfo)
  if self:IsDurabilityMedicine() then
    table.insert(basicInfo, {
      tag = "Time",
      extra = self.preUseTime
    })
  else
    table.insert(basicInfo, {
      tag = "Time",
      extra = self.timeToUse
    })
  end
end

function HealthFeature:GetPreUseAnimSeconds()
  if not self._preUseAnimSeconds then
    self._preUseAnimSeconds = 0
  end
  return self._preUseAnimSeconds
end

function HealthFeature:GetDurabilityValue()
  return self.curDurability, self.maxDurability
end

function HealthFeature:GetDurabilityCurValue()
  return self.curDurability
end

function HealthFeature:GetDurabilityMaxValue()
  return self.maxDurability
end

function HealthFeature:GetDurabilityPercent()
  if self.maxDurability == 0 then
    return 0
  else
    return self.curDurability / self.maxDurability
  end
end

return HealthFeature
