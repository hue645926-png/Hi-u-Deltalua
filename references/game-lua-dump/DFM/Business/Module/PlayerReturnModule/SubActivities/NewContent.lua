-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent
-- Debug sources: @NewContent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NewContent = {}

-- Original source @NewContent.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:GetType]
NewContent.GetType = function(self)
  return ReturnActivityType.ReturnActivityTypeNewContent
end

-- Original source @NewContent.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:GetSubPanelNavID]
NewContent.GetSubPanelNavID = function(self)
  return UIName2ID.PlayerReturnNewContentPanel
end

-- Original source @NewContent.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:GetVOEventNameWhenFirstEnter]
NewContent.GetVOEventNameWhenFirstEnter = function(self)
  return "Voice_Return_Radio_4"
end

-- Original source @NewContent.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:HasUnclaimedReward]
NewContent.HasUnclaimedReward = function(self)
  return self:GetRedDotState()
end

-- Original source @NewContent.lua, lines 31-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:GetRedDotState]
NewContent.GetRedDotState = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return false
  end
  local taskInfoByID = Table.IndexMap(activityInfo.task_info, "task_id")
  for _, partInfo in pairs(activityInfo.return_info.new_content_part_infos) do
    for _, taskId in pairs(partInfo.task_id_list) do
      if taskInfoByID[taskId] and taskInfoByID[taskId].state == ActivityTaskState.ActivityTaskStateCompleted then
        return true
      end
    end
  end
  return false
end

-- Original source @NewContent.lua, lines 49-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:GetGroupRedDotState]
NewContent.GetGroupRedDotState = function(self, groupIdx)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return false
  end
  local taskInfoByID = Table.IndexMap(activityInfo.task_info, "task_id")
  local partInfo = activityInfo.return_info.new_content_part_infos[groupIdx]
  if not partInfo then
    return
  end
  for _, taskId in pairs(partInfo.task_id_list) do
    if taskInfoByID[taskId] and taskInfoByID[taskId].state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
  end
  return false
end

-- Original source @NewContent.lua, lines 68-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:GetDisplayedProgress]
NewContent.GetDisplayedProgress = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return 0, 0
  end
  local total = 0
  local progress = 0
  local taskInfoByID = Table.IndexMap(activityInfo.task_info, "task_id")
  for _, partInfo in pairs(activityInfo.return_info.new_content_part_infos) do
    for _, taskId in pairs(partInfo.task_id_list) do
      total = total + 1
      if taskInfoByID[taskId] and taskInfoByID[taskId].state >= ActivityTaskState.ActivityTaskStateCompleted then
        progress = progress + 1
      end
    end
  end
  return progress, total
end

-- Original source @NewContent.lua, lines 91-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:GetTaskGroupInfo]
NewContent.GetTaskGroupInfo = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return {}
  end
  local taskIndexTable = Table.IndexMap(activityInfo.task_info, "task_id")
  local images = {}
  for categoryIdx, category in ipairs(activityInfo.return_info.new_content_part_infos) do
    table.insert(images, category.image_list[1])
  end
  local result = {}
  for categoryIdx, category in ipairs(activityInfo.return_info.new_content_part_infos) do
    result[categoryIdx] = {
      category = LocalizeTool.GetTransStr(category.title),
      descList = Table.Transform(category.desc_list, function(idx, desc)
        return {
          {
            idx,
            LocalizeTool.GetTransStr(desc)
          }
        }
      end),
      imageurl = category.image,
      images = category.image_list,
      video = category.video,
      tasks = {}
    }
    for taskIdx, taskID in ipairs(category.task_id_list) do
      local taskInfo = taskIndexTable[taskID]
      if taskInfo then
        local info = {}
        info.taskInfo = taskIndexTable[taskID]
        info.taskConfig = Server.ActivityServer:GetTaskConfigByTaskID(taskID)
        table.insert(result[categoryIdx].tasks, info)
      elseif not VersionUtil.IsShipping() then
        Module.CommonTips:ShowSimpleTip("[策划] 回流全新内容 指定的任务ID" .. tostring(taskID) .. "没有对应下发数据，请检查配置")
      end
    end
  end
  return result
end

-- Original source @NewContent.lua, lines 129-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:IsFinished]
NewContent.IsFinished = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return true
  end
  local taskIndexTable = Table.IndexMap(activityInfo.task_info, "task_id")
  for categoryIdx, category in ipairs(activityInfo.return_info.new_content_part_infos) do
    for taskIdx, taskID in ipairs(category.task_id_list) do
      if taskIndexTable[taskID].state < ActivityTaskState.ActivityTaskStateRewarded then
        return false
      end
    end
  end
  return true
end

-- Original source @NewContent.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:GetRedDotKeyForGroup]
NewContent.GetRedDotKeyForGroup = function(self, groupIdx)
  return self:GetRedDotKey() .. "/Group" .. tostring(groupIdx)
end

-- Original source @NewContent.lua, lines 151-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.NewContent][string:InitRedDotStructure]
NewContent.InitRedDotStructure = function(self, RedDotAgent)
  local subset = RedDotAgent:CreateSet(self:GetRedDotKey())
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return subset
  end
  for idx = 1, #activityInfo.return_info.new_content_part_infos do
    local node = RedDotAgent:CreateNode(self:GetRedDotKeyForGroup(idx), {subset})
    node:Update(self:GetGroupRedDotState(idx))
  end
  return subset
end

return NewContent
