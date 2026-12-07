-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Tween.TweenManager
-- Debug sources: @TweenManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TweenManager = {}

-- Original source @TweenManager.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:Ctor]
TweenManager.Ctor = function(self)
  self._tweenList = {}
  self._newTweenList = {}
  self._bProcessingTick = false
end

-- Original source @TweenManager.lua, lines 27-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:Update]
TweenManager.Update = function(self, delta)
  local bShouldStop = true
  self._bProcessingTick = true
  for tween, state in pairs(self._tweenList) do
    bShouldStop = false
    if tween.isCancel or tween:update(delta) then
      self._newTweenList[tween] = false
    end
  end
  self._bProcessingTick = false
  for tween, state in pairs(self._newTweenList) do
    bShouldStop = false
    if state then
      self:AddTween(tween)
    else
      self:RemoveTween(tween)
    end
  end
  self._newTweenList = {}
  if bShouldStop then
    LuaTickController:Get():RemoveTick(self)
  end
end

-- Original source @TweenManager.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:CreateTweener]
TweenManager.CreateTweener = function(self, duration, subject, target, easing)
  local newTween = tween.new(duration, subject, target, easing)
  self:AddTween(newTween)
  return newTween
end

-- Original source @TweenManager.lua, lines 67-78.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:AddTween]
TweenManager.AddTween = function(self, tween)
  if self._bProcessingTick then
    self._newTweenList[tween] = true
  else
    self._tweenList[tween] = true
  end
  if not LuaTickController:Get():CheckIsRegisterd(self) then
    LuaTickController:Get():RegisterTick(self)
  end
end

-- Original source @TweenManager.lua, lines 81-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:RemoveTween]
TweenManager.RemoveTween = function(self, tween)
  if self._bProcessingTick then
    self._newTweenList[tween] = false
  else
    self._tweenList[tween] = nil
  end
end

-- Original source @TweenManager.lua, lines 89-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:Reset]
TweenManager.Reset = function(self)
  self._tweenList = {}
  self._newTweenList = {}
end

-- Original source @TweenManager.lua, lines 95-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:OnGameFlowChangeLeave]
TweenManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if not GF_CheckIsLoadingFlowType(gameFlowType) then
    self:Reset()
  end
end

-- Original source @TweenManager.lua, lines 102-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:OnGameFlowChangeEnter]
TweenManager.OnGameFlowChangeEnter = function(self, gameFlowType)
end

-- Original source @TweenManager.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.TweenManager][string:OnPostManagerCleanUp]
TweenManager.OnPostManagerCleanUp = function(self)
  self:Reset()
end

return TweenManager
