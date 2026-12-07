-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic
-- Debug sources: @TournamentEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentEventLogic = {}

-- Original source @TournamentEventLogic.lua, lines 12-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:AddListeners]
TournamentEventLogic.AddListeners = function(...)
  Server.TournamentServer.Events.evtTournamentInfoUpdated:AddListener(TournamentEventLogic.OnTournamentInfoUpdated)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:AddListener(TournamentEventLogic.OnSwitchMoudleUnlock)
  Server.TournamentServer.Events.evtNewSeasonComing:AddListener(TournamentEventLogic.OnNewSeasonComing)
end

-- Original source @TournamentEventLogic.lua, lines 19-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:RemoveListeners]
TournamentEventLogic.RemoveListeners = function(...)
  Server.TournamentServer.Events.evtTournamentInfoUpdated:RemoveListener(TournamentEventLogic.OnTournamentInfoUpdated)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:RemoveListener(TournamentEventLogic.OnSwitchMoudleUnlock)
  Server.TournamentServer.Events.evtNewSeasonComing:RemoveListener(TournamentEventLogic.OnNewSeasonComing)
end

-- Original source @TournamentEventLogic.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:OnTournamentInfoUpdated]
TournamentEventLogic.OnTournamentInfoUpdated = function()
  loginfo("TournamentEventLogic.OnTournamentInfoUpdated")
  Server.TournamentServer:BroadcastUpdateReddot()
end

-- Original source @TournamentEventLogic.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:OnSwitchMoudleUnlock]
TournamentEventLogic.OnSwitchMoudleUnlock = function(moduleId, bUnlock)
  if bUnlock and moduleId == SwitchModuleID.ModuleScoreMP then
    Server.TournamentServer:BroadcastUpdateReddot()
  end
end

-- Original source @TournamentEventLogic.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:OnNewSeasonComing]
TournamentEventLogic.OnNewSeasonComing = function()
  loginfo("TournamentEventLogic.OnNewSeasonComing")
  Module.Tournament.Field:CatchNewSeasonComingTime(Facade.ClockManager:GetLocalTimestamp())
end

-- Original source @TournamentEventLogic.lua, lines 44-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:ChecktoShowSeasonRestartWindow]
TournamentEventLogic.ChecktoShowSeasonRestartWindow = function(fFinishCallback, isGM)
  if isGM then
    TournamentEventLogic.TryOpenRestartWindow(fFinishCallback, isGM)
  else
    loginfo("TournamentEventLogic.ChecktoShowSeasonRestartWindow")
    local curSerial = Server.TournamentServer:GetCurSerial()
    local prevAttendedSerial = Server.TournamentServer:GetPrevAttendedSerial()
    local commanderPrevAttendedSerial = Server.TournamentServer:GetCommanderPrevAttendedSerial()
    local settlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.TournamentSettlementedSeasons, 1)
    if settlementedSeasonList then
      logtable(settlementedSeasonList, true)
    end
    local commanderSettlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.CommanderSettlementedSeasons, 1)
    if commanderSettlementedSeasonList then
      logtable(commanderSettlementedSeasonList, true)
    end
    local canShow = false
    if prevAttendedSerial and prevAttendedSerial ~= 0 and curSerial and prevAttendedSerial ~= curSerial and settlementedSeasonList and not table.contains(settlementedSeasonList, tostring(prevAttendedSerial)) then
      canShow = true
    elseif commanderPrevAttendedSerial and commanderPrevAttendedSerial ~= 0 and curSerial and commanderPrevAttendedSerial ~= curSerial and commanderSettlementedSeasonList and not table.contains(commanderSettlementedSeasonList, tostring(commanderPrevAttendedSerial)) then
      canShow = true
    end
    if canShow then
      if Server.TournamentServer:GetIsInPreReqNewSeasonTime() then
        logwarning("TournamentEventLogic.ChecktoShowSeasonRestartWindow, is in pre req new season time!")
        return
      end
      TournamentEventLogic.TryOpenRestartWindow(fFinishCallback)
    else
      TournamentEventLogic.CheckSeasonRemainTime(fFinishCallback)
    end
  end
end

