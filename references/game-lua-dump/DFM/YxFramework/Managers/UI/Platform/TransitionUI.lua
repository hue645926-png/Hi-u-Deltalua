-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Platform.TransitionUI
-- Debug sources: @TransitionUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TransitionUI = {}

-- Original source @TransitionUI.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:Ctor]
TransitionUI.Ctor = function(self)
  self._safeHandle = nil
  self._waitingLoopHandle = nil
  self.onceMaxTransLimit = nil
  self._curTransitionChangeReason = ETransitionChangeReason.None
  self:SetIsIgnoreWorldForceGc(true)
  self:SetCppValue("bInterceptPreviewMouse", false)
end

-- Original source @TransitionUI.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:OnOpen]
TransitionUI.OnOpen = function(self)
  self.bIsFocusable = false
end

-- Original source @TransitionUI.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:OnShowBegin]
TransitionUI.OnShowBegin = function(self)
  self:StopAllAnimations()
end

-- Original source @TransitionUI.lua, lines 36-59.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:OnAnimStarted]
TransitionUI.OnAnimStarted = function(self, anim)
  local fadeInAnim = self.WBP_FrameTransition_in
  local fadeOutAnim = self.WBP_FrameTransition_out
  local loopAnim = self.WBP_FrameTransition_loop
  Timer.CancelDelay(self._safeHandle)
  self._safeHandle = nil
  Timer.CancelDelay(self._waitingLoopHandle)
  self._waitingLoopHandle = nil
  if anim == fadeInAnim then
  elseif anim == fadeOutAnim then
  elseif anim == loopAnim then
    local curTransitionLimit = DEFAULT_MAX_TRANS_LIMIT
    if self.onceMaxTransLimit and type(self.onceMaxTransLimit) == "number" and self.onceMaxTransLimit >= 0 then
      curTransitionLimit = self.onceMaxTransLimit
    end
    self._safeHandle = Timer.DelayCall(curTransitionLimit, self.ForceLeaveTransitionProcess, self, false)
    self.onceMaxTransLimit = nil
  end
end

-- Original source @TransitionUI.lua, lines 61-74.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:OnAnimFinished]
TransitionUI.OnAnimFinished = function(self, anim)
  local fadeInAnim = self.WBP_FrameTransition_in
  local fadeOutAnim = self.WBP_FrameTransition_out
  Timer.CancelDelay(self._waitingLoopHandle)
  self._waitingLoopHandle = nil
  if anim == fadeInAnim then
    self._waitingLoopHandle = Timer.DelayCall(WaitingLoopTime, self.DoWaitingLoopTransitionProcess, self)
    loginfo("[ 转场 Debug ]--------- [栈UI间隔] TransitionUI:OnAnimFinished(anim) fadein ani finished, wait time for loop ani", anim, self._lifeAniSpeedScale)
  elseif anim == fadeOutAnim then
  end
end

-- Original source @TransitionUI.lua, lines 76-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:DoWaitingLoopTransitionProcess]
TransitionUI.DoWaitingLoopTransitionProcess = function(self)
  local loopAnim = self.WBP_FrameTransition_loop
  self:PlayWidgetAnim(loopAnim, 0)
end

-- Original source @TransitionUI.lua, lines 82-89.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:ForceLeaveTransitionProcess]
TransitionUI.ForceLeaveTransitionProcess = function(self, bImmediately)
  self:SetTransitionReason(ETransitionChangeReason.None)
  Timer.CancelDelay(self._waitingLoopHandle)
  self._waitingLoopHandle = nil
  self:Hide(false, bImmediately)
  LuaGlobalEvents.evtOnTransitionChanged:Invoke(false, ETransitionChangeReason.None)
  logwarning("[ 转场 Debug ]---------- Loop【_ForceLeaveTransitionProcess】超时,强制解除Transition, 转场结束收尾")
end

-- Original source @TransitionUI.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:ManuelSetOnceMaxTransLimit]
TransitionUI.ManuelSetOnceMaxTransLimit = function(self, onceMaxTransLimit)
  self.onceMaxTransLimit = onceMaxTransLimit
end

-- Original source @TransitionUI.lua, lines 107-119.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:ShouldTransitionReasonCover]
TransitionUI.ShouldTransitionReasonCover = function(self, eTransitionChangeReason, bOperationEnter)
  if eTransitionChangeReason <= self._curTransitionChangeReason then
    if bOperationEnter then
      self:SetTransitionReason(eTransitionChangeReason)
    else
      self:SetTransitionReason(ETransitionChangeReason.None)
    end
    return true
  end
  logerror("[ 转场 Debug *优先级体系* ]---------- 当前转场无法被低优先级原因打断 ShouldTransitionReasonCover, eTransitionChangeReason", __DebugOnly_TransitionReasonName(eTransitionChangeReason), bOperationEnter)
  return false
end

-- Original source @TransitionUI.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.TransitionUI][string:SetTransitionReason]
TransitionUI.SetTransitionReason = function(self, eTransitionChangeReason)
  self._curTransitionChangeReason = setdefault(eTransitionChangeReason, ETransitionChangeReason.None)
end

return TransitionUI
