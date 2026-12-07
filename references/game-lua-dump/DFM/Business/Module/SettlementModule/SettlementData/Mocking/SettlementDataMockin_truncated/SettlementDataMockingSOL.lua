-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>
-- Debug sources: @SettlementDataMockingSOL.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementDataMockin_truncated = {}

-- Original source @SettlementDataMockingSOL.lua, lines 29-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GenerateFullPeakRankMockData].<upvalue:_BuildSettlementInfoRes>.<upvalue:_BuildKillArray>
SettlementDataMockin_truncated.GenerateFullPeakRankMockData = function(playerKills, aiKills)
  local arr = {}
  for _ = 1, playerKills do
    table.insert(arr, {
      enemy_type = EGspEnemyType.kGspEnemyTypePlayer,
      enemy_name = MockCommon.RandPlayerName(),
      kill_type = EGspPlayerKillType.kGspPlayerKillTypeKill
    })
  end
  for _ = 1, aiKills do
    table.insert(arr, {
      enemy_type = EGspEnemyType.kGspEnemyTypeAI,
      enemy_name = "AI_" .. tostring(math.random(1000, 9999)),
      kill_type = EGspPlayerKillType.kGspPlayerKillTypeKill
    })
  end
  return arr
end

-- Original source @SettlementDataMockingSOL.lua, lines 50-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GenerateFullPeakRankMockData].<upvalue:_BuildSettlementInfoRes>.<upvalue:_BuildRankScoreChanges>
SettlementDataMockin_truncated.GenerateFullPeakRankMockData__L50_78 = function(scoreDelta, opts)
  opts = opts or {}
  local quitDeduct = opts.quitDeduct or 0
  local challengeScore = opts.challengeScore or 0
  local baseScore = scoreDelta - quitDeduct - challengeScore
  local changes = {
    {
      reason = EAddRankScoreReason.EAddRankScoreReason_KillPlayer,
      score = baseScore,
      limit = 0
    }
  }
  if quitDeduct ~= 0 then
    changes[#changes + 1] = {
      reason = EAddRankScoreReason.EAddRankScoreReason_Escape_Failed,
      score = quitDeduct,
      limit = 0
    }
  end
  if challengeScore ~= 0 then
    changes[#changes + 1] = {
      reason = EAddRankScoreReason.EAddRankScoreReason_Contract,
      score = challengeScore,
      limit = 0
    }
  end
  return changes
end

-- Original source @SettlementDataMockingSOL.lua, lines 81-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GenerateFullPeakRankMockData].<upvalue:_BuildSettlementInfoRes>.<upvalue:_BuildRankCurrencyResult>
SettlementDataMockin_truncated.GenerateFullPeakRankMockData__L81_96 = function(actualValue)
  actualValue = actualValue or MockCommon.RandInt(50, 500)
  return {
    coefficient = MockCommon.RandFloat(1.0, 2.0),
    raw_value = actualValue + MockCommon.RandInt(0, 50),
    conf_limit_pre_match = 1000,
    pre_weekly_value = MockCommon.RandInt(0, 3000),
    conf_limit_pre_weekly = 5000,
    conf_daily_first_escape = 100,
    actual_value = actualValue,
    currency_changes = {},
    is_daily_first_escape = false,
    is_limit_pre_match = false,
    is_pre_week_limit = false
  }
end

