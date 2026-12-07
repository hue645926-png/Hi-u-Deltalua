-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MossModule.MossField
-- Debug sources: @MossField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossField = {}

-- Original source @MossField.lua, lines 10-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:Ctor]
MossField.Ctor = function(self)
  self._bJoinRoom = false
  self._bMossJoinRoom = false
  self._microBtnType = EGVoiceButtonType.Close
  self._speakerBtnType = EGVoiceButtonType.Close
  self._bCacheChat = false
  self._mossOpenCount = 0
  self._mossAnswerCount = 0
  self._bHasSpeaking = false
  self._mossAnswerCountList = {}
  self._pressSpeakCountList = {}
  self._pressValidSpeakCountList = {}
  self._mossAnswerTimeList = {}
  self._pressSpeakTimeList = {}
  self._mossASRTimeList = {}
  self._mossSelectCountList = {}
  self._bJoinRoomPending = false
  self._bNeedExitRoom = false
  self._bMossPanelIsShow = false
  self._mossVoicePlayingID = -1
  self._curMossAI = -1
  self._bAIJoinRoom = {}
  self._bInSafeHouse = false
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceRoomStateChanage, self._OnJoinRoom, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceRoomMemberRoomStateChange, self._OnMossEnterRoomStateChange, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
end

-- Original source @MossField.lua, lines 46-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:OnClearField]
MossField.OnClearField = function(self)
end

-- Original source @MossField.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:OnDestroyField]
MossField.OnDestroyField = function(self)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtGVoiceRoomStateChanage)
  self:RemoveLuaEvent(Module.GVoice.Config.Events.evtGVoiceRoomMemberRoomStateChange)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
end

-- Original source @MossField.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetMainPanel]
MossField.SetMainPanel = function(self, mainPanel)
  self.mossMainPanel = mainPanel
end

-- Original source @MossField.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetMainPanel]
MossField.GetMainPanel = function(self)
  return self.mossMainPanel
end

-- Original source @MossField.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetMossRoomName]
MossField.GetMossRoomName = function(self)
  return Server.MossServer:GetMossRoomName()
end

-- Original source @MossField.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetJoinRoom]
MossField.GetJoinRoom = function(self)
  loginfo("[MossField] GetJoinRoom", self._bJoinRoom)
  return self._bJoinRoom
end

-- Original source @MossField.lua, lines 74-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetSelectAIJoinRoom]
MossField.GetSelectAIJoinRoom = function(self)
  local bJoinRoom = true
  local list = self:GetSelectAIOpenIdList()
  for key, value in pairs(list) do
    bJoinRoom = bJoinRoom and self._bAIJoinRoom[value]
    loginfo("[MossField] GetSelectAIJoinRoom", value, self._bAIJoinRoom[value])
  end
  self._bMossJoinRoom = bJoinRoom
  loginfo("[MossField] GetMossAllJoinRoom", self._bMossJoinRoom)
  return self._bMossJoinRoom
end

-- Original source @MossField.lua, lines 87-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:_InitAIInRoom]
MossField.InitAIInRoom = function(self, aiList)
  local aiRoomList = {}
  for key, value in pairs(aiList) do
    self._bAIJoinRoom[value] = false
  end
end

-- Original source @MossField.lua, lines 95-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:UpdateAIInRoom]
MossField.UpdateAIInRoom = function(self, aiList)
  for key, value in pairs(aiList) do
    if not table.containskey(self._bAIJoinRoom, value) then
      self._bAIJoinRoom[value] = false
    end
  end
  for key, value in pairs(self._bAIJoinRoom) do
    loginfo("[MossField] UpdateAIInRoom", key, value)
  end
end

-- Original source @MossField.lua, lines 106-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetAllJoinRoom]
MossField.GetAllJoinRoom = function(self)
  local bAllJoin = self:GetJoinRoom() and self:GetSelectAIJoinRoom() and Server.MossServer:CheckMossIsStart()
  loginfo("[MossField] GetAllJoinRoom", bAllJoin)
  return bAllJoin
end

