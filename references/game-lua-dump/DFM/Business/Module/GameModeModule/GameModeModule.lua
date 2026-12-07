-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GameModeModule.GameModeModule
-- Debug sources: @GameModeModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameModeModule = {}

-- Original source @GameModeModule.lua, lines 8-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:Ctor]
GameModeModule.Ctor = function(self)
end

-- Original source @GameModeModule.lua, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:OnInitModule]
GameModeModule.OnInitModule = function(self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtMatchModeUpdated, self.OnMatchModeUpdated, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self.ReqModeData, self)
end

-- Original source @GameModeModule.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:ReqModeData]
GameModeModule.ReqModeData = function(self)
  Server.GameModeServer:FetchServerData()
end

-- Original source @GameModeModule.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:EnterEquipment]
GameModeModule.EnterEquipment = function(self, subMode)
  Server.GameModeServer:SetSubMode(subMode)
  Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.MapMode)
end

-- Original source @GameModeModule.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:EnterPVE]
GameModeModule.EnterPVE = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.PVESelectMissionView)
end

-- Original source @GameModeModule.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:OnDestroyModule]
GameModeModule.OnDestroyModule = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self.ReqModeData, self)
  self:RemoveAllLuaEvent()
end

-- Original source @GameModeModule.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMainModeInfo]
GameModeModule.GetMainModeInfo = function(self, mainModeId)
  return GameModeLogic.GetMainModeInfo(mainModeId)
end

-- Original source @GameModeModule.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetSubModeInfo]
GameModeModule.GetSubModeInfo = function(self, mainModeId, subModeId)
  return GameModeLogic.GetSubModeInfo(mainModeId, subModeId)
end

-- Original source @GameModeModule.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMapInfoFromMatchId]
GameModeModule.GetMapInfoFromMatchId = function(self, matchId)
  return GameModeLogic.GetMapInfoFromMatchId(matchId)
end

-- Original source @GameModeModule.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMainModeInfoFromMatchId]
GameModeModule.GetMainModeInfoFromMatchId = function(self, matchId)
  return GameModeLogic.GetMainModeInfoFromMatchId(matchId)
end

-- Original source @GameModeModule.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetSubModeInfoFromMatchId]
GameModeModule.GetSubModeInfoFromMatchId = function(self, matchId)
  return GameModeLogic.GetSubModeInfoFromMatchId(matchId)
end

-- Original source @GameModeModule.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMapInfo]
GameModeModule.GetMapInfo = function(self, mapId)
  return GameModeLogic.GetMapInfo(mapId)
end

-- Original source @GameModeModule.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMainModeList]
GameModeModule.GetMainModeList = function(self)
  return GameModeLogic.GetMainModeList()
end

-- Original source @GameModeModule.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetSubModeList]
GameModeModule.GetSubModeList = function(self, mainModeId)
  return GameModeLogic.GetSubModeList(mainModeId)
end

-- Original source @GameModeModule.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMapIdList]
GameModeModule.GetMapIdList = function(self, mainModeId, subModeId)
  return GameModeLogic.GetMapIdList(mainModeId, subModeId)
end

-- Original source @GameModeModule.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMatchIdList]
GameModeModule.GetMatchIdList = function(self, mainModeId, subModeId, mapId)
  return GameModeLogic.GetMatchIdList(mainModeId, subModeId, mapId)
end

-- Original source @GameModeModule.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetDefaultMatchId]
GameModeModule.GetDefaultMatchId = function(self, mainModeId, subModeId, mapId)
  return GameModeLogic.GetDefaultMatchId(mainModeId, subModeId, mapId)
end

-- Original source @GameModeModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetDefaultMatchIdByMainSubMode]
GameModeModule.GetDefaultMatchIdByMainSubMode = function(self, mainModeId, subModeId)
  return GameModeLogic.GetDefaultMatchIdByMainSubMode(mainModeId, subModeId)
end

