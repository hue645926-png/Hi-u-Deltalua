-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MossModule.UI.MossMainPanel
-- Debug sources: @MossMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossMainPanel = {}

-- Original source @MossMainPanel.lua, lines 16-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:Ctor]
MossMainPanel.Ctor = function(self)
  loginfo("[MossMainPanel] Ctor:", self)
  self._wtMossBtn = self:Wnd("DFButton", UIButton)
  self._wtMossBtn:Event("OnClicked", self._OnMossBtnClick, self)
  self._wtMossCCCanvas = self:Wnd("DFCanvasPanel_98", UIWidgetBase)
  self._wtMossStateText = self:Wnd("DFTextBlock_95", UITextBlock)
  self._wtMossBtnIcon = self:Wnd("DFImage_Icon_01", UIImage)
  self._wtMossIcon = self:Wnd("DFImage_Icon_02", UIImage)
  self._wtMossIconPanel = self:Wnd("DFCanvasPanel_370", UIWidgetBase)
  self._wtMossCCCircle9 = self:Wnd("DFImage_Circle_9", UIWidgetBase)
  self._wtMossCCCircle10 = self:Wnd("DFImage_Circle_10", UIWidgetBase)
  self._wtMossCCCircle11 = self:Wnd("DFImage_Circle_11", UIWidgetBase)
  self._wtMossCCCircle12 = self:Wnd("DFImage_Circle_12", UIWidgetBase)
  self._wtMossCCCircle13 = self:Wnd("DFImage_Circle_13", UIWidgetBase)
  self._wtMossCCCircle14 = self:Wnd("DFImage_Circle_14", UIWidgetBase)
  self._wtMossPanel = self:Wnd("DFCanvasPanel_44", UIWidgetBase)
  self._wtSpeakingCountDownText = self:Wnd("DFRichTextBlock_61", UITextBlock)
  self._wtMossVoicePCPanelKeyTxt = self:Wnd("DFRichTextBlock_48", UITextBlock)
  self._wtMossVoiceBtn = self:Wnd("WBP_CommonButtonV3S1_130", DFCommonButtonOnly)
  self._wtMossAISwitchBtn = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  self._wtMossAISwitchBtn:Event("OnClicked", self._OnMossAISwitchBtnClick, self)
  self._wtMossSwitchAIPanel = self:Wnd("Panel_Info", UIWidgetBase)
  self._wtMossSwitchAIPanel:Collapsed()
  local mossAI = Module.Moss.Config.MossAI
  self._wtMossAI1 = self:Wnd("WBP_Moss_Main_Item_01", MossAIHead)
  self._wtMossAI1:BindClick(self._OnMossAIBtnClick, self)
  self._wtMossAI2 = self:Wnd("WBP_Moss_Main_Item_02", MossAIHead)
  self._wtMossAI2:BindClick(self._OnMossAIBtnClick, self)
  self._wtMossAI3 = self:Wnd("WBP_Moss_Main_Item_03", MossAIHead)
  self._wtMossAI3:BindClick(self._OnMossAIBtnClick, self)
  self._wtMossAI4 = self:Wnd("WBP_Moss_Main_Item_04", MossAIHead)
  self._wtMossAI4:BindClick(self._OnMossAIBtnClick, self)
  self._wtMossAI5 = self:Wnd("WBP_Moss_Main_Item_05", MossAIHead)
  self._wtMossAI5:BindClick(self._OnMossAIBtnClick, self)
  if IsHD() then
    self._wtMossVoiceBtn:Collapsed()
    self._wtMossBtn:Event("OnHovered", self._OnMossBtnHovered, self)
    self._wtMossBtn:Event("OnUnhovered", self._OnMossBtnUnhovered, self)
    local HDKeyIconBox = require("DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBox")
    self._wtHDKeyIcon = self:Wnd("WBP_CommonKeyIconBox_C_0", HDKeyIconBox)
    self._wtHDKeyIcon:InitByDisplayInputActionName("OpenMoss", true, 0, false)
  else
    self._wtMossVoicePCPanelKeyTxt:Collapsed()
    self._wtHDKeyIcon = self:Wnd("WBP_CommonKeyIconBox_C_0", UIWidgetBase)
    if self._wtHDKeyIcon then
      self._wtHDKeyIcon:Collapsed()
    end
    self._wtMossVoiceBtn:Event("OnPressed", self._OnMossVoiceBtnPress, self)
    self._wtMossVoiceBtn:Event("OnReleased", self._OnMossVoiceBtnRelease, self)
  end
  self._wtSpeakingPanel = self:Wnd("Panel_01", UIWidgetBase)
  self._wtAnalyzePanel = self:Wnd("Panel_02", UIWidgetBase)
  self._wtAnswerPanel = self:Wnd("Panel_03", UIWidgetBase)
  self._bShowMoss = false
  self._bMossSpeaked = false
  self._bNotNeedInit = false
  self._bPressMicro = false
  self._bWaitMossAnswer = false
  self._pressTime = 0
  self._bMossLinkFailed = false
  self._mossSpeakStartTime = 0
  self._bGroupAutoChat = false
  self._bStackViewChanging = false
  self._waitVoiceSwitchToTextTime = 0
  self._waitAnswerTime = 0
end

-- Original source @MossMainPanel.lua, lines 84-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:SetNotNeedInit]
MossMainPanel.SetNotNeedInit = function(self, bNotNeedInit)
  self._bNotNeedInit = bNotNeedInit
  loginfo("[MossMainPanel] SetNotNeedInit:", self._bNotNeedInit, self)
end

-- Original source @MossMainPanel.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:GetMossIsShowed]
MossMainPanel.GetMossIsShowed = function(self)
  return self._bShowMoss
end

-- Original source @MossMainPanel.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:GetMossSwitchIsShowed]
MossMainPanel.GetMossSwitchIsShowed = function(self)
  return self._bOpenSwitchPanel
end

-- Original source @MossMainPanel.lua, lines 97-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:OnOpen]
MossMainPanel.OnOpen = function(self)
  if self._bNotNeedInit then
    return
  end
  loginfo("[MossMainPanel] OnOpen NotNeedInit:", self._bNotNeedInit, self)
  self:AddLuaEvent(Server.MossServer.Events.evtOnMossNotInActive, self._OnMossNotInActive, self)
  self:AddLuaEvent(Server.MossServer.Events.evtOnMossOpen, self._OnMossOpen, self)
  self:AddLuaEvent(Server.MossServer.Events.evtPlayerIsBanned, self._OnPlayerIsBanned, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtOnGVoiceApplicationActive, self._OnApplicationActive, self)
end

-- Original source @MossMainPanel.lua, lines 108-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:OnClose]
MossMainPanel.OnClose = function(self)
  if self._bNotNeedInit then
    return
  end
  loginfo("[MossMainPanel] OnClose NotNeedInit:", self._bNotNeedInit, self)
  self:RemoveLuaEvent(Module.Moss.Config.evtOnMossNotInActive)
  self:RemoveLuaEvent(Module.Moss.Config.evtOnMossOpen)
  self:RemoveLuaEvent(Server.MossServer.Events.evtPlayerIsBanned)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtOnGVoiceApplicationActive)
  if self._bShowMoss then
    loginfo("[MossMainPanel] OnClose NeedClose moss")
    Server.MossServer:ResetMoss()
    self:ReleaseResetTimer()
  end
  self._wtMossAIList = nil
end

-- Original source @MossMainPanel.lua, lines 126-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:BindEvent]
MossMainPanel.BindEvent = function(self)
  loginfo("[MossMainPanel] BindEvent", self)
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIBeforeChange, self.OnStackViewBeforeChange, self)
  self:AddLuaEvent(Module.Moss.Config.evtOnMossRoomStateChange, self._OnMossRoomStateChange, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceSpeakStateChange, self._OnSpeakStateChange, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceRoomMemberSpeakStateChange, self._OnMossSpeakStateChanged, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtOnButtonMicroPressed, self._OnPCPressMicro, self)
  self:AddLuaEvent(Server.MossServer.Events.evtStartMoss, self._OnMossStart, self)
  self:AddLuaEvent(Server.MossServer.Events.evtOnStartMossFailed, self._OnStartMossFailed, self)
  self:AddLuaEvent(Server.MossServer.Events.evtNeedExitRoom, self._OnNeedExitRoom, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceStreamSpeechToText, self._OnGVoiceStreamSpeechToText, self)
  if IsHD() then
    if not self._hMossPadBackActionHandler then
      self._hMossPadBackActionHandler = self:AddInputActionBinding("CloseMoss", EInputEvent.IE_Pressed, self._GotoMainPanel, self, EDisplayInputActionPriority.Always)
      self._hMossSwitchAIActionHandler = self:AddInputActionBinding("SwitchMossAI", EInputEvent.IE_Pressed, self._OnMossAISwitchBtnClick, self, EDisplayInputActionPriority.Always)
      self._hMossSpeakActionHandler = self:AddHoldInputActionBinding("MossSpeak", self._OnMossBtnClick, self, EDisplayInputActionPriority.Always)
      self:AddHoldInputActionPressedBinding(self._hMossSpeakActionHandler, self._OnMossVoiceBtnPress, self)
      self:AddHoldInputActionReleaseBinding(self._hMossSpeakActionHandler, self._OnMossVoiceBtnRelease, self)
      WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.OnlyPad_Direction, self)
      local summaryList = {}
      table.insert(summaryList, {
        actionName = "CloseMoss",
        func = nil,
        caller = self,
        bUIOnly = true
      })
      self:_updateInputSummary(summaryList)
    end
    if not self._OnNotifyGamepadInputTypeChangedHandle then
      self._OnNotifyGamepadInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnGamepadChangeDetected:Add(CreateCPlusCallBack(self._HandleGamepadInputTypeChanged, self))
    end
  end
  self:AddLuaEvent(Module.GVoice.Config.Events.evtMicrophoneDeviceChange, self._OnMicrophoneDeviceChange, self)
