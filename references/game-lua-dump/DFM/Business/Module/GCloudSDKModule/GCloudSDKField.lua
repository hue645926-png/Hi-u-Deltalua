-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.GCloudSDKField
-- Debug sources: @GCloudSDKField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GCloudSDKField = {}

-- Original source @GCloudSDKField.lua, lines 15-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:Ctor]
GCloudSDKField.Ctor = function(self)
  self._watermarkHandle = nil
  self._cachedAnnouncementData = nil
  self._isCN = true
  self.preCompilePSOBegin = false
  self.secretPreCompilePSOBegin = false
  self._curTipView = nil
  self._urlOpeningState = false
  self._scheduleID = nil
  self._scheduleCallback = nil
  self._muteGameBGM = false
  self._savedVolumeMusic = nil
end

-- Original source @GCloudSDKField.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetIsGCloudSDKVar]
GCloudSDKField.SetIsGCloudSDKVar = function(self, bGCloudSDKVar)
end

-- Original source @GCloudSDKField.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetMainPanel]
GCloudSDKField.SetMainPanel = function(self, mainPanel)
end

-- Original source @GCloudSDKField.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:OnDeclareField]
GCloudSDKField.OnDeclareField = function(self)
  self:AddLuaEvent(Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback, self._OnGCloudSDKWebBrowserCallback, self)
  self:AddLuaEvent(Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose, self._OnSDKWebBrowserClose, self)
end

-- Original source @GCloudSDKField.lua, lines 66-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:OnClearField]
GCloudSDKField.OnClearField = function(self)
  self._watermarkHandle = nil
  self:RemoveAllLuaEvent()
end

-- Original source @GCloudSDKField.lua, lines 72-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:OnDestroyField]
GCloudSDKField.OnDestroyField = function(self)
end

-- Original source @GCloudSDKField.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetWatermarkHandle]
GCloudSDKField.SetWatermarkHandle = function(self, watermarkHandle)
  self._watermarkHandle = watermarkHandle
end

-- Original source @GCloudSDKField.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetWatermarkHandle]
GCloudSDKField.GetWatermarkHandle = function(self)
  return self._watermarkHandle
end

-- Original source @GCloudSDKField.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetDebugInfoHandle]
GCloudSDKField.SetDebugInfoHandle = function(self, debugInfoHandle)
  self._debugInfoHandle = debugInfoHandle
end

-- Original source @GCloudSDKField.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetDeBugInfoHandle]
GCloudSDKField.GetDeBugInfoHandle = function(self)
  return self._debugInfoHandle
end

-- Original source @GCloudSDKField.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetAnnounceData]
GCloudSDKField.SetAnnounceData = function(self, announceData)
  self._cachedAnnouncementData = announceData
end

-- Original source @GCloudSDKField.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetAnnounceData]
GCloudSDKField.GetAnnounceData = function(self)
  return self._cachedAnnouncementData
end

-- Original source @GCloudSDKField.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetAnnounceUpdateTips]
GCloudSDKField.SetAnnounceUpdateTips = function(self, announceUpdateTips)
  self._announceUpdateTips = announceUpdateTips
end

-- Original source @GCloudSDKField.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetAnnounceUpdateTips]
GCloudSDKField.GetAnnounceUpdateTips = function(self)
  return self._announceUpdateTips
end

-- Original source @GCloudSDKField.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:InitIsCN]
GCloudSDKField.InitIsCN = function(self)
  self._isCN = IsBuildRegionCN()
end

-- Original source @GCloudSDKField.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:IsCN]
GCloudSDKField.IsCN = function(self)
  return self._isCN
end

-- Original source @GCloudSDKField.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetPreCompilePSOBegin]
GCloudSDKField.SetPreCompilePSOBegin = function(self, bIsBegin)
  self.preCompilePSOBegin = bIsBegin
end

-- Original source @GCloudSDKField.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetPreCompilePSOBegin]
GCloudSDKField.GetPreCompilePSOBegin = function(self)
  return self.preCompilePSOBegin
end

-- Original source @GCloudSDKField.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetSecretPreCompilePSOBegin]
GCloudSDKField.SetSecretPreCompilePSOBegin = function(self, bIsBegin)
  self.secretPreCompilePSOBegin = bIsBegin
end

