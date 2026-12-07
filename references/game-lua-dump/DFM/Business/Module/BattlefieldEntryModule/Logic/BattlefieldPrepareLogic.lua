-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic
-- Debug sources: @BattlefieldPrepareLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldPrepareLogic = {}

-- Original source @BattlefieldPrepareLogic.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:-1][string:fGetStartButtonText]
BattlefieldPrepareLogic.GetStateMap_fGetStartButtonText = function()
  return Config.Loc.Prepare[Config.EPrepareType.UnInited]
end

-- Original source @BattlefieldPrepareLogic.lua, lines 28-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:0][string:fStartClicked]
BattlefieldPrepareLogic.GetStateMap_fStartClicked = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchEnterGame)
  if Server.TeamServer:GetEnableMPRankMatch() and not Module.BattlefieldEntry:CheckIsCommanderMode() and BattlefieldPrepareLogic.CheckIsNeedDownloadAllMap() then
    return
  end
  local isExceed, tipStr = Module.BattlefieldEntry:CheckIsType4MapBannedExceededAndReset()
  if isExceed then
    Module.CommonTips:ShowSimpleTip(tipStr)
    return
  end
  if not BattlefieldPrepareLogic.CheckMapIsDownload() then
    return
  end
  if Server.GameModeServer:IsGroupEnableHalfJoin(Module.BattlefieldEntry:GetGroupId()) and not BattlefieldPrepareLogic.CheckRotateMapAllDownloaded() then
    Module.CommonTips:ShowSimpleTip(Module.BattlefieldEntry.Config.Loc.HasNotDownloadMap)
    return
  end
  local hasValidHero, heroNames = Module.BattlefieldEntry:CheckHasValidHero(Module.BattlefieldEntry:GetGroupId())
  if not hasValidHero then
    Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(Module.BattlefieldEntry.Config.Loc.NoAvailableHero, {heroNames = heroNames}), 3)
    return
  end
  if Server.TeamServer:GetEnableMPRankMatch() and not Module.BattlefieldEntry:CheckIsCommanderMode() then
    local bIsLocked, needLevel = BattlefieldPrepareLogic.CheckRankLockedBySeasonLevel()
    if bIsLocked then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.CantMatchScoreReadyTipText)
      return
    end
  end
  local isLockedByPlayerLevel, unlockLevel = BattlefieldPrepareLogic.CheckIsModeLockedByPlayerLevel()
  if isLockedByPlayerLevel then
    Module.CommonTips:ShowSimpleTip(string.format(Module.BattlefieldEntry.Config.Loc.OpenLevelTips, unlockLevel))
    return
  end
  local isLockedByRankScore, unlockScore = BattlefieldPrepareLogic.CheckIsModeLockedByRankScore()
  if isLockedByRankScore then
    local rankData = Module.Tournament:GetRankDataByScore(unlockScore)
    Module.CommonTips:ShowSimpleTip(string.format(Module.BattlefieldEntry.Config.Loc.OpenRankLevelTips, rankData and rankData.Name or "?"))
    return
  end
  if Module.BattlefieldEntry:CheckIsCommanderMode(Module.BattlefieldEntry:GetGroupId()) then
    local isLocked, unlockDesc = BattlefieldPrepareLogic.CheckIsModeLockedByCommanderCondition()
    if isLocked then
      Module.CommonTips:ShowSimpleTip(unlockDesc)
      return
    end
  end
  if not Module.Safe:CheckBootInstalled() then
    logerror("BattlefieldPrepareLogic:OnStartBtnClick, boot not installed!")
    return
  end
  local fCallback = SafeCallBack(BattlefieldPrepareLogic.SetPrepareState, nil, Config.EPrepareType.Ready)
  Server.TeamServer:SendMatchReady(true, fCallback)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 97-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:0][string:fLeave]
BattlefieldPrepareLogic.GetStateMap_fLeave = function()
end

-- Original source @BattlefieldPrepareLogic.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:0][string:fGetStartButtonText]
BattlefieldPrepareLogic.GetStateMap_fGetStartButtonText__L99_102 = function()
  local readyNum, totalNum = BattlefieldPrepareLogic.GetReadyAndTotalNum()
  return StringUtil.SequentialFormat("{0}[{1}/{2}]", Config.Loc.Prepare[Config.EPrepareType.NotReady], readyNum, totalNum)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 105-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:1][string:fStartClicked]
BattlefieldPrepareLogic.GetStateMap_fStartClicked__L105_109 = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
  local fCallback = SafeCallBack(BattlefieldPrepareLogic.SetPrepareState, nil, Config.EPrepareType.NotReady)
  Server.TeamServer:SendMatchReady(false, fCallback)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 114-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:1][string:fGetStartButtonText]