end

-- Original source @MossMainPanel.lua, lines 157-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:OnStackViewBeforeChange]
MossMainPanel.OnStackViewBeforeChange = function(self, operaViewId, proStackOperaAction)
  loginfo("MossMainPanel:OnStackViewBeforeChange start")
  self._bStackViewChanging = true
end

-- Original source @MossMainPanel.lua, lines 162-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_updateInputSummary]
MossMainPanel.updateInputSummary = function(self, summaryList)
  loginfo("[MossMainPanel]  _updateInputSummary")
  if not self._bShowMoss then
    loginfo("[MossMainPanel]  _updateInputSummary return by moss not show")
    return
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, false)
end

-- Original source @MossMainPanel.lua, lines 172-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:RemoveEvent]
MossMainPanel.RemoveEvent = function(self)
  loginfo("[MossMainPanel] RemoveEvent", self)
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
  self:RemoveLuaEvent(Facade.UIManager.Events.evtStackUIBeforeChange)
  self:RemoveLuaEvent(Module.Moss.Config.evtOnMossRoomStateChange)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtGVoiceSpeakStateChange)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtGVoiceRoomMemberSpeakStateChange)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtOnButtonMicroPressed)
  self:RemoveLuaEvent(Server.MossServer.Events.evtStartMoss)
  self:RemoveLuaEvent(Server.MossServer.Events.evtOnStartMossFailed)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtMicrophoneDeviceChange)
  self:RemoveLuaEvent(Server.MossServer.Events.evtNeedExitRoom)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtGVoiceStreamSpeechToText)
  if IsHD() then
    if self._hMossPadBackActionHandler then
      self:RemoveInputActionBinding(self._hMossPadBackActionHandler)
      self._hMossPadBackActionHandler = nil
      self:RemoveInputActionBinding(self._hMossSwitchAIActionHandler)
      self._hMossSwitchAIActionHandler = nil
      self:RemoveHoldInputActionBinding(self._hMossSpeakActionHandler)
      self._hMossSpeakActionHandler = nil
      WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
      Module.CommonBar:RecoverBottomBarInputSummaryList()
    end
    if self._OnNotifyGamepadInputTypeChangedHandle then
      UGPInputDelegates.Get(GetGameInstance()).OnGamepadChangeDetected:Remove(self._OnNotifyGamepadInputTypeChangedHandle)
      self._OnNotifyGamepadInputTypeChangedHandle = nil
    end
  end
end

-- Original source @MossMainPanel.lua, lines 203-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:OnShow]
MossMainPanel.OnShow = function(self)
  if self._bNotNeedInit then
    return
  end
  loginfo("[MossMainPanel] OnShow NotNeedInit:", self._bNotNeedInit, self)
  self:SetMossIcon(Module.Moss.Field:GetSelectAI())
  self:SetMossState(MossState.Idle)
  self:CheckShowMoss(false)
  self:SetPCKey()
end

-- Original source @MossMainPanel.lua, lines 215-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:SetPCKey]
MossMainPanel.SetPCKey = function(self)
  if not IsHD() then
    return
  end
  local RichKeyIconStr = ""
  if WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad then
    if WidgetUtil.IsPSGamepad() then
      RichKeyIconStr = RichKeyIconStr .. " <dfmrichtext type=\"img\" width=\"38\" height=\"38\" align=\"-1\" id=\"KeyIcon_Gamepad_Special_Left_Sony\"/>"
    else
      RichKeyIconStr = RichKeyIconStr .. " <dfmrichtext type=\"img\" width=\"38\" height=\"38\" align=\"-1\" id=\"KeyIcon_Gamepad_Special_Left\"/>"
    end
  else
    local UDFHDKeySettingManager = import("DFHDKeySettingManager")
    local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
    local SettingRow = DFHDKeySettingMgr:GetRowByActionOrAxisName("KeepVoiceSpeaking", 0, true)
    local Keys = DFHDKeySettingMgr.GetValidKeysFromSettingRow(SettingRow, 0)
    for index, value in ipairs(Keys) do
      RichKeyIconStr = RichKeyIconStr .. " <dfmrichtext type=\"img\" width=\"38\" height=\"38\" align=\"-1\" id=\"KeyIcon_" .. Keys[index].KeyName .. "\"/>"
    end
  end
  self._wtMossVoicePCPanelKeyTxt:SetText(string.format(Module.Moss.Config.Loc.PCKeyText, RichKeyIconStr))
end

-- Original source @MossMainPanel.lua, lines 238-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:OnHide]
MossMainPanel.OnHide = function(self)
  if self._bNotNeedInit then
    return
  end
  loginfo("[MossMainPanel] OnHide NotNeedInit:", self._bNotNeedInit, self)
  if self._bShowMoss then
    loginfo("[MossMainPanel] OnHide NeedHide moss")
    self:_ShowMossPanel(false)
  end
  self:UnbindAction()
end

-- Original source @MossMainPanel.lua, lines 251-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:BindAction]
MossMainPanel.BindAction = function(self)
  if IsHD() and Server.MossServer:CheckIsOnOpen() then
    if self._hMossActionHandler == nil then
      loginfo("[MossMainPanel] BindAction", self)
      self._hMossActionHandler = self:AddInputActionBinding("OpenMoss", EInputEvent.IE_Pressed, self._OnMossBtnClick, self, EDisplayInputActionPriority.Always)
      self._hMossPadActionHandler = self:AddHoldInputActionBinding("OpenMoss", self._OnMossBtnClick, self, EDisplayInputActionPriority.Always)
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
      self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
    else
      loginfo("[MossMainPanel] BindAction already", self)
    end
  end
end

-- Original source @MossMainPanel.lua, lines 266-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_HandleGamepadInputTypeChanged]
MossMainPanel.HandleGamepadInputTypeChanged = function(self, GamepadInputType)
  if not IsHD() then
    return
  end
  self:SetPCKey()
end

-- Original source @MossMainPanel.lua, lines 273-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_HandleInputTypeChanged]
MossMainPanel.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType == EGPInputType.Gamepad and self._hMossPadActionHandler then
    self._wtHDKeyIcon:BP_ShowHoldProgressBarTips(true)
    self:AddHoldInputActionProgressedBinding(self._hMossPadActionHandler, self._OnConfirmBtnInLongPressing, self)
    self:AddHoldInputActionReleaseBinding(self._hMossPadActionHandler, self._OnConfirmBtnLongPressFinished, self)
  else
    self._wtHDKeyIcon:BP_ShowHoldProgressBarTips(false)
  end
  self:SetPCKey()
end

-- Original source @MossMainPanel.lua, lines 289-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnConfirmBtnInLongPressing]
MossMainPanel.OnConfirmBtnInLongPressing = function(self, Percent)
  if not IsHD() then
    return
  end
  if self._wtHDKeyIcon then
    self._wtHDKeyIcon:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @MossMainPanel.lua, lines 299-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnConfirmBtnLongPressFinished]
MossMainPanel.OnConfirmBtnLongPressFinished = function(self)
  if not IsHD() then
    return
  end
  if self._wtHDKeyIcon then
    self._wtHDKeyIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @MossMainPanel.lua, lines 310-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:UnbindAction]
MossMainPanel.UnbindAction = function(self)
  if IsHD() then
    if self._hMossActionHandler then
      loginfo("[MossMainPanel] UnbindAction", self)
      self:RemoveInputActionBinding(self._hMossActionHandler)
      self:RemoveHoldInputActionBinding(self._hMossPadActionHandler)
      self._hMossActionHandler = nil
      self._hMossPadActionHandler = nil
      if self._OnNotifyInputTypeChangedHandle then
        UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
        self._OnNotifyInputTypeChangedHandle = nil
      end
    else
      loginfo("[MossMainPanel] UnbindAction already", self)
    end
  end
end

-- Original source @MossMainPanel.lua, lines 330-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossStart]
MossMainPanel.OnMossStart = function(self)
  loginfo("[MossMainPanel] _OnMossStart", self)
  self._bMossLinkFailed = false
  if not self._bOpenSwitchPanel and self:GetMossState() == MossState.Idle then
    self:InitVoiceUI()
  end
end

