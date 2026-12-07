-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySOLChallengeSelecting
-- Debug sources: @AssemblySOLChallengeSelecting.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblySOLChallengeSelecting = {}

-- Original source @AssemblySOLChallengeSelecting.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySOLChallengeSelecting][string:Ctor]
AssemblySOLChallengeSelecting.Ctor = function(self)
  self._onShowAnimName = "WBP_SOLChallenge_Selecting_in"
  self._loopAnimName = "WBP_SOLChallenge_Selecting_loop"
  self._animCalled = false
end

-- Original source @AssemblySOLChallengeSelecting.lua, lines 17-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySOLChallengeSelecting][string:DisplayAnimation]
AssemblySOLChallengeSelecting.DisplayAnimation = function(self)
  if self._animCalled then
    return
  end
  self._animCalled = true
  local onShowAnim = self:_GetAnimation(self._onShowAnimName)
  if onShowAnim then
    self:PlayAnimation(onShowAnim, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    Timer.DelayCall(0.4, function()
      local loopAnim = self:_GetAnimation(self._loopAnimName)
      if loopAnim then
        self:PlayAnimation(loopAnim, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
      end
    end, self)
  end
end

-- Original source @AssemblySOLChallengeSelecting.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySOLChallengeSelecting][string:_GetAnimation]
AssemblySOLChallengeSelecting.GetAnimation = function(self, animName)
  return animName and self[animName]
end

return AssemblySOLChallengeSelecting
