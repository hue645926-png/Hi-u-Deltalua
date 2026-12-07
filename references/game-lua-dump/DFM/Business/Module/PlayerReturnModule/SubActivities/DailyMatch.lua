-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch
-- Debug sources: @DailyMatch.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DailyMatch = {}

-- Original source @DailyMatch.lua, lines 15-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetType]
DailyMatch.GetType = function(self)
  ReturnActivityType.ReturnActivityTypeFight = 5
  return ReturnActivityType.ReturnActivityTypeFight
end

-- Original source @DailyMatch.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetVOEventNameWhenFirstEnter]
DailyMatch.GetVOEventNameWhenFirstEnter = function(self)
  return "Voice_Return_Radio_5"
end

-- Original source @DailyMatch.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetSubPanelNavID]
DailyMatch.GetSubPanelNavID = function(self)
  return UIName2ID.PlayerReturnDailyMatchPanel
end

-- Original source @DailyMatch.lua, lines 28-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetActivityInfo]
DailyMatch.GetActivityInfo = function(self)
  local activityInfo = IPlayerReturnSubActivity.GetActivityInfo(self)
  if not activityInfo then
    return
  end
  Sort.MergeSort(activityInfo.task_info, Sort.ByField("task_id"))
  return activityInfo
end

-- Original source @DailyMatch.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetRedDotState]
DailyMatch.GetRedDotState = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return false
  end
  local rewards = Filter.CountIf(activityInfo.task_info, F.Get("state"):Eq(F.V(ActivityTaskState.ActivityTaskStateCompleted)))
  return 0 < rewards
end

-- Original source @DailyMatch.lua, lines 46-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetDisplayedProgress]
DailyMatch.GetDisplayedProgress = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return 0, 0
  end
  local progress = Filter.CountIf(activityInfo.task_info, F.Get("state"):GreaterEq(F.V(ActivityTaskState.ActivityTaskStateCompleted)))
  local total = #activityInfo.task_info
  return progress, total
end

-- Original source @DailyMatch.lua, lines 56-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetUnlockedDays]
DailyMatch.GetUnlockedDays = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return 0
  end
  local unlocked = Filter.CountIf(activityInfo.task_info, F.Get("state"):GreaterEq(F.V(ActivityTaskState.ActivityTaskStateAccepted)))
  local days = activityInfo.return_info.login_day_num or 0
  return unlocked > days and unlocked or days
end

-- Original source @DailyMatch.lua, lines 65-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:IsFinished]
DailyMatch.IsFinished = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return true
  end
  for _, task in pairs(activityInfo.task_info) do
    if task.state ~= ActivityTaskState.ActivityTaskStateRewarded then
      return false
    end
  end
  return true
end

-- Original source @DailyMatch.lua, lines 77-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetLastPopupTime]
DailyMatch.GetLastPopupTime = function(self)
  local data = self:GetJsonStorage()
  local t = data.DailyMatchLastPopupTime[self:GetArmedForceMode()] or 0
  return t
end

-- Original source @DailyMatch.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:SetLastPopupTime]
DailyMatch.SetLastPopupTime = function(self, time)
  time = time or Facade.ClockManager:GetLocalTimestamp()
  local data = self:GetJsonStorage()
  data.DailyMatchLastPopupTime[self:GetArmedForceMode()] = time
  self:SetJsonStorage(data)
end

-- Original source @DailyMatch.lua, lines 91-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:SetBuffReceived]
DailyMatch.SetBuffReceived = function(self, bReceived)
  local data = self:GetJsonStorage()
  data.DailyMatchMPBuffReceiveExpireTime = bReceived and Module.PlayerReturn:GetExpireTime() or 0
  self:SetJsonStorage(data)
end

-- Original source @DailyMatch.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:IsBuffReceived]
DailyMatch.IsBuffReceived = function(self)
  local data = self:GetJsonStorage()
  return data.DailyMatchMPBuffReceiveExpireTime == Module.PlayerReturn:GetExpireTime()
end

-- Original source @DailyMatch.lua, lines 102-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:GetMPBuffState]
DailyMatch.GetMPBuffState = function(self)
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
    return 0, 0
  end
  local doubleExpRights = Server.CollectionServer:GetBattleConsumeChangeByFunctionId(CollectionFunctionalType.CollectionFunctional_MPExp)
  local doubleMeritsRights = Server.CollectionServer:GetBattleConsumeChangeByFunctionId(CollectionFunctionalType.CollectionFunctional_MPScore)
  doubleExpRights = (doubleExpRights or {newCurCount = 0}).newCurCount
  doubleMeritsRights = (doubleMeritsRights or {newCurCount = 0}).newCurCount
  return doubleExpRights and 0 < doubleExpRights and doubleExpRights or 0, doubleMeritsRights and 0 < doubleMeritsRights and doubleMeritsRights or 0
end

-- Original source @DailyMatch.lua, lines 115-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.DailyMatch][string:UpdateMainPageButton]
DailyMatch.UpdateMainPageButton = function(self, wtMainPanel)
  local doubleExperience = wtMainPanel:Wnd("PlatformPaddingBox_8", UIWidgetBase)
  local doubleMerits = wtMainPanel:Wnd("DFCanvasPanel_3", UIWidgetBase)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo or Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
    doubleExperience:Collapsed()
    doubleMerits:Collapsed()
  end
  doubleExperience:Collapsed()
  doubleMerits:Collapsed()
  if not self:IsBuffReceived() then
    return
  end
  local doubleExpRights, doubleMeritsRights = self:GetMPBuffState()
  if 0 < doubleExpRights and activityInfo.return_info.tdm_use_double_exp_card_num < 3 then
    doubleExperience:SelfHitTestInvisible()
  else
    doubleExperience:Collapsed()
  end
  if 0 < doubleMeritsRights and 3 > activityInfo.return_info.tdm_use_double_score_card_num then
    doubleMerits:SelfHitTestInvisible()
  else
    doubleMerits:Collapsed()
  end
end

return DailyMatch
