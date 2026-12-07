-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PlatformHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlatformHelper = {}

-- Original source @PlatformHelper.lua, lines 69-83.
-- First live path: PRIMARY._G[string:IsLuaFileAvaliableOnThisPlatform]
PlatformHelper.IsLuaFileAvaliableOnThisPlatform = function(filePath)
  if DFHD_LUA == 0 and filePath then
    if MobileRequireWhitelist[filePath] then
      return true
    end
    local index = string.find(filePath, "HD")
    if index then
      return false
    end
  end
  return true
end

-- Original source @PlatformHelper.lua, lines 85-90.
-- First live path: PRIMARY._G[string:require_hd]
PlatformHelper.require_hd = function(modname)
  if DFHD_LUA == 1 then
    return OriginRequire(modname)
  end
  return nil
end

-- Original source @PlatformHelper.lua, lines 92-97.
-- First live path: PRIMARY._G[string:require_mobile]
PlatformHelper.require_mobile = function(modname)
  if DFHD_LUA == 0 then
    return OriginRequire(modname)
  end
  return nil
end

-- Original source @PlatformHelper.lua, lines 99-104.
-- First live path: PRIMARY._G[string:import_hd]
PlatformHelper.import_hd = function(name)
  if DFHD_LUA == 1 then
    return OriginImport(name)
  end
  return nil
end

-- Original source @PlatformHelper.lua, lines 106-111.
-- First live path: PRIMARY._G[string:import_mobile]
PlatformHelper.import_mobile = function(name)
  if DFHD_LUA == 0 then
    return OriginImport(name)
  end
  return nil
end

return PlatformHelper
