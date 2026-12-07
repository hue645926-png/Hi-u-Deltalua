-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule
-- Debug sources: @LobbySOLChallengeModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbySOLChallengeModule = {}

-- Original source @LobbySOLChallengeModule.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:Ctor]
LobbySOLChallengeModule.Ctor = function(self)
  loginfo("LobbySOLChallengeModule:Ctor()")
end

-- Original source @LobbySOLChallengeModule.lua, lines 18-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnInitModule]
LobbySOLChallengeModule.OnInitModule = function(self)
  self:AddLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnGetSOLChallengePlayerRollRoundInfo, self.OnGetSOLChallengePlayerRollRoundInfo, self)
  self:AddLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnRollRoundPlayerInfoUpdated, self.OnGetSOLChallengePlayerRollRoundInfo, self)
  self:AddLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnShowSalaryFlowStatement, self.OnShowSalaryFlowStatement, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtMatchModeUpdated, self.OnMatchModeUpdated, self)
  LobbySOLChallengeLogic.AddListeners()
end

-- Original source @LobbySOLChallengeModule.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnLoadModule]
LobbySOLChallengeModule.OnLoadModule = function(self)
end

-- Original source @LobbySOLChallengeModule.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnDestroyModule]
LobbySOLChallengeModule.OnDestroyModule = function(self)
  LobbySOLChallengeLogic.RemoveListeners()
end

-- Original source @LobbySOLChallengeModule.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnMatchModeUpdated]
LobbySOLChallengeModule.OnMatchModeUpdated = function(self, matchMode, oldMatchModeInfo, bShouldShowTip, bNeedCheckSwitchGameFlow)
  if not bNeedCheckSwitchGameFlow then
    return
  end
  self:CheckSwitchLobby(matchMode)
end

-- Original source @LobbySOLChallengeModule.lua, lines 43-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:CheckSwitchLobby]
LobbySOLChallengeModule.CheckSwitchLobby = function(self, matchMode)
  logwarning("LobbySOLChallengeModule:CheckSwitchLobby()", matchMode and matchMode.match_mode_id or 0)
  local bCurIsSOLChallenge = Server.GameModeServer:CheckMatchModeIsSOLChallenge(matchMode)
  local curFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local bInSOLChallengeMode = self:CheckInSOLChallengeMode()
  loginfo("CheckSwitchLobby", bCurIsSOLChallenge, bInSOLChallengeMode, curFlow)
  if bCurIsSOLChallenge then
    if not bInSOLChallengeMode and curFlow == EGameFlowStageType.SafeHouse then
      self:FlowToEnterLobbySOLChallenge()
      return true
    end
  elseif bInSOLChallengeMode and curFlow == EGameFlowStageType.LobbySOLChallenge then
    logwarning("LobbySOLChallengeModule:EnterSafeHouse()")
    Module.Team:EnterSafeHouse()
    return true
  end
  return false
end

-- Original source @LobbySOLChallengeModule.lua, lines 64-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnGameFlowChangeEnter]
LobbySOLChallengeModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall then
    LobbySOLChallengeLogic.PrintTables()
  end
end

-- Original source @LobbySOLChallengeModule.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:CheckInSOLChallengeMode]
LobbySOLChallengeModule.CheckInSOLChallengeMode = function(self)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  return Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOLChallenge)
end

-- Original source @LobbySOLChallengeModule.lua, lines 76-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnGameFlowChangeLeave]
LobbySOLChallengeModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @LobbySOLChallengeModule.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:DebugToLobbySOLChallenge]
LobbySOLChallengeModule.DebugToLobbySOLChallenge = function(self)
  logwarning("LobbySOLChallengeModule:DebugToLobbySOLChallenge()")
  Module.LobbySOLChallenge.Config.flowEvtToEnterLobbySOLChallenge:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
end