-- Original source @GameModeModule.lua, lines 94-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:OnMatchModeUpdated]
GameModeModule.OnMatchModeUpdated = function(self, matchMode, oldmatchMode, bShouldShowTip)
  bShouldShowTip = setdefault(bShouldShowTip, true)
  local bIsSame = matchMode.game_mode == oldmatchMode.game_mode and matchMode.game_rule == oldmatchMode.game_rule and matchMode.sub_mode == oldmatchMode.sub_mode and matchMode.team_mode == oldmatchMode.team_mode and matchMode.raid_id == oldmatchMode.raid_id and matchMode.map_id == oldmatchMode.map_id
  if Server.TeamServer:IsInTeam() and not Server.TeamServer:IsCaptial() and not bIsSame and Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) and bShouldShowTip then
    if matchMode.game_rule == MatchGameRule.ArenaGameRule then
      if oldmatchMode.game_rule ~= MatchGameRule.ArenaGameRule then
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(Module.GameMode.Config.Loc.MapChanged, self:GetGameRuleNameByMatchModeId(matchMode.match_mode_id)))
      end
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(Module.GameMode.Config.Loc.MapChanged, self:GetStandardMapNameByMatchModeId(matchMode.match_mode_id)))
    end
  end
end

-- Original source @GameModeModule.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetModeNameByMatchModeId]
GameModeModule.GetModeNameByMatchModeId = function(self, matchModeId)
  return GameModeLogic.GetModeNameByMatchModeId(matchModeId)
end

-- Original source @GameModeModule.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:JumpMap]
GameModeModule.JumpMap = function(self, taskId)
  GameModeLogic.JumpMap(taskId)
end

-- Original source @GameModeModule.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:JumpToMP]
GameModeModule.JumpToMP = function(self, param)
  GameModeLogic.JumpToMP(param)
end

-- Original source @GameModeModule.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:JumpToSOL]
GameModeModule.JumpToSOL = function(self, param)
  GameModeLogic.JumpToSOL(param)
end

-- Original source @GameModeModule.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:JumpToSubMode]
GameModeModule.JumpToSubMode = function(self, param)
  GameModeLogic.JumpToSubMode(param)
end

-- Original source @GameModeModule.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:JumpMapWithRedirectParam]
GameModeModule.JumpMapWithRedirectParam = function(self, redirectParam1, redirectParam2, redirectParam3, redirectParam4)
  GameModeLogic.JumpMapWithRedirectParam(redirectParam1, redirectParam2, redirectParam3, redirectParam4)
end

-- Original source @GameModeModule.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:TrySwitchMode]
GameModeModule.TrySwitchMode = function(self, eSwitchMode, bKeepTeamState)
  self.Field:TrySwitchMode(eSwitchMode, bKeepTeamState)
end

-- Original source @GameModeModule.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:IsModeUnlocked]
GameModeModule.IsModeUnlocked = function(self, eArmedForceMode)
  return self.Field:IsModeUnlocked(eArmedForceMode)
end

-- Original source @GameModeModule.lua, lines 165-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMatchModeByMatchModeId]
GameModeModule.GetMatchModeByMatchModeId = function(self, matchModeId)
  local matchDataConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
  matchModeId = tonumber(matchModeId)
  if matchDataConfig then
    for k, v in pairs(matchDataConfig) do
      if v.MatchModeID == matchModeId then
        return v
      end
    end
  end
  return nil
end

-- Original source @GameModeModule.lua, lines 178-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetGameModeByMatchModeId]
GameModeModule.GetGameModeByMatchModeId = function(self, matchModeId)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local mode = -1
  if matchMode then
    mode = matchMode.GameMode
  end
  return mode
end

-- Original source @GameModeModule.lua, lines 187-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetSubModeByMatchModeId]
GameModeModule.GetSubModeByMatchModeId = function(self, matchModeId)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local mode = -1
  if matchMode then
    mode = matchMode.MatchSubMode
  end
  return mode
end

-- Original source @GameModeModule.lua, lines 196-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetTeamModeByMatchModeId]
GameModeModule.GetTeamModeByMatchModeId = function(self, matchModeId)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local mode = -1
  if matchMode then
    mode = matchMode.TeamMode
  end
  return mode
end

-- Original source @GameModeModule.lua, lines 205-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetGameRuleByMatchModeId]
GameModeModule.GetGameRuleByMatchModeId = function(self, matchModeId)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local mode = -1
  if matchMode then
    mode = matchMode.GameRule
  end
  return mode
end

-- Original source @GameModeModule.lua, lines 214-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMapIdByMatchModeId]
GameModeModule.GetMapIdByMatchModeId = function(self, matchModeId)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local mode = -1
  if matchMode then
    mode = matchMode.MapID
  end
  return mode
end

