-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FriendModule.FriendModule
-- Debug sources: @FriendModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FriendModule = {}

-- Original source @FriendModule.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:Ctor]
FriendModule.Ctor = function(self)
  self.nearTbl = {}
  self.RelationList = nil
  self._index = 0
  self._isInit = true
  self._lbsIsOpen = false
end

-- Original source @FriendModule.lua, lines 33-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnInitModule]
FriendModule.OnInitModule = function(self)
  self._CoTaskManager = CoTaskManager:NewIns()
  Facade.ProtoManager:AddNtfListener("CSFriendFavChangeNtf", self._OnMsgFriendFavChangeNtf, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtFriendLishChange, self.OnFriendLishChange, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtDynamicListChange, self.OnDynamicListChange, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtDynamicNewPraise, self.OnDynamicNewPrase, self)
  if IsPS5Family() then
    self.PS5SystemBlockUsers = nil
    self.PS5GameBlockUsers = nil
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetWorld())
    DFMOnlineIdentityManager.OnPlatformUserToUserPermissionCacheResetDelegate:Add(self.OnPS5BackFromSuspend, self)
    DFMOnlineIdentityManager.OnPlatformSystemUIOverlayStateChangedDelegate:Add(self.OnPS5UIOverlayStateChanged, self)
    self:AddLuaEvent(Module.Login.Config.Events.evtOnLoginSuccess, self.OnPS5LoginSuccess, self)
    self:AddLuaEvent(Server.FriendServer.Events.evtBlackList, self.OnPS5FriendBlockListFetch, self)
  end
  if IsBuildRegionGlobal then
    DiscordBindLogic.InitDiscordBindLogic()
  end
  QQGroupFriendLogic.InitQQGroupFriendLogic()
end

-- Original source @FriendModule.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnGameFlowChangeEnter]
FriendModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  self:_FavChangeMsg(gameFlowType)
end

-- Original source @FriendModule.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnGameFlowChangeLeave]
FriendModule.OnGameFlowChangeLeave = function(self)
end

-- Original source @FriendModule.lua, lines 74-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnDestroyModule]
FriendModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
  if IsBuildRegionGlobal then
    DiscordBindLogic.DeInitDiscordBindLogic()
  end
  QQGroupFriendLogic.DeInitQQGroupFriendLogic()
  self._CoTaskManager:StopAllCoroutines()
end

-- Original source @FriendModule.lua, lines 88-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnNearPlayerListGet]
FriendModule.OnNearPlayerListGet = function(self, relationRet)
  loginfo("OnNearPlayerListGet :")
  logtable(relationRet)
  self.RelationList = relationRet
  self._index = 0
  if self._isInit then
    self:GetNearPlayerList()
    self._isInit = false
  end
end

-- Original source @FriendModule.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnFriendLishChange]
FriendModule.OnFriendLishChange = function(self)
  loginfo("OnFriendLishChange")
  Module.Chat:SyncChatDataFromeServer(true)
end

-- Original source @FriendModule.lua, lines 105-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnDynamicListChange]
FriendModule.OnDynamicListChange = function(self, refreshType)
  loginfo("FriendModule:OnDynamicListChange:", refreshType)
  DynamicLogic.GetSelfDynamicData(refreshType)
end

-- Original source @FriendModule.lua, lines 110-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnDynamicNewPrase]
FriendModule.OnDynamicNewPrase = function(self, dynamicId)
  loginfo("FriendModule:OnDynamicNewPrase:", dynamicId)
  DynamicLogic.UpdateDynamicItemDataByPraise(dynamicId)
end

