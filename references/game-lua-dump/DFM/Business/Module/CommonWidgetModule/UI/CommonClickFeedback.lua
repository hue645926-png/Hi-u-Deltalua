-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback
-- Debug sources: @CommonClickFeedback.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonClickFeedback = {}

-- Original source @CommonClickFeedback.lua, lines 9-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:Ctor]
CommonClickFeedback.Ctor = function(self)
  self._wtRootPanel = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._wtTipAnchorPanel = self:Wnd("DFCanvasPanel_45", UIWidgetBase)
end

-- Original source @CommonClickFeedback.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:OnOpen]
CommonClickFeedback.OnOpen = function(self)
  loginfo("CommonClickFeedback:OnOpen")
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtHideClickFeedback, self._HideCurrentFeedback, self)
  if Module.CommonWidget.Config.ClickFeedbackImpl == 1 then
    self:AddLuaEvent(Module.CommonWidget.Config.Events.evtTriggerClickFeedback, self._TriggerFeedback, self)
    if not self._triggerFeedbackCppHandle then
      self._triggerFeedbackCppHandle = UE.DFMGameHudDelegates.Get(GetGameInstance()).OnTriggerCommonClickFeedback:Add(self._TriggerFeedbackCpp, self)
    end
  end
end

-- Original source @CommonClickFeedback.lua, lines 26-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:OnClose]
CommonClickFeedback.OnClose = function(self)
  loginfo("CommonClickFeedback:OnClose")
  if self._triggerFeedbackCppHandle then
    UE.DFMGameHudDelegates.Get(GetGameInstance()).OnTriggerCommonClickFeedback:Remove(self._triggerFeedbackCppHandle)
    self._triggerFeedbackCppHandle = nil
  end
end

-- Original source @CommonClickFeedback.lua, lines 35-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:OnShow]
CommonClickFeedback.OnShow = function(self)
  loginfo("CommonClickFeedback:OnShow")
  if Module.CommonWidget.Config.ClickFeedbackImpl == 2 then
    self._buttonUpHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._OnMouseButtonUp, self)
  end
  self:_HideCurrentFeedback()
end

-- Original source @CommonClickFeedback.lua, lines 43-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:OnHide]
CommonClickFeedback.OnHide = function(self)
  loginfo("CommonClickFeedback:OnHide")
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
end

-- Original source @CommonClickFeedback.lua, lines 52-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:OnInitExtraData]
CommonClickFeedback.OnInitExtraData = function(self, datas)
end

-- Original source @CommonClickFeedback.lua, lines 55-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:_OnMouseButtonUp]
CommonClickFeedback.OnMouseButtonUp = function(self, ptrEvt)
  local ss = Facade.GameFlowManager:GetCurrentSubStage()
  if ss == ESubStage.SafeHouse3D or ss == ESubStage.Range then
    return
  end
  local screenPos = ptrEvt:GetScreenSpacePosition()
  if UE.DFMHudHelper.IsCursorUnderInteractableWidget(GetWorld(), screenPos) then
    return
  end
  self:_PlayClickFeedbackAt(screenPos)
end

-- Original source @CommonClickFeedback.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:_TriggerFeedback]
CommonClickFeedback.TriggerFeedback = function(self)
  local pos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  self:_PlayClickFeedbackAt(pos)
end

-- Original source @CommonClickFeedback.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:_TriggerFeedbackCpp]
CommonClickFeedback.TriggerFeedbackCpp = function(self, vec2)
  local pos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  self:_PlayClickFeedbackAt(pos)
end

-- Original source @CommonClickFeedback.lua, lines 80-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:_PlayClickFeedbackAt]
CommonClickFeedback.PlayClickFeedbackAt = function(self, screenPos)
  local geometry = self._wtRootPanel:GetCachedGeometry()
  local localPos = USlateBlueprintLibrary.AbsoluteToLocal(geometry, screenPos)
  self._wtTipAnchorPanel:HitTestInvisible()
  self._wtTipAnchorPanel.Slot:SetPosition(localPos)
  self:PlayWidgetAnim(self.WBP_Common_ClickFeedback_Click)
end

-- Original source @CommonClickFeedback.lua, lines 90-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:_HideCurrentFeedback]
CommonClickFeedback.HideCurrentFeedback = function(self)
  self:StopWidgetAnim(self.WBP_Common_ClickFeedback_Click)
  self._wtTipAnchorPanel:Collapsed()
end

-- Original source @CommonClickFeedback.lua, lines 96-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonClickFeedback][string:OnAnimFinished]
CommonClickFeedback.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Common_ClickFeedback_Click then
    self._wtTipAnchorPanel:Collapsed()
  end
end

return CommonClickFeedback
