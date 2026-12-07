-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic
-- Debug sources: @LobbySOLChallengeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbySOLChallengeLogic = {}

-- Original source @LobbySOLChallengeLogic.lua, lines 61-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:AddListeners]
LobbySOLChallengeLogic.AddListeners = function()
  Module.CommonBar.Config.evtTopBarCurrencyVisible:AddListener(LobbySOLChallengeLogic.OnTopBarCurrencyVisible)
  if rawget(Server, "GMServer") then
    Server.GMServer.Events.evtGMResult:AddListener(LobbySOLChallengeLogic.OnGMResult)
  end
end

-- Original source @LobbySOLChallengeLogic.lua, lines 68-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:RemoveListeners]
LobbySOLChallengeLogic.RemoveListeners = function()
  Module.CommonBar.Config.evtTopBarCurrencyVisible:RemoveListener(LobbySOLChallengeLogic.OnTopBarCurrencyVisible)
  if rawget(Server, "GMServer") then
    Server.GMServer.Events.evtGMResult:RemoveListener(LobbySOLChallengeLogic.OnGMResult)
  end
end

-- Original source @LobbySOLChallengeLogic.lua, lines 78-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:BuildTeamSalaryDataList]
LobbySOLChallengeLogic.BuildTeamSalaryDataList = function(playerRollRoundInfo)
  if not playerRollRoundInfo or not playerRollRoundInfo.player_round_infos then
    logwarning("LobbySOLChallengeLogic.BuildTeamSalaryDataList: playerRollRoundInfo or player_round_infos is nil")
    return nil
  end
  local salaryDataList = {}
  local selfAccount = Server.AccountServer:GetPlayerId()
  for _, playerSequenceBaseInfo in ipairs(playerRollRoundInfo.player_round_infos) do
    if playerSequenceBaseInfo and playerSequenceBaseInfo.PlayerSalaryInfo then
      local playerSalaryInfo = playerSequenceBaseInfo.PlayerSalaryInfo
      local salaryData = {
        playerId = selfAccount,
        playerName = Server.SDKInfoServer:GetUserName(),
        playerPlatform = playerSalaryInfo.ProfileSnapsShot.plat,
        roundSequence = playerSalaryInfo.MatchSequence,
        salary = playerSalaryInfo.TotalSalary or 0,
        baseSalary = playerSalaryInfo.Salary or 0,
        defeatReward = playerSalaryInfo.KillBonus or 0,
        lossCompensation = playerSalaryInfo.FailSupply or 0,
        mandelReward = (playerSalaryInfo.BrickBonus or 0) + (playerSalaryInfo.PutBrickBonus or 0) + (playerSalaryInfo.SnatchBrickBonus or 0),
        totalAssets = playerSalaryInfo.AfterSettleDepositCapital or 0,
        salarySettlementTime = playerSalaryInfo.SupplyTime or 0
      }
      if not salaryDataList[playerSalaryInfo.MatchSequence] then
        salaryDataList[playerSalaryInfo.MatchSequence] = {}
      end
      table.insert(salaryDataList[playerSalaryInfo.MatchSequence], salaryData)
    end
  end
  for roundSequence, playerDataList in pairs(salaryDataList) do
    table.sort(playerDataList, function(a, b)
      return a.playerId < b.playerId
    end)
  end
  return salaryDataList
end

-- Original source @LobbySOLChallengeLogic.lua, lines 132-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:_GetPlayerNameById]
LobbySOLChallengeLogic.GetPlayerNameById = function(playerId)
  return string.format("Player_%d", playerId)
end

-- Original source @LobbySOLChallengeLogic.lua, lines 138-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:OnShowSalaryFlowStatementView]
LobbySOLChallengeLogic.OnShowSalaryFlowStatementView = function()
  loginfo("LobbySOLChallengeLogic.OnShowSalaryFlowStatementView()")
  local salaryDataList = Module.LobbySOLChallenge.Field:GetTeamSalaryDataList()
  local salaryViewHandle = Facade.UIManager:AsyncShowUI(UIName2ID.SalaryStatementView, nil, nil, salaryDataList)
  Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.SOLChallengeSalaryPanel, true)
  LobbySOLChallengeLogic.CloseSOLChallengeGuide()
