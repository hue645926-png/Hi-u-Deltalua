-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Define.EGunsmithSimulateStatePropmtUIAnimStat<truncated>
-- Debug sources: @EGunsmithSimulateStatePropmtUIAnimState.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EGunsmithSimulateStatePropmtUIAnimStat_truncated = {}

-- Original source @EGunsmithSimulateStatePropmtUIAnimState.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Define.EGunsmithSimulateStatePropmtUIAnimStat<truncated>][string:IsPlaying]
EGunsmithSimulateStatePropmtUIAnimStat_truncated.IsPlaying = function(animState)
  local bPlaying = animState > EGunsmithSimulateStatePropmtUIAnimState.Idle and animState < EGunsmithSimulateStatePropmtUIAnimState.Out
  return bPlaying
end

-- Original source @EGunsmithSimulateStatePropmtUIAnimState.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Define.EGunsmithSimulateStatePropmtUIAnimStat<truncated>][string:IsIdle]
EGunsmithSimulateStatePropmtUIAnimStat_truncated.IsIdle = function(animState)
  local bIdle = animState == EGunsmithSimulateStatePropmtUIAnimState.Idle
  return bIdle
end

-- Original source @EGunsmithSimulateStatePropmtUIAnimState.lua, lines 26-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Define.EGunsmithSimulateStatePropmtUIAnimStat<truncated>][string:Next]
EGunsmithSimulateStatePropmtUIAnimStat_truncated.Next = function(animState)
  animState = animState + 1
  if animState > EGunsmithSimulateStatePropmtUIAnimState.Out then
    animState = EGunsmithSimulateStatePropmtUIAnimState.Idle
  end
  return animState
end

return EGunsmithSimulateStatePropmtUIAnimStat_truncated
