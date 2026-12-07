-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid
-- Debug sources: @SettlementDataRaid.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementDataRaid = {}

-- Original source @SettlementDataRaid.lua, lines 6-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:New]
SettlementDataRaid.New = function(protoData)
  local success, obj = pcall(function()
    return SettlementDataRaid:NewIns(protoData)
  end)
  if success then
    return obj
  end
  logerror("SettlementDataRaid.New failed ", obj)
end

-- Original source @SettlementDataRaid.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:Cast]
SettlementDataRaid.Cast = function(settlementDataAny)
  if not settlementDataAny then
    return
  end
  if settlementDataAny._type == ESettlementNtf.SNTF_RAID then
    return settlementDataAny
  end
end

-- Original source @SettlementDataRaid.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:Ctor]
SettlementDataRaid.Ctor = function(self, protoData)
  self._type = ESettlementNtf.SNTF_RAID
  self.protoData = protoData
  self._cache = {}
  self:BuildCache()
end

-- Original source @SettlementDataRaid.lua, lines 29-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:BuildCache]
SettlementDataRaid.BuildCache = function(self)
  self._cache = {}
  local myId = Server.RoleInfoServer.playerId
  assert(myId)
  local ntf = self.protoData.settlement_ntf
  self._cache.raidStatusMap_id = Table.IndexMap(ntf.raid_player_status_array, "player_id")
  self._cache.raidDataMap_id = Table.IndexMap(self.protoData.raid_data.player_array, "player_id")
  local statusMap = {}
  for _, status in ipairs(ntf.status_array) do
    local pid = status.basic_info.player_id
    local valid
    if status.playing.hero.hero_id ~= 0 then
      valid = status.playing
    elseif status.end_game.hero.hero_id ~= 0 then
      valid = status.end_game
    else
      valid = status.quit_game
    end
    statusMap[pid] = valid
  end
  self._cache.gameStatusMap_id = statusMap
  self._cache.myRaidStatus = self._cache.raidStatusMap_id[myId]
  self._cache.taskSucc = ntf.raid_task_succ
  self._cache.playTime = self.protoData.raid_data.play_time
  self._cache.teamInfoList = self:_BuildTeamInfoList()
end

-- Original source @SettlementDataRaid.lua, lines 71-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:_BuildTeamInfoList]
SettlementDataRaid.BuildTeamInfoList = function(self)
  local myId = Server.AccountServer:GetPlayerId()
  local teamInfoList = {}
  if self.protoData.raid_data.player_array then
    for _, value in pairs(self.protoData.raid_data.player_array) do
      local row = {}
      row.playerId = value.player_id
      row.raidLevel = value.raid_level
      if myId == value.player_id then
        row.mySelf = true
      else
        row.isFriend = Server.FriendServer:CheckIsFriend(value.player_id)
      end
      table.insert(teamInfoList, row)
    end
  end
  local ntf = self.protoData.settlement_ntf
  if ntf then
    local function FindValidStatus(status)
      if status.playing.hero.hero_id ~= 0 then
        return status.playing
      elseif status.end_game.hero.hero_id ~= 0 then
        return status.end_game
      else
        return status.quit_game
      end
    end
    
    for _, status in pairs(ntf.status_array) do
      for _, row in pairs(teamInfoList) do
        if status.basic_info.player_id == row.playerId then
          row.gameNick = status.basic_info.game_nick
          local validStatus = FindValidStatus(status)
          row.heroID = validStatus.hero.hero_id
          row.accessories = validStatus.hero.accessories
          row.carryInPropsPrice = validStatus.carry_in_props_price
          row.costPrice = validStatus.cost_price
          break
        end
      end
    end
    for _, raidPlayerStatus in pairs(ntf.raid_player_status_array) do
      for _, row in pairs(teamInfoList) do
        if raidPlayerStatus.player_id == row.playerId then
          row.damageToVehicles = raidPlayerStatus.damage_to_vehicles
          row.deathCount = raidPlayerStatus.death_count
          row.healValue = raidPlayerStatus.heal_value
          row.totalDamage = raidPlayerStatus.total_damage or 0
          row.rescueCount = raidPlayerStatus.rescue_count
          row.killEnemyList = raidPlayerStatus.kill_enemy_list
          row.killNum = raidPlayerStatus.total_kill_count
          row.difficulty = raidPlayerStatus.difficulty
          row.raidScore = raidPlayerStatus.raid_score or 0
          break
        end
      end
    end
  end
  table.sort(teamInfoList, Sort.Preferenced({
    Sort.ByField("raidScore", nil, true),
    Sort.ByField("playerId")
  }))
  if self._cache.taskSucc and 0 < #teamInfoList then
    teamInfoList[1].isMVP = true
  end
  local raidEvaluation = Facade.TableManager:GetTable("RaidEvaluation")
  if raidEvaluation then
    local raidEvaluationList = {}
    for _, value in pairs(raidEvaluation) do
      table.insert(raidEvaluationList, {
        evaluateName = value.EvaluateName,
        paramID = value.ParamID,
        minValue = value.MinValue,
        evaluateWeight = value.EvaluateWeight,
        evaluateType = value.EvaluateType
      })
    end
    table.sort(raidEvaluationList, Sort.ByField("evaluateWeight", nil, true))
    local supplementInfo = {
      [1] = {
        fGet = function(x)
          return x.totalDamage or 0
        end,
        fComp = Sort.Greater,
        fTest = Sort.GEQ
      },
      [2] = {
        fGet = function(x)
          return x.deathCount or math.huge
        end,
        fComp = Sort.Less,
        fTest = Sort.LEQ
      },
      [3] = {
        fGet = function(x)
          return x.rescueCount or 0
        end,
        fComp = Sort.Greater,
        fTest = Sort.GEQ
      },
      [4] = {
        fGet = function(x)
          return x.carryInPropsPrice or 0
        end,
        fComp = Sort.Greater,
        fTest = Sort.GEQ
      },
      [5] = {
        fGet = function(x)
          return x.costPrice or math.huge
        end,
        fComp = Sort.Less,
        fTest = Sort.LEQ
      },
      [6] = {
        fGet = function(x)
          return x.killNum or 0
        end,
        fComp = Sort.Greater,
        fTest = Sort.GEQ
      }
    }
    for _, value in pairs(raidEvaluationList) do
      if supplementInfo[value.paramID] then
        value.fGet = supplementInfo[value.paramID].fGet
        value.fComp = supplementInfo[value.paramID].fComp
        value.fTest = supplementInfo[value.paramID].fTest
      end
    end
    local slotsRemaining = #teamInfoList
    for _, raidEvaluationItem in pairs(raidEvaluationList) do
      if raidEvaluationItem.fGet then
        local idx = Sort.FindPreferred(teamInfoList, Sort.By(raidEvaluationItem.fGet, raidEvaluationItem.fComp))
        if idx and not teamInfoList[idx].evaluateName then
          local bestValue = raidEvaluationItem.fGet(teamInfoList[idx])
          if raidEvaluationItem.fTest(bestValue, raidEvaluationItem.minValue) then
            slotsRemaining = slotsRemaining - 1
            teamInfoList[idx].evaluateName = raidEvaluationItem.evaluateName
            teamInfoList[idx].evaluateType = raidEvaluationItem.evaluateType
          end
        end
      end
      if slotsRemaining == 0 then
        break
      end
    end
  end
  return teamInfoList
