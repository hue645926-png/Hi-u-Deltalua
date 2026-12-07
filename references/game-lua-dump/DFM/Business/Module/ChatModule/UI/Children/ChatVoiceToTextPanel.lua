-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel
-- Debug sources: @ChatVoiceToTextPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatVoiceToTextPanel = {}

-- Original source @ChatVoiceToTextPanel.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_OnSpeechToText].<upvalue:_trim>
ChatVoiceToTextPanel.OnSpeechToText = function(str)
  str = tostring(str or "")
  return (str:gsub("^%s*(.-)%s*$", "%1"))
end

-- Original source @ChatVoiceToTextPanel.lua, lines 24-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:Ctor]
ChatVoiceToTextPanel.Ctor = function(self)
  self._wtBtnClose = self:Wnd("BtnClose", UIButton)
  self._wtBtnCancel = self:Wnd("WBP_CommonButtonV2S2_91", UIButton)
  self._wtBtnPrimary = self:Wnd("WBP_CommonButtonV2S1_89", CommonButton)
  self._wtBtnRetry = self:Wnd("WBP_CommonButtonV2S2", CommonButton)
  self._wtTxtChannel = self:Wnd("DFTextBlock_83", UITextBlock)
  self._wtTxtListening = self:Wnd("DFTextBlock_84", UITextBlock)
  self._wtTxtStateOrResult = self:Wnd("DFTextBlock_221", UITextBlock)
  self._wtCountDownPanel = self:Wnd("DFCanvasPanel_200", UIWidgetBase)
  self._wtProgressBarTime = self:Wnd("DFProgressBar_135", UIProgressBar)
  self._state = ChatVoiceToTextPanel.EState.Idle
  self._isClosing = false
  self._closeNotified = false
  self._channelType = nil
  self._resultText = ""
  self._hasSentVoiceToTextResult = false
  self._countDownTotalSec = 5
  self._countDownRemainSec = self._countDownTotalSec
  self._countDownTimerHandle = nil
  self._progressTween = nil
  self._autoStartOnOpen = true
end

-- Original source @ChatVoiceToTextPanel.lua, lines 67-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_NotifyClosed]
ChatVoiceToTextPanel.NotifyClosed = function(self)
  if self._closeNotified then
    return
  end
  self._closeNotified = true
  if Module.Chat and Module.Chat.Config and Module.Chat.Config.evtInGameVoiceToTextPanelClosed then
    Module.Chat.Config.evtInGameVoiceToTextPanelClosed:Invoke(self)
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:OnInitExtraData]
ChatVoiceToTextPanel.OnInitExtraData = function(self, channelType, autoStartOnOpen)
  self:SetOpenContext(channelType, autoStartOnOpen)
end

-- Original source @ChatVoiceToTextPanel.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_OnGetBreakChildRecursiveLifeToggle]
ChatVoiceToTextPanel.OnGetBreakChildRecursiveLifeToggle = function(self, uiState)
  return true
end

-- Original source @ChatVoiceToTextPanel.lua, lines 88-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:OnOpen]
ChatVoiceToTextPanel.OnOpen = function(self)
  self._isClosing = false
  self._closeNotified = false
  self._hasSentVoiceToTextResult = false
  self:_SetChatFieldListening(false)
  self:_InitUIIdle()
  if self._wtBtnClose then
    self._wtBtnClose:Event("OnClicked", self._OnBtnCloseClicked, self)
  end
  if self._wtBtnCancel then
    self._wtBtnCancel:Event("OnClicked", self._OnBtnCancelClicked, self)
  end
  if self._wtBtnPrimary then
    self._wtBtnPrimary:Event("OnClicked", self._OnBtnPrimaryClicked, self)
  end
  if self._wtBtnRetry then
    self._wtBtnRetry:Event("OnClicked", self._OnBtnRetryClicked, self)
  end
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceStreamSpeechToText, self._OnSpeechToText, self)
  if self._autoStartOnOpen then
    self:_StartListening()
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:OnShow]
ChatVoiceToTextPanel.OnShow = function(self)
  local a = 1
end

-- Original source @ChatVoiceToTextPanel.lua, lines 129-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:OnClose]
ChatVoiceToTextPanel.OnClose = function(self)
  self._isClosing = true
  self:_SetChatFieldListening(false)
  if self._state == ChatVoiceToTextPanel.EState.Listening then
    Module.GVoice:StopRecording()
  end
  self:_StopCountDownTimer()
  self:RemoveAllLuaEvent()
  self:_NotifyClosed()
end