-- Original source @GameModeModule.lua, lines 223-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMatchModeIdByMapId]
GameModeModule.GetMatchModeIdByMapId = function(self, mapId)
  local matchDataConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
  mapId = tonumber(mapId)
  if matchDataConfig then
    for k, v in pairs(matchDataConfig) do
      if v.MapID == mapId then
        return v.MatchModeID
      end
    end
  end
  return nil
end

-- Original source @GameModeModule.lua, lines 236-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMatchModeByMapId]
GameModeModule.GetMatchModeByMapId = function(self, mapId)
  local matchDataConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
  mapId = tonumber(mapId)
  if matchDataConfig then
    for k, v in pairs(matchDataConfig) do
      if v.MapID == mapId then
        return v
      end
    end
  end
  return nil
end

-- Original source @GameModeModule.lua, lines 250-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:CheckMatchModeIDIsNight]
GameModeModule.CheckMatchModeIDIsNight = function(self, matchModeId)
  local subMode = self:GetSubModeByMatchModeId(matchModeId)
  if subMode == MatchSubMode.SOLNight or subMode == MatchSubMode.HighYieldSOLNight or subMode == MatchSubMode.ExtremeHighYieldSOLNight or subMode == MatchSubMode.VeryHighYieldSOLNight then
    return true
  end
  return false
end

-- Original source @GameModeModule.lua, lines 259-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:CheckSubModeIsNight]
GameModeModule.CheckSubModeIsNight = function(self, subMode)
  if subMode == MatchSubMode.SOLNight or subMode == MatchSubMode.HighYieldSOLNight or subMode == MatchSubMode.ExtremeHighYieldSOLNight or subMode == MatchSubMode.VeryHighYieldSOLNight then
    return true
  end
  return false
end

-- Original source @GameModeModule.lua, lines 266-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:CheckMatchModeIDIsFlood]
GameModeModule.CheckMatchModeIDIsFlood = function(self, matchModeId)
  local subMode = self:GetSubModeByMatchModeId(matchModeId)
  if subMode == MatchSubMode.HighYieldSOLFlood then
    return true
  end
  return false
end

-- Original source @GameModeModule.lua, lines 274-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:CheckSubModeIsFlood]
GameModeModule.CheckSubModeIsFlood = function(self, subMode)
  if subMode == MatchSubMode.HighYieldSOLFlood then
    return true
  end
  return false
end

-- Original source @GameModeModule.lua, lines 287-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:_GetMapNameByMatchModeId]
GameModeModule.GetMapNameByMatchModeId = function(self, matchModeId, bFull, bOnlyEndName, round)
  bOnlyEndName = setdefault(bOnlyEndName, false)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local frontName = "#"
  local endName = "#"
  if matchMode then
    frontName = matchMode.MapName
    if tonumber(matchModeId) == 0 then
      return frontName
    end
    if matchMode.GameMode == MatchGameMode.WorldGameMode then
      if matchMode.GameRule == MatchGameRule.SOLGameRule then
        endName = self:GetSubModeNameByMatchModeId(matchModeId, bFull)
      elseif matchMode.GameRule == MatchGameRule.RaidGameRule then
        endName = self:GetSubModeNameByMatchModeId(matchModeId, bFull)
      elseif matchMode.GameRule == MatchGameRule.SOLChallengeRule then
        if round then
          endName = StringUtil.SequentialFormat(self.Config.Loc.SOLChallengeNameFormat, round)
        else
          endName = self:GetGameRuleName(matchMode.GameRule, bFull)
        end
      else
        endName = self:GetGameRuleName(matchMode.GameRule, bFull)
      end
    elseif matchMode.GameMode == MatchGameMode.TDMGameMode then
      if matchMode.GameRule == MatchGameRule.TDMActivityGameRule then
        endName = self:GetSubModeNameByMatchModeId(matchModeId, bFull)
      else
        endName = self:GetGameRuleName(matchMode.GameRule, bFull)
      end
    else
      endName = self:GetGameRuleName(matchMode.GameRule, bFull)
    end
  end
  if bOnlyEndName then
    return endName
  else
    return StringUtil.SequentialFormat(self.Config.Loc.NameFormat, frontName, endName)
  end
end

-- Original source @GameModeModule.lua, lines 329-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetShortMapNameByMatchModeId]
GameModeModule.GetShortMapNameByMatchModeId = function(self, matchModeId)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local name = "#"
  if matchMode then
    name = matchMode.MapName
  end
  return name
end

