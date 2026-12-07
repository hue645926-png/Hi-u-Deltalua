-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor
-- Debug sources: @GunsmithSolutionProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSolutionProcessor = {}

-- Original source @GunsmithSolutionProcessor.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor][string:Ctor]
GunsmithSolutionProcessor.Ctor = function(self)
  self._cacheForeachIDsParamList = nil
end

-- Original source @GunsmithSolutionProcessor.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor][string:Destroy]
GunsmithSolutionProcessor.Destroy = function(self)
  self:Reset()
end

-- Original source @GunsmithSolutionProcessor.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor][string:_GetShareSourceType]
GunsmithSolutionProcessor.GetShareSourceType = function(self, bIsRange)
  return EGunsmtihSolutionShareSourceType.GunsmithSOLInspector
end

-- Original source @GunsmithSolutionProcessor.lua, lines 197-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor][string:OnProcessSolutionSync]
GunsmithSolutionProcessor.OnProcessSolutionSync = function(self)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 342-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromInventory]
GunsmithSolutionProcessor.InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromInventory = function(self, param)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 403-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor][string:InternalGetGunsmithUIParam]
GunsmithSolutionProcessor.InternalGetGunsmithUIParam = function(self, propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  return false
end

-- Original source @GunsmithSolutionProcessor.lua, lines 468-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor][string:GetValidWeaponPropInfo]
GunsmithSolutionProcessor.GetValidWeaponPropInfo = function(self, propInfoEnterRange, handheldPropInfo, groupID)
end

return GunsmithSolutionProcessor
