-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Core.FrameHelper.DriverHelper
-- Debug sources: @DriverHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DriverHelper = {}

-- Original source @DriverHelper.lua, lines 15-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:PreInit]
DriverHelper.PreInit = function()
  DriverHelper._StartLuaPanda()
  DriverHelper._CheckLuaVersion()
  DriverHelper._ReplaceLuaFunc()
  DriverHelper._InitErrorTipsTool()
end

-- Original source @DriverHelper.lua, lines 23-37.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:PostInit]
DriverHelper.PostInit = function()
  DriverHelper._PostInitErrorTipsTool()
  DriverHelper._LoadDebugLib()
  DriverHelper._InitHotUpdate()
  DriverHelper._InitGcStep()
  DriverHelper._InitDebugEnvTool()
  DriverHelper._InitSnapshotTool()
  DriverHelper._InitLocalTestLogic()
  local gameInst = GetGameInstance()
  newInputProxy = UInputMonitor(gameInst)
  newInputProxy:RegisterMouseButtonDown()
  DriverHelper._InitExecuteConsoleCommand()
end

-- Original source @DriverHelper.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_InitExecuteConsoleCommand]
DriverHelper.InitExecuteConsoleCommand = function()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "slate.bUseDragDropAnimation 0", nil)
end

-- Original source @DriverHelper.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:PostRelease]
DriverHelper.PostRelease = function()
end

-- Original source @DriverHelper.lua, lines 73-91.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_StartLuaPanda].<upvalue:fShouldStartLuaPanda>
DriverHelper.StartLuaPanda = function()
  local GConfig = FConfigCacheIni.GetGlobalConfig()
  local GGameIni = FConfigCacheIni.LoadGlobalIni("Game")
  local defaultSession = "LuaFrontEnd"
  local bFound, bShouldStartLuaPanda = LAI.GetConfigCacheIniString(defaultSession, "bShouldStartLuaPandaThisTime", GGameIni, "")
  print("fShouldStartLuaPanda", bFound, bShouldStartLuaPanda)
  if bFound and bShouldStartLuaPanda == "1" then
    LAI.SetConfigCacheIniString(defaultSession, "bShouldStartLuaPandaThisTime", "0", GGameIni)
    GConfig:Flush(true, GGameIni)
    SetShouldRestartLua(false)
    return true
  end
  if _WITH_EDITOR == 1 then
    return true
  end
  return false
end

-- Original source @DriverHelper.lua, lines 93-122.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_StartLuaPanda]
DriverHelper.StartLuaPanda__L93_122 = function()
  local KismetSystemLibrary = import("KismetSystemLibrary")
  local StringUtil = require("DFM.YxFramework.Util.StringUtil")
  local commandline
  if KismetSystemLibrary ~= nil then
    commandline = string.lower(KismetSystemLibrary.GetCommandLine())
  end
  if string.find(commandline, "-luadebughost=") ~= nil then
    local HostIpPos = string.find(commandline, "-luadebughost=") + #"-luadebughost="
    local HostIp = StringUtil.StringSplit(string.sub(commandline, HostIpPos, #commandline), " ")[1]
    if HostIp ~= nil then
      require("DFM.YxFramework.Plugin.LuaPanda.LuaPanda").start(HostIp, 8818)
      print("--------------------- LuaPanda Start As Client Connect to Host ： ", HostIp)
      return
    end
  end
  if fShouldStartLuaPanda() then
    require("DFM.YxFramework.Plugin.LuaPanda.LuaPanda").start("127.0.0.1", 8818)
    print("--------------------- LuaPanda Start As Client Connect to localhost ---------------------")
  end
end

-- Original source @DriverHelper.lua, lines 124-197.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_CheckLuaVersion]
DriverHelper.CheckLuaVersion = function()
  if _VERSION == "Lua 5.3" then
    function table.maxn(t)
      return #t
    end
    
    function unpack(...)
      return table.unpack(...)
    end
    
    function loadstring(...)
      return load(...)
    end
    
    function getfenv(f)
      if type(f) == "function" then
        local name, value = debug.getupvalue(f, 1)
        if name == "_ENV" then
          return value
        else
          return _ENV
        end
      end
    end
    
    function setfenv(f, Env)
      if type(f) == "function" then
        local name, value = debug.getupvalue(f, 1)
        if name == "_ENV" then
          debug.setupvalue(f, 1, Env)
        end
      end
    end
    
    debug = debug or {}
    debug.setfenv = setfenv
    debug.getfenv = getfenv
    
    function getfenvbox(fn)
      local i = 1
      while true do
        local name, val = debug.getupvalue(fn, i)
        if name == "_ENV" then
          return val
        elseif not name then
          break
        end
        i = i + 1
      end
    end
    
    function setfenvbox(fn, env)
      local i = 1
      while true do
        local name = debug.getupvalue(fn, i)
        if name == "_ENV" then
          debug.upvaluejoin(fn, i, function()
            return env
          end, 1)
          break
        elseif not name then
          break
        end
        i = i + 1
      end
      return fn
    end
  end
end

-- Original source @DriverHelper.lua, lines 199-228.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_ReplaceLuaFunc]
DriverHelper.ReplaceLuaFunc = function()
  if not UE_BUILD_SHIPPING then
  else
    return
  end