-- Original source @GameModeModule.lua, lines 343-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetStandardMapNameByMatchModeId]
GameModeModule.GetStandardMapNameByMatchModeId = function(self, matchModeId, bOnlyEndName, round)
  return self:_GetMapNameByMatchModeId(matchModeId, false, bOnlyEndName, round)
end

-- Original source @GameModeModule.lua, lines 351-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetFullMapNameByMatchModeId]
GameModeModule.GetFullMapNameByMatchModeId = function(self, matchModeId, bOnlyEndName)
  return self:_GetMapNameByMatchModeId(matchModeId, true, bOnlyEndName)
end

-- Original source @GameModeModule.lua, lines 360-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetCustomMapNameByMatchModeId]
GameModeModule.GetCustomMapNameByMatchModeId = function(self, matchModeId, format, sequence)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local num = #sequence
  if format == "" or num == 0 or not matchMode then
    return "#"
  end

  local function getValue(value)
    return setdefault(value, false)
  end

  local nameList = {}
  for i = 1, num do
    local item = sequence[i]
    local name = ""
    if item[1] == ECustomMapNameTab.GameMode then
      name = self:GetGameModeName(matchMode.GameMode, getValue(item[2]))
    elseif item[1] == ECustomMapNameTab.GameRule then
      name = self:GetGameRuleName(matchMode.GameRule, getValue(item[2]))
    elseif item[1] == ECustomMapNameTab.MatchSubMode then
      name = self:GetSubModeNameByMatchModeId(matchModeId, getValue(item[2]))
    elseif item[1] == ECustomMapNameTab.TeamMode then
      name = self:GetTeamModeName(matchMode.TeamMode, getValue(item[2]))
    elseif item[1] == ECustomMapNameTab.Map then
      name = matchMode.MapName
    end
    table.insert(nameList, name)
  end
  return StringUtil.SequentialFormat(format, table.unpack(nameList))
end

-- Original source @GameModeModule.lua, lines 390-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetSOLMapNameByMatchMode]
GameModeModule.GetSOLMapNameByMatchMode = function(self, matchMode, bFull)
  matchMode = matchMode or Server.GameModeServer:GetMatchMode()
  if matchMode and matchMode.game_mode == MatchGameMode.WorldGameMode then
    local gameModeName = "#"
    if Server.GameModeServer:CheckMatchModeIsBossMode(matchMode) then
      gameModeName = Module.SandBoxMap.Config.Loc.BossModeText
    elseif Server.GameModeServer:CheckMatchModeIsNormalSOLMode(matchMode) then
      gameModeName = Module.SandBoxMap.Config.Loc.SOLModeText
    elseif Server.GameModeServer:CheckMatchModeIsRaidMode(matchMode) then
      gameModeName = Module.SandBoxMap.Config.Loc.RaidModeText
    elseif Server.GameModeServer:CheckMatchModeIsNightMode(matchMode) then
      gameModeName = Module.SandBoxMap.Config.Loc.NightModeText
    elseif Server.GameModeServer:CheckMatchModeIsFloodMode(matchMode) then
      gameModeName = Module.SandBoxMap.Config.Loc.FloodModeText
    elseif Server.GameModeServer:CheckMatchModeIsPoisonMode(matchMode) then
      gameModeName = Module.SandBoxMap.Config.Loc.PoisonModeText
    end
    local mapName = self:GetShortMapNameByMatchModeId(matchMode.match_mode_id)
    local subModeName = self:GetSubModeNameByMatchModeId(matchMode.match_mode_id, bFull)
    return StringUtil.SequentialFormat("{0}-{1}-{2}", gameModeName, mapName, subModeName)
  end
  return "#-#-#"
end

-- Original source @GameModeModule.lua, lines 415-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetSubModeNameByMatchModeId]
GameModeModule.GetSubModeNameByMatchModeId = function(self, matchModeId, bFull)
  bFull = setdefault(bFull, false)
  local mode = self:GetSubModeByMatchModeId(matchModeId)
  if mode == -1 then
    return "#"
  end
  return self:GetMatchSubModeName(mode, bFull, Server.GameModeServer:CheckMatchModeIdIsPoisonMode(matchModeId))
end