-- Original source @MossField.lua, lines 112-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:CheckJoinMossRoom]
MossField.CheckJoinMossRoom = function(self)
  if self._bJoinRoom then
    loginfo("[MossField] already join moss room")
    Server.MossServer:CheckStartMoss(self:GetSelectAIOpenIdList())
    self:SetMossRoom()
  elseif not self._bJoinRoomPending then
    loginfo("[MossField] start join moss room")
    self:SetMossRoom()
    if Module.GVoice:IsLocalASREnable() then
      Module.GVoice:SetLocalASREnable(true)
    end
    Module.GVoice:JoinRoom(self:GetMossRoomName(), EGVoiceRoomChannel.Moss, 0)
    self._bJoinRoomPending = true
  else
    loginfo("[MossField] pending join moss room")
  end
end

-- Original source @MossField.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:CacheChatRoomMicroBtnType]
MossField.CacheChatRoomMicroBtnType = function(self, btnType)
  self._microBtnType = btnType
end

-- Original source @MossField.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:CacheChatRoomSpeakerBtnType]
MossField.CacheChatRoomSpeakerBtnType = function(self, btnType)
  self._speakerBtnType = btnType
end

-- Original source @MossField.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetChatRoomMicroBtnType]
MossField.GetChatRoomMicroBtnType = function(self)
  return self._microBtnType
end

-- Original source @MossField.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetChatRoomSpeakerBtnType]
MossField.GetChatRoomSpeakerBtnType = function(self)
  return self._speakerBtnType
end

-- Original source @MossField.lua, lines 147-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:ExitMossRoom]
MossField.ExitMossRoom = function(self)
  if self._bJoinRoom then
    loginfo("[MossField] start quit moss room")
    self._bJoinRoom = false
    if Module.GVoice:IsLocalASREnable() then
      Module.GVoice:SetLocalASREnable(false)
    end
    Module.GVoice:QuitRoom(self:GetMossRoomName())
    self:ResetChatRoom()
  elseif self._bJoinRoomPending then
    loginfo("[MossField] join moss room ispending,wait to exit!")
    self._bNeedExitRoom = true
    self._bJoinRoomPending = false
  else
    loginfo("[MossField] no need to quit moss room")
  end
end

-- Original source @MossField.lua, lines 165-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetJoinRoom]
MossField.SetJoinRoom = function(self, bJoin)
  self._bJoinRoom = bJoin
  Server.MossServer:SetJoinMossRoom(bJoin)
end

-- Original source @MossField.lua, lines 170-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:_OnJoinRoom]
MossField.OnJoinRoom = function(self, roomName, roomChannel, bJoin)
  loginfo("[MossField] join room:", roomName, bJoin)
  if roomName == self:GetMossRoomName() and roomChannel == EGVoiceRoomChannel.Moss then
    self:SetJoinRoom(bJoin)
    self._bJoinRoomPending = false
    loginfo("[MossField] join room:", roomName, bJoin)
    if bJoin then
      if self._bNeedExitRoom or not self._bMossPanelIsShow then
        loginfo("[MossField] join room but need exit room")
        self._bNeedExitRoom = false
        self:ExitMossRoom()
      else
        Server.MossServer:SendMossStartReq(self:GetSelectAIOpenIdList())
        self:CheckAllEnterRoom()
      end
    end
  end
end

-- Original source @MossField.lua, lines 192-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:_OnMossEnterRoomStateChange]
MossField.OnMossEnterRoomStateChange = function(self, roomName, roomChannel, openId, action)
  if roomName == Module.Moss.Field:GetMossRoomName() then
    loginfo("[MossField] moss enter room:", openId, action)
    if action == EGVoiceRoomMemberState.kCompleteCodeRoomMemberInRoom then
      self._bAIJoinRoom[openId] = true
      Module.Moss.Config.evtOnMossRoomStateChange:Invoke(openId, true)
    elseif action == EGVoiceRoomMemberState.kCompleteCodeRoomMemberOutRoom then
      self._bAIJoinRoom[openId] = false
      Module.Moss.Config.evtOnMossRoomStateChange:Invoke(openId, false)
    end
  end
end

-- Original source @MossField.lua, lines 205-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:CheckAllEnterRoom]
MossField.CheckAllEnterRoom = function(self)
  if self:GetAllJoinRoom() then
    Module.Moss.Config.evtOnMossRoomStateChange:Invoke(0, true)
  end
