-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool
-- Debug sources: @HallLobbyHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallLobbyHelperTool = {}

-- Original source @HallLobbyHelperTool.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:GetHallActivityOpenDataRow]
HallLobbyHelperTool.GetHallActivityOpenDataRow = function(id)
  local HallLobbyActivityOpenTimeDataTable = Facade.TableManager:GetTable("HallLobbyActivityOpenTimeData")
  if HallLobbyActivityOpenTimeDataTable then
    local data = HallLobbyActivityOpenTimeDataTable[tostring(id)]
    if data then
      return data
    end
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 21-31.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:CheckPlatform]
HallLobbyHelperTool.CheckPlatform = function(type)
  if type == 0 then
    return true
  end
  if type == 1 and IsHD() then
    return true
  end
  if type == 2 and not IsHD() then
    return true
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 33-43.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:CheckTime]
HallLobbyHelperTool.CheckTime = function(data)
  local time = Facade.ClockManager:GetServerTimestamp()
  if time == 0 then
    time = Facade.ClockManager:GetLocalTimestamp()
  end
  local startTime = TimeUtil.GetTimeStame(data.StartTime)
  local endTime = TimeUtil.GetTimeStame(data.EndTime)
  if time >= startTime and time <= endTime then
    return data
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 45-69.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:IsActivityTime]
HallLobbyHelperTool.IsActivityTime = function(SubStage)
  local HallLobbyActivityOpenTimeDataTable = Facade.TableManager:GetTable("HallLobbyActivityOpenTimeData")
  if HallLobbyActivityOpenTimeDataTable then
    local dataTable = HallLobbyActivityOpenTimeDataTable[SubStage]
    if dataTable then
      for k, data in pairs(dataTable.ActivityTime) do
        if data and HallLobbyHelperTool.CheckPlatform(data.PlatFormType) then
          loginfo(" HallLobbyHelperTool:  IsActivityTime  StartTime  " .. data.StartTime .. "  EndTime   " .. data.EndTime, "   CurTime   " .. Facade.ClockManager:GetServerTimestamp())
          if data.StartTime and data.EndTime then
            local activityTime = HallLobbyHelperTool.CheckTime(data)
            if activityTime then
              return activityTime
            end
          end
        end
      end
    else
      logerror(" HallLobbyHelperTool:  HallLobbyActivityOpenTimeDataTable  dataTable is nil " .. SubStage)
    end
  else
    logerror(" HallLobbyHelperTool:  HallLobbyActivityOpenTimeDataTable is nil ")
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 71-100.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:GetLobbySceneKey]
HallLobbyHelperTool.GetLobbySceneKey = function()
  local matchMode = Server.GameModeServer:GetMatchMode()
  if Server.GameModeServer:CheckMatchModeIsSOLChallenge(matchMode) then
    return LobbySceneKey.Arena
  end
  local isBoss, bossType = Server.GameModeServer:CheckMatchModeIsBossMode(matchMode)
  if isBoss then
    if bossType == MatchRebornBossType.RebornBossTypeSaeed then
      return LobbySceneKey.Saeed
    end
  else
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    if HallLobbyHelperTool.IsActivityTime(ESubStage.MainFlowLobby) then
      if armedForceMode == EArmedForceMode.SOL then
        return LobbySceneKey.Activity_Sol
      end
      if armedForceMode == EArmedForceMode.MP then
        return LobbySceneKey.Activity_Mp
      end
    else
      if armedForceMode == EArmedForceMode.SOL then
        return LobbySceneKey.Sol
      end
      if armedForceMode == EArmedForceMode.MP then
        return LobbySceneKey.Mp
      end
    end
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 102-126.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:GetLobbySceneKeyByGameFlow]
HallLobbyHelperTool.GetLobbySceneKeyByGameFlow = function(GameFlow)
  local matchMode = Server.GameModeServer:GetMatchMode()
  local isBoss, bossType = Server.GameModeServer:CheckMatchModeIsBossMode(matchMode)
  if isBoss then
    if bossType == MatchRebornBossType.RebornBossTypeSaeed then
      return LobbySceneKey.Saeed
    end
  elseif HallLobbyHelperTool.IsActivityTime(ESubStage.MainFlowLobby) then
    if Facade.GameFlowManager:CheckMainFlowSOL(GameFlow) then
      return LobbySceneKey.Activity_Sol
    end
    if GameFlow == EGameFlowStageType.Lobby then
      return LobbySceneKey.Activity_Mp
    end
  else
    if Facade.GameFlowManager:CheckMainFlowSOL(GameFlow) then
      return LobbySceneKey.Sol
    end
    if GameFlow == EGameFlowStageType.Lobby then
      return LobbySceneKey.Mp
    end
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 128-136.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:GetLobbySceneDisplayByGameFlow]
HallLobbyHelperTool.GetLobbySceneDisplayByGameFlow = function(GameFlow)
  local sceneKey = HallLobbyHelperTool.GetLobbySceneKeyByGameFlow(GameFlow)
  if sceneKey then
    local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
    if HallDisplayCtrlManager then
      return HallDisplayCtrlManager:GetLobbyDisplayType(sceneKey)
    end
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 138-146.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:GetLobbySceneDisplay]
HallLobbyHelperTool.GetLobbySceneDisplay = function()
  local sceneKey = HallLobbyHelperTool.GetLobbySceneKey()
  if sceneKey then
    local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
    if HallDisplayCtrlManager then
      return HallDisplayCtrlManager:GetLobbyDisplayType(sceneKey)
    end
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:GetLobbyCtrlByGameFlow]
HallLobbyHelperTool.GetLobbyCtrlByGameFlow = function(GameFlow)
  local cppStr = HallLobbyHelperTool.GetLobbySceneDisplayByGameFlow(GameFlow)
  if cppStr then
    local ctrl = Facade.HallSceneManager:GetSceneCtrlByStr(cppStr)
    return ctrl
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:GetLobbyCtrl]
HallLobbyHelperTool.GetLobbyCtrl = function()
  local cppStr = HallLobbyHelperTool.GetLobbySceneDisplay()
  if cppStr then
    local ctrl = Facade.HallSceneManager:GetSceneCtrlByStr(cppStr)
    return ctrl
  end
