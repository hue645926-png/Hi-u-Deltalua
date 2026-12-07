-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreloadModule.PreloadField
-- Debug sources: @PreloadField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreloadField = {}

-- Original source @PreloadField.lua, lines 16-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:Ctor]
PreloadField.Ctor = function(self)
  self._waitingPreloadTaskNum = 0
  self._bHasStart = false
  self._bPreloadDone = false
  self._customCallback = nil
  self._loadMapId = 0
  self._allPreloadTasks = {}
  self._allUnloadTasks = {}
  self.currentProcessingTasks = {}
end

-- Original source @PreloadField.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:GetAllPreloadTasks]
PreloadField.GetAllPreloadTasks = function(self)
  return self._allPreloadTasks
end

-- Original source @PreloadField.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:GetPreloadTaskById]
PreloadField.GetPreloadTaskById = function(self, id)
  return self._allPreloadTasks[id]
end

-- Original source @PreloadField.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:AddPreloadTask]
PreloadField.AddPreloadTask = function(self, task)
  self._allPreloadTasks[task.id] = task
end

-- Original source @PreloadField.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:RemovePreloadTask]
PreloadField.RemovePreloadTask = function(self, id)
  self._allPreloadTasks[id] = nil
end

-- Original source @PreloadField.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:ClearPreloadTasks]
PreloadField.ClearPreloadTasks = function(self)
  self._allPreloadTasks = {}
end

-- Original source @PreloadField.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:GetAllUnloadTasks]
PreloadField.GetAllUnloadTasks = function(self)
  return self._allUnloadTasks
end

-- Original source @PreloadField.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:AddUnloadTask]
PreloadField.AddUnloadTask = function(self, task)
  self._allUnloadTasks[task.id] = task
end

-- Original source @PreloadField.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:GetWaitingPreloadTaskNum]
PreloadField.GetWaitingPreloadTaskNum = function(self)
  return self._waitingPreloadTaskNum
end

-- Original source @PreloadField.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:SetWaitingPreloadTaskNum]
PreloadField.SetWaitingPreloadTaskNum = function(self, waitingPreloadTaskNum)
  self._waitingPreloadTaskNum = waitingPreloadTaskNum
end

-- Original source @PreloadField.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:GetHasStart]
PreloadField.GetHasStart = function(self)
  return self._bHasStart
end

-- Original source @PreloadField.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:SetHasStart]
PreloadField.SetHasStart = function(self, bHasStart)
  self._bHasStart = bHasStart
end

-- Original source @PreloadField.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:GetPreloadDone]
PreloadField.GetPreloadDone = function(self)
  return self._bPreloadDone
end

-- Original source @PreloadField.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:SetPreloadDone]
PreloadField.SetPreloadDone = function(self, bPreloadDone)
  self._bPreloadDone = bPreloadDone
end

-- Original source @PreloadField.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:GetCustomCallback]
PreloadField.GetCustomCallback = function(self)
  return self._customCallback
end

-- Original source @PreloadField.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadField][string:SetCustomCallback]
PreloadField.SetCustomCallback = function(self, customCallback)
  self._customCallback = customCallback
end

return PreloadField
