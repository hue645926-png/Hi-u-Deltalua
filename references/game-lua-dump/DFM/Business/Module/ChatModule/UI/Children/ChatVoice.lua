-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatVoice
-- Debug sources: @ChatVoice.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatVoice = {}

-- Original source @ChatVoice.lua, lines 10-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:Ctor]
ChatVoice.Ctor = function(self)
  self._wtTxtRemainTime = self:Wnd("TextBlock_254", UITextBlock)
  self._wtBtnPlay = self:Wnd("Button_146", UIButton)
  self._wtBtnPlay:Event("OnClicked", self._OnVoiceBtnClick, self)
  self._voiceData = nil
  self._voiceTime = 0
  self._remainTime = 0
  self._bIsPlaying = false
  self._position = 0
end

-- Original source @ChatVoice.lua, lines 25-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:SetInfo]
ChatVoice.SetInfo = function(self, voiceData, position)
  self:AddLuaEvent(Module.Chat.Config.evtVoiceReduceTime, self.ReduceTime, self)
  self:AddLuaEvent(Module.Chat.Config.evtStopPlayVoice, self.StopPlay, self)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtGVoiceDownloadVoiceFile)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceDownloadVoiceFile, self._OnDownloadVoiceFile, self)
  self._voiceData = voiceData
  self._voiceTime = voiceData.duration
  self._position = position
  local secondText = string.format(Module.Chat.Config.Loc.Seconds, self._voiceTime)
  self._wtTxtRemainTime:SetText(secondText)
  self:UpdateVoiceAnime()
end

-- Original source @ChatVoice.lua, lines 41-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:_OnVoiceBtnClick]
ChatVoice.OnVoiceBtnClick = function(self)
  if self._bIsPlaying then
    Module.Chat.Field:ResetLastChatVoice()
    self:StopWidgetAnim(self.Anim_Loop)
  else
    Module.Chat.Field:SetLastChatVoice(self._position, self._voiceData)
    self:PlayWidgetAnim(self.Anim_Loop, 0, EUMGSequencePlayMode.Forward, 1.0, true)
  end
  self._bIsPlaying = not self._bIsPlaying
end

-- Original source @ChatVoice.lua, lines 52-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:_OnDownloadVoiceFile]
ChatVoice.OnDownloadVoiceFile = function(self, bSuc, filePath, fileId)
  loginfo("horis ChatVoice Download Voice File", bSuc, filePath, fileId)
  if bSuc and self._voiceData and self._voiceData.voice_key == fileId and self._bIsPlaying then
    loginfo("horis ChatVoice RePlay fileId", fileId)
    self:StopPlay(self._position)
    self:_OnVoiceBtnClick()
  end
end

-- Original source @ChatVoice.lua, lines 61-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:UpdateVoiceAnime]
ChatVoice.UpdateVoiceAnime = function(self)
  local lastChatVoice = Module.Chat.Field:GetLastChatVoice()
  if lastChatVoice.position ~= self._position then
    self:StopWidgetAnim(self.Anim_Loop)
    self._bIsPlaying = false
  elseif lastChatVoice.isPlaying then
    self:PlayWidgetAnim(self.Anim_Loop, 0, EUMGSequencePlayMode.Forward, 1.0, true)
    self._bIsPlaying = true
  end
end

-- Original source @ChatVoice.lua, lines 72-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:ReduceTime]
ChatVoice.ReduceTime = function(self, remainTime)
  local lastChatVoice = Module.Chat.Field:GetLastChatVoice()
  if remainTime <= 0 and lastChatVoice.position == self._position then
    self:StopWidgetAnim(self.Anim_Loop)
    self._bIsPlaying = false
  end
end

-- Original source @ChatVoice.lua, lines 80-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:StopPlay]
ChatVoice.StopPlay = function(self, position)
  if position == self._position then
    self:StopWidgetAnim(self.Anim_Loop)
    self._bIsPlaying = false
  end
end

-- Original source @ChatVoice.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:GetIsPlaying]
ChatVoice.GetIsPlaying = function(self)
  return self._bIsPlaying
end

-- Original source @ChatVoice.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatVoice][string:OnClose]
ChatVoice.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return ChatVoice
