-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel
-- Debug sources: @MicPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MicPanel = {}

-- Original source @MicPanel.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:OnClose].<upvalue:log>
MicPanel.OnClose = function(...)
  loginfo("[MicPanel]", ...)
end

-- Original source @MicPanel.lua, lines 26-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:Ctor]
MicPanel.Ctor = function(self)
  log("MicPanel:Ctor")
  self._mic_panel_up = "WBP_Mic_Panel_in_Up"
  self._mic_panel_down = "WBP_Mic_Panel_in_Down"
  self._curBtnType = EGVoiceButtonType.Close
  self._selectPress = false
  self._wtMicPanel = self:Wnd("VoicePanel", UIWidgetBase)
  self._wtCanvasPanel_0 = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtOffMic = self:Wnd("WBP_Chat_RangeSelection_3", UIWidgetBase)
  self._wtOffMicBtn = self._wtOffMic:Wnd("DFButton_0", UIButton)
  self._wtOffMicBtn:Event("OnClicked", self._OnMicBtnClick, self, EGVoiceButtonType.Close)
  self._wtTeamMic = self:Wnd("WBP_Chat_RangeSelection", UIWidgetBase)
  self._wtTeamMicBtn = self._wtTeamMic:Wnd("DFButton_0", UIButton)
  self._wtTeamMicBtn:Event("OnClicked", self._OnMicBtnClick, self, EGVoiceButtonType.Team)
  self._wtAllMic = self:Wnd("WBP_Chat_RangeSelection_1", UIWidgetBase)
  self._wtAllMicBtn = self._wtAllMic:Wnd("DFButton_0", UIButton)
  self._wtAllMicBtn:Event("OnClicked", self._OnMicBtnClick, self, EGVoiceButtonType.All)
  self._wtAllLine = self:Wnd("DFImage_1", UIWidgetBase)
  self._wtCampMic = self:Wnd("WBP_Chat_RangeSelection_2", UIWidgetBase)
  self._wtCampMicBtn = self._wtCampMic:Wnd("DFButton_0", UIButton)
  self._wtCampMicBtn:Event("OnClicked", self._OnMicBtnClick, self, EGVoiceButtonType.Camp)
  self._wtCampLine = self:Wnd("DFImage_2", UIWidgetBase)
  self._wtPressCheckBox = self:Wnd("wtCheckBoxSwitch", UICheckBox)
  self._wtPressCheckBox:SetCallback(self._OnPressCheckBoxStateChanged, self)
  self._wtVolume = self:Wnd("TeammateSpeaker_1", UITextBlock)
  self._wtVolumeName = self._wtVolume:Wnd("DFTextBlock_96", UITextBlock)
  self._wtVolumeValueSlider = self._wtVolume:Wnd("ValueSlider", UIWidgetBase)
  self._wtVolumeValueSlider:Event("OnValueChanged", self.OnSliderValueChanged, self)
  self._wtVolumeValueReportBtn = self._wtVolume:Wnd("WBP_CommonIconButton_2", UIWidgetBase)
  self._wtVolumeValueIndexPanel = self._wtVolume:Wnd("DFCanvasPanel_74", UIWidgetBase)
  self._wtVolumeName:SetText(Module.GVoice.Config.Loc.MicrophonePanelVolumeDesc)
  self._wtVolumeValueReportBtn:Collapsed()
  self._wtVolumeValueIndexPanel:Collapsed()
  self._bpBtnList = {
    [EGVoiceButtonType.Close] = self._wtOffMic,
    [EGVoiceButtonType.Team] = self._wtTeamMic,
    [EGVoiceButtonType.All] = self._wtAllMic,
    [EGVoiceButtonType.Camp] = self._wtCampMic
  }
  self._bpPressBtnList = {
    [EGVoiceButtonType.ClosePress] = self._wtOffMic,
    [EGVoiceButtonType.TeamPress] = self._wtTeamMic,
    [EGVoiceButtonType.AllPress] = self._wtAllMic,
    [EGVoiceButtonType.CampPress] = self._wtCampMic
  }
  if DFMGameNotch:IsFoldDevice() then
    DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self._OnFoldStatusChanged, self))
  end
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized, self)
end

