-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.LiveRadioServer
-- Debug sources: @LiveRadioServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiveRadioServer = {}

-- Original source @LiveRadioServer.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:Ctor]
LiveRadioServer.Ctor = function(self)
end

-- Original source @LiveRadioServer.lua, lines 34-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnInitServer]
LiveRadioServer.OnInitServer = function(self)
  self.evtOnLiveRadioConfigChange = LuaEvent:NewIns("evtOnLiveRadioConfigChange")
  self._csLiveGetConfigReq = pb.CSLiveGetConfigReq:New()
  self._liveRadioConfig = {}
  self.evtOnH5LiveGetContestInfo = LuaEvent:NewIns("evtOnH5LiveGetContestInfo")
  self.evtOnH5UpdateRedDot = LuaEvent:NewIns("evtOnH5UpdateRedDot")
  self._csH5LiveSaveClickTime = pb.CSLiveSaveClickTimeReq:New()
  self._csH5LiveGetClickTime = pb.CSLiveGetClickTimeReq:New()
  self._H5LiveGetContestInfo = {}
end

-- Original source @LiveRadioServer.lua, lines 48-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnDestroyServer]
LiveRadioServer.OnDestroyServer = function(self)
  self._liveRadioConfig = nil
  self._csLiveGetConfigReq = nil
  self.evtOnLiveRadioConfigChange = nil
  self.evtOnH5LiveGetContestInfo = nil
  self.evtOnH5UpdateRedDot = nil
  self._csH5LiveSaveClickTime = nil
  self._csH5LiveGetClickTime = nil
  self._H5LiveGetContestInfo = nil
end

-- Original source @LiveRadioServer.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnGameFlowChangeEnter]
LiveRadioServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall and self.evtOnLiveRadioConfigChange then
    self.evtOnLiveRadioConfigChange:Invoke(self._liveRadioConfig)
  end
end

-- Original source @LiveRadioServer.lua, lines 71-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:ReqLiveRadioConfig]
LiveRadioServer.ReqLiveRadioConfig = function(self)
  if self._csLiveGetConfigReq then
    self._csLiveGetConfigReq:Request(function(res)
      self:OnResLiveRadioConfig(res)
    end)
  end
end

-- Original source @LiveRadioServer.lua, lines 81-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnResLiveRadioConfig]
LiveRadioServer.OnResLiveRadioConfig = function(self, res)
  if res then
    self._liveRadioConfig = res
    if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.LoginToModeHall and self.evtOnLiveRadioConfigChange then
      self.evtOnLiveRadioConfigChange:Invoke(self._liveRadioConfig)
    end
  end
end

-- Original source @LiveRadioServer.lua, lines 96-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnCSLiveButtonReportReq]
LiveRadioServer.OnCSLiveButtonReportReq = function(self, stream_id, radio_type_id, id)
  local liveRadioButtonFlow = pb.LiveRadioButtonFlow:New()
  if liveRadioButtonFlow then
    liveRadioButtonFlow.StreamID = stream_id
    liveRadioButtonFlow.RadioTypeID = radio_type_id
    liveRadioButtonFlow.ID = id
    LogAnalysisTool.AddTglog(liveRadioButtonFlow)
  end
end

-- Original source @LiveRadioServer.lua, lines 109-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnCSLiveExternalLinkReportReq]
LiveRadioServer.OnCSLiveExternalLinkReportReq = function(self, stream_id, id)
  local liveRadioExternalLinkFlow = pb.LiveRadioExternalLinkFlow:New()
  if liveRadioExternalLinkFlow then
    liveRadioExternalLinkFlow.StreamID = stream_id
    liveRadioExternalLinkFlow.ID = id
    LogAnalysisTool.AddTglog(liveRadioExternalLinkFlow)
  end
end

-- Original source @LiveRadioServer.lua, lines 121-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnCSLiveInterfaceNoticeReportReq]
LiveRadioServer.OnCSLiveInterfaceNoticeReportReq = function(self, notice_id, id)
  local liveRadioInterfaceNoticeFlow = pb.LiveRadioInterfaceNoticeFlow:New()
  if liveRadioInterfaceNoticeFlow then
    liveRadioInterfaceNoticeFlow.InterfaceNoticeID = notice_id
    liveRadioInterfaceNoticeFlow.ID = id
    LogAnalysisTool.AddTglog(liveRadioInterfaceNoticeFlow)
  end
end

-- Original source @LiveRadioServer.lua, lines 136-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnCSLiveRetentionTimeReportReq]
LiveRadioServer.OnCSLiveRetentionTimeReportReq = function(self, stream_id, retention_time, id, reportingType, totalRetentionTime)
  local LiveRadioRetentionTimeFlow = pb.LiveRadioRetentionTimeFlow:New()
  if LiveRadioRetentionTimeFlow then
    LiveRadioRetentionTimeFlow.RoomID = stream_id
    LiveRadioRetentionTimeFlow.RetentionTime = retention_time
    LiveRadioRetentionTimeFlow.ID = id
    LiveRadioRetentionTimeFlow.ReportingType = reportingType
    LiveRadioRetentionTimeFlow.TotalRetentionTime = totalRetentionTime
    LogAnalysisTool.AddTglog(LiveRadioRetentionTimeFlow)
  end
end