end

-- Original source @DriverHelper.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_InitErrorTipsTool]
DriverHelper.InitErrorTipsTool = function()
  require("DFM.YxFramework.Tool.Debug.LuaErrorTipsTool")
end

-- Original source @DriverHelper.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_PostInitErrorTipsTool]
DriverHelper.PostInitErrorTipsTool = function()
  InitLuaErrorReport()
end

-- Original source @DriverHelper.lua, lines 238-259.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_LoadDebugLib]
DriverHelper.LoadDebugLib = function()
  local dir
  if _WITH_EDITOR == 1 then
    dir = FPaths.ProjectDir() .. "LuaSource" .. "/" .. "LuaDebug/"
  else
    dir = FPaths.ProjectSavedDir() .. "LuaDebug/"
  end
  local Ext = "*.lua"
  local DebugFiles = ULuaExtension.Ext_GetDebugFile(dir, Ext)
  for _, DebugFile in pairs(DebugFiles) do
    print("Find Debug File: ", DebugFile)
    local result, chotUpdatenk = ULuaExtension.Ext_LoadFileToString("", dir .. DebugFile)
    if result and chotUpdatenk then
      print(chotUpdatenk)
      local f = load(chotUpdatenk)
      if f and type(f) == "function" then
        print("Load Debug File Succeed! ", DebugFile)
        f()
      end
    end
  end
end

-- Original source @DriverHelper.lua, lines 271-321.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_InitHotUpdate]
DriverHelper.InitHotUpdate = function()
  if not IsInEditor() then
    return
  end
  if bInitHotUpdate then
    return
  end
  bInitHotUpdate = true
  local hotUpdate = require("DFM.YxFramework.Plugin.HotUpdate.LuaHotUpdate")
  local loadHelper = require("DFM.YxFramework.Plugin.HotUpdate.ReloadFunction")
  local LuaExtension = import("LuaExtension")
  hotUpdate.SetFileLoader(loadHelper.InitFileMap, loadHelper.LoadStringFunc, LuaExtension.Ext_GetModifyTimeStamp)
  hotUpdate.Init("HotUpdateList", {
    _luadir
  }, LogUtil.LogScreen, nil, {requirecpp = true})
  if _WITH_EDITOR == 1 then
    hotUpdate.PreCollectModifyTS()
    
    local function fOnKeyUp(inKeyEvent)
      local key = UKismetInputLibrary.GetKey(inKeyEvent)
      if key.KeyName == thirdKey.KeyName then
        local player = UGameplayStatics.GetPlayerController(GetWorld(), 0)
        if player and player:IsInputKeyDown(secondKey) and player:IsInputKeyDown(firstKey) then
          DriverHelper_ApplyHotReload()
        end
      end
    end
    
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleKeyUpEvent:Add(fOnKeyUp)
  end
end

-- Original source @DriverHelper.lua, lines 331-338.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_InitGcStep]
DriverHelper.InitGcStep = function()
  collectgarbage("setpause", pause)
  collectgarbage("setstepmul", step)
  if DFHD_LUA == 1 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.LuaSystemCallPreUEGCHandle 1", nil)
  end
end

-- Original source @DriverHelper.lua, lines 340-344.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_InitDebugEnvTool]
DriverHelper.InitDebugEnvTool = function()
  if IsInEditor() then
    require("DFM.YxFramework.Tool.Debug.DebugEnvTool")
  end
end

-- Original source @DriverHelper.lua, lines 346-348.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_InitSnapshotTool]
DriverHelper.InitSnapshotTool = function()
  require("DFM.YxFramework.Tool.Debug.SnapshotTool")
end

-- Original source @DriverHelper.lua, lines 350-361.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.DriverHelper][string:_InitLocalTestLogic]
DriverHelper.InitLocalTestLogic = function()
  if not IsInEditor() then
    return
  end

  local function f()
    require("LocalTest")
  end

  xpcall(f, function(err)
    LocalTest = {}
  end)
end

return DriverHelper
