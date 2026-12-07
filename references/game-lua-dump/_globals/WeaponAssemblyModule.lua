-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @WeaponAssemblyModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponAssemblyModule = {}

-- Original source @WeaponAssemblyModule.lua, lines 16-19.
-- First live path: PRIMARY._G[string:CloseRuntimeAtlas]
WeaponAssemblyModule.CloseRuntimeAtlas = function()
  Facade.UIManager:CloseUIByHandle(RuntimeAtlasViewHandle)
  RuntimeAtlasViewHandle = nil
end

-- Original source @WeaponAssemblyModule.lua, lines 21-24.
-- First live path: PRIMARY._G[string:ShowRuntimeAtlas]
WeaponAssemblyModule.ShowRuntimeAtlas = function()
  CloseRuntimeAtlas()
  RuntimeAtlasViewHandle = Facade.UIManager:AsyncShowUI(UIName2ID.RuntimeAtlasView)
end

-- Original source @WeaponAssemblyModule.lua, lines 26-29.
-- First live path: PRIMARY._G[string:BeginAssemblyViewEditor]
WeaponAssemblyModule.BeginAssemblyViewEditor = function()
  UWeaponAssembleSubsystem.Get():InitSceneActor()
  Facade.UIManager:AsyncShowUI(UIName2ID.WeaponAssemblyEditor)
end

return WeaponAssemblyModule
