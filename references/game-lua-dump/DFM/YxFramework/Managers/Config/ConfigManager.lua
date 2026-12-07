-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Config.ConfigManager
-- Debug sources: @ConfigManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ConfigManager = {}

-- Original source @ConfigManager.lua, lines 25-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:Ctor]
ConfigManager.Ctor = function(self)
  self.GConfig = FConfigCacheIni.GetGlobalConfig()
  self.GGameIni = FConfigCacheIni.LoadGlobalIni("LuaConfig")
  self._defaultSession = "LuaFrontEnd"
  self._arraySeperator = "_"
  self._playerIdStr = "-1"
  self._configCache = {}
end

-- Original source @ConfigManager.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:InitPlayer]
ConfigManager.InitPlayer = function(self, playerIdStr)
  self._playerIdStr = playerIdStr
end

-- Original source @ConfigManager.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:SetUserInt]
ConfigManager.SetUserInt = function(self, key, value)
  local intStr = tostring(value)
  self:SetUserString(key, intStr)
end

-- Original source @ConfigManager.lua, lines 52-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetUserInt]
ConfigManager.GetUserInt = function(self, key, default)
  local intStr = self:GetUserString(key)
  if not string.isempty(intStr) then
    return tonumber(intStr)
  else
    return default
  end
end

-- Original source @ConfigManager.lua, lines 66-73.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetUserString]
ConfigManager.GetUserString = function(self, key, default)
  if self._playerIdStr == "-1" then
    loginfo("ConfigManager hasn't been initialized by user. Call ConfigManager:InitPlayer(playerId).")
  end
  local userKey = self._playerIdStr .. "_" .. key
  return self:GetString(userKey, default)
end

-- Original source @ConfigManager.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:SetUserString]
ConfigManager.SetUserString = function(self, key, value)
  if self._playerIdStr == "-1" then
    loginfo("ConfigManager hasn't been initialized by user. Call ConfigManager:InitPlayer(playerId).")
  end
  local userKey = self._playerIdStr .. "_" .. key
  self:SetString(userKey, value)
end

-- Original source @ConfigManager.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetStringKeyCache]
ConfigManager.GetStringKeyCache = function(self, key)
  return string.format("Game%s", key)
end

-- Original source @ConfigManager.lua, lines 94-111.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetString]
ConfigManager.GetString = function(self, key, default)
  if not key then
    logerror("ConfigManager GetString with a nil key!")
    return default
  end
  local cacheKey = self:GetStringKeyCache(key)
  local result, str = false, self._configCache[cacheKey]
  if not str then
    result, str = LAI.GetConfigCacheIniString(self._defaultSession, key, self.GGameIni, "")
    if result then
      self._configCache[cacheKey] = str
    else
      str = default
    end
  end
  return str
end

-- Original source @ConfigManager.lua, lines 115-124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:SetString]
ConfigManager.SetString = function(self, key, value)
  if not key or not value then
    logerror("ConfigManager SetString with a nil key or value!")
    return
  end
  local cacheKey = self:GetStringKeyCache(key)
  self._configCache[cacheKey] = nil
  LAI.SetConfigCacheIniString(self._defaultSession, key, value, self.GGameIni)
  self.GConfig:Flush(false, self.GGameIni)
end

-- Original source @ConfigManager.lua, lines 126-141.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetArray]
ConfigManager.GetArray = function(self, key, default)
  local tableRet = {}
  local ret = LAI.GetConfigCacheIniArray(self._defaultSession, key, self.GGameIni)
  if ret then
    for k, v in pairs(ret) do
      table.insert(tableRet, v)
    end
    return tableRet
  else
    loginfo("ConfigManager:GetArray by key " .. key .. " failed, return default.")
    if default ~= nil then
      tableRet = default
    end
    return tableRet
  end
end

-- Original source @ConfigManager.lua, lines 143-146.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:SetArray]
ConfigManager.SetArray = function(self, key, value)
  assertlog(type(value) == "table")
  LAI.SetConfigCacheIniArray(self._defaultSession, key, value, self.GGameIni)
end

-- Original source @ConfigManager.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetNumber]
ConfigManager.GetNumber = function(self, key, default)
  return tonumber(self:GetString(key, default))
end

