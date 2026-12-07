-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext
-- Debug sources: @LuaPreloadContext.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaPreloadContext = {}

-- Original source @LuaPreloadContext.lua, lines 13-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:Ctor]
LuaPreloadContext.Ctor = function(self)
  self._gameflow = EGameFlowStageType.None
  self._gameflowMode = EGameFlowMode.Unknown
  self._gameflowLocation = EGameFlowLocation.Unknown
  self._preloadConfigType = ELuaPreLoadConfigType.Default
  if not MemoryUtil.IsLogicLowMemoryDevice() then
    self:SetPreloadConfigType(ELuaPreLoadConfigType.NotLowMemory)
  end
end

-- Original source @LuaPreloadContext.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:Destroy]
LuaPreloadContext.Destroy = function(self)
  self._gameflowMode = EGameFlowMode.Unknown
  self._gameflowLocation = EGameFlowLocation.Unknown
end

-- Original source @LuaPreloadContext.lua, lines 29-60.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:Update]
LuaPreloadContext.Update = function(self, gameflow)
  if gameflow == nil then
    return false
  end
  if self._gameflow == gameflow then
    return false
  end
  self._gameflow = gameflow
  if gameflow == EGameFlowStageType.Game then
    return false
  end
  local gameflowConfig = GameFlowLuaConfig[gameflow]
  if gameflowConfig == nil then
    return false
  end
  local location, mode = self:RedirectGameFlowMode(gameflowConfig)
  if self._gameflowMode == mode and self._gameflowLocation == location then
    return false
  end
  self._gameflowMode = mode
  self._gameflowLocation = location
  return true
end

-- Original source @LuaPreloadContext.lua, lines 62-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:RedirectGameFlowMode]
LuaPreloadContext.RedirectGameFlowMode = function(self, gameflowConfig)
  local location = gameflowConfig.location
  if location == EGameFlowLocation.Loading then
    location = gameflowConfig.nextLocation
  end
  if location ~= EGameFlowLocation.Game then
    return location, gameflowConfig.mode
  end
  local DFMGameLoadingManager = UDFMGameLoadingManager.GetGameLoadingManager(GetGameInstance())
  if DFMGameLoadingManager:IsPendingLoadMP() then
    return location, EGameFlowMode.MP
  elseif DFMGameLoadingManager:IsPendingLoadSOL() then
    return location, EGameFlowMode.SOL
  else
    return location, EGameFlowMode.Unknown
  end
end

-- Original source @LuaPreloadContext.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:GetGameflow]
LuaPreloadContext.GetGameflow = function(self)
  return self._gameflow
end

-- Original source @LuaPreloadContext.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:GetGameflowMode]
LuaPreloadContext.GetGameflowMode = function(self)
  return self._gameflowMode
end

-- Original source @LuaPreloadContext.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:GetGameflowLocation]
LuaPreloadContext.GetGameflowLocation = function(self)
  return self._gameflowLocation
end

-- Original source @LuaPreloadContext.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:GetPreloadConfigType]
LuaPreloadContext.GetPreloadConfigType = function(self)
  return self._preloadConfigType
end

-- Original source @LuaPreloadContext.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadContext][string:SetPreloadConfigType]
LuaPreloadContext.SetPreloadConfigType = function(self, type)
  self._preloadConfigType = self._preloadConfigType | type
end

return LuaPreloadContext
