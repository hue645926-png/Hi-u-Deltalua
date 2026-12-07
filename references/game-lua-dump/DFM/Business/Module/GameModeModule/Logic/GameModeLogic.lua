-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GameModeModule.Logic.GameModeLogic
-- Debug sources: @GameModeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameModeLogic = {}

-- Original source @GameModeLogic.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetDefaultMatchIdByMainSubMode].<upvalue:log>
GameModeLogic.GetDefaultMatchIdByMainSubMode = function(...)
  print("", "[GameModeLogic]", ...)
end

-- Original source @GameModeLogic.lua, lines 29-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:DoSomeThingProcess]
GameModeLogic.DoSomeThingProcess = function(...)
end

-- Original source @GameModeLogic.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:OnMainPanelCreateFinished]
GameModeLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.GameMode.Field:SetMainPanel(uiIns)
end

-- Original source @GameModeLogic.lua, lines 55-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:CloseMainPanelProcess]
GameModeLogic.CloseMainPanelProcess = function()
end

-- Original source @GameModeLogic.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetMainModeInfoFromMatchId]
GameModeLogic.GetMainModeInfoFromMatchId = function(matchId)
  local mainModeId = tonumber(string.sub(matchId, 1, 1))
  return this.GetMainModeInfo(mainModeId)
end

-- Original source @GameModeLogic.lua, lines 68-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetSubModeInfoFromMatchId]
GameModeLogic.GetSubModeInfoFromMatchId = function(matchId)
  local mainModeId = tonumber(string.sub(matchId, 1, 1))
  local subModeId = tonumber(string.sub(matchId, 2, 3))
  return this.GetSubModeInfo(mainModeId, subModeId)
end

-- Original source @GameModeLogic.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetMainModeInfo]
GameModeLogic.GetMainModeInfo = function(mainMode)
  local gameModeInfos = Server.GameModeServer:GetGameModeInfos()
  return gameModeInfos[mainMode]
end

-- Original source @GameModeLogic.lua, lines 79-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:_ModesElemToEnum]
GameModeLogic.ModesElemToEnum = function(mainModeId, subModeId)
  local mainMode = Server.GameModeServer:MainModeElemToEnum(mainModeId)
  if subModeId then
    local subMode = Server.GameModeServer:SubModeElemToEnum(mainModeId, subModeId)
    return mainMode, subMode
  else
    return mainMode
  end
end

-- Original source @GameModeLogic.lua, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetSubModeInfo]
GameModeLogic.GetSubModeInfo = function(mainModeId, subModeId)
  local gameModeInfos = Server.GameModeServer:GetGameModeInfos()
  local mainMode, subMode = this._ModesElemToEnum(mainModeId, subModeId)
  log("GameModeLogic.GetSubModeInfo", mainMode, subMode)
  return gameModeInfos[mainMode].SubModes[subMode]
end

-- Original source @GameModeLogic.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetMapInfoFromMatchId]
GameModeLogic.GetMapInfoFromMatchId = function(matchId)
  local mapId = tonumber(string.sub(matchId, 6, 8))
  return this.GetMapInfo(mapId)
end

-- Original source @GameModeLogic.lua, lines 101-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetMapInfo]
GameModeLogic.GetMapInfo = function(mapId)
  return Server.GameModeServer:GetMapInfo(mapId)
end

-- Original source @GameModeLogic.lua, lines 106-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetMainModeList]
GameModeLogic.GetMainModeList = function()
  local gameModeTree = Server.GameModeServer:GetRoomMatchIdAvailableTree()
  local tmpTable = table.keys(gameModeTree)
  table.sort(tmpTable)
  return tmpTable
end

-- Original source @GameModeLogic.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:_GetSubModeList]
GameModeLogic.GetSubModeList = function(mainMode)
  local gameModeTree = Server.GameModeServer:GetRoomMatchIdAvailableTree()
  local tmpTable = table.keys(gameModeTree[mainMode])
  table.sort(tmpTable)
  return tmpTable
end

-- Original source @GameModeLogic.lua, lines 119-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetSubModeList]
GameModeLogic.GetSubModeList__L119_127 = function(mainModeId)
  local mainMode = this._ModesElemToEnum(mainModeId)
  return this._GetSubModeList(mainMode)
end

