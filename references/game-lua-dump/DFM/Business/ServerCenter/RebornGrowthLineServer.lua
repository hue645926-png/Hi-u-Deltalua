-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.RebornGrowthLineServer
-- Debug sources: @RebornGrowthLineServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RebornGrowthLineServer = {}

-- Original source @RebornGrowthLineServer.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:Ctor]
RebornGrowthLineServer.Ctor = function(self)
  loginfo("RebornGrowthLineServer:Ctor")
  self:InitData()
end

-- Original source @RebornGrowthLineServer.lua, lines 15-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:OnInitServer]
RebornGrowthLineServer.OnInitServer = function(self)
  loginfo("RebornGrowthLineServer:OnInitServer")
  Facade.ProtoManager:AddNtfListener("CSSeasonRankScoreChangedNtf", self._OnSeasonRankScoreChangedNtf, self)
end

-- Original source @RebornGrowthLineServer.lua, lines 22-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:InitData]
RebornGrowthLineServer.InitData = function(self)
  loginfo("RebornGrowthLineServer:InitData")
  self.Events = {
    evtSeasonRankInfoUpdated = LuaEvent:NewIns("evtSeasonRankInfoUpdated"),
    evtRankingReddotInfoUpdate = LuaEvent:NewIns("evtRankingReddotInfoUpdate"),
    evtNewSeasonComing = LuaEvent:NewIns("evtNewSeasonComing"),
    evtSeasonMallPropsUpdated = LuaEvent:NewIns("evtSeasonMallPropsUpdated"),
    evtSeasonMallCurrencyUpdated = LuaEvent:NewIns("evtSeasonMallCurrencyUpdated"),
    evtUpdatedRebornReddot = LuaEvent:NewIns("evtUpdatedRebornReddot")
  }
  self.seasonRankInfo = {}
  self.seasonRankList = {}
end

-- Original source @RebornGrowthLineServer.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:FetchServerData]
RebornGrowthLineServer.FetchServerData = function(self)
  loginfo("RebornGrowthLineServer:FetchServerData")
end

-- Original source @RebornGrowthLineServer.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:OnLoadingLogin2Frontend]
RebornGrowthLineServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logwarning("RebornGrowthLineServer:OnLoadingLogin2Frontend", gameFlowType)
end

-- Original source @RebornGrowthLineServer.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:OnLoadingGame2Frontend]
RebornGrowthLineServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logwarning("RebornGrowthLineServer:OnLoadingGame2Frontend", gameFlowType)
end

-- Original source @RebornGrowthLineServer.lua, lines 58-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:OnDestroyServer]
RebornGrowthLineServer.OnDestroyServer = function(self)
  loginfo("RebornGrowthLineServer:OnDestroyServer")
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @RebornGrowthLineServer.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:_OnSeasonRankScoreChangedNtf]
RebornGrowthLineServer.OnSeasonRankScoreChangedNtf = function(self, ntf)
  loginfo("RebornGrowthLineServer:_OnSeasonRankScoreChangedNtf")
  self:ReqSeasonRankInfo()
end

-- Original source @RebornGrowthLineServer.lua, lines 70-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:ReqSeasonRankInfo]
RebornGrowthLineServer.ReqSeasonRankInfo = function(self, fCallback)
  loginfo("RebornGrowthLineServer:ReqSeasonRankInfo")

  local function fSeasonGetInfoRes(res)
    loginfo("RebornGrowthLineServer:ReqSeasonRankInfo fSeasonGetInfoRes", res.result)
    if res.result == 0 then
      if fCallback then
        fCallback()
      end
      self.Events.evtSeasonRankInfoUpdated:Invoke()
    end
  end
end