end

-- Original source @HallLobbyHelperTool.lua, lines 164-176.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:GetLobbySublevels]
HallLobbyHelperTool.GetLobbySublevels = function(mapSceneName)
  mapSceneName = setdefault(mapSceneName, "default")
  local SceneSubLevelNames = {}
  local noExistSceneSubLevelNames = {}
  if mapSceneName ~= "" then
    local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
    if HallDisplayCtrlManager then
      SceneSubLevelNames = HallDisplayCtrlManager:GetLobbyMiniWorldSubLevels(mapSceneName, GOpenLevelExistCheck, noExistSceneSubLevelNames)
    end
  end
  return SceneSubLevelNames, noExistSceneSubLevelNames
end

-- Original source @HallLobbyHelperTool.lua, lines 178-182.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:SetCurrentLobbyLevelVisible]
HallLobbyHelperTool.SetCurrentLobbyLevelVisible = function(bShouldVisible)
  local sceneKey = HallLobbyHelperTool.GetLobbySceneKey()
  local needLoadLevels, noExistSceneSubLevelNames = HallLobbyHelperTool.GetLobbySublevels(sceneKey)
  Facade.LevelLoadManager:SetLevelVisible(needLoadLevels, bShouldVisible)
end

-- Original source @HallLobbyHelperTool.lua, lines 184-193.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:LoadLobbyScene]
HallLobbyHelperTool.LoadLobbyScene = function(callBack)
  local function fAllLevelFinishCallback(allOpeateLevelInfoList, allOperateLevelReason)
    if callBack then
      callBack(allOpeateLevelInfoList, allOperateLevelReason)
    end
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.MainFlowLobby, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @HallLobbyHelperTool.lua, lines 195-228.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:UnloadLobbyScene]
HallLobbyHelperTool.UnloadLobbyScene = function(callBack)
  local sceneKey = HallLobbyHelperTool.GetLobbySceneKey()
  local levels = {}
  for k, v in pairs(LobbySceneKey) do
    if v ~= sceneKey then
      local needLoadLevels, noExistSceneSubLevelNames = HallLobbyHelperTool.GetLobbySublevels(v)
      for _, needLoadLevel in ipairs(needLoadLevels) do
        if Facade.LevelLoadManager:CheckIsStreamLevelLoadedByName(needLoadLevel) then
          levels[needLoadLevel] = true
        end
      end
    end
    local needLoadLevels, noExistSceneSubLevelNames = HallLobbyHelperTool.GetLobbySublevels(sceneKey)
    for _, needLoadLevel in ipairs(needLoadLevels) do
      if levels[needLoadLevel] then
        levels[needLoadLevel] = nil
      end
    end
  end
  if IsHD() then
    local needLoadLevels, noExistSceneSubLevelNames = HallLobbyHelperTool.GetLobbySublevels(LobbySceneKey.Saeed)
    for _, needLoadLevel in ipairs(needLoadLevels) do
      if levels[needLoadLevel] then
        levels[needLoadLevel] = nil
      end
    end
  end

  local function fAllLevelFinishCallback()
    if callBack then
      callBack()
    end
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevels(table.keys(levels), {}, false, nil, fAllLevelFinishCallback)
end

-- Original source @HallLobbyHelperTool.lua, lines 230-247.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool][string:UnloadAllLobbyScene]
HallLobbyHelperTool.UnloadAllLobbyScene = function(callBack)
  local sceneKey = HallLobbyHelperTool.GetLobbySceneKey()
  local levels = {}
  for k, v in pairs(LobbySceneKey) do
    local needLoadLevels, noExistSceneSubLevelNames = HallLobbyHelperTool.GetLobbySublevels(v)
    for _, needLoadLevel in ipairs(needLoadLevels) do
      if Facade.LevelLoadManager:CheckIsStreamLevelLoadedByName(needLoadLevel) then
        levels[needLoadLevel] = true
      end
    end
  end

  local function fAllLevelFinishCallback()
    if callBack then
      callBack()
    end
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevels(table.keys(levels), {}, false, nil, fAllLevelFinishCallback)
end

return HallLobbyHelperTool