-- Original source @FriendModule.lua, lines 115-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetNearPlayerList]
FriendModule.GetNearPlayerList = function(self)
  self.nearTbl = {}
  if not self.RelationList then
    return
  end
  local size = self._index + 4
  for i = self._index, size do
    if i >= self.RelationList:Num() then
      break
    end
    if self.RelationList:Get(i) then
      local tmp = self.RelationList:Get(i)
      local playerTbl = {
        player_id = UGameplayBlueprintHelper.FStringToInt64(GetWorld(), tmp.openid),
        nick_name = tmp.userName,
        gender = tonumber(tmp.gender) == 1 and 0 or 1,
        pic_url = tmp.pictureUrl,
        distance = tmp.distance
      }
      loginfo("GetNearPlayerList() :", self._index)
      logtable(playerTbl)
      table.insert(self.nearTbl, playerTbl)
      self._index = self._index + 1
    end
  end
  return self.nearTbl
end

-- Original source @FriendModule.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetNearTbl]
FriendModule.GetNearTbl = function(self)
  return self.nearTbl
end

-- Original source @FriendModule.lua, lines 144-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:AddFriend]
FriendModule.AddFriend = function(self, playerId, applyType, delayCall, roomId, recommendId, platformId)
  if Server.AccountServer:GetPlayerId() == playerId then
    Module.CommonTips:ShowSimpleTip(Module.Friend.Config.addYouSelf)
    return
  end
  if self:CheckIsBlack(playerId) then
    Module.CommonTips:ShowSimpleTip(Module.Friend.Config.playerInYouBlack)
    return
  end
  if self:CheckIsGameFriend(playerId) then
    Module.CommonTips:ShowSimpleTip(Module.Friend.Config.playerInYouFriend)
    return
  end
  applyType = setdefault(applyType, FriendApplySource.InvalidApply)
  Server.FriendServer:AddFriend(playerId, "", applyType, delayCall, roomId, recommendId)
end

-- Original source @FriendModule.lua, lines 173-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:AddFriendInGame]
FriendModule.AddFriendInGame = function(self, playerId)
  if self.AddFriend then
    self:AddFriend(playerId, FriendApplySource.SettlementRecommendation)
  end
end

-- Original source @FriendModule.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetNewFriendApplyNum]
FriendModule.GetNewFriendApplyNum = function(self)
  return Server.FriendServer:GetNewFriendMsgNum()
end

-- Original source @FriendModule.lua, lines 184-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:_OnMsgFriendFavChangeNtf]
FriendModule.OnMsgFriendFavChangeNtf = function(self, res)
  loginfo("FriendModule:_OnMsgFriendFavChangeNtf")
  logtable(res, true)
  local playerIdMine = Server.AccountServer:GetPlayerId()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  Server.FriendServer:UpdateFavorabilityData(res.friend_id, res.change_value)
  self._msg = string.format(Module.Friend.Config.favChangeMsg[res.reason], res.nick_name, res.change_value)
  if playerIdMine ~= res.source_player_id then
    self._msg = nil
    return
  end
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) or curGameFlow == EGameFlowStageType.Lobby then
    Module.CommonTips:ShowSimpleTip(self._msg)
    self._msg = nil
  end
end

-- Original source @FriendModule.lua, lines 198-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:SetFriendRedPoint]
FriendModule.SetFriendRedPoint = function(self, widget)
  if widget then
    local num = Server.FriendServer:GetNewFriendMsgNum()
    if num <= 0 then
      widget:SetReddotVisible(false)
    elseif 99 <= num then
      widget:SetReddotVisible(true, EReddotType.Number)
      widget:SetContentText("99")
    else
      widget:SetReddotVisible(true, EReddotType.Number)
      widget:SetContentText(num)
    end
  end
end

-- Original source @FriendModule.lua, lines 213-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:SetFriendRedPointNotNum]
FriendModule.SetFriendRedPointNotNum = function(self, widget)
  if widget then
    local num = Server.FriendServer:GetNewFriendMsgNum()
    if num <= 0 then
      widget:SetReddotVisible(false)
    else
      widget:SetReddotVisible(true, EReddotType.Normal)
      loginfo("FriendModule:_RefreshFriendReddot() SetFriendRedPointNotNum")
    end
  end