-- Original source @MossMainPanel.lua, lines 338-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMicrophoneDeviceChange]
MossMainPanel.OnMicrophoneDeviceChange = function(self, bOpen)
  loginfo("[MossMainPanel] _OnMicrophoneDeviceChange:", bOpen, Module.GVoice:IsMicrophoneOpen())
  self._bMicroIsOpen = bOpen
  if bOpen then
    self:MossOpenVAD(false)
  end
  if bOpen and self:GetMossState() == MossState.Idle and not self._bOpenSwitchPanel then
    self:InitVoiceUI()
  end
end

-- Original source @MossMainPanel.lua, lines 349-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:CheckCanEnterSpeakState]
MossMainPanel.CheckCanEnterSpeakState = function(self)
  loginfo("[MossMainPanel] IsMicrophoneOpen:", Module.GVoice:IsMicrophoneOpen())
  return Module.Moss.Field:GetAllJoinRoom() and Module.GVoice:IsMicrophoneOpen()
end

-- Original source @MossMainPanel.lua, lines 354-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:MossOpenVAD]
MossMainPanel.MossOpenVAD = function(self, bOpen)
  if bOpen then
    Module.GVoice:Invoke(8621, 1, 0)
  else
    Module.GVoice:Invoke(8621, 0, 0)
  end
end

-- Original source @MossMainPanel.lua, lines 363-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:InitVoiceUI]
MossMainPanel.InitVoiceUI = function(self)
  loginfo("[MossMainPanel] InitVoiceUI", self)
  if self._bOpenSwitchPanel then
    loginfo("[MossMainPanel] InitVoiceUI return by open switch")
    return
  end
  self:EnableSwitchBtn(true)
  self:ShowMossIcon(true)
  self:ShowGroupSpeaking(false)
  if IsHD() then
    if Module.Moss.Field:GetAllJoinRoom() then
      Module.Moss.Field:ReStartVoice()
    else
      Module.Moss.Field:BannedVoice()
    end
  end
  if self:CheckCanEnterSpeakState() then
    self:_ShowMossVoiceBtn(true)
  else
    if not self._bMossLinkFailed then
      self._wtMossStateText:SetText(Module.Moss.Config.Loc.WaitLinkText)
    end
    self:_ShowMossVoiceBtn(false)
  end
  if self:CheckSelectedAIIsALL() then
    self:StartSendAutoChatTimer()
  else
    self:ResetAutoChatTimer()
  end
  self:StartResetTimer()
end

-- Original source @MossMainPanel.lua, lines 397-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnHandleMouseButtonUpEvent]
MossMainPanel.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if not self._bShowMoss then
    loginfo("[MossMainPanel] retuen by not show mosspanel")
    return
  end
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtMossPanel, absolutePoint)
  if not bInside then
    loginfo("[MossMainPanel] _OnHandleMouseButtonUpEvent Hide Moss")
    self:_ShowMoss(false)
  else
  end
end

-- Original source @MossMainPanel.lua, lines 414-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:OnAnimFinished]
MossMainPanel.OnAnimFinished = function(self, anim)
  if self._bCancelOnAnimFinished then
    loginfo("[MossMainPanel] CancelOnAnimFinished")
    return
  end
  if anim == self.Moss_Panel_Open then
    if self:GetMossState() == MossState.Idle then
      loginfo("[MossMainPanel] SetMossState play anim:Moss_panle_start_loop")
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_Normal_Loop)
    end
  elseif anim == self.Type0_Panel_01 then
    if self:GetMossState() == MossState.PlayerSpeakStart then
      self:SetMossState(MossState.PlayerSpeakEnd)
      loginfo("[MossMainPanel] SetMossState play anim:Moss_panle_01_loop")
      self:PlayAnimation(self.Moss_panle_01_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
    end
  elseif anim == self.Moss_panle_01_to_02 then
    self._wtSpeakingPanel:Collapsed()
    if self:GetMossState() == MossState.AnalyzeStart then
      self:SetMossState(MossState.AnalyzeEnd)
      loginfo("[MossMainPanel] SetMossState play anim:Moss_panle_02_loop")
      self:PlayAnimation(self.Moss_panle_02_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
    end
  elseif anim == self.Moss_panle_02_to_03 then
    self._wtAnalyzePanel:Collapsed()
    if self:GetMossState() == MossState.AnswerStart then
      self:SetMossState(MossState.AnswerEnd)
      loginfo("[MossMainPanel] SetMossState play anim:Moss_panle_03_loop")
      self:PlayAnimation(self.Moss_panle_03_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
    end
  elseif anim == self.Moss_panle_02_to_03_Icon then
    loginfo("[MossMainPanel] SetMossState play anim end:Moss_panle_02_to_03_Icon")
    self._wtAnalyzePanel:Collapsed()
    if self:GetMossState() == MossState.AnswerStart then
      self:SetMossState(MossState.AnswerEnd)
    end
  elseif anim == self.Moss_panle_03_to_start or anim == self.Moss_panle_03_Icon_to_start then
    if not self._bMossSpeaked then
      self._wtAnswerPanel:Collapsed()
      self:_ResetStartState()
    end
  elseif anim == self.Moss_panle_02_to_start then
    self._wtAnalyzePanel:Collapsed()
    self:_ResetStartState()
  elseif anim == self.Moss_panle_01_to_start then
    self._wtSpeakingPanel:Collapsed()
    self:_ResetStartState()
  elseif anim == self.Type1_Type0 or anim == self.Type1_Type0_close then
    self._wtMossSwitchAIPanel:Collapsed()
    self:InitVoiceUI()
  end
end

-- Original source @MossMainPanel.lua, lines 482-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_ResetStartState]
MossMainPanel.ResetStartState = function(self)
  loginfo("[MossMainPanel] _ResetStartState")
  if self:GetMossState() == MossState.ReturnIdle then
    self:ResetVoiceState()
    self:InitVoiceUI()
  end
end

-- Original source @MossMainPanel.lua, lines 491-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_sendAutoChat]
MossMainPanel.sendAutoChat = function(self)
  loginfo("[MossMainPanel] _sendAutoChat")
  Server.MossServer:SendAIAutoChat()
  self._bGroupAutoChat = true
  self._groupAutoChatCount = self._groupAutoChatCount + 1
  self._hDelaySendAutoChatHandler = nil
end

-- Original source @MossMainPanel.lua, lines 500-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_sendOpeningAutoChat]
MossMainPanel.sendOpeningAutoChat = function(self)
  loginfo("[MossMainPanel] _sendOpeningAutoChat")
  Server.MossServer:SendAIOpeningAutoChat()
  self._bGroupAutoChat = true
  self._hDelaySendOpeningAutoChatHandler = nil
  Module.Moss.Field:SetSendOpeningAutoChat(true)
end

-- Original source @MossMainPanel.lua, lines 508-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ResetAutoChatTimer]
MossMainPanel.ResetAutoChatTimer = function(self)
  if self._hDelaySendAutoChatHandler then
    loginfo("[MossMainPanel] ResetAutoChatTimer")
    Timer.CancelDelay(self._hDelaySendAutoChatHandler)
    self._hDelaySendAutoChatHandler = nil
  end
  if self._hDelaySendOpeningAutoChatHandler then
    loginfo("[MossMainPanel] ResetOpeningAutoChatTimer")
    Timer.CancelDelay(self._hDelaySendOpeningAutoChatHandler)
    self._hDelaySendOpeningAutoChatHandler = nil
  end
end

-- Original source @MossMainPanel.lua, lines 521-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:StartSendAutoChatTimer]
MossMainPanel.StartSendAutoChatTimer = function(self)
  self._bGroupAutoChat = false
  self:ResetAutoChatTimer()
  if Module.Moss.Field:GetSendOpeningAutoChat() then
    loginfo("[MossMainPanel] StartSendAutoChatTimer")
    self._groupAutoChatTotalCount = DFMGlobalConst.GetGlobalConstNumber("CCGroupChatRound", 3)
    self._groupAutoChatCount = self._groupAutoChatCount or 0
    if self._groupAutoChatTotalCount == 0 or self._groupAutoChatCount < self._groupAutoChatTotalCount then
      self._hDelaySendAutoChatHandler = Timer.DelayCall(5, self._sendAutoChat, self)
    end
  else
    loginfo("[MossMainPanel] StartSendOpeningAutoChatTimer")
    self._hDelaySendOpeningAutoChatHandler = Timer.DelayCall(4, self._sendOpeningAutoChat, self)
  end
end

-- Original source @MossMainPanel.lua, lines 537-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:StopMossAnim]
MossMainPanel.StopMossAnim = function(self, anim)
  if self.IsAnimationPlaying and self.StopAnimation and self:IsAnimationPlaying(anim) then
    self:StopAnimation(anim)
  end
end

-- Original source @MossMainPanel.lua, lines 543-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:PlayMossPanelLoopAnim]
MossMainPanel.PlayMossPanelLoopAnim = function(self)
  loginfo("[MossMainPanel] PlayMossPanelLoopAnim")
  self:PlayAnimation(self.type0_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @MossMainPanel.lua, lines 552-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:StopMossPanelLoopAnim]
MossMainPanel.StopMossPanelLoopAnim = function(self)
  loginfo("[MossMainPanel] StopMossPanelLoopAnim")
  self:StopMossAnim(self.type0_loop)