BattlefieldPrepareLogic.GetStateMap_fGetStartButtonText__L114_117 = function()
  local readyNum, totalNum = BattlefieldPrepareLogic.GetReadyAndTotalNum()
  return StringUtil.SequentialFormat("{0}[{1}/{2}]", Config.Loc.Prepare[Config.EPrepareType.Ready], readyNum, totalNum)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 121-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:2][string:fStartClicked]
BattlefieldPrepareLogic.GetStateMap_fStartClicked__L121_215 = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchEnterGame)
  local bInProtectTime, sec = Module.Tournament:IsInSeasonInitProtectTime()
  if bInProtectTime then
    Module.CommonTips:ShowSimpleTip(string.format(Module.Tournament.Config.Loc.SeasonInInitProtectTime, sec))
    return
  end
  if Server.TeamServer:GetEnableMPRankMatch() and not Module.BattlefieldEntry:CheckIsCommanderMode() and BattlefieldPrepareLogic.CheckIsNeedDownloadAllMap() then
    return
  end
  local isExceed, tipStr = Module.BattlefieldEntry:CheckIsType4MapBannedExceededAndReset()
  if isExceed then
    Module.CommonTips:ShowSimpleTip(tipStr)
    return
  end
  if not BattlefieldPrepareLogic.CheckMapIsDownload() then
    return
  end
  if Server.GameModeServer:IsGroupEnableHalfJoin(Module.BattlefieldEntry:GetGroupId()) and not BattlefieldPrepareLogic.CheckRotateMapAllDownloaded() then
    Module.CommonTips:ShowSimpleTip(Module.BattlefieldEntry.Config.Loc.HasNotDownloadMap)
    return
  end
  if not Module.Safe:CheckBootInstalled() then
    logerror("BattlefieldPrepareLogic:OnStartBtnClick, boot not installed!")
    return
  end
  local hasValidHero, heroNames = Module.BattlefieldEntry:CheckHasValidHero(Module.BattlefieldEntry:GetGroupId())
  if not hasValidHero then
    Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(Module.BattlefieldEntry.Config.Loc.NoAvailableHero, {heroNames = heroNames}), 3)
    return
  end
  if Server.TeamServer:GetEnableMPRankMatch() and not Module.BattlefieldEntry:CheckIsCommanderMode() then
    local bIsLocked, _, unlockTip = BattlefieldPrepareLogic.CheckRankLockedBySeasonLevel()
    if bIsLocked then
      local tip = unlockTip and unlockTip ~= "" and unlockTip or Module.IrisSafeHouse.Config.Loc.CantMatchScoreReadyTipText
      Module.CommonTips:ShowSimpleTip(tip)
      return
    end
  end
  local isLockedByPlayerLevel, unlockLevel = BattlefieldPrepareLogic.CheckIsModeLockedByPlayerLevel()
  if isLockedByPlayerLevel then
    Module.CommonTips:ShowSimpleTip(string.format(Module.BattlefieldEntry.Config.Loc.OpenLevelTips, unlockLevel))
    return
  end
  local isLockedByRankScore, unlockScore = BattlefieldPrepareLogic.CheckIsModeLockedByRankScore()
  if isLockedByRankScore then
    local rankData = Module.Tournament:GetRankDataByScore(unlockScore)
    Module.CommonTips:ShowSimpleTip(string.format(Module.BattlefieldEntry.Config.Loc.OpenRankLevelTips, rankData and rankData.Name or "?"))
    return
  end
  if Module.BattlefieldEntry:CheckIsCommanderMode(Module.BattlefieldEntry:GetGroupId()) then
    local isLocked, unlockDesc = BattlefieldPrepareLogic.CheckIsModeLockedByCommanderCondition()
    if isLocked then
      Module.CommonTips:ShowSimpleTip(unlockDesc)
      return
    end
  end
  if not Server.GameModeServer:GetIsModeOpen(Module.BattlefieldEntry:GetGroupId()) then
    logerror("BattlefieldPrepareLogic:OnStartBtnClick, mode not open!")
    Server.GameModeServer:RequestTDMMapBoard()
    return
  elseif not Server.GameModeServer:IsGroupEnableHalfJoin(Module.BattlefieldEntry:GetGroupId()) then
    for k, v in pairs(Module.BattlefieldEntry:GetSelectedMapList() or {}) do
      if not Server.GameModeServer:GetIsMapOpenByMapInfo(v) then
        logerror("BattlefieldPrepareLogic:OnStartBtnClick, map not open!")
        Server.GameModeServer:RequestTDMMapBoard()
        return
      end
    end
  end
  if not BattlefieldPrepareLogic.CheckTeammateIsReady() then
    return
  end
  BattlefieldPrepareLogic.CaptainStartMatch()
end

