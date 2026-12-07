-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaPreload.Config.LuaPreloadConfigReader
-- Debug sources: @LuaPreloadConfigReader.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaPreloadConfigReader = {}

-- Original source @LuaPreloadConfigReader.lua, lines 39-52.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.Config.LuaPreloadConfigReader][string:Read]
LuaPreloadConfigReader.Read = function(context, list)
  if context == nil or list == nil then
    return
  end
  LuaPreloadConfigReader._PreparePathCache()
  local configType = context:GetPreloadConfigType()
  local platform = IsHD() and EPlatform.PC or EPlatform.Mobile
  local mode = context:GetGameflowMode() or EGameFlowMode.Unknown
  local location = context:GetGameflowLocation() or EGameFlowLocation.Unknown
  LuaPreloadConfigReader._GetConfigPaths(list, platform, mode, location, configType)
end

-- Original source @LuaPreloadConfigReader.lua, lines 54-78.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.Config.LuaPreloadConfigReader][string:_GetConfigPaths]
LuaPreloadConfigReader.GetConfigPaths = function(list, platform, mode, location, configType)
  LuaPreloadConfigReader._AppendList(__path_cache[EGameFlowLocation.Unknown], list, configType)
  local locationCache = __path_cache[location]
  if locationCache == nil then
    return
  end
  LuaPreloadConfigReader._AppendList(locationCache[EPlatform.Unknown], list, configType)
  if platform == EPlatform.Unknown then
    return
  end
  local platformCache = locationCache[platform]
  if platformCache == nil then
    return
  end
  LuaPreloadConfigReader._AppendList(platformCache[EGameFlowMode.Unknown], list, configType)
  if mode == EGameFlowMode.Unknown then
    return
  end
  LuaPreloadConfigReader._AppendList(platformCache[mode], list, configType)
end

-- Original source @LuaPreloadConfigReader.lua, lines 80-95.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.Config.LuaPreloadConfigReader][string:_AppendList]
LuaPreloadConfigReader.AppendList = function(src, dest, filterConfigType)
  if src == nil or dest == nil then
    return
  end
  for k, v in pairs(src) do
    if type(v) == "number" then
      local match = v == ELuaPreLoadConfigType.Default or v & filterConfigType ~= 0
      if match then
        dest[k] = true
      end
    else
      logerror("LuaPreloadConfigReader._AppendList v is error:", k, v, filterConfigType)
    end
  end
end

-- Original source @LuaPreloadConfigReader.lua, lines 97-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.Config.LuaPreloadConfigReader][string:_LoadConfig]
LuaPreloadConfigReader.LoadConfig = function(path)
  local config = require(path)
  if config == nil then
    return {}
  end
  return config
end

-- Original source @LuaPreloadConfigReader.lua, lines 105-128.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.Config.LuaPreloadConfigReader][string:_PreparePathCache]
LuaPreloadConfigReader.PreparePathCache = function()
  if __path_cache_initialized == true then
    return
  end
  __path_cache[EGameFlowLocation.Unknown] = LuaPreloadConfigReader._LoadConfig(string.format("%s.Config", CONFIG_PREFIX))
  for locationKey, locationStr in pairs(LOCATION_MAPPING) do
    local locationCache = {}
    __path_cache[locationKey] = locationCache
    locationCache[EPlatform.Unknown] = LuaPreloadConfigReader._LoadConfig(string.format("%s.%s.Config", CONFIG_PREFIX, locationStr))
    for platformKey, platformStr in pairs(PLATFORM_MAPPING) do
      local platformCache = {}
      locationCache[platformKey] = platformCache
      platformCache[EGameFlowMode.Unknown] = LuaPreloadConfigReader._LoadConfig(string.format("%s.%s.%s.Config", CONFIG_PREFIX, locationStr, platformStr))
      for modeKey, modeStr in pairs(MODE_MAPPING) do
        platformCache[modeKey] = LuaPreloadConfigReader._LoadConfig(string.format("%s.%s.%s.%s.Config", CONFIG_PREFIX, locationStr, platformStr, modeStr))
      end
    end
  end
  __path_cache_initialized = true
end

return LuaPreloadConfigReader
