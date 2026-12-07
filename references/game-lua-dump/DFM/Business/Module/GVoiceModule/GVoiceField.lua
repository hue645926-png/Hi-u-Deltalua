-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GVoiceModule.GVoiceField
-- Debug sources: @GVoiceField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GVoiceField = {}

-- Original source @GVoiceField.lua, lines 13-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:Ctor]
GVoiceField.Ctor = function(self)
  self._muteAll_PC = false
  self._microphoneButtonType = nil
  self._speakerButtonType = nil
  self._reportPlayerList = {}
  self._deviceCountList = {}
end

-- Original source @GVoiceField.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetMicrophoneRoomChannel]
GVoiceField.SetMicrophoneRoomChannel = function(self, roomChannel)
  loginfo("GVoiceField:SetMicrophoneRoomChannel:", roomChannel)
  self._microphoneRoomChannel = roomChannel
end

-- Original source @GVoiceField.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetMicrophoneRoomChannel]
GVoiceField.GetMicrophoneRoomChannel = function(self)
  return self._microphoneRoomChannel
end

-- Original source @GVoiceField.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetSpeakerRoomChannel]
GVoiceField.SetSpeakerRoomChannel = function(self, roomChannel)
  loginfo("GVoiceField:SetSpeakerRoomChannel:", roomChannel)
  self._speakerRoomChannel = roomChannel
end

-- Original source @GVoiceField.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetSpeakerRoomChannel]
GVoiceField.GetSpeakerRoomChannel = function(self)
  return self._speakerRoomChannel
end

-- Original source @GVoiceField.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:ResetMute_PC]
GVoiceField.ResetMute_PC = function(self)
  self._muteAll_PC = false
end

-- Original source @GVoiceField.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:ToggleMuteAll_PC]
GVoiceField.ToggleMuteAll_PC = function(self)
  self._muteAll_PC = not self._muteAll_PC
end

-- Original source @GVoiceField.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:IsMuteAll_PC]
GVoiceField.IsMuteAll_PC = function(self)
  return self._muteAll_PC
end

-- Original source @GVoiceField.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetChatTextHeight]
GVoiceField.SetChatTextHeight = function(self, height)
  self._HDchatTextHeight = math.max(self._HDchatTextHeight, height)
end

-- Original source @GVoiceField.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetSpeakerListPanel]
GVoiceField.SetSpeakerListPanel = function(self, panel)
  self._speakerListPanel = panel
end

-- Original source @GVoiceField.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetSpeakerListPanel]
GVoiceField.GetSpeakerListPanel = function(self)
  return self._speakerListPanel
end

-- Original source @GVoiceField.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetSpeakerListVisible]
GVoiceField.SetSpeakerListVisible = function(self, bVisible)
  self._bSpeakerListVisible = bVisible
end

-- Original source @GVoiceField.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:IsSpeakerListVisible]
GVoiceField.IsSpeakerListVisible = function(self)
  return self._bSpeakerListVisible
end

-- Original source @GVoiceField.lua, lines 78-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:RecordReportTime]
GVoiceField.RecordReportTime = function(self, playerList)
  local curTime = TimeUtil.GetCurrentTime()
  for _, openId in ipairs(playerList) do
    self._reportPlayerList[openId] = curTime
  end
end

-- Original source @GVoiceField.lua, lines 86-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:IsPlayerEndCD]
GVoiceField.IsPlayerEndCD = function(self, playerList)
  local curTime = TimeUtil.GetCurrentTime()
  for _, openId in ipairs(playerList) do
    if self._reportPlayerList[openId] and curTime - self._reportPlayerList[openId] < _reportCD then
      return false
    end
  end
  return true
end

-- Original source @GVoiceField.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetRoomMemberMicroState]
GVoiceField.SetRoomMemberMicroState = function(self, openId, action)
  loginfo("GVoiceField:SetRoomMemberMicroState", openId, action)
  self._memberId2ActionTable = self._memberId2ActionTable or {}
  local openIdStr = tostring(openId)
  self._memberId2ActionTable[openIdStr] = action
end