end

-- Original source @LobbySOLChallengeLogic.lua, lines 150-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:CloseSOLChallengeGuide]
LobbySOLChallengeLogic.CloseSOLChallengeGuide = function()
  loginfo("LobbySOLChallengeLogic.CloseSOLChallengeGuide")
  if IsHD() then
    Module.Guide:CloseGuideHDWeakClickUI(335)
  else
    Module.Guide:CloseGuideWeakClickUINew(336)
  end
end

-- Original source @LobbySOLChallengeLogic.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:OpenSOLChallengeReward]
LobbySOLChallengeLogic.OpenSOLChallengeReward = function()
  loginfo("LobbySOLChallengeLogic.OpenSOLChallengeReward")
  Facade.UIManager:AsyncShowUI(UIName2ID.SOLChallengeBattlePassBase)
end

-- Original source @LobbySOLChallengeLogic.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:OnReEnterLobbySOLChallengeFlow]
LobbySOLChallengeLogic.OnReEnterLobbySOLChallengeFlow = function()
  Module.LobbySOLChallenge.Config.flowEvtToReEnterLobbySOLChallenge:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
end

-- Original source @LobbySOLChallengeLogic.lua, lines 171-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:CheckSOLChallengeOpenTime]
LobbySOLChallengeLogic.CheckSOLChallengeOpenTime = function()
  local startTime = Server.LobbySOLChallengeServer:GetSeasonStartTime()
  local endTime = Server.LobbySOLChallengeServer:GetSeasonEndTime()
  local currentTime = Facade.ClockManager:GetLocalTimestamp()
  local isOpen = startTime <= currentTime and endTime >= currentTime
  if not isOpen then
    loginfo("LobbySOLChallengeLogic.CheckSOLChallengeOpenTime, not open!", startTime, endTime)
  end
  return isOpen
end

-- Original source @LobbySOLChallengeLogic.lua, lines 184-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:OnTopBarCurrencyVisible]
LobbySOLChallengeLogic.OnTopBarCurrencyVisible = function(bVisible)
  loginfo("LobbySOLChallengeLogic.OnTopBarCurrencyVisible", bVisible)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOLChallenge) then
    return
  end
  if LobbySOLChallengeLogic.IsOpenedSalaryStatementView() then
    return
  end
  if not bVisible then
    LobbySOLChallengeLogic.CloseSOLChallengeGuide()
    return
  end
  if not Module.CommonBar:IsCurrencyTopBarVisible() then
    LobbySOLChallengeLogic.CloseSOLChallengeGuide()
    return
  end
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubStage == ESubStage.HallMatch then
    return
  end
  if IsHD() then
    Module.Guide:OpenGuideHDWeakClickUI(335)
  else
    Module.Guide:OpenGuideWeakClickUINew(336)
  end
end

-- Original source @LobbySOLChallengeLogic.lua, lines 220-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:OnGMResult]
LobbySOLChallengeLogic.OnGMResult = function(res)
  if res.gm_type == EGMType.kGMTypeRollUpdateBattlePass then
    loginfo("RankingEventLogic.OnGMResult AddSOLChallengeBPPoint", res.result)
    if res.result == 0 then
      Server.LobbySOLChallengeServer:ReqGetSOLChallengeBattlePassInfo()
    end
  end
end

-- Original source @LobbySOLChallengeLogic.lua, lines 230-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:IsOpenedSalaryStatementView]
LobbySOLChallengeLogic.IsOpenedSalaryStatementView = function()
  if Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.SOLChallengeSalaryPanel) then
    return true
  else
    return false
  end
end

-- Original source @LobbySOLChallengeLogic.lua, lines 238-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:GetBattlePassSeasonConfig]
LobbySOLChallengeLogic.GetBattlePassSeasonConfig = function()
  local seasonId = Server.LobbySOLChallengeServer:GetSeasonId()
  local seasonConfig = Module.LobbySOLChallenge.Config.BattlePassSeasonTable
  return seasonConfig and seasonConfig[seasonId]