-- Original source @BattlefieldPrepareLogic.lua, lines 220-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:2][string:fGetStartButtonText]
BattlefieldPrepareLogic.GetStateMap_fGetStartButtonText__L220_228 = function(self)
  if Server.TeamServer:IsCaptial() and Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
    local readyNum, totalNum = BattlefieldPrepareLogic.GetReadyAndTotalNum()
    local text = string.format(Config.Loc.StartMatch, readyNum, totalNum)
    return text
  else
    return Config.Loc.Prepare[Config.EPrepareType.Captain]
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 231-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:3][string:fStartClicked]
BattlefieldPrepareLogic.GetStateMap_fStartClicked__L231_238 = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
  if Server.TeamServer:IsCaptial() or Server.TeamServer:GetTeamNum() <= 1 then
    Server.TeamServer:SendCancelMatching()
  else
    Module.CommonTips:ShowSimpleTip(Config.Loc.OnlyCaptain)
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 243-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:3][string:fGetStartButtonText]
BattlefieldPrepareLogic.GetStateMap_fGetStartButtonText__L243_249 = function(self)
  if not (not Server.TeamServer:IsCaptial() and Server.TeamServer:IsInTeam()) or Server.TeamServer:GetTeamNum() <= 1 then
    return Config.Loc.CancelMatch
  else
    return Config.Loc.Matching
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 254-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:InitEvents]
BattlefieldPrepareLogic.InitEvents = function()
  _allEvents.hMatchGatePunish = Server.TeamServer.Events.evtMatchGatePunishFailed:AddListener(BattlefieldPrepareLogic._OnMatchGatePunishFailed)
  _allEvents.hMatchGateBanTooManyMaps = Server.TeamServer.Events.evtMatchGateBanTooManyMaps:AddListener(BattlefieldPrepareLogic._OnMatchGateBanTooManyMaps)
  _allEvents.hReadyStateChanged = Server.TeamServer.Events.evtReadyStateChanged:AddListener(BattlefieldPrepareLogic._OnReadyStateChanged)
  _allEvents.hJoinTeam = Server.TeamServer.Events.evtJoinTeam:AddListener(BattlefieldPrepareLogic._OnJoinTeam)
  _allEvents.hAlreadyEnterMatch = Server.TeamServer.Events.evtAlreadyEnterMatch:AddListener(BattlefieldPrepareLogic.OnPrepareStateRefreshed)
  _allEvents.hTeamMemberUpdated = Config.evtBattlefieldEntryTeamMemberUpdated:AddListener(BattlefieldPrepareLogic._OnTeamMemberChanged)
  _allEvents.hEndMatching = Server.MatchServer.Events.evtEndMatching:AddListener(BattlefieldPrepareLogic._OnEndMatching)
  _allEvents.hStartMatching = Server.MatchServer.Events.evtStartMatching:AddListener(BattlefieldPrepareLogic._OnStartMatching)
  _allEvents.hNewSeasonComing = Server.TournamentServer.Events.evtNewSeasonComing:AddListener(BattlefieldPrepareLogic._OnNewSeasonComing)
  _allEvents.hTeammateStateChanged = Server.TeamServer.Events.evtTeammateStateChanged:AddListener(BattlefieldPrepareLogic._OnTeammateStateChanged)
  _allEvents.hRankMatchChanged = Server.TeamServer.Events.evtRankMatchChanged:AddListener(BattlefieldPrepareLogic._OnRankMatchChanged)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 279-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:RemoveEvents]
BattlefieldPrepareLogic.RemoveEvents = function()
  Server.TeamServer.Events.evtMatchGatePunishFailed:RemoveListenerByHandle(_allEvents.hMatchGatePunish)
  Server.TeamServer.Events.evtMatchGateBanTooManyMaps:RemoveListenerByHandle(_allEvents.hMatchGateBanTooManyMaps)
  Server.TeamServer.Events.evtReadyStateChanged:RemoveListenerByHandle(_allEvents.hReadyStateChanged)
  Server.TeamServer.Events.evtJoinTeam:RemoveListenerByHandle(_allEvents.hJoinTeam)
  Server.TeamServer.Events.evtAlreadyEnterMatch:RemoveListenerByHandle(_allEvents.hAlreadyEnterMatch)
  Server.MatchServer.Events.evtStartMatching:RemoveListenerByHandle(_allEvents.hStartMatching)
  Config.evtBattlefieldEntryTeamMemberUpdated:RemoveListenerByHandle(_allEvents.hTeamMemberUpdated)
  Server.MatchServer.Events.evtEndMatching:RemoveListenerByHandle(_allEvents.hEndMatching)
  Server.TournamentServer.Events.evtNewSeasonComing:RemoveListenerByHandle(_allEvents.hNewSeasonComing)
  Server.TeamServer.Events.evtTeammateStateChanged:RemoveListenerByHandle(_allEvents.hTeammateStateChanged)
  Server.TeamServer.Events.evtRankMatchChanged:RemoveListenerByHandle(BattlefieldPrepareLogic.hRankMatchChanged)
  _allEvents = {}
end