end

-- Original source @MossField.lua, lines 211-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetMossRoom]
MossField.SetMossRoom = function(self)
  self:CacheChatRoom()
  Module.GVoice:SetMicrophoneButtonType(EGVoiceButtonType.MossPress)
end

-- Original source @MossField.lua, lines 217-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:CacheChatRoom]
MossField.CacheChatRoom = function(self)
  self._microBtnType = Module.GVoice:GetMicrophoneButtonType()
  self._speakerBtnType = Module.GVoice:GetSpeakerButtonType()
  self._bCacheChat = true
end

-- Original source @MossField.lua, lines 223-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:ResetChatRoom]
MossField.ResetChatRoom = function(self)
  if self._bCacheChat then
    Module.GVoice:SetMicrophoneButtonType(self._microBtnType)
    self._bCacheChat = false
  end
end

-- Original source @MossField.lua, lines 231-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:BannedVoice]
MossField.BannedVoice = function(self)
  loginfo("[MossField] BannedVoice", Module.GVoice:IsMicrophoneOpen())
  if Module.GVoice:GetMicrophoneButtonType() ~= EGVoiceButtonType.Close then
    Module.GVoice:SetMicrophoneButtonType(EGVoiceButtonType.Close)
    loginfo("[MossField] BannedVoice success", Module.GVoice:IsMicrophoneOpen())
  end
end

-- Original source @MossField.lua, lines 239-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:ReStartVoice]
MossField.ReStartVoice = function(self)
  loginfo("[MossField] ReStartVoice", Module.GVoice:IsMicrophoneOpen())
  if Module.GVoice:GetMicrophoneButtonType() ~= EGVoiceButtonType.MossPress then
    Module.GVoice:SetMicrophoneButtonType(EGVoiceButtonType.MossPress)
    loginfo("[MossField] ReStartVoice success", Module.GVoice:IsMicrophoneOpen())
  end
end

-- Original source @MossField.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:AddOpenMossCount]
MossField.AddOpenMossCount = function(self)
  self._mossOpenCount = self._mossOpenCount + 1
end

-- Original source @MossField.lua, lines 251-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:AddMossAnswerCount]
MossField.AddMossAnswerCount = function(self)
  local ai = self:GetSelectAILogName()
  self._mossAnswerCountList = self._mossAnswerCountList or {}
  self._mossAnswerCountList[ai] = self._mossAnswerCountList[ai] and self._mossAnswerCountList[ai] + 1 or 1
end

-- Original source @MossField.lua, lines 257-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:AddMossPressSpeakCount]
MossField.AddMossPressSpeakCount = function(self)
  local ai = self:GetSelectAILogName()
  self._pressSpeakCountList = self._pressSpeakCountList or {}
  self._pressSpeakCountList[ai] = self._pressSpeakCountList[ai] and self._pressSpeakCountList[ai] + 1 or 1
end

-- Original source @MossField.lua, lines 263-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:AddMossPressValidSpeakCount]
MossField.AddMossPressValidSpeakCount = function(self)
  local ai = self:GetSelectAILogName()
  self._pressValidSpeakCountList = self._pressValidSpeakCountList or {}
  self._pressValidSpeakCountList[ai] = self._pressValidSpeakCountList[ai] and self._pressValidSpeakCountList[ai] + 1 or 1
end

-- Original source @MossField.lua, lines 269-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:AddMossSelectCount]
MossField.AddMossSelectCount = function(self)
  local ai = self:GetSelectAILogName()
  self._mossSelectCountList = self._mossSelectCountList or {}
  self._mossSelectCountList[ai] = self._mossSelectCountList[ai] and self._mossSelectCountList[ai] + 1 or 1
end

-- Original source @MossField.lua, lines 275-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetSpeaking]
MossField.SetSpeaking = function(self, bSpeaking)
  bSpeaking = setdefault(bSpeaking, true)
  self._bHasSpeaking = bSpeaking
end

-- Original source @MossField.lua, lines 280-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:AddMossPressTime]
MossField.AddMossPressTime = function(self, time)
  local ai = self:GetSelectAILogName()
  self._pressSpeakTimeList = self._pressSpeakTimeList or {}
  self._pressSpeakTimeList[ai] = self._pressSpeakTimeList[ai] or {}
  table.insert(self._pressSpeakTimeList[ai], time)
