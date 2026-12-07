-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.WeaponFeature
-- Debug source: @WeaponFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/WeaponFeature.lua
-- Native chunk: module_bytecode/000088_WeaponFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local SlotConfig = require("DFM.Business.DataStruct.InventoryStruct.SlotConfig")
local WeaponPerkFeature = require("DFM.Business.DataStruct.ItemStruct.WeaponPerkFeature")
local UGPModularWeaponDesc = import("GPModularWeaponDesc")
local FWeaponDataAttribute = import("WeaponDataAttribute")
local UGunPresetTableManager = import("GunPresetTableManager")
local UAssembleWeaponDataLibrary = import("AssembleWeaponDataLibrary")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local WeaponFeature = class("WeaponFeature", FeatureBase)
WeaponFeature.evtOnGenTypeList = LuaEvent:NewIns("WeaponFeature.evtOnGenTypeList")

local function log(...)
  loginfo("[WeaponFeature]", ...)
end

function WeaponFeature:Ctor()
  self._gid = 0
  self._featureType = EFeatureType.Weapon
  self._weaponDesc = nil
  self._perkInfo = nil
  self._bCanEquipPerk = false
  self._bIngnorePoorWeapon = false
  self._weaponExp = 0
  self._weaponLevel = 1
  self._bAttributeDirty = true
  self._weaponStarInfo = nil
end

function WeaponFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  local itemMainType = ItemHelperTool.GetMainTypeById(id)
  local ItemSubType = ItemHelperTool.GetSubTypeById(id)
  local attributeConfig = WeaponHelperTool.GetWeaponAttributeConfig(id)
  if attributeConfig then
    self._bCanEquipPerk = attributeConfig.CanEquipPerk
  end
  if itemMainType == EItemType.Weapon then
    local recId = WeaponHelperTool.GetRecIdByWeaponPresetId(id)
    local recItemInfo = ItemConfigTool.GetItemConfigById(recId)
    if recItemInfo == nil then
      if recId ~= nil then
        logerror("ItemConfigTool.GetItemConfigById " .. recId .. "failed")
      end
    else
      self._parentItem.name = recItemInfo.Name
    end
    local presetRow = UGunPresetTableManager.Get():GetGunByItemId(id)
    local modularDesc = UAssembleWeaponDataLibrary.GetWeaponDescFromPreset(presetRow)
    if modularDesc then
      self:SetRawDescObj(modularDesc)
      local propInfo = WeaponAssemblyTool.Desc_To_PropInfo(modularDesc)
      if propInfo then
        self:InitFromProp(propInfo)
      end
    else
      logerror(string.format("Weapon Preset %d is Empty", id))
    end
  end
  self:SelfModifyWeaponName()
end

function WeaponFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
  self._id = propData.id
  self._gid = propData.gid
  self._rawPropInfo = propData
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if not bRunWarehouseLogic and self._parentItem then
    self._weaponDesc = self._parentItem:GetRawDescObj()
  else
    self._weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(self._rawPropInfo, nil, not bRunWarehouseLogic)
  end
  self._bAttributeDirty = true
  if propData.weapon then
    self._weaponExp = propData.weapon.exp
    self._weaponStarInfo = propData.weapon.weapon_star_info
  end
  if self._weaponExp then
    self._weaponLevel = Server.WeaponAssemblyServer:GetWeaponLevelByExp(self._id, self._weaponExp)
  else
    self._weaponLevel = 1
  end
  self:SelfModifyWeaponName()
end

function WeaponFeature:Destroy()
  self._weaponStarInfo = nil
  self._rawPropInfo = nil
  self._weaponDesc = nil
end

function WeaponFeature:HasPerk()
  return self._perkInfo ~= nil
end

function WeaponFeature:CanEquipPerk()
  return self:IsMainWeapon() and self._bCanEquipPerk
end

function WeaponFeature:GetPerkInfo()
  return self._perkInfo
end

function WeaponFeature:_InitPerkInWeaponFromProp(propPerkInfo)
  local perkGid = propPerkInfo.gid
  if 0 < perkGid then
    local luaPerkInfo = WeaponPerkFeature:NewIns()
    luaPerkInfo:InitFromPropPerkInfo(propPerkInfo)
    luaPerkInfo:BindWeapon(self._gid)
    self._perkInfo = luaPerkInfo
  else
    self._perkInfo = nil
  end
end

