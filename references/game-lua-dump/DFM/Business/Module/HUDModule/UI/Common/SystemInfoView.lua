-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.Common.SystemInfoView
-- Debug sources: @SystemInfoView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemInfoView = {}

-- Original source @SystemInfoView.lua, lines 13-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:Ctor]
SystemInfoView.Ctor = function(self)
  logwarning("[SystemInfoView][Ctor]...")
  self._wtBatteryBox = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._wtBatteryBar = self:Wnd("wtBatteryBar", UIProgressBar)
  self._wtLatencyBox = self:Wnd("DFSizeBox_0", UIWidgetBase)
  self._wtLatencyText = self:Wnd("wtLatencyText", UITextBlock)
  self._wtMatchInfoText = self:Wnd("wtMatchInfoText", UITextBlock)
  self._wtSignalImg = self:Wnd("wtSignalImg", UIImage)
  self._wtBatteryImg = self:Wnd("wtBatteryImg", UIImage)
  self._wtChargeImg = self:Wnd("DFImage_98", UIImage)
  self._updateTimer = nil
  self._lastNetLevel = 0
  self._times = 0
  self.Icons = {
    "PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_TipsRes_icon_0001.HUD_TipsRes_icon_0001'",
    "PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_TipsRes_icon_0002.HUD_TipsRes_icon_0002'",
    "PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_TipsRes_icon_0003.HUD_TipsRes_icon_0003'"
  }
  self.WifiIcon = {
    "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Wifi_01.Common_De_Wifi_01'",
    "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Wifi_02.Common_De_Wifi_02'",
    "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Wifi_03.Common_De_Wifi_03'"
  }
  self._wtDFHorizontalBox_0 = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
end

-- Original source @SystemInfoView.lua, lines 51-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:OnShow]
SystemInfoView.OnShow = function(self)
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  local bShowPowerAndSignal = (Facade.GameFlowManager:CheckMainFlowSOL(gameflow) or gameflow == EGameFlowStageType.Lobby or gameflow == EGameFlowStageType.ModeHall) and IsMobile()
  self:EnablePowerAndSignal(bShowPowerAndSignal)
  if bShowPowerAndSignal or IsHD() then
    self._updateTimer = Timer:NewIns(10, 0)
    self._updateTimer:AddListener(self._Update, self)
    self._updateTimer:Start(true)
    self:_Update()
  end
  self:_SetMatchInfo()
  self:AddLuaEvent(Module.Share.Config.Events.evtShareBeforeScreenshot, self.OnShareBeforeScreenshot, self)
  self:AddLuaEvent(Module.Share.Config.Events.evtShareAfterScreenshot, self.OnShareAfterScreenshot, self)
  self:AddLuaEvent(Module.Share.Config.Events.evtShareFlowFinish, self.OnShareFlowFinish, self)
end

-- Original source @SystemInfoView.lua, lines 73-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:EnablePowerAndSignal]
SystemInfoView.EnablePowerAndSignal = function(self, bShowPowerAndSignal)
  if bShowPowerAndSignal then
    self._wtBatteryBox:Visible()
    self._wtLatencyBox:Visible()
    self._wtBatteryBar:Visible()
    self._wtLatencyText:Visible()
    self._wtSignalImg:Visible()
    self._wtBatteryImg:Visible()
  else
    self._wtBatteryBox:Collapsed()
    self._wtLatencyBox:Collapsed()
    self._wtBatteryBar:Collapsed()
    self._wtLatencyText:Collapsed()
    self._wtSignalImg:Collapsed()
    self._wtBatteryImg:Collapsed()
    self._wtChargeImg:Collapsed()
  end
end

-- Original source @SystemInfoView.lua, lines 92-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:_Update]
SystemInfoView.Update = function(self)
  if FPlatformMisc == nil then
    logerror("[SystemInfoView][Update] FPlatformMisc is nil")
    return
  end
  self:_SetLaency()
  self:_SetBatteryType()
  self:_ReportTlog()
  self:_SetMatchInfo()
end

-- Original source @SystemInfoView.lua, lines 103-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:OnHide]
SystemInfoView.OnHide = function(self)
  self:_Cleanup()
  self:RemoveLuaEvent(Module.Share.Config.Events.evtShareBeforeScreenshot)
  self:RemoveLuaEvent(Module.Share.Config.Events.evtShareAfterScreenshot)
  self:RemoveLuaEvent(Module.Share.Config.Events.evtShareFlowFinish)
end

-- Original source @SystemInfoView.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:OnClose]
SystemInfoView.OnClose = function(self)
  self:_Cleanup()
end

-- Original source @SystemInfoView.lua, lines 115-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:_Cleanup]
SystemInfoView.Cleanup = function(self)
  if self._updateTimer ~= nil and not self._updateTimer:IsRelease() then
    self._updateTimer:Stop()
    self._updateTimer:Release()
    self._updateTimer = nil
  end
end

