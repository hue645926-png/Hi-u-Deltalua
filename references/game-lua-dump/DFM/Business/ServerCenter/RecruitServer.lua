-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.RecruitServer
-- Debug sources: @RecruitServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecruitServer = {}

-- Original source @RecruitServer.lua, lines 10-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:Ctor]
RecruitServer.Ctor = function(self)
  loginfo("RecruitServer:Ctor")
  self.Events = {
    evtOnLoadMiniChatRecruitmentList = LuaEvent:NewIns("RecruitServer.evtOnLoadMiniChatRecruitmentList"),
    evtOnLoadRecommendRecruitmentList = LuaEvent:NewIns("RecruitServer.evtOnLoadRecommendRecruitmentList"),
    evtOnRecruitmentPublished = LuaEvent:NewIns("RecruitServer.evtOnRecruitmentPublished"),
    evtOnRecruitmentEnded = LuaEvent:NewIns("RecruitServer.evtOnRecruitmentEnded"),
    evtOnRecruitmentStateChanged = LuaEvent:NewIns("RecruitServer.evtOnRecruitmentStateChanged"),
    evtOnUpdateRecommendRecruitmentList = LuaEvent:NewIns("RecruitServer.evtOnUpdateRecommendRecruitmentList")
  }
end

-- Original source @RecruitServer.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:OnDestroyServer]
RecruitServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @RecruitServer.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:OnInitServer]
RecruitServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSRecruitmentStateChangeNtf", self.OnCSRecruitmentStateChangeNtf, self)
end

-- Original source @RecruitServer.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:FetchServerData]
RecruitServer.FetchServerData = function(self)
  self:FetchRecruitData()
end

-- Original source @RecruitServer.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:OnLoadingLogin2Frontend]
RecruitServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchRecruitData()
end

-- Original source @RecruitServer.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:OnLoadingFrontend2Game]
RecruitServer.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @RecruitServer.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:FetchRecruitData]
RecruitServer.FetchRecruitData = function(self)
  self._recruitmentList = {}
end

-- Original source @RecruitServer.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:GetRecruitmentList]
RecruitServer.GetRecruitmentList = function(self)
  return self._recruitmentList or {}
end

-- Original source @RecruitServer.lua, lines 59-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:ReqPublishRecruitment]
RecruitServer.ReqPublishRecruitment = function(self, filter)
  local function fOnCSRecruitmentPostTRes(res)
    if res.result == 0 then
      self.Events.evtOnRecruitmentPublished:Invoke()
    end
  end

  local req = pb.CSRecruitmentPostTReq:New()
  req.team_id = Server.TeamServer:GetTeamID()
  req.worldchat_room_id = Server.FrontEndChatServer:GetRoomId()
  req.filter = filter
  req:Request(fOnCSRecruitmentPostTRes)
end

-- Original source @RecruitServer.lua, lines 73-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:ReqEditRecruitment]
RecruitServer.ReqEditRecruitment = function(self, filter)
  local function fOnCSRecruitmentEditTRes(res)
    if res.result == 0 then
      self.Events.evtOnRecruitmentPublished:Invoke()
    end
  end

  local req = pb.CSRecruitmentEditTReq:New()
  req.team_id = Server.TeamServer:GetTeamID()
  req.filter = filter
  req.worldchat_room_id = Server.FrontEndChatServer:GetRoomId()
  req:Request(fOnCSRecruitmentEditTRes)
end

-- Original source @RecruitServer.lua, lines 87-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:ReqStopRecruitment]
RecruitServer.ReqStopRecruitment = function(self, fCallback)
  local function fOnCSRecruitmentEndTRes(res)
    if res.result == 0 then
      self.Events.evtOnRecruitmentEnded:Invoke()
      
      if fCallback then
        fCallback()
      end
    end
  end

  local req = pb.CSRecruitmentEndTReq:New()
  req.team_id = Server.TeamServer:GetTeamID()
  req.worldchat_room_id = Server.FrontEndChatServer:GetRoomId()
  req:Request(fOnCSRecruitmentEndTRes)
end

-- Original source @RecruitServer.lua, lines 103-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:ReqFetchMiniChatRecruitment]
RecruitServer.ReqFetchMiniChatRecruitment = function(self, lastIndex, roomId, bIsInMp)
  local function fOnCSRecruitmentFetchTRes(res)
    if res.result == 0 then
      self.Events.evtOnLoadMiniChatRecruitmentList:Invoke(res.info, res.last_index)
    end
  end

  local req = pb.CSRecruitmentFetchTReq:New()
  req.last_index = lastIndex
  req.worldchat_room_id = roomId
  req.game_mode = bIsInMp and 2 or 1
  req:Request(fOnCSRecruitmentFetchTRes)
end

-- Original source @RecruitServer.lua, lines 141-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:ReqFetchRecommendRecruitment]
RecruitServer.ReqFetchRecommendRecruitment = function(self, filter, teamIds, fCustomCallback)
  local function fOnCSRecruitmentRecommendTRes(res)
    if res.result == 0 then
      if fCustomCallback then
        fCustomCallback(res)
      end
      self.Events.evtOnLoadRecommendRecruitmentList:Invoke(res.info_list)
    end
  end

  local req = pb.CSRecruitmentRecommendTReq:New()
  req.team_id_list = teamIds
  req.filter = filter
  req:Request(fOnCSRecruitmentRecommendTRes, {bEnableHighFrequency = true})
end

-- Original source @RecruitServer.lua, lines 158-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:ReqUpdateRecommendRecruitment]
RecruitServer.ReqUpdateRecommendRecruitment = function(self, listInfo, bIsInMp, filter)
  local function fOnCSRecruitmentUpdateStateTRes(res)
    if res.result == 0 then
      self.Events.evtOnUpdateRecommendRecruitmentList:Invoke(res.info_list)
    end
  end

  local req = pb.CSRecruitmentUpdateStateTReq:New()
  req.update_key_list = listInfo
  req.game_mode = bIsInMp and 2 or 1
  req.filter = filter
  req:Request(fOnCSRecruitmentUpdateStateTRes)
end

-- Original source @RecruitServer.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:OnCSRecruitmentStateChangeNtf]
RecruitServer.OnCSRecruitmentStateChangeNtf = function(self, ntf)
  self.Events.evtOnRecruitmentStateChanged:Invoke(ntf.state, ntf.info)
end

-- Original source @RecruitServer.lua, lines 178-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:ReqTeamCode]
RecruitServer.ReqTeamCode = function(self, teamID, callBack)
  local req = pb.CSTeamGetShortNumTReq:New()
  req.team_id = teamID
  req:Request(function(res)
    callBack(teamID, res)
  end, {bEnableHighFrequency = true})
end

-- Original source @RecruitServer.lua, lines 187-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecruitServer][string:ReqTeamJoinByCode]
RecruitServer.ReqTeamJoinByCode = function(self, teamCode, callBack)
  local req = pb.CSTeamJoinByShortNumReq:New()
  req.team_short_num_id = teamCode
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  req:Request(function(res)
    if res.result == 0 then
      callBack()
      Server.TeamServer:SetTeamInfos(res.Info)
      Server.TeamServer.Events.evtJoinTeam:Invoke(res.Info.TeamID)
    elseif res.result == Err.TeamRollNotRegister then
      Server.TeamServer.Events.evtTeamRollNotRegister:Invoke()
    end
  end, {bEnableHighFrequency = true})
end

return RecruitServer
