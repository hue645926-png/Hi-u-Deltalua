-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.ChatModule
-- Debug sources: @ChatModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatModule = {}

-- Original source @ChatModule.lua, lines 14-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:Ctor]
ChatModule.Ctor = function(self)
  self._timerHandle = nil
  self._retryTimeBase = 10
  self._collegeRetryTimeBase = 10
  self.DFMGameChat = UDFMGameChat.Get(GetWorld())
  self._lastSyncTime = os.time()
  self._voiceStartTime = 0
  self._voiceDurationTime = 0
  self.micbuttonType = nil
  self.mChatPanelPCHandler = nil
  self.mIsFrontFlow = false
  self.mIsMainPanelFirstTab = false
  self.mAllowUseVoice = true
  self.mIsReconnectGameFlowChange = false
  self.mPresetAutoSendCooling = {}
  self.isMinorInLimitRegion = nil
  self.bPresetChatExchanged = false
end

-- Original source @ChatModule.lua, lines 43-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnInitModule]
ChatModule.OnInitModule = function(self)
  logframe("ChatModule:OnInitModule")
  self._localinterval = Module.Chat.Config.DEFAULTINTERVAL
  self._totalInterval = Module.Chat.Config.DEFAULTINTERVAL
  self._collegeInterval = Module.Chat.Config.DEFAULTINTERVAL
  self._collegeTotalInterval = Module.Chat.Config.DEFAULTINTERVAL
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self._OnTeammateJoined, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self._OnTeammateLeft, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtUpdateWorldInterval, self.UpdateWorldInterval, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtBlackList, self.RemovePlayerChatList, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtWorldChatRoomIdInvalid, self.UpdateRoomId, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtWorldChatRoomIdGetSuccess, self.UpdateSuccess, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtFriendListGetEnd, self.OnEvtFriendListGetEnd, self)
  self:AddListeners()
  if self.DFMGameChat then
    self.DFMGameChat.OnChatSendText:Clear()
    self.DFMGameChat.OnChatSendText:Add(CreateCPlusCallBack(self.OnChatSendText, self))
    self.DFMGameChat.OnChatSendPreset:Clear()
    self.DFMGameChat.OnChatSendPreset:Add(CreateCPlusCallBack(self.OnChatSendPreset, self))
  end
end

-- Original source @ChatModule.lua, lines 72-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:AddListeners]
ChatModule.AddListeners = function(self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnTmpRelayConnected, self._OnReconnectLoginOperate, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self._OnEvtStackUIChanged, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtUpdateCollegeInterval, self.UpdateCollegeInterval, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtCollegeChatRoomIdInvalid, self.UpdateCollegeRoomId, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtCollegeChatRoomIdGetSuccess, self.UpdateCollegeSuccess, self)
  if IsBuildRegionGlobal() or IsBuildRegionGA() then
    local gameLoginIns = UGameLogin.Get(GetGameInstance())
    if gameLoginIns then
      gameLoginIns.DfVoiceControlRetDelegate:Clear()
      gameLoginIns.DfVoiceControlRetDelegate:Add(self.OnGetVoiceControlStatus, self)
    end
  end
end

-- Original source @ChatModule.lua, lines 90-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:_OnReconnectLoginOperate]
ChatModule.OnReconnectLoginOperate = function(self)
  self.mIsReconnectGameFlowChange = true
  Server.FrontEndChatServer:AfterReconnectSucceed()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  self:OnGameFlowChangeEnter(curGameFlow)
  self.mIsReconnectGameFlowChange = false
end

-- Original source @ChatModule.lua, lines 98-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:_OnEvtStackUIChanged]
ChatModule.OnEvtStackUIChanged = function(self, UINavId, eStackAction)
  if IsHD() then
    self:OnStackUIChatStateSwitch(UINavId, eStackAction)
  end
end

-- Original source @ChatModule.lua, lines 111-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnDestroyModule]
ChatModule.OnDestroyModule = function(self)
  logframe("ChatModule:OnDestroyModule")
  self:RemoveAllLuaEvent()
  self:RemoveTimerHandle()
  self:RemoveCollegeTimerHandle()
end

-- Original source @ChatModule.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:RemoveTimerHandle]
ChatModule.RemoveTimerHandle = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @ChatModule.lua, lines 126-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:RemoveCollegeTimerHandle]
ChatModule.RemoveCollegeTimerHandle = function(self)
  if self._collegeTimerHandle then
    self._collegeTimerHandle:Release()
    self._collegeTimerHandle = nil
  end
end

-- Original source @ChatModule.lua, lines 133-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnGameFlowChangeEnter]
ChatModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall or self:IsToSafeHouseOrLobby(gameFlowType) then
    self:InitHallContent()
    self:TriggerUIRemoteToolActivate()
  end
  if gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby then
    self:ReqVoiceAuthorityScnLimit()
  end
  self:ExecuteFrontInitIfNeed(gameFlowType)
  self:ExecuteExitGameInitIfNeed(gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    Server.FrontEndChatServer:ResetRoomId()
    Server.FrontEndChatServer:ReqInitServerData()
    self:UpdateCurRecruitDataCache()
  else
    self:RemoveTimerHandle()
    self:RemoveCollegeTimerHandle()
  end
  if gameFlowType == EGameFlowStageType.Lobby then
    self.bIsBattleField = true
  else
    self.bIsBattleField = false
  end
  self._worldChatForbid = false
  if self._collegeChatForbid == nil then
    self._collegeChatForbid = false
  end
end

-- Original source @ChatModule.lua, lines 173-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:TriggerUIRemoteToolActivate]
ChatModule.TriggerUIRemoteToolActivate = function(self)
  if VersionUtil.IsShipping() then
    return
  end
  local UDFRemoteNetManager = import("DFRemoteNetManager")
  if not UDFRemoteNetManager or not UDFRemoteNetManager.Get then
    return
  end
  local UDFRemoteNetManagerIns = UDFRemoteNetManager.Get(GetGameInstance())
  if UDFRemoteNetManagerIns then
    UDFRemoteNetManagerIns.PlayerUserId = tostring(ULuautils.GetUInt64String(Server.AccountServer:GetPlayerId()))
    local nickName = Server.SDKInfoServer:GetUserName()
    UDFRemoteNetManagerIns.PlayerNickName = nickName
  end
end

-- Original source @ChatModule.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:IsInBattleField]
ChatModule.IsInBattleField = function(self)
  return self.bIsBattleField
end

