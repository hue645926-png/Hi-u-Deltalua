-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponDebugViewModule.WeaponDebugViewModule
-- Debug sources: @WeaponDebugViewModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponDebugViewModule = {}

-- Original source @WeaponDebugViewModule.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponDebugViewModule.WeaponDebugViewModule][string:Ctor]
WeaponDebugViewModule.Ctor = function(self)
end

-- Original source @WeaponDebugViewModule.lua, lines 14-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponDebugViewModule.WeaponDebugViewModule][string:OpenMainPanel]
WeaponDebugViewModule.OpenMainPanel = function(self)
  logerror("Fuck")
  Facade.UIManager:AsyncShowUI(UIName2ID.WeaponDebugView_GunSmith)
end

return WeaponDebugViewModule
