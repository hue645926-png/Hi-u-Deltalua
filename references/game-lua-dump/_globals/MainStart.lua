-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @MainStart.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MainStart = {}

-- Original source @MainStart.lua, lines 4-6.
-- First live path: PRIMARY._G[string:LuaStartUp].<upvalue:log>
MainStart.LuaStartUp = function(...)
  print("[Flo123Log - MainStart]  ", ...)
end

-- Original source @MainStart.lua, lines 9-17.
-- First live path: PRIMARY._G[string:MetaDorian_InitMetaDorianDriver]
MainStart.MetaDorian_InitMetaDorianDriver = function()
  print("[MetaDorian] MetaDorian_InitMetaDorianDriver called")
  local ULAI = import("LAI")
  print("==== Start MetaDorianDriver Init @ Lua Start Up Round " .. tostring(ULAI.GetLuaStartRound()) .. " ====")
  local MetaDorianDriver = require("MetaDorian.MetaDorianEntry")
  local UMetaDorianManager = import("MetaDorianManager")
  UMetaDorianManager.ResetAllStubs()
  MetaDorianDriver:Init()
end

-- Original source @MainStart.lua, lines 21-53.
-- First live path: PRIMARY._G[string:LuaStartUp]
MainStart.LuaStartUp__L21_53 = function()
  log("--------------------- Lua hw LuaStartUp Start !! ---------------------")
  require("DFM.DFMMain")
  require("DFM.YxFramework.YxFrameFlow")
  YxFrameFlow.InitYxFramework()
  local ULuaSubsystem = import("LuaSubsystem")
  local IS_ENABLE_LUA_DEBUG_SYMBOL = ULuaSubsystem.GetGInjectLuaDebugSymbolOnStart()
  if IS_ENABLE_LUA_DEBUG_SYMBOL then
    local LuaSymbolTool = require("DFM.YxFramework.Plugin.Performance.LuaSymbolTool")
    if LuaSymbolTool then
      LuaSymbolTool.AddSymbolsGlobal()
      log("--------------------- Lua VM LuaStartUp Start ---------------------,  enable lua debug symbol:", LuaSymbolTool.IsLuaSymbolOn())
    end
  end
  slua.setTickFunction(LuaTick)
  CycleCounterLib.Create("[LuaTick] Main")
  pcall(MetaDorian_InitMetaDorianDriver)
  Facade.ProtoManager:InitProto(true)
  require("DFM.YxFramework.Plugin.LuaTrace")
  InitLuaTrace()
  log("--------------------- Lua VM LuaStartUp End !! ---------------------")
end

-- Original source @MainStart.lua, lines 58-69.
-- First live path: PRIMARY._G[string:LuaShutDown]
MainStart.LuaShutDown = function()
  log("--------------------- lua VM LuaShutDown Start !! ---------------------")
  bLuaShutingDown = true
  ShutDownBusiness()
  Facade.ProtoManager:InitProto(false)
  local UMetaDorianManager = import("MetaDorianManager")
  UMetaDorianManager.ResetAllStubs()
  YxFrameFlow.DestroyYxFramework()
  log("--------------------- lua VM LuaShutDown End !! ---------------------")
end

-- Original source @MainStart.lua, lines 75-79.
-- First live path: PRIMARY._G[string:LuaTick]
MainStart.LuaTick = function(delta)
  TickLuaTrace()
  YxFrameFlow.TickYxFramework(delta)
end

-- Original source @MainStart.lua, lines 81-83.
-- First live path: PRIMARY._G[string:GetGameInstance]
MainStart.GetGameInstance = function()
  return __GameInstance
end

return MainStart