end

-- Original source @FriendModule.lua, lines 225-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:_FavChangeMsg]
FriendModule.FavChangeMsg = function(self, curGameFlow)
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) and self._msg then
    loginfo("FriendModule:_FavChangeMsg", "msg", tostring(self._msg))
    Timer.DelayCall(2, function()
      Module.CommonTips:ShowSimpleTip(self._msg)
    end, self)
    self._msg = nil
  end
end

-- Original source @FriendModule.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:CheckIsFriend]
FriendModule.CheckIsFriend = function(self, playerId)
  return Server.FriendServer:CheckIsFriend(playerId)
end

-- Original source @FriendModule.lua, lines 241-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:CheckIsGameFriend]
FriendModule.CheckIsGameFriend = function(self, playerId)
  return Server.FriendServer:CheckIsGameFriend(playerId)
end

-- Original source @FriendModule.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:CheckIsFriendByNick]
FriendModule.CheckIsFriendByNick = function(self, nickName)
  return Server.FriendServer:CheckIsFriendByNick(nickName)
end

-- Original source @FriendModule.lua, lines 250-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetFriendList]
FriendModule.GetFriendList = function(self)
  local friendList = Server.FriendServer:GetFriendList()
  return friendList
end

-- Original source @FriendModule.lua, lines 255-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:CheckIsBlack]
FriendModule.CheckIsBlack = function(self, playerId)
  local blackList = Server.FriendServer:GetBlackList()
  if not blackList[tonumber(playerId)] then
    return false
  end
  return true
end

-- Original source @FriendModule.lua, lines 264-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetFriendScrBoxNum]
FriendModule.GetFriendScrBoxNum = function(self, scrollBoxSizeY, boxSizeY, scrBoxSpacingY, boxColumn)
  boxColumn = boxColumn and boxColumn or 1
  local num = math.floor(scrollBoxSizeY / (boxSizeY + scrBoxSpacingY) + 0.5) * boxColumn
  loginfo("FriendModule:GetFriendScrBoxNum:", num, scrollBoxSizeY, boxSizeY)
  return num
end

-- Original source @FriendModule.lua, lines 271-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:is_number]
FriendModule.is_number = function(self, text)
  for i = 1, StringUtil.GetRealWidth(text) do
    local a = string.sub(text, i, i)
    if string.byte(a) < 48 or string.byte(a) > 57 then
      return false
    end
  end
  return true
end

-- Original source @FriendModule.lua, lines 281-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:SetPlayerState]
FriendModule.SetPlayerState = function(self, stateWidget, friendInfo, Icon)
  FriendLogic.SetPlayerStateCode(stateWidget, friendInfo, Icon)
  return
end

-- Original source @FriendModule.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:IsConsolePlayer]
FriendModule.IsConsolePlayer = function(self, platID)
  return FriendLogic.IsConsolePlayer(platID)
end

-- Original source @FriendModule.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetPlatformIconPath]
FriendModule.GetPlatformIconPath = function(self, platID, isBlackVersion, skipFakeLogic)
  return FriendLogic.GetPlatformIconPath(platID, isBlackVersion, skipFakeLogic)
end

-- Original source @FriendModule.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetGamepadIconPath]
FriendModule.GetGamepadIconPath = function(self, isBlackVersion)
  return FriendLogic.GetGamepadIconPath(isBlackVersion)
end

-- Original source @FriendModule.lua, lines 300-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:SortFriendList]
FriendModule.SortFriendList = function(self, friendList)
  FriendLogic.SortFriendList(friendList)
  return
end

-- Original source @FriendModule.lua, lines 306-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnPS5BackFromSuspend]
FriendModule.OnPS5BackFromSuspend = function(self)
  loginfo("FriendModule:OnPS5BackFromSuspend")
  self:SyncPS5BlockListToGame()
end

