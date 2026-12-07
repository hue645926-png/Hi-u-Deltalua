-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel
-- Debug sources: @CustomLayoutBasePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutBasePanel = {}

-- Original source @CustomLayoutBasePanel.lua, lines 12-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:Ctor]
CustomLayoutBasePanel.Ctor = function(self)
  self._wtrootCanvas = self:Wnd("CanvasPanel_PlayerCtrl", UIWidgetBase)
  self._wtDragBtnInteract = self:Wnd("InteractDragBtn", UIButton)
  self._wtInteractUnFold = self:Wnd("DFImage_65", UIWidgetBase)
  self._interactFold = true
  self._wtDragBtnSpeaker = self:Wnd("ShowSpeakerBtn", UIButton)
  self._wtSpeakerChildPanel = self:Wnd("WBP_CustomScaleType_4", UIWidgetBase)
  self._wtDragBtnSpeaker.OnDraggableButtonScaleChange:Add(self._OnSpeakerBtnScaleChange, self)
  self._wtDragBtnSpeaker.OnLayoutDraggableButtonMove:Add(self._OnSpeakerBtnPosChange, self)
  self._wtDragBtnMic = self:Wnd("ShowVoicePanelBtn", UIButton)
  self._wtMicChildPanel = self:Wnd("WBP_CustomScaleType", UIWidgetBase)
  self._wtDragBtnMic.OnDraggableButtonScaleChange:Add(self._OnMicBtnScaleChange, self)
  self._wtDragBtnMic.OnLayoutDraggableButtonMove:Add(self._OnMicBtnPosChange, self)
  self._wtDragBtnMsg = self:Wnd("ShowMsgBtn", UIButton)
  self._wtMsgChildPanel = self:Wnd("WBP_CustomScaleType_5", UIWidgetBase)
  self._wtDragBtnMsg.OnDraggableButtonScaleChange:Add(self._OnMsgBtnScaleChange, self)
  self._wtDragBtnMsg.OnLayoutDraggableButtonMove:Add(self._OnMsgBtnPosChange, self)
  self._lastAttchBtnName = ""
end

-- Original source @CustomLayoutBasePanel.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:OnOpen]
CustomLayoutBasePanel.OnOpen = function(self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtAttachNewDragBtn, self.OnAttachNewDragBtn, self)
end

-- Original source @CustomLayoutBasePanel.lua, lines 59-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:OnAttachNewDragBtn]
CustomLayoutBasePanel.OnAttachNewDragBtn = function(self, newDragBtn)
  if self._lastAttchBtnName == "InteractDragBtn" or newDragBtn and newDragBtn:GetCustomName() == "InteractDragBtn" then
    self:InteractBtnTypeChange(newDragBtn)
  end
  if self._lastAttchBtnName == "ShowSpeakerBtn" or newDragBtn and newDragBtn:GetCustomName() == "ShowSpeakerBtn" then
    self:SpeakerBtnTypeChange(newDragBtn)
  end
  if self._lastAttchBtnName == "ShowVoicePanelBtn" or newDragBtn and newDragBtn:GetCustomName() == "ShowVoicePanelBtn" then
    self:MicBtnTypeChange(newDragBtn)
  end
  if self._lastAttchBtnName == "ShowMsgBtn" or newDragBtn and newDragBtn:GetCustomName() == "ShowMsgBtn" then
    self:MsgBtnTypeChange(newDragBtn)
  end
  self._lastAttchBtnName = newDragBtn and newDragBtn:GetCustomName() or ""
end

-- Original source @CustomLayoutBasePanel.lua, lines 83-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:FireModeBtnTypeChange]
CustomLayoutBasePanel.FireModeBtnTypeChange = function(self, newDragBtn)
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtDragBtnFireMode)
  local renderScale = self._wtDragBtnFireMode.RenderTransform.Scale.X
  local pos = slot:GetPosition()
  local delta = 93.0 * (renderScale - 1.0)
  if newDragBtn and newDragBtn:GetCustomName() == "DragBtnFireMode" then
    if self._weaponFold then
      self._wtImgWeaponFold:Collapsed()
      self._wtImgWeaponUnFold:Visible()
      pos.X = pos.X - delta
      slot:SetPosition(pos)
      slot:SetSize(FVector2D(320, 32))
      self._weaponFold = false
    end
  elseif not self._weaponFold then
    self._wtImgWeaponFold:Visible()
    self._wtImgWeaponUnFold:Collapsed()
    pos.X = pos.X + delta
    slot:SetPosition(pos)
    slot:SetSize(FVector2D(134, 32))
    self._weaponFold = true
  end
end

-- Original source @CustomLayoutBasePanel.lua, lines 140-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:InteractBtnTypeChange]
CustomLayoutBasePanel.InteractBtnTypeChange = function(self, newDragBtn)
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtDragBtnInteract)
  local renderScale = self._wtDragBtnInteract.RenderTransform.Scale.X
  local pos = slot:GetPosition()
  local deltaY = 98.0 * (renderScale - 1.0)
  if newDragBtn and newDragBtn:GetCustomName() == "InteractDragBtn" then
    if self._interactFold then
      self._wtInteractUnFold:Visible()
      pos.Y = pos.Y + deltaY
      slot:SetPosition(pos)
      slot:SetSize(FVector2D(544, 294))
      self._interactFold = false
    end
  elseif not self._interactFold then
    self._wtInteractUnFold:Collapsed()
    pos.Y = pos.Y - deltaY
    slot:SetPosition(pos)
    slot:SetSize(FVector2D(544, 98))
    self._interactFold = true
  end