function WeaponFeature:_InitPerkInWeaponFromCppInfo(cppPerkInfo)
  local perkInfo = cppPerkInfo.GunDescInfo.Perk
  local perkGid = perkInfo.Gid
  if perkGid ~= 0 then
    local luaPerkInfo = WeaponPerkFeature:NewIns()
    luaPerkInfo:InitFromCppPerkInfo(perkInfo)
    luaPerkInfo:BindWeapon(self._gid)
    self._perkInfo = luaPerkInfo
  else
    self._perkInfo = nil
  end
end

function WeaponFeature:SelfModifyWeaponName()
  local itemData = ItemConfigTool.GetItemConfigById(self._id)
  if itemData and self._parentItem then
    if self:IsPoorWeapon() then
      self._parentItem.name = string.format(ItemConfig.Loc.PoorWeaponTitle, itemData.Name)
    else
      self._parentItem.name = itemData.Name
    end
  end
end

function WeaponFeature:GetRawDescObj()
  return self._weaponDesc
end

function WeaponFeature:SetRawDescObj(rawDescObj)
  self._weaponDesc = rawDescObj
end

function WeaponFeature:IsPresetWeapon()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._id)
  return itemMainType == EItemType.Weapon
end

function WeaponFeature:SetIngnorePoorWeaponState(bIngnore)
  self._bIngnorePoorWeapon = bIngnore
end

function WeaponFeature:IsWeapon()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._id)
  return itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver
end

function WeaponFeature:IsTrueWeapon()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._id)
  return itemMainType == EItemType.Receiver
end

function WeaponFeature:IsMainWeapon()
  local mainWeaponSlotType = Server.ArmedForceServer:GetCurModeMainWeaponSlotType()
  local mainWeaponSlotConfig = SlotConfig.GetSlotConfigByType(mainWeaponSlotType)
  return mainWeaponSlotConfig:CheckItemFit(self._id)
end

function WeaponFeature:IsMeleeWeapon()
  local itemSubType = ItemHelperTool.GetSubTypeById(self._id)
  return itemSubType == ItemConfig.EWeaponItemType.Melee
end

function WeaponFeature:IsPVEWeapon()
  local PVETable = Facade.TableManager:GetTable("WeaponPVE/WeaponPVEAttributeTable")
  for i, v in pairs(PVETable) do
    if v.Itemid == self._id then
      return true
    end
  end
  return false
end

function WeaponFeature:IsShowPoorWeapon()
  return not self._bIngnorePoorWeapon and self:GetPoorWeaponId() ~= 0
end

function WeaponFeature:IsPoorWeapon()
  return self:GetPoorWeaponId() ~= 0
end

function WeaponFeature:IsAmmoWeapon()
  return not self:IsMeleeWeapon()
end

function WeaponFeature:IsWeaponSkin()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._id)
  return itemMainType == EItemType.WeaponSkin
end

function WeaponFeature:IsAirBrush()
  return self:IsMeleeWeapon() and self._id % 10 == 1
end

function WeaponFeature:IsKnife()
  return self:IsMeleeWeapon() and self._id % 10 == 2
end

function WeaponFeature:CheckWeaponIsValid()
  if self._rawPropInfo then
    return WeaponAssemblyTool.IsValidGunByPropInfo(self._rawPropInfo)
  elseif self._weaponDesc then
    return WeaponAssemblyTool.IsValidGunByDesc(self._weaponDesc)
  else
    return false
  end
end

function WeaponFeature:GetWeaponRecId()
  if self:IsPresetWeapon() then
    local desc = self:GetRawDescObj()
    if desc ~= nil then
      local partNode = desc:GetWeaponPartNode(0)
      return partNode.ItemId
    else
      logwarning("GetWeaponRecId = 0 ,不是武器", self._id)
      return 0
    end
  elseif self:IsTrueWeapon() then
    return self._id
  end
  return 0
end

function WeaponFeature:ForEachPropInfo(callback)
  local function _ForEachPropInfo(propInfo, callback)
    callback(propInfo)
    
    for _, component in ipairs(propInfo.components) do
      _ForEachPropInfo(component.prop_data, callback)
    end
  end
  
  if self._rawPropInfo then
    _ForEachPropInfo(self._rawPropInfo, callback)
  end
end

function WeaponFeature:GetAirbrushPotInfo()
  local potInfo = {}
  local curIndex = 1
  
  local function fCheckAirbrush(propInfo)
    local isPot = false
    if propInfo.id == 13270000001 then
      local maxUseCnt = 5
      potInfo[curIndex] = {
        IsBurnningPot = true,
        UseCnt = propInfo.use_cnt or 0,
        MaxUseCnt = maxUseCnt
      }
      isPot = true
    elseif propInfo.id == 13270000002 then
      local maxUseCnt = 5
      potInfo[curIndex] = {
        IsBurnningPot = false,
        UseCnt = propInfo.use_cnt or 0,
        MaxUseCnt = maxUseCnt
      }
      isPot = true
    end
    if isPot then
      local itemInfo = ItemConfigTool.GetItemConfigById(propInfo.id)
      potInfo[curIndex].Name = tostring(itemInfo.name)
      curIndex = curIndex + 1
    end
  end
  
  self:ForEachPropInfo(fCheckAirbrush)
  return potInfo