-- Original source @TournamentEventLogic.lua, lines 78-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:CheckSeasonRemainTime]
TournamentEventLogic.CheckSeasonRemainTime = function(fFinishCallback)
  loginfo("TournamentEventLogic.CheckSeasonRemainTime")
  local serverTime = Facade.ClockManager:GetLocalTimestamp()
  local seasonEndTime = Server.TournamentServer:GetSeasonEndTime()
  local nextSerialStartTime = Server.TournamentServer:GetNextSerialStartTime()
  local curSerial = Server.TournamentServer:GetCurSerial()
  if seasonEndTime == 0 then
    logerror("TournamentEventLogic.CheckSeasonRemainTime, seasonEndTime is 0!!!")
    if fFinishCallback then
      fFinishCallback()
    end
    return
  elseif nextSerialStartTime == 0 then
    logwarning("TournamentEventLogic.CheckSeasonRemainTime, nextSerialStartTime is 0!")
    if fFinishCallback then
      fFinishCallback()
    end
    return
  end
  local remainTime = math.max(seasonEndTime - serverTime, 0)
  loginfo("TournamentEventLogic.CheckSeasonRemainTime, seasonEndTime", seasonEndTime, "serverTime", serverTime, "remainTime", remainTime)

  local function fTryToReqNewSeasonInfo()
    if Server.TournamentServer:GetIsInPreReqNewSeasonTime() then
      logwarning("TournamentEventLogic.CheckSeasonRemainTime, is in pre req new season time!")
      return
    end
    local settlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.TournamentSettlementedSeasons, 1)
    if settlementedSeasonList and table.contains(settlementedSeasonList, tostring(curSerial)) then
      logerror("TournamentEventLogic.CheckSeasonRemainTime, already settlemented current season!!!", curSerial)
      for k, v in pairs(settlementedSeasonList) do
        logerror("TournamentEventLogic.CheckSeasonRemainTime, on already settlemented, settlementedSerial", v)
      end
    end
    Server.TournamentServer:BroadcastNewSeasonComing()
    local randomSec = math.random(1, 10)
    loginfo("TournamentEventLogic.CheckSeasonRemainTime, randomSec", randomSec)
    Server.TournamentServer:SetIsInPreReqNewSeasonTime(true)
    Timer.DelayCall(randomSec, function()
      Server.TournamentServer:SetIsInPreReqNewSeasonTime(false)
      Server.TournamentServer:ReqSeasonRankInfo(nil, function()
        if Server.TournamentServer:GetCurSerial() > curSerial then
          local prevAttendedSerial = Server.TournamentServer:GetPrevAttendedSerial()
          local commanderPrevAttendedSerial = Server.TournamentServer:GetCommanderPrevAttendedSerial()
          if prevAttendedSerial and prevAttendedSerial ~= 0 or commanderPrevAttendedSerial and commanderPrevAttendedSerial ~= 0 then
            TournamentEventLogic.TryOpenRestartWindow()
          else
            logwarning("TournamentEventLogic.CheckSeasonRemainTime, prevAttendedSerial is nil or 0!", prevAttendedSerial, commanderPrevAttendedSerial)
            TournamentEventLogic.CheckSeasonRemainTime(fFinishCallback)
          end
        else
          logerror("TournamentEventLogic.CheckSeasonRemainTime, season not changed!!!")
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
      delayHandle = Timer.DelayCall(delayTime, TournamentEventLogic.CheckSeasonRemainTime)
    else
      delayHandle = Timer.DelayCall(delayTime, fTryToReqNewSeasonInfo)
    end
    Module.Tournament.Field:SetCheckSeasonSettlementDelayHandle(delayHandle)
    if fFinishCallback then
      fFinishCallback()
    end
  else
    fTryToReqNewSeasonInfo()
  end
end

-- Original source @TournamentEventLogic.lua, lines 162-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:TryOpenRestartWindow]
TournamentEventLogic.TryOpenRestartWindow = function(fFinishCallback, isGM)
  loginfo("TournamentEventLogic.TryOpenRestartWindow")

  local function fOnGetStateInfo()
    if Server.AccountServer:IsInPickHeroStage() then
      logwarning("TournamentEventLogic.TryOpenRestartWindow, state in PickHeroStage!")
      if fFinishCallback then
        fFinishCallback()
      end
      return
    end
    if Server.AccountServer:IsPlayerInGame() then
      logwarning("TournamentEventLogic.TryOpenRestartWindow, state in game!")
      if fFinishCallback then
        fFinishCallback()
      end
      return
    end
    if Server.MatchServer:GetIsMatching() then
      logwarning("TournamentEventLogic.TryOpenRestartWindow, now is in matching!")
      if fFinishCallback then
        fFinishCallback()
      end
      return
    end
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
      local function fOnGetLastSeaonRankInfo()
        loginfo("TournamentEventLogic.TryOpenRestartWindow, fOnGetLastSeaonRankInfo")
        
        local curSerial = Server.TournamentServer:GetCurSerial()
        local prevAttendedSerial = isGM and curSerial or Server.TournamentServer:GetPrevAttendedSerial()
        local commanderPrevAttendedSerial = isGM and curSerial or Server.TournamentServer:GetCommanderPrevAttendedSerial()
        local settlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.TournamentSettlementedSeasons, 1)
        local commanderSettlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.CommanderSettlementedSeasons, 1)
        local lastSeasonRankInfo = isGM and Server.TournamentServer:GetSeasonRankInfo(prevAttendedSerial) or prevAttendedSerial ~= 0 and not table.contains(settlementedSeasonList or {}, tostring(prevAttendedSerial)) and Server.TournamentServer:GetSeasonRankInfo(prevAttendedSerial)
        local commanderLastSeasonRankInfo = isGM and Server.TournamentServer:GetCommanderSeasonRankInfo(commanderPrevAttendedSerial) or commanderPrevAttendedSerial ~= 0 and not table.contains(commanderSettlementedSeasonList or {}, tostring(commanderPrevAttendedSerial)) and Server.TournamentServer:GetCommanderSeasonRankInfo(commanderPrevAttendedSerial)
        if lastSeasonRankInfo or commanderLastSeasonRankInfo then
          if (not lastSeasonRankInfo or not lastSeasonRankInfo.HasAttended) and (not commanderLastSeasonRankInfo or not commanderLastSeasonRankInfo.HasAttended) then
            logerror("TournamentEventLogic.TryOpenRestartWindow, lastSeason has not attended!!!")
          end
          local curSeasonRankInfo = Server.TournamentServer:GetSeasonRankInfo(curSerial)
          local commanderCurSeasonRankInfo = Server.TournamentServer:GetCommanderSeasonRankInfo(curSerial)
          if curSeasonRankInfo or commanderCurSeasonRankInfo then
            local rewards = Server.TournamentServer:GetLastSeasonRewards()
            local totalRankCount = 0
            for k, v in pairs(lastSeasonRankInfo and lastSeasonRankInfo.MajorSummaries or {}) do
              totalRankCount = totalRankCount + v.total_game_cnt
            end
            local commanderRewards = Server.TournamentServer:GetCommanderLastSeasonRewards()
            local commanderTotalRankCount = 0
            for k, v in pairs(commanderLastSeasonRankInfo and commanderLastSeasonRankInfo.MajorSummaries or {}) do
              commanderTotalRankCount = commanderTotalRankCount + v.total_game_cnt
            end
            local seasonSettlementInfo = {
              rankMode = Module.Ranking.Config.RankModeType.Tournament,
              hasAttended = lastSeasonRankInfo and lastSeasonRankInfo.HasAttended,
              lastSeasonScore = lastSeasonRankInfo and lastSeasonRankInfo.Score or 0,
              lastSeasonMaxScore = lastSeasonRankInfo and lastSeasonRankInfo.ScoreMax or 0,
              lastSeasonRankCount = totalRankCount,
              lastSerial = prevAttendedSerial,
              curSeasonScore = curSeasonRankInfo and curSeasonRankInfo.Score or 0,
              curSerial = curSerial,
              rewards = rewards,
              commanderHasAttended = commanderLastSeasonRankInfo and commanderLastSeasonRankInfo.HasAttended,
              commanderLastSeasonScore = commanderLastSeasonRankInfo and commanderLastSeasonRankInfo.Score or 0,
              commanderLastSeasonMaxScore = commanderLastSeasonRankInfo and commanderLastSeasonRankInfo.ScoreMax or 0,
              commanderLastSeasonRankCount = commanderTotalRankCount,
              commanderCurSeasonScore = commanderCurSeasonRankInfo and commanderCurSeasonRankInfo.Score or 0,
              commanderLastSerial = commanderPrevAttendedSerial,
              rewards = commanderRewards
            }
            
            local function fCloseCallback()
              local settlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.TournamentSettlementedSeasons, 1)
              settlementedSeasonList = settlementedSeasonList or {}
              if prevAttendedSerial ~= 0 and not table.contains(settlementedSeasonList, tostring(prevAttendedSerial)) then
                logerror("TournamentEventLogic.TryOpenRestartWindow, insert prevAttendedSerial", prevAttendedSerial)
                table.insert(settlementedSeasonList, tostring(prevAttendedSerial))
              end
              for k, v in pairs(settlementedSeasonList) do
                logerror("TournamentEventLogic.TryOpenRestartWindow, after restart, settlementedSerial", v)
              end
              local commanderSettlementedSeasonList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.CommanderSettlementedSeasons, 1)
              commanderSettlementedSeasonList = commanderSettlementedSeasonList or {}
              if commanderPrevAttendedSerial ~= 0 and not table.contains(commanderSettlementedSeasonList, tostring(commanderPrevAttendedSerial)) then
                logerror("TournamentEventLogic.TryOpenRestartWindow, insert commanderPrevAttendedSerial", commanderPrevAttendedSerial)
                table.insert(commanderSettlementedSeasonList, tostring(commanderPrevAttendedSerial))
              end
              for k, v in pairs(commanderSettlementedSeasonList) do
                logerror("TournamentEventLogic.TryOpenRestartWindow, after restart, commanderSettlementedSerial", v)
              end
              Server.TipsRecordServer:SetArray(Server.TipsRecordServer.keys.TournamentSettlementedSeasons, settlementedSeasonList)
              Server.TipsRecordServer:SetArray(Server.TipsRecordServer.keys.CommanderSettlementedSeasons, commanderSettlementedSeasonList)
              TournamentEventLogic.ChecktoShowSeasonRestartWindow()
              if fFinishCallback then
                fFinishCallback()
              end
            end
            
            logerror("TournamentEventLogic.TryOpenRestartWindow, StopAllGuide")
            Module.Guide:StopAllGuide(true)
            Module.Ranking:ShowSeasonRestartWindow(seasonSettlementInfo, fCloseCallback)
          else
            logerror("TournamentEventLogic.TryOpenRestartWindow, curSeasonRankInfo is nil!!!")
            if fFinishCallback then
              fFinishCallback()
            end
          end
        else
          logerror("TournamentEventLogic.TryOpenRestartWindow, lastSeasonRankInfo is nil or already settlemented!!!")
          if fFinishCallback then
            fFinishCallback()
          end
        end
      end
      
      if isGM then
        fOnGetLastSeaonRankInfo()
      else
        local prevAttendedSerial = Server.TournamentServer:GetPrevAttendedSerial()
        local commanderPrevAttendedSerial = Server.TournamentServer:GetCommanderPrevAttendedSerial()
        local targetReqNum = 0
        local fReqSeasonRankInfo
        if prevAttendedSerial ~= 0 and not Server.TournamentServer:GetSeasonRankInfo(prevAttendedSerial) then
          targetReqNum = targetReqNum + 1
          
          function fReqSeasonRankInfo(fOnGetSeasonRankInfo)
            Server.TournamentServer:ReqSeasonRankInfo(prevAttendedSerial, fOnGetSeasonRankInfo)
          end
        end
        if commanderPrevAttendedSerial ~= 0 and commanderPrevAttendedSerial ~= prevAttendedSerial and not Server.TournamentServer:GetSeasonRankInfo(commanderPrevAttendedSerial) then
          targetReqNum = targetReqNum + 1
          if targetReqNum == 1 then
            function fReqSeasonRankInfo(fOnGetSeasonRankInfo)
              Server.TournamentServer:ReqSeasonRankInfo(commanderPrevAttendedSerial, fOnGetSeasonRankInfo)
            end
          else
            function fReqSeasonRankInfo(fOnGetSeasonRankInfo)
              Server.TournamentServer:ReqSeasonRankInfo(prevAttendedSerial, function()
                Server.TournamentServer:ReqSeasonRankInfo(commanderPrevAttendedSerial, fOnGetSeasonRankInfo)
              end)
            end
          end
        end
        if targetReqNum == 0 then
          fOnGetLastSeaonRankInfo()
        else
          fReqSeasonRankInfo(fOnGetLastSeaonRankInfo)
        end
      end
    else
      loginfo("TournamentEventLogic.TryOpenRestartWindow, not in mp")
      if fFinishCallback then
        fFinishCallback()
      end
    end
  end

  Server.AccountServer:GetStateInfo(fOnGetStateInfo)
end

return TournamentEventLogic
