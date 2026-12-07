-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.ChatField
-- Debug sources: @ChatField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatField = {}

-- Original source @ChatField.lua, lines 20-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:Ctor]
ChatField.Ctor = function(self)
  self._needChatPlayerInfo = nil
  self._emojiMax = nil
  self._channel = ChatChannelType.WorldChat
  self._lastChannel = ChatChannelType.WorldChat
  self._countHeight = 1
  self._HDchatTextHeight = 300
  self._chatInput = ""
  self._bInGameVoiceToTextListening = false
  self._nickList = {}
  self._bIsPlaying = false
  self._lastChatVoice = {}
  self._lastChatVoice.position = 0
  self._lastChatVoice.voiceData = {}
  self._panelRefNum = {}
  self._collegePanelRefNum = {}
  self._interval = 20.0
  self._collegeInterval = 20.0
  self.PrivateViewModel = PrivateViewModel:NewIns()
  self.PrivateMsgViewModel = PrivateMsgViewModel:NewIns()
  self.WorldViewModel = WorldViewModel:NewIns()
  self.CollegeViewModel = CollegeViewModel:NewIns()
  self.TeamViewModel = TeamViewModel:NewIns()
  self.RecruitViewModel = RecruitViewModel:NewIns()
  if IsHD() then
    self.MultiViewModel = MultiViewModel:NewIns()
    self.mFrontChatState_PC = FrontChatState_PC:NewIns()
    self.mFrontChatState_PC:Append("default", "ChatField", 1)
  end
  if IsBuildRegionGlobal() or IsBuildRegionGA() then
    self.TranslationModel = TranslationModel:NewIns()
  end
  if IsHD() then
    self.bIsChatActivated = false
  end
end

-- Original source @ChatField.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetInGameVoiceToTextListening]
ChatField.SetInGameVoiceToTextListening = function(self, isListening)
  self._bInGameVoiceToTextListening = isListening == true
end

-- Original source @ChatField.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:IsInGameVoiceToTextListening]
ChatField.IsInGameVoiceToTextListening = function(self)
  return self._bInGameVoiceToTextListening == true
end

-- Original source @ChatField.lua, lines 83-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetChatTextHeight]
ChatField.SetChatTextHeight = function(self, height)
  if not self._chatTextHeight then
    self._chatTextHeight = height
  else
    self._chatTextHeight = math.max(self._chatTextHeight, height)
  end
end

-- Original source @ChatField.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetChatTextHeight]
ChatField.GetChatTextHeight = function(self)
  return self._chatTextHeight or self._HDchatTextHeight
end

-- Original source @ChatField.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:ResetChatTextHeight]
ChatField.ResetChatTextHeight = function(self)
  self._chatTextHeight = nil
end

-- Original source @ChatField.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetNeedChatPlayerInfo]
ChatField.SetNeedChatPlayerInfo = function(self, info)
  self._needChatPlayerInfo = info
end

-- Original source @ChatField.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetNeedChatPlayerInfo]
ChatField.GetNeedChatPlayerInfo = function(self)
  return self._needChatPlayerInfo
end

-- Original source @ChatField.lua, lines 108-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:IsPercentNumber]
ChatField.IsPercentNumber = function(self, str)
  return type(str) == "string" and str:match("^%%%d+$") ~= nil
end

-- Original source @ChatField.lua, lines 114-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetEmojiIdRange]
ChatField.GetEmojiIdRange = function(self)
  if not self._emojiMax then
    if EmojiDataTable == nil then
      self._emojiMax = 0
    else
      local count = 0
      for k, v in pairs(EmojiDataTable or {}) do
        if self:IsPercentNumber(k) then
          count = count + 1
        end
      end
      self._emojiMax = count
    end
  end
  return 1, self._emojiMax
end

-- Original source @ChatField.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetEmoji]
ChatField.GetEmoji = function(self, key)
  return EmojiDataTable[key].Brush
end

-- Original source @ChatField.lua, lines 138-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetChannel]
ChatField.SetChannel = function(self, channel)
  self._channel = channel
  self._lastChannel = channel or self._lastChannel
end

-- Original source @ChatField.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetChannel]
ChatField.GetChannel = function(self)
  return self._channel
end

-- Original source @ChatField.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetLastChatChannel]
ChatField.GetLastChatChannel = function(self)
  return self._lastChannel
end

-- Original source @ChatField.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetChatChannel_PC]
ChatField.SetChatChannel_PC = function(self, channel)
  self._mChatChannel = channel
end

-- Original source @ChatField.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetChatChannel_PC]
ChatField.GetChatChannel_PC = function(self)
  return self._mChatChannel
end

-- Original source @ChatField.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetWorldChannelUIins]
ChatField.SetWorldChannelUIins = function(self, worldChannelUIins)
  self._worldChannelUIins = worldChannelUIins
end

-- Original source @ChatField.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetWorldChannelUIins]
ChatField.GetWorldChannelUIins = function(self)
  return self._worldChannelUIins