-- Original source @GameModeModule.lua, lines 425-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMatchSubModeName]
GameModeModule.GetMatchSubModeName = function(self, subMode, bFull, bPoison)
  bFull = setdefault(bFull, false)
  bPoison = setdefault(bPoison, false)
  if bPoison then
    if bFull then
      return Module.SandBoxMap.Config.Loc.PoisonSubModeFullText
    else
      return Module.SandBoxMap.Config.Loc.PoisonSubModeText
    end
  end
  local name = "#"
  local matchSubModeName = Facade.TableManager:GetTable("MatchSubModeName")
  if matchSubModeName then
    for key, value in pairs(matchSubModeName) do
      if value.MatchSubMode == subMode then
        if bFull then
          name = value.MatchSubModeFullName
          break
        end
        name = value.MatchSubModeName
        break
      end
    end
  end
  return name
end

-- Original source @GameModeModule.lua, lines 452-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetTeamModeNameByMatchModeId]
GameModeModule.GetTeamModeNameByMatchModeId = function(self, matchModeId, bFull)
  local mode = self:GetTeamModeByMatchModeId(matchModeId)
  if mode == -1 then
    return "#"
  end
  return self:GetTeamModeName(mode, bFull)
end

-- Original source @GameModeModule.lua, lines 460-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetTeamModeName]
GameModeModule.GetTeamModeName = function(self, teamMode, bFull)
  bFull = setdefault(bFull, false)
  local name = "#"
  local matchSubModeName = Facade.TableManager:GetTable("MatchTeamModeName")
  if matchSubModeName then
    for key, value in pairs(matchSubModeName) do
      if value.TeamMode == teamMode then
        if bFull then
          name = value.TeamModeFullName
          break
        end
        name = value.TeamModeName
        break
      end
    end
  end
  return name
end

-- Original source @GameModeModule.lua, lines 479-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetGameRuleNameByMatchModeId]
GameModeModule.GetGameRuleNameByMatchModeId = function(self, matchModeId, bFull)
  local mode = self:GetGameRuleByMatchModeId(matchModeId)
  if mode == -1 then
    return "#"
  end
  return self:GetGameRuleName(mode, bFull)
end

-- Original source @GameModeModule.lua, lines 487-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetGameRuleName]
GameModeModule.GetGameRuleName = function(self, gameRule, bFull)
  bFull = setdefault(bFull, false)
  local name = "#"
  local matchGameRuleName = Facade.TableManager:GetTable("MatchGameRuleName")
  if matchGameRuleName then
    for key, value in pairs(matchGameRuleName) do
      if value.GameRule == gameRule then
        if bFull then
          name = value.GameRuleFullName
          break
        end
        name = value.GameRuleName
        break
      end
    end
  end
  return name
end

-- Original source @GameModeModule.lua, lines 506-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetGameModeNameByMatchModeId]
GameModeModule.GetGameModeNameByMatchModeId = function(self, matchModeId, bFull)
  local mode = self:GetGameModeByMatchModeId(matchModeId)
  if mode == -1 then
    return "#"
  end
  return self:GetGameModeName(mode, bFull)
end

-- Original source @GameModeModule.lua, lines 514-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetGameModeName]
GameModeModule.GetGameModeName = function(self, gameMode, bFull)
  bFull = setdefault(bFull, false)
  local name = "#"
  local matchGameModeName = Facade.TableManager:GetTable("MatchGameModeName")
  if matchGameModeName then
    for key, value in pairs(matchGameModeName) do
      if value.GameMode == gameMode then
        if bFull then
          name = value.GameModeFullName
          break
        end
        name = value.GameModeName
        break
      end
    end
  end
  return name
end

-- Original source @GameModeModule.lua, lines 534-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetModeHallName]
GameModeModule.GetModeHallName = function(self, matchModeId)
  local mode = self:GetMatchModeByMatchModeId(matchModeId)
  local name = "#"
  if not mode then
    return name
  end
  if mode.GameMode == MatchGameMode.WorldGameMode then
    if mode.GameRule == MatchGameRule.ArenaGameRule then
      name = self:GetGameRuleName(mode.GameRule)
    elseif mode.GameRule == MatchGameRule.SOLGameRule then
      if self:CheckMatchModeIDIsNight(matchModeId) then
        name = Module.SandBoxMap.Config.Loc.NightModeText
      elseif self:CheckMatchModeIDIsFlood(matchModeId) then
        name = Module.SandBoxMap.Config.Loc.FloodModeText
      elseif Server.GameModeServer:CheckMatchModeIdIsPoisonMode(matchModeId) then
        name = Module.SandBoxMap.Config.Loc.PoisonModeText
      else
        name = self:GetShortMapNameByMatchModeId(matchModeId)
      end
    else
      name = self:GetShortMapNameByMatchModeId(matchModeId)
    end
  else
    name = self:GetGameRuleName(mode.GameRule)
  end
  return name
