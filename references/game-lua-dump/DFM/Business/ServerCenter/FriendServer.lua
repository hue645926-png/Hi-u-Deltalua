-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.FriendServer
-- Debug sources: @FriendServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FriendServer = {}

-- Original source @FriendServer.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendSectionList].<upvalue:log>
FriendServer.FetchFriendSectionList = function(...)
  loginfo("", "[FriendServer]", ...)
end

-- Original source @FriendServer.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendList].<upvalue:printtable>
FriendServer.FetchFriendList = function(t, prefix)
  log(prefix)
  logtable(t)
end

-- Original source @FriendServer.lua, lines 25-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:Ctor]
FriendServer.Ctor = function(self)
  self.Events = {
    evtFriendListGetEnd = LuaEvent:NewIns("FriendServer.evtFriendListGetEnd"),
    evtOnlinePlayerList = LuaEvent:NewIns("FriendServer.evtOnlinePlayerList"),
    evtRecommendFriendList = LuaEvent:NewIns("FriendServer.evtRecommendFriendList"),
    evtFindPlayerList = LuaEvent:NewIns("FriendServer.evtFindPlayerList"),
    evtApplyPlayerList = LuaEvent:NewIns("FriendServer.evtApplyPlayerList"),
    evtFriendList = LuaEvent:NewIns("FriendServer.evtFriendList"),
    evtFriendCoPlayerList = LuaEvent:NewIns("FriendServer.evtFriendCoPlayerList"),
    evtFriendSetTopStatusChanged = LuaEvent:NewIns("FriendServer.evtFriendSetTopStatusChanged"),
    evtFriendCreateRoom = LuaEvent:NewIns("FriendServer.evtFriendCreateRoom"),
    evtFetchRedDot = LuaEvent:NewIns("FriendServer.evtFetchRedDot"),
    evtFetchDynamicRedDot = LuaEvent:NewIns("FriendServer.evtFetchDynamicRedDot"),
    evtBlackList = LuaEvent:NewIns("FriendServer.evtBlackList"),
    evtRecentPlayerList = LuaEvent:NewIns("FriendServer.evtRecentPlayerList"),
    evtSendAddSucess = LuaEvent:NewIns("FriendServer.evtSendAddSucess"),
    evtAddRoomAllPlayer = LuaEvent:NewIns("FriendServer.evtAddRoomAllPlayer"),
    evtAddPlayerToBlackList = LuaEvent:NewIns("FriendServer.evtAddPlayerToBlackList"),
    evtFriendLishChange = LuaEvent:NewIns("FriendServer.evtFriendLishChange"),
    evtFriendListReqSucess = LuaEvent:NewIns("FriendServer.evtFriendListReqSucess"),
    evtDynamicSelectItemStatusChanged = LuaEvent:NewIns("FriendServer.evtDynamicSelectItemStatusChanged"),
    evtDynamicEditTextChanged = LuaEvent:NewIns("FriendServer.evtDynamicEditTextChanged"),
    evtDynamicListChange = LuaEvent:NewIns("FriendServer.evtDynamicListChange"),
    evtDynamicPraiseSuccess = LuaEvent:NewIns("FriendServer.evtDynamicPraiseSuccess"),
    evtDynamicPraiseFailed = LuaEvent:NewIns("FriendServer.evtDynamicPraiseFailed"),
    evtDynamicNewPraise = LuaEvent:NewIns("FriendServer.evtDynamicNewPraise"),
    evtDynamicSelfClose = LuaEvent:NewIns("FriendServer.evtDynamicSelfClose"),
    evtQQGroupHasAuthGroupResult = LuaEvent:NewIns("FriendServer.evtQQGroupHasAuthGroupResult"),
    evtQQGroupAuthURLResult = LuaEvent:NewIns("FriendServer.evtQQGroupAuthURLResult")
  }
  self.redDotNum = 0
  self.getGiftNum = 0
  self.friendIdHash = {}
  self.friendNickList = {}
  self.stateReqList = {}
  self.blackList = {}
  self.blackListData = {}
  self.recommendList = {}
  self.isInit = false
  self._lastStateBatchReqTime = 0
  if IsPS5Family() then
    self.platformBlockList = {}
  end
  self.FriendList = {}
  self.GameFriendList = {}
  self.OpenFriendList = {}
  self.DiscordFriendList = {}
  self.QQGroupFriendList = {}
  self.tempDiscordFriendList = {}
  self.gameFriendIdHash = {}
  self.EXinyongType = {ChatLimit = 0, AddFriendLimit = 1}
  self._shouldPrint = true
  self._canGetFriend = true
  self._maxTopNum = 4
  self._selfDynamicRawData = nil
  self._dynamicSettingKey = "FriendDynamic"
  self._dynamicSetting = {
    bIsAutoDynamic = true,
    bIsShowStrange = true,
    lastSelfDynamicTime = 0,
    lastInteractiveTime = 0
  }
  self._newInteractiveListRaw = {}
  self._dynamicDirty = false
  self._dynamicRedDotNum1 = 0
  self._dynamicRedDotNum2 = 0
  self.DynamicRefreshType = {
    All = 1,
    OnlyItemList = 2,
    OnlyInteractiveList = 3
  }
  self._dynamicServerTime = 0
  self._dynamicLocalTime = 0
  self.friendRollRegisterInfos = {}
end

-- Original source @FriendServer.lua, lines 116-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:OnInitServer]
FriendServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSFriendChangeNtf", self.OnCSFriendChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSFriendMomentLikeNtf", self.OnCSFriendMomentLikeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSFriendMomentNewUnlockNtf", self.OnCSFriendMomentNewUnlockNtf, self)
  if IsPS5Family() or IsXboxSeries() then
    local DFMPlatformFriendManager = UDFMPlatformFriendManager.Get(GetWorld())
    if DFMPlatformFriendManager then
      DFMPlatformFriendManager.OnReadPlatformFriendsCompleteDelegate:Add(self._OnReadPlatformFriendsComplete, self)
    end
  end
end

-- Original source @FriendServer.lua, lines 132-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:OnDestroyServer]
FriendServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  if IsPS5Family() or IsXboxSeries() then
    local DFMPlatformFriendManager = UDFMPlatformFriendManager.Get(GetWorld())
    if DFMPlatformFriendManager then
      DFMPlatformFriendManager.OnReadPlatformFriendsCompleteDelegate:Remove(self._OnReadPlatformFriendsComplete, self)
    end
  end
end

-- Original source @FriendServer.lua, lines 150-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchOnLineFriendNum]
FriendServer.FetchOnLineFriendNum = function(self, delayCall)
  local function OnCSFriendGetOnlineNumberRes(res)
    if res.result == 0 and delayCall then
      delayCall(res.online_friend_number)
    end
  end

  local req = pb.CSFriendGetOnlineNumberReq:New()
  req:Request(OnCSFriendGetOnlineNumberRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 163-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SetTimerEnd]
FriendServer.SetTimerEnd = function(self)
  self._canGetFriend = true
  self._friendTimer = nil
end

-- Original source @FriendServer.lua, lines 168-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetFriendDataByPanel]
FriendServer.GetFriendDataByPanel = function(self)
  if not self._canGetFriend then
    return
  end
  self._canGetFriend = false
  self._friendTimer = Timer:NewIns(30, 1)
  local timerCallback = CreateCallBack(self.SetTimerEnd, self)
  self._friendTimer:AddListener(timerCallback)
  self._friendTimer:Start()
  self:FetchFriendSectionList()
end

-- Original source @FriendServer.lua, lines 182-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendSectionList]
FriendServer.FetchFriendSectionList__L182_213 = function(self)
  self.friendNickList = {}
  self.friendIdHash = {}
  self.openFriendIdHash = {}
  self.gameFriendIdHash = {}
  self.QQGroupFriendIdHash = {}
  self.discordFriendIdHash = {}
  self.QQGroupFriendHash = {}
  self.FriendList = {}
  self.GameFriendList = {}
  self.OpenFriendList = {}
  self.DiscordFriendList = {}
  self.QQGroupFriendList = {}
  self:_FetchFriendSectionList(0)
  if IsPS5Family() or IsXboxSeries() then
    self:_FetchPlatformFriendSectionList()
  else
    if Module.Friend.Field:GetIsDiscordBinded() then
      self:SDKFetchDiscordFriendByServer(0)
    else
      self:_FetchOpenFriendSectionList(0)
    end
    if Server.SDKInfoServer:GetChannel() == EChannelType.kChannelQQ then
      self:_FetchQQGroupFriendSectionList(0)
    end
  end
  log("FriendServer:FetchFriendSectionList")
end

-- Original source @FriendServer.lua, lines 218-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_FetchFriendSectionList]
FriendServer.FetchFriendSectionList__L218_255 = function(self, pagIndex)
  local function OnCSFriendListRes(res)
    if res.result == 0 then
      if pagIndex == 0 and 0 < #self.GameFriendList then
        return
      end
      for _, friendInfo in ipairs(res.player_list) do
        local rankData = {}
        for _, info in ipairs(friendInfo.rank_player_aux_data) do
          rankData[info.rank_data_type] = info.score
        end
        friendInfo.rank_player_aux_data = rankData
        if self.friendIdHash[friendInfo.player_id] == nil then
          table.insert(self.FriendList, friendInfo)
        end
        table.insert(self.GameFriendList, friendInfo)
        self.friendNickList[friendInfo.nick_name] = friendInfo
        self.gameFriendIdHash[friendInfo.player_id] = friendInfo
        self.friendIdHash[friendInfo.player_id] = friendInfo
      end
      if res.total_page and pagIndex < res.total_page - 1 then
        loginfo("FriendServer:_FetchFriendSectionList", pagIndex)
        self:_FetchFriendSectionList(pagIndex + 1)
      else
        loginfo("FriendServer:_FetchFriendSectionList break", pagIndex)
        self._shouldPrint = false
        self.Events.evtFriendListGetEnd:Invoke()
        self.Events.evtFriendListReqSucess:Invoke(self.friendIdHash)
      end
    end
  end

  local req = pb.CSFriendListReq:New()
  req.page_index = pagIndex
  req.friend_type = FriendType.GameFriend
  req.should_print_tlog = self._shouldPrint
  req:Request(OnCSFriendListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 258-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_FetchOpenFriendSectionList]