end

-- Original source @LobbySOLChallengeLogic.lua, lines 245-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:GetCurrentSeasonRewards]
LobbySOLChallengeLogic.GetCurrentSeasonRewards = function()
  local field = Module.LobbySOLChallenge.Field
  local seasonId = Server.LobbySOLChallengeServer:GetSeasonId()
  local cached = field:GetCachedSeasonRewards()
  if cached and cached[1] and cached[1].SeasonID == seasonId then
    return cached
  end
  local SOLChallengeConfig = require("DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeConfig")
  local rewardTable = SOLChallengeConfig.BattlePassRewardTable
  local seasonRewards = {}
  if rewardTable then
    for _, row in pairs(rewardTable) do
      if row.SeasonID == seasonId then
        local snapshot = {}
        slua.batchReadStruct2Table(row, snapshot, _BattlePassRewardFieldNames, _BattlePassRewardFieldKeys)
        table.insert(seasonRewards, snapshot)
      end
    end
  end
  table.sort(seasonRewards, function(a, b)
    return a.Level < b.Level
  end)
  field:SetCachedSeasonRewards(seasonRewards)
  return seasonRewards
end

-- Original source @LobbySOLChallengeLogic.lua, lines 277-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:GetBattlePassMaxLevel]
LobbySOLChallengeLogic.GetBattlePassMaxLevel = function()
  local seasonCfg = LobbySOLChallengeLogic.GetBattlePassSeasonConfig()
  if not seasonCfg then
    return nil
  end
  local iMaxLevelLimit = seasonCfg.MaxLevelLimit or 0
  if 0 < iMaxLevelLimit then
    return iMaxLevelLimit
  end
  local rewards = LobbySOLChallengeLogic.GetCurrentSeasonRewards() or {}
  local lastRow = rewards[#rewards]
  if not lastRow then
    return nil
  end
  return lastRow.Level
end

-- Original source @LobbySOLChallengeLogic.lua, lines 296-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:GetBattlePassConstantValueByKey]
LobbySOLChallengeLogic.GetBattlePassConstantValueByKey = function(key)
  local constantConfig = Module.LobbySOLChallenge.Config.BattlePassConstTable
  local row = constantConfig and constantConfig[key]
  return row and row.Value
end

-- Original source @LobbySOLChallengeLogic.lua, lines 303-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:GetDisplayRewardItems]
LobbySOLChallengeLogic.GetDisplayRewardItems = function()
  local field = Module.LobbySOLChallenge.Field
  local cached = field:GetCachedDisplayRewardItems()
  local seasonId = Server.LobbySOLChallengeServer:GetSeasonId()
  if cached and cached[1] and cached[1].row and cached[1].row.SeasonID == seasonId then
    return cached
  end
  local seasonRewards = LobbySOLChallengeLogic.GetCurrentSeasonRewards()
  local displayItems = {}
  for _, row in ipairs(seasonRewards) do
    if row.IsDisPlay1 and row.IsDisPlay1 == 1 and row.RewardID1 and row.RewardID1 > 0 then
      table.insert(displayItems, {
        id = row.RewardID1,
        num = row.RewardNum1 or 1,
        level = row.Level,
        row = row
      })
    end
    if row.IsDisPlay2 and row.IsDisPlay2 == 1 and row.RewardID2 and 0 < row.RewardID2 then
      table.insert(displayItems, {
        id = row.RewardID2,
        num = row.RewardNum2 or 1,
        level = row.Level,
        row = row
      })
    end
    if row.IsDisPlay3 and row.IsDisPlay3 == 1 and row.RewardID3 and 0 < row.RewardID3 then
      table.insert(displayItems, {
        id = row.RewardID3,
        num = row.RewardNum3 or 1,
        level = row.Level,
        row = row
      })
    end
  end
  table.sort(displayItems, function(a, b)
    local qualityA = ItemBase:New(a.id, 1).quality or 0
    local qualityB = ItemBase:New(b.id, 1).quality or 0
    if qualityA ~= qualityB then
      return qualityA > qualityB
    end
    return a.level > b.level
  end)
  field:SetCachedDisplayRewardItems(displayItems)
  return displayItems