end

function WeaponFeature:GetPoorWeaponId()
  if self._itemMainType == EItemType.PoorWeapon then
    return self._id
  end
  return self._weaponDesc and self._weaponDesc.PoorItemId or 0
end

function WeaponFeature:GetPresetWeaponId()
  if self._itemMainType == EItemType.PoorWeapon then
    local poorWeaponTable = Facade.TableManager:GetTable("PoorWeapon/PoorWeaponTable")
    local poorWeaponCfg = poorWeaponTable[self._id]
    if poorWeaponCfg then
      return poorWeaponCfg.PresetItemId
    else
      logwarning("未能成功获得武器正常预设id, 次级预设id:", self._id)
    end
  elseif self._itemMainType == EItemType.WeaponSkin then
    return self._weaponDesc.id
  end
  return self._id
end

function WeaponFeature:GetWeaponCurAmmoNum()
  if self._weaponDesc then
    return WeaponHelperTool.GetCurAmmoCountInClip(self._weaponDesc)
  end
  return 0
end

function WeaponFeature:GetWeaponCarriedAmmoCount()
  if self._weaponDesc then
    return WeaponHelperTool.GetCarriedAmmoCount(self._weaponDesc)
  end
  return 0
end

function WeaponFeature:GetWeaponClipSize()
  local weaponDataAttribute = self:GetWeaponDataAttribute()
  if weaponDataAttribute then
    return WeaponHelperTool.GetWeaponClipSize(weaponDataAttribute)
  end
  logwarning("未能成功获得武器ClipSize,ItemID:", self._id)
  return 0
end

function WeaponFeature:GetWeaponMaxAmmoNum()
  local weaponDataAttribute = self:GetWeaponDataAttribute()
  if weaponDataAttribute then
    return WeaponHelperTool.GetMaxCarriedAmmoCount(weaponDataAttribute)
  end
  logwarning("未能成功获得武器最大子弹携带数量,ItemID:", self._id)
  return 0
end

function WeaponFeature:GetWeaponDataAttribute()
  if self._bAttributeDirty then
    self._bAttributeDirty = false
    if not self._weaponAttribute then
      self._weaponAttribute = FWeaponDataAttribute()
    end
    self._weaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._weaponAttribute, self._weaponDesc)
  end
  return self._weaponAttribute
end

function WeaponFeature:GetWeaponExp()
  return self._weaponExp
end

function WeaponFeature:GetWeaponLevel()
  return self._weaponLevel
end

function WeaponFeature:GetSkinId()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._id)
  if itemMainType == EItemType.WeaponSkin then
    return self._id
  end
  if self._weaponDesc then
    return self._weaponDesc.SkinId
  end
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(self._rawPropInfo)
  return skinID
end

function WeaponFeature:IsEquipWeaponBP()
  return WeaponHelperTool.GetIsBlueprintSolutionFromPropinfo(self._rawPropInfo)
end

function WeaponFeature:GetStarNum()
  if self._weaponStarInfo and self._weaponStarInfo.star_num then
    return self._weaponStarInfo.star_num
  end
  logwarning("[Star Killer Debug] GetStarNum() 当前武器三角洲之星信息不存在")
  return 0
end

function WeaponFeature:GetKillCount()
  if self._weaponStarInfo and self._weaponStarInfo.cur_kill_count then
    return self._weaponStarInfo.cur_kill_count
  end
  logwarning("[Star Killer Debug] GetStarNum() 当前武器三角洲之星信息不存在")
  return 0
end

function WeaponFeature:UpdateWeaponStarInfo(star_num, cur_kill_count)
  self._weaponStarInfo = {star_num = star_num, cur_kill_count = cur_kill_count}
end

function WeaponFeature:GetKillCountPerStar()
  local killCountPerStar = DFMGlobalConst.GetGlobalConstNumber("KillCountPerStar", 0)
  return killCountPerStar
end

function WeaponFeature:GetOldKillCount()
  return Server.InventoryServer:GetOldKillCount(self._id)
end

function WeaponFeature:GetOldStarNum()
  return Server.InventoryServer:GetOldStarNum(self._id)
end

return WeaponFeature