-- Original source @FriendModule.lua, lines 312-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnPS5UIOverlayStateChanged]
FriendModule.OnPS5UIOverlayStateChanged = function(self, bIsSystemUIActive)
  loginfo("FriendModule:OnPS5UIOverlayStateChanged", bIsSystemUIActive)
  if not bIsSystemUIActive then
    self:SyncPS5BlockListToGame()
  end
end

-- Original source @FriendModule.lua, lines 320-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnPS5FriendBlockListFetch]
FriendModule.OnPS5FriendBlockListFetch = function(self, blacklist)
  loginfo("FriendModule:OnPS5FriendBlockListFetch", #blacklist)
  self.PS5GameBlockUsers = blacklist
end

-- Original source @FriendModule.lua, lines 326-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:OnPS5LoginSuccess]
FriendModule.OnPS5LoginSuccess = function(self)
  loginfo("FriendModule:OnPS5LoginSuccess")
  self.PS5GameBlockUsers = nil
  self.PS5SystemBlockUsers = nil
  Server.FriendServer:FetchFriendGetBlackList()
  self:SyncPS5BlockListToGame()
end

-- Original source @FriendModule.lua, lines 335-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:Co_SyncPS5BlockListToGame].<upvalue:ListSub>
FriendModule.Co_SyncPS5BlockListToGame = function(listA, listB)
  local MergeDict = {}
  local FinalList = {}
  for _, item in ipairs(listA) do
    MergeDict[item] = 0
  end
  for _, item in pairs(listB) do
    MergeDict[item] = nil
  end
  for k, v in pairs(MergeDict) do
    if v ~= nil then
      table.insert(FinalList, k)
    end
  end
  return FinalList
end

