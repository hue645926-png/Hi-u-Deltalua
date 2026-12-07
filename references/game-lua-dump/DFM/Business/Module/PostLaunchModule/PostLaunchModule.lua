-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PostLaunchModule.PostLaunchModule
-- Debug sources: @PostLaunchModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PostLaunchModule = {}

-- Original source @PostLaunchModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchModule][string:Ctor]
PostLaunchModule.Ctor = function(self)
  PostLaunchLogic.InitDebug()
end

-- Original source @PostLaunchModule.lua, lines 22-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchModule][string:OnInitModule]
PostLaunchModule.OnInitModule = function(self)
end

-- Original source @PostLaunchModule.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchModule][string:OnDestroyModule]
PostLaunchModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @PostLaunchModule.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchModule][string:OnGameFlowChangeLeave]
PostLaunchModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.PostLaunch then
    PostLaunchEventLogic.RemovePostLaunchListeners()
  end
end

-- Original source @PostLaunchModule.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchModule][string:OnGameFlowChangeEnter]
PostLaunchModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.PostLaunch then
    PostLaunchEventLogic.AddPostLaunchListeners()
  end
end

-- Original source @PostLaunchModule.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchModule][string:ShowFirstPanel]
PostLaunchModule.ShowFirstPanel = function(self)
  if IsConsole() and not LoginLogic.IsReturnFromBHD() then
    Facade.UIManager:AsyncShowUI(UIName2ID.PostLaunchPressAnyButton)
  else
    PostLaunchLogic.FirstPanelProcess()
  end
end

-- Original source @PostLaunchModule.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchModule][string:FirstPanelProcess]
PostLaunchModule.FirstPanelProcess = function(self)
  PostLaunchLogic.FirstPanelProcess()
end

return PostLaunchModule
