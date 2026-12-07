-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ArmoryItemData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmoryItemData = {}

-- Original source @ArmoryItemData.lua, lines 37-42.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:Create]
ArmoryItemData.ArmoryItemData_Create = function()
  local obj = setmetatable({}, {
    __index = ArmoryItemData
  })
  obj:Init()
  return obj
end

-- Original source @ArmoryItemData.lua, lines 45-66.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:Init]
ArmoryItemData.ArmoryItemData_Init = function(self)
  self.itemID = nil
  self.actualItemID = nil
  self.relatedID = nil
  self.itemType = nil
  self.seasonID = nil
  self.unlockTasks = {}
  self.currentUnlockTask = nil
  self.bActivated = false
  self.bUnlocked = false
  self.unlockTime = 0
  self.queueOrder = 0
  self.onShelfTime = nil
  self.offShelfTime = nil
  self.lastShownTaskStage = nil
  self.lastShownUnlockState = nil
end

-- Original source @ArmoryItemData.lua, lines 68-70.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetTotalTaskStages]
ArmoryItemData.ArmoryItemData_GetTotalTaskStages = function(self)
  return #self.unlockTasks
end

-- Original source @ArmoryItemData.lua, lines 74-81.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetCurrentStageAndTask]
ArmoryItemData.ArmoryItemData_GetCurrentStageAndTask = function(self)
  for stageIdx, taskStruct in ipairs(self.unlockTasks) do
    if taskStruct.taskGoal > taskStruct.taskProgress then
      return stageIdx, taskStruct
    end
  end
  return #self.unlockTasks, self.unlockTasks[#self.unlockTasks]
end

-- Original source @ArmoryItemData.lua, lines 83-86.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetCurrentTask]
ArmoryItemData.ArmoryItemData_GetCurrentTask = function(self)
  local stage, task = self:GetCurrentStageAndTask()
  return task
end

-- Original source @ArmoryItemData.lua, lines 88-91.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetCurrentTaskStage]
ArmoryItemData.ArmoryItemData_GetCurrentTaskStage = function(self)
  local stage, task = self:GetCurrentStageAndTask()
  return stage
end

-- Original source @ArmoryItemData.lua, lines 93-96.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetCurrentTaskProgress]
ArmoryItemData.ArmoryItemData_GetCurrentTaskProgress = function(self)
  local _, task = self:GetCurrentStageAndTask()
  if task then
    return task.taskProgress, task.taskGoal
  end
end

-- Original source @ArmoryItemData.lua, lines 99-102.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetCurrentTaskProgressFloat]
ArmoryItemData.ArmoryItemData_GetCurrentTaskProgressFloat = function(self)
  local _, task = self:GetCurrentStageAndTask()
  if task then
    return task.taskProgress / task.taskGoal
  end
end

-- Original source @ArmoryItemData.lua, lines 105-108.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetCurrentTaskDesc]
ArmoryItemData.ArmoryItemData_GetCurrentTaskDesc = function(self)
  local _, task = self:GetCurrentStageAndTask()
  if task then
    return task.taskDesc
  end
end

-- Original source @ArmoryItemData.lua, lines 112-114.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetItemBase]
ArmoryItemData.ArmoryItemData_GetItemBase = function(self)
  return Module.Armory.itemBaseCache:Get(self.actualItemID)
end

-- Original source @ArmoryItemData.lua, lines 117-122.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetStageInfo]
ArmoryItemData.ArmoryItemData_GetStageInfo = function(self)
  local stage, task = self:GetCurrentStageAndTask()
  if task then
    return stage, #self.unlockTasks
  end
end

-- Original source @ArmoryItemData.lua, lines 125-136.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:GetState]
ArmoryItemData.ArmoryItemData_GetState = function(self)
  if self.bUnlocked then
    return ArmoryItemState.Unlocked
  end
  local stage, task = self:GetCurrentStageAndTask()
  if stage == #self.unlockTasks and task.taskGoal == task.taskProgress then
    return ArmoryItemState.Completed
  end
  if stage == 1 and task.taskProgress == 0 then
    return ArmoryItemState.NoProgress
  end
  return ArmoryItemState.InProgress
end

-- Original source @ArmoryItemData.lua, lines 138-142.
-- First live path: PRIMARY._G[string:ArmoryItemData][string:IsOnShelf]
ArmoryItemData.ArmoryItemData_IsOnShelf = function(self)
  local now = Facade.ClockManager:GetLocalTimestamp()
  return self.onShelfTime and now > self.onShelfTime and (now < self.offShelfTime or self.offShelfTime == nil or self.offShelfTime == 0)
end

return ArmoryItemData
