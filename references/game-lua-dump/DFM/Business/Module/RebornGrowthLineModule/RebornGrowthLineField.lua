-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField
-- Debug sources: @RebornGrowthLineField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RebornGrowthLineField = {}

-- Original source @RebornGrowthLineField.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:Ctor]
RebornGrowthLineField.Ctor = function(self)
end

-- Original source @RebornGrowthLineField.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetIsRebornGrowthLineVar]
RebornGrowthLineField.SetIsRebornGrowthLineVar = function(self, bRebornGrowthLineVar)
end

-- Original source @RebornGrowthLineField.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetMainPanel]
RebornGrowthLineField.SetMainPanel = function(self, mainPanel)
end

-- Original source @RebornGrowthLineField.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetSubTitleTipsHandle]
RebornGrowthLineField.SetSubTitleTipsHandle = function(self, subTitleTipsHandle)
  self._subTitleTipsHandle = subTitleTipsHandle
end

-- Original source @RebornGrowthLineField.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:GetSubtitleTipsHandle]
RebornGrowthLineField.GetSubtitleTipsHandle = function(self)
  return self._subTitleTipsHandle
end

-- Original source @RebornGrowthLineField.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetVoiceDataByPlayingId]
RebornGrowthLineField.SetVoiceDataByPlayingId = function(self, voiceData, playingId)
  loginfo("RebornGrowthLineField:SetVoiceDataByPlayingId", voiceData and voiceData.Sequence, playingId)
  self._playingId2VoiceData = self._playingId2VoiceData or {}
  self._playingId2VoiceData[playingId] = voiceData
end

-- Original source @RebornGrowthLineField.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:GetVoiceDataByPlayingId]
RebornGrowthLineField.GetVoiceDataByPlayingId = function(self, playingId)
  return self._playingId2VoiceData and self._playingId2VoiceData[playingId]
end

-- Original source @RebornGrowthLineField.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetVoiceData]
RebornGrowthLineField.SetVoiceData = function(self, voiceData)
  loginfo("RebornGrowthLineField:SetVoiceData", voiceData and voiceData.Sequence)
  self._voiceData = voiceData
end

-- Original source @RebornGrowthLineField.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:GetVoiceData]
RebornGrowthLineField.GetVoiceData = function(self)
  return self._voiceData
end

-- Original source @RebornGrowthLineField.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetVoiceGroup]
RebornGrowthLineField.SetVoiceGroup = function(self, voiceGroup)
  self._voiceGroup = voiceGroup
end

-- Original source @RebornGrowthLineField.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:GetVoiceGroup]
RebornGrowthLineField.GetVoiceGroup = function(self)
  return self._voiceGroup
end

-- Original source @RebornGrowthLineField.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetVoiceIndex]
RebornGrowthLineField.SetVoiceIndex = function(self, voiceIndex)
  self._voiceIndex = voiceIndex
end

-- Original source @RebornGrowthLineField.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:GetVoiceIndex]
RebornGrowthLineField.GetVoiceIndex = function(self)
  return self._voiceIndex
end

-- Original source @RebornGrowthLineField.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetAudioPlayingId]
RebornGrowthLineField.SetAudioPlayingId = function(self, audioPlayingId)
  self._audioPlayingId = audioPlayingId
end

-- Original source @RebornGrowthLineField.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:GetAudioPlayingId]
RebornGrowthLineField.GetAudioPlayingId = function(self)
  return self._audioPlayingId
end

-- Original source @RebornGrowthLineField.lua, lines 104-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetConversationTimeAndSubTime]
RebornGrowthLineField.SetConversationTimeAndSubTime = function(self, time, subTime)
  self._conversationTime = time
  self._conversationSubTime = subTime
end

-- Original source @RebornGrowthLineField.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:GetConversationTimeAndSubTime]
RebornGrowthLineField.GetConversationTimeAndSubTime = function(self)
  return self._conversationTime, self._conversationSubTime
end

-- Original source @RebornGrowthLineField.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:SetConversationNum]
RebornGrowthLineField.SetConversationNum = function(self, num)
  self._conversationNum = num
end

-- Original source @RebornGrowthLineField.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineField][string:GetConversationNum]
RebornGrowthLineField.GetConversationNum = function(self)
  return self._conversationNum and self._conversationNum or 0
end

return RebornGrowthLineField