FriendServer.FetchOpenFriendSectionList = function(self, pagIndex)
  local function OnCSFriendListRes(res)
    if res.result == 0 then
      if pagIndex == 0 and 0 < #self.OpenFriendList then
        return
      end
      for index, friendInfo in ipairs(res.player_list) do
        local rankData = {}
        for _, info in ipairs(friendInfo.rank_player_aux_data) do
          rankData[info.rank_data_type] = info.score
        end
        friendInfo.rank_player_aux_data = rankData
        if self.friendIdHash[friendInfo.player_id] == nil then
          table.insert(self.FriendList, friendInfo)
        end
        table.insert(self.OpenFriendList, friendInfo)
        self.friendNickList[friendInfo.nick_name] = friendInfo
        self.openFriendIdHash[friendInfo.player_id] = friendInfo
        self.friendIdHash[friendInfo.player_id] = friendInfo
      end
      if res.total_page and pagIndex < res.total_page - 1 then
        loginfo("FriendServer:_FetchOpenFriendSectionList", pagIndex)
        self:_FetchOpenFriendSectionList(pagIndex + 1)
      else
        self.Events.evtFriendListGetEnd:Invoke()
        loginfo("FriendServer:_FetchOpenFriendSectionList break", pagIndex)
      end
    end
  end

  local req = pb.CSFriendListReq:New()
  req.page_index = pagIndex
  req.friend_type = FriendType.OpenFriend
  req:Request(OnCSFriendListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 295-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_FetchQQGroupFriendSectionList]
FriendServer.FetchQQGroupFriendSectionList = function(self, pagIndex)
  local function OnCSFriendListRes(res)
    if res.result == 0 then
      if pagIndex == 0 and 0 < #self.QQGroupFriendList then
        return
      end
      for _, friendInfo in ipairs(res.player_list) do
        local rankData = {}
        for _, info in ipairs(friendInfo.rank_player_aux_data) do
          rankData[info.rank_data_type] = info.score
        end
        friendInfo.rank_player_aux_data = rankData
        if self.friendIdHash[friendInfo.player_id] == nil then
          table.insert(self.FriendList, friendInfo)
        end
        table.insert(self.QQGroupFriendList, friendInfo)
        self.friendNickList[friendInfo.nick_name] = friendInfo
        self.QQGroupFriendIdHash[friendInfo.player_id] = friendInfo
        self.friendIdHash[friendInfo.player_id] = friendInfo
      end
      if res.total_page and pagIndex < res.total_page - 1 then
        loginfo("FriendServer:_FetchQQGroupFriendSectionList", pagIndex)
        self:_FetchQQGroupFriendSectionList(pagIndex + 1)
      else
        loginfo("FriendServer:_FetchQQGroupFriendSectionList break", pagIndex)
        self.Events.evtFriendListGetEnd:Invoke()
        self.Events.evtFriendListReqSucess:Invoke(self.friendIdHash)
      end
    end
  end

  local req = pb.CSFriendListReq:New()
  req.page_index = pagIndex
  req.friend_type = FriendType.QQGroupFriend
  req:Request(OnCSFriendListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 337-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_FetchDiscordFriendSectionList]
FriendServer.FetchDiscordFriendSectionList = function(self, pagIndex)
  local function OnCSDiscordFriendListRes(res)
    if res.result == 0 then
      if pagIndex == 0 and 0 < #self.DiscordFriendList then
        return
      end
      for _, friendInfo in ipairs(res.player_list) do
        local rankData = {}
        for _, info in ipairs(friendInfo.rank_player_aux_data) do
          rankData[info.rank_data_type] = info.score
        end
        friendInfo.rank_player_aux_data = rankData
        if self.friendIdHash[friendInfo.player_id] == nil then
          table.insert(self.FriendList, friendInfo)
        end
        table.insert(self.DiscordFriendList, friendInfo)
        self.friendNickList[friendInfo.nick_name] = friendInfo
        self.discordFriendIdHash[friendInfo.player_id] = friendInfo
        self.friendIdHash[friendInfo.player_id] = friendInfo
      end
      if res.total_page and pagIndex < res.total_page - 1 then
        loginfo("FriendServer:_FetchDiscordFriendSectionList", pagIndex)
        self:_FetchDiscordFriendSectionList(pagIndex + 1)
      else
        loginfo("FriendServer:_FetchDiscordFriendSectionList break", pagIndex)
        self.Events.evtFriendListGetEnd:Invoke()
      end
    end
  end

  local req = pb.CSDiscordFriendListReq:New()
  req.page_index = pagIndex
  req.friend_type = FriendType.Discord
  req:Request(OnCSDiscordFriendListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 376-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SDKFetchDiscordFriendByClient]
FriendServer.SDKFetchDiscordFriendByClient = function(self, pagIndex)
  loginfo("FriendServer:Discord_SDKFetchDiscordFriendByClient pageIndex", pagIndex)
  self.tempDiscordPageIndex = pagIndex
  if pagIndex == 1 then
    if self.bIsFetchDiscord then
      return
    end
    GameFriendMgr.OnDiscordQueryFriendNotifyEvent:Add(self.OnSDKFetchDiscordFriend, self)
    self.bIsFetchDiscord = true
  elseif pagIndex == 0 then
    GameFriendMgr.OnDiscordQueryFriendNotifyEvent:Clear()
    self.bIsFetchDiscord = false
    self.tempDiscordPageIndex = 0
    return
  end
  UGameFriend.DiscordQueryFriends(pagIndex, DISCORD_FRIEND_PAGE_SIZE)
end

-- Original source @FriendServer.lua, lines 398-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:OnSDKFetchDiscordFriend]
FriendServer.OnSDKFetchDiscordFriend = function(self, ret)
  local allFriendlist = ret.friendInfoList
  local gameFriendList = {}
  local allNum = 0
  for _, v in pairs(allFriendlist) do
    if isvalid(v) then
      allNum = allNum + 1
      if v.gid ~= "" then
        local info = {
          player_id = v.gid,
          open_nick_name = v.displayName
        }
        loginfo("FriendServer:Discord friendGid     : ", v.gid)
        loginfo("FriendServer:Discord open_nick_name: ", v.displayName)
        table.insert(gameFriendList, info)
      end
    end
  end
  loginfo("FriendServer:Discord_SDKFetchDiscordFriendByClient curPage friendNum: ", allNum)
  if allNum == 0 then
    self:SDKFetchDiscordFriendByClient(0)
    self:SDKUpdateDiscordFriendToServer()
  else
    for _, v in ipairs(gameFriendList) do
      table.insert(self.tempDiscordFriendList, v)
    end
    self:SDKFetchDiscordFriendByClient(self.tempDiscordPageIndex + 1)
  end
end

-- Original source @FriendServer.lua, lines 430-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SDKUpdateDiscordFriendToServer]
FriendServer.SDKUpdateDiscordFriendToServer = function(self)
  local length = #self.tempDiscordFriendList
  loginfo("FriendServer:Discord_SDKUpdateDiscordFriendToServer tempDiscordFriendList Length ", length)

  local function OnSDKUpdateDiscordFriend(res)
    if res.result == 0 then
      self.DiscordFriendList = {}
      self:SDKFetchDiscordFriendByServer(0)
    end
  end

  if length ~= 0 then
    local req = pb.CSFriendUploadDiscordMateListReq:New()
    req.discord_friend_list = self.tempDiscordFriendList
    req:Request(OnSDKUpdateDiscordFriend)
  end
end

-- Original source @FriendServer.lua, lines 449-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SDKFetchDiscordFriendByServer]
FriendServer.SDKFetchDiscordFriendByServer = function(self, pagIndex)
  loginfo("FriendServer:Discord_SDKFetchDiscordFriendByServer ", pagIndex)

  local function OnCSDiscordFriendListRes(res)
    if res.result == 0 then
      for _, friendInfo in ipairs(res.player_list) do
        local rankData = {}
        for _, info in ipairs(friendInfo.rank_player_aux_data) do
          rankData[info.rank_data_type] = info.score
        end
        friendInfo.rank_player_aux_data = rankData
        if self.friendIdHash[friendInfo.player_id] == nil then
          table.insert(self.FriendList, friendInfo)
        end
        table.insert(self.DiscordFriendList, friendInfo)
        self.friendNickList[friendInfo.nick_name] = friendInfo
        self.discordFriendIdHash[friendInfo.player_id] = friendInfo
        self.friendIdHash[friendInfo.player_id] = friendInfo
      end
      if res.total_page and pagIndex < res.total_page - 1 then
        loginfo("FriendServer:Discord_FetchDiscordFriendSectionList", pagIndex)
        self:_FetchDiscordFriendSectionList(pagIndex + 1)
      else
        loginfo("FriendServer:Discord_FetchDiscordFriendSectionList break", pagIndex)
        loginfo("FriendServer:Discord_FetchDiscordFriendSectionList DiscordFriendNum", #self.DiscordFriendList)
        self.Events.evtFriendListGetEnd:Invoke()
      end
    end
  end

  local req = pb.CSFriendGetDiscordMateCacheReq:New()
  req.page_index = pagIndex
  req:Request(OnCSDiscordFriendListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 492-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_FetchPlatformFriendSectionList]
FriendServer.FetchPlatformFriendSectionList = function(self)
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  local DFMPlatformFriendManager = UDFMPlatformFriendManager.Get(GetWorld())
  if DFMPlatformFriendManager then
    DFMPlatformFriendManager:ReadFriendsList()
    loginfo("FriendServer:_FetchPlatformFriendSectionList")
  end
end

-- Original source @FriendServer.lua, lines 504-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_OnReadPlatformFriendsComplete]
FriendServer.OnReadPlatformFriendsComplete = function(self, bWasSuccessful)
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if not bWasSuccessful then
    return
  end
  self.openFriendIdHash = {}
  self.OpenFriendList = {}
  loginfo("FriendServer:_OnReadPlatformFriendsComplete")
  local DFMPlatformFriendManager = UDFMPlatformFriendManager.Get(GetWorld())
  if DFMPlatformFriendManager then
    local platformFriends = DFMPlatformFriendManager:GetPlatformFriends()
    for index, platformFriend in ipairs(platformFriends) do
      loginfo("FriendServer:_OnReadPlatformFriendsComplete foreach name: ", platformFriend.PlatformName)
      local newPlatformFriend = {}
      newPlatformFriend.bIsPlatformOnlyFriend = true
      newPlatformFriend.open_nick_name = platformFriend.PlatformName
      newPlatformFriend.nick_name = platformFriend.PlatformName
      newPlatformFriend.PlatformId = platformFriend.PlatformId
      newPlatformFriend.favorability = 0
      newPlatformFriend.friend_type = FriendType.OpenFriend
      newPlatformFriend.last_logout_time = 0
      if platformFriend.bIsOnline then
        newPlatformFriend.state = GlobalPlayerStateEnums.EPlayerState_Online
      else
        newPlatformFriend.state = GlobalPlayerStateEnums.EPlayerState_Offline
      end
      newPlatformFriend.plat = Server.AccountServer:GetPlatIdType()
      table.insert(self.OpenFriendList, newPlatformFriend)
      self.openFriendIdHash[newPlatformFriend.PlatformId] = newPlatformFriend
    end
    self.Events.evtFriendListGetEnd:Invoke()
  end