-- Original source @ChatVoiceToTextPanel.lua, lines 146-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_CloseSelf]
ChatVoiceToTextPanel.CloseSelf = function(self)
  if self._isClosing then
    return
  end
  self._isClosing = true
  self:_SetChatFieldListening(false)
  if self._state == ChatVoiceToTextPanel.EState.Listening then
    Module.GVoice:StopRecording()
  end
  self:_StopCountDownTimer()
  self:RemoveAllLuaEvent()
  self:_NotifyClosed()
  Facade.UIManager:CloseUI(self)
end

-- Original source @ChatVoiceToTextPanel.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_OnBtnCloseClicked]
ChatVoiceToTextPanel.OnBtnCloseClicked = function(self)
  self:_CloseSelf()
end

-- Original source @ChatVoiceToTextPanel.lua, lines 181-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_ClearProgressTween]
ChatVoiceToTextPanel.ClearProgressTween = function(self)
  if self._progressTween then
    self._progressTween:cancel()
    self._progressTween = nil
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 188-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_StartProgressTween]
ChatVoiceToTextPanel.StartProgressTween = function(self, totalSec)
  self:_ClearProgressTween()
  totalSec = tonumber(totalSec or 0) or 0
  if totalSec <= 0 then
    if self._wtProgressBarTime and self._wtProgressBarTime.SetPercent then
      self._wtProgressBarTime:SetPercent(1)
    end
    return
  end
  if self._wtProgressBarTime and self._wtProgressBarTime.SetPercent then
    self._wtProgressBarTime:SetPercent(0)
  end
  self._progressTween = Facade.TweenManager:CreateTweener(totalSec, {X = totalSec}, {X = 0}, "linear")
  self._progressTween:OnUpdate(self, self._OnProgressTweenUpdate)
end

-- Original source @ChatVoiceToTextPanel.lua, lines 208-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_OnProgressTweenUpdate]
ChatVoiceToTextPanel.OnProgressTweenUpdate = function(self, tween)
  if self._isClosing then
    self:_ClearProgressTween()
    return
  end
  if self._state ~= ChatVoiceToTextPanel.EState.Listening then
    self:_ClearProgressTween()
    return
  end
  local total = tonumber(self._countDownTotalSec or 1) or 1
  local remain = tonumber(tween.subject.X or 0) or 0
  local percent = 1 - remain / total
  if percent < 0 then
    percent = 0
  elseif 1 < percent then
    percent = 1
  end
  if self._wtProgressBarTime and self._wtProgressBarTime.SetPercent then
    self._wtProgressBarTime:SetPercent(percent)
  end
  if tween:IsFinish() then
    self._progressTween = nil
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 238-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_InitUIIdle]
ChatVoiceToTextPanel.InitUIIdle = function(self)
  self:_StopCountDownTimer()
  self._state = ChatVoiceToTextPanel.EState.Idle
  self:_RefreshChannelText()
  self._resultText = ""
  if self._wtTxtStateOrResult then
    self._wtTxtStateOrResult:SetText("")
  end
  if self._wtTxtListening then
    self._wtTxtListening:SetText("")
  end
  if self._wtProgressBarTime and self._wtProgressBarTime.SetPercent then
    self._wtProgressBarTime:SetPercent(0)
  end
  self._countDownRemainSec = self._countDownTotalSec
  self:_UpdateCountDownUI()
  self:_RefreshUIByState()
end

-- Original source @ChatVoiceToTextPanel.lua, lines 265-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_RefreshChannelText]
ChatVoiceToTextPanel.RefreshChannelText = function(self)
  if not self._wtTxtChannel then
    return
  end
  local cfg = Module.Chat and Module.Chat.Config
  local map = cfg and cfg.EGameSpeakChannelMapName
  local display = map and map[self._channelType]
  if display ~= nil then
    self._wtTxtChannel:SetText(display)
    return
  end
  local txt = tostring(self._channelType or "")
  self._wtTxtChannel:SetText(txt)
end

