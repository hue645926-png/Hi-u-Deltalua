-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedbackListener
-- Debug sources: @CommonClickFeedbackListener.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonClickFeedbackListener = {}

-- Original source @CommonClickFeedbackListener.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedbackListener][string:Ctor]
CommonClickFeedbackListener.Ctor = function(self)
  self._wtBtn = self:Wnd("Button_138", UIButton)
  self._wtBtn:Event("OnReleased", self._OnBtnReleased, self)
  self:RemoveStateFromInVisibleGameHudState(GameHUDState.GHS_Settlement)
end

-- Original source @CommonClickFeedbackListener.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedbackListener][string:OnOpen]
CommonClickFeedbackListener.OnOpen = function(self)
end

-- Original source @CommonClickFeedbackListener.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedbackListener][string:OnClose]
CommonClickFeedbackListener.OnClose = function(self)
  loginfo("CommonClickFeedbackListener:OnClose")
end

-- Original source @CommonClickFeedbackListener.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedbackListener][string:OnShow]
CommonClickFeedbackListener.OnShow = function(self)
  loginfo("CommonClickFeedbackListener:OnShow")
end

-- Original source @CommonClickFeedbackListener.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedbackListener][string:OnHide]
CommonClickFeedbackListener.OnHide = function(self)
  loginfo("CommonClickFeedbackListener:OnHide")
end

-- Original source @CommonClickFeedbackListener.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedbackListener][string:_OnBtnReleased]
CommonClickFeedbackListener.OnBtnReleased = function(self)
  Module.CommonWidget.Config.Events.evtTriggerClickFeedback:Invoke()
end

return CommonClickFeedbackListener
