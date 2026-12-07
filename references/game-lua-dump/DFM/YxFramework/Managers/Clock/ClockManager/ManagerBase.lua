-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Clock.ClockManager
-- Debug sources: @ManagerBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ClockManager = {}

-- Original source @ManagerBase.lua, lines 66-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GameFlowChangeLeave]
ClockManager.GameFlowChangeLeave = function(self, gameFlowType)
  self:OnGameFlowChangeLeave(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GameFlowChangeEnter]
ClockManager.GameFlowChangeEnter = function(self, gameFlowType)
  self:OnGameFlowChangeEnter(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:LoadingBeforeChange]
ClockManager.LoadingBeforeChange = function(self, gameFlowType)
  self:OnLoadingBeforeChange(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:LoadingLogin2Frontend]
ClockManager.LoadingLogin2Frontend = function(self, gameFlowType)
  self:OnLoadingLogin2Frontend(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:LoadingGame2Frontend]
ClockManager.LoadingGame2Frontend = function(self, gameFlowType)
  self:OnLoadingGame2Frontend(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:Loading2Frontend]
ClockManager.Loading2Frontend = function(self, gameFlowType)
  self:OnLoading2Frontend(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:Loading2FrontendPostProcess]
ClockManager.Loading2FrontendPostProcess = function(self, gameFlowType)
  self:OnLoading2FrontendPostProcess(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:LoadingFrontend2Game]
ClockManager.LoadingFrontend2Game = function(self, gameFlowType)
  self:OnLoadingFrontend2Game(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:LoadingFrontend2GamePostProcess]
ClockManager.LoadingFrontend2GamePostProcess = function(self, gameFlowType)
  self:OnLoadingFrontend2GamePostProcess(gameFlowType)
end

-- Original source @ManagerBase.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:PostRestartSystem]
ClockManager.PostRestartSystem = function(self)
  self:OnPostRestartSystem()
end

-- Original source @ManagerBase.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:BeforeManagerCleanUp]
ClockManager.BeforeManagerCleanUp = function(self)
  self:OnBeforeManagerCleanUp()
end

-- Original source @ManagerBase.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:PostManagerCleanUp]
ClockManager.PostManagerCleanUp = function(self)
  self:OnPostManagerCleanUp()
end

-- Original source @ManagerBase.lua, lines 120-121.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:Reset]
ClockManager.Reset = function(self)
end

-- Original source @ManagerBase.lua, lines 132-133.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:OnLoadingLogin2Frontend]
ClockManager.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

return ClockManager