end

-- Original source @MossMainPanel.lua, lines 580-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossAISwitchBtnClick]
MossMainPanel.OnMossAISwitchBtnClick = function(self)
  loginfo("[MossMainPanel] _OnMossAISwitchBtnClick")
  self:StartResetTimer()
  if self._bOpenSwitchPanel then
    loginfo("[MossMainPanel] _OnMossAISwitchBtnClick already in switchPanel")
    return
  end
  if not self._bEnableSwitch then
    loginfo("[MossMainPanel] _OnMossAISwitchBtnClick disable switchAI")
    return
  end
  self:SetMossState(MossState.Idle)
  self:ResetAutoChatTimer()
  if self:CheckSelectedAIIsALL() and (self._mossSpeakStartTime ~= 0 or self._bGroupAutoChat) then
    Server.MossServer:SendInterruptAI(self:GetAISpeakTime())
    Module.GVoice:Invoke(9021, 0, 0)
    self._bGroupAutoChat = false
  end
  if self._bIsPlayingBackAnswerVoice then
    loginfo("[MossMainPanel] StopMossVoice by open switch")
    self._bIsPlayingBackAnswerVoice = false
    self._bMossSpeaked = false
    Module.Moss:StopMossVoice()
  end
  if Server.MossServer:CheckExistActiveAI() then
    if IsHD() then
      Module.Moss.Field:BannedVoice()
    end
    self:EnableSwitchBtn(false)
    self._bOpenSwitchPanel = true
    self:RefreshAI()
    self._wtMossSwitchAIPanel:Visible()
    self:ShowMossIcon(false)
    self:ShowGroupSpeaking(false)
    self._wtMossStateText:SetText(Module.Moss.Config.Loc.SelectMossAIText)
    self:_ShowMossVoiceBtn(false)
    if self._openAICount > 4 then
      self:PlayAnimation(self.Type0_Type1, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      self:PlayAnimation(self.Type0_Type1_open, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "Back",
      func = nil,
      caller = self,
      bUIOnly = true
    })
    table.insert(summaryList, {
      actionName = "SelectMossAI",
      func = nil,
      caller = self,
      bUIOnly = true
    })
    self:_updateInputSummary(summaryList)
    Module.Moss.Config.evtMossSwitchPanelOnShow:Invoke()
  else
    self:HideAllMoss()
  end
end

-- Original source @MossMainPanel.lua, lines 634-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossAIBtnClick]
MossMainPanel.OnMossAIBtnClick = function(self, mossAI)
  loginfo("[MossMainPanel] _OnMossAIBtnClick", mossAI)
  self:_GotoMainPanel()
  local selectedAI = Module.Moss.Field:GetSelectAI()
  if selectedAI == mossAI then
    return
  end
  local config = Module.Moss.Config
  Module.Moss.Field:SetSelectAI(mossAI)
  self._groupAutoChatCount = 0
  if mossAI ~= config.MossAI.ALL then
    Server.MossServer:SendInviteAIEnterRoom({
      config.MossAIOpenId[mossAI]
    }, self:GetAISpeakTime())
  else
    local inviteList = Server.MossServer:GetGroupActiveAI()
    Server.MossServer:SendInviteAIEnterRoom(inviteList, self:GetAISpeakTime())
    self._groupAutoChatCount = 0
    self:StartSendAutoChatTimer()
  end
  self:SetMossIcon(mossAI)
  self._bMossLinkFailed = false
end

-- Original source @MossMainPanel.lua, lines 656-676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_GotoMainPanel]
MossMainPanel.GotoMainPanel = function(self)
  loginfo("[MossMainPanel] _GotoMainPanel")
  if self._bOpenSwitchPanel then
    self._bOpenSwitchPanel = false
    if self._openAICount > 4 then
      self:PlayAnimation(self.Type1_Type0, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      self:PlayAnimation(self.Type1_Type0_close, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "CloseMoss",
      func = nil,
      caller = self,
      bUIOnly = true
    })
    self:_updateInputSummary(summaryList)
    if self._wtNavGroup then
      WidgetUtil.RemoveNavigationGroup(self)
      self._wtNavGroup = nil
    end
    Module.Moss.Config.evtMossSwitchPanelOnHide:Invoke()
  else
    self:_ShowMoss(false)
  end
end

-- Original source @MossMainPanel.lua, lines 678-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:SetMossIcon]
MossMainPanel.SetMossIcon = function(self, mossAI)
  if mossAI == Module.Moss.Config.MossAI.CC then
    self._wtMossBtnIcon:Collapsed()
  else
    self._wtMossBtnIcon:SelfHitTestInvisible()
  end
  self._wtMossBtnIcon:AsyncSetImagePath(Module.Moss.Config.MossAIIcon[mossAI], false)
  self._wtMossIcon:AsyncSetImagePath(Module.Moss.Config.MossAIIcon[mossAI], false)
end

-- Original source @MossMainPanel.lua, lines 688-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ShowMossIcon]
MossMainPanel.ShowMossIcon = function(self, bShow)
  bShow = setdefault(bShow, true)
  loginfo("[MossMainPanel] ShowMossIcon", bShow)
  if not bShow then
    self._wtMossIconPanel:Collapsed()
    self:ShowMossCircle(false)
    self:StopMossPanelLoopAnim()
  else
    self._wtMossIconPanel:SelfHitTestInvisible()
    self:ShowMossCircle(false)
    self:PlayMossPanelLoopAnim()
  end
end

-- Original source @MossMainPanel.lua, lines 709-726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ShowMossCircle]
MossMainPanel.ShowMossCircle = function(self, bShow)
  bShow = setdefault(bShow, true)
  if bShow then
    self._wtMossCCCircle9:SelfHitTestInvisible()
    self._wtMossCCCircle10:SelfHitTestInvisible()
    self._wtMossCCCircle11:SelfHitTestInvisible()
    self._wtMossCCCircle12:SelfHitTestInvisible()
    self._wtMossCCCircle13:SelfHitTestInvisible()
    self._wtMossCCCircle14:SelfHitTestInvisible()
  else
    self._wtMossCCCircle9:Collapsed()
    self._wtMossCCCircle10:Collapsed()
    self._wtMossCCCircle11:Collapsed()
    self._wtMossCCCircle12:Collapsed()
    self._wtMossCCCircle13:Collapsed()
    self._wtMossCCCircle14:Collapsed()
  end
end

-- Original source @MossMainPanel.lua, lines 728-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:EnableSwitchBtn]
MossMainPanel.EnableSwitchBtn = function(self, bEnable)
  loginfo("[MossMainPanel] EnableSwitchBtn", bEnable)
  self._wtMossAISwitchBtn:SetIsEnabled(bEnable)
  self._bEnableSwitch = bEnable
  if bEnable and not self._bOpenSwitchPanel then
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "CloseMoss",
      func = nil,
      caller = self,
      bUIOnly = true
    })
    table.insert(summaryList, {
      actionName = "SwitchMossAI",
      func = nil,
      caller = self,
      bUIOnly = true
    })
    self:_updateInputSummary(summaryList)
  end
end

-- Original source @MossMainPanel.lua, lines 741-750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_ShowMoss]
MossMainPanel.ShowMoss = function(self, bShow)
  bShow = setdefault(bShow, true)
  self:SetMossIcon(Module.Moss.Field:GetSelectAI())
  self:_ShowMossPanel(bShow)
  if IsHD() then
    self:_ShowMossBtn(not bShow)
  else
    self:_ShowMossBtn(not bShow)
  end
end

-- Original source @MossMainPanel.lua, lines 753-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_ShowMossBtn]
MossMainPanel.ShowMossBtn = function(self, bShow)
  bShow = setdefault(bShow, true)
  loginfo("[MossMainPanel] showMossBtn:", tostring(bShow))
  if bShow then
    self._wtMossBtn:Visible()
    if self:CheckSelectedAIIsCC() then
      self._wtMossCCCanvas:SelfHitTestInvisible()
      self:PlayAnimation(self.Moss_Loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
    else
      self._wtMossCCCanvas:Collapsed()
      self:StopMossAnim(self.Moss_Loop)
    end
  else
    self:StopMossAnim(self.Moss_Loop)
    self._wtMossBtn:Collapsed()
  end
end

-- Original source @MossMainPanel.lua, lines 772-779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:CheckSelectedAIIsCC]
MossMainPanel.CheckSelectedAIIsCC = function(self)
  local selectedAI = Module.Moss.Field:GetSelectAI()
  if selectedAI == Module.Moss.Config.MossAI.CC then
    return true
  else
    return false
  end
end

-- Original source @MossMainPanel.lua, lines 782-789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:CheckSelectedAIIsALL]
MossMainPanel.CheckSelectedAIIsALL = function(self)
  local selectedAI = Module.Moss.Field:GetSelectAI()
  if selectedAI == Module.Moss.Config.MossAI.ALL then
    return true
  else
    return false
  end
end

