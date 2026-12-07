-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFMGlobalConst.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFMGlobalConst = {}

-- Original source @DFMGlobalConst.lua, lines 292-302.
-- First live path: PRIMARY._G[string:VIEWPORT_SIZE].<metatable>[string:__index]
DFMGlobalConst.VIEWPORT_SIZE_index = function(t, k)
  local viewportSize = UE.WidgetLayoutLibrary.GetViewportSize(GetGameInstance())
  local value = viewportSize[k]
  if type(value) == "number" and 0 < value then
    t[k] = value
  else
    value = t.DEFAULT_SIZE[k]
  end
  return value
end

-- Original source @DFMGlobalConst.lua, lines 307-315.
-- First live path: PRIMARY._G[string:DFMGlobalConst][string:GetGlobalConst]
DFMGlobalConst.DFMGlobalConst_GetGlobalConst = function(key, default)
  local globalConstTb = Facade.TableManager:GetTable("GlobalConstTable")
  local constInfo = globalConstTb[key]
  if constInfo then
    return constInfo.Value
  else
    return default
  end
end

-- Original source @DFMGlobalConst.lua, lines 317-330.
-- First live path: PRIMARY._G[string:DFMGlobalConst][string:GetGlobalConstNumber]
DFMGlobalConst.DFMGlobalConst_GetGlobalConstNumber = function(key, default)
  local globalConstTb = Facade.TableManager:GetTable("GlobalConstTable")
  local constInfo = globalConstTb[key]
  if constInfo then
    local constInfoNum = tonumber(constInfo.Value)
    if constInfoNum then
      return constInfoNum
    else
      return default
    end
  else
    return default
  end
end

-- Original source @DFMGlobalConst.lua, lines 336-349.
-- First live path: PRIMARY._G[string:DFMGlobalConst][string:GetDepositConstNumber]
DFMGlobalConst.DFMGlobalConst_GetDepositConstNumber = function(key, default)
  local globalConstTb = Facade.TableManager:GetTable("DepositConstant")
  local constInfo = globalConstTb[key]
  if constInfo then
    local constInfoNum = tonumber(constInfo.Value)
    if constInfoNum then
      return constInfoNum
    else
      return default
    end
  else
    return default
  end
end

-- Original source @DFMGlobalConst.lua, lines 1584-1587.
-- First live path: PRIMARY._G[string:IsPermanentSubStage]
DFMGlobalConst.IsPermanentSubStage = function(subStage)
  local bIsPermanentSubStage = table.contains(PermanentSubStageList, subStage)
  return bIsPermanentSubStage
end

-- Original source @DFMGlobalConst.lua, lines 1589-1591.
-- First live path: PRIMARY._G[string:IsCheckActivityScene]
DFMGlobalConst.IsCheckActivityScene = function(subStage)
  return ActivityHallType[subStage]
end

-- Original source @DFMGlobalConst.lua, lines 1593-1600.
-- First live path: PRIMARY._G[string:IsInActivityHallTime]
DFMGlobalConst.IsInActivityHallTime = function(subStage, sceneName)
  local HallLobbyHelperTool = require("DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool")
  return sceneName
end

-- Original source @DFMGlobalConst.lua, lines 1602-1609.
-- First live path: PRIMARY._G[string:IsValidSubStagetoSceneName]
DFMGlobalConst.IsValidSubStagetoSceneName = function(subStage)
  local mapSceneName = MapStage2SceneName[subStage] or ""
  local bIsValid = mapSceneName ~= ""
  return bIsValid
end

-- Original source @DFMGlobalConst.lua, lines 1616-1637.
-- First live path: PRIMARY._G[string:GetMapStage2SceneSubLevelNames]
DFMGlobalConst.GetMapStage2SceneSubLevelNames = function(subStage)
  local mapSceneName = MapStage2SceneName[subStage] or ""
  local SceneSubLevelNames = {}
  local noExistSceneSubLevelNames = {}
  if subStage == ESubStage.MainFlowLobby or subStage == ESubStage.MPModeSelector then
    local HallLobbyHelperTool = require("DFM.StandaloneLua.BusinessTool.HallLobbyHelperTool")
    local needLoadLevels, noExistSceneSubLevelNames = HallLobbyHelperTool.GetLobbySublevels(HallLobbyHelperTool.GetLobbySceneKey())
    return needLoadLevels, noExistSceneSubLevelNames
  end
  if mapSceneName ~= "" then
    local UHallDisplayCtrlManager = import("HallDisplayCtrlManager")
    local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
    if HallDisplayCtrlManager then
      return HallDisplayCtrlManager:GetMiniWorldSubLevels(mapSceneName, GOpenLevelExistCheck, noExistSceneSubLevelNames)
    end
  end
  return SceneSubLevelNames, noExistSceneSubLevelNames
end

-- Original source @DFMGlobalConst.lua, lines 1639-1653.
-- First live path: PRIMARY._G[string:GetMapSceneName2SceneSubLevelNames]
DFMGlobalConst.GetMapSceneName2SceneSubLevelNames = function(mapSceneName)
  mapSceneName = setdefault(mapSceneName, "")
  local SceneSubLevelNames = {}
  local noExistSceneSubLevelNames = {}
  if mapSceneName ~= "" then
    local UHallDisplayCtrlManager = import("HallDisplayCtrlManager")
    local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
    if HallDisplayCtrlManager then
      SceneSubLevelNames = HallDisplayCtrlManager:GetMiniWorldSubLevels(mapSceneName, GOpenLevelExistCheck, noExistSceneSubLevelNames)
    end
  end
  return SceneSubLevelNames, noExistSceneSubLevelNames
end

return DFMGlobalConst