-- Original source @SettlementDataMockingSOL.lua, lines 142-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GenerateFullPeakRankMockData].<upvalue:_GenerateUnifiedDataset>
SettlementDataMockin_truncated.GenerateFullPeakRankMockData__L142_275 = function(overrides)
  overrides = overrides or {}
  local teamCount = math.max(2, math.min(8, overrides.teamCount or MockCommon.RandInt(6, 8)))
  local matchDuration = overrides.matchDuration or MockCommon.RandInt(300, 1800)
  local myPlayerId = overrides.myPlayerId or Server.AccountServer:GetPlayerId()
  local myTeamId = overrides.myTeamId or MockCommon.RandInt(1, teamCount)
  local matchModeId = overrides.matchModeId or 0
  local mapId = overrides.mapId or 0
  local roomId = overrides.roomId or MockCommon.RandInt(100000, 999999)
  local startTime = overrides.startTime or MockCommon.RandRecentTimestamp(7200)
  local rankScoreOld = overrides.rankScoreOld or MockCommon.RandInt(4000, 9000)
  local rankScoreDelta = overrides.rankScoreDelta
  if rankScoreDelta == nil then
    if MockCommon.RandChance(0.6) then
      rankScoreDelta = MockCommon.RandInt(10, 120)
    else
      rankScoreDelta = -MockCommon.RandInt(10, 80)
    end
  end
  local teams = {}
  for teamIdx = 1, teamCount do
    local teamSize = MockCommon.RandInt(1, 4)
    local players = {}
    for playerIdx = 1, teamSize do
      local isMyPlayer = teamIdx == myTeamId and playerIdx == 1
      local pid = isMyPlayer and myPlayerId or MockCommon.RandInt(100000, 999999)
      local playTime = MockCommon.RandInt(60, matchDuration)
      local kill = MockCommon.RandInt(0, 8)
      local aiKill = MockCommon.RandInt(0, 5)
      players[#players + 1] = {
        playerId = pid,
        nickName = MockCommon.RandPlayerName(),
        heroId = MockCommon.RandPick(HERO_POOL),
        result = MockCommon.RandEscapeResult(),
        kill = kill,
        aiKill = aiKill,
        revive = MockCommon.RandInt(0, 3),
        beenRevived = MockCommon.RandInt(0, 3),
        playTime = playTime,
        propertyValue = MockCommon.RandInt(1000, 50000),
        carryOutPrice = MockCommon.RandInt(5000, 80000),
        costPrice = MockCommon.RandInt(1000, 20000),
        isMyPlayer = isMyPlayer
      }
    end
    teams[#teams + 1] = {
      teamId = teamIdx,
      teamRank = 0,
      score = 0,
      teamSize = teamSize,
      players = players
    }
  end
  local scoreTrend = {
    entries = {}
  }
  local teamScores = {}
  local teamFinished = {}
  for i = 1, teamCount do
    teamScores[i] = 0
    teamFinished[i] = false
  end
  local t = TREND_INTERVAL
  while matchDuration >= t do
    local entry = {
      elapsed_seconds = t,
      team_deltas = {}
    }
    for teamIdx = 1, teamCount do
      if not teamFinished[teamIdx] then
        local scoreDelta = math.random(-200, 200)
        if teamScores[teamIdx] + scoreDelta < 0 then
          scoreDelta = -teamScores[teamIdx]
        end
        local killDelta = 2 >= math.random(1, 10) and 1 or 0
        teamScores[teamIdx] = teamScores[teamIdx] + scoreDelta
        local finished = false
        if t >= matchDuration * 0.6 and 2 >= math.random(1, 100) then
          finished = true
          teamFinished[teamIdx] = true
        end
        entry.team_deltas[teamIdx] = {
          score_delta = scoreDelta,
          kill_delta = killDelta,
          finished = finished
        }
      end
    end
    table.insert(scoreTrend.entries, entry)
    t = t + TREND_INTERVAL
  end
  for i = 1, teamCount do
    local team = assert(teams[i])
    team.score = teamScores[i]
  end
  local rankedIndices = {}
  for i = 1, teamCount do
    rankedIndices[i] = i
  end
  table.sort(rankedIndices, function(a, b)
    return assert(teams[a]).score > assert(teams[b]).score
  end)
  for rank, teamIdx in ipairs(rankedIndices) do
    assert(teams[teamIdx]).teamRank = rank
  end
  return {
    matchDuration = matchDuration,
    matchModeId = matchModeId,
    mapId = mapId,
    roomId = roomId,
    startTime = startTime,
    myTeamId = myTeamId,
    myPlayerId = myPlayerId,
    totalTeams = teamCount,
    rankScoreOld = rankScoreOld,
    rankScoreDelta = rankScoreDelta,
    teams = teams,
    scoreTrend = scoreTrend
  }
end

