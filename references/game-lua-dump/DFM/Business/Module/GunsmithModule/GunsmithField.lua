-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.GunsmithField
-- Debug sources: @GunsmithField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithField = {}

-- Original source @GunsmithField.lua, lines 21-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:Ctor]
GunsmithField.Ctor = function(self)
  self._enviromentData = GunsmithEnvironmentData:NewIns()
  self._uiContext = GunsmithUIContext:NewIns()
  self._serverProcessor = GunsmithServerPrecessor:NewIns()
  self._uiContextProcessors = {}
  self._uiContextProcessors[EGunsmithUIState.Default] = GunsmithUIContextProcessor4Default:NewIns()
  self._uiContextProcessors[EGunsmithUIState.Simulate] = GunsmithUIContextProcessor4Simulate:NewIns()
  self._uiContextProcessors[EGunsmithUIState.Range] = GunsmithUIContextProcessor4Range:NewIns()
  self._itemBaseAlloctor = GunsmithInspectorItemBaseAlloctorData:NewIns()
  self._shortcutProcessor = GunsmithShortcutProcessor:NewIns()
  self._modeProcessor = GunsmithModeProcessor:NewIns()
end

-- Original source @GunsmithField.lua, lines 38-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:OnDeclareField]
GunsmithField.OnDeclareField = function(self)
end

-- Original source @GunsmithField.lua, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:OnClearField]
GunsmithField.OnClearField = function(self)
  self._uiContext:Reset()
  self._itemBaseAlloctor:ProcessReset()
  self._shortcutProcessor:Reset()
  self._modeProcessor:Reset()
end

-- Original source @GunsmithField.lua, lines 48-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:OnDestroyField]
GunsmithField.OnDestroyField = function(self)
  releaseobject(self._enviromentData)
  self._enviromentData = nil
  releaseobject(self._uiContext)
  self._uiContext = nil
  releaseobject(self._serverProcessor)
  self._serverProcessor = nil
  for index, uiContextProcessor in pairs(self._uiContextProcessors) do
    releaseobject(uiContextProcessor)
    self._uiContextProcessors[index] = nil
  end
  self._uiContextProcessors = nil
  releaseobject(self._itemBaseAlloctor)
  self._itemBaseAlloctor = nil
  releaseobject(self._shortcutProcessor)
  self._shortcutProcessor = nil
  releaseobject(self._modeProcessor)
  self._modeProcessor = nil
end

-- Original source @GunsmithField.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetEnvironmentData]
GunsmithField.GetEnvironmentData = function(self)
  return self._enviromentData
end

-- Original source @GunsmithField.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetUIContext]
GunsmithField.GetUIContext = function(self)
  return self._uiContext
end

-- Original source @GunsmithField.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetServerProcessor]
GunsmithField.GetServerProcessor = function(self)
  return self._serverProcessor
end

-- Original source @GunsmithField.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetUIContextProcessor]
GunsmithField.GetUIContextProcessor = function(self, state)
  return self._uiContextProcessors[state]
end

-- Original source @GunsmithField.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetItemBaseAlloctor]
GunsmithField.GetItemBaseAlloctor = function(self)
  return self._itemBaseAlloctor
end

-- Original source @GunsmithField.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:OnItemBaseAlloctorReset]
GunsmithField.OnItemBaseAlloctorReset = function(self)
  self._itemBaseAlloctor:Reset()
end

-- Original source @GunsmithField.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:ItemBaseAlloctorAdd]
GunsmithField.ItemBaseAlloctorAdd = function(self, itemID)
  return self._itemBaseAlloctor:Add(itemID)
end

-- Original source @GunsmithField.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetRangeGUID]
GunsmithField.GetRangeGUID = function(self)
  return self._uiContext:GetRangeGUID()
end

-- Original source @GunsmithField.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetShortcutProcessor]
GunsmithField.GetShortcutProcessor = function(self)
  return self._shortcutProcessor
end