-- Original source @LobbySOLChallengeModule.lua, lines 85-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:FlowToEnterLobbySOLChallenge]
LobbySOLChallengeModule.FlowToEnterLobbySOLChallenge = function(self)
  logwarning("LobbySOLChallengeModule:FlowToEnterLobbySOLChallenge()")
  Module.LobbySOLChallenge.Config.flowEvtToEnterLobbySOLChallenge:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
end

-- Original source @LobbySOLChallengeModule.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:ReEnterSOLChallengeFlow]
LobbySOLChallengeModule.ReEnterSOLChallengeFlow = function(self)
  logwarning("LobbySOLChallengeModule:ReEnterSOLChallengeFlow")
  LobbySOLChallengeLogic.OnReEnterLobbySOLChallengeFlow()
end

-- Original source @LobbySOLChallengeModule.lua, lines 95-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnGetSOLChallengePlayerRollRoundInfo]
LobbySOLChallengeModule.OnGetSOLChallengePlayerRollRoundInfo = function(self)
  logwarning("LobbySOLChallengeModule:OnGetSOLChallengePlayerRollRoundInfo")
  local playerRollRoundInfo = Server.LobbySOLChallengeServer:GetPlayerRollRoundInfo()
  if not playerRollRoundInfo then
    logwarning("LobbySOLChallengeModule:OnGetSOLChallengePlayerRollRoundInfo: playerRollRoundInfo is nil")
    return
  end
  local playerSalaryDataList = LobbySOLChallengeLogic.BuildTeamSalaryDataList(playerRollRoundInfo)
  if playerSalaryDataList then
    Module.LobbySOLChallenge.Field:UpdateTeamSalaryDataList(playerSalaryDataList)
    Module.LobbySOLChallenge.Config.Events.evtOnTeamSalaryDataUpdate:Invoke(playerSalaryDataList)
    loginfo("LobbySOLChallengeModule:OnGetSOLChallengePlayerRollRoundInfo: Successfully processed salary data for", #playerSalaryDataList, "players")
  else
    logwarning("LobbySOLChallengeModule:OnGetSOLChallengePlayerRollRoundInfo: Failed to build salary data from teamInfo")
  end
end

-- Original source @LobbySOLChallengeModule.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnShowSalaryFlowStatement]
LobbySOLChallengeModule.OnShowSalaryFlowStatement = function(self)
  logwarning("LobbySOLChallengeModule:OnShowSalaryFlowStatement")
  LobbySOLChallengeLogic.OnShowSalaryFlowStatementView()
end

-- Original source @LobbySOLChallengeModule.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OpenSOLChallengeReward]
LobbySOLChallengeModule.OpenSOLChallengeReward = function(self)
  LobbySOLChallengeLogic.OpenSOLChallengeReward()
end

-- Original source @LobbySOLChallengeModule.lua, lines 128-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetAllMatchMode]
LobbySOLChallengeModule.GetAllMatchMode = function(self)
  local modeInfos = Server.LobbySOLChallengeServer:GetChallengeModeInfo() or {}
  if 1 < #modeInfos then
    local function fSort(modeA, modeB)
      return modeA.game_num < modeB.game_num
    end
    
    table.sort(modeInfos, fSort)
  end
  return modeInfos
end

-- Original source @LobbySOLChallengeModule.lua, lines 139-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetNextMatchMode]
LobbySOLChallengeModule.GetNextMatchMode = function(self)
  local curRound = Server.LobbySOLChallengeServer:GetCurRound()
  curRound = curRound == 0 and 1 or curRound
  if curRound > Server.LobbySOLChallengeServer:GetTotalRound() then
    curRound = Server.LobbySOLChallengeServer:GetTotalRound()
  end
  local modeInfos = self:GetAllMatchMode()
  if modeInfos[curRound] then
    return Module.GameMode:GenMatchModeByMatchModeId(modeInfos[curRound].match_mode_id)
  else
    logerror("[LobbySOLChallengeModule] GetNextMatchMode not exist mode", curRound)
    return nil
  end