end

-- Original source @ChatField.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetChatInput]
ChatField.SetChatInput = function(self, chatInput)
  self._chatInput = chatInput
end

-- Original source @ChatField.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetChatInput]
ChatField.GetChatInput = function(self)
  return self._chatInput or ""
end

-- Original source @ChatField.lua, lines 176-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetLastChatVoice]
ChatField.SetLastChatVoice = function(self, pos, voiceData)
  if self._bIsPlaying then
    Module.GVoice:StopPlayRecordFile()
    Module.Chat.Config.evtStopPlayVoice:Invoke(self._lastChatVoice.position)
  end
  if self._timerHandle then
    self._timerHandle:Release()
  end
  self._remainTime = voiceData.duration
  self._timerHandle = Timer:NewIns(1, voiceData.duration)
  self._timerHandle:AddListener(self.ReduceTime, self)
  self._timerHandle:Start()
  Module.GVoice:PlayRecordedFile(voiceData.voice_key)
  self._lastChatVoice = {}
  self._lastChatVoice.position = pos
  self._lastChatVoice.voiceData = voiceData
  self._bIsPlaying = true
end

-- Original source @ChatField.lua, lines 198-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetLastChatVoice]
ChatField.GetLastChatVoice = function(self)
  self._lastChatVoice.isPlaying = self._bIsPlaying
  return self._lastChatVoice
end

-- Original source @ChatField.lua, lines 203-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:ResetLastChatVoice]
ChatField.ResetLastChatVoice = function(self)
  self._lastChatVoice = {}
  self._lastChatVoice.position = 0
  self._lastChatVoice.voiceData = {}
  self._bIsPlaying = false
  Module.GVoice:StopPlayRecordFile()
  if self._timerHandle then
    self._timerHandle:Release()
  end
end

-- Original source @ChatField.lua, lines 214-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:ReduceTime]
ChatField.ReduceTime = function(self)
  self._remainTime = self._remainTime - 1
  if self._remainTime <= 0 then
    self._bIsPlaying = false
  end
  Module.Chat.Config.evtVoiceReduceTime:Invoke(self._remainTime)
end

-- Original source @ChatField.lua, lines 226-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:AddWChatRefPanel]
ChatField.AddWChatRefPanel = function(self, panel)
  if not self._panelRefNum[panel] then
    self._panelRefNum[panel] = 1
  else
    self._panelRefNum[panel] = self._panelRefNum[panel] + 1
  end
  if Module.Chat.Config.PanelToInterval[panel] < self._interval then
    self._interval = Module.Chat.Config.PanelToInterval[panel]
    return true
  else
    return false
  end
end

-- Original source @ChatField.lua, lines 240-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:RemoveWChatRefPanel]
ChatField.RemoveWChatRefPanel = function(self, panel)
  local oldRefNum = self._panelRefNum[panel]
  if oldRefNum then
    if oldRefNum <= 1 then
      self._panelRefNum[panel] = nil
      if table.isempty(self._panelRefNum) then
        self._interval = Module.Chat.Config.DEFAULTINTERVAL
        return true
      end
      local newInterval = Module.Chat.Config.DEFAULTINTERVAL
      for panel, _ in pairs(self._panelRefNum) do
        newInterval = math.min(newInterval, Module.Chat.Config.PanelToInterval[panel])
      end
      if newInterval ~= self._interval then
        self._interval = newInterval
        return true
      else
        return false
      end
    else
      self._panelRefNum[panel] = oldRefNum - 1
      return false
    end
  else
    return false
  end
end

-- Original source @ChatField.lua, lines 269-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:AddSChatRefPanel]
ChatField.AddSChatRefPanel = function(self, panel)
  if not self._collegePanelRefNum[panel] then
    self._collegePanelRefNum[panel] = 1
  else
    self._collegePanelRefNum[panel] = self._collegePanelRefNum[panel] + 1
  end
  logerror("ChatFile:AddSChatRefPanel")
  logerror(panel)
  logerror(Module.Chat.Config.PanelToInterval[panel])
  logerror(self._collegeInterval)
  if Module.Chat.Config.PanelToInterval[panel] < self._collegeInterval then
    self._collegeInterval = Module.Chat.Config.PanelToInterval[panel]
    return true
  else
    return false
  end
end

-- Original source @ChatField.lua, lines 287-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:RemoveSChatRefPanel]
ChatField.RemoveSChatRefPanel = function(self, panel)
  local oldRefNum = self._collegePanelRefNum[panel]
  if oldRefNum then
    if oldRefNum <= 1 then
      self._collegePanelRefNum[panel] = nil
      if table.isempty(self._collegePanelRefNum) then
        self._collegeInterval = Module.Chat.Config.DEFAULTINTERVAL
        return true
      end
      local newInterval = Module.Chat.Config.DEFAULTINTERVAL
      for panel, _ in pairs(self._collegePanelRefNum) do
        newInterval = math.min(newInterval, Module.Chat.Config.PanelToInterval[panel])
      end
      if newInterval ~= self._collegeInterval then
        self._collegeInterval = newInterval
        return true
      else
        return false
      end
    else
      self._collegePanelRefNum[panel] = oldRefNum - 1
      return false
    end
  else
    return false
  end