-- Original source @ChatModule.lua, lines 196-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnChatSendText]
ChatModule.OnChatSendText = function(self, Nick, ChatType, Content)
  logframe("ChatModule:OnChatSendText", Nick, ChatType, Content)
  local dsRoomId = Server.MatchServer:GetDsRoomId()
  Server.ChatServer:SendChat(dsRoomId, ChatType, ChatMsgType.Str, Content, nil, Nick, 1)
  if IsInEditor() then
    Module.CommonTips:ShowSimpleTip("Editor发送聊天文本:" .. Content)
  end
end

-- Original source @ChatModule.lua, lines 205-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnChatSendPreset]
ChatModule.OnChatSendPreset = function(self, Nick, ChatType, PresetId, ExtraParams)
  logframe("ChatModule:OnChatSendPreset", Nick, ChatType, PresetId)
  local dsRoomId = Server.MatchServer:GetDsRoomId()
  local params = {10}
  for _, param in ipairs(ExtraParams) do
    table.insert(params, param)
  end
  if self:IsPresetAutoCooling(params, PresetId) then
    return
  end
  Server.ChatServer:SendChatPreset(dsRoomId, ChatType, PresetId, Nick, params, 4)
  if IsInEditor() then
    Module.CommonTips:ShowSimpleTip("Editor发送聊天Preset Id:" .. PresetId)
  end
end

-- Original source @ChatModule.lua, lines 221-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:IsPresetAutoCooling]
ChatModule.IsPresetAutoCooling = function(self, params, presetID)
  if #params <= 0 or params[1] ~= 10 then
    return false
  end
  local tableID = params[1]
  local presetChatTableValue = ChatLogic.LazyGetPresetChatDatatable()
  if not presetChatTableValue[tableID] or not presetChatTableValue[tableID][presetID] then
    return false
  end
  local configData = presetChatTableValue[tableID][presetID]
  if configData.ChatCD then
    local curTime = TimeUtil.GetCurrentTime()
    if not curTime then
      return false
    end
    local standardInterval = configData.ChatCD
    if self.mPresetAutoSendCooling[presetID] and standardInterval > curTime - self.mPresetAutoSendCooling[presetID] then
      return true
    end
    self.mPresetAutoSendCooling[presetID] = curTime
  end
  return false
end

-- Original source @ChatModule.lua, lines 253-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ChatWithPlayer]
ChatModule.ChatWithPlayer = function(self, playerInfo)
  playerInfo = self:GetPlayerInfoCompatible(playerInfo)
  local playerId = playerInfo.player_id
  if not self:InPrivateChannelChatCheck(playerId) then
    return
  end
  if self:InPrivateChannelChatSomebody(playerInfo) then
    return
  end
  self:OtherLogicTriggerChatSomebody(playerInfo, true)
end

-- Original source @ChatModule.lua, lines 270-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:AppointFriend]
ChatModule.AppointFriend = function(self, playerId)
  local playerInfo = self:GetPlayerInfoCompatible(playerId)
  playerId = playerInfo.player_id
  if not self:InPrivateChannelChatCheck(playerId, true) then
    return
  end

  local function fCallBack()
    if self:InPrivateChannelChatSomebody(playerInfo) then
      return
    end
    self:OtherLogicTriggerChatSomebody(playerInfo)
  end

  Server.FrontEndChatServer:AddNewAppointment(playerId, CreateCallBack(fCallBack, self))
end

-- Original source @ChatModule.lua, lines 293-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:GetPlayerInfoCompatible]
ChatModule.GetPlayerInfoCompatible = function(self, playerInfo)
  local getPlayerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(playerInfo)
  if type(playerInfo) == "table" and getPlayerInfo == nil then
    return playerInfo
  end
  return getPlayerInfo
end

-- Original source @ChatModule.lua, lines 302-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:InPrivateChannelChatCheck]
ChatModule.InPrivateChannelChatCheck = function(self, playerId, isAppoint)
  isAppoint = setdefault(isAppoint, false)
  if isAppoint and not Module.Friend:CheckIsFriend(playerId) then
    if isAppoint then
      logwarning("%s is not Friend,Can not Appoint", playerId)
    end
    return false
  end
  if Module.Friend:CheckIsBlack(playerId) then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.CannotPrivateChat)
    return false
  end
  return true
end

-- Original source @ChatModule.lua, lines 320-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:InPrivateChannelChatSomebody]
ChatModule.InPrivateChannelChatSomebody = function(self, playerInfo)
  if IsHD() then
    return false
  end
  if Module.Mail:GetSocialMainUIins() and (Module.Chat.Field:GetChannel() == ChatChannelType.PrivateChatFriend or Module.Chat.Field:GetChannel() == ChatChannelType.PrivateChatStanger) then
    local lastChatplayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
    if lastChatplayerInfo and lastChatplayerInfo.player_id == playerInfo.player_id then
      return true
    elseif lastChatplayerInfo then
      Module.Chat.Config.evtLastChatFriendSelectedNo:Invoke(lastChatplayerInfo.player_id)
    end
    Server.FrontEndChatServer:SetChatPlayerInfo({
      player_id = playerInfo.player_id
    })
    return true
  end
  return false
end

-- Original source @ChatModule.lua, lines 344-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OtherLogicTriggerChatSomebody]
ChatModule.OtherLogicTriggerChatSomebody = function(self, playerInfo, addStrangerInfo)
  addStrangerInfo = setdefault(addStrangerInfo, false)
  if IsHD() then
    Server.FrontEndChatServer:SetChatPlayerInfo(playerInfo, true)
    Module.Chat.Config.evtOtherLogicTriggerChatPC:Invoke()
  else
    Module.Chat.Field:SetNeedChatPlayerInfo({
      player_id = playerInfo.player_id
    })
    if addStrangerInfo and not Module.Friend:CheckIsFriend(playerInfo.player_id) then
      Server.FrontEndChatServer:AddStrangerInfo(playerInfo)
    end
    Module.Mail:ShowPrivateChatPanel()
    Module.Social:CloseTeamPanel()
  end
end

-- Original source @ChatModule.lua, lines 362-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:GetLastChatChannel]
ChatModule.GetLastChatChannel = function(self)
  return Module.Chat.Field:GetLastChatChannel()
end

-- Original source @ChatModule.lua, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:SetChannel]
ChatModule.SetChannel = function(self, channel)
  return Module.Chat.Field:SetChannel(channel)
end