end

-- Original source @FriendServer.lua, lines 550-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:AddPlayerToPlatformBlackList]
FriendServer.AddPlayerToPlatformBlackList = function(self, playerId, fCallback)
  if not IsPS5Family() then
    return
  end
  loginfo("FriendServer:AddPlayerToPlatformBlackList playerId:", playerId)

  local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
    local UDFMGameUrlGenerator = import("DFMGameUrlGenerator")
    local UDFMGameUrlGeneratorIns = UDFMGameUrlGenerator.Get(GetGameInstance())
    queryRes = UDFMGameUrlGeneratorIns:GenerateQueryRes(HttpResponse:GetContentAsString())
    if queryRes.bHasUID then
      local DFMPlatformFriendManager = UDFMPlatformFriendManager.Get(GetWorld())
      if DFMPlatformFriendManager then
        DFMPlatformFriendManager.OnBlockedPlatformUserCompleteDelegate:Add(function(res)
          if res then
            loginfo("FriendServer:AddPlayerToPlatformBlackList res is ", res)
            self:ReqCheckPlayerIsInPS5PlatformBlockList(playerId, fCallback)
          end
        end)
        DFMPlatformFriendManager:BlockPlayer(queryRes.UID)
      end
    end
  end

  Server.SocialServer:ReqQueryUID(ULuautils.GetUInt64String(playerId), OnReqQueryRes)
end

-- Original source @FriendServer.lua, lines 577-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:RemovePlayerFromPlatformBlackList]
FriendServer.RemovePlayerFromPlatformBlackList = function(self, playerId, fCallback)
  if not IsPS5Family() then
    return
  end
  loginfo("FriendServer:RemovePlayerFromPlatformBlackList")

  local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
    local UDFMGameUrlGenerator = import("DFMGameUrlGenerator")
    local UDFMGameUrlGeneratorIns = UDFMGameUrlGenerator.Get(GetGameInstance())
    queryRes = UDFMGameUrlGeneratorIns:GenerateQueryRes(HttpResponse:GetContentAsString())
    if queryRes.bHasUID then
      local DFMPlatformFriendManager = UDFMPlatformFriendManager.Get(GetWorld())
      if DFMPlatformFriendManager then
        DFMPlatformFriendManager.OnUnblockedPlatformUserCompleteDelegate:Add(function(res)
          if res then
            self:ReqCheckPlayerIsInPS5PlatformBlockList(playerId, fCallback)
          end
        end)
        DFMPlatformFriendManager:UnblockPlayer(queryRes.UID)
      end
    end
  end

  Server.SocialServer:ReqQueryUID(ULuautils.GetUInt64String(playerId), OnReqQueryRes)
end

-- Original source @FriendServer.lua, lines 604-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:AddPlayerToBlackList]
FriendServer.AddPlayerToBlackList = function(self, playerId)
  local function OnCSFriendBlockPlayerRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FriendAddBlackList)
      
      self:FetchApplyPlayerList()
      self:FetchFriendGetBlackList()
      if self:CheckIsFriend(playerId) then
        self:FetchFriendSectionList()
      end
    end
  end

  local function ReqAddPlayerToBlackList()
    local req = pb.CSFriendBlockPlayerReq:New()
    req.player_id = playerId
    req:Request(OnCSFriendBlockPlayerRes)
  end

  if not IsPS5Family() then
    ReqAddPlayerToBlackList()
  else
    local reqGetPlayerProfile = pb.CSAccountGetPlayerProfileReq:New()
    reqGetPlayerProfile.player_id = playerId
    reqGetPlayerProfile.client_flag = 0
    reqGetPlayerProfile:Request(function(res)
      if res.result == 0 and res.plat_id == Server.AccountServer:GetPlatIdType() then
        self:AddPlayerToPlatformBlackList(playerId, function(isInPlatformBlockList)
          if isInPlatformBlockList then
            ReqAddPlayerToBlackList()
          end
        end)
      else
        ReqAddPlayerToBlackList()
      end
    end, {bEnableHighFrequency = true})
  end
end

-- Original source @FriendServer.lua, lines 645-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetFriendPanelList]
FriendServer.GetFriendPanelList = function(self)
  return self.FriendList
end

-- Original source @FriendServer.lua, lines 649-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetGameFriendPanelList]
FriendServer.GetGameFriendPanelList = function(self)
  return self.GameFriendList
end

-- Original source @FriendServer.lua, lines 653-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetOpenFriendPanelList]
FriendServer.GetOpenFriendPanelList = function(self)
  return self.OpenFriendList
end

-- Original source @FriendServer.lua, lines 657-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetDiscordFriendPanelList]
FriendServer.GetDiscordFriendPanelList = function(self)
  return self.DiscordFriendList
end

-- Original source @FriendServer.lua, lines 661-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetQQGroupFriendList]
FriendServer.GetQQGroupFriendList = function(self)
  return self.QQGroupFriendList
end

-- Original source @FriendServer.lua, lines 668-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchServerData]
FriendServer.FetchServerData = function(self)
end

-- Original source @FriendServer.lua, lines 671-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:OnGameFlowChangeEnter]
FriendServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.LobbyBHD then
    loginfo("FriendServer:OnGameFlowChangeEnter ", gameFlowType)
    self:FetchFriendRedDot()
    self:FetchFriendSectionList()
    self:FetchSelfDynamicList()
    self:LoadDynamicSettingReq()
    self:FetchFriendGetBlackList()
    if self.isInit then
      return
    end
    self:FetchRecommendFriendList()
    self.isInit = true
  end
end

-- Original source @FriendServer.lua, lines 686-697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendRedDot]
FriendServer.FetchFriendRedDot = function(self)
  local function onCSFriendGetApplyListRes(res)
    if res.result == 0 then
      self.redDotNum = #res.apply_list
      
      self.Events.evtFetchRedDot:Invoke()
    end
  end

  local req = pb.CSFriendGetApplyListReq:New()
  req:Request(onCSFriendGetApplyListRes)
end

-- Original source @FriendServer.lua, lines 700-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:AddFriend]
FriendServer.AddFriend = function(self, playerID, applyMsg, applyType, delayCall, roomId, recommendId)
  roomId = setdefault(roomId, 0)

  local function onCSFriendApplyAddRes(res)
    printtable(res, "AddFriend")
    if res.result == 0 then
      if delayCall then
        delayCall()
      end
      if IsConsole() and IsPS5Family() then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FriendAddApplySuccess_Sony)
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FriendAddApplySuccess)
      end
      self.Events.evtSendAddSucess:Invoke(playerID)
    elseif res.result == 24028 then
      LuaGlobalEvents.evtServerShowCreditTip:Invoke(self.EXinyongType.AddFriendLimit)
    elseif res.result == -1 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AddFriendFail)
    end
  end

  local req = pb.CSFriendApplyAddReq:New()
  req.player_id = playerID
  req.apply_msg = applyMsg
  req.room_id = roomId
  req.source = applyType
  req.recommend_id = recommendId
  if applyType == FriendApplySource.WorldChatApply then
    req.chat_room_id = Server.FrontEndChatServer:GetRoomId()
  end
  req:Request(onCSFriendApplyAddRes, {bBuildEmptyRecv = false, bEnableHighFrequency = true})
end

-- Original source @FriendServer.lua, lines 734-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:DeleteFriend]
FriendServer.DeleteFriend = function(self, playerID)
  local function onCSFriendDelRes(res)
    printtable(res, "DeleteFriend")
    
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FriendDel)
      self:FetchFriendSectionList()
      self.Events.evtFriendLishChange:Invoke()
    end
  end

  local req = pb.CSFriendDelReq:New()
  req.player_id = playerID
  req:Request(onCSFriendDelRes)
end

-- Original source @FriendServer.lua, lines 749-805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:RemarkFriendName]
FriendServer.RemarkFriendName = function(self, friendId, remarkName, delayCall)
  local function OnCSFriendRemarksModifyRes(res)
    if res.result == 0 then
      if delayCall then
        delayCall()
      end
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TipsSuccess)
      if self.gameFriendIdHash[friendId] then
        self.gameFriendIdHash[friendId].remarks = remarkName
      end
      if self.friendIdHash[friendId] then
        self.friendIdHash[friendId].remarks = remarkName
      end
      if self.openFriendIdHash[friendId] then
        self.openFriendIdHash[friendId].remarks = remarkName
      end
      if self.discordFriendIdHash[friendId] then
        self.discordFriendIdHash[friendId].remarks = remarkName
      end
      local nickName = self.friendIdHash[friendId].nick_name
      self.friendNickList[nickName].remarks = remarkName
      for _, friendInfo in ipairs(self.FriendList) do
        if friendInfo.player_id == friendId then
          friendInfo.remarks = remarkName
          break
        end
      end
      for _, friendInfo in ipairs(self.GameFriendList) do
        if friendInfo.player_id == friendId then
          friendInfo.remarks = remarkName
          break
        end
      end
      for _, friendInfo in ipairs(self.OpenFriendList) do
        if friendInfo.player_id == friendId then
          friendInfo.remarks = remarkName
          break
        end
      end
      for _, friendInfo in ipairs(self.DiscordFriendList) do
        if friendInfo.player_id == friendId then
          friendInfo.remarks = remarkName
          break
        end
      end
    end
  end

  local req = pb.CSFriendRemarksModifyReq:New()
  req.friend_id = friendId
  req.remarks = tostring(remarkName)
  req:Request(OnCSFriendRemarksModifyRes)
