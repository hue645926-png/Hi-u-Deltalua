-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatVoicePanel
-- Debug sources: @ChatVoicePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatVoicePanel = {}

-- Original source @ChatVoicePanel.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoicePanel][string:Ctor]
ChatVoicePanel.Ctor = function(self)
  self._wtTxtRemainTime = self:Wnd("TextBlock_93", UITextBlock)
  self._wtTxtTip = self:Wnd("TextBlock_8", UITextBlock)
  self._wtImgWave = self:Wnd("Image_453", UIImage)
  self._wtImgStop = self:Wnd("Image_631", UIImage)
end

-- Original source @ChatVoicePanel.lua, lines 21-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoicePanel][string:OnOpen]
ChatVoicePanel.OnOpen = function(self)
  self._remainTime = 15
  self._allowSend = true
  if self._wtImgStop then
    self._wtImgStop:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White(80%)"))
  end
  self._wtTxtTip:SetText(Module.Chat.Config.Loc.PauseRecord)
  self._wtTxtTip:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White(80%)"))
  if self._wtTxtRemainTime then
    self._wtTxtRemainTime:SetText(self._remainTime .. "S")
    self._wtTxtRemainTime:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightPositive"))
  end
  self._wtTxtRemainTime:Collapsed()
  self:AddLuaEvent(Module.GVoice.Config.Events.evtMicrophoneDeviceChange, self.OnMicrophoneDeviceChang, self)
  Module.GVoice:StartRecording()
  logerror("horis ChatVoice StartRecording")
end

-- Original source @ChatVoicePanel.lua, lines 42-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoicePanel][string:OnMicrophoneDeviceChang]
ChatVoicePanel.OnMicrophoneDeviceChang = function(self, result)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtMicrophoneDeviceChange, self.OnMicrophoneDeviceChang, self)
  if result then
    self._wtTxtRemainTime:Visible()
    self._timerHandle = Timer:NewIns(1, self._remainTime)
    self._timerHandle:AddListener(self.ReduceTime, self)
    self._timerHandle:Start()
    Module.Chat.Config.evtChatVoiceRecordStart:Invoke()
  else
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.RecordFaild)
    Module.GVoice:StopRecording()
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @ChatVoicePanel.lua, lines 57-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoicePanel][string:ReduceTime]
ChatVoicePanel.ReduceTime = function(self)
  if self._remainTime > 0 then
    self._remainTime = self._remainTime - 1
    if self._wtTxtRemainTime then
      self._wtTxtRemainTime:SetText(self._remainTime .. "S")
    end
  end
  if self._remainTime <= 3 then
    self._wtTxtRemainTime:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    self._wtTxtRemainTime:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightPositive"))
  end
  if self._remainTime <= 0 then
    Module.Chat.Config.evtVoicePanelCDOver:Invoke()
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @ChatVoicePanel.lua, lines 77-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoicePanel][string:ChangeState]
ChatVoicePanel.ChangeState = function(self, sate)
  if sate == self._allowSend then
    return
  end
  self._allowSend = sate
  if self._allowSend then
    if self._wtImgStop then
      self._wtImgStop:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White(80%)"))
    end
    self._wtTxtTip:SetText(Module.Chat.Config.Loc.PauseRecord)
    self._wtTxtTip:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White(80%)"))
  else
    if self._wtImgStop then
      self._wtImgStop:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightPositive"))
    end
    self._wtTxtTip:SetText(Module.Chat.Config.Loc.StopRecord)
    self._wtTxtTip:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightPositive"))
  end
end

-- Original source @ChatVoicePanel.lua, lines 98-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoicePanel][string:OnClose]
ChatVoicePanel.OnClose = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
  end
  self:RemoveAllLuaEvent()
  logerror("horis ChatVoice StopRecording")
end

return ChatVoicePanel