-- Original source @ChatModule.lua, lines 371-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:SyncChatDataFromeServer]
ChatModule.SyncChatDataFromeServer = function(self, bForce)
  if bForce or os.time() - self._lastSyncTime > 30.0 then
    self._lastSyncTime = os.time()
    Server.FrontEndChatServer:SyncServerData()
  end
end

-- Original source @ChatModule.lua, lines 379-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:StartReqWorldChat]
ChatModule.StartReqWorldChat = function(self, panel)
  local intervalChange = Module.Chat.Field:AddWChatRefPanel(panel)
  self._localinterval = Module.Chat.Field:GetWorldInterval()
  if not self._timerHandle then
    self._timerHandle = Timer:NewIns(self._localinterval, 0)
    self._timerHandle:AddListener(self.ReqWorldChannelChat, self)
    self._timerHandle:Start()
  elseif intervalChange then
    self:UpdateWorldInterval(0)
  end
  loginfo("ChatModule Start ReqWorldChat cur ref num:", Module.Chat.Field:GetWChatRefNumber())
end

-- Original source @ChatModule.lua, lines 393-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:StopReqWorldChat]
ChatModule.StopReqWorldChat = function(self, panel)
  local intervalChange = Module.Chat.Field:RemoveWChatRefPanel(panel)
  self._localinterval = Module.Chat.Field:GetWorldInterval()
  loginfo("ChatModule try Stop ReqWorldChat cur ref num:", Module.Chat.Field:GetWChatRefNumber())
  if Module.Chat.Field:GetWChatRefNumber() <= 0 then
    if self._timerHandle then
      self:RemoveTimerHandle()
      loginfo("ChatModule try Stop ReqWorldChat Success!")
    end
  elseif intervalChange then
    self:UpdateWorldInterval(0)
  end
end

-- Original source @ChatModule.lua, lines 409-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:UpdateWorldInterval]
ChatModule.UpdateWorldInterval = function(self, serverInterval)
  local interval = serverInterval + self._localinterval
  if interval ~= self._totalInterval then
    self:RemoveTimerHandle()
    self._timerHandle = Timer:NewIns(interval, 0)
    self._timerHandle:AddListener(self.ReqWorldChannelChat, self)
    local lastReqWorldTime = Server.FrontEndChatServer:GetLastReqWorldTime()
    local delayTime = interval - (os.time() - lastReqWorldTime)
    if delayTime <= 0 then
      self._timerHandle:Start()
    else
      Timer.DelayCall(delayTime, function()
        if self._timerHandle then
          self._timerHandle:Start()
        end
      end)
    end
    self._totalInterval = interval
  end
end

-- Original source @ChatModule.lua, lines 432-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:SetWorldChatRoomIdAndKey]
ChatModule.SetWorldChatRoomIdAndKey = function(self, roomId)
  Server.FrontEndChatServer:ChangeRoomIdAndKey(roomId)
end

-- Original source @ChatModule.lua, lines 437-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:StartReqCollegeChat]
ChatModule.StartReqCollegeChat = function(self, panel)
  local intervalChange = Module.Chat.Field:AddSChatRefPanel(panel)
  self._collegeInterval = Module.Chat.Field:GetCollegeInterval()
  if not self._collegeTimerHandle then
    self._collegeTimerHandle = Timer:NewIns(self._collegeInterval, 0)
    self._collegeTimerHandle:AddListener(self.ReqCollegeChannelChat, self)
    self._collegeTimerHandle:Start()
  elseif intervalChange then
    self:UpdateCollegeInterval(0)
  end
  loginfo("ChatModule Start ReqCollegeChat cur ref num:", Module.Chat.Field:GetSChatRefNumber())
end

-- Original source @ChatModule.lua, lines 451-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:StopReqCollegeChat]
ChatModule.StopReqCollegeChat = function(self, panel)
  local intervalChange = Module.Chat.Field:RemoveSChatRefPanel(panel)
  self._collegeInterval = Module.Chat.Field:GetCollegeInterval()
  loginfo("ChatModule try Stop ReqCollegeChat cur ref num:", Module.Chat.Field:GetSChatRefNumber())
  if Module.Chat.Field:GetSChatRefNumber() <= 0 then
    if self._collegeTimerHandle then
      self:RemoveCollegeTimerHandle()
      loginfo("ChatModule try Stop ReqCollegeChat Success!")
    end
  elseif intervalChange then
    self:UpdateCollegeInterval(0)
  end
end

-- Original source @ChatModule.lua, lines 467-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:UpdateCollegeInterval]
ChatModule.UpdateCollegeInterval = function(self, serverInterval)
  local interval = serverInterval + self._collegeInterval
  if interval ~= self._collegeTotalInterval then
    self:RemoveCollegeTimerHandle()
    self._collegeTimerHandle = Timer:NewIns(interval, 0)
    self._collegeTimerHandle:AddListener(self.ReqCollegeChannelChat, self)
    local lastReqCollegeTime = Server.FrontEndChatServer:GetLastReqCollegeTime()
    local delayTime = interval - (os.time() - lastReqCollegeTime)
    if delayTime <= 0 then
      self._collegeTimerHandle:Start()
    else
      Timer.DelayCall(delayTime, function()
        if self._collegeTimerHandle then
          self._collegeTimerHandle:Start()
        end
      end)
    end
    self._collegeTotalInterval = interval
  end
end

-- Original source @ChatModule.lua, lines 490-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:CombineTextAndEmoji]
ChatModule.CombineTextAndEmoji = function(self, chatMsg, isSocialButton)
  isSocialButton = setdefault(isSocialButton, false)
  return ChatLogic.CombineTextAndEmoji(chatMsg, nil, nil, isSocialButton)
end

-- Original source @ChatModule.lua, lines 496-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OpenChatSettingPanel]
ChatModule.OpenChatSettingPanel = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.ChatSetting, nil, nil)
end

-- Original source @ChatModule.lua, lines 500-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:SetPresetChatIschanged]
ChatModule.SetPresetChatIschanged = function(self, bChanged)
  self.bPresetChatExchanged = bChanged
end

-- Original source @ChatModule.lua, lines 504-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:GetPresetChatIschanged]
ChatModule.GetPresetChatIschanged = function(self)
  return self.bPresetChatExchanged
end

-- Original source @ChatModule.lua, lines 509-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:RemovePlayerChatList]
ChatModule.RemovePlayerChatList = function(self, blackList)
  for _, info in ipairs(blackList) do
    Server.FrontEndChatServer:RemovePlayerChatList(info.player_id)
  end
  Module.Chat.Field.PrivateMsgViewModel:RemoveCacheIdsForBlackList_PC(blackList)