end

-- Original source @FriendServer.lua, lines 811-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ProcessNewFriendReq]
FriendServer.ProcessNewFriendReq = function(self, playerID, agree)
  local function onCSFriendResponseAddRes(res)
    if res.result == 0 then
      if agree then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FriendAdd)
        
        self:FetchFriendSectionList()
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FriendRefuse)
      end
      self:FetchApplyPlayerList()
    elseif res.result == 24028 then
      LuaGlobalEvents.evtServerShowCreditTip:Invoke(self.EXinyongType.AddFriendLimit)
      self:FetchApplyPlayerList()
    elseif res.result == 24027 then
      self:FetchApplyPlayerList()
    end
  end

  local req = pb.CSFriendResponseAddReq:New()
  req.player_id = playerID
  req.agree = agree
  req:Request(onCSFriendResponseAddRes)
end

-- Original source @FriendServer.lua, lines 836-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:AddFriendFaceToFace]
FriendServer.AddFriendFaceToFace = function(self, key)
  local function onCSFaceToFaceRoomTRes(res)
    if res.result == 0 and res.type == 1 then
      self.Events.evtFriendCreateRoom:Invoke(res.player_list)
    end
  end

  local req = pb.CSFaceToFaceRoomTReq:New()
  req.key = key
  req.type = 1
  req.is_join = true
  req:Request(onCSFaceToFaceRoomTRes)
end

-- Original source @FriendServer.lua, lines 851-861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:QuitFriendFaceToFace]
FriendServer.QuitFriendFaceToFace = function(self, key)
  local function OnCSFaceToFaceRoomTReq(res)
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FriendRoomQuit)
  end

  local req = pb.CSFaceToFaceRoomTReq:New()
  req.key = key
  req.type = 1
  req.is_join = false
  req:Request(OnCSFaceToFaceRoomTReq)
end

-- Original source @FriendServer.lua, lines 864-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:AddAllPlayerFaceToFace]
FriendServer.AddAllPlayerFaceToFace = function(self, key)
  local function onCSFaceToFaceAddAllFriendTRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FriendAddAllSuccess)
      
      self.Events.evtAddRoomAllPlayer:Invoke()
    end
  end

  local req = pb.CSFaceToFaceAddAllFriendTReq:New()
  req.key = key
  req:Request(onCSFaceToFaceAddAllFriendTRes)
end

-- Original source @FriendServer.lua, lines 878-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendList]
FriendServer.FetchFriendList__L878_889 = function(self)
  local function onCSFriendListRes(res)
    printtable(res, "FetchFriendList")
    
    if res.result == 0 then
      self.Events.evtFriendList:Invoke(res.player_list)
      self.getGiftNum = res.daily_gift_count
    end
  end

  local req = pb.CSFriendListReq:New()
  req:Request(onCSFriendListRes)
end

-- Original source @FriendServer.lua, lines 892-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReFetchFriendList]
FriendServer.ReFetchFriendList = function(self, fOnFetchFriendListFinished)
  local function onCSFriendListRes(res)
    printtable(res, "ReFetchFriendList")
    
    if res.result == 0 then
      self.getGiftNum = res.daily_gift_count
      if fOnFetchFriendListFinished then
        fOnFetchFriendListFinished(res.player_list)
      end
    end
  end

  local req = pb.CSFriendListReq:New()
  req:Request(onCSFriendListRes, {bEnableHighFrequency = true})
end

-- Original source @FriendServer.lua, lines 908-934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReFetchFriendStateList]
FriendServer.ReFetchFriendStateList = function(self, fOnFetchFriendStateListFinished, playerIdList, bForceRequest)
  loginfo("FriendServer:ReFetchFriendStateList Try request")
  logtable(playerIdList, true)
  if not bForceRequest then
    local now = os.time()
    if now - self._lastStateBatchReqTime < 4 then
      loginfo("FriendServer:ReFetchFriendStateList return by time limit")
      return
    end
    self._lastStateBatchReqTime = now
  end

  local function OnCSStateBatchGetInfoRes(res)
    if res.result == 0 then
      local playState = {}
      for _, info in ipairs(res.player_info) do
        playState[info.player_id] = info
      end
      if fOnFetchFriendStateListFinished then
        fOnFetchFriendStateListFinished(playState)
      end
    end
  end

  local req = pb.CSStateBatchGetInfoReq:New()
  req.player_id = playerIdList
  req:Request(OnCSStateBatchGetInfoRes, {bEnableHighFrequency = true})
  loginfo("FriendServer:ReFetchFriendStateList request succeed!")
end

-- Original source @FriendServer.lua, lines 937-947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchRecommendFriendList]
FriendServer.FetchRecommendFriendList = function(self)
  local function onCSFriendRecommendRes(res)
    if res.result == 0 then
      self.Events.evtRecommendFriendList:Invoke(res.player_list)
      
      self.recommendList = res.player_list
    end
  end

  local req = pb.CSFriendRecommendReq:New()
  req:Request(onCSFriendRecommendRes)
end

-- Original source @FriendServer.lua, lines 949-956.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetRecommendFriendList]
FriendServer.GetRecommendFriendList = function(self, isChange)
  loginfo("GetRecommendFriendList", #self.recommendList)
  if #self.recommendList == 0 or isChange == true then
    self:FetchRecommendFriendList()
  else
    self.Events.evtRecommendFriendList:Invoke(self.recommendList)
  end
end

-- Original source @FriendServer.lua, lines 960-967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchOnLinePlayerList]
FriendServer.FetchOnLinePlayerList = function(self)
  local function onCSOnlinePlayerListRes(res)
    self.Events.evtOnlinePlayerList:Invoke(res.player_list)
  end

  local req = pb.CSFriendOnlinePlayerListReq:New()
  req:Request(onCSOnlinePlayerListRes)
end

-- Original source @FriendServer.lua, lines 971-982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchApplyPlayerList]
FriendServer.FetchApplyPlayerList = function(self)
  local function onCSFriendGetApplyListRes(res)
    if res.result == 0 then
      self.redDotNum = #res.apply_list
      
      self.Events.evtApplyPlayerList:Invoke(res.apply_list)
      self.Events.evtFetchRedDot:Invoke()
    end
  end

  local req = pb.CSFriendGetApplyListReq:New()
  req:Request(onCSFriendGetApplyListRes)
end

-- Original source @FriendServer.lua, lines 985-997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFindPlayer]
FriendServer.FetchFindPlayer = function(self, playerID, nickName, playerIdStr)
  playerIdStr = setdefault(playerIdStr, "")

  local function onCSFriendSearchRes(res)
    if res.result == 0 then
      self.Events.evtFindPlayerList:Invoke(res.player_info)
    end
  end

  local req = pb.CSFriendSearchReq:New()
  req.search_player_id = playerID
  req.search_player_nick = tostring(nickName)
  req.search_player_id_str = playerIdStr
  req:Request(onCSFriendSearchRes, {bEnableHighFrequency = true})
end

-- Original source @FriendServer.lua, lines 1000-1010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchCoPlayerList]
FriendServer.FetchCoPlayerList = function(self)
  local function OnCSCoPlayerFriendListRes(res)
    printtable(res, "FetchCoPlayerList")
    
    if res.result == 0 then
      self.Events.evtFriendCoPlayerList:Invoke(res.player_list)
    end
  end

  loginfo("CSCoPlayerFriendListReq")
  local req = pb.CSCoPlayerFriendListReq:New()
  req:Request(OnCSCoPlayerFriendListRes)
end

-- Original source @FriendServer.lua, lines 1012-1014.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetNewFriendMsgNum]
FriendServer.GetNewFriendMsgNum = function(self)
  return self.redDotNum
end

-- Original source @FriendServer.lua, lines 1017-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendGetBlackList]
FriendServer.FetchFriendGetBlackList = function(self)
  local function OnCSFriendGetBlackListRes(res)
    if res.result == 0 then
      printtable(res, "FetchFriendGetBlackList")
      
      self.blackListData = res.black_list
      self:_HashBlackTable(res.black_list)
      self.Events.evtBlackList:Invoke(res.black_list)
    end
  end

  local req = pb.CSFriendGetBlackListReq:New()
  req:Request(OnCSFriendGetBlackListRes)
end

-- Original source @FriendServer.lua, lines 1030-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetBlackListData]
FriendServer.GetBlackListData = function(self)
  return self.blackListData
end

-- Original source @FriendServer.lua, lines 1035-1073.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendRemoveBlackList]
FriendServer.FetchFriendRemoveBlackList = function(self, playerID, removeAll)
  local function OnCSFriendRemoveBlackListRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RemoveBlackListSuccess)
      
      self:FetchFriendGetBlackList()
    end
  end

  local function ReqRemovePlayerFromBlackList()
    local req = pb.CSFriendRemoveBlackListReq:New()
    req.remove_player = playerID
    req.remove_all = removeAll
    req:Request(OnCSFriendRemoveBlackListRes)
  end

  if not IsPS5Family() then
    ReqRemovePlayerFromBlackList()
  elseif removeAll then
  else
    local reqGetPlayerProfile = pb.CSAccountGetPlayerProfileReq:New()
    reqGetPlayerProfile.player_id = playerID
    reqGetPlayerProfile.client_flag = 0
    reqGetPlayerProfile:Request(function(res)
      if res.result == 0 and res.plat_id == Server.AccountServer:GetPlatIdType() then
        self:RemovePlayerFromPlatformBlackList(playerID, function(isInPlatformBlockList)
          if isInPlatformBlockList == false then
            ReqRemovePlayerFromBlackList()
          end
        end)
      else
        ReqRemovePlayerFromBlackList()
      end
    end, {bEnableHighFrequency = true})
  end