-- Original source @FriendModule.lua, lines 352-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:Co_SyncPS5BlockListToGame]
FriendModule.Co_SyncPS5BlockListToGame__L352_502 = function(self)
  loginfo("FriendModule:SyncPS5BlockListToGame Begin Wait Co Mutex")
  co_yield(CoLockMutex("FriendModule:SyncPS5BlockListToGame"))
  loginfo("FriendModule:SyncPS5BlockListToGame Begin Execute")
  while self.PS5GameBlockUsers == nil do
    co_yield(CoWaitForSeconds(0.5))
  end
  local receivedSystemBlockUsers = {}
  local HttpRequest, HttpResponse, bSucceeded = co_yield(CoAsynCallback(Server.FriendServer.ReqQueryPS5PlatformBlockList, Server.FriendServer))
  local UDFMGameUrlGenerator = import("DFMGameUrlGenerator")
  local UDFMGameUrlGeneratorIns = UDFMGameUrlGenerator.Get(GetGameInstance())
  local queryRes = UDFMGameUrlGeneratorIns:GenerateQueryPS5PlatformBlockListRes(HttpResponse:GetContentAsString())
  loginfo("FriendModule:SyncPS5BlockListToGame Fetch BlackList Content String - ", HttpResponse:GetContentAsString())
  Server.FriendServer.platformBlockList = queryRes.BlockOpenIdList
  if Server and Server.FriendServer then
    Server.FriendServer.platformBlockSetStr = {}
    for _, openIdStr in ipairs(queryRes.BlockOpenIdList or {}) do
      Server.FriendServer.platformBlockSetStr[openIdStr] = true
    end
    logwarning("FriendModule:SyncPS5BlockListToGame platformBlockSetStr length ", #Server.FriendServer.platformBlockSetStr)
  end
  for _, blockPlayerIdOnPlatform in ipairs(queryRes.BlockOpenIdList) do
    local blockPlayerIdOnPlatformAsInt64 = ULuautils.GetUInt64StrToInt64(blockPlayerIdOnPlatform)
    table.insert(receivedSystemBlockUsers, blockPlayerIdOnPlatformAsInt64)
  end
  local prevBlockUsers = self.PS5SystemBlockUsers
  self.PS5SystemBlockUsers = {}
  for i, openid in ipairs(receivedSystemBlockUsers) do
    local reqArgs = {player_id = openid, client_flag = 0}
    local res = co_yield(CoPbRequest(pb.CSAccountGetPlayerProfileReq, reqArgs, {bEnableHighFrequency = true}, 5))
    if res == nil then
      logerror("FriendModule:SyncPS5BlockListToGame CSAccountGetPlayerProfileReq timeout after 5 seconds!")
    elseif res.result == 0 then
      table.insert(self.PS5SystemBlockUsers, openid)
    else
      loginfo("FriendModule:SyncPS5BlockListToGame OpenId not registered ever!", res.result, openid)
    end
  end
  loginfo("FriendModule:SyncPS5BlockListToGame Current System Block Users : ", table.dump(self.PS5SystemBlockUsers))
  if prevBlockUsers ~= nil and #prevBlockUsers == #self.PS5SystemBlockUsers then
    local Additional = ListSub(prevBlockUsers, self.PS5SystemBlockUsers)
    if #Additional == 0 then
      loginfo("FriendModule:SyncPS5BlockListToGame No Change in Platform BlackList")
      return
    end
  end
  loginfo("FriendModule:SyncPS5BlockListToGame Platform BlackList Change Detected")
  local CurrentInGameBlockedPS5Users = {}
  local AllInGameBlockedUsers = {}
  loginfo("FriendModule:SyncPS5BlockListToGame Game BlackList :", table.dump(Server.FriendServer:GetBlackList()))
  for blockUserId, val in pairs(Server.FriendServer:GetBlackList()) do
    table.insert(AllInGameBlockedUsers, blockUserId)
    local reqArgs = {player_id = blockUserId, client_flag = 0}
    local res = co_yield(CoPbRequest(pb.CSAccountGetPlayerProfileReq, reqArgs, {bEnableHighFrequency = true}, 5))
    if res == nil then
      logerror("FriendModule:SyncPS5BlockListToGame CSAccountGetPlayerProfileReq timeout after 5 seconds!")
    elseif res.result == 0 and res.plat_id == Server.AccountServer:GetPlatIdType() then
      table.insert(CurrentInGameBlockedPS5Users, blockUserId)
    else
      loginfo("FriendModule:SyncPS5BlockListToGame Not in current platform", blockUserId, res.result, res.plat_id)
    end
  end
  loginfo("FriendModule:SyncPS5BlockListToGame CurrentBlockedPS5Users", table.dump(CurrentInGameBlockedPS5Users))
  local UsersToBlock = ListSub(self.PS5SystemBlockUsers, AllInGameBlockedUsers)
  local UsersToUnblock = ListSub(CurrentInGameBlockedPS5Users, self.PS5SystemBlockUsers)
  loginfo("FriendModule:SyncPS5BlockListToGame UsersToBlock", table.dump(UsersToBlock))
  loginfo("FriendModule:SyncPS5BlockListToGame UsersToUnblock", table.dump(UsersToUnblock))
  if #UsersToBlock == 0 and #UsersToUnblock == 0 then
    return
  end
  for _, UnblockPlayerIdOnPlatform in ipairs(UsersToUnblock) do
    local reqArgs = {remove_player = UnblockPlayerIdOnPlatform, remove_all = false}
    local res = co_yield(CoPbRequest(pb.CSFriendRemoveBlackListReq, reqArgs, nil, 5))
    if res == nil then
      logerror("FriendModule:SyncPS5BlockListToGame CSFriendRemoveBlackListReq timeout after 5 seconds!")
    elseif res.result ~= 0 then
      logerror("FriendModule:SyncPS5BlockListToGame UnBlock User Failed", UnblockPlayerIdOnPlatform)
    end
  end
  local needRemove24029 = table.indexof(ProtoDefaultConfig.NoNeedTipsCode, 24029) == 0
  if needRemove24029 then
    table.insert(ProtoDefaultConfig.NoNeedTipsCode, 24029)
  end
  for _, blockPlayerIdOnPlatform in ipairs(UsersToBlock) do
    local reqArgs = {player_id = blockPlayerIdOnPlatform}
    local res = co_yield(CoPbRequest(pb.CSFriendBlockPlayerReq, reqArgs, nil, 5))
    if res == nil then
      logerror("FriendModule:SyncPS5BlockListToGame CSFriendBlockPlayerReq timeout after 5 seconds!")
    elseif res.result ~= 0 then
      logerror("FriendModule:SyncPS5BlockListToGame Block User Failed", blockPlayerIdOnPlatform)
      if res.result == 24029 then
        Module.CommonTips:ShowSimpleTip(Module.Friend.Config.UnableToSyncBlackListForBlackListIsFull)
        break
      end
    end
  end
  if needRemove24029 then
    table.remove(ProtoDefaultConfig.NoNeedTipsCode, table.indexof(ProtoDefaultConfig.NoNeedTipsCode, 24029))
  end
  Server.FriendServer:FetchApplyPlayerList()
  Server.FriendServer:FetchFriendGetBlackList()
  Server.FriendServer:FetchFriendSectionList()
end

-- Original source @FriendModule.lua, lines 504-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:SyncPS5BlockListToGame]
FriendModule.SyncPS5BlockListToGame = function(self)
  self._CoTaskManager:StartCoroutine(self.Co_SyncPS5BlockListToGame, self)
