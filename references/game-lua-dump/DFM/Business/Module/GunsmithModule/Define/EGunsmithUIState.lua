-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Define.EGunsmithUIState
-- Debug sources: @EGunsmithUIState.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EGunsmithUIState = {}

-- Original source @EGunsmithUIState.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Define.EGunsmithUIState][string:IsSameState]
EGunsmithUIState.IsSameState = function(leftUIState, rightUIState)
  return leftUIState == rightUIState
end

-- Original source @EGunsmithUIState.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Define.EGunsmithUIState][string:IsUnknownState]
EGunsmithUIState.IsUnknownState = function(uiState)
  return EGunsmithUIState.IsSameState(uiState, EGunsmithUIState.Unknown)
end

-- Original source @EGunsmithUIState.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Define.EGunsmithUIState][string:IsDefaultState]
EGunsmithUIState.IsDefaultState = function(uiState)
  return EGunsmithUIState.IsSameState(uiState, EGunsmithUIState.Default)
end

-- Original source @EGunsmithUIState.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Define.EGunsmithUIState][string:IsSimulateState]
EGunsmithUIState.IsSimulateState = function(uiState)
  return EGunsmithUIState.IsSameState(uiState, EGunsmithUIState.Simulate)
end

-- Original source @EGunsmithUIState.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Define.EGunsmithUIState][string:IsRangeState]
EGunsmithUIState.IsRangeState = function(uiState)
  return EGunsmithUIState.IsSameState(uiState, EGunsmithUIState.Range)
end

return EGunsmithUIState