end

-- Original source @FriendServer.lua, lines 1076-1096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendResponseAllAdd]
FriendServer.FetchFriendResponseAllAdd = function(self, agree)
  local function OnCSFriendResponseAllAddRes(res)
    if res.result == 0 then
      if agree then
        self:FetchFriendSectionList()
        
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AgreeAllApply)
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RefuseAllApply)
      end
    elseif res.result == 24028 then
      LuaGlobalEvents.evtServerShowCreditTip:Invoke(self.EXinyongType.AddFriendLimit)
      self:FetchApplyPlayerList()
    end
    self:FetchApplyPlayerList()
    self.Events.evtFetchRedDot:Invoke()
  end

  local req = pb.CSFriendResponseAllAddReq:New()
  req.agree = agree
  req:Request(OnCSFriendResponseAllAddRes)
end

-- Original source @FriendServer.lua, lines 1099-1108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendMailList]
FriendServer.FetchFriendMailList = function(self)
  local function OnCSFriendGetDailyGiftListRes(res)
    if res.result == 0 then
      printtable(res, "FetchFriendMailList")
    end
  end

  local req = pb.CSFriendGetDailyGiftListReq:New()
  req:Request(OnCSFriendGetDailyGiftListRes)
end

-- Original source @FriendServer.lua, lines 1111-1124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:PlayerPraise]
FriendServer.PlayerPraise = function(self, playerId, delayCall, place)
  local function OnCSFriendPraiseDailyRes(res)
    if res.result == 0 and delayCall then
      delayCall()
    end
  end

  local req = pb.CSFriendPraiseDailyReq:New()
  req.be_praise_player_id = playerId
  req.thumb_place = place
  req:Request(OnCSFriendPraiseDailyRes)
end

-- Original source @FriendServer.lua, lines 1126-1139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:DoPlayerPraise]
FriendServer.DoPlayerPraise = function(self, playerId, delayCall)
  local function OnCSPlayerPraiseRes(res)
    if res and res.result == 0 and delayCall then
      delayCall()
    end
  end

  local req = pb.CSPlayerInfoPraiseReq:New()
  req.praise_type = 0
  req.be_praised_player_id = playerId
  req:Request(OnCSPlayerPraiseRes)
end

-- Original source @FriendServer.lua, lines 1141-1163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:UpdatePraiseData]
FriendServer.UpdatePraiseData = function(self, playerId)
  if self:CheckIsGameFriend(playerId) then
    for _, friendInfo in ipairs(self.GameFriendList) do
      if friendInfo.player_id == playerId then
        friendInfo.IsPraise = true
      end
    end
  end
  if self:CheckIsOpenFriend(playerId) then
    for _, friendInfo in ipairs(self.OpenFriendList) do
      if friendInfo.player_id == playerId then
        friendInfo.IsPraise = true
      end
    end
  end
end

-- Original source @FriendServer.lua, lines 1165-1173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:UpdateFavorabilityData]
FriendServer.UpdateFavorabilityData = function(self, playerId, changeValue)
  if self:CheckIsGameFriend(playerId) then
    for _, friendInfo in ipairs(self.GameFriendList) do
      if friendInfo.player_id == playerId then
        friendInfo.favorability = friendInfo.favorability + changeValue
      end
    end
  end
end

-- Original source @FriendServer.lua, lines 1175-1189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:OnCSFriendChangeNtf]
FriendServer.OnCSFriendChangeNtf = function(self, res)
  printtable(res, "OnCSFriendChangeNtf")
  if res.change_type == FriendChangeType.FriendAdd or res.change_type == FriendChangeType.FriendDel then
    self:FetchFriendSectionList()
    self:FetchApplyPlayerList()
    self.Events.evtFriendLishChange:Invoke()
  elseif res.change_type == FriendChangeType.FriendApply then
    self.redDotNum = self.redDotNum + 1
    self.Events.evtFetchRedDot:Invoke()
    self:FetchApplyPlayerList()
  elseif res.change_type == FriendChangeType.FriendGift then
  end
end

-- Original source @FriendServer.lua, lines 1192-1204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReqQQArkInvite]
FriendServer.ReqQQArkInvite = function(self, teamId, playerId, fCallback)
  local function OnCSFriendArkTeamRes(res)
    if res.result == 0 and fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSFriendArkTeamReq:New()
  req.teamid = teamId
  req.friend_player_id = playerId
  req:Request(OnCSFriendArkTeamRes)
end

-- Original source @FriendServer.lua, lines 1208-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetQQArkInviteData]
FriendServer.GetQQArkInviteData = function(self, teamId, fCallback)
  local function OnCSFriendClientArkTeamRes(res)
    if res.result == 0 and fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSFriendClientArkTeamReq:New()
  req.teamid = teamId
  req:Request(OnCSFriendClientArkTeamRes)
end

-- Original source @FriendServer.lua, lines 1231-1236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_HashBlackTable]
FriendServer.HashBlackTable = function(self, blackList)
  self.blackList = {}
  for _, playerInfo in ipairs(blackList) do
    self.blackList[playerInfo.player_id] = true
  end
end

-- Original source @FriendServer.lua, lines 1239-1241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetDailyGiftNum]
FriendServer.GetDailyGiftNum = function(self)
  return self.getGiftNum
end

-- Original source @FriendServer.lua, lines 1243-1245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetFriendList]
FriendServer.GetFriendList = function(self)
  return self.friendIdHash
end

-- Original source @FriendServer.lua, lines 1247-1249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetFriendNickList]
FriendServer.GetFriendNickList = function(self)
  return self.friendNickList
end

-- Original source @FriendServer.lua, lines 1251-1253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetBlackList]
FriendServer.GetBlackList = function(self)
  return self.blackList
end

-- Original source @FriendServer.lua, lines 1256-1261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetFriendFav]
FriendServer.GetFriendFav = function(self, playerId)
  if self.friendIdHash[playerId] then
    return self.friendIdHash[playerId].favorability
  end
  return 0
end

-- Original source @FriendServer.lua, lines 1264-1271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetFriendLoginInvisible]
FriendServer.GetFriendLoginInvisible = function(self, playerId)
  if self.friendIdHash[playerId] then
    return self.friendIdHash[playerId].friend_invisible_login_switch
  end
  return false
end

-- Original source @FriendServer.lua, lines 1274-1282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:UpdateFriendLoginInvisible]
FriendServer.UpdateFriendLoginInvisible = function(self, playerId, state)
  if state == nil then
    return
  end
  if self.friendIdHash[playerId] then
    self.friendIdHash[playerId].friend_invisible_login_switch = state
  end
end

-- Original source @FriendServer.lua, lines 1284-1290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:CheckIsFriend]
FriendServer.CheckIsFriend = function(self, playerId)
  local friendIdHash = self:GetFriendList()
  if not friendIdHash[tonumber(playerId)] then
    return false
  end
  return true
end

-- Original source @FriendServer.lua, lines 1292-1297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:CheckIsGameFriend]
FriendServer.CheckIsGameFriend = function(self, playerId)
  if not self.gameFriendIdHash[tonumber(playerId)] then
    return false
  end
  return true
end

-- Original source @FriendServer.lua, lines 1299-1310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetFriendRemarkById]
FriendServer.GetFriendRemarkById = function(self, playerId)
  if self:CheckIsGameFriend(tonumber(playerId)) then
    return self.gameFriendIdHash[tonumber(playerId)].remarks
  end
  if self:CheckIsOpenFriend(tonumber(playerId)) then
    return self.openFriendIdHash[tonumber(playerId)].remarks
  end
  if self:CheckIsDiscordFriend(tonumber(playerId)) then
    return self.discordFriendIdHash[tonumber(playerId)].remarks
  end
  return ""
end

-- Original source @FriendServer.lua, lines 1312-1317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:CheckIsOpenFriend]
FriendServer.CheckIsOpenFriend = function(self, playerId)
  if not self.openFriendIdHash[tonumber(playerId)] then
    return false
  end
  return true
end

-- Original source @FriendServer.lua, lines 1319-1324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:CheckIsDiscordFriend]
FriendServer.CheckIsDiscordFriend = function(self, playerId)
  if not self.discordFriendIdHash[tonumber(playerId)] then
    return false
  end
  return true
end

-- Original source @FriendServer.lua, lines 1326-1341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:CheckIsBlack]
FriendServer.CheckIsBlack = function(self, playerId)
  local idNum = tonumber(playerId)
  local blackList = self:GetBlackList()
  if idNum and blackList[idNum] then
    return true
  end
  if self:CheckIsInPlatformBlockList(playerId) then
    loginfo("FriendServer:CheckIsBlack playerId is in platform block list", playerId)
    return true
  end
  return false
end

-- Original source @FriendServer.lua, lines 1343-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:CheckIsFriendByNick]
FriendServer.CheckIsFriendByNick = function(self, nickName)
  local friendNickList = self:GetFriendNickList()
  if not friendNickList[nickName] then
    return false
  end
  return true
end

-- Original source @FriendServer.lua, lines 1356-1368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:CheckIsInPlatformBlockList]
FriendServer.CheckIsInPlatformBlockList = function(self, playerId)
  if not IsPS5Family() then
    return false
  end
  local ok, idStr = pcall(function()
    return ULuautils.GetUInt64String(playerId)
  end)
  if not ok or not idStr then
    return false
  end
  if self.platformBlockSetStr and self.platformBlockSetStr[idStr] then
    return true
  end
  return false
end

-- Original source @FriendServer.lua, lines 1370-1384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReqFriendSpeechJudgment]
FriendServer.ReqFriendSpeechJudgment = function(self, playerId, fCallback)
  loginfo("FriendServer:ReqFriendSpeechJudgment ", playerId)

  local function OnCSFriendSpeechJudgmentRes(res)
    if res.result == 0 then
      loginfo("OnCSFriendSpeechJudgmentRes: ", res.IsSpeech)
      if fCallback then
        fCallback(res.IsSpeech)
      end
    end
  end

  local req = pb.CSFriendSpeechJudgmentReq:New()
  req.player_speech = Server.AccountServer:GetPlayerId()
  req.player_listen = playerId
  req:Request(OnCSFriendSpeechJudgmentRes, {bEnableHighFrequency = true})
