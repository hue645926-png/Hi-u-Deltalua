-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithEnvironmentData
-- Debug sources: @GunsmithEnvironmentData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithEnvironmentData = {}

-- Original source @GunsmithEnvironmentData.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithEnvironmentData][string:Reset]
GunsmithEnvironmentData.Reset = function(self)
  self._weaponActor = nil
  self._cameraActor = nil
end

-- Original source @GunsmithEnvironmentData.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithEnvironmentData][string:SetWeaponActor]
GunsmithEnvironmentData.SetWeaponActor = function(self, weaponActor)
  self._weaponActor = weaponActor
end

-- Original source @GunsmithEnvironmentData.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithEnvironmentData][string:SetCameraActor]
GunsmithEnvironmentData.SetCameraActor = function(self, cameraActor)
  self._cameraActor = cameraActor
end

-- Original source @GunsmithEnvironmentData.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithEnvironmentData][string:GetWeaponActor]
GunsmithEnvironmentData.GetWeaponActor = function(self)
  return self._weaponActor
end

-- Original source @GunsmithEnvironmentData.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithEnvironmentData][string:GetCameraActor]
GunsmithEnvironmentData.GetCameraActor = function(self)
  return self._cameraActor
end

return GunsmithEnvironmentData
