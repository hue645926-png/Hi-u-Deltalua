-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithUIStateData
-- Debug sources: @GunsmithUIStateData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIStateData = {}

-- Original source @GunsmithUIStateData.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIStateData][string:Ctor]
GunsmithUIStateData.Ctor = function(self)
  self._uiState = EGunsmithUIState.Default
  self._simulateUIAnimState = EGunsmithSimulateStatePropmtUIAnimState.Idle
end

-- Original source @GunsmithUIStateData.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIStateData][string:Destroy]
GunsmithUIStateData.Destroy = function(self)
end

-- Original source @GunsmithUIStateData.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIStateData][string:SetUIState]
GunsmithUIStateData.SetUIState = function(self, uiState)
  self._uiState = uiState
end

-- Original source @GunsmithUIStateData.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIStateData][string:SetSimulateUIAnimState]
GunsmithUIStateData.SetSimulateUIAnimState = function(self, animState)
  self._simulateUIAnimState = animState
end

-- Original source @GunsmithUIStateData.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIStateData][string:GetUIState]
GunsmithUIStateData.GetUIState = function(self)
  return self._uiState
end

-- Original source @GunsmithUIStateData.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIStateData][string:GetIsSimulateState]
GunsmithUIStateData.GetIsSimulateState = function(self)
  return EGunsmithUIState.IsSimulateState(self._uiState)
end

-- Original source @GunsmithUIStateData.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIStateData][string:GetSimulateUIAnimState]
GunsmithUIStateData.GetSimulateUIAnimState = function(self)
  return self._simulateUIAnimState
end

return GunsmithUIStateData