-- Original source @MicPanel.lua, lines 87-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_OnMouseButtonUp]
MicPanel.OnMouseButtonUp = function(self, mouseEvent)
  log("MicPanel:OnMouseButtonDown")
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  local geometry = self._wtMicPanel:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  if not isUnder then
    UIManager:CloseUI(self)
  end
end

-- Original source @MicPanel.lua, lines 98-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_OnMicBtnClick]
MicPanel.OnMicBtnClick = function(self, buttonType)
  loginfo("MicPanel:_OnMicBtnClick ", buttonType)
  self:_SetButtonType(buttonType)
  UIManager:CloseUI(self)
end

-- Original source @MicPanel.lua, lines 104-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:OnOpen]
MicPanel.OnOpen = function(self)
  if Module.GVoice:IsCommanderGameMode() then
    if Module.GVoice:IsMicrophoneChannelAvailable(ESpeakingChanel.Camp) then
      self._wtCampMic:SelfHitTestInvisible()
      self._wtCampLine:SelfHitTestInvisible()
    else
      self._wtCampMic:Collapsed()
      self._wtCampLine:Collapsed()
    end
    if Module.GVoice:IsMicrophoneChannelAvailable(ESpeakingChanel.All) then
      self._wtAllMic:SelfHitTestInvisible()
      self._wtAllLine:SelfHitTestInvisible()
    else
      self._wtAllMic:Collapsed()
      self._wtAllLine:Collapsed()
    end
  else
    self._wtCampMic:Collapsed()
    self._wtCampLine:Collapsed()
  end
  self._curBtnType = Module.GVoice:GetMicrophoneButtonType()
  self._selectPress = Module.GVoice:IsPressButtonType(self._curBtnType)
  self._wtMicPanel:SetRenderOpacity(0)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnMouseButtonUp, self)
  local volume = Module.SystemSetting:GetMicrophoneVolume() or 100
  local volumePercent = volume / 100
  self._wtVolumeValueSlider:SetMinValue(0)
  self._wtVolumeValueSlider:SetMaxValue(1)
  self._wtVolumeValueSlider:SetValue(volumePercent)
  self._wtVolume:BP_SetSliderValue(volumePercent)
  self._wtPressCheckBox:SetIsChecked(self._selectPress, false)
  self:_RefreshMicPanel()
  self.mUpdatePosTimer = Timer.DelayCall(0.2, self._UpdatePanelPosition, self)
end

-- Original source @MicPanel.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_OnFoldStatusChanged]
MicPanel.OnFoldStatusChanged = function(self)
  loginfo("MicPanel:_OnFoldStatusChanged")
  self:_UpdatePanelPosition()
end

-- Original source @MicPanel.lua, lines 146-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_OnNotifyResolutionResized]
MicPanel.OnNotifyResolutionResized = function(self)
  loginfo("MicPanel:_OnNotifyResolutionResized")
  Timer.DelayCall(0.5, function()
    self:_UpdatePanelPosition()
  end)
end

-- Original source @MicPanel.lua, lines 153-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:ReleaseCurrentTimer]
MicPanel.ReleaseCurrentTimer = function(self)
  if self.mUpdatePosTimer then
    Timer.CancelDelay(self.mUpdatePosTimer)
    self.mUpdatePosTimer = nil
  end
end

-- Original source @MicPanel.lua, lines 160-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:OnInitExtraData]
MicPanel.OnInitExtraData = function(self, parentWidget, anchor, center, offset, fOnCloseCallback)
  self._parentWidget = parentWidget
  self.anchor, self.center, self.offset = anchor, center, offset
  self._fOnCloseCallback = fOnCloseCallback
end