-- Original source @MossMainPanel.lua, lines 792-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:GetAISpeakTime]
MossMainPanel.GetAISpeakTime = function(self)
  local duration = 0
  if self._mossSpeakStartTime ~= 0 then
    duration = Facade.ClockManager:GetLocalTimestamp() - self._mossSpeakStartTime
  end
  self._mossSpeakStartTime = 0
  return duration
end

-- Original source @MossMainPanel.lua, lines 801-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:CheckSwitchPanel]
MossMainPanel.CheckSwitchPanel = function(self)
  loginfo("[MossMainPanel] CheckSwitchPanel", self._bOpenSwitchPanel)
  if self.SkipAnimation and self:IsValid() then
    self:SkipAnimation(self.Type1_Type0, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    self:SkipAnimation(self.Type1_Type0_close, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  if self._bOpenSwitchPanel then
    self._bOpenSwitchPanel = false
  end
end

-- Original source @MossMainPanel.lua, lines 813-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:OpenMossVoiceEffect]
MossMainPanel.OpenMossVoiceEffect = function(self)
  Module.GVoice:Invoke(8660, 1, 11, Module.Moss.Config.MossAIOpenId[Module.Moss.Config.MossAI.CC])
  Module.GVoice:Invoke(8660, 1, 10, Module.Moss.Config.MossAIOpenId[Module.Moss.Config.MossAI.DML])
  Module.GVoice:Invoke(8660, 1, 9, Module.Moss.Config.MossAIOpenId[Module.Moss.Config.MossAI.WL])
end

-- Original source @MossMainPanel.lua, lines 820-911.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_ShowMossPanel]
MossMainPanel.ShowMossPanel = function(self, bShow)
  loginfo("[MossMainPanel] showMossPanel:", tostring(bShow))
  bShow = setdefault(bShow, true)
  if bShow then
    self._bStackViewChanging = false
    Module.Moss.Field:PlayAllAIAudio()
    self:MossOpenVAD(false)
    self:OpenMossVoiceEffect()
    if not self._bShowMoss then
      if IsHD() and WidgetUtil.IsGamepad() and not self:GetInSafeHouse() then
        Module.CommonBar:SetIsSideBarVisible(false)
      end
      LuaTickController:Get():RegisterTick(self)
    end
    self._bShowMoss = true
    Module.Moss.Field:AddMossSelectCount()
    self:CheckSwitchPanel()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_Popup)
    Module.Moss.Config.evtMossPanelOnShow:Invoke()
    Module.Moss.Field:SetMossPanelIsShow(true)
    Module.Moss.Field:CancelStopTimer()
    self._wtMossPanel:Visible()
    self._bCancelOnAnimFinished = false
    self._wtAnalyzePanel:Collapsed()
    self._wtAnswerPanel:Collapsed()
    self._wtSpeakingPanel:Collapsed()
    self:ShowGroupSpeaking(false)
    self._bWaitMossAnswer = false
    self._bMossSpeaked = false
    self._bIsPlayingBackAnswerVoice = false
    self._bMossLinkFailed = false
    self._mossSpeakStartTime = 0
    self:BindEvent()
    self:InitVoiceUI()
    self:CheckJoinMossRoom()
    if self.PlayAnimation and self:IsValid() then
      self:PlayAnimation(self.Moss_Panel_Open, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
    if IsHD() and self:GetInSafeHouse() and self._hESCClickHandle == nil then
      self._hESCClickHandle = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._OnMossBtnClick, self, EDisplayInputActionPriority.UI_HUD)
    end
    Module.Moss.Field:AddOpenMossCount()
  else
    Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_Moss_Normal_Loop)
    Module.Moss.Field:SetMossPanelIsShow(false)
    if self._bShowMoss then
      Module.Moss.Field:StopAllAIAudio()
      if IsHD() and WidgetUtil.IsGamepad() and not self:GetInSafeHouse() and not self._bStackViewChanging then
        Module.CommonBar:SetIsSideBarVisible(true)
      end
      if self:CheckSelectedAIIsALL() and (self._mossSpeakStartTime ~= 0 or self._bGroupAutoChat) then
        Server.MossServer:SendInterruptAI(self:GetAISpeakTime())
        Module.GVoice:Invoke(9021, 0, 0)
        self._bGroupAutoChat = false
      end
      Module.Moss.Config.evtMossPanelOnHide:Invoke()
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_Close)
      LuaTickController:Get():RemoveTick(self)
      self:MossOpenVAD(true)
      Module.Moss.Field:DoSendMossUseLog()
      Module.Moss.Field:StartStopTimer()
      self:ExitMossRoom()
    end
    self:ResetAutoChatTimer()
    self:SetMossState(MossState.Idle)
    self._bPressMicro = false
    self._wtMossPanel:Collapsed()
    self:RemoveEvent()
    self:ReleaseVoiceHandler()
    self:ResetChatRoom()
    self._bShowMoss = false
    self._bCancelOnAnimFinished = true
    self._speakingOpenIdList = nil
    if self.StopAllAnimations and self:IsValid() then
      self:StopAllAnimations()
    end
    self:ReleaseResetTimer()
    self:CancelShowMossVoiceBtnTimer()
    if IsHD() and self:GetInSafeHouse() and self._hESCClickHandle then
      self:RemoveInputActionBinding(self._hESCClickHandle)
      self._hESCClickHandle = nil
    end
    if self._bIsPlayingBackAnswerVoice then
      loginfo("[MossMainPanel] StopMossVoice by close moss panel!")
      self._bIsPlayingBackAnswerVoice = false
      Module.Moss:StopMossVoice()
    end
  end
end

-- Original source @MossMainPanel.lua, lines 913-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:PlaySpeakingAnim]
MossMainPanel.PlaySpeakingAnim = function(self)
  loginfo("[MossMainPanel] PlaySpeakingAnim!")
  if IsHD() then
    self:_ShowMossVoiceBtn(false)
    self._wtMossStateText:SetText(Module.Moss.Config.Loc.SpeakingText)
  else
    self._wtMossVoiceBtn:SetMainTitle(Module.Moss.Config.Loc.SpeakingText)
  end
  self:EnableSwitchBtn(false)
  self:ShowMossIcon(false)
  self:SetMossState(MossState.PlayerSpeakStart)
  self._wtSpeakingPanel:SelfHitTestInvisible()
  self:PlayAnimation(self.Type0_Panel_01, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @MossMainPanel.lua, lines 929-944.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:PlayAnalyzeAnim]
MossMainPanel.PlayAnalyzeAnim = function(self)
  loginfo("[MossMainPanel] PlayAnalyzeAnim!")
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_Analyze)
  self:_ShowMossVoiceBtn(false)
  self._wtMossStateText:SetText(Module.Moss.Config.Loc.ParseText)
  self._hMossVoiceHandler = Timer.DelayCall(10, self._OnMossCantAnswer, self)
  self:ShowMossIcon(false)
  self:EnableSwitchBtn(false)
  if self:GetMossState() == MossState.PlayerSpeakStart then
    self._wtSpeakingPanel:Collapsed()
  end
  self:SetMossState(MossState.AnalyzeStart)
  self._wtAnalyzePanel:SelfHitTestInvisible()
  self:StopMossAnim(self.Moss_panle_01_loop)
  self:PlayAnimation(self.Moss_panle_01_to_02, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @MossMainPanel.lua, lines 946-977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:PlayAnswerAnim]