end

-- Original source @ChatField.lua, lines 317-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetWChatRefNumber]
ChatField.GetWChatRefNumber = function(self)
  local num = 0
  for _, value in pairs(self._panelRefNum) do
    num = num + value
  end
  return num
end

-- Original source @ChatField.lua, lines 325-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetWorldInterval]
ChatField.GetWorldInterval = function(self)
  return self._interval
end

-- Original source @ChatField.lua, lines 329-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetSChatRefNumber]
ChatField.GetSChatRefNumber = function(self)
  local num = 0
  for _, value in pairs(self._collegePanelRefNum) do
    num = num + value
  end
  return num
end

-- Original source @ChatField.lua, lines 337-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetCollegeInterval]
ChatField.GetCollegeInterval = function(self)
  return self._collegeInterval
end

-- Original source @ChatField.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:AddNickToList]
ChatField.AddNickToList = function(self, nick)
  self._nickList[nick] = true
end

-- Original source @ChatField.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:CheckNickValid]
ChatField.CheckNickValid = function(self, nick)
  return self._nickList[nick]
end

-- Original source @ChatField.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:GetChatState_PC]
ChatField.GetChatState_PC = function(self)
  return self.mFrontChatState_PC
end

-- Original source @ChatField.lua, lines 353-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:ConvertShowText]
ChatField.ConvertShowText = function(self, inText)
  local templateStyle = IsHD() and Module.Chat.Config.EEmojiStyleConfig.PC or Module.Chat.Config.EEmojiStyleConfig.Mobile
  local targetTemplateStr = "<dfmrichtext id=\"%%%d+\" " .. templateStyle .. "/>"
  local retText = string.gsub(inText, targetTemplateStr, "")
  retText = string.gsub(retText, "<Chat_At2>.-</>", function(word)
    local nick = string.sub(word, 11, string.len(word) - 3)
    self:AddNickToList(nick)
    return nick
  end)
  retText = string.gsub(retText, "\n", "")
  return retText
end

-- Original source @ChatField.lua, lines 371-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:IsSafehouse3D]
ChatField.IsSafehouse3D = function(self)
  if not self.mIsSafehouse3D then
    return false
  end
  return self.mIsSafehouse3D
end

-- Original source @ChatField.lua, lines 379-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetSafehouse3DSignal]
ChatField.SetSafehouse3DSignal = function(self, sign)
  self.mIsSafehouse3D = sign
end

-- Original source @ChatField.lua, lines 385-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:IsLobbyMainPanel]
ChatField.IsLobbyMainPanel = function(self)
  if not self.mIsLobbyMainPanel then
    return false
  end
  return self.mIsLobbyMainPanel
end

-- Original source @ChatField.lua, lines 394-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:SetLobbyMainPanelSignal]
ChatField.SetLobbyMainPanelSignal = function(self, isPushStack, UINavId)
  if isPushStack then
    if UINavId == UIName2ID.IrisWorldEntryMainPanel or UINavId == UIName2ID.BattlefieldEntryMainPanel then
      self.mIsLobbyMainPanel = true
    else
      self.mIsLobbyMainPanel = false
    end
  elseif UINavId == UIName2ID.IrisWorldEntryMainPanel or UINavId == UIName2ID.BattlefieldEntryMainPanel then
    self.mIsLobbyMainPanel = false
  else
    self.mIsLobbyMainPanel = true
  end
end

-- Original source @ChatField.lua, lines 410-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:OnClearField]
ChatField.OnClearField = function(self)
  self._worldChannelUIins = nil
  self._interval = 20.0
  self._panelRefNum = {}
  self._collegeInterval = 20.0
  self._collegePanelRefNum = {}
end

-- Original source @ChatField.lua, lines 418-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatField][string:OnDestroyField]
ChatField.OnDestroyField = function(self)
  self.PrivateViewModel:Release()
  self.PrivateViewModel = nil
  self.PrivateMsgViewModel:Release()
  self.PrivateMsgViewModel = nil
  self.WorldViewModel:Release()
  self.WorldViewModel = nil
  self.CollegeViewModel:Release()
  self.CollegeViewModel = nil
  self.TeamViewModel:Release()
  self.TeamViewModel = nil
  self.RecruitViewModel:Release()
  self.RecruitViewModel = nil
  if IsBuildRegionGlobal() or IsBuildRegionGA() then
    self.TranslationModel:Release()
    self.TranslationModel = nil
  end
  if IsHD() then
    self.MultiViewModel:Release()
    self.MultiViewModel = nil
    self.mFrontChatState_PC:Release()
    self.mFrontChatState_PC = nil
  end
end

return ChatField