-- Original source @BattlefieldPrepareLogic.lua, lines 294-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:SetPrepareState]
BattlefieldPrepareLogic.SetPrepareState = function(newState)
  logwarning("[BattlefieldPrepareLogic]setpreparestate:", newState)
  local preState = BattlefieldPrepareLogic.GetPrepareState()
  Module.BattlefieldEntry.Field:SetPrepareState(newState)
  Module.BattlefieldEntry.Config.evtPrepareStateChanged:Invoke(newState, preState)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetPrepareState]
BattlefieldPrepareLogic.GetPrepareState = function()
  return Module.BattlefieldEntry.Field:GetPrepareState()
end

-- Original source @BattlefieldPrepareLogic.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetStateMap]
BattlefieldPrepareLogic.GetStateMap = function()
  return _stateMap
end

-- Original source @BattlefieldPrepareLogic.lua, lines 309-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetReadyAndTotalNum]
BattlefieldPrepareLogic.GetReadyAndTotalNum = function()
  local members = Server.TeamServer:GetMembers()
  local readyNum = 0
  local totalNum = Server.TeamServer:GetTeamNum()
  for _, v in pairs(members) do
    if Server.TeamServer:IsCaptial(v.PlayerID) or v.State & TeamMemberState.MemReady ~= 0 and v.State & TeamMemberState.MemInMatch == 0 then
      readyNum = readyNum + 1
    end
  end
  return readyNum, totalNum
end

-- Original source @BattlefieldPrepareLogic.lua, lines 322-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckTeammateIsReady]
BattlefieldPrepareLogic.CheckTeammateIsReady = function()
  if Server.TeamServer:GetTeamNum() > 1 and Server.TeamServer:IsCaptial() then
    local readyNum, totalNum = BattlefieldPrepareLogic.GetReadyAndTotalNum()
    loginfo("readyNum", readyNum, "totalNum", totalNum)
    if readyNum ~= totalNum then
      local otherMembers = Server.TeamServer:GetOtherMembers()
      local notReadyMembers = {}
      for k, v in pairs(otherMembers) do
        if not Server.TeamServer:IsReady(v.PlayerID) or Server.TeamServer:IsInMatch(v.PlayerID) then
          table.insert(notReadyMembers, v)
        end
      end
      local tips = ""
      local length = #notReadyMembers
      for k, v in pairs(notReadyMembers) do
        tips = tips .. v.PlayerName
        if k ~= length then
          tips = tips .. ","
        end
      end
      Module.CommonTips:ShowSimpleTip(string.format(Server.TeamServer.Loc.TeammateCantStart, tips))
      return false
    else
      return true
    end
  end
  return true
end

-- Original source @BattlefieldPrepareLogic.lua, lines 352-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CaptainStartMatch]
BattlefieldPrepareLogic.CaptainStartMatch = function()
  local modeList = Field:GetModeList()
  if #modeList == 0 then
    Module.CommonTips:ShowSimpleTip(Config.Loc.MapListShouldNotEmpty)
    return
  end
  logerror("BattlefieldPrepareLogic.CaptainStartMatch downloadedMapIdAndPackId", BattlefieldPrepareLogic.GenDownloadedMapIdStr(), BattlefieldPrepareLogic.GenDownloadedPackIdStr())
  if Server.TeamServer:IsInTeam() then
    if not Server.TeamServer:CheckCanStartMatch() then
      loginfo("Could not start match with team currently.")
      Server.TeamServer:SendTeamMatching()
      return
    end
    Server.TeamServer:SendTeamMatching()
  else
    local function fSendMatch()
      Server.TeamServer:SendPersonMatchingWithParams(modeList, false, 0, Field:GetGroupId())
    end
    
    if Server.RoomServer:GetIsInRoom() then
      Module.Room:ExitRoom(fSendMatch)
    else
      fSendMatch()
    end
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 384-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GenDownloadedMapIdStr]
BattlefieldPrepareLogic.GenDownloadedMapIdStr = function()
  local downloadedMapIdStr = ""
  for k, v in pairs(Field:GetModeList() or {}) do
    local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(v.map_id)
    if Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName) then
      local connectStr = downloadedMapIdStr == "" and "" or ","
      downloadedMapIdStr = downloadedMapIdStr .. connectStr .. v.map_id
    end
  end
  return downloadedMapIdStr
end

-- Original source @BattlefieldPrepareLogic.lua, lines 396-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GenDownloadedPackIdStr]
BattlefieldPrepareLogic.GenDownloadedPackIdStr = function()
  local packIdStr = ""
  local packIdList = {}
  for k, v in pairs(Server.LitePackServer:GetAllDownloadedQuestIDs() or {}) do
    if not table.contains(packIdList, v) then
      table.insert(packIdList, v)
      local connectStr = packIdStr == "" and "" or ","
      packIdStr = string.format("%s%s%d", packIdStr, connectStr, v)
    end
  end
  return packIdStr