-- Original source @GameModeLogic.lua, lines 129-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:_GetMapIdList]
GameModeLogic.GetMapIdList = function(mainMode, subMode)
  local gameModeTree = Server.GameModeServer:GetRoomMatchIdAvailableTree()
  local tmpTable = table.keys(gameModeTree[mainMode][subMode])
  table.sort(tmpTable)
  return tmpTable
end

-- Original source @GameModeLogic.lua, lines 136-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetMapIdList]
GameModeLogic.GetMapIdList__L136_143 = function(mainModeId, subModeId)
  local gameModeTree = Server.GameModeServer:GetRoomMatchIdAvailableTree()
  local tmpTable = table.keys(gameModeTree[mainModeId][subModeId])
  table.sort(tmpTable)
  return tmpTable
end

-- Original source @GameModeLogic.lua, lines 145-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetMatchIdList]
GameModeLogic.GetMatchIdList = function(mainModeId, subModeId, mapId)
  local gameModeTree = Server.GameModeServer:GetRoomMatchIdAvailableTree()
  local tmpTable = gameModeTree[mainModeId][subModeId][mapId]
  table.sort(tmpTable)
  return tmpTable
end

-- Original source @GameModeLogic.lua, lines 161-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetDefaultMatchId]
GameModeLogic.GetDefaultMatchId = function(mainModeId, subModeId, mapId)
  mainModeId = setdefault(mainModeId, 1)
  subModeId = setdefault(subModeId, 1)
  mapId = setdefault(mapId, 22)
  local tmpTable = this.GetMatchIdList(mainModeId, subModeId, mapId)
  local defaultMatchId = tmpTable[#tmpTable]
  return defaultMatchId
end

-- Original source @GameModeLogic.lua, lines 170-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetDefaultMatchIdByMainSubMode]
GameModeLogic.GetDefaultMatchIdByMainSubMode__L170_176 = function(mainModeId, subModeId)
  local mapIdList = this.GetMapIdList(mainModeId, subModeId)
  local defaultMapId = mapIdList[1]
  local defaultMatchIdList = this.GetMatchIdList(mainModeId, subModeId, defaultMapId)
  log("GetDefaultMatchIdByMainSubMode", defaultMatchIdList[1], mainModeId, subModeId, defaultMapId)
  return defaultMatchIdList[1]
end

-- Original source @GameModeLogic.lua, lines 178-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetModeNameByMatchModeId]
GameModeLogic.GetModeNameByMatchModeId = function(matchModeId)
  local matchDataConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
  if not Module.GameMode.Field:GetModeNameList() then
    local sol01 = Module.Social.Config.Loc.TeamInviteMode_SOL01
    local sol02 = Module.Social.Config.Loc.TeamInviteMode_SOL02
    local mp = Module.Social.Config.Loc.TeamInviteMode_MP
    local modeNameList = {}
    modeNameList[sol01] = {}
    modeNameList[sol02] = {}
    modeNameList[mp] = {}
    for k, v in pairs(matchDataConfig) do
      if v.GameMode == 1 then
        if v.RaidID == 0 then
          if not table.contains(modeNameList[sol01], v.MapID) then
            table.insert(modeNameList[sol01], v.MapID)
          end
        elseif not table.contains(modeNameList[sol02], v.MapID) then
          table.insert(modeNameList[sol02], v.MapID)
        end
      elseif v.GameMode == 2 and not table.contains(modeNameList[mp], v.MapID) then
        table.insert(modeNameList[mp], v.MapID)
      end
    end
    Module.GameMode.Field:SetModeNameList(modeNameList)
  end
  local modeNameList = Module.GameMode.Field:GetModeNameList()
  local matchModeCfg = matchDataConfig[matchModeId] or {}
  for k, v in pairs(modeNameList) do
    if table.contains(v, matchModeCfg.MapID) then
      return k
    end
  end
  return ""
end

