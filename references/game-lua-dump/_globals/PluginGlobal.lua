-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PluginGlobal.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PluginGlobal = {}

-- Original source @PluginGlobal.lua, lines 5-7.
-- First live path: PRIMARY._G[string:OnProfilerStart]
PluginGlobal.OnProfilerStart = function()
  bProfilerStart = true
end

-- Original source @PluginGlobal.lua, lines 9-11.
-- First live path: PRIMARY._G[string:OnProfilerStop]
PluginGlobal.OnProfilerStop = function()
  bProfilerStart = false
end

-- Original source @PluginGlobal.lua, lines 13-15.
-- First live path: PRIMARY._G[string:IsProfilerStart]
PluginGlobal.IsProfilerStart = function()
  return bProfilerStart
end

-- Original source @PluginGlobal.lua, lines 20-24.
-- First live path: PRIMARY._G[string:OpenDebugger]
PluginGlobal.OpenDebugger = function()
  if WITH_EDITOR then
    require("DFM.YxFramework.Plugin.Debugger.DebuggerSetting")
  end
end

-- Original source @PluginGlobal.lua, lines 26-28.
-- First live path: PRIMARY._G[string:OpenRemoteDebugger]
PluginGlobal.OpenRemoteDebugger = function()
  require("DFM.YxFramework.Plugin.Debugger.RemoteDebugger")
end

return PluginGlobal