end

-- Original source @FriendModule.lua, lines 509-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:CheckCanReservation]
FriendModule.CheckCanReservation = function(self, friendInfo)
  return FriendLogic.CheckCanReservation(friendInfo)
end

-- Original source @FriendModule.lua, lines 514-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetSelfLoginInvisible]
FriendModule.GetSelfLoginInvisible = function(self)
  return Module.SystemSetting:GetInvisibleState()
end

-- Original source @FriendModule.lua, lines 519-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:IsFriendOffLineOrInvisible]
FriendModule.IsFriendOffLineOrInvisible = function(self, state, playerId)
  return FriendLogic.IsFriendOffLineOrInvisible(state, playerId)
end

-- Original source @FriendModule.lua, lines 523-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetIsDiscordBinded]
FriendModule.GetIsDiscordBinded = function(self)
  return Module.Friend.Field:GetIsDiscordBinded()
end

-- Original source @FriendModule.lua, lines 527-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:SetIsDiscordBinded]
FriendModule.SetIsDiscordBinded = function(self, bIsDiscordBinded)
  return Module.Friend.Field:SetIsDiscordBinded(bIsDiscordBinded)
end

-- Original source @FriendModule.lua, lines 531-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetIsDiscordFriendBinded]
FriendModule.GetIsDiscordFriendBinded = function(self)
  return Module.Friend.Field:GetIsDiscordFriendBinded()
end

-- Original source @FriendModule.lua, lines 535-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:SetIsDiscordFriendBinded]
FriendModule.SetIsDiscordFriendBinded = function(self, bIsDiscordFriendBinded)
  return Module.Friend.Field:SetIsDiscordFriendBinded(bIsDiscordFriendBinded)
end

-- Original source @FriendModule.lua, lines 539-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:InitFriendRank]
FriendModule.InitFriendRank = function(self, rankIconWidget, rankNameWidget, friendInfo)
  FriendLogic.InitFriendRank(rankIconWidget, rankNameWidget, friendInfo)
end

