-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DriverHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DriverHelper = {}

-- Original source @DriverHelper.lua, lines 53-55.
-- First live path: PRIMARY._G[string:GetShouldStartLuaPandaThisTime]
DriverHelper.GetShouldStartLuaPandaThisTime = function()
  return bShouldStartLuaPandaThisTime
end

-- Original source @DriverHelper.lua, lines 57-67.
-- First live path: PRIMARY._G[string:SetShouldStartLuaPandaNextLaunch]
DriverHelper.SetShouldStartLuaPandaNextLaunch = function()
  print("SetShouldStartLuaPandaNextLaunch")
  local GConfig = FConfigCacheIni.GetGlobalConfig()
  local GGameIni = FConfigCacheIni.LoadGlobalIni("Game")
  local defaultSession = "LuaFrontEnd"
  LAI.SetConfigCacheIniString(defaultSession, "bShouldStartLuaPandaThisTime", "1", GGameIni)
  GConfig:Flush(true, GGameIni)
  bShouldStartLuaPandaThisTime = true
end

-- Original source @DriverHelper.lua, lines 69-71.
-- First live path: PRIMARY._G[string:SetShouldRestartLua]
DriverHelper.SetShouldRestartLua = function(bShouldRestart)
  ULuaSubsystem.Get().bShoudlRestartLua = bShouldRestart
end

-- Original source @DriverHelper.lua, lines 126-128.
-- First live path: PRIMARY._G[string:table][string:maxn]
DriverHelper.table_maxn = function(t)
  return #t
end

-- Original source @DriverHelper.lua, lines 130-132.
-- First live path: PRIMARY._G[string:unpack]
DriverHelper.unpack = function(...)
  return table.unpack(...)
end

-- Original source @DriverHelper.lua, lines 134-136.
-- First live path: PRIMARY._G[string:__dflove_original_loadstring]
DriverHelper.dflove_original_loadstring = function(...)
  return load(...)
end

-- Original source @DriverHelper.lua, lines 141-150.
-- First live path: PRIMARY._G[string:getfenv]
DriverHelper.getfenv = function(f)
  if type(f) == "function" then
    local name, value = debug.getupvalue(f, 1)
    if name == "_ENV" then
      return value
    else
      return _ENV
    end
  end
end

-- Original source @DriverHelper.lua, lines 152-159.
-- First live path: PRIMARY._G[string:setfenv]
DriverHelper.setfenv = function(f, Env)
  if type(f) == "function" then
    local name, value = debug.getupvalue(f, 1)
    if name == "_ENV" then
      debug.setupvalue(f, 1, Env)
    end
  end
end

-- Original source @DriverHelper.lua, lines 167-178.
-- First live path: PRIMARY._G[string:getfenvbox]
DriverHelper.getfenvbox = function(fn)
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

-- Original source @DriverHelper.lua, lines 180-195.
-- First live path: PRIMARY._G[string:setfenvbox]
DriverHelper.setfenvbox = function(fn, env)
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

-- Original source @DriverHelper.lua, lines 324-327.
-- First live path: PRIMARY._G[string:DriverHelper_ApplyHotReload]
DriverHelper.DriverHelper_ApplyHotReload = function()
  local hotUpdate = require("DFM.YxFramework.Plugin.HotUpdate.LuaHotUpdate")
  hotUpdate.Update()
end

return DriverHelper