-- Original source @GVoiceField.lua, lines 105-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetRoomMemberMicroState]
GVoiceField.GetRoomMemberMicroState = function(self, openId)
  loginfo("GVoiceField:GetRoomMemberMicroState", openId)
  if self._memberId2ActionTable then
    local openIdStr = tostring(openId)
    return self._memberId2ActionTable[openIdStr]
  else
    logwarning("memberId2ActionTable is nil")
    return nil
  end
end

-- Original source @GVoiceField.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetDeviceCount]
GVoiceField.SetDeviceCount = function(self, deviceType, deviceCount)
  self._deviceCountList[deviceType] = deviceCount
end

-- Original source @GVoiceField.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetDeviceCount]
GVoiceField.GetDeviceCount = function(self, deviceType)
  return self._deviceCountList[deviceType] or 0
end

-- Original source @GVoiceField.lua, lines 124-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetRoomMemberName]
GVoiceField.SetRoomMemberName = function(self, openId, name)
  loginfo("GVoiceField:SetRoomMemberName:", openId, name)
  if self._memberNameList == nil then
    self._memberNameList = {}
  end
  self._memberNameList[openId] = name
end

-- Original source @GVoiceField.lua, lines 132-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetRoomMemberName]
GVoiceField.GetRoomMemberName = function(self, openId)
  if self._memberNameList then
    return self._memberNameList[openId]
  else
    return nil
  end
end

-- Original source @GVoiceField.lua, lines 140-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetRoomName]
GVoiceField.SetRoomName = function(self, roomChannel, roomName)
  loginfo("GVoiceField:SetRoomName:", roomChannel, roomName)
  if self._roomNameList == nil then
    self._roomNameList = {}
  end
  self._roomNameList[roomChannel] = roomName
end

-- Original source @GVoiceField.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetRoomName]
GVoiceField.GetRoomName = function(self, roomChannel)
  if self._roomNameList then
    return self._roomNameList[roomChannel]
  else
    return nil
  end
end

-- Original source @GVoiceField.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetRoomMemberVolume]
GVoiceField.SetRoomMemberVolume = function(self, openId, volume)
  loginfo("GVoiceField:SetRoomMemberVolume:", openId, volume)
  if self._memberVolumeList == nil then
    self._memberVolumeList = {}
  end
  self._memberVolumeList[openId] = volume
end

-- Original source @GVoiceField.lua, lines 164-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetRoomMemberVolume]
GVoiceField.GetRoomMemberVolume = function(self, openId)
  if self._memberVolumeList then
    return self._memberVolumeList[openId] or -1
  else
    return -1
  end
end

-- Original source @GVoiceField.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:ResetRoomMemberVolume]
GVoiceField.ResetRoomMemberVolume = function(self)
  self._memberVolumeList = nil
end

-- Original source @GVoiceField.lua, lines 176-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetIdentity]
GVoiceField.SetIdentity = function(self, identity)
  loginfo("GVoiceField:SetIdentity:", identity)
  self._identity = identity
end

-- Original source @GVoiceField.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetIdentity]
GVoiceField.GetIdentity = function(self)
  return self._identity
end

-- Original source @GVoiceField.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:ResetIdentity]
GVoiceField.ResetIdentity = function(self)
  self._identity = nil
end

-- Original source @GVoiceField.lua, lines 189-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:SetSpeakerState]
GVoiceField.SetSpeakerState = function(self, roomName, roomChannel, speakerRoomChannel, openId, isSpeaking)
  if self._speakerStateContainer == nil then
    self._speakerStateContainer = {}
  end
  if self._speakerStateContainer[roomChannel] == nil then
    self._speakerStateContainer[roomChannel] = {}
  end
  self._speakerStateContainer[roomChannel][openId] = isSpeaking
end

-- Original source @GVoiceField.lua, lines 200-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:GetSpeakerState]
GVoiceField.GetSpeakerState = function(self, roomChannel, openId)
  if self._speakerStateContainer then
    for rc, rcData in pairs(self._speakerStateContainer) do
      if rc == roomChannel then
        return rcData[openId]
      end
    end
  end
  return false
end

-- Original source @GVoiceField.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.GVoiceField][string:ResetSpeakerState]
GVoiceField.ResetSpeakerState = function(self)
  self._speakerStateContainer = nil
end

return GVoiceField