-- Original source @GCloudSDKField.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetSecretPreCompilePSOBegin]
GCloudSDKField.GetSecretPreCompilePSOBegin = function(self)
  return self.secretPreCompilePSOBegin
end

-- Original source @GCloudSDKField.lua, lines 133-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetCurTipView]
GCloudSDKField.SetCurTipView = function(self, newTipView)
  loginfo("Add Cur TipView!")
  self._curTipView = newTipView
end

-- Original source @GCloudSDKField.lua, lines 138-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:ClearTipView]
GCloudSDKField.ClearTipView = function(self)
  logwarning("Clear Tip View!")
  self._curTipView = nil
end

-- Original source @GCloudSDKField.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetKoreaContentWarningHandle]
GCloudSDKField.SetKoreaContentWarningHandle = function(self, Handle)
  self._koreaContentWarningHandle = Handle
end

-- Original source @GCloudSDKField.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetKoreaContentWarningHandle]
GCloudSDKField.GetKoreaContentWarningHandle = function(self)
  return self._koreaContentWarningHandle
end

-- Original source @GCloudSDKField.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetJapanContentWarningHandle]
GCloudSDKField.SetJapanContentWarningHandle = function(self, Handle)
  self._JapanContentWarningHandle = Handle
end

-- Original source @GCloudSDKField.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetJapanContentWarningHandle]
GCloudSDKField.GetJapanContentWarningHandle = function(self)
  return self._JapanContentWarningHandle
end

-- Original source @GCloudSDKField.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetKoreaTimeBannerHandle]
GCloudSDKField.SetKoreaTimeBannerHandle = function(self, Handle)
  self._koreaTimeBannerHandle = Handle
end

-- Original source @GCloudSDKField.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetKoreaTimeBannerHandle]
GCloudSDKField.GetKoreaTimeBannerHandle = function(self)
  return self._koreaTimeBannerHandle
end

-- Original source @GCloudSDKField.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetVietnamContentWarningHandle]
GCloudSDKField.SetVietnamContentWarningHandle = function(self, Handle)
  self._VietnamContentWarningHandle = Handle
end

-- Original source @GCloudSDKField.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetVietnamContentWarningHandle]
GCloudSDKField.GetVietnamContentWarningHandle = function(self)
  return self._VietnamContentWarningHandle
end

-- Original source @GCloudSDKField.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetLoginTime]
GCloudSDKField.SetLoginTime = function(self, loginTime)
  self._loginTime = loginTime
end

-- Original source @GCloudSDKField.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetLoginTime]
GCloudSDKField.GetLoginTime = function(self)
  return self._loginTime
end

-- Original source @GCloudSDKField.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetGameHour]
GCloudSDKField.SetGameHour = function(self, gameHour)
  self._gameHour = gameHour
end

-- Original source @GCloudSDKField.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetGameHour]
GCloudSDKField.GetGameHour = function(self)
  return self._gameHour
end

-- Original source @GCloudSDKField.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetTimerForBanner]
GCloudSDKField.SetTimerForBanner = function(self, timerHandler)
  self._bannerTimerHandler = timerHandler
end

-- Original source @GCloudSDKField.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetTimerForBanner]
GCloudSDKField.GetTimerForBanner = function(self)
  return self._bannerTimerHandler
end

-- Original source @GCloudSDKField.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetSDKWebBrowserPanel]
GCloudSDKField.SetSDKWebBrowserPanel = function(self, sdkWebBrowserPanel)
  self._sdkWebBrowserPanel = sdkWebBrowserPanel
end

-- Original source @GCloudSDKField.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetSDKWebBrowserPanel]
GCloudSDKField.GetSDKWebBrowserPanel = function(self)
  return self._sdkWebBrowserPanel
end

-- Original source @GCloudSDKField.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetOpenAppStoreFlag]
GCloudSDKField.SetOpenAppStoreFlag = function(self, flag)
  self._bOpenAppStore = flag
end

-- Original source @GCloudSDKField.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetOpenAppStoreFlag]
GCloudSDKField.GetOpenAppStoreFlag = function(self)
  return self._bOpenAppStore
end

-- Original source @GCloudSDKField.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetOpenAppStoreTriggerType]
GCloudSDKField.SetOpenAppStoreTriggerType = function(self, triggerType)
  self._triggerType = triggerType
