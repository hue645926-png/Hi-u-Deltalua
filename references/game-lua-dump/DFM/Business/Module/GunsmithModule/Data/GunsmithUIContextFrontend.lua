-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextFrontend
-- Debug sources: @GunsmithUIContextFrontend.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextFrontend = {}

-- Original source @GunsmithUIContextFrontend.lua, lines 14-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextFrontend][string:Ctor]
GunsmithUIContextFrontend.Ctor = function(self)
  self._weaponDescription = nil
  self._weaponSocketSnapshot = GunsmithWeaponSocketSnapshotData:NewIns()
end

-- Original source @GunsmithUIContextFrontend.lua, lines 19-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextFrontend][string:Destroy]
GunsmithUIContextFrontend.Destroy = function(self)
  self._weaponDescription = nil
  releaseobject(self._weaponSocketSnapshot)
  self._weaponSocketSnapshot = nil
end

-- Original source @GunsmithUIContextFrontend.lua, lines 26-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextFrontend][string:SetWeaponDescription]
GunsmithUIContextFrontend.SetWeaponDescription = function(self, propinfo)
  if isinvalid(propinfo) then
    GPModularWeaponDescLogic.ClearTree(self._weaponDescription)
    self._weaponSocketSnapshot:Reset()
    return
  end
  self._weaponDescription = WeaponAssemblyTool.PropInfo_To_Desc(propinfo, self._weaponDescription)
end

-- Original source @GunsmithUIContextFrontend.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextFrontend][string:SetWeaponSocketSnapshot]
GunsmithUIContextFrontend.SetWeaponSocketSnapshot = function(self)
  self._weaponSocketSnapshot:ReBuild(self._weaponDescription, false)
end

-- Original source @GunsmithUIContextFrontend.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextFrontend][string:GetWeaponDescription]
GunsmithUIContextFrontend.GetWeaponDescription = function(self)
  return self._weaponDescription
end

-- Original source @GunsmithUIContextFrontend.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContextFrontend][string:GetWeaponSocketSnapshot]
GunsmithUIContextFrontend.GetWeaponSocketSnapshot = function(self)
  return self._weaponSocketSnapshot
end

return GunsmithUIContextFrontend
