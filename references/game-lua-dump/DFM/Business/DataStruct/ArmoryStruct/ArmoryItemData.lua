-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ArmoryStruct.ArmoryItemData
-- Debug source: @ArmoryItemData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ArmoryStruct/ArmoryItemData.lua
-- Native chunk: module_bytecode/000009_ArmoryItemData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
ArmoryItemData = {}
local Sort = require("DFM.Business.DataStruct.Common.Base.Sort")
local Deep = require("DFM.Business.DataStruct.Common.Base.Deep")
ArmoryItemData.ArmoryItemType = {
  Weapon = 1,
  Special = 2,
  Part = 3,
  Vehicle = 4
}
ArmoryItemData.ArmoryItemState = {
  InProgress = 1,
  NoProgress = 2,
  Completed = 3,
  Unlocked = 4
}
local ArmoryItemState = ArmoryItemData.ArmoryItemState

function ArmoryItemData.Create()
  local obj = setmetatable({}, {
    __index = ArmoryItemData
  })
  obj:Init()
  return obj
end

function ArmoryItemData:Init()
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

function ArmoryItemData:GetTotalTaskStages()
  return #self.unlockTasks
end

function ArmoryItemData:GetCurrentStageAndTask()
  for stageIdx, taskStruct in ipairs(self.unlockTasks) do
    if taskStruct.taskGoal > taskStruct.taskProgress then
      return stageIdx, taskStruct
    end
  end
  return #self.unlockTasks, self.unlockTasks[#self.unlockTasks]
end

function ArmoryItemData:GetCurrentTask()
  local stage, task = self:GetCurrentStageAndTask()
  return task
end

function ArmoryItemData:GetCurrentTaskStage()
  local stage, task = self:GetCurrentStageAndTask()
  return stage
end

function ArmoryItemData:GetCurrentTaskProgress()
  local _, task = self:GetCurrentStageAndTask()
  if task then
    return task.taskProgress, task.taskGoal
  end
end

function ArmoryItemData:GetCurrentTaskProgressFloat()
  local _, task = self:GetCurrentStageAndTask()
  if task then
    return task.taskProgress / task.taskGoal
  end
end

function ArmoryItemData:GetCurrentTaskDesc()
  local _, task = self:GetCurrentStageAndTask()
  if task then
    return task.taskDesc
  end
end

function ArmoryItemData:GetItemBase()
  return Module.Armory.itemBaseCache:Get(self.actualItemID)
end

function ArmoryItemData:GetStageInfo()
  local stage, task = self:GetCurrentStageAndTask()
  if task then
    return stage, #self.unlockTasks
  end
end

function ArmoryItemData:GetState()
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

function ArmoryItemData:IsOnShelf()
  local now = Facade.ClockManager:GetLocalTimestamp()
  return self.onShelfTime and now > self.onShelfTime and (now < self.offShelfTime or self.offShelfTime == nil or self.offShelfTime == 0)
end

return ArmoryItemData
