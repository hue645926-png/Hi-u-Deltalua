-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ModuleBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleBase = {}

-- Original source @ModuleBase.lua, lines 42-61.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:Init]
ModuleBase.PlayerReturnModule_Init = function(self, bLazy, bAutoLoading)
  self.bValid = true
  self._bLazy = setdefault(bLazy, true)
  self._bAutoLoading = setdefault(bAutoLoading, false)
  if string.starts_with(self.moduleName, "Common") then
    ModuleUtility.RegAsCommonModule(self.moduleName)
  elseif self._bLazy == false then
    ModuleUtility.RegAsNotLazyModule(self.moduleName)
  end
  self:OnInitModule()
  self:GameFlowChangeEnter(Facade.GameFlowManager:GetCurrentGameFlow())
  self:SubStageChangeEnter(Facade.GameFlowManager:GetCurrentSubStage())
  if not self._bLazy and not self.bLoad then
    self:LoadModule()
    Facade.ModuleManager.UpdateModuleLoaded(self.moduleName, self, true, true)
  end
end

-- Original source @ModuleBase.lua, lines 63-73.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ReloadConfigLoc]
ModuleBase.PlayerReturnModule_ReloadConfigLoc = function(self)
  local configPath = ManagerUtil.GetConfigPathByName(self.moduleName)
  if isexist(configPath) and istable(configPath) then
    local newConfig = reload(configPath)
    if newConfig.Loc then
      self.Config.Loc = newConfig.Loc
    end
  else
    self.Config = {}
  end
end

-- Original source @ModuleBase.lua, lines 75-83.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:LoadModule]
ModuleBase.PlayerReturnModule_LoadModule = function(self)
  loginfo("[ GameFlow Debug ] ******* Load Module:", self._cname)
  self.bLoad = true
  if self.Field then
    self.Field:DeclareField()
  end
  self:OnLoadModule()
end

-- Original source @ModuleBase.lua, lines 85-92.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:UnloadModule]
ModuleBase.PlayerReturnModule_UnloadModule = function(self)
  loginfo("[ GameFlow Debug ] ******* Unload Module:", self._cname)
  if self.Field then
    self.Field:ClearField()
  end
  self:OnUnloadModule()
  self.bLoad = false
end

-- Original source @ModuleBase.lua, lines 109-111.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:IsValid]
ModuleBase.PlayerReturnModule_IsValid = function(self)
  return self.bValid
end

-- Original source @ModuleBase.lua, lines 114-117.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:SubStageChangeLeave]
ModuleBase.PlayerReturnModule_SubStageChangeLeave = function(self, preSubStageType)
  self:OnSubStageChangeLeave(preSubStageType)
end

-- Original source @ModuleBase.lua, lines 120-123.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:SubStageChangeEnter]
ModuleBase.PlayerReturnModule_SubStageChangeEnter = function(self, curSubStageType)
  self:OnSubStageChangeEnter(curSubStageType)
end

-- Original source @ModuleBase.lua, lines 126-137.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GameFlowChangeLeave]
ModuleBase.PlayerReturnModule_GameFlowChangeLeave = function(self, gameFlowType)
  logframe("Module--------[", self._cname, "] :  GameFlowChangeLeave  ", gameFlowType)
  if not GF_CheckIsLoadingFlowType(gameFlowType) and self.bLoad then
    self:UnloadModule()
    Facade.ModuleManager.UpdateModuleLoaded(self.moduleName, self, false, false)
  end
  self.bPauseLoading = true
  self:OnGameFlowChangeLeave(gameFlowType)
  self.bPauseLoading = false
end

-- Original source @ModuleBase.lua, lines 140-150.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GameFlowChangeEnter]
ModuleBase.PlayerReturnModule_GameFlowChangeEnter = function(self, gameFlowType)
  logframe("Module--------[", self._cname, "] :  GameFlowChangeEnter  ", gameFlowType)
  if (not self._bLazy or ModuleUtility.CheckIstNotUnloadModule(self.moduleName, gameFlowType)) and not self.bLoad then
    self:LoadModule()
    Facade.ModuleManager.UpdateModuleLoaded(self.moduleName, self, true, false)
  end
  self:OnGameFlowChangeEnter(gameFlowType)
end

-- Original source @ModuleBase.lua, lines 152-157.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:LoadingLogin2Frontend]
ModuleBase.PlayerReturnModule_LoadingLogin2Frontend = function(self, gameFlowType)
  if not self._bAutoLoading then
    return
  end
  self:OnLoadingLogin2Frontend(gameFlowType)
end

-- Original source @ModuleBase.lua, lines 159-164.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:LoadingFrontend2Game]
ModuleBase.PlayerReturnModule_LoadingFrontend2Game = function(self, gameFlowType)
  if not self._bAutoLoading then
    return
  end
  self:OnLoadingFrontend2Game(gameFlowType)
end

-- Original source @ModuleBase.lua, lines 191-193.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnLoadModule]
ModuleBase.PlayerReturnModule_OnLoadModule = function(self)
end

-- Original source @ModuleBase.lua, lines 204-205.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnSubStageChangeLeave]
ModuleBase.PlayerReturnModule_OnSubStageChangeLeave = function(self, preSubStageType)
end

-- Original source @ModuleBase.lua, lines 208-209.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnSubStageChangeEnter]
ModuleBase.PlayerReturnModule_OnSubStageChangeEnter = function(self, curSubStageType)
end

-- Original source @ModuleBase.lua, lines 212-213.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnGameFlowChangeLeave]
ModuleBase.PlayerReturnModule_OnGameFlowChangeLeave = function(self, gameFlowType)
end

return ModuleBase
