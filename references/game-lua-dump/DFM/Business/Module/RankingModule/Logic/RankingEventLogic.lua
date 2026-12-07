-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingModule.Logic.RankingEventLogic
-- Debug sources: @RankingEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingEventLogic = {}

-- Original source @RankingEventLogic.lua, lines 12-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:AddListeners]
RankingEventLogic.AddListeners = function(...)
  Server.RankingServer.Events.evtSeasonRankInfoUpdated:AddListener(RankingEventLogic.OnSeasonRankInfoUpdated)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:AddListener(RankingEventLogic.OnSwitchMoudleUnlock)
  Server.RankingServer.Events.evtNewSeasonComing:AddListener(RankingEventLogic.OnNewSeasonComing)
  if rawget(Server, "GMServer") then
    Server.GMServer.Events.evtGMResult:AddListener(RankingEventLogic.OnGMResult)
  end
end

-- Original source @RankingEventLogic.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:RemoveListeners]
RankingEventLogic.RemoveListeners = function(...)
  Server.RankingServer.Events.evtSeasonRankInfoUpdated:RemoveListener(RankingEventLogic.OnSeasonRankInfoUpdated)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:RemoveListener(RankingEventLogic.OnSwitchMoudleUnlock)
  Server.RankingServer.Events.evtNewSeasonComing:RemoveListener(RankingEventLogic.OnNewSeasonComing)
  if rawget(Server, "GMServer") then
    Server.GMServer.Events.evtGMResult:RemoveListener(RankingEventLogic.OnGMResult)
  end
end

-- Original source @RankingEventLogic.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:OnSeasonRankInfoUpdated]
RankingEventLogic.OnSeasonRankInfoUpdated = function()
  loginfo("RankingEventLogic.OnSeasonRankInfoUpdated")
  Server.RankingServer:BroadcastUpdateReddot()
end

-- Original source @RankingEventLogic.lua, lines 36-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:OnSwitchMoudleUnlock]
RankingEventLogic.OnSwitchMoudleUnlock = function(moduleId, bUnlock)
  if bUnlock and moduleId == SwitchModuleID.ModuleRankSOL then
    Server.RankingServer:BroadcastUpdateReddot()
  end
end

-- Original source @RankingEventLogic.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:OnNewSeasonComing]
RankingEventLogic.OnNewSeasonComing = function()
  loginfo("RankingEventLogic.OnNewSeasonComing")
  Module.Ranking.Field:CatchNewSeasonComingTime(Facade.ClockManager:GetLocalTimestamp())
end

-- Original source @RankingEventLogic.lua, lines 49-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:OnGMResult]
RankingEventLogic.OnGMResult = function(res)
  if res.gm_type == EGMType.kGMTypeSeasonSetPeakRankScore or res.gm_type == EGMType.kGMTypeSeasonAddPeakSKUSlots or res.gm_type == EGMType.kGMTypeSeasonResetPeakSKUSlots or res.gm_type == EGMType.kGMTypeSeasonAddPeakClaimableSKU or res.gm_type == EGMType.kGMTypeSeasonResetPeakClaimableSKU then
    loginfo("RankingEventLogic.OnGMResult", res.result, res.gm_type)
    if res.result == 0 then
      Server.RankingServer:ReqSeasonRankInfo()
    end
  end
end

-- Original source @RankingEventLogic.lua, lines 64-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:ChecktoShowSeasonRestartWindow]
RankingEventLogic.ChecktoShowSeasonRestartWindow = function(fFinishCallback, isGM)
  if isGM then
    RankingEventLogic.TryOpenRestartWindow(fFinishCallback, isGM)
  else
    loginfo("RankingEventLogic.ChecktoShowSeasonRestartWindow")
    local curSerial = Server.RankingServer:GetCurSerial()
    local prevAttendedSerial = Server.RankingServer:GetPrevAttendedSerial()
    local settlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.RankingSettlementedSeasons, 1)
    if settlementedSeasonList then
      logtable(settlementedSeasonList, true)
    end
    if prevAttendedSerial and prevAttendedSerial ~= 0 and curSerial and prevAttendedSerial ~= curSerial and settlementedSeasonList and not table.contains(settlementedSeasonList, tostring(prevAttendedSerial)) then
      if Server.RankingServer:GetIsInPreReqNewSeasonTime() then
        logwarning("RankingEventLogic.ChecktoShowSeasonRestartWindow, is in pre req new season time!")
        return
      end
      RankingEventLogic.TryOpenRestartWindow(fFinishCallback)
    else
      RankingEventLogic.CheckSeasonRemainTime(fFinishCallback)
    end
  end