-- Original source @SettlementDataMockingSOL.lua, lines 284-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GenerateFullPeakRankMockData].<upvalue:_BuildSettlementInfoRes>
SettlementDataMockin_truncated.GenerateFullPeakRankMockData__L284_353 = function(ds)
  local myTeam = assert(ds.teams[ds.myTeamId])
  local myPlayer = assert(myTeam.players[1])
  local escaped = myPlayer.result == EGspPlayerResultType.kGspPlayerResultEscaped
  local endGame = {
    kill_array = _BuildKillArray(myPlayer.kill, myPlayer.aiKill),
    carry_out_profit_price = myPlayer.carryOutPrice,
    cost_price = myPlayer.costPrice,
    carry_out_health_list = {}
  }
  local quitDeduct = escaped and 0 or -MockCommon.RandInt(5, 30)
  local challengeScore = MockCommon.RandChance(0.4) and MockCommon.RandInt(10, 60) or 0
  local playerProto = {
    type = EGspPlayerGameStatusType and EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame or 1,
    result = myPlayer.result,
    rank_match_score = ds.rankScoreOld,
    rank_match_score_delta = ds.rankScoreDelta,
    trigger_rank_shield = false,
    basic_info = {
      hero_id = myPlayer.heroId,
      nick_name = myPlayer.nickName,
      uid = MockCommon.RandUID()
    },
    end_game = endGame,
    rank_score_changes = _BuildRankScoreChanges(ds.rankScoreDelta, {quitDeduct = quitDeduct, challengeScore = challengeScore}),
    rank_currency_result = _BuildRankCurrencyResult()
  }
  local matchInfo = {
    start_time = ds.startTime,
    match_type = 0,
    mode_info = {
      match_mode_id = ds.matchModeId,
      map_id = ds.mapId,
      game_rule = MatchGameRule.PeakRanksGameRule,
      team_total_score = myTeam.score,
      reborn_boss_type = 0
    }
  }
  local teammateArray = {}
  for i = 2, #myTeam.players do
    local mate = myTeam.players[i]
    teammateArray[#teammateArray + 1] = {
      basic_info = {
        hero_id = mate.heroId,
        nick_name = mate.nickName,
        uid = MockCommon.RandUID()
      },
      result = mate.result
    }
  end
  return {
    match_info = matchInfo,
    player = playerProto,
    teammate_array = teammateArray,
    team_info = {
      team_rank = myTeam.teamRank
    }
  }
end

-- Original source @SettlementDataMockingSOL.lua, lines 358-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GenerateFullPeakRankMockData].<upvalue:_BuildSeasonRecordRes>
SettlementDataMockin_truncated.GenerateFullPeakRankMockData__L358_432 = function(ds)
  local myTeam = assert(ds.teams[ds.myTeamId])
  local myPlayer = assert(myTeam.players[1])
  local escaped = myPlayer.result == EGspPlayerResultType.kGspPlayerResultEscaped
  local abandonPenalty = escaped and 0 or -MockCommon.RandInt(5, 30)
  local challengeScore = MockCommon.RandChance(0.4) and MockCommon.RandInt(10, 60) or 0
  local rankScore = ds.rankScoreDelta - abandonPenalty - challengeScore
  local entryFeeRefunded = MockCommon.RandInt(50, 500)
  local playerRecords = {}
  for _, team in ipairs(ds.teams) do
    for _, p in ipairs(team.players) do
      local rec = {
        player_id = p.playerId,
        nick = p.nickName,
        plat_id = 0,
        account_type = 0,
        game_time = p.playTime,
        game_result = p.result,
        collection_price = p.propertyValue,
        team_id = team.teamId,
        achievements = {},
        sol_data = {
          killPlayer = p.kill,
          rescue = p.revive,
          revive = p.beenRevived,
          hero_id = p.heroId
        }
      }
      if p.isMyPlayer then
        rec.peak_match_record = {
          room_finished = true,
          team_id = team.teamId,
          team_rank = team.teamRank,
          rank_score_old = ds.rankScoreOld,
          rank_score_delta = ds.rankScoreDelta,
          rank_score_new = ds.rankScoreOld + ds.rankScoreDelta,
          team_rank_score = rankScore,
          gap_score = challengeScore,
          abandoned_score = abandonPenalty,
          entry_fee_refunded = entryFeeRefunded,
          team_final_score = team.score,
          settle_time = os.time()
        }
      end
      playerRecords[#playerRecords + 1] = rec
    end
  end
  local teamRecordList = {}
  for _, team in ipairs(ds.teams) do
    teamRecordList[#teamRecordList + 1] = {
      team_id = team.teamId,
      score = team.score,
      rank = team.teamRank,
      finished = true,
      team_color_id = team.teamId
    }
  end
  table.sort(teamRecordList, function(a, b)
    return a.rank < b.rank
  end)
  return {
    result = {code = 0},
    player_record = playerRecords,
    client_group = 0,
    game_result = myPlayer.result,
    peak_scoreboard = {
      score_trend = ds.scoreTrend,
      team_record = teamRecordList,
      finished = true
    }
  }
end

-- Original source @SettlementDataMockingSOL.lua, lines 437-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GenerateFullPeakRankMockData].<upvalue:_BuildTeamsInfo>
SettlementDataMockin_truncated.GenerateFullPeakRankMockData__L437_456 = function(ds)
  local SettlementPeakGraphDetailTeamSelect = require("DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSelect")
  local heightMode = SettlementPeakGraphDetailTeamSelect.GetHeightModeForTeamCount(#ds.teams)
  local teamsInfo = {}
  for _, team in ipairs(ds.teams) do
    local teamName, teamColor = SettlementUtil.GetSOLPeakRankTeamInfo(team.teamId)
    teamsInfo[team.teamId] = {
      teamRank = team.teamRank,
      color = teamColor,
      teamName = teamName,
      score = team.score,
      teamSize = team.teamSize,
      isMyTeam = team.teamId == ds.myTeamId,
      heightMode = heightMode
    }
  end
  return teamsInfo
end

-- Original source @SettlementDataMockingSOL.lua, lines 483-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GenerateFullPeakRankMockData]
SettlementDataMockin_truncated.GenerateFullPeakRankMockData__L483_502 = function(overrides)
  local SettlementDataSOL = require("DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL")
  local ds = _GenerateUnifiedDataset(overrides)
  local settlementInfo = _BuildSettlementInfoRes(ds)
  local recordRes = _BuildSeasonRecordRes(ds)
  local teamsInfo = _BuildTeamsInfo(ds)
  return {
    settlementInfo = settlementInfo,
    settlementData = SettlementDataSOL.New(settlementInfo),
    recordRes = recordRes,
    scoreTrend = ds.scoreTrend,
    teamsInfo = teamsInfo,
    myTeamID = ds.myTeamId,
    myPlayerID = ds.myPlayerId,
    roomId = ds.roomId,
    dataset = ds
  }