-- Original source @ChatVoiceToTextPanel.lua, lines 286-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_RefreshUIByState]
ChatVoiceToTextPanel.RefreshUIByState = function(self)
  local st = self._state
  local isIdle = st == ChatVoiceToTextPanel.EState.Idle
  local isListening = st == ChatVoiceToTextPanel.EState.Listening
  local isConverting = st == ChatVoiceToTextPanel.EState.Converting
  local isResult = st == ChatVoiceToTextPanel.EState.ResultText
  local isNoSpeech = st == ChatVoiceToTextPanel.EState.NoSpeech
  local cfg = Module.Chat and Module.Chat.Config
  local btnTxt = cfg and cfg.EInGameVoiceToTextBtnText
  if self._wtCountDownPanel then
    if isListening then
      self._wtCountDownPanel:Visible()
    else
      self._wtCountDownPanel:Collapsed()
    end
  end
  if self._wtTxtListening then
    if isListening then
      self._wtTxtListening:Visible()
    else
      self._wtTxtListening:Collapsed()
    end
  end
  if self._wtTxtStateOrResult then
    if isConverting or isResult or isNoSpeech then
      self._wtTxtStateOrResult:Visible()
    else
      self._wtTxtStateOrResult:Collapsed()
    end
  end
  if self._wtBtnPrimary then
    if isNoSpeech then
      self._wtBtnPrimary:Collapsed()
    else
      self._wtBtnPrimary:Visible()
    end
    local enable = not isConverting
    if self._wtBtnPrimary.SetBtnEnable then
      self._wtBtnPrimary:SetBtnEnable(enable)
    elseif self._wtBtnPrimary.SetIsEnabled then
      self._wtBtnPrimary:SetIsEnabled(enable)
    end
    local txt
    if isIdle then
      txt = btnTxt and btnTxt.Start or "开始"
    elseif isListening then
      txt = btnTxt and btnTxt.Stop or "说完了"
    elseif isResult then
      txt = btnTxt and btnTxt.Send or "发送"
    elseif isConverting then
      txt = btnTxt and btnTxt.Send or "发送"
    end
    if txt and self._wtBtnPrimary.SetMainTitle then
      self._wtBtnPrimary:SetMainTitle(txt)
    end
  end
  if self._wtBtnRetry then
    if isNoSpeech then
      self._wtBtnRetry:Visible()
    else
      self._wtBtnRetry:Collapsed()
    end
    if self._wtBtnRetry.SetMainTitle then
      self._wtBtnRetry:SetMainTitle(btnTxt and btnTxt.Retry or "重说")
    end
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 372-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_StopListeningAndConvert]
ChatVoiceToTextPanel.StopListeningAndConvert = function(self, reason)
  if self._isClosing then
    return
  end
  if self._state == ChatVoiceToTextPanel.EState.Converting then
    return
  end
  if self._state ~= ChatVoiceToTextPanel.EState.Listening then
    return
  end
  self:_StopCountDownTimer()
  Module.GVoice:StopRecording()
  self:_SetChatFieldListening(false)
  self._state = ChatVoiceToTextPanel.EState.Converting
  if self._wtTxtStateOrResult then
    self._wtTxtStateOrResult:SetText("转换中...")
  end
  self:_RefreshUIByState()
end

-- Original source @ChatVoiceToTextPanel.lua, lines 407-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_OnCountDownTick]
ChatVoiceToTextPanel.OnCountDownTick = function(self)
  if self._isClosing then
    return
  end
  if self._state ~= ChatVoiceToTextPanel.EState.Listening then
    return
  end
  if self._countDownRemainSec > 0 then
    self._countDownRemainSec = self._countDownRemainSec - 1
    self:_UpdateCountDownUI()
  end
  if self._countDownRemainSec <= 0 then
    self:_StopListeningAndConvert("CountDownOver")
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 427-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_OnBtnRetryClicked]
ChatVoiceToTextPanel.OnBtnRetryClicked = function(self)
  if self._state ~= ChatVoiceToTextPanel.EState.NoSpeech then
    return
  end
  self:_StartListening()
end

-- Original source @ChatVoiceToTextPanel.lua, lines 434-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_OnBtnPrimaryClicked]
ChatVoiceToTextPanel.OnBtnPrimaryClicked = function(self)
  if self._state == ChatVoiceToTextPanel.EState.Idle then
    self:_StartListening()
    return
  end
  if self._state == ChatVoiceToTextPanel.EState.Listening then
    self:_StopListeningAndConvert("ManualStop")
    return
  end
  if self._state == ChatVoiceToTextPanel.EState.Converting then
    return
  end
  if self._state == ChatVoiceToTextPanel.EState.ResultText then
    local txt = tostring(self._resultText or "")
    self:_EmitVoiceToTextResult(txt)
    self:_CloseSelf()
    return
  end
  loginfo("ChatVoiceToTextPanel primary clicked, state=", self._state)
end

