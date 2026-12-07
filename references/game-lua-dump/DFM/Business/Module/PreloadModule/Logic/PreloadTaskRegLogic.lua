-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreloadModule.Logic.PreloadTaskRegLogic
-- Debug sources: @PreloadTaskRegLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreloadTaskRegLogic = {}

-- Original source @PreloadTaskRegLogic.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadTaskRegLogic][string:MarkSubTask].<upvalue:log>
PreloadTaskRegLogic.MarkSubTask = function(...)
  loginfo("[PreloadLogic - PreloadTaskRegLogic]", ...)
end

-- Original source @PreloadTaskRegLogic.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadTaskRegLogic][string:RegisterUnloadTask].<upvalue:getSelfField>
PreloadTaskRegLogic.RegisterUnloadTask = function()
  return Module.Preload.Field
end

-- Original source @PreloadTaskRegLogic.lua, lines 25-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadTaskRegLogic][string:RegisterPreloadTask]
PreloadTaskRegLogic.RegisterPreloadTask = function(name, gameFlowType, fTask, bAsync, fExtraCondition)
  bAsync = setdefault(bAsync, false)
  local task = {
    name = name,
    gameFlowType = gameFlowType,
    fTask = fTask,
    bAsync = bAsync,
    fExtraCondition = fExtraCondition
  }
  TASK_ID = TASK_ID + 1
  task.id = TASK_ID
  getSelfField():AddPreloadTask(task)
  return task.id
end

-- Original source @PreloadTaskRegLogic.lua, lines 44-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadTaskRegLogic][string:RegisterUnloadTask]
PreloadTaskRegLogic.RegisterUnloadTask__L44_59 = function(name, gameFlowType, fTask, fExtraCondition)
  local task = {
    name = name,
    gameFlowType = gameFlowType,
    fTask = fTask,
    bAsync = false,
    fExtraCondition = fExtraCondition
  }
  TASK_ID = TASK_ID + 1
  task.id = TASK_ID
  getSelfField():AddUnloadTask(task)
  return task.id
end

-- Original source @PreloadTaskRegLogic.lua, lines 61-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadTaskRegLogic][string:MarkSubTask]
PreloadTaskRegLogic.MarkSubTask__L61_68 = function(taskId, total)
  local task = getSelfField():GetPreloadTaskById(taskId)
  if task and 0 < total then
    log(string.format("PreloadTaskRegLogic.MarkSubTask [%s] TotalCount=%d", task.name, total))
    task.subTaskCount = 0
    task.subTaskTotal = total
  end
end

return PreloadTaskRegLogic