end

-- Original source @CustomLayoutBasePanel.lua, lines 165-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:SpeakerBtnTypeChange]
CustomLayoutBasePanel.SpeakerBtnTypeChange = function(self, newDragBtn)
  if newDragBtn and newDragBtn:GetCustomName() == "ShowSpeakerBtn" then
    self._wtSpeakerChildPanel:Visible()
  else
    self._wtSpeakerChildPanel:Collapsed()
    return
  end
  Timer.DelayCall(0.1, self.UpdateChildPanelPos, self, self._wtDragBtnSpeaker, self._wtSpeakerChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 176-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:_OnSpeakerBtnScaleChange]
CustomLayoutBasePanel.OnSpeakerBtnScaleChange = function(self, newScale)
  self:UpdateChildPanelPos(self._wtDragBtnSpeaker, self._wtSpeakerChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:_OnSpeakerBtnPosChange]
CustomLayoutBasePanel.OnSpeakerBtnPosChange = function(self)
  self:UpdateChildPanelPos(self._wtDragBtnSpeaker, self._wtSpeakerChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 186-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:MicBtnTypeChange]
CustomLayoutBasePanel.MicBtnTypeChange = function(self, newDragBtn)
  if newDragBtn and newDragBtn:GetCustomName() == "ShowVoicePanelBtn" then
    self._wtMicChildPanel:Visible()
  else
    self._wtMicChildPanel:Collapsed()
    return
  end
  Timer.DelayCall(0.1, self.UpdateChildPanelPos, self, self._wtDragBtnMic, self._wtMicChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 197-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:_OnMicBtnScaleChange]
CustomLayoutBasePanel.OnMicBtnScaleChange = function(self, newScale)
  self:UpdateChildPanelPos(self._wtDragBtnMic, self._wtMicChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:_OnMicBtnPosChange]
CustomLayoutBasePanel.OnMicBtnPosChange = function(self)
  self:UpdateChildPanelPos(self._wtDragBtnMic, self._wtMicChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 207-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:MsgBtnTypeChange]
CustomLayoutBasePanel.MsgBtnTypeChange = function(self, newDragBtn)
  if newDragBtn and newDragBtn:GetCustomName() == "ShowMsgBtn" then
    self._wtMsgChildPanel:Visible()
  else
    self._wtMsgChildPanel:Collapsed()
    return
  end
  Timer.DelayCall(0.1, self.UpdateChildPanelPos, self, self._wtDragBtnMsg, self._wtMsgChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 218-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:_OnMsgBtnScaleChange]
CustomLayoutBasePanel.OnMsgBtnScaleChange = function(self, newScale)
  self:UpdateChildPanelPos(self._wtDragBtnMsg, self._wtMsgChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:_OnMsgBtnPosChange]
CustomLayoutBasePanel.OnMsgBtnPosChange = function(self)
  self:UpdateChildPanelPos(self._wtDragBtnMsg, self._wtMsgChildPanel)
end

-- Original source @CustomLayoutBasePanel.lua, lines 229-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:UpdateChildPanelPos]
CustomLayoutBasePanel.UpdateChildPanelPos = function(self, dragBtn, childPanel)
  local dragBtnGeometry = dragBtn:GetCachedGeometry()
  local dragBtnAbsolutePos = dragBtnGeometry:GetAbsolutePosition()
  local rootGeometry = self._wtrootCanvas:GetCachedGeometry()
  local rootSize = rootGeometry:GetLocalSize()
  local childInRootPos = USlateBlueprintLibrary.AbsoluteToLocal(rootGeometry, dragBtnAbsolutePos)
  local childGeometry = childPanel:GetCachedGeometry()
  local childSize = childGeometry:GetLocalSize() * childPanel.RenderTransform.Scale
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(childPanel)
  if not slot then
    return
  end
  local slotAnchor = FAnchors()
  local slotAligment = FVector2D(0, 0)
  local slotAnchorX = 0
  local slotAnchorY = 0
  if childSize.X < childInRootPos.X then
    slotAnchorX = 0
    slotAligment.X = 1
  else
    slotAnchorX = 1
    slotAligment.X = 0
  end
  if childSize.Y < rootSize.Y - childInRootPos.Y then
    slotAnchorY = 0
    slotAligment.Y = 0
  else
    slotAnchorY = 1
    slotAligment.Y = 1
  end
  slotAnchor.Minimum = FVector2D(slotAnchorX, slotAnchorY)
  slotAnchor.Maximum = FVector2D(slotAnchorX, slotAnchorY)
  slot:SetAnchors(slotAnchor)
  slot:SetAlignment(slotAligment)
  childPanel:SetRenderTransformPivot(slotAligment)
end

-- Original source @CustomLayoutBasePanel.lua, lines 268-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutBasePanel][string:OnClose]
CustomLayoutBasePanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
  if self._wtDragBtnSpeaker.OnDraggableButtonScaleChange then
    self._wtDragBtnSpeaker.OnDraggableButtonScaleChange:Clear()
  end
  if self._wtDragBtnSpeaker.OnLayoutDraggableButtonMove then
    self._wtDragBtnSpeaker.OnLayoutDraggableButtonMove:Clear()
  end
end

return CustomLayoutBasePanel