-- Original source @GunsmithField.lua, lines 110-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetOldWeaponExp]
GunsmithField.GetOldWeaponExp = function(self, oldExp)
  if oldExp == nil then
    local exp = self._oldExp
    self._oldExp = nil
    return exp
  end
  self._oldExp = oldExp
end

-- Original source @GunsmithField.lua, lines 119-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:IsWeaponPartId]
GunsmithField.IsWeaponPartId = function(self, weaponLevel, weaponPartId, isBool)
  weaponLevel = tonumber(weaponLevel)
  weaponPartId = tonumber(weaponPartId)
  if isBool then
    self._weaponLevel = weaponLevel
    self._weaponPartId = weaponPartId
  elseif self._weaponLevel == weaponLevel and self._weaponPartId == weaponPartId then
    self._weaponLevel = nil
    self._weaponPartId = nil
    return true
  else
    return false
  end
end

-- Original source @GunsmithField.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:SetUpgradeLockParts]
GunsmithField.SetUpgradeLockParts = function(self, upgradeLockParts)
  self._uiContext:SetUpgradeLockParts(upgradeLockParts)
end

-- Original source @GunsmithField.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetUpgradeLockParts]
GunsmithField.GetUpgradeLockParts = function(self)
  return self._uiContext:GetUpgradeLockParts()
end

-- Original source @GunsmithField.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:IsUpgradeLockPart]
GunsmithField.IsUpgradeLockPart = function(self, inPartItemID)
  return self._uiContext:IsUpgradeLockPart(inPartItemID)
end

-- Original source @GunsmithField.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:SetPropinfoFromRange]
GunsmithField.SetPropinfoFromRange = function(self, propinfo)
  self._uiContext:SetPropinfoFromRange(propinfo)
end

-- Original source @GunsmithField.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetPropinfoFromRange]
GunsmithField.GetPropinfoFromRange = function(self)
  return self._uiContext:GetPropinfoFromRange()
end

-- Original source @GunsmithField.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:SetGroupIDFromRange]
GunsmithField.SetGroupIDFromRange = function(self, groupID)
  self._uiContext:SetGroupIDFromRange(groupID)
end

-- Original source @GunsmithField.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetGroupIDFromRange]
GunsmithField.GetGroupIDFromRange = function(self)
  return self._uiContext:GetGroupIDFromRange()
end

-- Original source @GunsmithField.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:SetIsSameWeaponWithEnterRange]
GunsmithField.SetIsSameWeaponWithEnterRange = function(self, bIsSameWeaponWithEnterRange)
  self._uiContext:SetIsSameWeaponWithEnterRange(bIsSameWeaponWithEnterRange)
end

-- Original source @GunsmithField.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetIsSameWeaponWithEnterRange]
GunsmithField.GetIsSameWeaponWithEnterRange = function(self)
  return self._uiContext:GetIsSameWeaponWithEnterRange()
end

-- Original source @GunsmithField.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:SetUnSycnRangeSolution]
GunsmithField.SetUnSycnRangeSolution = function(self, bUnSycnRangeSolution)
  self._uiContext:SetUnSycnRangeSolution(bUnSycnRangeSolution)
end

-- Original source @GunsmithField.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetUnSycnRangeSolution]
GunsmithField.GetUnSycnRangeSolution = function(self)
  return self._uiContext:GetUnSycnRangeSolution()
end

-- Original source @GunsmithField.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:SetWeaponGUID4sycnSolution]
GunsmithField.SetWeaponGUID4sycnSolution = function(self, weaponGUID4sycnSolution)
  self._uiContext:SetWeaponGUID4sycnSolution(weaponGUID4sycnSolution)
end

-- Original source @GunsmithField.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetWeaponGUID4sycnSolution]
GunsmithField.GetWeaponGUID4sycnSolution = function(self)
  return self._uiContext:GetWeaponGUID4sycnSolution()
end

-- Original source @GunsmithField.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.GunsmithField][string:GetModeProcessor]
GunsmithField.GetModeProcessor = function(self)
  return self._modeProcessor
end

return GunsmithField