end

-- Original source @LobbySOLChallengeLogic.lua, lines 344-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:GetNextLoopRewardLevelByRewardId]
LobbySOLChallengeLogic.GetNextLoopRewardLevelByRewardId = function(rewardId)
  if not rewardId or rewardId <= 0 then
    return nil
  end
  local levelInfo = Server.LobbySOLChallengeServer:GetLevelInfo()
  local curLevel = levelInfo and levelInfo.curr_level or 0
  local seasonRewards = LobbySOLChallengeLogic.GetCurrentSeasonRewards()
  local maxLevel = 0
  for _, row in ipairs(seasonRewards) do
    if row.RewardID1 == rewardId then
      maxLevel = row.Level
      if curLevel < row.Level then
        return row.Level
      end
    end
  end
  return maxLevel
end

-- Original source @LobbySOLChallengeLogic.lua, lines 368-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:GetSeasonName]
LobbySOLChallengeLogic.GetSeasonName = function()
  local seasonConfig = LobbySOLChallengeLogic.GetBattlePassSeasonConfig()
  return seasonConfig and seasonConfig.Name or ""
end

-- Original source @LobbySOLChallengeLogic.lua, lines 373-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeLogic][string:PrintTables]
LobbySOLChallengeLogic.PrintTables = function()
  local seasonId = Server.LobbySOLChallengeServer:GetSeasonId()
  loginfo("LobbySOLChallengeLogic.PrintTables, seasonId =", seasonId)
  local row = LobbySOLChallengeLogic.GetBattlePassSeasonConfig()
  if row then
    loginfo("[BattlePassSeasonTable]", "SeasonID=" .. tostring(row.SeasonID), "Name=" .. tostring(row.Name), "Number=" .. tostring(row.Number), "InitialLevel=" .. tostring(row.InitialLevel), "LevelUpScore=" .. tostring(row.LevelUpScore), "MaxScoreLimit=" .. tostring(row.MaxScoreLimit), "MaxLevelLimit=" .. tostring(row.MaxLevelLimit), "CycleStartLevel=" .. tostring(row.CycleStartLevel), "LevelsPerCycle=" .. tostring(row.LevelsPerCycle), "CycleReward=" .. tostring(row.CycleReward), "CycleRewardNum=" .. tostring(row.CycleRewardNum))
  end
  for _, row in pairs(LobbySOLChallengeLogic.GetCurrentSeasonRewards() or {}) do
    loginfo("[BattlePassRewardTable]", "ID=" .. tostring(row.ID), "SeasonID=" .. tostring(row.SeasonID), "Level=" .. tostring(row.Level), "IsCoreReward=" .. tostring(row.IsCoreReward), "RewardID1=" .. tostring(row.RewardID1), "RewardNum1=" .. tostring(row.RewardNum1), "SeasonExclusive1=" .. tostring(row.SeasonExclusive1), "IsDisPlay1=" .. tostring(row.IsDisPlay1), "RewardID2=" .. tostring(row.RewardID2), "RewardNum2=" .. tostring(row.RewardNum2), "SeasonExclusive2=" .. tostring(row.SeasonExclusive2), "IsDisPlay2=" .. tostring(row.IsDisPlay2), "RewardID3=" .. tostring(row.RewardID3), "RewardNum3=" .. tostring(row.RewardNum3), "SeasonExclusive3=" .. tostring(row.SeasonExclusive3), "IsDisPlay3=" .. tostring(row.IsDisPlay3))
  end
  local constTable = Module.LobbySOLChallenge.Config.BattlePassConstTable
  if constTable then
    for key, row in pairs(constTable) do
      loginfo("[BattlePassConstTable]", "Key=" .. tostring(key), "ID=" .. tostring(row.ID), "Value=" .. tostring(row.Value))
    end
  end
end

return LobbySOLChallengeLogic