end

-- Original source @BattlefieldPrepareLogic.lua, lines 409-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:OnMapBtnClicked]
BattlefieldPrepareLogic.OnMapBtnClicked = function()
  if DFHD_LUA == 1 then
    LogAnalysisTool.SignButtonClicked(10120007)
    loginfo("[BattleField] mp hd click map")
  else
    LogAnalysisTool.SignButtonClicked(20120005)
  end
  if Server.MatchServer:GetIsMatching() then
    Module.CommonTips:ShowSimpleTip(Config.Loc.CantChangeMapWhenMatching)
    return
  end
  EntryLogic.OpenModeSelector()
end

-- Original source @BattlefieldPrepareLogic.lua, lines 423-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:OnStartBtnClicked]
BattlefieldPrepareLogic.OnStartBtnClicked = function()
  local prepareState = BattlefieldPrepareLogic.GetPrepareState()
  logwarning("[BattlefieldPrepare] View:_OnStartBtnClicked", prepareState)
  local stateInfo = _stateMap[prepareState]
  if stateInfo ~= nil then
    stateInfo.fStartClicked()
    Module.BattlefieldEntry.Config.evtStartClicked:Invoke()
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 433-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GenerateMatchModeInfoByMatchId]
BattlefieldPrepareLogic.GenerateMatchModeInfoByMatchId = function(matchId)
  matchId = matchId or 0
  local matchModeConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
  local matchModeRow = matchModeConfig[matchId]
  matchModeRow = matchModeRow or {}
  local matchModeInfo = {}
  matchModeInfo.team_mode = matchModeRow.TeamMode
  matchModeInfo.map_id = matchModeRow.MapID
  matchModeInfo.game_rule = matchModeRow.GameRule
  matchModeInfo.raid_id = matchModeRow.RaidID
  matchModeInfo.sub_mode = matchModeRow.MatchSubMode
  matchModeInfo.match_mode_id = matchModeRow.MatchModeID
  matchModeInfo.game_mode = matchModeRow.GameMode
  matchModeInfo.add_member_type = 1
  matchModeInfo.equip_price = 0
  matchModeInfo.spawn_point = 0
  return matchModeInfo
end

-- Original source @BattlefieldPrepareLogic.lua, lines 453-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:InitMapInfo]
BattlefieldPrepareLogic.InitMapInfo = function()
  loginfo("BattlefieldPrepareLogic.InitMapInfo")
  Field:ResetToDefaultMaps()

  local function fRequestCallback()
    local mapInfoList = {}
    for k, v in pairs(Server.GameModeServer:GetAvailableTDMGroup() or {}) do
      for i, j in pairs(Server.GameModeServer:GetTDMMapInGroup(v) or {}) do
        local mapData = Module.BattlefieldEntry:GetMapDataByMatchId(j.match_id, v)
        table.insert(mapInfoList, {
          groupId = j.group_id,
          matchId = j.match_id,
          mapId = j.mode and j.mode.map_id,
          categoryId = j.map_category_id,
          groupType = j.group_type,
          modeName = mapData and mapData.ModeName,
          mapName = mapData and mapData.MapName,
          modeLabel = mapData and mapData.ModeLabel,
          modeLabelNeedReddot = mapData and mapData.ModeLabelNeedReddot,
          mapLabel = mapData and mapData.MapLabel,
          mapLabelNeedReddot = mapData and mapData.MapLabelNeedReddot,
          groupMapSelectType = j.group_map_select_type,
          groupMapSelectTypeParam = j.group_map_select_type_param,
          isTournement = j.is_tournement,
          modePlayerLv = j.mode_player_lv,
          modePlayerRank = j.mode_player_rank,
          modeThumbnail = j.mode_thumbnail,
          mapThumbnail = j.map_thumbnail,
          isEnableRotate = j.enable_rotate_half_join,
          lockReason = j.lock_reason,
          startType = j.start_type,
          loopCloseSec = j.loop_close_sec,
          curStartStamp = j.cur_start_stamp,
          curEndStamp = j.cur_end_stamp,
          nextStartStamp = j.next_start_stamp,
          nextEndStamp = j.next_end_stamp
        })
      end
    end
    loginfo("logTDMMapBoardDesc", #mapInfoList)
    for k, v in pairs(mapInfoList) do
      loginfo(v.groupId, v.matchId, v.mapId, v.categoryId, v.groupType, v.modeName, v.mapName, v.modeLabel, v.modeLabelNeedReddot, v.mapLabel, v.mapLabelNeedReddot, v.groupMapSelectType, v.groupMapSelectTypeParam, v.isTournement, v.modePlayerLv, v.modePlayerRank, v.modeThumbnail, v.mapThumbnail, v.isEnableRotate, v.lockReason, v.startType, v.loopCloseSec, v.curStartStamp, v.curEndStamp, v.nextStartStamp, v.nextEndStamp)
    end
  end

  Server.GameModeServer:RequestTDMMapBoard(fRequestCallback)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 506-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnMatchGatePunishFailed]
