-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.UI.CommonUI.ActivityTaskRefreshTime
-- Debug source: @ActivityTaskRefreshTime.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/UI/CommonUI/ActivityTaskRefreshTime.lua
-- Native chunk: module_bytecode/000160_ActivityTaskRefreshTime.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local ActivityTaskRefreshTime = ui("ActivityTaskRefreshTime")
local ActivityLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLogic")
local ActivityConfig = Module.Activity.Config

function ActivityTaskRefreshTime:Ctor()
  self._activityID = 0
  self._wtTimePanel = self:Wnd("DFCanvasPanel_179", UIWidgetBase)
  self._wtTimeTitle = self:Wnd("DFTextBlock_142", UITextBlock)
  self._wtTimeTxt = self:Wnd("DFTextBlock", UITextBlock)
end

function ActivityTaskRefreshTime:OnHideBegin()
  Timer.FastRemoveObjTimer(self)
end

function ActivityTaskRefreshTime:_UpdateTimeText(time)
  if ActivityLogic.RemoveObjTimerByWidget(self, self._wtTimeTxt) then
    return
  end
  local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(time)
  local text = ""
  if 0 < day then
    text = string.format(ActivityConfig.Loc.TaskRefreshTimeDay, day, hour)
  elseif 0 < hour then
    text = string.format(ActivityConfig.Loc.TaskRefreshTimeHour, hour, min)
  elseif 0 < min then
    text = string.format(ActivityConfig.Loc.TaskRefreshTimeMinute, min, sec)
  elseif 0 < sec then
    text = string.format(ActivityConfig.Loc.TaskRefreshTimeSecond, sec)
  end
  self._wtTimeTxt:SetText(text)
end

function ActivityTaskRefreshTime:_OnActivateTimer(time)
  if 0 < time then
    self._wtTimePanel:SelfHitTestInvisible()
    self:_UpdateTimeText(time)
    Timer.FastAddObjTimer(self, 1, 0, self.Update)
    self:Update()
  else
    self._wtTimePanel:Collapsed()
  end
end

function ActivityTaskRefreshTime:Update()
  local time = self._activityInfo.next_refresh_time - Facade.ClockManager:GetLocalTimestamp()
  if 0 <= time then
    self:_UpdateTimeText(time)
  else
    Timer.FastRemoveObjTimer(self)
    Server.ActivityServer:InitSingleActivityInfo(self._activityID)
  end
end

function ActivityTaskRefreshTime:_OnSetBatchTextStyle(bLast)
  if bLast then
    self:SetTitleContent(ActivityConfig.Loc.NoMoreRefresh)
    self:SetTxtVisible(false)
  else
    self:SetTitleContent(ActivityConfig.Loc.DistanceFromNextRefresh)
    self:SetTxtVisible(true)
  end
end

function ActivityTaskRefreshTime:_OnSetWidgetVisible(widget, bShow)
  if bShow then
    widget:SelfHitTestInvisible()
  else
    widget:Collapsed()
  end
end

function ActivityTaskRefreshTime:ActivateCountDownTimer(activityID)
  self._activityID = activityID
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityID)
  if activityInfo == nil then
    return
  end
  self._activityInfo = activityInfo
  local bLast = self._activityInfo.task_info and self._activityInfo.task_info[1] and self._activityInfo.task_info[1].is_last_sequence
  self:_OnSetBatchTextStyle(bLast)
  if not bLast then
    local time = activityInfo.next_refresh_time - Facade.ClockManager:GetLocalTimestamp()
    self:_OnActivateTimer(time)
  end
end

function ActivityTaskRefreshTime:SetPanelVisible(bShow)
  self:_OnSetWidgetVisible(self._wtTimePanel, bShow)
end

function ActivityTaskRefreshTime:SetTxtVisible(bShow)
  self:_OnSetWidgetVisible(self._wtTimeTxt, bShow)
end

function ActivityTaskRefreshTime:SetTitleVisible(bShow)
  self:_OnSetWidgetVisible(self._wtTimeTitle, bShow)
end

function ActivityTaskRefreshTime:SetTitleContent(textStr)
  self._wtTimeTitle:SetText(tostring(textStr))
end

function ActivityTaskRefreshTime:SetTimeContent(textStr)
  self._wtTimeTxt:SetText(textStr)
end

return ActivityTaskRefreshTime