end

-- Original source @MossField.lua, lines 287-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:AddMossAnswerTime]
MossField.AddMossAnswerTime = function(self, time, bLocal)
  local ai = self:GetSelectAILogName()
  self._mossAnswerTimeList = self._mossAnswerTimeList or {}
  self._mossAnswerTimeList[ai] = self._mossAnswerTimeList[ai] or {}
  table.insert(self._mossAnswerTimeList[ai], {
    time,
    bLocal and 1 or 0
  })
end

-- Original source @MossField.lua, lines 294-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:AddMossASRTime]
MossField.AddMossASRTime = function(self, time, bLocal)
  local ai = self:GetSelectAILogName()
  self._mossASRTimeList = self._mossASRTimeList or {}
  self._mossASRTimeList[ai] = self._mossASRTimeList[ai] or {}
  table.insert(self._mossASRTimeList[ai], {
    time,
    bLocal and 1 or 0
  })
end

-- Original source @MossField.lua, lines 301-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:DoSendMossUseLog]
MossField.DoSendMossUseLog = function(self)
  if self._mossOpenCount == 0 then
    return
  end
  local Json = require("DFM.YxFramework.Plugin.Json.Json").createJson()
  local mossAnswerCount = 0
  for key, value in pairs(self._mossAnswerCountList or {}) do
    mossAnswerCount = mossAnswerCount + value
  end
  local mossPressCount = 0
  local pressList = {}
  for key, value in pairs(self._pressSpeakCountList or {}) do
    mossPressCount = mossPressCount + value
    pressList[key] = pressList[key] or {}
    if self._pressValidSpeakCountList[key] then
      table.insert(pressList[key], {
        value,
        self._pressValidSpeakCountList[key]
      })
    else
      table.insert(pressList[key], {value, 0})
    end
  end
  local mossPressValidCount = 0
  for key, value in pairs(self._pressValidSpeakCountList or {}) do
    mossPressValidCount = mossPressValidCount + value
  end
  local answerListStr = Json.encode(self._mossAnswerCountList)
  local pressListStr = Json.encode(pressList)
  local answerTimeListStr = Json.encode(self._mossAnswerTimeList)
  local pressTimeListStr = Json.encode(self._pressSpeakTimeList)
  local asrTimeListStr = Json.encode(self._mossASRTimeList)
  local selectListStr = Json.encode(self._mossSelectCountList)
  LogAnalysisTool.DoSendMossUsingLog(self._mossOpenCount, self._bHasSpeaking, mossAnswerCount, mossPressCount, mossPressValidCount, answerListStr, pressListStr, answerTimeListStr, pressTimeListStr, asrTimeListStr, selectListStr)
  loginfo("[MossField] DoSendMossUseLog answerListStr", answerListStr)
  loginfo("[MossField] DoSendMossUseLog pressListStr", pressListStr)
  loginfo("[MossField] DoSendMossUseLog answerTimeListStr", answerTimeListStr)
  loginfo("[MossField] DoSendMossUseLog pressTimeListStr", pressTimeListStr)
  loginfo("[MossField] DoSendMossUseLog asrTimeListStr", asrTimeListStr)
  loginfo("[MossField] DoSendMossUseLog selectListStr", selectListStr)
  self._mossOpenCount = 0
  self._bHasSpeaking = false
  self._mossAnswerCountList = {}
  self._pressSpeakCountList = {}
  self._pressValidSpeakCountList = {}
  self._mossAnswerTimeList = {}
  self._pressSpeakTimeList = {}
  self._mossASRTimeList = {}
  self._mossSelectCountList = {}
end

-- Original source @MossField.lua, lines 350-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetMossVoicePlayingID]
MossField.SetMossVoicePlayingID = function(self, playingID)
  loginfo("[MossField] SetMossVoicePlayingID:", playingID)
  self._mossVoicePlayingID = playingID
end

-- Original source @MossField.lua, lines 355-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetMossVoicePlayingID]
MossField.GetMossVoicePlayingID = function(self)
  loginfo("[MossField] GetMossVoicePlayingID:", self._mossVoicePlayingID)
  return self._mossVoicePlayingID