-- Original source @RebornGrowthLineServer.lua, lines 89-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:ReqReceiveMilestoneAward]
RebornGrowthLineServer.ReqReceiveMilestoneAward = function(self, levels, fCallback)
  loginfo("RebornGrowthLineServer:ReqReceiveMilestoneAward")
  logtable(levels, true)

  local function fReceiveMilestoneAwardRes(res)
    loginfo("RebornGrowthLineServer:ReqReceiveMilestoneAward fReceiveMilestoneAwardRes", res.result)
    if res.result == 0 then
      Server.ActivityServer:InitActivityInfo(nil, nil, function()
        self:BroadcastUpdateReddot()
      end, true)
      if fCallback then
        fCallback()
      end
    end
  end

  local info = self:FetchGrowthLineActiveInfo()
  local activeId = info and info.actv_id
  local req = pb.CSActivityReceiveMilestoneAwardReq:New()
  req.actv_id = activeId or 0
  req.stages = levels
  req:Request(fReceiveMilestoneAwardRes)
end

-- Original source @RebornGrowthLineServer.lua, lines 114-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetAwardReceivedLevels]
RebornGrowthLineServer.GetAwardReceivedLevels = function(self)
  local lineInfo = self:FetchGrowthLineInfo()
  local receivedLevels = {}
  for k, v in pairs(lineInfo and lineInfo.milestone_award or {}) do
    if v.received then
      table.insert(receivedLevels, v.level)
    end
  end
end

-- Original source @RebornGrowthLineServer.lua, lines 124-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetAwardNotReceivedLevels]
RebornGrowthLineServer.GetAwardNotReceivedLevels = function(self)
  local lineInfo = self:FetchGrowthLineInfo()
  local notReceivedLevels = {}
  for k, v in pairs(lineInfo and lineInfo.milestone_award or {}) do
    if v.level <= lineInfo.level and #v.rewards > 0 and not v.received then
      table.insert(notReceivedLevels, v.level)
    end
  end
  return notReceivedLevels
end

-- Original source @RebornGrowthLineServer.lua, lines 135-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:BroadcastUpdateReddot]
RebornGrowthLineServer.BroadcastUpdateReddot = function(self)
  loginfo("RebornGrowthLineServer:BroadcastUpdateReddot")
  self.Events.evtUpdatedRebornReddot:Invoke()
end

-- Original source @RebornGrowthLineServer.lua, lines 140-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetSeasonRankInfo]
RebornGrowthLineServer.GetSeasonRankInfo = function(self, serial)
  loginfo("RebornGrowthLineServer:GetSeasonRankInfo", serial)
end

-- Original source @RebornGrowthLineServer.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetSeasonEndTime]
RebornGrowthLineServer.GetSeasonEndTime = function(self)
  loginfo("RebornGrowthLineServer:GetSeasonEndTime")
end

-- Original source @RebornGrowthLineServer.lua, lines 149-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetMinorLevel]
RebornGrowthLineServer.GetMinorLevel = function(self, serial)
  loginfo("RebornGrowthLineServer:GetMinorLevel", serial)
end

-- Original source @RebornGrowthLineServer.lua, lines 154-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetMajorLevel]
RebornGrowthLineServer.GetMajorLevel = function(self, serial)
  loginfo("RebornGrowthLineServer:GetMajorLevel", serial)
end

-- Original source @RebornGrowthLineServer.lua, lines 159-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetRankScore]
RebornGrowthLineServer.GetRankScore = function(self, serial)
  loginfo("RebornGrowthLineServer:GetRankScore", serial)
end

-- Original source @RebornGrowthLineServer.lua, lines 164-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetNotReceivedLevels]
RebornGrowthLineServer.GetNotReceivedLevels = function(self)
  loginfo("RebornGrowthLineServer:GetNotReceivedLevels")
end

-- Original source @RebornGrowthLineServer.lua, lines 169-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetReceivedLevels]
RebornGrowthLineServer.GetReceivedLevels = function(self)
  loginfo("RebornGrowthLineServer:GetReceivedLevels")
end

