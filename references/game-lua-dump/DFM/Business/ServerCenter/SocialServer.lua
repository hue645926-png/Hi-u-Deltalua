-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.SocialServer
-- Debug sources: @SocialServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SocialServer = {}

-- Original source @SocialServer.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:Ctor]
SocialServer.Ctor = function(self)
end

-- Original source @SocialServer.lua, lines 18-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:ReqOnlineFriendList]
SocialServer.ReqOnlineFriendList = function(self, fCallback)
  local function fOnCSFriendOnlinePlayerListRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSFriendOnlinePlayerListReq:New()
  req:Request(fOnCSFriendOnlinePlayerListRes)
end

-- Original source @SocialServer.lua, lines 29-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:ReqFriendList]
SocialServer.ReqFriendList = function(self, fCallback)
  local function fOnCSFriendPlayerListRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSFriendListReq:New()
  req:Request(fOnCSFriendPlayerListRes)
end

-- Original source @SocialServer.lua, lines 40-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:ReqCoPlayerList]
SocialServer.ReqCoPlayerList = function(self, fCallback)
  local function fOnCSCoPlayerFriendListRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSCoPlayerFriendListReq:New()
  req:Request(fOnCSCoPlayerFriendListRes, {bEnableHighFrequency = true})
end

-- Original source @SocialServer.lua, lines 51-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:ReqFace2Face]
SocialServer.ReqFace2Face = function(self, key, bjoin, match_mode_info, fCallback)
  local function onFaceToFaceRoomTRes(res)
    if res.result == 0 and fCallback then
      fCallback(res.player_list, res.leader_id)
    end
  end

  local req = pb.CSFaceToFaceRoomTReq:New()
  req.key = tonumber(key)
  req.type = Face2FaceType.Face2FaceTeam
  req.is_join = bjoin
  req.team_id = Server.TeamServer:GetTeamID()
  req.match_mode_info = match_mode_info
  req:Request(onFaceToFaceRoomTRes)
end

-- Original source @SocialServer.lua, lines 68-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:ReqPlayerState]
SocialServer.ReqPlayerState = function(self, playerList, fCallback)
  local function onCSStateBatchGetInfoReq(res)
    if res.result == 0 then
    end
    if fCallback ~= nil then
      fCallback(res.player_info or {})
    end
  end

  local req = pb.CSStateBatchGetInfoReq:New()
  req.player_id = playerList
  req:Request(onCSStateBatchGetInfoReq, {bEnableHighFrequency = true})
end

-- Original source @SocialServer.lua, lines 82-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:ReqTipsPlayerState]
SocialServer.ReqTipsPlayerState = function(self, playerId, fCallback)
  local function onCSPlayerCopyGetCardWindowInfoRes(res)
    if res.result == 0 then
    end
    if fCallback ~= nil then
      fCallback(res)
    end
  end

  local req = pb.CSPlayerCopyGetCardWindowInfoReq:New()
  req.player_id = playerId
  req:Request(onCSPlayerCopyGetCardWindowInfoRes, {bEnableHighFrequency = true})
end

-- Original source @SocialServer.lua, lines 97-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:ReqQueryUID]
SocialServer.ReqQueryUID = function(self, openId, fCallback)
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if IsBuildRegionGlobal() then
    local UDFMGameUrlGeneratorIns = UDFMGameUrlGenerator.Get(GetGameInstance())
    local queryInfo = UDFMGameUrlGeneratorIns:CreateQueryUIDInfo(openId)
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

-- Original source @SocialServer.lua, lines 119-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SocialServer][string:ReqQueryOpenID]
SocialServer.ReqQueryOpenID = function(self, UID, fCallback)
  if IsBuildRegionGlobal() then
    local UDFMGameUrlGeneratorIns = UDFMGameUrlGenerator.Get(GetGameInstance())
    local queryInfo = UDFMGameUrlGeneratorIns:CreateQueryOpenIDInfo(UID)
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

return SocialServer