-- Original source @GameModeLogic.lua, lines 219-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:JumpMapWithRedirectParam]
GameModeLogic.JumpMapWithRedirectParam = function(redirectParam1, redirectParam2, redirectParam3, redirectParam4)
  local param = {
    jumpMode = 1,
    jumpParam = {
      redirectParam1,
      redirectParam2,
      redirectParam3,
      redirectParam4
    }
  }
  if redirectParam1 == GameModeConfig.EJumpParamGameflow.SOL then
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      Module.GameMode:JumpToSubMode(param)
    else
      Module.GameMode:JumpToSOL(param)
    end
  elseif redirectParam1 == GameModeConfig.EJumpParamGameflow.MP then
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
      Module.GameMode:JumpToSubMode(param)
    else
      Module.GameMode:JumpToMP(param)
    end
  elseif redirectParam1 == GameModeConfig.EJumpParamGameflow.KeepCurrent then
    local currentFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    local currentMode = Facade.GameFlowManager:CheckMainFlowSOL(currentFlow) and 1 or currentFlow == EGameFlowStageType.Lobby and 2 or -1
    param.jumpParam[1] = currentMode
    Module.GameMode:JumpToSubMode(param)
  else
    Module.CommonTips:ShowSimpleTip(Module.Activity.Config.Loc.Notjump1)
  end
end

-- Original source @GameModeLogic.lua, lines 243-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:JumpMap]
GameModeLogic.JumpMap = function(taskId)
  logwarning("GameModeLogic:JumpMap", "taskId", tostring(taskId))
  taskId = setdefault(taskId, 11100000202)
  local taskTable = Facade.TableManager:GetTable("ActivityTask")
  local taskInfo = taskTable[taskId]
  local jumpMode = taskInfo.RedirectWay
  if jumpMode == GameModeConfig.EJumpMode.NotJump then
    Module.CommonTips:ShowSimpleTip(Module.Activity.Config.Loc.Notjump)
  elseif jumpMode == GameModeConfig.EJumpMode.ByRedirectParam then
    local redirectParam1 = taskInfo.ManualRedirectPara1
    local redirectParam2 = taskInfo.ManualRedirectPara2
    local redirectParam3 = taskInfo.ManualRedirectPara3
    local redirectParam4 = taskInfo.ManualRedirectPara4
    local param = {
      jumpMode = jumpMode,
      jumpParam = {
        redirectParam1,
        redirectParam2,
        redirectParam3,
        redirectParam4
      }
    }
    if redirectParam1 == GameModeConfig.EJumpParamGameflow.SOL then
      if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
        Module.GameMode:JumpToSubMode(param)
      else
        Module.GameMode:JumpToSOL(param)
      end
    elseif redirectParam1 == GameModeConfig.EJumpParamGameflow.MP then
      if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
        Module.GameMode:JumpToSubMode(param)
      else
        Module.GameMode:JumpToMP(param)
      end
    elseif redirectParam1 == GameModeConfig.EJumpParamGameflow.KeepCurrent then
      local currentFlow = Facade.GameFlowManager:GetCurrentGameFlow()
      local currentMode = Facade.GameFlowManager:CheckMainFlowSOL(currentFlow) and 1 or currentFlow == EGameFlowStageType.Lobby and 2 or -1
      param.jumpParam[1] = currentMode
      Module.GameMode:JumpToSubMode(param)
    end
  elseif jumpMode == GameModeConfig.EJumpMode.ByGameMode then
    local gameMode = taskInfo.game_mode
    local gameRule = taskInfo.game_rule
    local subMode = taskInfo.sub_mode
    local teamMode = taskInfo.team_mode
    local raidId = taskInfo.raid_id
    local mapId = taskInfo.map_id
    local param = {
      jumpMode = jumpMode,
      jumpParam = {
        gameMode,
        gameRule,
        subMode,
        teamMode,
        raidId,
        mapId
      }
    }
    if mapId ~= 0 and tostring(mapId) ~= "" then
      local isMapOpen = GameModeLogic.CheckIsMapOpened(gameMode, mapId)
      if not isMapOpen then
        Module.CommonTips:ShowSimpleTip(Module.GameMode.Config.Loc.NotOpen)
        return
      end
    end
    local EJumpGameMode = {SOL = 1, MP = 2}
    if gameMode == EJumpGameMode.SOL then
      if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
        Module.GameMode:JumpToSubMode(param)
      else
        Module.GameMode:JumpToSOL(param)
      end
    elseif gameMode == EJumpGameMode.MP then
      if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
        Module.GameMode:JumpToSubMode(param)
      else
        Module.GameMode:JumpToMP(param)
      end
    end
  end
end