-- Original source @RebornGrowthLineServer.lua, lines 174-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:FetchGrowthLineActiveInfo]
RebornGrowthLineServer.FetchGrowthLineActiveInfo = function(self)
  local infos = Server.ActivityServer:GetActivityInfosByType(ActivityType.ActivityTypePlayBoss)
  if not infos or not infos[1] then
    logerror("RebornGrowthLineServer:FetchGrowthLineActiveInfo, info not found!!!", infos, infos and infos[1])
  end
  return infos and infos[1]
end

-- Original source @RebornGrowthLineServer.lua, lines 182-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:FetchGrowthLineInfo]
RebornGrowthLineServer.FetchGrowthLineInfo = function(self)
  local info = self:FetchGrowthLineActiveInfo()
  return info and info.play_boss_info
end

-- Original source @RebornGrowthLineServer.lua, lines 187-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:IsRebornGrowthLineOpen]
RebornGrowthLineServer.IsRebornGrowthLineOpen = function(self)
  local curTime = Facade.ClockManager:GetLocalTimestamp()
  local activeInfo = self:FetchGrowthLineActiveInfo()
  if activeInfo and activeInfo.start_date and activeInfo.end_date and curTime >= activeInfo.start_date and curTime <= activeInfo.end_date then
    return true
  end
  return false
end

-- Original source @RebornGrowthLineServer.lua, lines 198-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:FetchRebornQuestLine]
RebornGrowthLineServer.FetchRebornQuestLine = function(self)
  local questLines = Server.QuestServer:GetActiveRebirthline()
  return questLines and questLines[1]
end

-- Original source @RebornGrowthLineServer.lua, lines 203-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetQuestChallengeProgress]
RebornGrowthLineServer.GetQuestChallengeProgress = function(self)
  local questLine = self:FetchRebornQuestLine()
  local bossProgress = questLine and questLine:GetBossProgress() or 0
  local bossTotalProgress = questLine and questLine:GetBossProgressTotal() or 0
  local soldierProgress = questLine and questLine:GetMinionProgress() or 0
  local soldierTotalProgress = questLine and questLine:GetMinionProgressTotal() or 0
  return {
    bossProgress = bossProgress,
    bossTotalProgress = bossTotalProgress,
    soldierProgress = soldierProgress,
    soldierTotalProgress = soldierTotalProgress
  }
end

-- Original source @RebornGrowthLineServer.lua, lines 218-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetQuestWeeklyProgress]
RebornGrowthLineServer.GetQuestWeeklyProgress = function(self)
  local questLine = self:FetchRebornQuestLine()
  local bossProgress = questLine and questLine:GetBossWeeklyProgress() or 0
  local bossTotalProgress = questLine:GetBossWeeklyTotal()
  local soldierProgress = questLine and questLine:GetMinionWeeklyProgress() or 0
  local soldierTotalProgress = questLine:GetMinionWeeklyTotal()
  return {
    bossProgress = bossProgress,
    bossTotalProgress = bossTotalProgress,
    soldierProgress = soldierProgress,
    soldierTotalProgress = soldierTotalProgress
  }
end

-- Original source @RebornGrowthLineServer.lua, lines 233-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetQuestPrerequestProgress]
RebornGrowthLineServer.GetQuestPrerequestProgress = function(self)
  local questLine = self:FetchRebornQuestLine()
  progress = questLine and questLine:CalGainedPrerequestPoints() or 0
  return progress
end

-- Original source @RebornGrowthLineServer.lua, lines 240-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:IsPrerequestFinished]
RebornGrowthLineServer.IsPrerequestFinished = function(self)
  local questLine = self:FetchRebornQuestLine()
  local isFinished = questLine and questLine:IsPrerequestFinished()
  return isFinished
end

-- Original source @RebornGrowthLineServer.lua, lines 247-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RebornGrowthLineServer][string:GetBossLevelById]
RebornGrowthLineServer.GetBossLevelById = function(self, bossId)
  bossId = bossId or 1
  local growthLineInfo = self:FetchGrowthLineInfo()
  local level = 1
  if bossId == 1 then
    level = growthLineInfo and growthLineInfo.level or 1
  end
  return level
end

return RebornGrowthLineServer