-- Original source @ConfigManager.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:SetNumber]
ConfigManager.SetNumber = function(self, key, value)
  self:SetString(key, tostring(value))
end

-- Original source @ConfigManager.lua, lines 162-176.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetUserBoolean]
ConfigManager.GetUserBoolean = function(self, key, default)
  local booleanStr = self:GetUserString(key)
  if not booleanStr then
    return default
  elseif booleanStr == "True" then
    return true
  elseif booleanStr == "False" then
    return false
  else
    loginfo("Error parse boolean value of key " .. key)
    return default
  end
end

-- Original source @ConfigManager.lua, lines 180-186.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:SetUserBoolean]
ConfigManager.SetUserBoolean = function(self, key, Value)
  if Value then
    return self:SetUserString(key, "True")
  else
    return self:SetUserString(key, "False")
  end
end

-- Original source @ConfigManager.lua, lines 190-204.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetBoolean]
ConfigManager.GetBoolean = function(self, key, default)
  local booleanStr = self:GetString(key)
  if not booleanStr then
    return default
  elseif booleanStr == "True" then
    return true
  elseif booleanStr == "False" then
    return false
  else
    return default
  end
end

-- Original source @ConfigManager.lua, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:SetBoolean]
ConfigManager.SetBoolean = function(self, key, Value)
  if Value then
    return self:SetString(key, "True")
  else
    return self:SetString(key, "False")
  end
end

-- Original source @ConfigManager.lua, lines 219-255.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetUserArray]
ConfigManager.GetUserArray = function(self, key, default, bGlobal)
  bGlobal = setdefault(bGlobal, false)
  local LoadString
  if bGlobal then
    LoadString = self:GetString(key, nil)
  else
    LoadString = self:GetUserString(key, nil)
  end
  if LoadString then
    local Ret = {}
    local Type
    for i, v in ipairs(StringUtil.StringSplit(LoadString, self._arraySeperator)) do
      if i == 1 then
        Type = v
      else
        if Type == "string" then
        elseif Type == "number" then
          v = tonumber(v)
        elseif Type == "boolean" then
          if v == "true" then
            v = true
          elseif v == "false" then
            v = false
          end
        else
          loginfo("Error parse array type, check key: " .. key)
        end
        table.insert(Ret, v)
      end
    end
    return Ret
  else
    return default
  end
end

-- Original source @ConfigManager.lua, lines 260-274.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:SetUserArray]
ConfigManager.SetUserArray = function(self, key, Tb, bGlobal)
  bGlobal = setdefault(bGlobal, false)
  local SaveString = table.concat(Tb, self._arraySeperator)
  if SaveString and Tb and 0 < #Tb then
    local Type = type(Tb[1])
    SaveString = Type .. self._arraySeperator .. SaveString
  end
  if bGlobal then
    return self:SetString(key, SaveString)
  else
    return self:SetUserString(key, SaveString)
  end
end

-- Original source @ConfigManager.lua, lines 277-280.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:HasKey]
ConfigManager.HasKey = function(self, key)
  local result = LAI.GetConfigCacheIniString(self._defaultSession, key, self.GGameIni, "")
  return result
end

-- Original source @ConfigManager.lua, lines 283-292.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:UserHasKey]
ConfigManager.UserHasKey = function(self, key)
  local UserKey = key
  if self._playerIdStr == "-1" then
    loginfo("ConfigManager hasn't been initialized by user. Call ConfigManager:InitPlayer(playerId).")
  else
    UserKey = self._playerIdStr .. "_" .. UserKey
  end
  return self:HasKey(UserKey)
end

-- Original source @ConfigManager.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:Flush]
ConfigManager.Flush = function(self)
  self.GConfig:Flush(false, self.GGameIni)
end

-- Original source @ConfigManager.lua, lines 299-307.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:GetUserKey]
ConfigManager.GetUserKey = function(self, key)
  if self._playerIdStr == "-1" then
    loginfo("ConfigManager hasn't been initialized by user. Call ConfigManager:InitPlayer(playerId).")
  else
    key = self._playerIdStr .. "_" .. key
  end
  return key
end

-- Original source @ConfigManager.lua, lines 310-311.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Config.ConfigManager][string:OnGameFlowChangeLeave]
ConfigManager.OnGameFlowChangeLeave = function(self, gameFlowType)
end

return ConfigManager
