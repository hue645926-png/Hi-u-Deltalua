-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaTrace.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaTrace = {}

-- Original source @LuaTrace.lua, lines 12-21.
-- First live path: PRIMARY._G[string:InitLuaTrace]
LuaTrace.InitLuaTrace = function()
  local UKismetSystemLibrary = import("KismetSystemLibrary")
  local command = string.lower(UKismetSystemLibrary.GetCommandLine())
  local should_tracing_on_init = not VersionUtil.IsShipping() and not VersionUtil.IsBuildInExper()
  ToggleLuaTrace(false)
end

-- Original source @LuaTrace.lua, lines 25-36.
-- First live path: PRIMARY._G[string:TickLuaTrace]
LuaTrace.TickLuaTrace = function()
  luatrace.endtrace()
  if is_tracing and not G_GM_PerfTestMode then
    luatrace.starttrace()
  end
end

-- Original source @LuaTrace.lua, lines 38-65.
-- First live path: PRIMARY._G[string:ToggleLuaTrace]
LuaTrace.ToggleLuaTrace = function(bEnable)
  if type(bEnable) ~= "boolean" then
    bEnable = bEnable ~= 0
  end
  if is_tracing == bEnable then
    return
  end
  is_tracing = bEnable
  if is_tracing then
    local file_name = os.date("%Y%m%d_%H.%M.%S.trace")
    local full_file_path = file_dir .. file_name
    if not LuaExtension.Ext_DirectoryExists(file_dir) then
      LuaExtension.Ext_MakeDirectory(file_dir)
    end
    if _WITH_EDITOR then
      luatrace.recordsym(true)
    else
      luatrace.recordsym(false)
    end
    luatrace.setoutput(full_file_path)
  else
    luatrace.recordsym(false)
    luatrace.closeoutput()
  end
end

return LuaTrace