end

-- Original source @ChatModule.lua, lines 519-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:_OnTeammateJoined]
ChatModule.OnTeammateJoined = function(self, playerId)
  if playerId == Server.AccountServer:GetPlayerId() then
    return
  end
  local TeammateInfo = Server.TeamServer:FindMember(playerId)
  local text = Module.Chat.Config.Loc.PlayerJoinTeam
  Server.FrontEndChatServer:TeammateChange(playerId, text, TeammateInfo.PlayerName)
end

-- Original source @ChatModule.lua, lines 528-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:_OnTeammateLeft]
ChatModule.OnTeammateLeft = function(self, playerId, nickName)
  if playerId == Server.AccountServer:GetPlayerId() then
    return
  end
  local text = Module.Chat.Config.Loc.PlayerExitTeam
  Server.FrontEndChatServer:TeammateChange(playerId, text, nickName)
end

-- Original source @ChatModule.lua, lines 536-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ReqWorldChannelChat]
ChatModule.ReqWorldChannelChat = function(self)
  if self._worldChatForbid then
    self:RemoveTimerHandle()
    logerror("ChatModule World ChatForbid Stop because roomid invalid")
    return
  end
  if self._roomIdRetrying then
    return
  end

  local function onChatListRes(msg_list, interval)
    self:UpdateWorldInterval(interval)
  end

  Server.FrontEndChatServer:ReqWorldChannelChatList(onChatListRes)
end

-- Original source @ChatModule.lua, lines 554-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ReqCollegeChannelChat]
ChatModule.ReqCollegeChannelChat = function(self)
  if self._collegeChatForbid then
    self:RemoveCollegeTimerHandle()
    logerror("ChatModule College ChatForbid Stop because roomid invalid")
    return
  end
  if self._collegeRoomIdRetrying then
    return
  end

  local function onChatListRes(msg_list, interval)
    self:UpdateCollegeInterval(interval)
  end

  Server.FrontEndChatServer:ReqCollegeChannelChatList(onChatListRes)
end

-- Original source @ChatModule.lua, lines 576-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:UpdateRoomId]
ChatModule.UpdateRoomId = function(self)
  if self._roomIdRetrying then
    return
  end
  if self._worldChatForbid then
    loginfo("ChatModule: UpdateRoomId can not update because worldChatForbid")
    return
  end
  self:ReleaseRoomIdHandle()
  self._tryGetCount = 0
  self._RoomIdtimerHandle = Timer:NewIns(3, 5)
  self._RoomIdtimerHandle:AddListener(self.TryGetRoomId, self)
  self._RoomIdtimerHandle:Start()
  self._roomIdRetrying = true
end

-- Original source @ChatModule.lua, lines 598-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:UpdateCollegeRoomId]
ChatModule.UpdateCollegeRoomId = function(self)
  self._collegeChatForbid = true
end

-- Original source @ChatModule.lua, lines 622-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:UpdateSuccess]
ChatModule.UpdateSuccess = function(self)
  loginfo("ChatModule: Update roomId Success")
  self:ReleaseRoomIdHandle()
  self._roomIdRetrying = false
end

-- Original source @ChatModule.lua, lines 628-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:UpdateCollegeSuccess]
ChatModule.UpdateCollegeSuccess = function(self)
  loginfo("ChatModule: Update roomId Success")
  self:ReleaseCollegeRoomIdHandle()
  self._collegeRoomIdRetrying = false
end

-- Original source @ChatModule.lua, lines 634-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnEvtFriendListGetEnd]
ChatModule.OnEvtFriendListGetEnd = function(self)
  if not Server or not Server.FrontEndChatServer then
    return
  end
  if not Server.FrontEndChatServer.GetChangedFriendListByCompare or not Server.FrontEndChatServer.ReqFriendInfoList then
    return
  end
  local oldFriendList = Module.Chat.Field.PrivateViewModel:GetFriendList()
  local result, addedList, removedList = Server.FrontEndChatServer:GetChangedFriendListByCompare(oldFriendList)
  if result then
    Module.Chat.Field.PrivateViewModel:OnUpdateFriendList(addedList, removedList)
  end
  Server.FrontEndChatServer:ReqFriendInfoList()
end

-- Original source @ChatModule.lua, lines 653-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ReleaseRoomIdHandle]
ChatModule.ReleaseRoomIdHandle = function(self)
  if self._RoomIdtimerHandle then
    self._RoomIdtimerHandle:Release()
    self._RoomIdtimerHandle = nil
  end
end

-- Original source @ChatModule.lua, lines 660-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ReleaseCollegeRoomIdHandle]
ChatModule.ReleaseCollegeRoomIdHandle = function(self)
  if self._collegeRoomIdtimerHandle then
    self._collegeRoomIdtimerHandle:Release()
    self._collegeRoomIdtimerHandle = nil
  end
end

-- Original source @ChatModule.lua, lines 667-676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:TryGetRoomId]
ChatModule.TryGetRoomId = function(self)
  loginfo("ChatModule: TryGetRoomId")
  Server.FrontEndChatServer:ReqWorldRoomId()
  self._tryGetCount = self._tryGetCount + 1
  if self._tryGetCount >= 5 then
    self:ReleaseRoomIdHandle()
    Timer.DelayCall(self._retryTimeBase, self.TrySlowGetRoomId, self, 1)
  end
end

-- Original source @ChatModule.lua, lines 678-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:TrySlowGetRoomId]
ChatModule.TrySlowGetRoomId = function(self, times)
  loginfo("ChatModule: TrySlowGetRoomId times", times)
  if Server.FrontEndChatServer:IsRoomIdValid() then
    self._roomIdRetrying = false
    return
  end
  if 10 < times then
    self._worldChatForbid = true
    self._roomIdRetrying = false
    loginfo("ChatModule: Forbid world chat after Final Retry Get RoomId")
    return
  end
  Server.FrontEndChatServer:ReqWorldRoomId()
  Timer.DelayCall(times * 1.5 * self._retryTimeBase, self.TrySlowGetRoomId, self, times + 1)
end

-- Original source @ChatModule.lua, lines 696-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:TryGetCollegeRoomId]
ChatModule.TryGetCollegeRoomId = function(self)
  loginfo("ChatModule: TryGetCollegeRoomId")
  Server.FrontEndChatServer:ReqCollegeRoomId()
  if self._collegetryGetCount == nil then
    self._collegetryGetCount = 0
  end
  self._collegetryGetCount = self._collegetryGetCount + 1
  if self._collegetryGetCount >= 5 then
    self:ReleaseCollegeRoomIdHandle()
    Timer.DelayCall(self._collegeRetryTimeBase, self.TrySlowGetCollegeRoomId, self, 1)
  end
