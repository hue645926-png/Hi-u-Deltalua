-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLModule.SOLModule
-- Debug sources: @SOLModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLModule = {}

-- Original source @SOLModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:OnInitModule]
SOLModule.OnInitModule = function(self)
  self.parkourRankActors = {}
end

-- Original source @SOLModule.lua, lines 26-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:OnGameFlowChangeEnter]
SOLModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  local preGameFlowType = Facade.GameFlowManager:GetPreGameFlow()
  if gameFlowType == EGameFlowStageType.Game and (preGameFlowType == EGameFlowStageType.Lobby or preGameFlowType == EGameFlowStageType.LobbyToGame) then
    loginfo("[ GameFlow Debug ] *******  SOLModule:OnGameFlowChangeEnter-----------SOLStage")
    SOLLogic.OnEnterSOLProcess()
    bFromLobby = true
  end
end

-- Original source @SOLModule.lua, lines 37-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:OnGameFlowChangeLeave]
SOLModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  local preGameFlowType = Facade.GameFlowManager:GetPreGameFlow()
  if gameFlowType == EGameFlowStageType.Game and bFromLobby then
    loginfo("[ GameFlow Debug ] *******  SOLModule:OnGameFlowChangeLeave-----------SOLStage")
    SOLLogic.OnLeaveSOLProcess()
    bFromLobby = false
  end
end

-- Original source @SOLModule.lua, lines 50-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:RequestParkourLocalPlayerData]
SOLModule.RequestParkourLocalPlayerData = function(self, parkourRankActor, parkourId, localPlayerUin)
  loginfo("SOLModule:RequestParkourLocalPlayerData")
  if not isvalid(parkourRankActor) then
    return
  end
  self.parkourRankActors[parkourId] = parkourRankActor

  local function OnCSRankBatchGetAuxDataRes(res)
    loginfo("SOLModule:RequestParkourLocalPlayerData, OnCSRankBatchGetAuxDataRes")
    if res.result == 0 then
      local rankItem = FParkourRankDataItem()
      for index, player_aux_data in ipairs(res.player_aux_data) do
        for key, rank_aux_data in pairs(player_aux_data.rank_aux_data_list) do
          if rank_aux_data.rank_data_type == RankDataType.SOL_PARKTOUR and rank_aux_data.extra_key == tostring(parkourId) then
            rankItem.TimeInMSec = rank_aux_data.score
            if self.parkourRankActors[parkourId] then
              self.parkourRankActors[parkourId]:OnResquestLocalPlayerData(rankItem)
              return
            end
          end
        end
      end
      if self.parkourRankActors[parkourId] then
        self.parkourRankActors[parkourId]:OnResquestLocalPlayerData(rankItem)
      end
    else
      logerror("SOLModule:RequestParkourLocalPlayerData, OnCSRankBatchGetAuxDataRes, res.result = " .. res.result)
    end
  end

  local req = pb.CSRankBatchGetAuxDataReq:New()
  req.player_ids = {localPlayerUin}
  req:Request(OnCSRankBatchGetAuxDataRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @SOLModule.lua, lines 85-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:RequestParkourRankData]
