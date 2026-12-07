-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectSOLChallengeNumber
-- Debug sources: @HeroSelectSOLChallengeNumber.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroSelectSOLChallengeNumber = {}

-- Original source @HeroSelectSOLChallengeNumber.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectSOLChallengeNumber][string:Ctor]
HeroSelectSOLChallengeNumber.Ctor = function(self)
  self._wtOnShowAnimName = "WBP_SOLChallenge_Number_in"
  self._cachedIndex = -1
end

-- Original source @HeroSelectSOLChallengeNumber.lua, lines 16-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectSOLChallengeNumber][string:DisplaySelectedIndex]
HeroSelectSOLChallengeNumber.DisplaySelectedIndex = function(self, index)
  loginfo("HeroSelectSOLChallengeNumber:DisplaySelectedIndex()", index)
  self:SetType(tonumber(index))
  if self._cachedIndex == index then
    return
  end
  local anim = self:_GetAnimation(self._wtOnShowAnimName)
  if anim then
    self:PlayWidgetAnim(anim)
  end
  self._cachedIndex = index
end

-- Original source @HeroSelectSOLChallengeNumber.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectSOLChallengeNumber][string:ResetCache]
HeroSelectSOLChallengeNumber.ResetCache = function(self)
  self._cachedIndex = -1
end

-- Original source @HeroSelectSOLChallengeNumber.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectSOLChallengeNumber][string:_GetAnimation]
HeroSelectSOLChallengeNumber.GetAnimation = function(self, animName)
  return animName and self[animName]
end

-- Original source @HeroSelectSOLChallengeNumber.lua, lines 41-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroSelectSOLChallengeNumber][string:OnAnimFinished]
HeroSelectSOLChallengeNumber.OnAnimFinished = function(self, anim)
  loginfo("HeroSelectSOLChallengeNumber:OnAnimFinished", tostring(anim))
  self:SetRenderOpacity(0.99)
  self:SetRenderOpacity(1.0)
end

return HeroSelectSOLChallengeNumber
