-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ModeHallServer
-- Debug sources: @ServerBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeHallServer = {}

-- Original source @ServerBase.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:Init]
ModeHallServer.Init = function(self, bAutoLoading, ...)
  self.bValid = true
  self._bAutoLoading = setdefault(bAutoLoading, false)
  self:OnInitServer()
  self:GameFlowChangeEnter(Facade.GameFlowManager:GetCurrentGameFlow())
end

-- Original source @ServerBase.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:IsValid]
ModeHallServer.IsValid = function(self)
  return self.bValid
end

-- Original source @ServerBase.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:GameFlowChangeLeave]
ModeHallServer.GameFlowChangeLeave = function(self, gameFlowType)
  self:OnGameFlowChangeLeave(gameFlowType)
end

-- Original source @ServerBase.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:GameFlowChangeEnter]
ModeHallServer.GameFlowChangeEnter = function(self, gameFlowType)
  self:OnGameFlowChangeEnter(gameFlowType)
end

-- Original source @ServerBase.lua, lines 53-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:LoadingLogin2Frontend]
ModeHallServer.LoadingLogin2Frontend = function(self, gameFlowType)
  if not self._bAutoLoading then
    return
  end
  self:OnLoadingLogin2Frontend(gameFlowType)
end

-- Original source @ServerBase.lua, lines 60-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:LoadingFrontend2Game]
ModeHallServer.LoadingFrontend2Game = function(self, gameFlowType)
  if not self._bAutoLoading then
    return
  end
  self:OnLoadingFrontend2Game(gameFlowType)
end

-- Original source @ServerBase.lua, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:LoadingGame2Frontend]
ModeHallServer.LoadingGame2Frontend = function(self, gameFlowType)
  if not self._bAutoLoading then
    return
  end
  self:OnLoadingGame2Frontend(gameFlowType)
end

-- Original source @ServerBase.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:PostRestartSystem]
ModeHallServer.PostRestartSystem = function(self)
  logframe("Server--------[", self._cname, "] : Do Post Restart")
  self:OnPostRestartSystem()
end

-- Original source @ServerBase.lua, lines 95-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:OnGameFlowChangeLeave]
ModeHallServer.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @ServerBase.lua, lines 113-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:OnPostRestartSystem]
ModeHallServer.OnPostRestartSystem = function(self)
end

return ModeHallServer
