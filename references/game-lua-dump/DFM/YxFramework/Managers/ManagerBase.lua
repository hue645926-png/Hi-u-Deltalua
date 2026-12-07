-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.ManagerBase
-- Debug sources: @ManagerBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ManagerBase = {}

-- Original source @ManagerBase.lua, lines 17-32.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.ManagerBase][string:Ctor]
ManagerBase.Ctor = function(self, param, parent)
  LuaGlobalEvents.evtGameFlowChangeLeave:AddListener(self.GameFlowChangeLeave, self)
  LuaGlobalEvents.evtGameFlowChangeEnter:AddListener(self.GameFlowChangeEnter, self)
  LuaGlobalEvents.evtOnLoadingBeforeChange:AddListener(self.LoadingBeforeChange, self)
  LuaGlobalEvents.evtOnLoadingLogin2Frontend:AddListener(self.LoadingLogin2Frontend, self)
  LuaGlobalEvents.evtOnLoadingGame2Frontend:AddListener(self.LoadingGame2Frontend, self)
  LuaGlobalEvents.evtGameFlowState4Loading2Frontend:AddListener(self.Loading2Frontend, self)
  LuaGlobalEvents.evtGameFlowState4Loading2FrontendPostProcess:AddListener(self.Loading2FrontendPostProcess, self)
  LuaGlobalEvents.evtOnLoadingFrontend2Game:AddListener(self.LoadingFrontend2Game, self)
  LuaGlobalEvents.evtOnLoadingFrontend2GamePostProcess:AddListener(self.LoadingFrontend2GamePostProcess, self)
  LuaGlobalEvents.evtOnPostRestartSystem:AddListener(self.PostRestartSystem, self)
  LuaGlobalEvents.evtBeforeManagerCleanUp:AddListener(self.BeforeManagerCleanUp, self)
  LuaGlobalEvents.evtPostManagerCleanUp:AddListener(self.PostManagerCleanUp, self)
end

-- Original source @ManagerBase.lua, lines 35-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.ManagerBase][string:Destroy]
ManagerBase.Destroy = function(self)
  if not VersionUtil.IsShipping() then
    logwarning("[ Low Memory Log - GameFlow Debug ] ******* ManagerBase:Destroy()", self._cname)
  end
  LuaGlobalEvents.evtGameFlowChangeLeave:RemoveListener(self.GameFlowChangeLeave, self)
  LuaGlobalEvents.evtGameFlowChangeEnter:RemoveListener(self.GameFlowChangeEnter, self)
  LuaGlobalEvents.evtOnLoadingBeforeChange:RemoveListener(self.LoadingBeforeChange, self)
  LuaGlobalEvents.evtOnLoadingLogin2Frontend:RemoveListener(self.LoadingLogin2Frontend, self)
  LuaGlobalEvents.evtOnLoadingGame2Frontend:RemoveListener(self.LoadingGame2Frontend, self)
  LuaGlobalEvents.evtGameFlowState4Loading2Frontend:RemoveListener(self.Loading2Frontend, self)
  LuaGlobalEvents.evtGameFlowState4Loading2FrontendPostProcess:RemoveListener(self.Loading2FrontendPostProcess, self)
  LuaGlobalEvents.evtOnLoadingFrontend2Game:RemoveListener(self.LoadingFrontend2Game, self)
  LuaGlobalEvents.evtOnLoadingFrontend2GamePostProcess:RemoveListener(self.LoadingFrontend2GamePostProcess, self)
  LuaGlobalEvents.evtOnPostRestartSystem:RemoveListener(self.PostRestartSystem, self)
  LuaGlobalEvents.evtBeforeManagerCleanUp:RemoveListener(self.BeforeManagerCleanUp, self)
  LuaGlobalEvents.evtPostManagerCleanUp:RemoveListener(self.PostManagerCleanUp, self)
  self:RemoveAllLuaEvent()
  if self.Events and next(self.Events) then
    for _, evtIns in pairs(self.Events) do
      evtIns:RemoveAllListener()
      evtIns:Release()
    end
  end
  self.Events = {}
end

return ManagerBase