end

-- Original source @ChatModule.lua, lines 711-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:TrySlowGetCollegeRoomId]
ChatModule.TrySlowGetCollegeRoomId = function(self, times)
  loginfo("ChatModule: TrySlowGetCollegeRoomId times", times)
  if Server.FrontEndChatServer:IsCollegeRoomIdValid() then
    self._collegeRoomIdRetrying = false
    return
  end
  if 10 < times then
    self._collegeChatForbid = true
    self._collegeRoomIdRetrying = false
    loginfo("ChatModule: Forbid college chat after Final Retry Get RoomId")
    return
  end
  Server.FrontEndChatServer:ReqCollegeRoomId()
  Timer.DelayCall(times * 1.5 * self._collegeRetryTimeBase, self.TrySlowGetCollegeRoomId, self, times + 1)
end

-- Original source @ChatModule.lua, lines 730-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:SpeakingDurationChange]
ChatModule.SpeakingDurationChange = function(self, isSpeaking)
  if isSpeaking == true then
    self._voiceStartTime = os.time()
  else
    self._voiceDurationTime = self._voiceDurationTime + os.time() - _voiceStartTime()
    self._voiceStartTime = 0
  end
end

-- Original source @ChatModule.lua, lines 740-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:SendVoiceStates]
ChatModule.SendVoiceStates = function(self)
  local micbuttonType = Module.GVoice:GetMicrophoneButtonType()
  local states = 0
  if micbuttonType ~= self.micbuttonType then
    states = 3
  elseif micbuttonType == 1 or micbuttonType == 3 then
    states = 1
  elseif micbuttonType == 2 or micbuttonType == 4 then
    states = 2
  else
    states = 0
  end
  self:OnSendVoiceLen(states, self._voiceDurationTime)
end

-- Original source @ChatModule.lua, lines 757-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnSendVoiceLen]
ChatModule.OnSendVoiceLen = function(self, micState, duration)
  local tglog = pb.DSChatRealTimeVoiceFlow:New()
  tglog.MicState = micState
  tglog.VoiceDuration = duration
  LogAnalysisTool.AddTglog(tglog)
end

-- Original source @ChatModule.lua, lines 771-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:BuildLocalPlayerInfo]
ChatModule.BuildLocalPlayerInfo = function(self)
  local playerSimpleInfo = {
    player_id = Server.AccountServer:GetPlayerId(),
    nick_name = Server.RoleInfoServer.nickName,
    pic_url = Server.RoleInfoServer.picUrl,
    level = Server.RoleInfoServer.accountLevel,
    season_lvl = Server.RoleInfoServer.seasonLevel,
    gender = Server.RoleInfoServer.gender,
    safehouse_degree = 0,
    sol_rank_attended = Server.RankingServer:GetHasAttended(),
    sol_rank_score = Server.RankingServer:GetRankScore(),
    mp_rank_attended = Server.TournamentServer:GetHasAttended(),
    mp_rank_score = Server.TournamentServer:GetRankScore()
  }
  return playerSimpleInfo
end

-- Original source @ChatModule.lua, lines 789-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:InitHallContent]
ChatModule.InitHallContent = function(self)
  if IsHD() then
    self:InitMultiAndLessUIConfig()
  end
end

-- Original source @ChatModule.lua, lines 799-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ExecuteFrontInitIfNeed]
ChatModule.ExecuteFrontInitIfNeed = function(self, gameFlowType)
  self:ExecuteFrontPreInitIfNeed(gameFlowType)
  if self:StaticIsFrontFlow(gameFlowType) then
    if IsHD() and not self.mIsReconnectGameFlowChange then
      if gameFlowType == EGameFlowStageType.LobbyBHD or self:IsToLobbyBHD(gameFlowType) then
        if not IsConsole() then
          Module.LobbyBHD:ShowChatPanel()
        end
        self.mChatPanelPCHandler = Module.LobbyBHD.Field:GetChatPanelHandle()
        return
      end
      if Server.SDKInfoServer:GetShouldBlockGAMinorChat() then
        self.mChatPanelPCHandler = nil
      else
        self.mChatPanelPCHandler = Facade.UIManager:AsyncShowUI(UIName2ID.FrontChatMainPanel_PC)
      end
    end
  else
    if not self:StaticIsPreFrontFlow(gameFlowType) then
      self:RemoveFrontModeContent()
    end
    self:RemoveFrontChatMainUI_PC()
  end
end

-- Original source @ChatModule.lua, lines 829-834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:RemoveFrontChatMainUI_PC]
ChatModule.RemoveFrontChatMainUI_PC = function(self)
  if self.mChatPanelPCHandler then
    Facade.UIManager:CloseUIByHandle(self.mChatPanelPCHandler)
    self.mChatPanelPCHandler = nil
  end
end

-- Original source @ChatModule.lua, lines 839-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ExecuteFrontPreInitIfNeed]
ChatModule.ExecuteFrontPreInitIfNeed = function(self, gameFlowType)
  if self:StaticIsPreFrontFlow(gameFlowType) then
    self:RemoveFrontModeContent()
    self:InitPreFrontModeContent()
  end
end

-- Original source @ChatModule.lua, lines 848-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:StaticIsPreFrontFlow]
ChatModule.StaticIsPreFrontFlow = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHallToLobby or gameFlowType == EGameFlowStageType.ModeHallToSafeHouse or gameFlowType == EGameFlowStageType.ModeHallToLobbySOLChallenge then
    return true
  end
  if self:IsToSafeHouseOrLobby(gameFlowType) then
    return true
  end
  if self:IsToLobbyBHD(gameFlowType) then
    return true
  end
  if self:IsExitGameFlow(gameFlowType) then
    return true
  end
  return false
end

-- Original source @ChatModule.lua, lines 868-881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:IsToSafeHouseOrLobby]
ChatModule.IsToSafeHouseOrLobby = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.LoginToLobby or gameFlowType == EGameFlowStageType.LoginToBattleField or gameFlowType == EGameFlowStageType.LoginToSafeHouse then
    return true
  end
  if gameFlowType == EGameFlowStageType.BattleFieldToSafeHouse or gameFlowType == EGameFlowStageType.SafeHouseToBattleField then
    return true
  end
  return false
end