BattlefieldPrepareLogic.OnMatchGatePunishFailed = function(ntf)
  local mode = Server.ArmedForceServer:GetCurArmedForceMode()
  if mode == EArmedForceMode.SOL then
    return
  end
  if ntf then
    local playerName = ntf.punish_nick_name
    local punishInfo = ntf.punish_info
    loginfo("BattlefieldPrepareLogic:OnMatchGatePunishFailed", playerName)
    if playerName and punishInfo then
      do
        local punishMsg = Server.AccountServer:SerializePunishNtfMessage(punishInfo)
        if punishMsg then
          Module.CommonTips:ShowSimpleTip(punishMsg)
          return
        end
        local puishReasonStr = ""
        if punishInfo.reason then
          local accountPunishData = Facade.TableManager:GetTable("AccountPunishReason")
          local findedMsgData = table.find(accountPunishData, function(v, k)
            return k == tostring(punishInfo.reason)
          end)
          if findedMsgData then
            puishReasonStr = findedMsgData.Message
          else
            puishReasonStr = punishInfo.reason
          end
        end
        local limitTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(punishInfo.over_time)
        local tips = string.format(Module.Preparation.Config.Tips.MatchGatePunishFailed, playerName, puishReasonStr, limitTime)
        Module.CommonTips:ShowSimpleTip(tips)
      end
    end
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 546-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnMatchGateBanTooManyMaps]
BattlefieldPrepareLogic.OnMatchGateBanTooManyMaps = function()
  loginfo("BattlefieldPrepareLogic._OnMatchGateBanTooManyMaps")

  local function fReqMapInfoCallback()
    if not Server.TeamServer:IsMember() then
      Module.BattlefieldEntry:SetCatchedMatchIdListAndGroupId({}, Module.BattlefieldEntry:GetGroupId())
      Module.BattlefieldEntry.Field:ResetToDefaultMaps()
    end
  end

  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    Server.GameModeServer:RequestTDMMapBoard(fReqMapInfoCallback)
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 559-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnReadyStateChanged]
BattlefieldPrepareLogic.OnReadyStateChanged = function(playerID)
  if Server.MatchServer:GetIsMatching() then
    BattlefieldPrepareLogic.SetPrepareState(Config.EPrepareType.Matching)
    return
  end
  if playerID == Server.AccountServer:GetPlayerId() then
    BattlefieldPrepareLogic.SetPrepareState(Server.TeamServer:IsInTeam() and Server.TeamServer:IsCaptial() and Config.EPrepareType.Captain or Server.TeamServer:IsReady() and Config.EPrepareType.Ready or Config.EPrepareType.NotReady)
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 572-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnJoinTeam]
BattlefieldPrepareLogic.OnJoinTeam = function(teamID)
  if not Server.TeamServer:IsInTeam() or Server.TeamServer:IsCaptial() then
    BattlefieldPrepareLogic.SetPrepareState(Config.EPrepareType.Captain)
  else
    BattlefieldPrepareLogic.SetPrepareState(Server.TeamServer:IsReady() and Config.EPrepareType.Ready or Config.EPrepareType.NotReady)
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 585-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnTeammateStateChanged]
BattlefieldPrepareLogic.OnTeammateStateChanged = function()
  BattlefieldPrepareLogic.OnPrepareStateRefreshed()
end

-- Original source @BattlefieldPrepareLogic.lua, lines 589-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnRankMatchChanged]
BattlefieldPrepareLogic.OnRankMatchChanged = function(rankState, oldState)
  if rankState ~= oldState and Server.TeamServer:IsMember() and BattlefieldPrepareLogic.GetPrepareState() == Config.EPrepareType.Ready then
    Server.TeamServer:SendMatchReady(false)
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 595-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:OnPrepareStateRefreshed]
BattlefieldPrepareLogic.OnPrepareStateRefreshed = function()
  if Server.MatchServer:GetIsWaitForGotoGame() then
    loginfo("[BattlefieldPrepareLogic] GetIsWaitForGotoGame no need change startText")
    return
  end
  if Server.MatchServer:GetIsMatching() then
    BattlefieldPrepareLogic.SetPrepareState(Config.EPrepareType.Matching)
    return
  end
  if Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
    if Server.TeamServer:IsCaptial() then
      BattlefieldPrepareLogic.SetPrepareState(Config.EPrepareType.Captain)
    elseif Server.TeamServer:IsReady() then
      BattlefieldPrepareLogic.SetPrepareState(Config.EPrepareType.Ready)
    else
      BattlefieldPrepareLogic.SetPrepareState(Config.EPrepareType.NotReady)
    end
  else
    BattlefieldPrepareLogic.SetPrepareState(Config.EPrepareType.Captain)
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 624-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnStartMatching]
BattlefieldPrepareLogic.OnStartMatching = function()
  loginfo("[BattlefieldPrepareLogic] _OnStartMatching")
  BattlefieldPrepareLogic.SetPrepareState(Config.EPrepareType.Matching)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 629-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnEndMatching]