end

-- Original source @MossField.lua, lines 360-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:_OnRelayConnected]
MossField.OnRelayConnected = function(self)
  loginfo("[MossField] _OnRelayConnected")
  if self._bJoinRoomPending then
    loginfo("[MossField] _OnRelayConnected: joinroom pending,need reset!")
    self._bJoinRoomPending = false
  end
  if self._bNeedExitRoom then
    loginfo("[MossField] _OnRelayConnected: exitroom pending,need reset!")
    self._bNeedExitRoom = false
  end
end

-- Original source @MossField.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetMossPanelIsShow]
MossField.SetMossPanelIsShow = function(self, bShow)
  self._bMossPanelIsShow = bShow
end

-- Original source @MossField.lua, lines 376-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetSelectAI]
MossField.SetSelectAI = function(self, mossAI)
  self._curMossAI = mossAI
  local tipsRecordServer = Server.TipsRecordServer
  self:AddMossSelectCount()
  tipsRecordServer:SetNumber(tipsRecordServer.keys.MossAI, mossAI)
  if mossAI == Module.Moss.Config.MossAI.ALL then
    self:UpdateAIInRoom(Server.MossServer:GetGroupActiveAI())
  else
    self:UpdateAIInRoom({
      Module.Moss.Config.MossAIOpenId[self._curMossAI]
    })
  end
end

-- Original source @MossField.lua, lines 388-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetSelectAI]
MossField.GetSelectAI = function(self)
  if self._curMossAI == -1 or not self:CheckAIIsOnOpen(self._curMossAI) then
    local tipsRecordServer = Server.TipsRecordServer
    local mossAI = tipsRecordServer:GetNumber(tipsRecordServer.keys.MossAI)
    if self:CheckAIIsOnOpen(mossAI) then
      self._curMossAI = mossAI
    else
      self._curMossAI = -1
      for key, value in pairs(Module.Moss.Config.MossAI) do
        if self:CheckAIIsOnOpen(value) then
          self._curMossAI = value
          break
        end
      end
    end
    if self._curMossAI == Module.Moss.Config.MossAI.ALL then
      self:_InitAIInRoom(Server.MossServer:GetGroupActiveAI())
    else
      self:_InitAIInRoom({
        Module.Moss.Config.MossAIOpenId[self._curMossAI]
      })
    end
  end
  return self._curMossAI
end

-- Original source @MossField.lua, lines 412-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetSelectAILogName]
MossField.GetSelectAILogName = function(self)
  local ai = self:GetSelectAI()
  return Module.Moss.Config.MossAILogName[ai]
end

-- Original source @MossField.lua, lines 417-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetSelectAIOpenIdList]
MossField.GetSelectAIOpenIdList = function(self)
  local selectedAI = self:GetSelectAI()
  if selectedAI == Module.Moss.Config.MossAI.ALL then
    return Server.MossServer:GetGroupActiveAI()
  else
    return {
      Module.Moss.Config.MossAIOpenId[selectedAI]
    }
  end
end

-- Original source @MossField.lua, lines 426-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetCantAnswerVoice]
MossField.GetCantAnswerVoice = function(self)
  local selectedAI = self:GetSelectAI()
  if selectedAI == Module.Moss.Config.MossAI.ALL then
    local list = Server.MossServer:GetGroupActiveAI()
    local count = #list
    local mossAI = 0
    if 1 < count then
      local index = math.random(count)
      mossAI = self:GetMossAIByOpenId(list[index])
    elseif count == 1 then
      mossAI = self:GetMossAIByOpenId(list[1])
    end
    return Module.Moss.Config.MossCantAnswerVoice[mossAI]
  else
    return Module.Moss.Config.MossCantAnswerVoice[selectedAI]
  end
end

-- Original source @MossField.lua, lines 444-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetMossAIByOpenId]
MossField.GetMossAIByOpenId = function(self, openId)
  for key, value in pairs(Module.Moss.Config.MossAIOpenId) do
    if value == openId then
      return key
    end
  end
end

