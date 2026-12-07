-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandPlugin
-- Debug sources: @GameFlowConsoleCommandPlugin.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowConsoleCommandPlugin = {}

-- Original source @GameFlowConsoleCommandPlugin.lua, lines 18-62.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandPlugin][string:Initialize]
GameFlowConsoleCommandPlugin.Initialize = function()
  if _bInitialized then
    logwarning("[GameFlowConsoleCommandPlugin] 插件已初始化，跳过重复初始化")
    return
  end
  local UGameVersionUtils = import("GameVersionUtils")
  if UGameVersionUtils and UGameVersionUtils.IsShipping() then
    loginfo("[GameFlowConsoleCommandPlugin] Release包不启用此功能")
    return
  end
  if PLATFORM_IOS or PLATFORM_ANDROID then
    local UKismetSystemLibrary = import("KismetSystemLibrary")
    local EGameBuildConfiguration = import("EGameBuildConfiguration")
    if UGameVersionUtils and UGameVersionUtils.GetGameBuildConfiguration() == EGameBuildConfiguration.Test then
      loginfo("[GameFlowConsoleCommandPlugin] Test包执行启动命令: gc.AllowParallelGC 0")
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "gc.AllowParallelGC 0", nil)
    end
  end
  local ULuaExtension = import("LuaExtension")
  local jsonPath = FPaths.ProjectSavedDir() .. "GameFlowConsoleCommands.json"
  local bValid, _ = ULuaExtension.Ext_LoadFileToString("", jsonPath)
  if not bValid then
    loginfo("[GameFlowConsoleCommandPlugin] 配置文件不存在，不启用插件: " .. jsonPath)
    return
  end
  loginfo("[GameFlowConsoleCommandPlugin] 配置文件存在，初始化插件")
  local GameFlowConsoleCommandExecutor = require("DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandExecutor")
  _pluginInstance = GameFlowConsoleCommandExecutor:NewIns()
  _bInitialized = true
  loginfo("[GameFlowConsoleCommandPlugin] 插件初始化完成")
end

-- Original source @GameFlowConsoleCommandPlugin.lua, lines 65-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandPlugin][string:Shutdown]
GameFlowConsoleCommandPlugin.Shutdown = function()
  if not _bInitialized then
    return
  end
  loginfo("[GameFlowConsoleCommandPlugin] 销毁插件")
  if _pluginInstance then
    releaseobject(_pluginInstance)
    _pluginInstance = nil
  end
  _bInitialized = false
  loginfo("[GameFlowConsoleCommandPlugin] 插件已销毁")
end

-- Original source @GameFlowConsoleCommandPlugin.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandPlugin][string:GetInstance]
GameFlowConsoleCommandPlugin.GetInstance = function()
  return _pluginInstance
end

-- Original source @GameFlowConsoleCommandPlugin.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandPlugin][string:IsInitialized]
GameFlowConsoleCommandPlugin.IsInitialized = function()
  return _bInitialized
end

-- Original source @GameFlowConsoleCommandPlugin.lua, lines 93-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandPlugin][string:Enable]
GameFlowConsoleCommandPlugin.Enable = function()
  if not _bInitialized then
    GameFlowConsoleCommandPlugin.Initialize()
  end
  if _pluginInstance then
    local GameFlowConsoleCommandExecutor = require("DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandExecutor")
    GameFlowConsoleCommandExecutor.Enable()
    loginfo("[GameFlowConsoleCommandPlugin] 插件已启用")
  end
end

-- Original source @GameFlowConsoleCommandPlugin.lua, lines 106-112.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandPlugin][string:Disable]
GameFlowConsoleCommandPlugin.Disable = function()
  if _pluginInstance then
    local GameFlowConsoleCommandExecutor = require("DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandExecutor")
    GameFlowConsoleCommandExecutor.Disable()
    loginfo("[GameFlowConsoleCommandPlugin] 插件已禁用")
  end
end

-- Original source @GameFlowConsoleCommandPlugin.lua, lines 115-120.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandPlugin][string:ReloadConfig]
GameFlowConsoleCommandPlugin.ReloadConfig = function()
  if _bInitialized then
    local GameFlowConsoleCommandConfig = require("DFM.YxFramework.Plugin.GameFlowConsoleCommand.GameFlowConsoleCommandConfig")
    GameFlowConsoleCommandConfig.Reload()
  end
end

return GameFlowConsoleCommandPlugin
