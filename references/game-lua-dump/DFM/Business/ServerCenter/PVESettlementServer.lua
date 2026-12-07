-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.PVESettlementServer
-- Debug sources: @PVESettlementServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PVESettlementServer = {}

-- Original source @PVESettlementServer.lua, lines 10-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:Ctor]
PVESettlementServer.Ctor = function(self)
  self.Events = {
    evtReceivePVESettlementNtf = LuaEvent:NewIns("PVESettlementServer.evtReceivePVESettlementNtf")
  }
  self.playTime = 10
  self.level = 10
  self.settlementInfo = {}
  self.playerInfo = {}
  self.firstAwardInfo = {}
  self.dailyAwardInfo = {}
  self.teammateArray = {}
  self.seasonInfo = nil
end

-- Original source @PVESettlementServer.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:OnInitServer]
PVESettlementServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSSettlementPVESettlementInfoNtf", self._OnReceiveNewSettlementNtf, self)
end

-- Original source @PVESettlementServer.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:OnDestroyServer]
PVESettlementServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @PVESettlementServer.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:GetEvaluationClass]
PVESettlementServer.GetEvaluationClass = function(self)
  return 0
end

-- Original source @PVESettlementServer.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:GetPlayerInfo]
PVESettlementServer.GetPlayerInfo = function(self)
  return self.playerInfo
end

-- Original source @PVESettlementServer.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:GetSeasonInfo]
PVESettlementServer.GetSeasonInfo = function(self)
  return self.seasonInfo
end

-- Original source @PVESettlementServer.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:GetTeamMateArray]
PVESettlementServer.GetTeamMateArray = function(self)
  return self.teammateArray
end

-- Original source @PVESettlementServer.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:GetFirstAwardInfo]
PVESettlementServer.GetFirstAwardInfo = function(self)
  return self.firstAwardInfo
end

-- Original source @PVESettlementServer.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:GetDailyAwardInfo]
PVESettlementServer.GetDailyAwardInfo = function(self)
  return self.dailyAwardInfo
end

-- Original source @PVESettlementServer.lua, lines 59-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:RequestSettlement]
PVESettlementServer.RequestSettlement = function(self)
  local function onCSSettlementGetPVESettlementInfoRes(res)
    if res.result == 0 then
      self:_OnReceiveNewSettlementNtf(res)
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.GetSettlementInfoFailed)
    end
  end

  local req = pb.CSSettlementGetPVESettlementInfoReq:New()
  req.test = true
  req:Request(onCSSettlementGetPVESettlementInfoRes)
end

-- Original source @PVESettlementServer.lua, lines 72-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:_OnReceiveNewSettlementNtf]
PVESettlementServer.OnReceiveNewSettlementNtf = function(self, Ntf)
  self.settlementInfo = Ntf
  self.playerInfo = Ntf.player
  self.teammateArray = Ntf.teammate_array
  local EndGameType = self.playerInfo.type
  if EndGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeQuitGame then
    self.seasonInfo = self.playerInfo.quit_game.season_change_info
    self.playTime = self.playerInfo.quit_game.play_time
    self.level = self.seasonInfo.level
  elseif EndGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame then
    self.seasonInfo = self.playerInfo.end_game.season_change_info
    self.level = self.seasonInfo.level
    self.playTime = self.playerInfo.end_game.play_time
    self.ResultType = self.playerInfo.end_game.type
    self.firstAwardInfo = self.playerInfo.end_game.first_time_award_array or {}
    self.dailyAwardInfo = self.playerInfo.end_game.daily_award_array or {}
  else
    self.seasonInfo = self.playerInfo.quit_game.season_change_info or self.playerInfo.end_game.season_change_info
  end
  if self.seasonInfo.old_level == 0 then
    self.seasonInfo.old_level = 1
  end
  if self.seasonInfo.level == 0 then
    self.seasonInfo.level = 1
  end
  Server.SeasonServer:SetSeasonChangeInfo(self.seasonInfo)
  if EndGameType ~= EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame or self.ResultType ~= EGspPVEResultType.kGspPVEResultComplete then
    return
  end
  if EndGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeQuitGame or self.ResultType == EGspPVEResultType.kGspPVEResultFailed then
    self.Events.evtReceivePVESettlementNtf:Invoke(false)
  else
    self.Events.evtReceivePVESettlementNtf:Invoke(true)
  end
end

-- Original source @PVESettlementServer.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:GetPlayTime]
PVESettlementServer.GetPlayTime = function(self)
  return TimeUtil.GetSecondsFormatHHMMSSString(self.playTime)
end

-- Original source @PVESettlementServer.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:GetLevel]
PVESettlementServer.GetLevel = function(self)
  return self.level
end

-- Original source @PVESettlementServer.lua, lines 124-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVESettlementServer][string:Like]
PVESettlementServer.Like = function(self, playerId, praise_type)
  local function onPlayerInfoPraiseFin(res)
    if res.result ~= 0 then
      loginfo("Like player", playerId, "Failed!")
    end
  end

  local req = pb.CSPlayerInfoPraiseReq:New()
  req.be_praised_player_id = playerId
  req.praise_type = praise_type
  req:Request(onPlayerInfoPraiseFin)
end

return PVESettlementServer