-- Original source @ChatModule.lua, lines 883-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:IsToLobbyBHD]
ChatModule.IsToLobbyBHD = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHallToLobbyBHD or gameFlowType == EGameFlowStageType.GameToLobbyBHD or gameFlowType == EGameFlowStageType.LoginToLobbyBHD then
    return true
  end
  if gameFlowType == EGameFlowStageType.LobbyBHDToLobby or gameFlowType == EGameFlowStageType.LobbyBHDToSafeHouse then
    return true
  end
  return false
end

-- Original source @ChatModule.lua, lines 897-902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:StaticIsFrontFlow]
ChatModule.StaticIsFrontFlow = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.LobbyBHD then
    return true
  end
  return false
end

-- Original source @ChatModule.lua, lines 904-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:InitPreFrontModeContent]
ChatModule.InitPreFrontModeContent = function(self)
  if IsHD() then
    self.mIsFrontFlow = true
  end
end

-- Original source @ChatModule.lua, lines 910-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:RemoveFrontModeContent]
ChatModule.RemoveFrontModeContent = function(self)
  self.mIsFrontFlow = false
  local frontChatState = Module.Chat.Field:GetChatState_PC()
  if frontChatState then
    frontChatState:RemoveAllElementExceptDefault()
  end
end

-- Original source @ChatModule.lua, lines 918-926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:UpdateCurRecruitDataCache]
ChatModule.UpdateCurRecruitDataCache = function(self)
  if Module.Chat.Field.MultiViewModel and Module.Chat.Field.MultiViewModel.OnChatShouldUpdateRecruitePC then
    Module.Chat.Field.MultiViewModel:OnChatShouldUpdateRecruitePC()
  end
  if Module.Chat.Field.RecruitViewModel and Module.Chat.Field.RecruitViewModel.OnChatShouldUpdateRecruitePC then
    Module.Chat.Field.RecruitViewModel:OnChatShouldUpdateRecruitePC()
  end
end

-- Original source @ChatModule.lua, lines 932-938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ExecuteExitGameInitIfNeed]
ChatModule.ExecuteExitGameInitIfNeed = function(self, gameFlowType)
  if not self:IsExitGameFlow(gameFlowType) then
    return
  end
  self.mPresetAutoSendCooling = {}
end

-- Original source @ChatModule.lua, lines 940-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:IsExitGameFlow]
ChatModule.IsExitGameFlow = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
    return true
  end
  return false
end

-- Original source @ChatModule.lua, lines 951-958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ReqVoiceAuthorityScnLimit]
ChatModule.ReqVoiceAuthorityScnLimit = function(self)
  local function OnCallback(canUse)
    self.mAllowUseVoice = canUse
    
    self:InitVoiceAuthorityState()
  end

  Server.FrontEndChatServer:ReqTSSPlayerQueryScnLimitReq(OnCallback)
end

-- Original source @ChatModule.lua, lines 961-971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:InitVoiceAuthorityState]
ChatModule.InitVoiceAuthorityState = function(self)
  if IsHD() and not self.mAllowUseVoice then
    local value = EMicrophoneButtonType.Close
    Module.SystemSetting:SetDataByIDHD("MicrophoneButtonType", value, false)
  else
  end
end

-- Original source @ChatModule.lua, lines 974-981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:AllowVoiceUse]
ChatModule.AllowVoiceUse = function(self, triggerTips)
  triggerTips = setdefault(triggerTips, true)
  if triggerTips and not self.mAllowUseVoice then
    LuaGlobalEvents.evtServerShowCreditTip:Invoke(Module.SystemSetting.Config.EXinyongType.ChatLimit)
  end
  return self.mAllowUseVoice
end

-- Original source @ChatModule.lua, lines 987-1006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnSubStageChangeEnter]
ChatModule.OnSubStageChangeEnter = function(self, enterSubStageType)
  if enterSubStageType == ESubStage.SafeHouse3D then
    if IsHD() then
      self:OnStackUIChatStateSwitch("ChatModuleSafeHouse3D", EStackAction.Push)
    end
    Module.Chat.Field:SetSafehouse3DSignal(true)
  end
  if enterSubStageType == ESubStage.Range and IsHD() then
    self:OnStackUIChatStateSwitch("ChatModuleRange", EStackAction.Push)
  end
  if enterSubStageType == ESubStage.CollectionRoom and IsHD() then
    self:OnStackUIChatStateSwitch("ChatModuleCollectionRoom", EStackAction.Push)
  end
end

-- Original source @ChatModule.lua, lines 1008-1027.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnSubStageChangeLeave]
ChatModule.OnSubStageChangeLeave = function(self, leaveSubStageType)
  if leaveSubStageType == ESubStage.SafeHouse3D then
    if IsHD() then
      self:OnStackUIChatStateSwitch("ChatModuleSafeHouse3D", EStackAction.Pop)
    end
    Module.Chat.Field:SetSafehouse3DSignal(false)
  end
  if leaveSubStageType == ESubStage.Range and IsHD() then
    self:OnStackUIChatStateSwitch("ChatModuleRange", EStackAction.Pop)
  end
  if leaveSubStageType == ESubStage.CollectionRoom and IsHD() then
    self:OnStackUIChatStateSwitch("ChatModuleCollectionRoom", EStackAction.Pop)
  end
end

-- Original source @ChatModule.lua, lines 1032-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:InitMultiAndLessUIConfig]
ChatModule.InitMultiAndLessUIConfig = function(self)
  if self.mMultiAndLessUIConfig then
    return
  end
  self.mMultiAndLessUIConfig = {
    [UIName2ID.IrisWorldEntryMainPanel] = Module.Chat.Config.EFrontChatStatePC.MultiLine,
    [UIName2ID.AuctionMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.BlackSiteMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.GunsmithSOLInspectorMainUI] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.HeroMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.QuestMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.RankingMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.WarehouseMain] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.BattlefieldEntryMainPanel] = Module.Chat.Config.EFrontChatStatePC.MultiLine,
    [UIName2ID.BattleFieldPresetPanelHD] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.VehicleInspectorMainView] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.RoomMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.RoomMPMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.RecruitSocialPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.AssemblyHDMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.RankingListMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    ChatModuleSafeHouse3D = Module.Chat.Config.EFrontChatStatePC.MultiLine,
    [UIName2ID.TournamentMainPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.MossMainPanel] = Module.Chat.Config.EFrontChatStatePC.InVisibly,
    [UIName2ID.LobbyBHDMainPanel] = Module.Chat.Config.EFrontChatStatePC.InVisibly,
    [UIName2ID.LobbyBHDTeamPanel] = Module.Chat.Config.EFrontChatStatePC.MultiLine,
    [UIName2ID.LobbyBHDChapterPanel] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    [UIName2ID.ArmoryMainWindow] = Module.Chat.Config.EFrontChatStatePC.LessLine,
    ChatModuleRange = Module.Chat.Config.EFrontChatStatePC.InVisibly,
    [UIName2ID.LobbyBHDSystemSettingMainView] = Module.Chat.Config.EFrontChatStatePC.InVisibly,
    ChatModuleCollectionRoom = Module.Chat.Config.EFrontChatStatePC.InVisibly
  }
