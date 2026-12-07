-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC
-- Debug sources: @ChatVoice_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatVoice_PC = {}

-- Original source @ChatVoice_PC.lua, lines 10-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC][string:Ctor]
ChatVoice_PC.Ctor = function(self)
  self._wtTxtRemainTime = self:Wnd("TextBlock_93", UITextBlock)
  self._wtBtnCancel = self:Wnd("WBP_CommonButtonV2S2_37", DFCommonButtonOnly)
  self._wtBtnCancel:Event("Onclicked", self._OnBtnCancelClick, self)
  self._wtBtnSend = self:Wnd("WBP_CommonButtonV2S1", DFCommonButtonOnly)
  self._wtBtnSend:Event("Onclicked", self._OnBtnSendClick, self)
  self._wtImgWave = self:Wnd("Image_453", UIImage)
  self._remainTime = 15
  self._allowSend = true
end

-- Original source @ChatVoice_PC.lua, lines 23-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC][string:OnOpen]
ChatVoice_PC.OnOpen = function(self)
  self._wtTxtRemainTime:SetText(self._remainTime .. "S")
  self._timerHandle = Timer:NewIns(1, self._remainTime)
  self._timerHandle:AddListener(self.ReduceTime, self)
  self._timerHandle:Start()
  self:StartRecord()
end

-- Original source @ChatVoice_PC.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC][string:StartRecord]
ChatVoice_PC.StartRecord = function(self)
  if not self._isRecording then
    self._isRecording = true
    Module.GVoice:StartRecording()
    self._startRecordTime = os.clock()
    logframe("ChatVoice_PC:StartRecording:", self._startRecordTime)
  end
end

-- Original source @ChatVoice_PC.lua, lines 41-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC][string:StopRecord]
ChatVoice_PC.StopRecord = function(self)
  if self._isRecording then
    self._isRecording = false
    Module.GVoice:StopRecording()
    self._stopRecordTime = os.clock()
    logframe("ChatVoice_PC:StopRecording")
  end
end

-- Original source @ChatVoice_PC.lua, lines 50-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC][string:ReduceTime]
ChatVoice_PC.ReduceTime = function(self)
  if self._remainTime > 0 then
    self._remainTime = self._remainTime - 1
    self._wtTxtRemainTime:SetText(self._remainTime .. "S")
  end
  if self._remainTime <= 0 then
    self:StopRecord()
    if self._timerHandle then
      self._timerHandle:Release()
    end
    self._wtImgWave:Collapsed()
    self._wtTxtRemainTime:SetText(Module.Chat.Config.Loc.VoiceRecordComplete)
  end
end

-- Original source @ChatVoice_PC.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC][string:_OnBtnCancelClick]
ChatVoice_PC.OnBtnCancelClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ChatVoice_PC.lua, lines 70-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC][string:_OnBtnSendClick]
ChatVoice_PC.OnBtnSendClick = function(self)
  self:StopRecord()
  local recordTime = self._stopRecordTime - self._startRecordTime
  logframe("ChatVoice_PC:Recording time:", recordTime)
  if recordTime < Module.Chat.Config.MINRECORDTIME then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.VoiceTooShort)
  else
    recordTime = math.min(15, math.ceil(recordTime))
    Module.Chat.Config.evtVoicePanelCDOver:Invoke(recordTime)
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @ChatVoice_PC.lua, lines 84-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.ChatVoice_PC][string:OnClose]
ChatVoice_PC.OnClose = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
  end
end

return ChatVoice_PC
