-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorMainLogic
-- Debug sources: @GunsmithInspectorMainLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorMainLogic = {}

-- Original source @GunsmithInspectorMainLogic.lua, lines 14-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorMainLogic][string:OpenInspectorMainUI]
GunsmithInspectorMainLogic.OpenInspectorMainUI = function(uiParam)
  local groupID
  if isvalid(uiParam) then
    groupID = uiParam:GetGroupID()
  end
  if groupID == nil then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithInspectorErrorParamTips)
    return false
  end
  local bIsInRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID) or Server.IrisSafeHouseServer.bIsInRange
  if bIsInRange then
    GunsmithInspectorMainLogic.OpenRangeInspectorMainUI(uiParam)
    return
  end
  GunsmithInspectorMainLogic.OpenSOLInspectorMainUI(uiParam)
end

-- Original source @GunsmithInspectorMainLogic.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorMainLogic][string:OpenSOLInspectorMainUI]
GunsmithInspectorMainLogic.OpenSOLInspectorMainUI = function(uiParam)
  if uiParam == nil then
    uiParam = GunsmithUIParam.SOLDefault()
  end
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithSOLInspectorMainUI, uiParam)
end

-- Original source @GunsmithInspectorMainLogic.lua, lines 41-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorMainLogic][string:OpenRangeInspectorMainUI]
GunsmithInspectorMainLogic.OpenRangeInspectorMainUI = function(uiParam)
  if uiParam == nil then
    uiParam = GunsmithUIParam.Default()
  end
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithRangeInspectorMainUI, uiParam)
end

-- Original source @GunsmithInspectorMainLogic.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorMainLogic][string:OnItemBaseAlloctorReset]
GunsmithInspectorMainLogic.OnItemBaseAlloctorReset = function()
  Module.Gunsmith.Field:OnItemBaseAlloctorReset()
end

-- Original source @GunsmithInspectorMainLogic.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorMainLogic][string:ItemBaseAlloctorAdd]
GunsmithInspectorMainLogic.ItemBaseAlloctorAdd = function(itemID)
  return Module.Gunsmith.Field:ItemBaseAlloctorAdd(itemID)
end

-- Original source @GunsmithInspectorMainLogic.lua, lines 57-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorMainLogic][string:GetAllEquippedWeaponItemGUIDs]
GunsmithInspectorMainLogic.GetAllEquippedWeaponItemGUIDs = function()
  local weaponItemGUIDs = {}
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local minSlotType, maxSlotType = GunsmithUIContextLogic.GetSlotTypeMinMax(groupID)
  if minSlotType == nil or maxSlotType == nil then
    return weaponItemGUIDs
  end
  for slotType = minSlotType, maxSlotType do
    local targetSlot = GunsmithUIContextLogic.GetSlot(slotType, groupID)
    local itemBase
    if isvalid(targetSlot) then
      itemBase = targetSlot:GetEquipItem()
    end
    local bIsValid = isvalid(itemBase)
    if bIsValid then
      weaponItemGUIDs[itemBase.gid] = slotType
    end
  end
  return weaponItemGUIDs
end

-- Original source @GunsmithInspectorMainLogic.lua, lines 79-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorMainLogic][string:CanSwitch]
GunsmithInspectorMainLogic.CanSwitch = function(leftSlotType, rightSlotType)
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local leftTargetSlot = GunsmithUIContextLogic.GetSlot(leftSlotType, groupID)
  local leftItemBase
  if isvalid(leftTargetSlot) then
    leftItemBase = leftTargetSlot:GetEquipItem()
  end
  local leftSubType = isvalid(leftItemBase) and leftItemBase.itemSubType or nil
  local rightTargetSlot = GunsmithUIContextLogic.GetSlot(rightSlotType, groupID)
  local rightItemBase
  if isvalid(rightTargetSlot) then
    rightItemBase = rightTargetSlot:GetEquipItem()
  end
  local rightSubType = isvalid(rightItemBase) and rightItemBase.itemSubType or nil
  local bIsMatch = GunsmithUIContextLogic.CheckItemMatchConditionByType(groupID, leftItemBase, rightSlotType, leftSubType, false)
  bIsMatch = bIsMatch and GunsmithUIContextLogic.CheckItemMatchConditionByType(groupID, rightItemBase, leftSlotType, rightSubType, false)
  return bIsMatch
end

return GunsmithInspectorMainLogic