MossMainPanel.PlayAnswerAnim = function(self)
  loginfo("[MossMainPanel] PlayAnswerAnim! is group:", self._bGroupAutoChat)
  self._bWaitMossAnswer = false
  self:_ShowMossVoiceBtn(self:CheckSelectedAIIsALL())
  if IsHD() and self:CheckSelectedAIIsALL() then
    Module.Moss.Field:ReStartVoice()
  end
  self._wtMossStateText:SetText(Module.Moss.Config.Loc.AnswerText)
  if self:CheckSelectedAIIsALL() then
    self:EnableSwitchBtn(true)
    self:ShowGroupSpeaking(true)
  else
    self:EnableSwitchBtn(false)
  end
  if self:GetMossState() == MossState.PlayerSpeakStart or self:GetMossState() == MossState.PlayerSpeakEnd then
    self._wtSpeakingPanel:Collapsed()
  end
  if self:GetMossState() == MossState.AnalyzeStart then
    self._wtAnalyzePanel:Collapsed()
  end
  self:SetMossState(MossState.AnswerStart)
  self:StopMossAnim(self.Moss_panle_02_loop)
  if self:CheckSelectedAIIsCC() then
    self:ShowMossIcon(false)
    self._wtAnswerPanel:SelfHitTestInvisible()
    self:PlayAnimation(self.Moss_panle_02_to_03, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:ShowMossIcon(true)
    self:PlayAnimation(self.Moss_panle_02_to_03_Icon, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @MossMainPanel.lua, lines 979-989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:PlayAnswerReturnStartAnim]
MossMainPanel.PlayAnswerReturnStartAnim = function(self)
  loginfo("[MossMainPanel] PlayAnswerReturnStartAnim!")
  self:SetMossState(MossState.ReturnIdle)
  self._wtAnalyzePanel:Collapsed()
  self:StopMossAnim(self.Moss_panle_03_loop)
  if self:CheckSelectedAIIsCC() then
    self:PlayAnimation(self.Moss_panle_03_to_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:PlayAnimation(self.Moss_panle_03_Icon_to_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @MossMainPanel.lua, lines 991-997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:StopAllLoopAnim]
MossMainPanel.StopAllLoopAnim = function(self)
  loginfo("[MossMainPanel] StopAllLoopAnim!")
  self:StopMossPanelLoopAnim()
  self:StopMossAnim(self.Moss_panle_01_loop)
  self:StopMossAnim(self.Moss_panle_02_loop)
  self:StopMossAnim(self.Moss_panle_03_loop)
end

-- Original source @MossMainPanel.lua, lines 1000-1064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:RefreshAI]
MossMainPanel.RefreshAI = function(self)
  if self._wtNavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
  end
  if IsHD() then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtMossSwitchAIPanel, self, "Hittest")
  end
  local mossAI = Module.Moss.Config.MossAI
  self._openAICount = 0
  for key, value in pairs(mossAI) do
    if Module.Moss.Field:CheckAIIsOnOpen(value) then
      self._openAICount = self._openAICount + 1
    end
  end
  local bOpenAICountMore4 = self._openAICount > 4
  self._wtMossAIList = {}
  table.insert(self._wtMossAIList, self._wtMossAI1)
  table.insert(self._wtMossAIList, self._wtMossAI2)
  table.insert(self._wtMossAIList, self._wtMossAI3)
  if bOpenAICountMore4 then
    table.insert(self._wtMossAIList, self._wtMossAI5)
    table.insert(self._wtMossAIList, self._wtMossAI4)
  else
    table.insert(self._wtMossAIList, self._wtMossAI4)
    table.insert(self._wtMossAIList, self._wtMossAI5)
  end
  local mossItemCount = #self._wtMossAIList
  local count = 0
  if Module.Moss.Field:CheckAIIsOnOpen(mossAI.CC) then
    count = count + 1
    self._wtMossAIList[count]:SetData(mossAI.CC)
  end
  if Module.Moss.Field:CheckAIIsOnOpen(mossAI.WL) then
    count = count + 1
    self._wtMossAIList[count]:SetData(mossAI.WL)
  end
  if Module.Moss.Field:CheckAIIsOnOpen(mossAI.DML) then
    count = count + 1
    self._wtMossAIList[count]:SetData(mossAI.DML)
  end
  if Module.Moss.Field:CheckAIIsOnOpen(mossAI.SYD) then
    count = count + 1
    self._wtMossAIList[count]:SetData(mossAI.SYD)
  end
  if Module.Moss.Field:CheckAIIsOnOpen(mossAI.ALL) then
    count = count + 1
    self._wtMossAIList[count]:SetData(mossAI.ALL)
  end
  for i = 1, count do
    self._wtMossAIList[i]:SelfHitTestInvisible()
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self._wtMossAIList[i])
    end
  end
  if mossItemCount > count then
    for i = count + 1, mossItemCount do
      self._wtMossAIList[i]:Collapsed()
    end
  end
  if self._wtNavGroup then
    self._wtNavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
  end
end

-- Original source @MossMainPanel.lua, lines 1066-1087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:CheckShowMoss]
MossMainPanel.CheckShowMoss = function(self, bShow)
  bShow = setdefault(bShow, true)
  loginfo("[MossMainPanel] CheckShowMoss", bShow)
  if not Server.MossServer:CheckIsOnOpen() then
    self:HideAllMoss()
    return
  else
    if not IsHD() then
      self:SelfHitTestInvisible()
    end
    Module.Moss.Config.evtOnMossClose:Invoke(false)
  end
  if self._bShowMoss and bShow then
    return
  end
  if bShow and not Module.GVoice:IsMicrophoneAvailable(true, true) then
    return
  end
  self:_ShowMoss(bShow)
  self:BindAction()
end

-- Original source @MossMainPanel.lua, lines 1090-1103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:HideAllMoss]
MossMainPanel.HideAllMoss = function(self, bExitAILink)
  bExitAILink = setdefault(bExitAILink, true)
  loginfo("[MossMainPanel] HideAllMoss with ExitAILink!", bExitAILink)
  self:_ShowMossPanel(false)
  self:_ShowMossBtn(false)
  self:UnbindAction()
  if bExitAILink then
    Server.MossServer:ResetMoss()
  end
  if self.Collapsed and self:IsValid() then
    self:Collapsed()
  end
  Module.Moss.Config.evtOnMossClose:Invoke(true)
end

-- Original source @MossMainPanel.lua, lines 1106-1109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ExitAndCloseMossRoom]
MossMainPanel.ExitAndCloseMossRoom = function(self)
  loginfo("[MossMainPanel] ExitAndCloseMossRoom!")
  self:HideAllMoss()
end

-- Original source @MossMainPanel.lua, lines 1112-1115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ExitMossRoom]
MossMainPanel.ExitMossRoom = function(self)
  loginfo("[MossMainPanel] ExitMossRoom!")
  Module.Moss.Field:ExitMossRoom()
end

-- Original source @MossMainPanel.lua, lines 1117-1120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossNotInActive]
MossMainPanel.OnMossNotInActive = function(self)
  loginfo("[MossMainPanel] _OnMossNotInActive!")
  self:ExitAndCloseMossRoom()
end

-- Original source @MossMainPanel.lua, lines 1122-1125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnPlayerIsBanned]
MossMainPanel.OnPlayerIsBanned = function(self)
  loginfo("[MossMainPanel] _OnPlayerIsBanned!")
  self:ExitAndCloseMossRoom()
end

-- Original source @MossMainPanel.lua, lines 1127-1144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossCantAnswer]
MossMainPanel.OnMossCantAnswer = function(self)
  loginfo("[MossMainPanel] _OnMossCantAnswer!")
  Module.Moss.Field:AddMossAnswerTime(-1, Module.GVoice:IsLocalASREnable())
  local voiceName = Module.Moss.Field:GetCantAnswerVoice()
  local bPlaySuccess = Module.Moss:PlayMossVoice(voiceName, self._OnMossCantAnswerPlayEnd, self)
  if not bPlaySuccess then
    logerror("[MossMainPanel] play voice failed!")
    self:SetMossState(MossState.ReturnIdle)
    self:StopMossAnim(self.Moss_panle_02_loop)
    self:PlayAnimation(self.Moss_panle_02_to_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self._wtMossStateText:SetText(Module.Moss.Config.Loc.AnswerText)
    self._bIsPlayingBackAnswerVoice = true
    self._bMossSpeaked = true
    self:PlayAnswerAnim()
  end
end

-- Original source @MossMainPanel.lua, lines 1146-1155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossCantAnswerPlayEnd]
MossMainPanel.OnMossCantAnswerPlayEnd = function(self)
  loginfo("[MossMainPanel] _OnMossCantAnswerPlayEnd")
  if isvalid(self) and not hasdestroy(self) then
    self._bIsPlayingBackAnswerVoice = false
    self._bMossSpeaked = false
    self:PlayAnswerReturnStartAnim()
  else
    logerror("[MossMainPanel] MossMainPanel already release!")
  end
end

-- Original source @MossMainPanel.lua, lines 1157-1164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossOpen]
MossMainPanel.OnMossOpen = function(self, bOpen)
  loginfo("[MossMainPanel] _OnMossOpen:", bOpen)
  if not bOpen then
    self:ExitAndCloseMossRoom()
    return
  end
  self:OnShow()
end

-- Original source @MossMainPanel.lua, lines 1166-1168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:GetInSafeHouse]
MossMainPanel.GetInSafeHouse = function(self)
  return Module.Moss:GetInSafeHouse()
end

-- Original source @MossMainPanel.lua, lines 1171-1175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_ShowMossByDevice]
MossMainPanel.ShowMossByDevice = function(self, bShow)
  bShow = setdefault(bShow, true)
  self:_ShowMossPanel(bShow)
  self:_ShowMossBtn(false)
end

-- Original source @MossMainPanel.lua, lines 1177-1196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_ShowMossVoiceBtn]
MossMainPanel.ShowMossVoiceBtn = function(self, bShow)
  bShow = setdefault(bShow, true)
  loginfo("[MossMainPanel] ShowMossVoiceBtn:", bShow)
  if bShow then
    if IsHD() then
      self._wtMossVoicePCPanelKeyTxt:SelfHitTestInvisible()
    else
      self._wtMossVoiceBtn:Visible()
      self._wtMossVoiceBtn:SetMainTitle(Module.Moss.Config.Loc.PressSpeakText)
    end
    self._wtMossStateText:Collapsed()
  else
    if IsHD() then
      self._wtMossVoicePCPanelKeyTxt:Collapsed()
    else
      self._wtMossVoiceBtn:Collapsed()
    end
    self._wtMossStateText:SelfHitTestInvisible()
  end
end

-- Original source @MossMainPanel.lua, lines 1198-1204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:StartResetTimer]
MossMainPanel.StartResetTimer = function(self)
  loginfo("[MossMainPanel] StartResetTimer!")
  self:ReleaseResetTimer()
  self._hMossResetTimer = Timer:NewIns(120, 1)
  self._hMossResetTimer:AddListener(self.CloseMossAndExit, self)
  self._hMossResetTimer:Start()