-- Original source @MossField.lua, lines 452-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:CheckAIIsOnOpen]
MossField.CheckAIIsOnOpen = function(self, mossAI)
  if mossAI == Module.Moss.Config.MossAI.ALL then
    return Server.MossServer:CheckAIIsOnOpen(mossAI, true)
  else
    return Server.MossServer:CheckAIIsOnOpen(Module.Moss.Config.MossAIOpenId[mossAI], false)
  end
end

-- Original source @MossField.lua, lines 460-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:PlayAllAIAudio]
MossField.PlayAllAIAudio = function(self)
  for key, value in pairs(Module.Moss.Config.MossAIOpenId) do
    self:PlayAIAudio(value)
  end
end

-- Original source @MossField.lua, lines 466-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:StopAllAIAudio]
MossField.StopAllAIAudio = function(self)
  for key, value in pairs(Module.Moss.Config.MossAIOpenId) do
    self:StopAIAudio(value)
  end
end

-- Original source @MossField.lua, lines 472-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:PlayAIAudio]
MossField.PlayAIAudio = function(self, openId)
  for key, value in pairs(Module.Moss.Config.MossAIOpenId) do
    if value == openId then
      if key == Module.Moss.Config.MossAI.CC then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_CC_Play)
      elseif key == Module.Moss.Config.MossAI.WL then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_WL_Play)
      elseif key == Module.Moss.Config.MossAI.DML then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_DML_Play)
      elseif key == Module.Moss.Config.MossAI.SYD then
      end
    end
  end
end

-- Original source @MossField.lua, lines 488-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:StopAIAudio]
MossField.StopAIAudio = function(self, openId)
  for key, value in pairs(Module.Moss.Config.MossAIOpenId) do
    if value == openId then
      if key == Module.Moss.Config.MossAI.CC then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_CC_Stop)
        break
      end
      if key == Module.Moss.Config.MossAI.WL then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_WL_Stop)
        break
      end
      if key == Module.Moss.Config.MossAI.DML then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_DML_Stop)
        break
      end
      if key == Module.Moss.Config.MossAI.SYD then
      end
      break
    end
  end
end

-- Original source @MossField.lua, lines 505-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetInSafeHouse]
MossField.SetInSafeHouse = function(self, bInSafeHouse)
  loginfo("[MossField] SetInSafeHouse", bInSafeHouse)
  self._bInSafeHouse = bInSafeHouse
end

-- Original source @MossField.lua, lines 510-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetInSafeHouse]
MossField.GetInSafeHouse = function(self)
  loginfo("[MossField] GetInSafeHouse", self._bInSafeHouse)
  return self._bInSafeHouse
end

-- Original source @MossField.lua, lines 515-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:SetSendOpeningAutoChat]
MossField.SetSendOpeningAutoChat = function(self, bSend)
  loginfo("[MossField] SetSendOpeningAutoChat", bSend)
  self._bSendOpeningAutoChat = bSend
end

-- Original source @MossField.lua, lines 520-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:GetSendOpeningAutoChat]
MossField.GetSendOpeningAutoChat = function(self)
  loginfo("[MossField] GetSendOpeningAutoChat", self._bSendOpeningAutoChat)
  return self._bSendOpeningAutoChat
end

-- Original source @MossField.lua, lines 525-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:StartStopTimer]
MossField.StartStopTimer = function(self)
  loginfo("[MossField] StartStopTimer")
  if self._mossStopTimer == nil then
    self._mossStopTimer = Timer:NewIns(120, 1)
    self._mossStopTimer:AddListener(self.ResetStopTimer, self)
    self._mossStopTimer:Start()
  end
end

-- Original source @MossField.lua, lines 534-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:CancelStopTimer]
MossField.CancelStopTimer = function(self)
  if self._mossStopTimer then
    loginfo("[MossField] CancelStopTimer")
    self._mossStopTimer:Release()
    self._mossStopTimer = nil
  end
end

-- Original source @MossField.lua, lines 542-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossField][string:ResetStopTimer]
MossField.ResetStopTimer = function(self)
  loginfo("[MossField] ResetStopTimer")
  self._mossStopTimer = nil
  self:SetSendOpeningAutoChat(false)
  Server.MossServer:ResetMoss()
end

return MossField
