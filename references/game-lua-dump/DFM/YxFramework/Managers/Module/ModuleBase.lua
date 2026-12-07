-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Module.ModuleBase
-- Debug sources: @ModuleBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleBase = {}

-- Original source @ModuleBase.lua, lines 16-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleBase][string:Ctor]
ModuleBase.Ctor = function(self, moduleName)
  self.bValid = false
  self.moduleName = moduleName
  self.bLoad = false
  self.bPauseLoading = false
  local configPath = ManagerUtil.GetConfigPathByName(moduleName)
  if isexist(configPath) then
    self.Config = require(configPath)
  else
    logbox("Load module config fail, 请检查Config错误: ", configPath, debug.traceback())
    self.Config = {}
  end
  local fieldPath = ManagerUtil.GetFieldPathByName(moduleName)
  if isexist(fieldPath) then
    local fieldCls = require(fieldPath)
    self.Field = fieldCls:New(moduleName)
  else
    self.Field = nil
  end
  LuaGlobalEvents.evtStageChangeLeave:AddListener(self.SubStageChangeLeave, self)
  LuaGlobalEvents.evtStageChangeEnter:AddListener(self.SubStageChangeEnter, self)
end

-- Original source @ModuleBase.lua, lines 94-107.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleBase][string:Destroy]
ModuleBase.Destroy = function(self)
  self.bValid = false
  self.bPauseLoading = true
  logframe("Module--------[", self._cname, "] :  OnDestroyModule  ")
  LuaGlobalEvents.evtStageChangeLeave:RemoveListener(self.SubStageChangeLeave, self)
  LuaGlobalEvents.evtStageChangeEnter:RemoveListener(self.SubStageChangeEnter, self)
  self:OnDestroyModule()
  ManagerUtil.ReleaseConfig(self.Config)
  if self.Field then
    self.Field:Release()
    self.Field = nil
  end
end

return ModuleBase