end

-- Original source @FriendServer.lua, lines 1386-1405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReqQueryPS5PlatformBlockList]
FriendServer.ReqQueryPS5PlatformBlockList = function(self, fCallback)
  if not IsPS5Family() then
    return
  end
  loginfo("FriendServer:ReqQueryPS5PlatformBlockList")
  if IsBuildRegionGlobal() and IsPS5Family() then
    local UDFMGameUrlGenerator = import("DFMGameUrlGenerator")
    local UDFMGameUrlGeneratorIns = UDFMGameUrlGenerator.Get(GetGameInstance())
    local queryInfo = UDFMGameUrlGeneratorIns:CreateQueryPS5BlockListInfo(Server.AccountServer:GetPlayerIdStr())
    local HttpModule = FHttpModule.Get()
    local newHttpRequest = HttpModule:CreateRequest()
    local httpBindDelegate = newHttpRequest:OnProcessRequestComplete()
    httpBindDelegate:Bind(fCallback)
    newHttpRequest:SetURL(queryInfo.Url)
    newHttpRequest:SetVerb(queryInfo.Verb)
    newHttpRequest:SetContentAsString(queryInfo.RequestBody)
    newHttpRequest:SetHeader(queryInfo.HeaderKey, queryInfo.HeaderValue)
    newHttpRequest:ProcessRequest()
  end
end

-- Original source @FriendServer.lua, lines 1408-1429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReqCheckPlayerIsInPS5PlatformBlockList]
FriendServer.ReqCheckPlayerIsInPS5PlatformBlockList = function(self, openId, fCallback)
  if not IsPS5Family() then
    return
  end
  loginfo("FriendServer:ReqCheckPlayerIsInPS5PlatformBlockList playerid is", openId)

  local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
    local isInPS5BlockList = false
    local UDFMGameUrlGenerator = import("DFMGameUrlGenerator")
    local UDFMGameUrlGeneratorIns = UDFMGameUrlGenerator.Get(GetGameInstance())
    queryRes = UDFMGameUrlGeneratorIns:GenerateQueryPS5PlatformBlockListRes(HttpResponse:GetContentAsString())
    for _, blockPlayerId in ipairs(queryRes.BlockOpenIdList) do
      loginfo("FriendServer:ReqCheckPlayerIsInPS5PlatformBlockList blockPlayerId is", blockPlayerId)
      loginfo("FriendServer:ReqCheckPlayerIsInPS5PlatformBlockList PlayerIdStr is", ULuautils.GetUInt64String(openId))
      if ULuautils.GetUInt64String(openId) == blockPlayerId then
        isInPS5BlockList = true
      end
    end
    loginfo("FriendServer:ReqCheckPlayerIsInPS5PlatformBlockList res is", isInPS5BlockList)
    fCallback(isInPS5BlockList)
  end

  self:ReqQueryPS5PlatformBlockList(OnReqQueryRes)
end

-- Original source @FriendServer.lua, lines 1437-1504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReqSetTopFriend]
FriendServer.ReqSetTopFriend = function(self, player_id, bIsTop)
  if player_id == nil then
    return false
  end
  local can_continue = true
  if bIsTop then
    local curTopNum = 0
    for _, v in ipairs(self.FriendList) do
      if v.is_top then
        curTopNum = curTopNum + 1
        if curTopNum >= self._maxTopNum then
          can_continue = false
          break
        end
      end
    end
  end
  if not can_continue then
    logwarning("FriendServer:ReqSetTopFriend Failed! Top num has been max: ", player_id)
    return false
  end
  loginfo(string.format("FriendServer:ReqSetTopFriend SendReq - player_id:%s is_top:%s", player_id, bIsTop and "true" or "false"))
  local playerInfo1 = self.gameFriendIdHash[player_id]
  local playerInfo2 = self.friendIdHash[player_id]
  local playerInfo3 = self.openFriendIdHash[player_id]
  local playerInfo4 = self.QQGroupFriendIdHash[player_id]
  if playerInfo1 then
    playerInfo1.is_top = bIsTop
  end
  if playerInfo2 then
    playerInfo2.is_top = bIsTop
  end
  if playerInfo3 then
    playerInfo3.is_top = bIsTop
  end
  if playerInfo4 then
    playerInfo4.is_top = bIsTop
  end
  self.Events.evtFriendSetTopStatusChanged:Invoke()

  local function OnCSFriendSetTopRes(res)
    if res.result == 0 then
      loginfo("OnCSFriendSetTopRes: ", res.result)
    else
      loginfo("OnCSFriendSetTopRes error: ", res.result)
      if playerInfo1 then
        playerInfo1.is_top = not playerInfo1.is_top
      end
      if playerInfo2 then
        playerInfo2.is_top = not playerInfo2.is_top
      end
      if playerInfo3 then
        playerInfo3.is_top = not playerInfo3.is_top
      end
      if playerInfo4 then
        playerInfo4.is_top = not playerInfo4.is_top
      end
      self.Events.evtFriendSetTopStatusChanged:Invoke()
    end
  end

  local req = pb.CSFriendSetTopReq:New()
  req.player_id = player_id
  req.is_top = bIsTop
  req:Request(OnCSFriendSetTopRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @FriendServer.lua, lines 1506-1508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetMaxTopNum]
FriendServer.GetMaxTopNum = function(self)
  return self._maxTopNum
end

-- Original source @FriendServer.lua, lines 1510-1516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetIsTop]
FriendServer.GetIsTop = function(self, player_id)
  local playerInfo = self.friendIdHash[player_id]
  if playerInfo then
    return playerInfo.is_top
  end
  return false
end

-- Original source @FriendServer.lua, lines 1523-1528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchSelfDynamicList]
FriendServer.FetchSelfDynamicList = function(self)
  self._selfDynamicRawData = {}
  loginfo("FriendServer:FetchSelfDynamicList")
  self:_FetchSelfDynamicList(0)
end

-- Original source @FriendServer.lua, lines 1531-1544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchInteractiveList]
FriendServer.FetchInteractiveList = function(self)
  if self._selfDynamicRawData == nil then
    self:FetchSelfDynamicList()
  end
  loginfo("FriendServer:FetchInteractiveList")
  self:_FetchInteractiveList(0)
end

-- Original source @FriendServer.lua, lines 1546-1556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ClearInteractiveList]
FriendServer.ClearInteractiveList = function(self)
  loginfo("FriendServer:ClearInteractiveList")
  if self._selfDynamicRawData and self._selfDynamicRawData.InteractiveList then
    self._selfDynamicRawData.InteractiveList = {}
  end
end

-- Original source @FriendServer.lua, lines 1558-1596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_GetDynamicItemData]
FriendServer.GetDynamicItemData = function(self, dynamicInfo)
  if dynamicInfo == nil then
    logerror("FriendServer:_GetDynamicItemData dynamicInfo is nil")
    return nil
  end
  local offsetTime = os.time() - self._dynamicLocalTime
  local itemData = {
    DynamicID = dynamicInfo.moment_id,
    MomentTypeID = dynamicInfo.moment_type_id,
    TextID = dynamicInfo.text_id,
    PickUpSourceType = dynamicInfo.pickup_source,
    VarMap = {
      [1] = dynamicInfo.unlock_time,
      [2] = dynamicInfo.match_mode_id,
      [3] = {
        dynamicInfo.poi_name,
        dynamicInfo.sub_poi_name
      },
      [4] = dynamicInfo.item_id,
      [5] = dynamicInfo.item_num,
      [6] = dynamicInfo.source_name,
      [7] = dynamicInfo.hero_id,
      [8] = dynamicInfo.season_name,
      [9] = dynamicInfo.season_day,
      [10] = dynamicInfo.pool_id,
      [11] = dynamicInfo.wear_name,
      [12] = dynamicInfo.weapon_skin_id,
      [13] = dynamicInfo.draw_count,
      [14] = dynamicInfo.prop_id
    },
    ValidTime = tonumber(math.max(0, dynamicInfo.expire_time - (self._dynamicServerTime + offsetTime))),
    PraiseNum = dynamicInfo.like_count,
    PraiseList = {}
  }
  for _, nickName in ipairs(dynamicInfo.liker_nick_names) do
    table.insert(itemData.PraiseList, {NickName = nickName})
  end
  return itemData
end

-- Original source @FriendServer.lua, lines 1599-1636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:OnCSFriendMomentNewUnlockNtf]
FriendServer.OnCSFriendMomentNewUnlockNtf = function(self, res)
  local dynamicList = res.new_moments
  if dynamicList == nil then
    logerror("FriendServer:OnCSFriendMomentNewUnlockNtf dynamicList is nil")
  end
  local rawData = self._selfDynamicRawData
  if rawData == nil then
    logerror("FriendServer:OnCSFriendMomentNewUnlockNtf rawData is nil")
  end
  if 1 < #dynamicList then
    table.sort(dynamicList, function(a, b)
      return a.unlock_time < b.unlock_time
    end)
  end
  for _, dynamicInfo in ipairs(dynamicList) do
    local itemData = self:_GetDynamicItemData(dynamicInfo)
    if itemData then
      if self._selfDynamicRawData.ItemList == nil then
        self._selfDynamicRawData.ItemList = {}
      end
      table.insert(self._selfDynamicRawData.ItemList, 1, itemData)
    end
  end
  if 0 < #dynamicList then
    if self._dynamicSetting.bIsAutoDynamic then
      local mount_moment_id = dynamicList[1].moment_id
      self._selfDynamicRawData.SelectID = mount_moment_id
      self:MountDynamicReq(mount_moment_id)
      loginfo("FriendServer:OnCSFriendMomentNewUnlockNtf Auto MountDynamicReq, dynamic_id:", mount_moment_id)
    end
    self.Events.evtDynamicListChange:Invoke(self.DynamicRefreshType.OnlyItemList)
    self:_SetNewSelfDynamicNum(1)
  end
end