end

-- Original source @SettlementDataRaid.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:SettlementNtf]
SettlementDataRaid.SettlementNtf = function(self)
  return self.protoData.settlement_ntf
end

-- Original source @SettlementDataRaid.lua, lines 241-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:IsLeave]
SettlementDataRaid.IsLeave = function(self)
  local myStatus = self._cache.myRaidStatus
  if not myStatus then
    return
  end
  return myStatus.leave == true
end

-- Original source @SettlementDataRaid.lua, lines 248-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:TaskSucc]
SettlementDataRaid.TaskSucc = function(self)
  local ntf = self.protoData.settlement_ntf
  if not ntf then
    return nil
  end
  return ntf.raid_task_succ
end

-- Original source @SettlementDataRaid.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:PlayerRaidStatus]
SettlementDataRaid.PlayerRaidStatus = function(self, playerId)
  return self._cache.raidStatusMap_id[playerId]
end

-- Original source @SettlementDataRaid.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:PlayerRaidData]
SettlementDataRaid.PlayerRaidData = function(self, playerId)
  return self._cache.raidDataMap_id[playerId]
end

-- Original source @SettlementDataRaid.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:PlayerGameStatus]
SettlementDataRaid.PlayerGameStatus = function(self, playerId)
  return self._cache.gameStatusMap_id[playerId]
end

-- Original source @SettlementDataRaid.lua, lines 270-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:TeamDeathCount]
SettlementDataRaid.TeamDeathCount = function(self)
  local total = 0
  for _, status in pairs(self._cache.raidStatusMap_id) do
    total = total + (status.death_count or 0)
  end
  return total
end

-- Original source @SettlementDataRaid.lua, lines 279-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:TeamCarryInPropsPrice]
SettlementDataRaid.TeamCarryInPropsPrice = function(self)
  local total = 0
  for _, status in pairs(self._cache.gameStatusMap_id) do
    total = total + (status.carry_in_props_price or 0)
  end
  return total
end

-- Original source @SettlementDataRaid.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:PlayTime]
SettlementDataRaid.PlayTime = function(self)
  return self._cache.playTime
end

-- Original source @SettlementDataRaid.lua, lines 293-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:GetMatchInfo]
SettlementDataRaid.GetMatchInfo = function(self)
  local ntf = self.protoData.settlement_ntf
  if not ntf then
    return nil
  end
  return ntf.match_info
end

-- Original source @SettlementDataRaid.lua, lines 300-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:GetMapID]
SettlementDataRaid.GetMapID = function(self)
  local matchInfo = self:GetMatchInfo()
  return matchInfo and matchInfo.mode_info and matchInfo.mode_info.map_id
end

-- Original source @SettlementDataRaid.lua, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:TeamInfoList]
SettlementDataRaid.TeamInfoList = function(self)
  return self._cache.teamInfoList
end

-- Original source @SettlementDataRaid.lua, lines 311-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataRaid][string:TeamInfoByIdx]
SettlementDataRaid.TeamInfoByIdx = function(self, idx)
  return self._cache.teamInfoList and self._cache.teamInfoList[idx]
end

return SettlementDataRaid