end

-- Original source @LobbySOLChallengeModule.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:CheckSOLChallengeOpenTime]
LobbySOLChallengeModule.CheckSOLChallengeOpenTime = function(self)
  return LobbySOLChallengeLogic.CheckSOLChallengeOpenTime()
end

-- Original source @LobbySOLChallengeModule.lua, lines 160-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetSOLChallengeUnLockState]
LobbySOLChallengeModule.GetSOLChallengeUnLockState = function(self)
  local needRank = Server.LobbySOLChallengeServer:GetLimitRank()
  if needRank and 0 < needRank then
    local curRank = Server.RankingServer:GetMinorLevel()
    if needRank > curRank then
      local data = Module.Ranking:GetMinorRankData(needRank)
      return false, StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.RankNotEnoughText, data.RankName)
    end
  end
  local needLevel = Server.LobbySOLChallengeServer:GetLimitLevel()
  if needLevel and 0 < needLevel then
    local seasonLevel = Server.RoleInfoServer.seasonLevel
    if needLevel > seasonLevel then
      return false, string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, needLevel)
    end
  end
  return true, ""
end

-- Original source @LobbySOLChallengeModule.lua, lines 179-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetAllMapIdList]
LobbySOLChallengeModule.GetAllMapIdList = function(self)
  local mapList = {}
  local modeInfos = self:GetAllMatchMode()
  for key, value in pairs(modeInfos) do
    local mapId = Module.GameMode:GetMapIdByMatchModeId(value.match_mode_id)
    if not table.contains(mapList, mapId) then
      table.insert(mapList, mapId)
    end
  end
  return mapList
end

-- Original source @LobbySOLChallengeModule.lua, lines 191-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnSubStageChangeEnter]
LobbySOLChallengeModule.OnSubStageChangeEnter = function(self, curSubStageType)
  loginfo("LobbySOLChallengeModule.OnSubStageChangeEnter", curSubStageType)
  if curSubStageType == ESubStage.HallMatch then
    LobbySOLChallengeLogic.CloseSOLChallengeGuide()
  end
end

-- Original source @LobbySOLChallengeModule.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetBattlePassSeasonConfig]
LobbySOLChallengeModule.GetBattlePassSeasonConfig = function(self)
  return LobbySOLChallengeLogic.GetBattlePassSeasonConfig()
end

-- Original source @LobbySOLChallengeModule.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetBattlePassMaxLevel]
LobbySOLChallengeModule.GetBattlePassMaxLevel = function(self)
  return LobbySOLChallengeLogic.GetBattlePassMaxLevel()
end

-- Original source @LobbySOLChallengeModule.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetBattlePassConstantValueByKey]
LobbySOLChallengeModule.GetBattlePassConstantValueByKey = function(self, key)
  return LobbySOLChallengeLogic.GetBattlePassConstantValueByKey(key)
end

-- Original source @LobbySOLChallengeModule.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetCurrentSeasonRewards]
LobbySOLChallengeModule.GetCurrentSeasonRewards = function(self)
  return LobbySOLChallengeLogic.GetCurrentSeasonRewards()
end

-- Original source @LobbySOLChallengeModule.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetDisplayRewardItems]
LobbySOLChallengeModule.GetDisplayRewardItems = function(self)
  return LobbySOLChallengeLogic.GetDisplayRewardItems()
end

-- Original source @LobbySOLChallengeModule.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetNextLoopRewardLevelByRewardId]
LobbySOLChallengeModule.GetNextLoopRewardLevelByRewardId = function(self, rewardId)
  return LobbySOLChallengeLogic.GetNextLoopRewardLevelByRewardId(rewardId)
end

-- Original source @LobbySOLChallengeModule.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetSeasonName]
LobbySOLChallengeModule.GetSeasonName = function(self)
  return LobbySOLChallengeLogic.GetSeasonName()
end

return LobbySOLChallengeModule
