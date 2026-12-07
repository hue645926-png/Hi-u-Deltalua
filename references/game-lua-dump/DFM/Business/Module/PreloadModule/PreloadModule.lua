-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreloadModule.PreloadModule
-- Debug sources: @PreloadModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreloadModule = {}

-- Original source @PreloadModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:GetIsPreloadDone].<upvalue:getSelfField>
PreloadModule.GetIsPreloadDone = function()
  return Module.Preload.Field
end

-- Original source @PreloadModule.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:Ctor]
PreloadModule.Ctor = function(self)
end

-- Original source @PreloadModule.lua, lines 27-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:OnInitModule]
PreloadModule.OnInitModule = function(self)
  local bShouldPreload = not IsStandalone()
  if PreloadModule.bRunDefaltPreloadInStandalone and IsStandalone() then
    bShouldPreload = true
  end
  if bShouldPreload then
    PreloadLogic.DefaultPreload()
  end
end

-- Original source @PreloadModule.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:RegisterPreloadTask]
PreloadModule.RegisterPreloadTask = function(self, name, gameFlowType, fTask, bAsync, fExtraCondition)
  return PreloadTaskRegLogic.RegisterPreloadTask(name, gameFlowType, fTask, bAsync, fExtraCondition)
end

-- Original source @PreloadModule.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:RegisterUnloadTask]
PreloadModule.RegisterUnloadTask = function(self, name, gameFlowType, fTask, fExtraCondition)
  return PreloadTaskRegLogic.RegisterUnloadTask(name, gameFlowType, fTask, fExtraCondition)
end

-- Original source @PreloadModule.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:NotifyAsyncTaskDone]
PreloadModule.NotifyAsyncTaskDone = function(self, task)
  return PreloadLogic.NotifyAsyncTaskDone(task)
end

-- Original source @PreloadModule.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:OnGameFlowChangeEnter]
PreloadModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  PreloadLogic.OnGameFlowChangeEnter(gameFlowType, false)
end

-- Original source @PreloadModule.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:OnGameFlowChangeLeave]
PreloadModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  PreloadLogic.OnGameFlowChangeLeave(gameFlowType, false)
end

-- Original source @PreloadModule.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:StartPreload]
PreloadModule.StartPreload = function(self, fCustomCallback)
  PreloadLogic.StartPreload(fCustomCallback)
end

-- Original source @PreloadModule.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:PreloadSync]
PreloadModule.PreloadSync = function(self)
  PreloadLogic.PreloadSync()
end

-- Original source @PreloadModule.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:GetIsPreloadDone]
PreloadModule.GetIsPreloadDone__L67_69 = function(self)
  return getSelfField():GetPreloadDone()
end

-- Original source @PreloadModule.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:ForcePreloadGame]
PreloadModule.ForcePreloadGame = function(self)
  PreloadLogic.ForcePreload(EGameFlowStageType.Game)
end

-- Original source @PreloadModule.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadModule][string:ForceAllPreloads]
PreloadModule.ForceAllPreloads = function(self)
  PreloadLogic.ForceAllPreloads()
end

return PreloadModule