-- Original source @ChatVoiceToTextPanel.lua, lines 463-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_StartListening]
ChatVoiceToTextPanel.StartListening = function(self)
  if self._isClosing then
    return
  end
  if self._state ~= ChatVoiceToTextPanel.EState.Idle and self._state ~= ChatVoiceToTextPanel.EState.NoSpeech and self._state ~= ChatVoiceToTextPanel.EState.ResultText then
    return
  end
  if not Module.GVoice:IsMicrophoneAvailable(true, true) then
    self:_SetChatFieldListening(false)
    self:_CloseSelf()
    return
  end
  self._resultText = ""
  self._state = ChatVoiceToTextPanel.EState.Listening
  self:_SetChatFieldListening(true)
  if self._wtTxtStateOrResult then
    self._wtTxtStateOrResult:SetText("")
  end
  self._countDownRemainSec = self._countDownTotalSec
  self:_UpdateCountDownUI()
  self:_StartCountDownTimer()
  Module.GVoice:StartRecording()
  self:_RefreshUIByState()
end

-- Original source @ChatVoiceToTextPanel.lua, lines 501-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_StartCountDownTimer]
ChatVoiceToTextPanel.StartCountDownTimer = function(self)
  self:_StopCountDownTimer()
  self._countDownTimerHandle = Timer:NewIns(1, self._countDownTotalSec)
  self._countDownTimerHandle:AddListener(self._OnCountDownTick, self)
  self._countDownTimerHandle:Start()
  self:_StartProgressTween(self._countDownTotalSec)
end

-- Original source @ChatVoiceToTextPanel.lua, lines 511-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_StopCountDownTimer]
ChatVoiceToTextPanel.StopCountDownTimer = function(self)
  self:_ClearProgressTween()
  if self._countDownTimerHandle then
    self._countDownTimerHandle:Release()
    self._countDownTimerHandle = nil
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 519-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_UpdateCountDownUI]
ChatVoiceToTextPanel.UpdateCountDownUI = function(self)
  local remain = tonumber(self._countDownRemainSec or 0) or 0
  local total = tonumber(self._countDownTotalSec or 1) or 1
  if self._wtTxtListening then
    if self._state == ChatVoiceToTextPanel.EState.Listening then
      self._wtTxtListening:SetText(string.format("语音听取中 - %ss", tostring(remain)))
    else
      self._wtTxtListening:SetText("")
    end
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 536-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_OnSpeechToText]
ChatVoiceToTextPanel.OnSpeechToText__L536_567 = function(self, text)
  if self._isClosing then
    return
  end
  if self._state ~= ChatVoiceToTextPanel.EState.Converting then
    logwarning("ChatVoiceToTextPanel speech-to-text ignored (state not converting)", self._state, text)
    return
  end
  local result = _trim(text)
  self._resultText = result
  if result == "" then
    self._state = ChatVoiceToTextPanel.EState.NoSpeech
    if self._wtTxtStateOrResult then
      self._wtTxtStateOrResult:SetText("未检测到玩家声音")
    end
  else
    self._state = ChatVoiceToTextPanel.EState.ResultText
    if self._wtTxtStateOrResult then
      self._wtTxtStateOrResult:SetText(result)
    end
  end
  self:_RefreshUIByState()
  loginfo("ChatVoiceToTextPanel speech-to-text completed", result)
end

-- Original source @ChatVoiceToTextPanel.lua, lines 573-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:SetAutoStartOnOpen]
ChatVoiceToTextPanel.SetAutoStartOnOpen = function(self, enable)
  self._autoStartOnOpen = enable == true
end

-- Original source @ChatVoiceToTextPanel.lua, lines 577-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:SetOpenContext]
ChatVoiceToTextPanel.SetOpenContext = function(self, channelType, autoStartOnOpen)
  self._channelType = channelType
  if autoStartOnOpen ~= nil then
    self._autoStartOnOpen = autoStartOnOpen == true
  end
end

-- Original source @ChatVoiceToTextPanel.lua, lines 584-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_EmitVoiceToTextResult]
ChatVoiceToTextPanel.EmitVoiceToTextResult = function(self, text)
  if self._hasSentVoiceToTextResult then
    logwarning("ChatVoiceToTextPanel emit result ignored, already sent", text)
    return
  end
  self._hasSentVoiceToTextResult = true
  Server.ChatServer:SendChat(Server.MatchServer:GetDsRoomId(), self._channelType, ChatMsgType.Str, text, nil, nil, 1)
  self:_NotifyClosed()
  loginfo("ChatVoiceToTextPanel emit result", text)
end

-- Original source @ChatVoiceToTextPanel.lua, lines 597-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoiceToTextPanel][string:_SetChatFieldListening]
ChatVoiceToTextPanel.SetChatFieldListening = function(self, isListening)
  if Module.Chat and Module.Chat.Field and Module.Chat.Field.SetInGameVoiceToTextListening then
    Module.Chat.Field:SetInGameVoiceToTextListening(isListening == true)
  end
end

return ChatVoiceToTextPanel
