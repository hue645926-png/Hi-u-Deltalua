-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonPopTips
-- Debug sources: @CommonPopTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPopTips = {}

-- Original source @CommonPopTips.lua, lines 10-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:Ctor]
CommonPopTips.Ctor = function(self)
  self._wtRichTipLabel = self:Wnd("wRichText", UITextBlock)
  self._wtNamedSlot = self:Wnd("Slot_R", UINamedSlot)
  self._duration = 1
  self._bShowGrid = false
  self._timerHandler = nil
  self._tipsParam = nil
end

-- Original source @CommonPopTips.lua, lines 23-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:OnShow]
CommonPopTips.OnShow = function(self)
end

-- Original source @CommonPopTips.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:OnClose]
CommonPopTips.OnClose = function(self)
  self:_ReleaseTimer()
end

-- Original source @CommonPopTips.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:_SetRichTip]
CommonPopTips.SetRichTip = function(self, text, duration)
  if text then
    self._wtRichTipLabel:SetText(text)
  end
  if duration then
    self._duration = duration
  end
end

-- Original source @CommonPopTips.lua, lines 41-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:_SetNameSlotContent]
CommonPopTips.SetNameSlotContent = function(self, bShowGrid, length, width)
  if bShowGrid then
    self._bShowGrid = bShowGrid
    self._length = length
    self._width = width
  else
    self._bShowGrid = false
    self._length = 0
    self._width = 0
  end
end

-- Original source @CommonPopTips.lua, lines 53-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:_SetPositive]
CommonPopTips.SetPositive = function(self, bPositive)
  bPositive = setdefault(bPositive, true)
  if self.Positive and self.BPSetPositive then
    self:SetCppValue("Positive", bPositive)
    self:BPSetPositive()
  end
end

-- Original source @CommonPopTips.lua, lines 61-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:_ShowNameSlot]
CommonPopTips.ShowNameSlot = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlot)
  if self._bShowGrid then
    Facade.UIManager:AddSubUI(self, UIName2ID.CommonSpaceGrid, self._wtNamedSlot, nil, self._length, self._width)
  end
end

-- Original source @CommonPopTips.lua, lines 68-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:_ReleaseTimer]
CommonPopTips.ReleaseTimer = function(self)
  Timer.CancelDelay(self._timerHandler)
  self._timerHandler = nil
end

-- Original source @CommonPopTips.lua, lines 73-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:OnAnimFinished]
CommonPopTips.OnAnimFinished = function(self, anim)
  if anim == self.Anima_AutoOut then
    self._tipsParam = nil
    if self.Positive and self.BPSetPositive then
      self:SetCppValue("Positive", true)
      self:BPSetPositive()
    end
    Module.CommonTips.Field:SetCommonTipsActivate(self, false)
  end
end

-- Original source @CommonPopTips.lua, lines 88-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:FadeOut]
CommonPopTips.FadeOut = function(self, speed)
  speed = setdefault(speed, 1)
  self:_ReleaseTimer()
  self:PlayAnimationForward(self.Anima_AutoOut, speed, false)
end

-- Original source @CommonPopTips.lua, lines 96-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:FadeIn]
CommonPopTips.FadeIn = function(self, speed)
  self._timerHandler = Timer.DelayCall(self._duration, function()
    self:FadeOut(1)
  end, self)
  speed = setdefault(speed, 1)
  self:PlayAnimationForward(self.Anima_AutoIn, speed, false)
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Message_Popup)
  end
end

-- Original source @CommonPopTips.lua, lines 114-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPopTips][string:SetTipsParams]
CommonPopTips.SetTipsParams = function(self, tipsParams)
  if not tipsParams then
    logerror("CommonPopTips:_TryNextTip missing parameter")
    Module.CommonTips.Field:SetCommonTipsActivate(self, false)
    return
  end
  self:_SetRichTip(tipsParams[1], tipsParams[2])
  self:_SetNameSlotContent(tipsParams[3], tipsParams[4], tipsParams[5])
  self:_SetPositive(tipsParams[6])
  self:_ShowNameSlot()
end

return CommonPopTips