-- Original source @FriendServer.lua, lines 1640-1694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_FetchSelfDynamicList]
FriendServer.FetchSelfDynamicList__L1640_1694 = function(self, pagIndex)
  local function OnCSFriendMomentGetHistoryRes(res)
    if res.result == 0 then
      if pagIndex == 0 and self._selfDynamicRawData.ItemList and 0 < #self._selfDynamicRawData.ItemList then
        loginfo("FriendServer:_FetchSelfDynamicList rsp has been handled, return!")
        
        return
      end
      if not res.moment_list then
        loginfo("FriendServer:_FetchSelfDynamicList rsp has no data, return!")
        return
      end
      if pagIndex == 0 then
        self._dynamicLocalTime = os.time()
        self._dynamicServerTime = res.server_time
        loginfo("FriendServer:_FetchSelfDynamicList res.server_time", self._dynamicServerTime)
      end
      for _, dynamicInfo in ipairs(res.moment_list) do
        local itemData = self:_GetDynamicItemData(dynamicInfo)
        if itemData then
          if self._selfDynamicRawData.ItemList == nil then
            self._selfDynamicRawData.ItemList = {}
          end
          table.insert(self._selfDynamicRawData.ItemList, itemData)
        end
      end
      self._selfDynamicRawData.SelectID = res.selected_moment_id
      if res.total_page and pagIndex + 1 < res.total_page then
        loginfo("FriendServer:_FetchSelfDynamicList Rsp pageIndex:", pagIndex)
        self:_FetchSelfDynamicList(pagIndex + 1)
      else
        loginfo("FriendServer:_FetchSelfDynamicList Rsp break, pageIndex:", pagIndex)
        if self._selfDynamicRawData.ItemList and 0 < #self._selfDynamicRawData.ItemList then
          table.sort(self._selfDynamicRawData.ItemList, function(a, b)
            return a.VarMap[1] > b.VarMap[1]
          end)
          for _, v in ipairs(self._selfDynamicRawData.ItemList) do
            if v.DynamicID == self._selfDynamicRawData.SelectID and 0 >= v.ValidTime then
              logwarning("FriendServer:_FetchSelfDynamicList SelectID has expired! moment_id:", self._selfDynamicRawData.SelectID)
              self._selfDynamicRawData.SelectID = 0
              break
            end
          end
        end
        self.Events.evtDynamicListChange:Invoke(self.DynamicRefreshType.OnlyItemList)
      end
    else
      logerror("FriendServer:_FetchSelfDynamicList error! result:", res.result)
    end
  end

  loginfo("FriendServer:_FetchSelfDynamicList Req pageIndex:", pagIndex)
  local req = pb.CSFriendMomentGetHistoryReq:New()
  req.page_index = pagIndex
  req:Request(OnCSFriendMomentGetHistoryRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 1696-1711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_GetInteractiveData]
FriendServer.GetInteractiveData = function(self, interactiveInfo)
  if interactiveInfo == nil then
    logerror("FriendServer:_GetInteractiveData interactiveInfo is nil")
    return nil
  end
  local interactiveItem = {
    TargetDynamicID = interactiveInfo.moment_id,
    SourceMomentTypeID = interactiveInfo.moment_type_id,
    Time = interactiveInfo.time,
    PlatID = interactiveInfo.plat,
    PlayerID = interactiveInfo.player_id,
    NickName = interactiveInfo.nick_name,
    PicURL = interactiveInfo.pic_url
  }
  return interactiveItem
end

-- Original source @FriendServer.lua, lines 1714-1740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:OnCSFriendMomentLikeNtf]
FriendServer.OnCSFriendMomentLikeNtf = function(self, res)
  local interactiveInfo = res.like_record
  if interactiveInfo == nil then
    logerror("FriendServer:OnCSFriendMomentLikeNtf interactiveInfo is nil")
    return
  end
  local interactiveItem = self:_GetInteractiveData(interactiveInfo)
  if interactiveItem == nil then
    logerror("FriendServer:OnCSFriendMomentLikeNtf interactiveItem is nil")
    return
  end
  table.insert(self._newInteractiveListRaw, interactiveItem)
  self:_SetNewInteractiveNum(1)
  if not (self._selfDynamicRawData and self._selfDynamicRawData.ItemList) or #self._selfDynamicRawData.ItemList == 0 then
    logerror("FriendServer:OnCSFriendMomentLikeNtf ItemList is invalid")
    return
  end
  for _, itemData in ipairs(self._selfDynamicRawData.ItemList) do
    if itemData.DynamicID == interactiveItem.TargetDynamicID then
      itemData.PraiseNum = itemData.PraiseNum + 1
      table.insert(itemData.PraiseList, {
        NickName = interactiveItem.NickName
      })
      self.Events.evtDynamicNewPraise:Invoke(itemData.DynamicID)
      break
    end
  end
end

-- Original source @FriendServer.lua, lines 1743-1782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_FetchInteractiveList]
FriendServer.FetchInteractiveList__L1743_1782 = function(self, pagIndex)
  local function OnCSFriendMomentGetLikeRecordsRes(res)
    if res.result == 0 then
      if pagIndex == 0 and self._selfDynamicRawData.InteractiveList and 0 < #self._selfDynamicRawData.InteractiveList then
        return
      end
      if not res.like_record_list then
        return
      end
      for _, interactiveInfo in ipairs(res.like_record_list) do
        local interactiveItem = self:_GetInteractiveData(interactiveInfo)
        if self._selfDynamicRawData.InteractiveList == nil then
          self._selfDynamicRawData.InteractiveList = {}
        end
        table.insert(self._selfDynamicRawData.InteractiveList, interactiveItem)
      end
      if res.total_page and pagIndex + 1 < res.total_page then
        loginfo("FriendServer:_FetchInteractiveList Rsp pageIndex:", pagIndex)
        self:_FetchInteractiveList(pagIndex + 1)
      else
        loginfo("FriendServer:_FetchInteractiveList Rsp break, pageIndex:", pagIndex)
        self._newInteractiveListRaw = {}
        if self._selfDynamicRawData.InteractiveList and 0 < #self._selfDynamicRawData.InteractiveList then
          table.sort(self._selfDynamicRawData.InteractiveList, function(a, b)
            return a.Time > b.Time
          end)
        end
        self.Events.evtDynamicListChange:Invoke(self.DynamicRefreshType.OnlyInteractiveList)
        self:RefreshReddot()
      end
    else
      logerror("FriendServer:_FetchInteractiveList error! result:", res.result)
    end
  end

  loginfo("FriendServer:_FetchInteractiveList Req pageIndex:", pagIndex)
  local req = pb.CSFriendMomentGetLikeRecordsReq:New()
  req.page_index = pagIndex
  req:Request(OnCSFriendMomentGetLikeRecordsRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 1785-1801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetAndUpdateInteractiveList]
FriendServer.GetAndUpdateInteractiveList = function(self)
  if self._selfDynamicRawData.InteractiveList == nil then
    self._selfDynamicRawData.InteractiveList = {}
  end
  for i in ipairs(self._newInteractiveListRaw) do
    table.insert(self._selfDynamicRawData.InteractiveList, self._newInteractiveListRaw[i])
  end
  table.sort(self._selfDynamicRawData.InteractiveList, function(a, b)
    return a.Time > b.Time
  end)
  if #self._newInteractiveListRaw > 0 then
    self._newInteractiveListRaw = {}
    self.Events.evtDynamicListChange:Invoke(self.DynamicRefreshType.OnlyInteractiveList)
  end
  return self._selfDynamicRawData.InteractiveList
end

-- Original source @FriendServer.lua, lines 1803-1805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetNewInteractiveListRaw]
FriendServer.GetNewInteractiveListRaw = function(self)
  return self._newInteractiveListRaw
end

-- Original source @FriendServer.lua, lines 1807-1815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:HasAnyInteraction]
FriendServer.HasAnyInteraction = function(self)
  if self._selfDynamicRawData.InteractiveList and #self._selfDynamicRawData.InteractiveList > 0 then
    return true
  end
  if self._newInteractiveListRaw and 0 < #self._newInteractiveListRaw then
    return true
  end
  return false
end

-- Original source @FriendServer.lua, lines 1818-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:MountDynamicReq]
FriendServer.MountDynamicReq = function(self, dynamicId)
  loginfo("FriendServer:MountDynamicReq, dynamicId:", dynamicId)

  local function OnCSFriendMomentSetMountedRes(res)
    if res.result == 0 then
      loginfo("FriendServer:MountDynamic success ", dynamicId)
      self.Events.evtDynamicSelectItemStatusChanged:Invoke()
    else
      loginfo("FriendServer:MountDynamic failed ", res.result)
    end
  end

  local req = pb.CSFriendMomentSetMountedReq:New()
  req.moment_id = dynamicId
  req:Request(OnCSFriendMomentSetMountedRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 1834-1865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:EditDynamicReq]
FriendServer.EditDynamicReq = function(self, dynamicId, textId, itemData, rawData, basicText)
  loginfo("FriendServer:EditDynamicReq, dynamicId:", dynamicId, " textId:", textId)
  local oldTextID = itemData.TextID
  local oldBasicText = itemData.Text
  itemData.TextID = textId
  rawData.TextID = textId
  itemData.Text = basicText
  Server.FriendServer.Events.evtDynamicEditTextChanged:Invoke(dynamicId, textId)
  Server.FriendServer.Events.evtDynamicSelectItemStatusChanged:Invoke()

  local function OnCSFriendMomentEditRes(res)
    if res.result == 0 then
      loginfo("FriendServer:EditDynamic success dynamic_id:", dynamicId, " text_id:", textId)
    else
      loginfo("FriendServer:EditDynamic failed ", res.result)
      if itemData then
        itemData.TextID = oldTextID
        itemData.oldBasicText = oldBasicText
      end
      if rawData then
        rawData.TextID = oldTextID
      end
      Server.FriendServer.Events.evtDynamicEditTextChanged:Invoke(dynamicId, textId)
      Server.FriendServer.Events.evtDynamicSelectItemStatusChanged:Invoke()
    end
  end

  local req = pb.CSFriendMomentEditReq:New()
  req.moment_id = dynamicId
  req.text_id = textId
  req:Request(OnCSFriendMomentEditRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 1868-1883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:PraiseReq]
