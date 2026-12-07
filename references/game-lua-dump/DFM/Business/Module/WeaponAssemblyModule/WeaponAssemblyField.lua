-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyField
-- Debug sources: @WeaponAssemblyField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponAssemblyField = {}

-- Original source @WeaponAssemblyField.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyField][string:Ctor]
WeaponAssemblyField.Ctor = function(self)
  self._assemblerSceneViewData = AssemblerSceneViewData:NewIns()
  self._displayBoardData = DisplayBoardData:NewIns()
  self._weaponPresetData = WeaponPresetData:NewIns()
  self._weaponSkinMainUIData = WeaponSkinMainUIData:NewIns()
  self._weaponUIContext = WeaponUIContext:NewIns()
end

-- Original source @WeaponAssemblyField.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyField][string:SetBackSubStage]
WeaponAssemblyField.SetBackSubStage = function(self, subStage)
  self._subStage = subStage
end

-- Original source @WeaponAssemblyField.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyField][string:GetBackSubStage]
WeaponAssemblyField.GetBackSubStage = function(self)
  return self._subStage
end

-- Original source @WeaponAssemblyField.lua, lines 32-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyField][string:OnDestroyField]
WeaponAssemblyField.OnDestroyField = function(self)
  self._assemblerSceneViewData:Release()
  self._displayBoardData:Release()
  self._weaponPresetData:Release()
  self._weaponSkinMainUIData:Release()
  self._weaponUIContext:Release()
  self._assemblerSceneViewData = nil
  self._displayBoardData = nil
  self._weaponPresetData = nil
  self._weaponSkinMainUIData = nil
  self._weaponUIContext = nil
end

-- Original source @WeaponAssemblyField.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyField][string:GetUIContext]
WeaponAssemblyField.GetUIContext = function(self)
  return self._weaponUIContext
end

-- Original source @WeaponAssemblyField.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyField][string:SaveSimulateConfimTime]
WeaponAssemblyField.SaveSimulateConfimTime = function(self)
  local time = TimeUtil.GetCurrentTime()
  Facade.ConfigManager:SetUserInt(USER_KEY_WEAPON_ASSEMBLY_SIMULATE_CONFIM_TIME, time)
end

-- Original source @WeaponAssemblyField.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyField][string:GetSimulateConfimTime]
WeaponAssemblyField.GetSimulateConfimTime = function(self)
  local time = Facade.ConfigManager:GetUserInt(USER_KEY_WEAPON_ASSEMBLY_SIMULATE_CONFIM_TIME, 0)
  return time
end

return WeaponAssemblyField