-- Original source @SystemInfoView.lua, lines 123-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:_SetBatteryType]
SystemInfoView.SetBatteryType = function(self)
  if FPlatformMisc.IsRunningOnBattery() or IsMobile() then
    self.IsLowPower = FPlatformMisc.IsInLowPowerMode()
    local level = FPlatformMisc.GetBatteryLevel()
    loginfo("[SystemInfoView][SetBatteryType] batteryLevel and lowPower is ", level, self.IsLowPower)
    if 0 <= level and level <= 100 then
      self._wtBatteryBar:SetPercent(level / 100)
    end
    local state = ULuaExtension.IsMobileCharging()
    logerror("[SystemInfoView][SetBatteryType] batteryState is ", state)
    if state then
      self._wtChargeImg:Visible()
    else
      self._wtChargeImg:Collapsed()
    end
  else
    loginfo("[SystemInfoView][SetBatteryType] no battery")
    self.IsLowPower = false
    self._wtBatteryBar:SetPercent(1)
  end
  if self.IsLowPower then
    self._wtBatteryImg:SetColorAndOpacity(FLinearColor("#B90707FF"))
    self._wtBatteryBar:SetFillColorAndOpacity(FLinearColor("#B90707FF"))
  else
    self._wtBatteryImg:SetColorAndOpacity(FLinearColor("#D2D4D466"))
    self._wtBatteryBar:SetFillColorAndOpacity(FLinearColor("#D2D4D466"))
  end
end

-- Original source @SystemInfoView.lua, lines 153-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:_SetLaency]
SystemInfoView.SetLaency = function(self)
  local networkLevel, realPing = Module.NetworkBusiness:GetCurrentNetworkStatus()
  local xy_NetworkLevel, xy_RealPing = Module.NetworkBusiness:GetCurrentNetworkStatusXunYou()
  if xy_NetworkLevel == 3 then
    Module.NetworkBusiness:AutoShowXunYouSpeedTips()
  end
  self._lastNetLevel = xy_NetworkLevel
  self._lastRealPing = xy_RealPing
  self.IsLowSignal = 2 < networkLevel
  loginfo("[SystemInfoView][SetLaency] latency , realPing and networkLevel is ", latency, realPing, networkLevel)
  self._wtLatencyText:SetText(string.format(HudConfig.Loc.LatencyText, tostring(realPing)))
  local iconOffset = setdefault(networkLevel, 0)
  if FPlatformMisc.HasActiveWiFiConnection() then
    loginfo("[SystemInfoView][SetLaency] switch to wifi")
    self._wtSignalImg:AsyncSetImagePath(self.WifiIcon[iconOffset], false)
  else
    loginfo("[SystemInfoView][SetLaency] switch to data or other")
    self._wtSignalImg:AsyncSetImagePath(self.Icons[iconOffset], false)
  end
end

-- Original source @SystemInfoView.lua, lines 177-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:_SetMatchInfo]
SystemInfoView.SetMatchInfo = function(self)
  self._wtMatchInfoText:Visible()
  local playerIdStr = Module.RoleInfo:GOpenIdEncryption(Server.AccountServer:GetPlayerIdStr())
  local roomId = Server.RoomServer:GetRoomId()
  local dsRoomId = Server.MatchServer:GetDsRoomId()
  local playerInfoStr = string.format("%s UID:%s_%s", AppSettingUtil.GetRegionCode(), playerIdStr, self:GetCurrentFormattedServerTime())
  logerror("[SystemInfoView][SetMatchInfo] playerIdStr|roomId|dsRoomId:", playerIdStr, roomId, dsRoomId)
  self._wtMatchInfoText:SetText(playerInfoStr)
end

-- Original source @SystemInfoView.lua, lines 187-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:GetCurrentFormattedServerTime]
SystemInfoView.GetCurrentFormattedServerTime = function(self)
  local ServerTime = Facade.ClockManager:GetServerTimestamp()
  local ShowTime = ""
  if REGION_CN then
    ShowTime = os.date("%Y%m%d%H%M", ServerTime)
  else
    ShowTime = os.date("!%Y%m%d%H%M", ServerTime)
  end
  return ShowTime
end

-- Original source @SystemInfoView.lua, lines 198-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:_ReportTlog]
SystemInfoView.ReportTlog = function(self)
  if Module.NetworkBusiness:GetNeedReportXunYouState() == true then
    logerror("[SystemInfoView][ReportTlog] need report xunyou tlog")
    self._times = self._times + 1
    if self._times == 3 then
      logerror("[SystemInfoView][ReportTlog] need report xunyou tlog now")
      Module.NetworkBusiness:ReportXunYouTLog()
      self._times = 0
    end
  end
end

-- Original source @SystemInfoView.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:OnShareBeforeScreenshot]
SystemInfoView.OnShareBeforeScreenshot = function(self)
  self._wtDFHorizontalBox_0:Collapsed()
end

-- Original source @SystemInfoView.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Common.SystemInfoView][string:OnShareFlowFinish]
SystemInfoView.OnShareFlowFinish = function(self)
  self._wtDFHorizontalBox_0:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

return SystemInfoView
