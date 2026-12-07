-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn
-- Debug sources: @SignIn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SignIn = {}

-- Original source @SignIn.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:GetType]
SignIn.GetType = function(self)
  return ReturnActivityType.ReturnActivityTypeAttend
end

-- Original source @SignIn.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:GetVOEventNameWhenFirstEnter]
SignIn.GetVOEventNameWhenFirstEnter = function(self)
  return "Voice_Return_Radio_2"
end

-- Original source @SignIn.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:GetSubPanelNavID]
SignIn.GetSubPanelNavID = function(self)
  return UIName2ID.PlayerReturnSignInPanel
end

-- Original source @SignIn.lua, lines 25-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:GetRedDotState]
SignIn.GetRedDotState = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo or not activityInfo.attend_info then
    return false
  end
  return Filter.AnyMatch(activityInfo.attend_info.states, function(v)
    return v.state == 1
  end)
end

-- Original source @SignIn.lua, lines 32-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:GetDisplayedProgress]
SignIn.GetDisplayedProgress = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo or not activityInfo.attend_info then
    return 0, 0
  end
  local total = #activityInfo.attend_info.states
  local progress = Filter.CountIf(activityInfo.attend_info.states, function(v)
    return v.state == 2
  end)
  return progress, total
end

-- Original source @SignIn.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:IsFinished]
SignIn.IsFinished = function(self)
  local progress, total = self:GetDisplayedProgress()
  return progress == total
end

-- Original source @SignIn.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:GetSignInCount]
SignIn.GetSignInCount = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo or not activityInfo.attend_info then
    return 0
  end
  local progress = Filter.CountIf(activityInfo.attend_info.states, function(v)
    return v.state >= 1
  end)
  return progress
end

-- Original source @SignIn.lua, lines 55-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:GetPopupDay]
SignIn.GetPopupDay = function(self)
  local activityInfo = self:GetActivityInfo()
  if not activityInfo then
    return -1
  end
  for day = 7, 1, -1 do
    if activityInfo.attend_info.states[day].state == 1 then
      return day
    end
  end
  return -1
end

-- Original source @SignIn.lua, lines 68-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:CheckAndPlayVOFirstDayPopup]
SignIn.CheckAndPlayVOFirstDayPopup = function(self)
  local eventName = "Voice_Return_Radio_1"
  local data = self:GetJsonStorage()
  if data.PlayerReturnVOPlayed[self:GetArmedForceMode()] and data.PlayerReturnVOPlayed[self:GetArmedForceMode()][self:GetType()] == Module.PlayerReturn:GetExpireTime() then
    return
  else
    data.PlayerReturnVOPlayed[self:GetArmedForceMode()] = data.PlayerReturnVOPlayed[self:GetArmedForceMode()] or {}
    data.PlayerReturnVOPlayed[self:GetArmedForceMode()][self:GetType()] = Module.PlayerReturn:GetExpireTime()
    self:SetJsonStorage(data)
    if self:GetVOEventNameWhenFirstEnter() then
      Facade.SoundManager:PlayUIAudioEvent(eventName)
    end
  end
end

-- Original source @SignIn.lua, lines 86-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:GetLastPopupTime]
SignIn.GetLastPopupTime = function(self)
  local data = self:GetJsonStorage()
  local t = data.LobbyPopupLastShownDate[self:GetArmedForceMode()] or 0
  return t
end

-- Original source @SignIn.lua, lines 92-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:HasShownLobbyPopupToday]
SignIn.HasShownLobbyPopupToday = function(self)
  local data = self:GetJsonStorage()
  if data.LobbyPopupLastShownDate[self:GetArmedForceMode()] then
    local lastShownTime = data.LobbyPopupLastShownDate[self:GetArmedForceMode()]
    local tNow = Facade.ClockManager:GetLocalTimestamp()
    local eventDay = (tNow - Module.PlayerReturn.EVENT_REFRESH_TIME_IN_DAY) // Module.PlayerReturn.SECONDS_IN_DAY
    local lastShownDay = (lastShownTime - Module.PlayerReturn.EVENT_REFRESH_TIME_IN_DAY) // Module.PlayerReturn.SECONDS_IN_DAY
    return eventDay == lastShownDay
  else
    return false
  end
end

-- Original source @SignIn.lua, lines 108-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:SetLastPopupTime]
SignIn.SetLastPopupTime = function(self, time)
  local data = self:GetJsonStorage()
  data.LobbyPopupLastShownDate[self:GetArmedForceMode()] = time
  self:SetJsonStorage(data)
end

-- Original source @SignIn.lua, lines 114-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:UpdateMainPageButton]
SignIn.UpdateMainPageButton = function(self, wtMainPanel)
  local notFinish1 = wtMainPanel:Wnd("DFImage_NotFinish_01", UIWidgetBase)
  local notFinish2 = wtMainPanel:Wnd("DFImage_NotFinish_02", UIWidgetBase)
  local Finish = wtMainPanel:Wnd("DFImage_Finish", UIWidgetBase)
  if self:GetSignInCount() == 7 then
    Finish:SelfHitTestInvisible()
    notFinish1:Collapsed()
    notFinish2:Collapsed()
  else
    Finish:Collapsed()
    notFinish1:SelfHitTestInvisible()
    notFinish2:SelfHitTestInvisible()
  end
end

-- Original source @SignIn.lua, lines 130-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:IsIntroVideoPlayed]
SignIn.IsIntroVideoPlayed = function(self)
  local data = self:GetJsonStorage()
  if tonumber(data.IntroVideoPlayed) == Module.PlayerReturn:GetExpireTime() then
    return true
  end
  return false
end

-- Original source @SignIn.lua, lines 139-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.SignIn][string:SetIntroVideoPlayed]
SignIn.SetIntroVideoPlayed = function(self, bPlayed)
  if bPlayed == nil then
    bPlayed = true
  end
  local data = self:GetJsonStorage()
  data.IntroVideoPlayed = Module.PlayerReturn:GetExpireTime()
  self:SetJsonStorage(data)
end

return SignIn