end

-- Original source @SettlementDataMockingSOL.lua, lines 518-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GeneratePeakRankWithState]
SettlementDataMockin_truncated.GeneratePeakRankWithState = function(state, overrides)
  state = state or "Global"
  local full = SettlementDataMockingSOL.GenerateFullPeakRankMockData(overrides)
  if state == "Global" then
    return full.settlementData, full.scoreTrend, full.recordRes
  elseif state == "Team" then
    return full.settlementData, nil, nil
  else
    full.settlementInfo.team_info = nil
    local SettlementDataSOL = require("DFM.Business.Module.SettlementModule.SettlementData.SettlementDataSOL")
    return SettlementDataSOL.New(full.settlementInfo), nil, nil
  end
end

-- Original source @SettlementDataMockingSOL.lua, lines 548-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GeneratePeakMatchPendingReviewData].<upvalue:_BuildPendingReviewMockOverrides>
SettlementDataMockin_truncated.GeneratePeakMatchPendingReviewData = function(index)
  local presets = {
    {
      minScore = 60,
      maxScore = 420,
      minDelta = -40,
      maxDelta = 80
    },
    {
      minScore = 520,
      maxScore = 920,
      minDelta = -50,
      maxDelta = 90
    },
    {
      minScore = 1100,
      maxScore = 1800,
      minDelta = -60,
      maxDelta = 100
    },
    {
      minScore = 2050,
      maxScore = 2850,
      minDelta = -70,
      maxDelta = 110
    },
    {
      minScore = 3050,
      maxScore = 3600,
      minDelta = -80,
      maxDelta = 120
    }
  }
  local presetCount = #presets
  local presetIndex = (index - 1) % presetCount + 1
  local preset = presets[presetIndex]
  local rankScoreOld = MockCommon.RandInt(preset.minScore, preset.maxScore)
  local rankScoreDelta = MockCommon.RandInt(preset.minDelta, preset.maxDelta)
  return {rankScoreOld = rankScoreOld, rankScoreDelta = rankScoreDelta}
end

-- Original source @SettlementDataMockingSOL.lua, lines 578-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockin<truncated>][string:GeneratePeakMatchPendingReviewData]
SettlementDataMockin_truncated.GeneratePeakMatchPendingReviewData__L578_594 = function(count)
  count = count or 2
  local roomIds = {}
  local cache = {}
  local recordMap = {}
  for i = 1, count do
    local full = SettlementDataMockingSOL.GenerateFullPeakRankMockData(_BuildPendingReviewMockOverrides(i))
    local roomId = full.roomId
    table.insert(roomIds, roomId)
    cache[roomId] = full.settlementData
    recordMap[roomId] = full.recordRes
  end
  return roomIds, cache, recordMap
end

return SettlementDataMockin_truncated