-- Original source @GameModeLogic.lua, lines 316-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:JumpToMP]
GameModeLogic.JumpToMP = function(param)
  loginfo("GameModeLogic.JumpToMP")
  param = param or {}
  local desc = Module.Activity.Config.Loc.TipSolToMp

  local function fConfirmCallback()
    Module.BattlefieldEntry.JumpParam = param
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      local function fExitTeamCallback()
        Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
        
        Server.GameModeServer:SetMatchModes({})
        Facade.UIManager:CloseAllPopUI()
        Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.SwitchToMPMode)
        Module.Team:EnterBattlefield()
        if Module.BattlefieldEntry:GetEnableNewHallModule() then
          Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MPApply)
        elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
          Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
        else
          Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
        end
      end
      
      if Server.TeamServer:IsInTeam() then
        Server.TeamServer:ExitTeam(fExitTeamCallback)
      else
        fExitTeamCallback()
      end
    else
      Facade.UIManager:CloseAllPopUI()
      Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.SwitchToMPMode)
      Module.IrisSafeHouse:EnterBattlefield()
    end
  end

  Module.CommonTips:ShowConfirmWindow(desc, fConfirmCallback)
end

-- Original source @GameModeLogic.lua, lines 353-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:JumpToSOL]
GameModeLogic.JumpToSOL = function(param)
  loginfo("GameModeLogic.JumpToSOL")
  param = param or {}
  local desc = Module.Activity.Config.Loc.TipMpToSol

  local function fConfirmCallback()
    Module.IrisSafeHouse.JumpParam = param
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
      local function fExitTeamCallback()
        Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
        
        Server.GameModeServer:SetMatchModes({})
        Facade.UIManager:CloseAllPopUI()
        Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.SwitchToSOLMode)
        Module.Team:EnterSafeHouse()
        if Server.ArmedForceServer:CheckIsRentalStatus() then
          Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
        elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
          Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
        else
          Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
        end
      end
      
      if Server.TeamServer:IsInTeam() then
        Server.TeamServer:ExitTeam(fExitTeamCallback)
      else
        fExitTeamCallback()
      end
    else
      Facade.UIManager:CloseAllPopUI()
      Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.SwitchToSOLMode)
      Module.IrisSafeHouse:EnterSafeHouseFlow()
    end
  end

  Module.CommonTips:ShowConfirmWindow(desc, fConfirmCallback)
end

-- Original source @GameModeLogic.lua, lines 390-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:JumpToSubMode]
GameModeLogic.JumpToSubMode = function(param)
  param = param or {}
  local jumpMode = param.jumpMode
  local jumpParam = param.jumpParam
  if jumpMode == GameModeConfig.EJumpMode.ByGameMode then
    local mapId = jumpParam[6]
    mapId = tostring(mapId)
    mapId = string.match(mapId, "%d+")
    mapId = tonumber(mapId)
    local teamMode = jumpParam[4]
    if mapId == 0 then
      Module.Activity:CloseMainPanel()
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
      LogAnalysisTool.DoSendActivityClientReportLog(4, nil, nil, 2)
    elseif Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      Module.SandBoxMap:Jump(mapId)
      LogAnalysisTool.DoSendActivityClientReportLog(4, nil, nil, 2)
    elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
      Module.BattlefieldEntry:OpenModeSelector({mapId})
      LogAnalysisTool.DoSendActivityClientReportLog(4, nil, nil, 2)
    end
    if teamMode and 1 < teamMode then
      Module.CommonTips:ShowSimpleTip(Module.Activity.Config.Loc.TeamsToComplete)
    end
  elseif jumpMode == GameModeConfig.EJumpMode.ByRedirectParam then
    local RedirectParam1 = jumpParam[1]
    local RedirectParam2 = jumpParam[2]
    local RedirectParam3 = jumpParam[3]
    local RedirectParam4 = jumpParam[4]
    if RedirectParam2 == GameModeConfig.EJumpParamSubMode.Hall then
      Module.Activity:CloseMainPanel()
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
      LogAnalysisTool.DoSendActivityClientReportLog(4, nil, nil, 2)
    elseif RedirectParam2 == GameModeConfig.EJumpParamSubMode.Map then
      if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
        Module.SandBoxMap:Jump()
        LogAnalysisTool.DoSendActivityClientReportLog(4, nil, nil, 2)
      elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
        Module.BattlefieldEntry:OpenModeSelector()
        LogAnalysisTool.DoSendActivityClientReportLog(4, nil, nil, 2)
      end
    elseif RedirectParam2 == GameModeConfig.EJumpParamSubMode.Store then
      Module.Store:ShowMainPanel()
      LogAnalysisTool.DoSendActivityClientReportLog(4, nil, nil, 2)
    elseif RedirectParam2 == GameModeConfig.EJumpParamSubMode.Activity then
      if RedirectParam4 == 0 then
        RedirectParam3 = RedirectParam3 == 0 and 1 or RedirectParam3
        Module.Activity:ShowActivityPanel(RedirectParam3, nil)
      else
        local groupID, activityID = Server.ActivityServer:GetActivityTabByActivityID(RedirectParam4, true)
        Module.Activity:ShowActivityPanel(groupID, activityID, true)
      end
    elseif RedirectParam2 == GameModeConfig.EJumpParamSubMode.Mandel then
      RedirectParam3 = RedirectParam3 == 0 and 16110000003 or RedirectParam3
      local item = ItemBase:New(RedirectParam3)
      Module.Store:ShowBlindBoxDetailPage(item)
      LogAnalysisTool.DoSendActivityClientReportLog(4, nil, nil, 2)
    end
  end
