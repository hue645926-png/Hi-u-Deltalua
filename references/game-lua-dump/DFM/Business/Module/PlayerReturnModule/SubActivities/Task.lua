-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.SubActivities.Task
-- Debug sources: @Task.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Task = {}

-- Original source @Task.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.Task][string:GetType]
Task.GetType = function(self)
  return ReturnActivityType.ReturnActivityTypeNormalTask
end

-- Original source @Task.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.Task][string:GetSubPanelNavID]
Task.GetSubPanelNavID = function(self)
  return UIName2ID.PlayerReturnMilestonePanel
end

-- Original source @Task.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.Task][string:GetVOEventNameWhenFirstEnter]
Task.GetVOEventNameWhenFirstEnter = function(self)
  return "Voice_Return_Radio_3"
end

-- Original source @Task.lua, lines 25-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.Task][string:GetRedDotState]
Task.GetRedDotState = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return false
  end
  local taskRedDot = Filter.AnyMatch(activityInfo.task_info, function(task)
    return task.state == ActivityTaskState.ActivityTaskStateCompleted
  end)
  local milestoneRedDot = Filter.AnyMatch(activityInfo.milestone_award, function(milestoneAward)
    local bMilestoneReached = milestoneAward.currency_num <= activityInfo.currency_num
    local bAlreadyReceived = Filter.AnyMatch(milestoneAward.prop, function(activityAward)
      return activityAward.received == true
    end)
    return bMilestoneReached and not bAlreadyReceived
  end)
  return taskRedDot or milestoneRedDot
end

-- Original source @Task.lua, lines 56-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.Task][string:GetDisplayedProgress]
Task.GetDisplayedProgress = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return 0, 0
  end
  local total = #activityInfo.task_info
  local progress = Filter.CountIf(activityInfo.task_info, function(task)
    return task.state >= ActivityTaskState.ActivityTaskStateCompleted
  end)
  return progress, total
end

-- Original source @Task.lua, lines 71-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.Task][string:IsFinished]
Task.IsFinished = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return 0, 0
  end
  local taskCount = #activityInfo.task_info
  local completedCount = Filter.CountIf(activityInfo.task_info, function(task)
    return task.state == ActivityTaskState.ActivityTaskStateRewarded
  end)
  if taskCount > completedCount then
    return false
  end
  local currencyNum = Server.ActivityServer:GetCurrenNum(activityInfo.currency_id)
  for _, milestone in ipairs(activityInfo.milestone_award or {}) do
    if currencyNum and currencyNum >= milestone.currency_num then
      if milestone.need_choose then
        if not Filter.AnyMatch(milestone.prop, function(prop)
          return prop.received
        end) then
          return false
        end
      elseif not milestone.prop[1].received then
        return false
      end
    end
  end
  return true
end

return Task
