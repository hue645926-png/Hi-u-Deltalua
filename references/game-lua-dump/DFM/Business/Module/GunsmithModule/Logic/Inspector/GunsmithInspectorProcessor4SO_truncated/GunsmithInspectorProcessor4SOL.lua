-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4SO<truncated>
-- Debug sources: @GunsmithInspectorProcessor4SOL.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorProcessor4SO_truncated = {}

-- Original source @GunsmithInspectorProcessor4SOL.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4SO<truncated>][string:Ctor]
GunsmithInspectorProcessor4SO_truncated.Ctor = function(self)
end

-- Original source @GunsmithInspectorProcessor4SOL.lua, lines 16-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4SO<truncated>][string:_OnForceToInspectorUI]
GunsmithInspectorProcessor4SO_truncated.OnForceToInspectorUI = function(self, uiParam)
  local bIsAlreadyOpen = GunsmithUIContextLogic.IsAlreadyOpenUI(UIName2ID.GunsmithSOLInspectorMainUI)
  if bIsAlreadyOpen then
    return
  end
  Module.Gunsmith:OpenInspectorMainUI(uiParam)
end

-- Original source @GunsmithInspectorProcessor4SOL.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4SO<truncated>][string:InternalGetInspectorGroupList]
GunsmithInspectorProcessor4SO_truncated.InternalGetInspectorGroupList = function(self)
  return EGunsmithSOLInspectorGroup
end

-- Original source @GunsmithInspectorProcessor4SOL.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4SO<truncated>][string:InternalGetRangeInspectorGroupList]
GunsmithInspectorProcessor4SO_truncated.InternalGetRangeInspectorGroupList = function(self)
  return EGunsmithRangeSOLInspectorGroup
end

-- Original source @GunsmithInspectorProcessor4SOL.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4SO<truncated>][string:GetAllRecParts4Inventory]
GunsmithInspectorProcessor4SO_truncated.GetAllRecParts4Inventory = function(self, slotGroupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange then
    return Module.Range:GetAllAvailableWeapons()
  end
  return GunsmithUIContextLogic.GetAllRecParts(ESlotGroup.Player)
end

-- Original source @GunsmithInspectorProcessor4SOL.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4SO<truncated>][string:GetPresetIDByPresetData]
GunsmithInspectorProcessor4SO_truncated.GetPresetIDByPresetData = function(self, presetData, slotGroupID)
  return presetData:GetPresetID4SOL()
end

-- Original source @GunsmithInspectorProcessor4SOL.lua, lines 44-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Inspector.GunsmithInspectorProcessor4SO<truncated>][string:GetSlotTypeList]
GunsmithInspectorProcessor4SO_truncated.GetSlotTypeList = function(self, slotGroupID, slotType)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  if bIsRange and slotType then
    return {slotType}
  end
  return {
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.Pistrol
  }
end

return GunsmithInspectorProcessor4SO_truncated