FriendServer.PraiseReq = function(self, player_id, dynamic_id)
  loginfo("FriendServer:PraiseReq player_id:", player_id, " moment_id:", dynamic_id)

  local function OnCSFriendMomentLikeRes(res)
    if res.result == 0 then
      loginfo("FriendServer:PraiseReq success:", res.new_like_count)
      self.Events.evtDynamicPraiseSuccess:Invoke()
    else
      loginfo("FriendServer:PraiseReq failed ", res.result)
      self.Events.evtDynamicPraiseFailed:Invoke()
    end
  end

  local req = pb.CSFriendMomentLikeReq:New()
  req.target_player_id = player_id
  req.moment_id = dynamic_id
  req:Request(OnCSFriendMomentLikeRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @FriendServer.lua, lines 1886-1899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SaveDynamicSettingReq]
FriendServer.SaveDynamicSettingReq = function(self)
  local jsonString = Json.encode(self._dynamicSetting)

  local function onPresetPutKeyValueRes(res)
    if res.result == 0 then
      loginfo("FriendServer:SaveDynamicSettingReq success key", self._dynamicSettingKey)
    else
      logerror("FriendServer:SaveDynamicSettingReq failed ", res.result)
    end
  end

  loginfo("FriendServer:SaveDynamicSettingReq key:", self._dynamicSettingKey, " value:", tostring(jsonString))
  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = tostring(self._dynamicSettingKey),
    type = self._dynamicSettingKey,
    value = tostring(jsonString)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @FriendServer.lua, lines 1902-1921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:LoadDynamicSettingReq]
FriendServer.LoadDynamicSettingReq = function(self)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 then
      if res == nil or res.kv == nil or res.kv.value == nil then
        loginfo("FriendServer:LoadDynamicSettingReq no setting ")
        
        return
      end
      if res.kv and res.kv.value and res.kv.value ~= "" then
        local settingTable = Json.decode(res.kv.value)
        if settingTable then
          self._dynamicSetting = settingTable
        end
      end
      loginfo("FriendServer:LoadDynamicSettingReq success ")
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = self._dynamicSettingKey
  Req:Request(OnCSSettingGetValueByKeyRes)
end

-- Original source @FriendServer.lua, lines 1924-1950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:RefreshReddot]
FriendServer.RefreshReddot = function(self)
  if self._selfDynamicRawData == nil then
    return
  end
  local needReddot = false
  if self._selfDynamicRawData.ItemList and #self._selfDynamicRawData.ItemList > 0 then
    local ItemListTime = self._selfDynamicRawData.ItemList[1].VarMap[1]
    if ItemListTime > self._dynamicSetting.lastSelfDynamicTime then
      self._dynamicRedDotNum1 = 1
      needReddot = true
    end
  end
  if self._newInteractiveListRaw and 0 < #self._newInteractiveListRaw then
    self._dynamicRedDotNum2 = 1
    needReddot = true
  end
  if self._selfDynamicRawData.InteractiveList and 0 < #self._selfDynamicRawData.InteractiveList then
    local InteractiveListTime = self._selfDynamicRawData.InteractiveList[1].Time
    if InteractiveListTime > self._dynamicSetting.lastInteractiveTime then
      self._dynamicRedDotNum2 = 1
      needReddot = true
    end
  end
  if needReddot then
    Server.FriendServer.Events.evtFetchDynamicRedDot:Invoke()
  end
end

-- Original source @FriendServer.lua, lines 1953-1959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:TrySaveDynamicSetting]
FriendServer.TrySaveDynamicSetting = function(self)
  if self._dynamicDirty then
    loginfo("FriendServer:TrySaveDynamicSetting")
    self._dynamicDirty = false
    self:SaveDynamicSettingReq()
  end
end

-- Original source @FriendServer.lua, lines 1962-1964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetSelfDynamicRawData]
FriendServer.GetSelfDynamicRawData = function(self)
  return self._selfDynamicRawData
end

-- Original source @FriendServer.lua, lines 1973-1975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetIsAutoDynamic]
FriendServer.GetIsAutoDynamic = function(self)
  return self._dynamicSetting.bIsAutoDynamic
end

-- Original source @FriendServer.lua, lines 1977-1979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetIsShowStrange]
FriendServer.GetIsShowStrange = function(self)
  return self._dynamicSetting.bIsShowStrange
end

-- Original source @FriendServer.lua, lines 1981-1983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetLastSelfDynamicTime]
FriendServer.GetLastSelfDynamicTime = function(self)
  return self._dynamicSetting.lastSelfDynamicTime
end

-- Original source @FriendServer.lua, lines 1985-1987.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetLastInteractiveTime]
FriendServer.GetLastInteractiveTime = function(self)
  return self._dynamicSetting.lastInteractiveTime
end

-- Original source @FriendServer.lua, lines 1989-1992.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SetIsAutoDynamic]
FriendServer.SetIsAutoDynamic = function(self, bIsAutoDynamic)
  self._dynamicSetting.bIsAutoDynamic = bIsAutoDynamic
  self._dynamicDirty = true
end

-- Original source @FriendServer.lua, lines 1994-1997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SetIsShowStrange]
FriendServer.SetIsShowStrange = function(self, bIsShowStrange)
  self._dynamicSetting.bIsShowStrange = bIsShowStrange
  self._dynamicDirty = true
end

-- Original source @FriendServer.lua, lines 1999-2005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SetLastSelfDynamicTime]
FriendServer.SetLastSelfDynamicTime = function(self, lastSelfDynamicTime)
  self._dynamicSetting.lastSelfDynamicTime = lastSelfDynamicTime
  self._dynamicDirty = true
  if self._dynamicRedDotNum1 > 0 then
    self:_SetNewSelfDynamicNum(0)
  end
end

-- Original source @FriendServer.lua, lines 2007-2013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:SetLastInteractiveTime]
FriendServer.SetLastInteractiveTime = function(self, lastInteractiveTime)
  self._dynamicSetting.lastInteractiveTime = lastInteractiveTime
  self._dynamicDirty = true
  if self._dynamicRedDotNum2 > 0 then
    self:_SetNewInteractiveNum(0)
  end
end

-- Original source @FriendServer.lua, lines 2015-2017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetNewSelfDynamicNum]
FriendServer.GetNewSelfDynamicNum = function(self)
  return self._dynamicRedDotNum1
end

-- Original source @FriendServer.lua, lines 2019-2021.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetNewInteractiveNum]
FriendServer.GetNewInteractiveNum = function(self)
  return self._dynamicRedDotNum2
end

-- Original source @FriendServer.lua, lines 2023-2026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_SetNewSelfDynamicNum]
FriendServer.SetNewSelfDynamicNum = function(self, num)
  self._dynamicRedDotNum1 = num
  Server.FriendServer.Events.evtFetchDynamicRedDot:Invoke()
end

-- Original source @FriendServer.lua, lines 2028-2031.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:_SetNewInteractiveNum]
FriendServer.SetNewInteractiveNum = function(self, num)
  self._dynamicRedDotNum2 = num
  Server.FriendServer.Events.evtFetchDynamicRedDot:Invoke()
end

-- Original source @FriendServer.lua, lines 2033-2035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetDynamicServerTime]
FriendServer.GetDynamicServerTime = function(self)
  return self._dynamicServerTime
end

-- Original source @FriendServer.lua, lines 2037-2039.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:GetDynamicLocalTime]
FriendServer.GetDynamicLocalTime = function(self)
  return self._dynamicLocalTime
end

-- Original source @FriendServer.lua, lines 2044-2068.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:FetchFriendsBatchRegisterInfo]
FriendServer.FetchFriendsBatchRegisterInfo = function(self, playerIdList, fCallback)
  loginfo("FriendServer:FetchFriendsBatchRegisterInfo count:", #playerIdList)
  if not playerIdList or #playerIdList == 0 then
    return
  end

  local function onBatchResult(res)
    self.friendRollRegisterInfos = {}
    if res.result == 0 and res.player_register_list then
      for _, info in ipairs(res.player_register_list) do
        self.friendRollRegisterInfos[info.player_id] = info
      end
      if fCallback then
        fCallback()
      end
    else
      logerror("FriendServer:FetchFriendsBatchRegisterInfo batch failed, result:", res.result)
    end
  end

  local req = pb.CSRollBatchQueryRegisterInfoReq:New()
  req.player_id_list = playerIdList
  req:Request(onBatchResult, {bEnableHighFrequency = true})
end

-- Original source @FriendServer.lua, lines 2177-2188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReqQQGroupHasAuthGroup]
FriendServer.ReqQQGroupHasAuthGroup = function(self)
  local req = pb.CSFriendQQHasAuthGroupReq:New()
  req:Request(function(res)
    log("FriendServer:ReqQQGroupHasAuthGroup result:", res.result, "has_auth_group:", res.has_auth_group)
    if res.result == 0 then
      self.Events.evtQQGroupHasAuthGroupResult:Invoke(res.has_auth_group)
    else
      logerror("FriendServer:ReqQQGroupHasAuthGroup failed, result:", res.result)
      self.Events.evtQQGroupHasAuthGroupResult:Invoke(false)
    end
  end)
end

-- Original source @FriendServer.lua, lines 2193-2205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReqQQGroupAuthURL]
FriendServer.ReqQQGroupAuthURL = function(self)
  local req = pb.CSFriendQQGroupAuthURLReq:New()
  req:Request(function(res)
    log("FriendServer:ReqQQGroupAuthURL result:", res.result, "auth_url:", res.auth_url)
    if res.result ~= 0 then
      logerror("FriendServer:ReqQQGroupAuthURL failed, result:", res.result)
      self.Events.evtQQGroupAuthURLResult:Invoke(false, nil)
      return
    end
    self.Events.evtQQGroupAuthURLResult:Invoke(true, res.auth_url)
  end)
end

-- Original source @FriendServer.lua, lines 2209-2214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FriendServer][string:ReportGroupChatFlow]
FriendServer.ReportGroupChatFlow = function(self, clickForm)
  local flow = pb.GroupChatFlow:New()
  flow.ClickForm = clickForm
  LogAnalysisTool.AddTglog(flow)
  log("FriendServer:ReportGroupChatFlow clickForm:", clickForm)
end

return FriendServer
