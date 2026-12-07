-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaMarcos.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaMarcos = {}

-- Original source @LuaMarcos.lua, lines 29-49.
-- First live path: PRIMARY._G[string:NSLOCTEXT]
LuaMarcos.NSLOCTEXT = function(nameSpace, key, value)
  local nameMap = text_cached[nameSpace]
  if nameMap == nil then
    nameMap = {}
    text_cached[nameSpace] = nameMap
  end
  local resultText = nameMap[key]
  if not resultText and FLuaText then
    resultText = FLuaText.NsLocText(nameSpace, key, value)
    nameMap[key] = resultText
  end
  if VersionUtil and not VersionUtil.IsShipping() and bEnableReportMissing and string.find(resultText, "MISSING STRING TABLE ENTRY") then
    ReportMISSINGInfoToCrashSight(debug.traceback(), nameSpace .. "," .. key)
  end
  return resultText
end

-- Original source @LuaMarcos.lua, lines 51-53.
-- First live path: PRIMARY._G[string:LOCTEXT]
LuaMarcos.LOCTEXT = function(key, value)
  return NSLOCTEXT("LuaText", key, value)
end

-- Original source @LuaMarcos.lua, lines 58-80.
-- First live path: PRIMARY._G[string:CONSOLE_LOCTEXT]
LuaMarcos.CONSOLE_LOCTEXT = function(nameSpace, key, value)
  return NSLOCTEXT(nameSpace, key, value)
end

-- Original source @LuaMarcos.lua, lines 89-91.
-- First live path: PRIMARY._G[string:NewLuaLocText]
LuaMarcos.NewLuaLocText = function(sourceString, namespace, key)
  return _NewLuaLoc(sourceString, namespace, key)
end

-- Original source @LuaMarcos.lua, lines 94-99.
-- First live path: PRIMARY._G[string:IsLuaLoc]
LuaMarcos.IsLuaLoc = function(inStr)
  if type(inStr) == "userdata" and inStr.__name == "LuaLocText" then
    return true
  end
  return false
end

-- Original source @LuaMarcos.lua, lines 101-111.
-- First live path: PRIMARY._G[string:clearlualoctext]
LuaMarcos.clearlualoctext = function()
  logwarning("ClearLuaLocText()", tostring(FLuaText.EnableReleaseCache()))
  if FLuaText and FLuaText.EnableReleaseCache and FLuaText.EnableReleaseCache() then
    text_cached = {}
    if FLuaText.ReleaseCache then
      FLuaText.ReleaseCache()
    end
  end
end

-- Original source @LuaMarcos.lua, lines 114-123.
-- First live path: PRIMARY._G[string:ReportMISSINGInfoToCrashSight]
LuaMarcos.ReportMISSINGInfoToCrashSight = function(traceback, key)
  logerror("Found Missing string, key: ", key)
  UDFMCrashSight.ReportException(6, "MissingString", "reason: " .. key, traceback or "", "{\"tracelyl\":\"errorlyl\"}", false)
end

return LuaMarcos