end

-- Original source @RankingEventLogic.lua, lines 88-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:CheckSeasonRemainTime]
RankingEventLogic.CheckSeasonRemainTime = function(fFinishCallback)
  loginfo("RankingEventLogic.CheckSeasonRemainTime")
  local serverTime = Facade.ClockManager:GetLocalTimestamp()
  local seasonEndTime = Server.RankingServer:GetSeasonEndTime()
  local nextSerialStartTime = Server.RankingServer:GetNextSerialStartTime()
  local curSerial = Server.RankingServer:GetCurSerial()
  if seasonEndTime == 0 then
    logerror("RankingEventLogic.CheckSeasonRemainTime, seasonEndTime is 0!!!")
    if fFinishCallback then
      fFinishCallback()
    end
    return
  elseif nextSerialStartTime == 0 then
    logwarning("RankingEventLogic.CheckSeasonRemainTime, nextSerialStartTime is 0!")
    if fFinishCallback then
      fFinishCallback()
    end
    return
  end
  local remainTime = math.max(seasonEndTime - serverTime, 0)
  loginfo("RankingEventLogic.CheckSeasonRemainTime, seasonEndTime", seasonEndTime, "serverTime", serverTime, "remainTime", remainTime)

  local function fTryToReqNewSeasonInfo()
    if Server.RankingServer:GetIsInPreReqNewSeasonTime() then
      logwarning("RankingEventLogic.CheckSeasonRemainTime, is in pre req new season time!")
      return
    end
    local settlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.RankingSettlementedSeasons, 1)
    if settlementedSeasonList and table.contains(settlementedSeasonList, tostring(curSerial)) then
      logerror("RankingEventLogic.CheckSeasonRemainTime, already settlemented current season!!!", curSerial)
      for k, v in pairs(settlementedSeasonList) do
        logerror("RankingEventLogic.CheckSeasonRemainTime, on already settlemented, settlementedSerial", v)
      end
    end
    Server.RankingServer:BroadcastNewSeasonComing()
    local randomSec = math.random(1, 10)
    loginfo("RankingEventLogic.CheckSeasonRemainTime, randomSec", randomSec)
    Server.RankingServer:SetIsInPreReqNewSeasonTime(true)
    Timer.DelayCall(randomSec, function()
      Server.RankingServer:SetIsInPreReqNewSeasonTime(false)
      Server.RankingServer:ReqSeasonRankInfo(nil, function()
        if Server.RankingServer:GetCurSerial() > curSerial then
          local prevAttendedSerial = Server.RankingServer:GetPrevAttendedSerial()
          if prevAttendedSerial and prevAttendedSerial ~= 0 then
            RankingEventLogic.TryOpenRestartWindow()
          else
            logwarning("RankingEventLogic.CheckSeasonRemainTime, prevAttendedSerial is nil or 0!", prevAttendedSerial)
            RankingEventLogic.CheckSeasonRemainTime(fFinishCallback)
          end
        else
          logerror("RankingEventLogic.CheckSeasonRemainTime, season not changed!!!")
          if fFinishCallback then
            fFinishCallback()
          end
          return
        end
      end)
    end)
  end

  local checkInterval = 600
  local delayTime = math.min(remainTime, checkInterval)
  if delayTime ~= 0 then
    local delayHandle
    if remainTime > checkInterval then
      delayHandle = Timer.DelayCall(delayTime, RankingEventLogic.CheckSeasonRemainTime)
    else
      delayHandle = Timer.DelayCall(delayTime, fTryToReqNewSeasonInfo)
    end
    Module.Ranking.Field:SetCheckSeasonSettlementDelayHandle(delayHandle)
    if fFinishCallback then
      fFinishCallback()
    end
  else
    fTryToReqNewSeasonInfo()
  end
end