end

-- Original source @MossMainPanel.lua, lines 1206-1214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ReleaseResetTimer]
MossMainPanel.ReleaseResetTimer = function(self)
  if self._hMossResetTimer then
    loginfo("[MossMainPanel] ReleaseResetTimer!")
    self._hMossResetTimer:Release()
    self._hMossResetTimer = nil
  else
    loginfo("[MossMainPanel] ReleaseResetTimer already!")
  end
end

-- Original source @MossMainPanel.lua, lines 1217-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:CloseMossAndExit]
MossMainPanel.CloseMossAndExit = function(self)
  loginfo("[MossMainPanel] CloseMossAndExit!")
  self:CheckShowMoss(false)
  Server.MossServer:ResetMoss()
end

-- Original source @MossMainPanel.lua, lines 1224-1240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossRoomStateChange]
MossMainPanel.OnMossRoomStateChange = function(self, openId, bJoin)
  loginfo("[MossMainPanel] _OnMossRoomStateChange", openId, bJoin)
  if bJoin then
    if openId ~= 0 and not Module.Moss.Field:GetAllJoinRoom() then
      return
    end
  else
    local selectAIOpenIdList = Module.Moss.Field:GetSelectAIOpenIdList()
    if not table.contains(selectAIOpenIdList, openId) then
      return
    end
  end
  if not self._bOpenSwitchPanel and self:GetMossState() == MossState.Idle then
    self:InitVoiceUI()
  end
end

-- Original source @MossMainPanel.lua, lines 1242-1251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnSpeakStateChange]
MossMainPanel.OnSpeakStateChange = function(self, isSpeaking)
  if self._isSpeaking == isSpeaking then
    return
  end
  loginfo("[MossMainPanel] I am speaking:", isSpeaking)
  self._isSpeaking = isSpeaking
  if isSpeaking then
    Module.Moss.Field:SetSpeaking()
  end
end

-- Original source @MossMainPanel.lua, lines 1253-1322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossSpeakStateChanged]
MossMainPanel.OnMossSpeakStateChanged = function(self, roomName, roomChannel, openId, isSpeaking)
  if roomName == Module.Moss.Field:GetMossRoomName() then
    loginfo("[MossMainPanel] moss speaker:", openId, isSpeaking)
    if not Server.MossServer:CheckOpenIdIsAI(openId) then
      return
    end
    if isSpeaking then
      Module.Moss.Field:AddMossAnswerTime(MathUtil.GetTheSecondDecimal(self._waitAnswerTime), Module.GVoice:IsLocalASREnable())
      self._speakingOpenIdList = self._speakingOpenIdList or {}
      if not table.contains(self._speakingOpenIdList, openId) then
        table.insert(self._speakingOpenIdList, openId)
      end
      if self._bIsPlayingBackAnswerVoice then
        loginfo("[MossMainPanel] StopMossVoice by speak!")
        self._bIsPlayingBackAnswerVoice = false
        self._bMossSpeaked = false
        Module.Moss:StopMossVoice()
      end
      if not self._bMossSpeaked then
        if self._mossSpeakStartTime == 0 then
          self._mossSpeakStartTime = Facade.ClockManager:GetLocalTimestamp()
        end
        self._bMossSpeaked = true
        if self:CheckSelectedAIIsALL() then
          self:ResetAutoChatTimer()
          if not self._bPressMicro and not self._bOpenSwitchPanel then
            self:ShowGroupSpeaking(true)
          end
        end
        if self._DelayShowVoiceHandler then
          loginfo("[MossMainPanel] moss speak start DelayShowVoiceHandler already exist,cancel timer!")
          Timer.CancelDelay(self._DelayShowVoiceHandler)
          self._DelayShowVoiceHandler = nil
        else
          Module.Moss.Field:AddMossAnswerCount()
          if not self._bPressMicro and not self._bOpenSwitchPanel then
            self:PlayAnswerAnim()
          end
          self:ReleaseVoiceHandler()
        end
      end
    else
      if not table.isempty(self._speakingOpenIdList) and table.contains(self._speakingOpenIdList, openId) then
        table.removebyvalue(self._speakingOpenIdList, openId)
        if not table.isempty(self._speakingOpenIdList) then
          return
        end
      else
        loginfo("[MossMainPanel] moss speaker false,but no answer:", openId, isSpeaking)
        return
      end
      if self._bMossSpeaked then
        self._bMossSpeaked = false
        if self._bPressMicro or self._bOpenSwitchPanel then
          return
        end
        self:ShowGroupSpeaking(false)
        if self._DelayShowVoiceHandler then
          loginfo("[MossMainPanel] moss speak end DelayShowVoiceHandler already exist,cancel timer!")
          Timer.CancelDelay(self._DelayShowVoiceHandler)
          self._DelayShowVoiceHandler = nil
        end
        self._DelayShowVoiceHandler = Timer.DelayCall(1, self.DelayShowMossVoiceBtn, self)
      end
    end
  end
end

-- Original source @MossMainPanel.lua, lines 1324-1330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:DelayShowMossVoiceBtn]
MossMainPanel.DelayShowMossVoiceBtn = function(self)
  loginfo("[MossMainPanel] DelayShowMossVoiceBtn")
  self._bMossSpeaked = false
  self._bWaitMossAnswer = false
  self._DelayShowVoiceHandler = nil
  self:PlayAnswerReturnStartAnim()
end

-- Original source @MossMainPanel.lua, lines 1332-1338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:CancelShowMossVoiceBtnTimer]
MossMainPanel.CancelShowMossVoiceBtnTimer = function(self)
  if self._DelayShowVoiceHandler then
    loginfo("[MossMainPanel] CancelShowMossVoiceBtnTimer!")
    Timer.CancelDelay(self._DelayShowVoiceHandler)
    self._DelayShowVoiceHandler = nil
  end
end

-- Original source @MossMainPanel.lua, lines 1340-1351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnPCPressMicro]
MossMainPanel.OnPCPressMicro = function(self, bPress)
  loginfo("[MossMainPanel] moss OnPCPressMicro press micro:", bPress)
  if WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad then
    loginfo("[MossMainPanel] moss OnPCPressMicro return by pad!")
    return
  end
  if bPress then
    self:_OnMossVoiceBtnPress()
  else
    self:_OnMossVoiceBtnRelease()
  end
end

-- Original source @MossMainPanel.lua, lines 1353-1356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:SetMossState]
MossMainPanel.SetMossState = function(self, state)
  loginfo("[MossMainPanel] SetMossState:", state)
  self._mossState = state
end

-- Original source @MossMainPanel.lua, lines 1358-1361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:GetMossState]
MossMainPanel.GetMossState = function(self)
  loginfo("[MossMainPanel] GetMossState:", self._mossState)
  return self._mossState
end

-- Original source @MossMainPanel.lua, lines 1363-1365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:CheckJoinMossRoom]
MossMainPanel.CheckJoinMossRoom = function(self)
  Module.Moss.Field:CheckJoinMossRoom()
end

-- Original source @MossMainPanel.lua, lines 1367-1371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ResetChatRoom]
MossMainPanel.ResetChatRoom = function(self)
  if self._bShowMoss then
    Module.Moss.Field:ResetChatRoom()
  end
end

-- Original source @MossMainPanel.lua, lines 1373-1424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossVoiceBtnPress]
MossMainPanel.OnMossVoiceBtnPress = function(self)
  self:ReleaseResetTimer()
  if not self:CheckCanEnterSpeakState() then
    loginfo("[MossMainPanel] cant press mic because not all join room!")
    return
  end
  if self._bOpenSwitchPanel then
    loginfo("[MossMainPanel] cant press mic because in switch panel!")
    return
  end
  if self._bMossSpeaked then
    if self:CheckSelectedAIIsALL() then
      loginfo("[MossMainPanel] can press mic because in moss is speak by group!")
    else
      loginfo("[MossMainPanel] cant press mic because in moss is speak!")
      return
    end
  end
  if self._bWaitMossAnswer then
    loginfo("[MossMainPanel] moss OnPCPressMicro waiting answer!")
    return
  end
  self._bPressMicro = true
  if self._bIsPlayingBackAnswerVoice then
    loginfo("[MossMainPanel] StopMossVoice by Press mic!")
    self._bIsPlayingBackAnswerVoice = false
    self._bMossSpeaked = false
    Module.Moss:StopMossVoice()
  end
  loginfo(string.format("[MossMainPanel] before btn press set true,micro available:%s,micro open:%s,speaker open:%s", Module.GVoice:IsMicrophoneAvailable(), Module.GVoice:IsMicrophoneOpen(), Module.GVoice:IsSpeakerOpen()))
  if not IsHD() or WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad then
    Module.GVoice:SetMicrophoneButtonPress(true)
  end
  self:MossOpenVAD(false)
  loginfo(string.format("[MossMainPanel] after btn press set true,micro available:%s,micro open:%s,speaker open:%s", Module.GVoice:IsMicrophoneAvailable(), Module.GVoice:IsMicrophoneOpen(), Module.GVoice:IsSpeakerOpen()))
  if self:CheckSelectedAIIsALL() then
    if self._mossSpeakStartTime ~= 0 or self._bGroupAutoChat then
      Server.MossServer:SendInterruptAI(self:GetAISpeakTime())
      Module.GVoice:Invoke(9021, 0, 0)
      self._bGroupAutoChat = false
    end
    self._groupAutoChatCount = 0
    self:ResetAutoChatTimer()
  end
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_Moss_Normal_Loop)
  self._pressTime = 0
  self:PlaySpeakingAnim()
  self:ShowCoundDown(true)