-- Original source @FriendModule.lua, lines 543-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetCurInviteStateValue]
FriendModule.GetCurInviteStateValue = function(playerInfo)
  if not FriendLogic.IsTheSamePlatformWithMe(playerInfo) then
    loginfo("FriendModule.GetCurInviteStateValue not the same platform")
    return Module.Friend.Config.InviteStateEnum.CanNotInvite
  end
  local state = Module.Social:GetOnlinePlayerStateFromStateCode(playerInfo.state)
  if Module.Friend:IsFriendOffLineOrInvisible(state, playerInfo.player_id) then
    loginfo("FriendModule.GetCurInviteStateValue target player is notOnline or invisible")
    return Module.Friend.Config.InviteStateEnum.CanNotInvite
  end
  local PlayerTeamId = playerInfo.team_id
  local SelfPlayerId = Server.TeamServer:GetTeamId()
  if PlayerTeamId ~= 0 and SelfPlayerId ~= 0 and PlayerTeamId == SelfPlayerId then
    loginfo("FriendModule.GetCurInviteStateValue target player is in my team")
    return Module.Friend.Config.InviteStateEnum.CanNotInvite
  end
  if state == GlobalPlayerStateEnums.EPlayerState_InMatch then
    if Server.ArmedForceServer:GetCurArmedForceMode() ~= playerInfo.game_mode then
      loginfo("FriendModule.GetCurInviteStateValue target player is diffrent mode gaming")
      return Module.Friend.Config.InviteStateEnum.CanNotInvite
    end
    if IsConsole() then
      loginfo("FriendModule.GetCurInviteStateValue my platform is Console")
      return Module.Friend.Config.InviteStateEnum.CanNotInvite
    end
    if PlayerTeamId ~= 0 then
      return Module.Friend.Config.InviteStateEnum.DisplayPreApply
    end
    return Module.Friend.Config.InviteStateEnum.DisplayPreInvite
  end
  if Module.Social:IsInvite(playerInfo) then
    return Module.Friend.Config.InviteStateEnum.DisplayInvite
  else
    return Module.Friend.Config.InviteStateEnum.DisplayApply
  end
end

-- Original source @FriendModule.lua, lines 598-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetCurrentIconPath]
FriendModule.GetCurrentIconPath = function(self)
  return DynamicLogic.GetCurrentIconPath()
end

-- Original source @FriendModule.lua, lines 603-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetIconPathByMomentTypeId]
FriendModule.GetIconPathByMomentTypeId = function(self, momentTypeId)
  return DynamicLogic.GetIconPathByMomentTypeId(momentTypeId)
end

-- Original source @FriendModule.lua, lines 608-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:GetRichTextByMomentTypeId]
FriendModule.GetRichTextByMomentTypeId = function(self, momentTypeId)
  return DynamicLogic.GetRichTextByMomentTypeId(momentTypeId)
end

-- Original source @FriendModule.lua, lines 617-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:QueryQQGroupBindState]
FriendModule.QueryQQGroupBindState = function(self)
  QQGroupFriendLogic.QueryQQGroupBindState()
end

-- Original source @FriendModule.lua, lines 622-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:BindQQGroup]
FriendModule.BindQQGroup = function(self)
  QQGroupFriendLogic.BindQQGroup()
end

-- Original source @FriendModule.lua, lines 627-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:JoinNewQQGroup]
FriendModule.JoinNewQQGroup = function(self)
  QQGroupFriendLogic.JoinNewQQGroup()
end

-- Original source @FriendModule.lua, lines 632-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:CheckQQGroupVisible]
FriendModule.CheckQQGroupVisible = function(self)
  local moduleId = SwitchModuleID.ModuleQQGroupSocial
  local checkResultFirst = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemQQGroupSocial, nil)
  local checkResult = Server.ModuleUnlockServer:IsModuleUnlock(moduleId)
  if checkResultFirst == EFirstLockResult.Open and checkResult then
    return true
  else
    return false
  end
end

-- Original source @FriendModule.lua, lines 646-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.FriendModule][string:ReportGroupChatFlow]
FriendModule.ReportGroupChatFlow = function(self, clickForm)
  QQGroupFriendLogic.ReportGroupChatFlow(clickForm)
end

return FriendModule