end

-- Original source @GameModeLogic.lua, lines 457-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:CheckIsMapOpened]
GameModeLogic.CheckIsMapOpened = function(gameModeId, mapIds)
  local mapIdList = {}
  mapIds = tostring(mapIds)
  for _mapId in string.gmatch(mapIds, "%d+") do
    table.insert(mapIdList, tonumber(_mapId))
  end
  if gameModeId == 1 then
    for k, v in pairs(mapIdList) do
      local matchIdList = Server.GameModeServer:MapIDtoMatchIDs(v)
      for k, v in pairs(matchIdList) do
        local singleEntranceInfo = Server.GameModeServer:GetEntranceSingleInfoByMatchModeId(v)
        if singleEntranceInfo and singleEntranceInfo.lock_reason ~= MapBoardLockReason.MapOpen then
          return false
        end
      end
    end
    return true
  elseif gameModeId == 2 then
    for k, v in pairs(mapIdList) do
      local matchIdList = Server.GameModeServer:MapIDtoMatchIDs(v)
      for k, v in pairs(matchIdList) do
        local _mapInfo = Server.GameModeServer:GetTDMMapInfo(v)
        local isRealOpen = true
        if not isRealOpen then
          return false
        end
      end
    end
    return true
  else
    return false
  end
end

-- Original source @GameModeLogic.lua, lines 492-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetTDMModeNameByGroupId]
GameModeLogic.GetTDMModeNameByGroupId = function(groupId)
  loginfo("GameModeLogic.GetTDMMapNameByGroup", groupId)
  local groupData = Module.BattlefieldEntry:GetModeDataByGroupId(groupId)
  return groupData and groupData.ModeName or "?"
end

-- Original source @GameModeLogic.lua, lines 499-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameModeModule.Logic.GameModeLogic][string:GetSwitchModePriorityList]
GameModeLogic.GetSwitchModePriorityList = function(bForceUpdate)
  local ESwitchMode = Module.GameMode.Config.ESwitchMode
  local priorityList = GameModeLogic.priorityList
  if next(priorityList) and not bForceUpdate then
    return priorityList
  end
  GameModeLogic.priorityList = {}
  local priorityScopeStr = ""
  if IsBuildRegionCN() then
    priorityScopeStr = "CNPriority"
  elseif IsBuildRegionGlobal() then
    priorityScopeStr = "WWPriority"
  elseif IsBuildRegionGA() then
    priorityScopeStr = "GAPriority"
  end
  local rowSOL = SystemEntryPriorityConfig.GameModeSOL
  local prioritySOL = rowSOL and rowSOL[priorityScopeStr] or 0
  table.insert(priorityList, {
    priority = prioritySOL,
    eSwitchMode = ESwitchMode.SOL
  })
  local rowMP = SystemEntryPriorityConfig.GameModeMP
  local priorityMP = rowMP and rowMP[priorityScopeStr] or 0
  table.insert(priorityList, {
    priority = priorityMP,
    eSwitchMode = ESwitchMode.MP
  })
  local rowBHD = SystemEntryPriorityConfig.GameModeBHD
  local priorityBHD = rowBHD and rowBHD[priorityScopeStr] or 0
  table.insert(priorityList, {
    priority = priorityBHD,
    eSwitchMode = ESwitchMode.BHD
  })
  table.sort(priorityList, function(a, b)
    return a.priority < b.priority
  end)
  return priorityList
end

return GameModeLogic
