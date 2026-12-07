-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ManagerUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ManagerUtil = {}

-- Original source @ManagerUtil.lua, lines 15-19.
-- First live path: PRIMARY._G[string:ManagerUtil][string:GetModulePathByName]
ManagerUtil.ManagerUtil_GetModulePathByName = function(moduleName)
  local moduleNamePath = moduleName .. "Module." .. moduleName .. "Module"
  local modulePath = string.format(ResourcePath.BUSINESS_MODULE, moduleNamePath)
  return modulePath
end

-- Original source @ManagerUtil.lua, lines 23-27.
-- First live path: PRIMARY._G[string:ManagerUtil][string:GetConfigPathByName]
ManagerUtil.ManagerUtil_GetConfigPathByName = function(moduleName)
  local configNamePath = moduleName .. "Module." .. moduleName .. "Config"
  local configPath = string.format(ResourcePath.BUSINESS_MODULE, configNamePath)
  return configPath
end

-- Original source @ManagerUtil.lua, lines 31-35.
-- First live path: PRIMARY._G[string:ManagerUtil][string:GetFieldPathByName]
ManagerUtil.ManagerUtil_GetFieldPathByName = function(moduleName)
  local fieldNamePath = moduleName .. "Module." .. moduleName .. "Field"
  local fieldPath = string.format(ResourcePath.BUSINESS_MODULE, fieldNamePath)
  return fieldPath
end

-- Original source @ManagerUtil.lua, lines 39-43.
-- First live path: PRIMARY._G[string:ManagerUtil][string:GetUIRootPathByName]
ManagerUtil.ManagerUtil_GetUIRootPathByName = function(moduleName)
  local uiRootNamePath = moduleName .. "Module." .. "UI"
  local uiRootPath = string.format(ResourcePath.BUSINESS_MODULE, uiRootNamePath)
  return uiRootPath
end

-- Original source @ManagerUtil.lua, lines 46-48.
-- First live path: PRIMARY._G[string:ManagerUtil][string:GetFullModuleName]
ManagerUtil.ManagerUtil_GetFullModuleName = function(moduleName)
  return moduleName .. "Module"
end

-- Original source @ManagerUtil.lua, lines 54-56.
-- First live path: PRIMARY._G[string:ManagerUtil][string:GetFullServerName]
ManagerUtil.ManagerUtil_GetFullServerName = function(serverName)
  return serverName .. "Server"
end

-- Original source @ManagerUtil.lua, lines 60-64.
-- First live path: PRIMARY._G[string:ManagerUtil][string:GetServerPathByName]
ManagerUtil.ManagerUtil_GetServerPathByName = function(serverName)
  local fullServerName = ManagerUtil.GetFullServerName(serverName)
  local serverPath = string.format(ResourcePath.BUSINESS_SERVER, fullServerName)
  return serverPath
end

-- Original source @ManagerUtil.lua, lines 71-75.
-- First live path: PRIMARY._G[string:ManagerUtil][string:GetManagerPathByName]
ManagerUtil.ManagerUtil_GetManagerPathByName = function(mgrName)
  local managerNamePath = mgrName .. "." .. mgrName .. "Manager"
  local managerPath = string.format(ResourcePath.FRAME_MANAGER, managerNamePath)
  return managerPath
end

-- Original source @ManagerUtil.lua, lines 82-94.
-- First live path: PRIMARY._G[string:ManagerUtil][string:ParseUINavID2ModuleName]
ManagerUtil.ManagerUtil_ParseUINavID2ModuleName = function(uiNavId)
  assert(uiNavId, "ManagerUtil.ParseUINavID2ModuleName(uiNavId) uiNavId is nil")
  local moduleName = ManagerUtil._mapID2ModuleName[uiNavId]
  if moduleName == nil then
    local uiSettings = UITable[uiNavId]
    local luaPath = uiSettings.LuaPath
    if luaPath then
      local moduleName = string.match(luaPath, "(%a+)Module")
      ManagerUtil._mapID2ModuleName[uiNavId] = moduleName
    end
  end
  return moduleName
end

-- Original source @ManagerUtil.lua, lines 97-108.
-- First live path: PRIMARY._G[string:ManagerUtil][string:ReleaseConfig]
ManagerUtil.ManagerUtil_ReleaseConfig = function(config)
  if type(config) == GlobalStr.TABLE then
    for k, v in pairs(config) do
      if type(v) == GlobalStr.TABLE and v._cname and (v._cname == "LuaEvent" or v._cname == "ResStub") then
        if v._cname == "LuaEvent" then
          v:RemoveAllListener()
        end
        v:Release()
      end
    end
  end
end

return ManagerUtil