end

-- Original source @GameModeModule.lua, lines 563-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetTDMModeNameByGroupId]
GameModeModule.GetTDMModeNameByGroupId = function(self, groupId)
  return GameModeLogic.GetTDMModeNameByGroupId(groupId)
end

-- Original source @GameModeModule.lua, lines 570-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetSwitchModePriorityList]
GameModeModule.GetSwitchModePriorityList = function(self, bForceUpdate)
  return GameModeLogic.GetSwitchModePriorityList(bForceUpdate)
end

-- Original source @GameModeModule.lua, lines 575-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GetMatchModeIdLockState]
GameModeModule.GetMatchModeIdLockState = function(self, matchModeId, bIsBoss)
  local entranceId = Server.GameModeServer:GetEntranceIdByMatchModeId(matchModeId)
  local bIsNight = self:CheckMatchModeIDIsNight(matchModeId)
  local bIsFlood = self:CheckMatchModeIDIsFlood(matchModeId)
  local bIsPoison = Server.GameModeServer:CheckMatchModeIdIsPoisonMode(matchModeId)
  if entranceId == -1 then
    if bIsNight then
      entranceId = Server.GameModeServer:GetNightEntranceId()
    elseif bIsFlood then
      entranceId = Server.GameModeServer:GetFloodEntranceId()
    elseif bIsPoison then
      entranceId = Server.GameModeServer:GetPoisonEntranceId()
    end
  end
  if entranceId ~= -1 then
    local lockReason = Server.GameModeServer:GetWorldntranceLockState(entranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    if lockReason == MapBoardLockReason.MapOpen then
      return true
    elseif lockReason == MapBoardLockReason.MapLockByLevel then
      local level = Server.GameModeServer:GetTargetPointUnlockLevel(entranceId, nil, nil, bIsNight, bIsFlood, bIsPoison, bIsBoss)
      return false, string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, level)
    elseif lockReason == MapBoardLockReason.MapLockByOpenTime then
      local startTime = Server.GameModeServer:GetUnlockTimeStringByPointId(entranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
      return false, string.format("%s%s", Module.SandBoxMap.Config.Loc.UnlockTimeText, startTime)
    else
      return false, Module.SandBoxMap.Config.Loc.MapNotOpen
    end
  else
    return false, Module.SandBoxMap.Config.Loc.MapNotOpen
  end
end

-- Original source @GameModeModule.lua, lines 608-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:GenMatchModeByMatchModeId]
GameModeModule.GenMatchModeByMatchModeId = function(self, matchModeId)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  local matchModeInfo = {}
  if matchMode then
    matchModeInfo.match_mode_id = matchModeId
    matchModeInfo.game_mode = matchMode.GameMode
    matchModeInfo.game_rule = matchMode.GameRule
    matchModeInfo.sub_mode = matchMode.MatchSubMode
    matchModeInfo.team_mode = matchMode.TeamMode
    matchModeInfo.raid_id = matchMode.RaidID
    matchModeInfo.map_id = matchMode.MapID
    matchModeInfo.spawn_point = 0
    matchModeInfo.add_member_type = 0
    matchModeInfo.tod_info = {tod_id = 0, tod_end_timestamp = 0}
    matchModeInfo.reborn_boss_type = MatchRebornBossType.RebornBossTypeNone
  end
  return matchModeInfo
end

-- Original source @GameModeModule.lua, lines 630-636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:CheckMapIdIsSOLChallenge]
GameModeModule.CheckMapIdIsSOLChallenge = function(self, mapId)
  local matchMode = self:GetMatchModeByMapId(mapId)
  if matchMode then
    return matchMode.GameRule == MatchGameRule.SOLChallengeRule
  end
  return false
end

-- Original source @GameModeModule.lua, lines 639-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.GameModeModule][string:CheckMatchModeIdIsSOLChallenge]
GameModeModule.CheckMatchModeIdIsSOLChallenge = function(self, matchModeId)
  local matchMode = self:GetMatchModeByMatchModeId(matchModeId)
  if matchMode then
    return matchMode.GameRule == MatchGameRule.SOLChallengeRule
  end
  return false
end

return GameModeModule