-- Original source @MicPanel.lua, lines 166-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_UpdatePanelPosition]
MicPanel.UpdatePanelPosition = function(self)
  loginfo("MicPanel:_UpdatePanelPosition")
  if not self._parentWidget or not self._parentWidget.GetCachedGeometry then
    return
  end
  local parentWidget = self._parentWidget
  local panelWigdget = self._wtMicPanel
  local anchor, center, offset = self.anchor, self.center, self.offset
  local isIosPlatform = false
  if PLATFORM_IOS then
    isIosPlatform = true
  end
  if ChatLogic.IsInGameStage() or type(offset) == "userdata" then
    ChatLogic.AttachGvoiceWidgetTo(self, panelWigdget, parentWidget, self._wtCanvasPanel_0, offset, isIosPlatform)
  else
    UIUtil.AttachWidgetTo(self, panelWigdget, parentWidget, offset, anchor, center)
  end
  self._wtMicPanel:SetRenderOpacity(1)
  if anchor.Y > 0.5 then
    self:PlayWidgetAnim(self.WBP_Mic_Panel_in_Down)
  else
    self:PlayWidgetAnim(self.WBP_Mic_Panel_in_Up)
  end
end

-- Original source @MicPanel.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_SetButtonType]
MicPanel.SetButtonType = function(self, buttonType)
  self._curBtnType = self:_CorrectionButtonType(buttonType)
end

-- Original source @MicPanel.lua, lines 200-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_CorrectionButtonType]
MicPanel.CorrectionButtonType = function(self, buttonType)
  if buttonType == EGVoiceButtonType.Close then
    if self._selectPress then
      buttonType = EGVoiceButtonType.ClosePress
    end
  elseif buttonType == EGVoiceButtonType.Team then
    if self._selectPress then
      buttonType = EGVoiceButtonType.TeamPress
    end
  elseif buttonType == EGVoiceButtonType.All then
    if self._selectPress then
      buttonType = EGVoiceButtonType.AllPress
    end
  elseif buttonType == EGVoiceButtonType.Camp then
    if self._selectPress then
      buttonType = EGVoiceButtonType.CampPress
    end
  elseif buttonType == EGVoiceButtonType.ClosePress then
    if not self._selectPress then
      buttonType = EGVoiceButtonType.Close
    end
  elseif buttonType == EGVoiceButtonType.TeamPress then
    if not self._selectPress then
      buttonType = EGVoiceButtonType.Team
    end
  elseif buttonType == EGVoiceButtonType.CampPress and not self._selectPress then
    buttonType = EGVoiceButtonType.Camp
  end
  return buttonType
end

-- Original source @MicPanel.lua, lines 233-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_RefreshMicPanel]
MicPanel.RefreshMicPanel = function(self)
  local curBtnType = self._curBtnType
  if self._selectPress then
    for btnType, btn in pairs(self._bpPressBtnList) do
      local btnImagePath = Module.GVoice:GetMicrophoneButtonImagePath(btnType)
      local btnText = Module.GVoice:GetButtonText(btnType)
      btn:SetMicrophoneBtn(btnType == curBtnType, btnImagePath, btnText)
    end
  else
    for btnType, btn in pairs(self._bpBtnList) do
      local btnImagePath = Module.GVoice:GetMicrophoneButtonImagePath(btnType)
      local btnText = Module.GVoice:GetButtonText(btnType)
      btn:SetMicrophoneBtn(btnType == curBtnType, btnImagePath, btnText)
    end
  end
end

-- Original source @MicPanel.lua, lines 250-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:_OnPressCheckBoxStateChanged]
MicPanel.OnPressCheckBoxStateChanged = function(self, bChecked)
  self._selectPress = bChecked
  self._curBtnType = self:_CorrectionButtonType(self._curBtnType)
  self:_RefreshMicPanel()
end

-- Original source @MicPanel.lua, lines 256-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:OnClose]
MicPanel.OnClose__L256_266 = function(self)
  log("MicPanel:OnClose")
  Module.GVoice:SetMicrophoneButtonType(self._curBtnType, false, true)
  local gameInst = GetGameInstance()
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
  self:RemoveAllLuaEvent()
  if self._fOnCloseCallback then
    self._fOnCloseCallback()
  end
  self:ReleaseCurrentTimer()
end

-- Original source @MicPanel.lua, lines 268-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.UI.Widget.MicPanel][string:OnSliderValueChanged]
MicPanel.OnSliderValueChanged = function(self, value)
  loginfo("MicPanel:OnSliderValueChanged:", value)
  self._wtVolume:BP_SetSliderValue(value)
  value = math.ceil(value * 100)
  Module.SystemSetting:ProcessMicrophoneVolume(value)
end

return MicPanel