-- Original source @RankingEventLogic.lua, lines 172-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingEventLogic][string:TryOpenRestartWindow]
RankingEventLogic.TryOpenRestartWindow = function(fFinishCallback, isGM)
  loginfo("RankingEventLogic.TryOpenRestartWindow")

  local function fOnGetStateInfo()
    if Server.AccountServer:IsInPickHeroStage() then
      logwarning("RankingEventLogic.TryOpenRestartWindow, state in PickHeroStage!")
      if fFinishCallback then
        fFinishCallback()
      end
      return
    end
    if Server.AccountServer:IsPlayerInGame() then
      logwarning("RankingEventLogic.TryOpenRestartWindow, state in game!")
      if fFinishCallback then
        fFinishCallback()
      end
      return
    end
    if Server.MatchServer:GetIsMatching() then
      logwarning("RankingEventLogic.TryOpenRestartWindow, now is in matching!")
      if fFinishCallback then
        fFinishCallback()
      end
      return
    end
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      local function fOnGetLastSeaonRankInfo()
        loginfo("RankingEventLogic.TryOpenRestartWindow, fOnGetLastSeaonRankInfo")
        
        local curSerial = Server.RankingServer:GetCurSerial()
        local prevAttendedSerial = isGM and curSerial or Server.RankingServer:GetPrevAttendedSerial()
        local lastSeasonRankInfo = Server.RankingServer:GetSeasonRankInfo(prevAttendedSerial)
        if lastSeasonRankInfo then
          if not lastSeasonRankInfo.HasAttended then
            logerror("RankingEventLogic.TryOpenRestartWindow, lastSeason has not attended!!!")
          end
          local curSeasonRankInfo = Server.RankingServer:GetSeasonRankInfo(curSerial)
          if curSeasonRankInfo then
            local rewards = Server.RankingServer:GetLastSeasonRewards()
            local totalRankCount = 0
            for k, v in pairs(lastSeasonRankInfo.MajorSummaries or {}) do
              totalRankCount = totalRankCount + v.total_game_cnt
            end
            local seasonSettlementInfo = {
              rankMode = Module.Ranking.Config.RankModeType.Ranking,
              lastSeasonScore = lastSeasonRankInfo.Score,
              lastSeasonMaxScore = lastSeasonRankInfo.ScoreMax,
              lastSeasonRankCount = totalRankCount,
              lastSerial = prevAttendedSerial,
              curSeasonScore = curSeasonRankInfo.Score,
              curSerial = curSerial,
              rewards = rewards
            }
            
            local function fCloseCallback()
              local settlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.RankingSettlementedSeasons, 1)
              settlementedSeasonList = settlementedSeasonList or {}
              if not table.contains(settlementedSeasonList, tostring(prevAttendedSerial)) then
                logerror("RankingEventLogic.TryOpenRestartWindow, insert prevAttendedSerial", prevAttendedSerial)
                table.insert(settlementedSeasonList, tostring(prevAttendedSerial))
              end
              for k, v in pairs(settlementedSeasonList) do
                logerror("RankingEventLogic.TryOpenRestartWindow, after restart, settlementedSerial", v)
              end
              Server.TipsRecordServer:SetArray(Server.TipsRecordServer.keys.RankingSettlementedSeasons, settlementedSeasonList)
              RankingEventLogic.ChecktoShowSeasonRestartWindow()
              if fFinishCallback then
                fFinishCallback()
              end
            end
            
            logerror("RankingEventLogic.TryOpenRestartWindow, StopAllGuide")
            Module.Guide:StopAllGuide(true)
            Module.Ranking:ShowSeasonRestartWindow(seasonSettlementInfo, fCloseCallback)
          else
            logerror("RankingEventLogic.TryOpenRestartWindow, curSeasonRankInfo is nil!!!")
            if fFinishCallback then
              fFinishCallback()
            end
          end
        else
          logerror("RankingEventLogic.TryOpenRestartWindow, lastSeasonRankInfo is nil!!!")
          if fFinishCallback then
            fFinishCallback()
          end
        end
      end
      
      if isGM then
        fOnGetLastSeaonRankInfo()
      else
        local prevAttendedSerial = Server.RankingServer:GetPrevAttendedSerial()
        if not Server.RankingServer:GetSeasonRankInfo(prevAttendedSerial) then
          Server.RankingServer:ReqSeasonRankInfo(prevAttendedSerial, fOnGetLastSeaonRankInfo)
        else
          fOnGetLastSeaonRankInfo()
        end
      end
    else
      loginfo("RankingEventLogic.TryOpenRestartWindow, not in sol")
      if fFinishCallback then
        fFinishCallback()
      end
    end
  end

  Server.AccountServer:GetStateInfo(fOnGetStateInfo)
end

return RankingEventLogic