BattlefieldPrepareLogic.OnEndMatching = function()
  loginfo("[BattlefieldPrepareLogic] _OnEndMatching")
  BattlefieldPrepareLogic.OnPrepareStateRefreshed()
  if Server.MatchServer:GetIsIdle() then
    Module.ExpansionPackCoordinator:CheckIfAutoDownloadPacks(2)
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 637-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:_OnNewSeasonComing]
BattlefieldPrepareLogic.OnNewSeasonComing = function()
  loginfo("BattlefieldPrepareLogic._OnNewSeasonComing")
  local prepareState = BattlefieldPrepareLogic.GetPrepareState()
  loginfo("BattlefieldPrepareLogic._OnNewSeasonComing", prepareState, Server.TeamServer:IsMember())
  if prepareState == Config.EPrepareType.Matching and not Server.TeamServer:IsMember() then
    Server.TeamServer:SendCancelMatching()
  elseif prepareState == Config.EPrepareType.Ready then
    Server.TeamServer:SendMatchReady(false)
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 648-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetMapName]
BattlefieldPrepareLogic.GetMapName = function()
  local mapName = Module.Match:GetMapName(EArmedForceMode.MP)
  logwarning("PrepareRegion:_RefreshMapName", mapName)
  return mapName
end

-- Original source @BattlefieldPrepareLogic.lua, lines 655-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetConfig]
BattlefieldPrepareLogic.GetConfig = function()
  return Config
end

-- Original source @BattlefieldPrepareLogic.lua, lines 659-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:GetMatchId]
BattlefieldPrepareLogic.GetMatchId = function()
  return Field:GetMatchId()
end

-- Original source @BattlefieldPrepareLogic.lua, lines 663-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:SetMatchId]
BattlefieldPrepareLogic.SetMatchId = function(matchId)
  return Field:SetMatchId(matchId)
end

-- Original source @BattlefieldPrepareLogic.lua, lines 667-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckRankLockedBySeasonLevel]
BattlefieldPrepareLogic.CheckRankLockedBySeasonLevel = function()
  local data = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleScoreMP)
  if data then
    return not data.bIsUnlocked, data.unlock1Condition, data.unlocktips
  end
  return false, 0, ""
end

-- Original source @BattlefieldPrepareLogic.lua, lines 675-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckIsModeLockedByPlayerLevel]
BattlefieldPrepareLogic.CheckIsModeLockedByPlayerLevel = function()
  loginfo("BattlefieldPrepareLogic.CheckIsModeLockedByPlayerLevel")
  local mapList = Module.BattlefieldEntry:GetSelectedMapList()
  for k, v in pairs(mapList or {}) do
    if Server.RoleInfoServer.accountLevel < v.mode_player_lv then
      return true, v.mode_player_lv
    end
  end
  return false
end

-- Original source @BattlefieldPrepareLogic.lua, lines 686-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckIsModeLockedByRankScore]
BattlefieldPrepareLogic.CheckIsModeLockedByRankScore = function()
  loginfo("BattlefieldPrepareLogic.CheckIsModeLockedByRankScore")
  local mapList = Module.BattlefieldEntry:GetSelectedMapList()
  local maxRankScore = Server.TournamentServer:GetMaxRankScore()
  for k, v in pairs(mapList or {}) do
    if maxRankScore < v.mode_player_rank then
      return true, v.mode_player_rank
    end
  end
  return false
end

-- Original source @BattlefieldPrepareLogic.lua, lines 698-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckIsModeLockedByCommanderCondition]
BattlefieldPrepareLogic.CheckIsModeLockedByCommanderCondition = function()
  loginfo("BattlefieldPrepareLogic.CheckIsModeLockedByCommanderCondition")
  local isUnlock, unlockDesc = Server.TeamServer:GetTeamNum() >= 2 and true or Module.BattlefieldEntry:CheckIsCommanderUnlock()
  return not isUnlock, unlockDesc
end

-- Original source @BattlefieldPrepareLogic.lua, lines 704-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckIsSupportTournament]
BattlefieldPrepareLogic.CheckIsSupportTournament = function()
  for k, v in pairs(Module.BattlefieldEntry:GetSelectedMapList() or {}) do
    if not v.is_tournement then
      return false
    end
  end
  return true
end

