-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FeedBackModule.FeedBackModule
-- Debug sources: @FeedBackModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FeedBackModule = {}

-- Original source @FeedBackModule.lua, lines 5-6.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackModule][string:Ctor]
FeedBackModule.Ctor = function(self)
end

-- Original source @FeedBackModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackModule][string:OnInitModule]
FeedBackModule.OnInitModule = function(self)
  FeedBackLogic.OnInitModule()
end

-- Original source @FeedBackModule.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackModule][string:OnDestroyModule]
FeedBackModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @FeedBackModule.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackModule][string:OnGameFlowChangeLeave]
FeedBackModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @FeedBackModule.lua, lines 56-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackModule][string:OnLoadingLogin2Frontend]
FeedBackModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @FeedBackModule.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackModule][string:ShowMainPanel]
FeedBackModule.ShowMainPanel = function(self, ...)
  return FeedBackLogic.ShowMainPanelProcess(...)
end

-- Original source @FeedBackModule.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackModule][string:CloseMainPanel]
FeedBackModule.CloseMainPanel = function(self)
  return FeedBackLogic.CloseMainPanelProcess()
end

-- Original source @FeedBackModule.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackModule][string:DoSomeThing]
FeedBackModule.DoSomeThing = function(self, ...)
  return FeedBackLogic.DoSomeThingProcess(...)
end

return FeedBackModule
