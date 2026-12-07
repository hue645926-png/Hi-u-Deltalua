-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReputationModule.ReputationModule
-- Debug sources: @ReputationModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReputationModule = {}

-- Original source @ReputationModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:Ctor]
ReputationModule.Ctor = function(self)
end

-- Original source @ReputationModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:OnInitModule]
ReputationModule.OnInitModule = function(self)
  local a = 1
end

-- Original source @ReputationModule.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:OnDestroyModule]
ReputationModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @ReputationModule.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:OnGameFlowChangeLeave]
ReputationModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @ReputationModule.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:OnLoadingLogin2Frontend]
ReputationModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @ReputationModule.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:ShowMainPanel]
ReputationModule.ShowMainPanel = function(self, ...)
  return ReputationLogic.ShowMainPanelProcess(...)
end

-- Original source @ReputationModule.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:CloseMainPanel]
ReputationModule.CloseMainPanel = function(self)
  return ReputationLogic.CloseMainPanelProcess()
end

-- Original source @ReputationModule.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:DoSomeThing]
ReputationModule.DoSomeThing = function(self, ...)
  return ReputationLogic.DoSomeThingProcess(...)
end

-- Original source @ReputationModule.lua, lines 91-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationModule][string:ModuleFuncIsUnlock]
ReputationModule.ModuleFuncIsUnlock = function(self)
  local moduleId = SwitchSystemID.SwitchSystemReputationScore
  local checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(moduleId)
  if checkResult == EFirstLockResult.Open then
    return true
  end
  return false
end

return ReputationModule