-- Original source @BattlefieldPrepareLogic.lua, lines 713-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckMapIsDownload]
BattlefieldPrepareLogic.CheckMapIsDownload = function()
  loginfo("BattlefieldPrepareLogic.CheckMapIsDownload", Module.ExpansionPackCoordinator:IsSupportLitePackage(), IsPS5Family())
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() or IsPS5Family() then
    local modeList = Module.BattlefieldEntry:GetSelectedModeList()
    if modeList and modeList[1] then
      local groupId = Module.BattlefieldEntry:GetGroupId()
      local groupMapSelectType = Server.GameModeServer:GetTDMGroupMapSelectType(groupId)
      local downloadedNum = 0
      local downloadedMapStr = ""
      for key, value in pairs(modeList or {}) do
        local mapId = value.map_id
        local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(mapId)
        local isDownload = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName)
        if isDownload then
          downloadedNum = downloadedNum + 1
          local separateStr = downloadedNum == 1 and "" or "_"
          downloadedMapStr = string.format("%s%s%d", downloadedMapStr, separateStr, mapId)
        end
      end
      logerror("BattlefieldPrepareLogic.CheckMapIsDownload", groupMapSelectType, downloadedNum, downloadedMapStr, #modeList)
      if 0 < downloadedNum then
        return true
      else
        if IsPS5Family() then
          Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.MapNotReady)
        else
          local function fGetCaptainDownloadedMapId()
            local captainInfo = Server.TeamServer:GetMemberById(Server.TeamServer:GetCapitalID())
            
            local packIds = captainInfo and captainInfo.PackQuestID
            for k, v in pairs(modeList) do
              local questId = Module.ExpansionPackCoordinator:GetQuestIdByMapId(v.map_id)
              if questId and packIds and table.contains(packIds, questId) then
                return v.map_id
              end
            end
          end
          
          local mapId = Server.TeamServer:IsMember() and fGetCaptainDownloadedMapId() or modeList[1].map_id
          Module.Social:ShowNotDownloadTips(mapId, Module.BattlefieldEntry:GetGroupId())
        end
        return false
      end
    else
      logerror("BattlefieldPrepareLogic.CheckMapIsDownload, modeList not valid!!!")
      return true
    end
  else
    return true
  end
end

-- Original source @BattlefieldPrepareLogic.lua, lines 770-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckIsNeedDownloadAllMap]
BattlefieldPrepareLogic.CheckIsNeedDownloadAllMap = function()
  loginfo("BattlefieldPrepareLogic.CheckIsNeedDownloadAllMap")
  local allMapLimitScore = Server.GameModeServer:GetTDMAllMapLimitScore()
  logerror("BattlefieldPrepareLogic.CheckIsNeedDownloadAllMap hasAttended,rankScore", Server.TournamentServer:GetHasAttended(), Server.TournamentServer:GetRankScore())
  if Server.TournamentServer:GetHasAttended() and allMapLimitScore <= Server.TournamentServer:GetRankScore() then
    local openedMap = Server.GameModeServer:GetOpenedMapInGroup(Module.BattlefieldEntry:GetGroupId()) or {}
    local allMapLimitNum = math.clamp(Server.GameModeServer:GetTDMAllMapLimitNum(), 0, #openedMap)
    local downloadedNum = 0
    for k, v in pairs(openedMap) do
      local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(v.mode and v.mode.map_id)
      if Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName) then
        downloadedNum = downloadedNum + 1
      end
    end
    logerror("BattlefieldPrepareLogic.CheckIsNeedDownloadAllMap downloadedNum,allMapLimitNum", downloadedNum, allMapLimitNum)
    if allMapLimitNum > downloadedNum then
      local rankData = Module.Tournament:GetRankDataByScore(allMapLimitScore)
      local wordParameterTable = Facade.TableManager:GetTable("TournamentWordParameter")
      local parameterRow = wordParameterTable and wordParameterTable.TournamentPlayConditionTips
      local playConditionTips = parameterRow and parameterRow.Value
      local tipsStr = string.format(playConditionTips or Module.BattlefieldEntry.Config.Loc.NeedDownloadAllMapTips, rankData and rankData.Type or "?", allMapLimitNum)
      Module.CommonTips:ShowConfirmWindow(tipsStr, function()
        Module.ExpansionPackCoordinator:ShowExpansionPackDownloadPanel()
      end, nil, nil, Module.BattlefieldEntry.Config.Loc.Download)
      return true
    end
  end
  return false
end

-- Original source @BattlefieldPrepareLogic.lua, lines 798-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic][string:CheckRotateMapAllDownloaded]
BattlefieldPrepareLogic.CheckRotateMapAllDownloaded = function()
  loginfo("BattlefieldPrepareLogic.CheckRotateMapAllDownloaded")
  local isAllDownload = true
  for k, v in pairs(Server.GameModeServer:GetTDMMapInGroup(Module.BattlefieldEntry:GetGroupId()) or {}) do
    local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(v.mode and v.mode.map_id)
    if not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName) then
      isAllDownload = false
      break
    end
  end
  return isAllDownload
end

return BattlefieldPrepareLogic
