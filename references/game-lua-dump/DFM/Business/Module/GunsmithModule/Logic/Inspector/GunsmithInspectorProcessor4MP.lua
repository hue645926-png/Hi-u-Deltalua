-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP
-- Debug sources: @GunsmithInspectorProcessor4MP.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorProcessor4MP = {}

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:Ctor]
GunsmithInspectorProcessor4MP.Ctor = function(self)
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 18-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:HasInspectorUI]
GunsmithInspectorProcessor4MP.HasInspectorUI = function(self, groupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if bIsRange then
    return true
  end
  return false
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:GetSlotTypeMinMax]
GunsmithInspectorProcessor4MP.GetSlotTypeMinMax = function(self)
  return Module.Gunsmith.Config.Const.GUNSMITH_RANGE_MP_SLOTMIN, Module.Gunsmith.Config.Const.GUNSMITH_RANGE_MP_SLOTMAX
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:GetDefaultRangeSlotType]
GunsmithInspectorProcessor4MP.GetDefaultRangeSlotType = function(self)
  return ESlotType.MP_MainWeapon
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:_DoCheckItemMatchConditionByType]
GunsmithInspectorProcessor4MP.DoCheckItemMatchConditionByType = function(self, itemBase, slotType, subType, bIgnorePartsCheck)
  return ItemMatchConditionTool.CheckItemMatchMPConditionByType(itemBase, slotType, subType, true, bIgnorePartsCheck)
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 44-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:GetMainTabConfig]
GunsmithInspectorProcessor4MP.GetMainTabConfig = function(self, groupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if bIsRange then
    return GunsmithInspectorProcessor.GetMainTabConfig(self, groupID)
  end
  return Module.Gunsmith.Config.MainUIConfig.MPExceptRangeTabText, Module.Gunsmith.Config.MainUIConfig.MPExceptRangeTabImage
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:ComputeSOLUnlockButton]
GunsmithInspectorProcessor4MP.ComputeSOLUnlockButton = function(self)
  return false, nil
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 59-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:ComputeMPUnlockButton]
GunsmithInspectorProcessor4MP.ComputeMPUnlockButton = function(self)
  if not self:_IsUnlockButtonActive() then
    return false, nil
  end
  return true, Module.Gunsmith.Config.Loc.GunsmithUnlockPathUIConfirmBtnText
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:IsMPWeaponLevelUIVisible]
GunsmithInspectorProcessor4MP.IsMPWeaponLevelUIVisible = function(self)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  return not bIsRange
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:GetCurrentWeaponLevel]
GunsmithInspectorProcessor4MP.GetCurrentWeaponLevel = function(self)
  local weaponItemID = GunsmithUIContextLogic.GetItemID()
  return WeaponAssemblyTool.GetMPWeaponLevel(weaponItemID)
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 79-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:GetCurrentWeaponStarNum]
GunsmithInspectorProcessor4MP.GetCurrentWeaponStarNum = function(self)
  local weaponItemGUID = GunsmithUIContextLogic.GetGUID()
  local weaponItembase = GunsmithUIContextLogic.GetItemByGid(weaponItemGUID)
  if not isvalid(weaponItembase) then
    return 0
  end
  local weaponFeature = weaponItembase:GetFeature(EFeatureType.Weapon)
  if not weaponFeature then
    return 0
  end
  return weaponFeature:GetStarNum()
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 92-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:_OnForceToInspectorUI]
GunsmithInspectorProcessor4MP.OnForceToInspectorUI = function(self, uiParam)
  local bIsAlreadyOpen = GunsmithUIContextLogic.IsAlreadyOpenUI(UIName2ID.AssemblySelectionMPMain)
  if bIsAlreadyOpen then
    return
  end
  local slotViewType
  local weaponGUID = 0
  if isvalid(uiParam) then
    weaponGUID = uiParam:GetGUID()
  end
  local itemBase = GunsmithUIContextLogic.GetItem(nil, weaponGUID, ESlotGroup.MPApply)
  if isvalid(itemBase) and isvalid(itemBase.InSlot) then
    slotViewType = itemBase.InSlot.SlotType
  end
  Module.ArmedForce:ShowSelectionMPPanel(slotViewType)
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:InternalGetInspectorGroupList]
GunsmithInspectorProcessor4MP.InternalGetInspectorGroupList = function(self)
  return {}
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:InternalGetRangeInspectorGroupList]
GunsmithInspectorProcessor4MP.InternalGetRangeInspectorGroupList = function(self)
  return EGunsmithRangeMPInspectorGroup
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 119-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:GetAllRecParts4Inventory]
GunsmithInspectorProcessor4MP.GetAllRecParts4Inventory = function(self, slotGroupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange then
    return Module.Range:GetAllAvailableWeapons()
  end
  return nil
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:GetPresetIDByPresetData]
GunsmithInspectorProcessor4MP.GetPresetIDByPresetData = function(self, presetData, slotGroupID)
  return presetData:GetPresetID4MP()
end

-- Original source @GunsmithInspectorProcessor4MP.lua, lines 131-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4MP][string:GetSlotTypeList]
GunsmithInspectorProcessor4MP.GetSlotTypeList = function(self, slotGroupID, slotType)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange and slotType then
    return {slotType}
  end
  return {
    ESlotType.MP_MainWeapon,
    ESlotType.MP_SecondaryWeapon
  }
end

return GunsmithInspectorProcessor4MP