end

-- Original source @ChatModule.lua, lines 1073-1083.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnStackUIChatStateSwitch]
ChatModule.OnStackUIChatStateSwitch = function(self, UINavId, eStackAction)
  if not self.mIsFrontFlow then
    return
  end
  if eStackAction == EStackAction.Push then
    self:OnStackUIChatStateSwitchPush(UINavId)
  elseif eStackAction == EStackAction.Pop then
    self:OnStackUIChatStateSwitchPop(UINavId)
  end
end

-- Original source @ChatModule.lua, lines 1085-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnStackUIChatStateSwitchPush]
ChatModule.OnStackUIChatStateSwitchPush = function(self, UINavId)
  local isMainTab = UINavId == UIName2ID.IrisWorldEntryMainPanel or UINavId == UIName2ID.BattlefieldEntryMainPanel
  self:InitMultiAndLessUIConfig()
  local chatStateValue = self.mMultiAndLessUIConfig[UINavId] or Module.Chat.Config.EFrontChatStatePC.InVisibly
  Module.Chat.Field:SetLobbyMainPanelSignal(true, UINavId)
  if isMainTab then
    self:EnterMainPanelFirstTab(UINavId)
  else
    self:PushChatMainState(EUILayer.Stack, UINavId, chatStateValue)
  end
end

-- Original source @ChatModule.lua, lines 1100-1110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:OnStackUIChatStateSwitchPop]
ChatModule.OnStackUIChatStateSwitchPop = function(self, UINavId)
  local isMainTab = UINavId == UIName2ID.IrisWorldEntryMainPanel or UINavId == UIName2ID.BattlefieldEntryMainPanel
  Module.Chat.Field:SetLobbyMainPanelSignal(false, UINavId)
  if isMainTab then
    self:ExitMainPanelFirstTab(UINavId)
  else
    self:PopChatMainState(EUILayer.Stack, UINavId)
  end
end

-- Original source @ChatModule.lua, lines 1112-1121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:PushChatMainState]
ChatModule.PushChatMainState = function(self, UILayer, uniqueKey, stateValue)
  local frontChatState = Module.Chat.Field:GetChatState_PC()
  if frontChatState then
    frontChatState:Append(UILayer, uniqueKey, stateValue)
  end
  if self.mChatPanelPCHandler then
    self.mChatPanelPCHandler:AddPendingDo("PushChatMainState", stateValue)
  end
end

-- Original source @ChatModule.lua, lines 1123-1132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:PopChatMainState]
ChatModule.PopChatMainState = function(self, UILayer, uniqueKey)
  local frontChatState = Module.Chat.Field:GetChatState_PC()
  if frontChatState then
    frontChatState:Remove(UILayer, uniqueKey)
  end
  if self.mChatPanelPCHandler then
    self.mChatPanelPCHandler:AddPendingDo("PopChatMainState")
  end
end

-- Original source @ChatModule.lua, lines 1134-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:EnterMainPanelFirstTab]
ChatModule.EnterMainPanelFirstTab = function(self, uniqueKey)
  Module.Chat:PushChatMainState(EUILayer.Stack, uniqueKey, Module.Chat.Config.EFrontChatStatePC.MultiLine)
  self.mIsMainPanelFirstTab = true
end

-- Original source @ChatModule.lua, lines 1139-1142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ExitMainPanelFirstTab]
ChatModule.ExitMainPanelFirstTab = function(self, uniqueKey)
  self.mIsMainPanelFirstTab = false
  Module.Chat:PopChatMainState(EUILayer.Stack, uniqueKey)
end

-- Original source @ChatModule.lua, lines 1144-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:GetIsFrontFlow]
ChatModule.GetIsFrontFlow = function(self)
  return self.mIsFrontFlow
end

-- Original source @ChatModule.lua, lines 1148-1150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:GetIsFristTabInMainPanel]
ChatModule.GetIsFristTabInMainPanel = function(self)
  return self.mIsMainPanelFirstTab
end

-- Original source @ChatModule.lua, lines 1153-1155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:GetChannel]
ChatModule.GetChannel = function(self)
  return Module.Chat.Field:GetChannel()
end

-- Original source @ChatModule.lua, lines 1157-1160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:GetChatState_PC]
ChatModule.GetChatState_PC = function(self)
  local frontChatState = Module.Chat.Field:GetChatState_PC()
  return frontChatState
end

-- Original source @ChatModule.lua, lines 1163-1170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:CreateSettlementChat]
ChatModule.CreateSettlementChat = function(self)
  if IsHD() then
    self.mSettlementHandler = Facade.UIManager:AsyncShowUI(UIName2ID.MsgPanelTopTournament_PC)
  else
    self.mSettlementHandler = Facade.UIManager:AsyncShowUI(UIName2ID.MsgPanelTopTournament)
    self.mSettlementAutoHandler = Facade.UIManager:AsyncShowUI(UIName2ID.AutoMsg_TopTournament)
  end
end

-- Original source @ChatModule.lua, lines 1173-1183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:DestroySettlementChat]
ChatModule.DestroySettlementChat = function(self)
  if self.mSettlementHandler then
    Facade.UIManager:CloseUIByHandle(self.mSettlementHandler)
    self.mSettlementHandler = nil
  end
  if self.mSettlementAutoHandler then
    Facade.UIManager:CloseUIByHandle(self.mSettlementAutoHandler)
    self.mSettlementAutoHandler = nil
  end
end