SOLModule.RequestParkourRankData = function(self, parkourRankActor, parkourId, rankNum)
  loginfo("SOLModule:RequestParkourRankData")
  if not isvalid(parkourRankActor) then
    return
  end
  self.parkourRankActors[parkourId] = parkourRankActor

  local function OnCSRankGetListRes(res)
    loginfo("SOLModule:RequestParkourRankData, OnCSRankGetListRes")
    if res.result == 0 then
      local rstList = {}
      for index, item in ipairs(res.list) do
        local rankItem = FParkourRankDataItem()
        rankItem.Rank = index - 1
        rankItem.PlayerUin = item.player_id
        rankItem.PlayerName = item.nick_name
        rankItem.TimeInMSec = item.score
        table.insert(rstList, rankItem)
      end
      local rankItem = FParkourRankDataItem()
      rankItem.Rank = 999
      rankItem.PlayerName = "-"
      rankItem.TimeInMSec = -1
      if res.last_rank_item ~= nil and res.last_rank_item.player_id ~= 0 then
        rankItem.PlayerName = res.last_rank_item.nick_name
        rankItem.TimeInMSec = res.last_rank_item.score
        table.insert(rstList, rankItem)
      end
      loginfo("SOLModule:RequestParkourRankData, OnCSRankGetListRes, rstList num = " .. #rstList)
      if self.parkourRankActors[parkourId] then
        self.parkourRankActors[parkourId]:OnResquestRankData(rstList)
      end
    else
      logerror("SOLModule:RequestParkourRankData, OnCSRankGetListRes, res.result = " .. res.result)
    end
  end

  local req = pb.CSRankGetListReq:New()
  req.rank_data_type = RankDataType.SOL_PARKTOUR
  req.adcode = 0
  req.page_size = rankNum
  req.page_num = 1
  local extraKey = pb.ExtraKey:New()
  extraKey.parkour_route_id = parkourId
  req.extra_key = extraKey
  req:Request(OnCSRankGetListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @SOLModule.lua, lines 133-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:CSFriendListReq]
SOLModule.CSFriendListReq = function(self, page_index, callback)
  loginfo("SOLModule:CSFriendListReq: page_index " .. page_index)
  local req = pb.CSFriendListReq:New()
  req.page_index = page_index
  req.friend_type = FriendType.GameFriend
  req.should_print_tlog = false
  req:Request(callback, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @SOLModule.lua, lines 142-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:RequestParkourFriendData]
SOLModule.RequestParkourFriendData = function(self, parkourRankActor, parkourId)
  loginfo("SOLModule:RequestParkourFriendData")
  if not isvalid(parkourRankActor) then
    return
  end
  self.parkourRankActors[parkourId] = parkourRankActor
  self.GameFriendIdList = {}
  self.GameFriendNameMap = {}
  local page_index = 0
  local total_page = -1

  local function OnCSFriendListRes(res)
    loginfo("SOLModule:RequestParkourFriendData, OnCSFriendListRes")
    if res.result == 0 then
      total_page = res.total_page
      for _, friendInfo in ipairs(res.player_list) do
        table.insert(self.GameFriendIdList, friendInfo.player_id)
        self.GameFriendNameMap[friendInfo.player_id] = friendInfo.nick_name
      end
      if total_page > page_index + 1 then
        page_index = page_index + 1
        self:CSFriendListReq(page_index, OnCSFriendListRes)
      else
        self:OnGotAllFriends(parkourId)
      end
    else
      logerror("SOLModule:RequestParkourFriendData, OnCSFriendListRes, res.result = " .. res.result)
    end
  end

  self:CSFriendListReq(page_index, OnCSFriendListRes)
end

-- Original source @SOLModule.lua, lines 175-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:OnGotAllFriends]
SOLModule.OnGotAllFriends = function(self, parkourId)
  loginfo("SOLModule:OnGotAllFriends")
  if not self.GameFriendIdList or #self.GameFriendIdList <= 0 then
    loginfo("SOLModule:OnGotAllFriends, self.GameFriendIdList is empty")
    local rstList = {}
    if self.parkourRankActors[parkourId] then
      self.parkourRankActors[parkourId]:OnResquestFriendData(rstList)
    end
    return
  end

  local function OnCSRankBatchGetAuxDataRes(res)
    loginfo("SOLModule:OnGotAllFriends, OnCSRankBatchGetAuxDataRes")
    if res.result == 0 then
      local rstList = {}
      for index, player_aux_data in ipairs(res.player_aux_data) do
        for key, rank_aux_data in pairs(player_aux_data.rank_aux_data_list) do
          if rank_aux_data.rank_data_type == RankDataType.SOL_PARKTOUR and rank_aux_data.extra_key == tostring(parkourId) then
            local rankItem = FParkourRankDataItem()
            rankItem.PlayerUin = player_aux_data.player_id
            rankItem.PlayerName = self.GameFriendNameMap[player_aux_data.player_id]
            rankItem.TimeInMSec = rank_aux_data.score
            table.insert(rstList, rankItem)
            break
          end
        end
      end
      if self.parkourRankActors[parkourId] then
        self.parkourRankActors[parkourId]:OnResquestFriendData(rstList)
      end
    else
      logerror("SOLModule:OnGotAllFriends, OnCSRankBatchGetAuxDataRes, res.result = " .. res.result)
    end
  end

  local req = pb.CSRankBatchGetAuxDataReq:New()
  req.player_ids = self.GameFriendIdList
  req:Request(OnCSRankBatchGetAuxDataRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @SOLModule.lua, lines 223-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:CheckMsgIsValid]
SOLModule.CheckMsgIsValid = function(self, InRequestActor, Inmatch_mode_id, Inds_roomid)
  local req = pb.CSSupportTreasureDiggingMessageRecordReq:New()
  req.match_mode_id = Inmatch_mode_id
  req.ds_room_id = Inds_roomid
  req.message = InRequestActor.MessageContent
  req.slot_id = InRequestActor.TreasureID
  self.RequestActor = InRequestActor
  req:Request(function(res)
    if self.RequestActor ~= nil then
      self.RequestActor:OnCheckSendMsgResult(res.result)
      self.RequestActor = nil
    end
  end)
end

-- Original source @SOLModule.lua, lines 243-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:GetUnicodeConf]
SOLModule.GetUnicodeConf = function(self, Obj)
  self.CacheNameConfigObj = Obj
  local res = Server.SDKInfoServer:GetPlayerNameConf()
  if res then
    self:RecvUnicodeConf(res)
  else
    local req = pb.CSAccountGetUnicodeConfReq:New()
    req:Request(function(res)
      if self.CacheNameConfigObj ~= nil then
        self:RecvUnicodeConf(res)
      end
    end)
  end
end

-- Original source @SOLModule.lua, lines 260-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLModule.SOLModule][string:RecvUnicodeConf]
SOLModule.RecvUnicodeConf = function(self, res)
  if not self.CacheNameConfigObj then
    return
  end
  if res.result and res.result == 0 then
    self.CacheNameConfigObj:SetDefaultLength(res.default_char_num)
    for _, countItem in ipairs(res.count_chars) do
      local NewItem = FUnicodeCharCountItem()
      NewItem.charNum = countItem.charNum
      NewItem.minRune = countItem.minRune
      NewItem.maxRune = countItem.maxRune
      self.CacheNameConfigObj:AddItem(NewItem)
    end
    self.CacheNameConfigObj = nil
  end
end

return SOLModule