end

-- Original source @MossMainPanel.lua, lines 1426-1471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossVoiceBtnRelease]
MossMainPanel.OnMossVoiceBtnRelease = function(self)
  if not self._bPressMicro then
    loginfo("[MossMainPanel]:_OnPCPressMicro release pressMicro but not pressed!")
    return
  end
  if self._bOpenSwitchPanel then
    loginfo("[MossMainPanel] cant release mic because in switch panel!")
    return
  end
  if self:GetMossState() ~= MossState.PlayerSpeakStart and self:GetMossState() ~= MossState.PlayerSpeakEnd then
    self._bPressMicro = false
    return
  end
  loginfo(string.format("[MossMainPanel] before btn press set false,micro available:%s,micro open:%s,speaker open:%s", Module.GVoice:IsMicrophoneAvailable(), Module.GVoice:IsMicrophoneOpen(), Module.GVoice:IsSpeakerOpen()))
  if not IsHD() or WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad then
    Module.GVoice:SetMicrophoneButtonPress(false)
  end
  loginfo(string.format("[MossMainPanel] after btn press set false,micro available:%s,micro open:%s,speaker open:%s", Module.GVoice:IsMicrophoneAvailable(), Module.GVoice:IsMicrophoneOpen(), Module.GVoice:IsSpeakerOpen()))
  self._bPressMicro = false
  Module.Moss.Field:AddMossPressSpeakCount()
  if self._pressTime < 0.1 then
    Module.CommonTips:ShowSimpleTip(Module.Moss.Config.Loc.SpeakFailTipText)
    loginfo("[MossMainPanel] speak time too short")
    self:SetMossState(MossState.ReturnIdle)
    self:StopMossAnim(self.Moss_panle_01_loop)
    self:PlayAnimation(self.Moss_panle_01_to_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    return
  end
  if IsHD() then
    Module.Moss.Field:BannedVoice()
  end
  self:WaitMossAnswer()
  if not self._bMossSpeaked then
    self:PlayAnalyzeAnim()
  else
    self._wtSpeakingPanel:Collapsed()
    self:PlayAnswerAnim()
  end
  self:ShowCoundDown(false)
  Module.Moss.Field:AddMossPressTime(MathUtil.GetTheSecondDecimal(self._pressTime))
  Module.Moss.Field:AddMossPressValidSpeakCount()
end

-- Original source @MossMainPanel.lua, lines 1473-1485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnGVoiceStreamSpeechToText]
MossMainPanel.OnGVoiceStreamSpeechToText = function(self, text)
  loginfo("[MossMainPanel] _OnGVoiceStreamSpeechToText text:", text)
  local curMossState = self:GetMossState()
  if curMossState == MossState.AnalyzeStart or curMossState == MossState.AnalyzeEnd or curMossState == MossState.PlayerSpeakEnd then
    Module.Moss.Field:AddMossASRTime(MathUtil.GetTheSecondDecimal(self._waitVoiceSwitchToTextTime), Module.GVoice:IsLocalASREnable())
    if string.isempty(text) then
      self:ReleaseVoiceHandler()
      self:_OnMossCantAnswer()
    else
      Module.GVoice:SendMessageToMossAI(Module.Moss.Field:GetMossRoomName(), text)
    end
  end
end

-- Original source @MossMainPanel.lua, lines 1487-1495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:WaitMossAnswer]
MossMainPanel.WaitMossAnswer = function(self)
  loginfo("[MossMainPanel] WaitMossAnswer!")
  self._bWaitMossAnswer = true
  self._waitAnswerTime = 0
  self._bWaitVoiceSwitchToText = true
  self._waitVoiceSwitchToTextTime = 0
end

-- Original source @MossMainPanel.lua, lines 1497-1503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ResetVoiceState]
MossMainPanel.ResetVoiceState = function(self)
  loginfo("[MossMainPanel] ResetVoiceState!")
  self._bWaitMossAnswer = false
  self._bMossSpeaked = false
  self:SetMossState(MossState.Idle)
  self:ReleaseVoiceHandler()
end

-- Original source @MossMainPanel.lua, lines 1505-1513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ReleaseVoiceHandler]
MossMainPanel.ReleaseVoiceHandler = function(self)
  if self._hMossVoiceHandler then
    loginfo("[MossMainPanel] ReleaseVoiceHandler!")
    Timer.CancelDelay(self._hMossVoiceHandler)
    self._hMossVoiceHandler = nil
  else
    loginfo("[MossMainPanel] ReleaseVoiceHandler already!")
  end
end

-- Original source @MossMainPanel.lua, lines 1515-1519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnStartMossFailed]
MossMainPanel.OnStartMossFailed = function(self, bNeedExitRoom)
  loginfo("[MossMainPanel] _OnStartMossFailed")
  self._bMossLinkFailed = true
  self._wtMossStateText:SetText(Module.Moss.Config.Loc.LinkFailedText)
end

-- Original source @MossMainPanel.lua, lines 1521-1524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnNeedExitRoom]
MossMainPanel.OnNeedExitRoom = function(self)
  loginfo("[MossMainPanel] _OnNeedExitRoom")
  self:CloseMossAndExit()
end

-- Original source @MossMainPanel.lua, lines 1526-1536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:Update]
MossMainPanel.Update = function(self, dt)
  if self._bPressMicro then
    self._pressTime = self._pressTime + dt
  end
  if self._bWaitMossAnswer then
    self._waitAnswerTime = self._waitAnswerTime + dt
  end
  if self._bWaitVoiceSwitchToText then
    self._waitVoiceSwitchToTextTime = self._waitVoiceSwitchToTextTime + dt
  end
end

-- Original source @MossMainPanel.lua, lines 1538-1543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnApplicationActive]
MossMainPanel.OnApplicationActive = function(self, bActive)
  loginfo("[MossMainPanel] _OnApplicationActive:", bActive)
  if bActive or self._bShowMoss then
    self:CloseMossAndExit()
  end
end

-- Original source @MossMainPanel.lua, lines 1546-1567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_RefreshCountDown]
MossMainPanel.RefreshCountDown = function(self)
  loginfo("[MossMainPanel] CountDown:", self._bTime - self._countDownCount)
  if self._bTime > self._countDownCount then
    local timeStr = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, self._bTime - self._countDownCount)
    self._wtSpeakingCountDownText:SetText(StringUtil.SequentialFormat(Module.Moss.Config.Loc.CountDownText, timeStr))
    self._countDownCount = self._countDownCount + 1
  else
    self._countDownHandler = nil
    self:ShowCoundDown(false)
    if self._bPressMicro then
      if not IsHD() or WidgetUtil.IsGamepad() then
        self:_OnMossVoiceBtnRelease()
      else
        loginfo("[MossMainPanel] Reset Press Key")
        Module.GVoice:SetMicrophoneButtonPress(false)
        self:_OnMossVoiceBtnRelease()
      end
    end
  end
end

-- Original source @MossMainPanel.lua, lines 1569-1586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ShowCoundDown]
MossMainPanel.ShowCoundDown = function(self, bShow)
  if bShow then
    self._bTime = DFMGlobalConst.GetGlobalConstNumber("CCbotCountDown", 5)
    if self._bTime == 0 then
      self._wtSpeakingCountDownText:Collapsed()
      return
    end
    self._bTime = math.ceil(self._bTime)
    self._wtSpeakingCountDownText:SelfHitTestInvisible()
    self:StartCountDown()
  else
    self._wtSpeakingCountDownText:Collapsed()
    if self._countDownHandler then
      Timer.CancelDelay(self._countDownHandler)
      self._countDownHandler = nil
    end
  end
end

-- Original source @MossMainPanel.lua, lines 1588-1596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:StartCountDown]
MossMainPanel.StartCountDown = function(self)
  if self._countDownHandler then
    Timer.CancelDelay(self._countDownHandler)
    self._countDownHandler = nil
  end
  self._countDownCount = 0
  self:_RefreshCountDown()
  self._countDownHandler = Timer.DelayCallSomeTimes(1, self._bTime, self._RefreshCountDown, self)
end

-- Original source @MossMainPanel.lua, lines 1598-1605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ShowGroupSpeaking]
MossMainPanel.ShowGroupSpeaking = function(self, bShow)
  if bShow then
    self._wtSpeakingCountDownText:SelfHitTestInvisible()
    self._wtSpeakingCountDownText:SetText(Module.Moss.Config.Loc.GroupSpeakingText)
  else
    self._wtSpeakingCountDownText:Collapsed()
  end
end

return MossMainPanel