end

-- Original source @GCloudSDKField.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetOpenAppStoreTriggerType]
GCloudSDKField.GetOpenAppStoreTriggerType = function(self)
  return self._triggerType
end

-- Original source @GCloudSDKField.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetTraceID]
GCloudSDKField.GetTraceID = function(self)
  return self.traceID
end

-- Original source @GCloudSDKField.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetTraceID]
GCloudSDKField.SetTraceID = function(self, newID)
  self.traceID = newID
end

-- Original source @GCloudSDKField.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetVNContentWarningFlag]
GCloudSDKField.GetVNContentWarningFlag = function(self)
  return self.bShowVNContentWarningFlag
end

-- Original source @GCloudSDKField.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetVNContentWarningFlag]
GCloudSDKField.SetVNContentWarningFlag = function(self, flag)
  self.bShowVNContentWarningFlag = flag
end

-- Original source @GCloudSDKField.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetScheduleID]
GCloudSDKField.GetScheduleID = function(self)
  return self._scheduleID
end

-- Original source @GCloudSDKField.lua, lines 246-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetScheduleID]
GCloudSDKField.SetScheduleID = function(self, scheduleID)
  self._scheduleID = scheduleID
end

-- Original source @GCloudSDKField.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetScheduleCallback]
GCloudSDKField.GetScheduleCallback = function(self)
  return self._scheduleCallback
end

-- Original source @GCloudSDKField.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetScheduleCallback]
GCloudSDKField.SetScheduleCallback = function(self, callback)
  self._scheduleCallback = callback
end

-- Original source @GCloudSDKField.lua, lines 264-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:_OnGCloudSDKWebBrowserCallback]
GCloudSDKField.OnGCloudSDKWebBrowserCallback = function(self, type, jsonData)
  loginfo("GCloudSDKField:_OnGCloudSDKWebBrowserCallback url:%s, data:%s", type, jsonData)
  if type == 100 then
    self:SetWebBrowserOpengingState(false)
  end
end

-- Original source @GCloudSDKField.lua, lines 272-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:_OnSDKWebBrowserClose]
GCloudSDKField.OnSDKWebBrowserClose = function(self)
  loginfo("GCloudSDKField:_OnSDKWebBrowserClose")
  self:SetWebBrowserOpengingState(false)
end

-- Original source @GCloudSDKField.lua, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetMuteGameBGM]
GCloudSDKField.SetMuteGameBGM = function(self, muteGameBGM)
  self._muteGameBGM = muteGameBGM
end

-- Original source @GCloudSDKField.lua, lines 285-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetWebBrowserOpengingState]
GCloudSDKField.SetWebBrowserOpengingState = function(self, openingState)
  self._bIsWebBrowserOpening = openingState
  if openingState then
    if self._muteGameBGM then
      self._savedVolumeMusic = Module.SystemSetting:GetVolumeMusic()
      Module.SystemSetting:ProcessVolumeMusic_temp(0)
    end
  elseif self._muteGameBGM and self._savedVolumeMusic then
    Module.SystemSetting:ProcessVolumeMusic_temp(self._savedVolumeMusic)
    self._savedVolumeMusic = nil
    self._muteGameBGM = false
  end
  if self._scheduleID ~= nil then
    if openingState then
      Server.ShopServer:SendTournamentWatchActionReq(self._scheduleID, 0, self._scheduleCallback)
    else
      Server.ShopServer:SendTournamentWatchActionReq(self._scheduleID, 1, self._scheduleCallback)
      self._scheduleID = nil
      self._scheduleCallback = nil
    end
  end
end

-- Original source @GCloudSDKField.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetWebBrowserOpengingState]
GCloudSDKField.GetWebBrowserOpengingState = function(self)
  return self._bIsWebBrowserOpening
end

-- Original source @GCloudSDKField.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:SetOnlineDurationAlertHandle]
GCloudSDKField.SetOnlineDurationAlertHandle = function(self, handle)
  self._onlineDurationAlertHandle = handle
end

-- Original source @GCloudSDKField.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKField][string:GetOnlineDurationAlertHandle]
GCloudSDKField.GetOnlineDurationAlertHandle = function(self)
  return self._onlineDurationAlertHandle
end

return GCloudSDKField