-- Original source @ChatModule.lua, lines 1185-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:CheckIfMinorChatAllowed]
ChatModule.CheckIfMinorChatAllowed = function(self, bWithoutApplyAndTip)
  if IsBuildRegionGlobal() then
    local complianceInfo = Server.SDKInfoServer:GetINTLComplianceInfo()
    if complianceInfo ~= nil then
      self:SetVoiceControlStatus(complianceInfo)
    end
    if self.isMinorChatAllowed == nil then
      self.isMinorChatAllowed = true
      if Server.SDKInfoServer:GetPlayerAdultState() <= 0 then
        local dt = Facade.TableManager:GetTable("ChatMinorLimitRegion")
        if dt then
          local code = Server.SDKInfoServer:GetRegionNumericCode()
          if code == nil then
            self.isMinorChatAllowed = true
            Server.ChatServer:UpdateMinorChatControl(self.isMinorChatAllowed)
            return self.isMinorChatAllowed
          end
          local limitRegion = dt[code]
          if limitRegion == nil then
            loginfo("limitRegion == nil CheckIfMinorChatAllowed")
            self.isMinorChatAllowed = true
          else
            loginfo("CheckIfMinorChatAllowed regionNumericCode " .. code)
            if self.ChatControl == nil or self.ChatControl.VoiceControlStatus ~= 1 and self.ChatControl.VoiceControlStatus ~= 2 then
              loginfo("ChatModule.CheckIfMinorChatAllowed CheckIfMinorChatAllowed")
              self.isMinorChatAllowed = false
              if bWithoutApplyAndTip ~= true then
                UE.LevelInfiniteAPI.GetSocialFeatureStatus()
              else
                Server.ChatServer:UpdateMinorChatControl(true)
                return true
              end
            elseif self.ChatControl ~= nil and self.ChatControl.NeedVoiceControl == 1 and (self.ChatControl.VoiceControlStatus == 1 or self.ChatControl.VoiceControlStatus == 2) then
              local isAgreed = Facade.ConfigManager:GetBoolean("IsChatUnderageComplianceAgreed", false)
              if not isAgreed and bWithoutApplyAndTip ~= true then
                self.ShowCompliancePop()
              end
              self.isMinorChatAllowed = isAgreed
            end
          end
        end
      end
    elseif self.isMinorChatAllowed == false then
      if self.ChatControl ~= nil and self.ChatControl.NeedVoiceControl == 1 and (self.ChatControl.VoiceControlStatus == 1 or self.ChatControl.VoiceControlStatus == 2) then
        local isAgreed = Facade.ConfigManager:GetBoolean("IsChatUnderageComplianceAgreed", false)
        if not isAgreed and bWithoutApplyAndTip ~= true then
          self.ShowCompliancePop()
        end
        self.isMinorChatAllowed = isAgreed
      else
        loginfo("parent not agreed,ask for permission")
        if bWithoutApplyAndTip ~= true then
          UE.LevelInfiniteAPI.GetSocialFeatureStatus()
        else
          Server.ChatServer:UpdateMinorChatControl(true)
          return true
        end
      end
    end
    Server.ChatServer:UpdateMinorChatControl(self.isMinorChatAllowed)
    return self.isMinorChatAllowed
  elseif IsBuildRegionGA() then
    self.isMinorChatAllowed = not Server.SDKInfoServer:GetShouldBlockGAMinorChat()
    Server.ChatServer:UpdateMinorChatControl(self.isMinorChatAllowed)
    return self.isMinorChatAllowed
  else
    Server.ChatServer:UpdateMinorChatControl(true)
    return true
  end
end

-- Original source @ChatModule.lua, lines 1266-1284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:SetVoiceControlStatus]
ChatModule.SetVoiceControlStatus = function(self, ret)
  self.ChatControl = nil
  self.ChatControl = {}
  self.ChatControl.NeedVoiceControl = ret.needVoiceControl
  self.ChatControl.VoiceControlStatus = ret.voiceControlStatus
  loginfo("SetVoiceControlStatus ret.NeedVoiceControl:" .. ret.needVoiceControl)
  loginfo("SetVoiceControlStatus ret.VoiceControlStatus:" .. ret.voiceControlStatus)
  if self.ChatControl.NeedVoiceControl == 0 then
  elseif self.ChatControl.NeedVoiceControl == 1 and (self.ChatControl.VoiceControlStatus == 1 or self.ChatControl.VoiceControlStatus == 2) then
  else
    local isAgreed = Facade.ConfigManager:GetBoolean("IsChatUnderageComplianceAgreed", false)
    if isAgreed then
      Facade.ConfigManager:SetBoolean("IsChatUnderageComplianceAgreed", false)
      Facade.ConfigManager:Flush()
    end
  end
end

-- Original source @ChatModule.lua, lines 1322-1328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ShowCompliancePop]
ChatModule.ShowCompliancePop = function(self)
  loginfo("ChatModule ShowCompliancePop")
  if not Module.Chat.Field._wtCompliancePopHandle then
    Module.Chat.Field._wtCompliancePopHandle = Facade.UIManager:AsyncShowUI(UIName2ID.MicUnderageCompliancePop)
  end
end

-- Original source @ChatModule.lua, lines 1331-1335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:SetChatActivatedState]
ChatModule.SetChatActivatedState = function(self, bIsActivated)
  if Module.Chat.Field.bIsChatActivated ~= bIsActivated then
    Module.Chat.Field.bIsChatActivated = bIsActivated
  end
end

-- Original source @ChatModule.lua, lines 1337-1339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:IsChatInActivatedState]
ChatModule.IsChatInActivatedState = function(self)
  return Module.Chat.Field.bIsChatActivated
end

-- Original source @ChatModule.lua, lines 1341-1346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:IsInGameVoiceToTextListening]
ChatModule.IsInGameVoiceToTextListening = function(self)
  if not (Module.Chat and Module.Chat.Field) or not Module.Chat.Field.IsInGameVoiceToTextListening then
    return false
  end
  return Module.Chat.Field:IsInGameVoiceToTextListening()
end

-- Original source @ChatModule.lua, lines 1348-1370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.ChatModule][string:ConvinentSendWeaponCode]
ChatModule.ConvinentSendWeaponCode = function(self, weaponCodeStr, chatChannel)
  local msg = weaponCodeStr
  msg = ChatLogic.RemoveUnofficialEmojiStr(msg)
  if string.len(msg) == 0 then
    return false
  end
  if msg == "" or ChatLogic.InvalidMsgCheck(msg) then
    return false
  end
  local emojiList = {}
  if chatChannel == ChatChannelType.TeamChat then
    Server.FrontEndChatServer:ChatTeamSend(msg, emojiList)
    return true
  elseif chatChannel == ChatChannelType.WorldChat then
    Server.FrontEndChatServer:ChatWorldSend(msg, emojiList)
    return true
  end
  return false
end

return ChatModule