-- Original source @LiveRadioServer.lua, lines 150-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:ReqH5LiveSaveClickTime]
LiveRadioServer.ReqH5LiveSaveClickTime = function(self)
  local function OnResH5LiveSaveClickTime(res)
    if res and res.result ~= 0 then
      loginfo("ReqH5LiveSaveClickTime error", res.result)
    end
  end

  if self._csH5LiveSaveClickTime then
    local curTime = Facade.ClockManager:GetLocalTimestamp()
    self._csH5LiveSaveClickTime.click_time = curTime
    self._csH5LiveSaveClickTime:Request(function(res)
      OnResH5LiveSaveClickTime(res)
    end)
  end
end

-- Original source @LiveRadioServer.lua, lines 167-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:ReqH5LiveGetClickTime]
LiveRadioServer.ReqH5LiveGetClickTime = function(self)
  if self._csH5LiveGetClickTime then
    self._csH5LiveGetClickTime:Request(function(res)
      self:OnResH5LiveGetClickTime(res)
    end)
  end
end

-- Original source @LiveRadioServer.lua, lines 175-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnResH5LiveGetClickTime]
LiveRadioServer.OnResH5LiveGetClickTime = function(self, res)
  if res and Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.LoginToModeHall then
    if res.result == -1 then
      loginfo("ReqH5LiveGetClickTime error")
      return
    end
    if res.click_time then
      if self.evtOnH5UpdateRedDot then
        self.evtOnH5UpdateRedDot:Invoke(res.click_time)
      end
    else
      loginfo("ReqH5LiveGetClickTime error")
    end
  end
end

-- Original source @LiveRadioServer.lua, lines 193-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:GetPCVersionName]
LiveRadioServer.GetPCVersionName = function(self, systemSoftWare)
  systemSoftWare = string.lower(systemSoftWare:gsub("%s*%b()", ""):gsub("%s", ""))
  if systemSoftWare ~= "windows10" then
    return systemSoftWare
  end
  local os_version = ULuaExtension.GetOSVersion() or ""
  local major, minor, build = os_version:match("^(%d+)%.(%d+)%.(%d+)")
  if major and minor and build then
    build = tonumber(build)
    if tonumber(major) == 10 and tonumber(minor) == 0 then
      if 22000 <= build then
        return "windows11"
      else
        return "windows10"
      end
    end
  end
  return systemSoftWare
end

-- Original source @LiveRadioServer.lua, lines 214-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:GetDeviceInfo]
LiveRadioServer.GetDeviceInfo = function(self)
  local software = ""
  local deviceName = ""
  local platForm = ""
  local clientInfo = {}
  clientInfo = ULuaExtension.Ext_GetPlatformClientInfo(clientInfo)
  local perfGearInst = UPerfGearFuncLib.GetPerfGearInst()
  if perfGearInst then
    platForm = perfGearInst:GetPlatformName()
    if platForm == "PC" then
      deviceName = clientInfo and clientInfo:Get("cpu_brand") or ""
    else
      deviceName = perfGearInst:GetDeviceName()
    end
  end
  if clientInfo then
    software = clientInfo:Get("system_sofrware") or ""
    if platForm == "PC" then
      software = self:GetPCVersionName(software)
    else
      software = string.lower(software:gsub("%s*%b()", ""))
    end
  end
  return platForm, deviceName, software
end

-- Original source @LiveRadioServer.lua, lines 241-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:ReqH5LiveGetContestInfo]
LiveRadioServer.ReqH5LiveGetContestInfo = function(self, bPolling)
  local Req = pb.CSLiveGetContestInfoReq:New()
  if Req then
    local platForm, deviceName, software = self:GetDeviceInfo()
    Req.plat_id = Server.AccountServer and Server.AccountServer:GetPlatIdType() or PlatIDType.Plat_Invalid
    Req.gopenid = Server.SDKInfoServer and Server.SDKInfoServer:GetOpenIdStr()
    Req.os_version = software
    Req.mode_id = deviceName
    loginfo("[LiveRadioServer] ReqH5LiveGetContestInfo", Req.plat_id, Req.gopenid, Req.os_version, Req.mode_id)
    if bPolling and self.h5LiveVersion then
      Req.version = self.h5LiveVersion
    else
      Req.version = 0
    end
    Req:Request(function(res)
      self:OnResH5LiveGetContestInfo(res)
    end)
  end
end

-- Original source @LiveRadioServer.lua, lines 261-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LiveRadioServer][string:OnResH5LiveGetContestInfo]
LiveRadioServer.OnResH5LiveGetContestInfo = function(self, res)
  if res then
    local result = res.result or 0
    if result ~= 0 then
      logwarning("[LiveRadioServer] OnResH5LiveGetContestInfo failed, result:", result)
      return
    end
    loginfo("[LiveRadioServer] OnResH5LiveGetContestInfo success, version:", res.version)
    self._H5LiveGetContestInfo = res
    if res.version and res.version ~= 0 then
      self.h5LiveVersion = res.version
    end
    if self.evtOnH5LiveGetContestInfo then
      self.evtOnH5LiveGetContestInfo:Invoke(self._H5LiveGetContestInfo)
    end
  else
    logerror("[LiveRadioServer] OnResH5LiveGetContestInfo res is nil")
  end
end

return LiveRadioServer
