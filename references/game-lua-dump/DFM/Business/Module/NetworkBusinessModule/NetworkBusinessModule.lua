-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule
-- Debug sources: @NetworkBusinessModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkBusinessModule = {}

-- Original source @NetworkBusinessModule.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:Ctor]
NetworkBusinessModule.Ctor = function(self)
end

-- Original source @NetworkBusinessModule.lua, lines 22-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OnInitModule]
NetworkBusinessModule.OnInitModule = function(self)
  NetworkBusinessLogic.OnInitModule()
  self:AddLuaEvent(Server.MatchServer.Events.evtUpdateUdpEchoAddress, self.SetUdpEchoAddress, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtUpdateAccelAddress, self.SetAccelAddressByDsInfo, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnDnsAsyncResloved, self.OnDnsAsyncResloved, self)
end

-- Original source @NetworkBusinessModule.lua, lines 43-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OnDestroyModule]
NetworkBusinessModule.OnDestroyModule = function(self)
  NetworkBusinessLogic.OnDestoryModule()
  self:RemoveLuaEvent(Server.MatchServer.Events.evtUpdateUdpEchoAddress, self.SetUdpEchoAddress, self)
  self:RemoveLuaEvent(Server.MatchServer.Events.evtUpdateAccelAddress, self.SetAccelAddressByDsInfo, self)
  self:RemoveLuaEvent(Facade.ProtoManager.Events.evtOnDnsAsyncResloved, self.OnDnsAsyncResloved, self)
end

-- Original source @NetworkBusinessModule.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OnGameFlowChangeLeave]
NetworkBusinessModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @NetworkBusinessModule.lua, lines 58-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OnGameFlowChangeEnter]
NetworkBusinessModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.ModeHall then
  end
end

-- Original source @NetworkBusinessModule.lua, lines 79-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OnLoadingFrontend2Game]
NetworkBusinessModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @NetworkBusinessModule.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:ShowXunYouSpeedTips]
NetworkBusinessModule.ShowXunYouSpeedTips = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.XunYouSpeedTips)
end

-- Original source @NetworkBusinessModule.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetCurrentNetworkStatus]
NetworkBusinessModule.GetCurrentNetworkStatus = function(self)
  return NetworkBusinessLogic.GetCurrentNetworkStatus()
end

-- Original source @NetworkBusinessModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:ShowXunYouSpeedUpWindow]
NetworkBusinessModule.ShowXunYouSpeedUpWindow = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.XunYouSpeedUpWindow)
end

-- Original source @NetworkBusinessModule.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:ShowXunYouSpeedConfirmWindow]
NetworkBusinessModule.ShowXunYouSpeedConfirmWindow = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.XunYouConfirmWindow)
end

-- Original source @NetworkBusinessModule.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetCurrentNetworkStatusXunYou]
NetworkBusinessModule.GetCurrentNetworkStatusXunYou = function(self)
  return NetworkBusinessLogic.GetCurrentNetworkStatusXunYou()
end

-- Original source @NetworkBusinessModule.lua, lines 108-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:AutoShowXunYouSpeedTips]
NetworkBusinessModule.AutoShowXunYouSpeedTips = function(self)
  logerror("NetworkBusinessModule:AutoShowXunYouSpeedTips..")
  if IsBuildRegionCN() and IsHD() and Module.NetworkBusiness.Field:GetXunYouAutoFlag() then
    if not Facade.GameFlowManager:CheckIsInFrontEnd() then
      logerror("NetworkBusinessModule:AutoShowXunYouSpeedTips in game now")
      return
    end
    local flowType = Facade.GameFlowManager:GetCurrentGameFlow()
    if flowType ~= EGameFlowStageType.Lobby and flowType ~= EGameFlowStageType.ModeHall then
      logerror("NetworkBusinessModule:AutoShowXunYouSpeedTips not lobby or modehall now")
      return
    end
    Module.NetworkBusiness.Field:SetTipsDone()
    Module.NetworkBusiness.Field:SetXunYouAutoFlag(false)
    Module.CommonTips:ShowSimpleTip(Module.NetworkBusiness.Config.Loc.XunYouSpeedTips, 5)
  end
end

-- Original source @NetworkBusinessModule.lua, lines 128-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:ReportXunYouTLog]
NetworkBusinessModule.ReportXunYouTLog = function(self)
  XunYouBusinessLogic.ReportXunYouTLog()
  Module.NetworkBusiness.Field:SetNeedReportXunYouState(false)
end

-- Original source @NetworkBusinessModule.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetNeedReportXunYouState]
NetworkBusinessModule.GetNeedReportXunYouState = function(self)
  return Module.NetworkBusiness.Field:GetNeedReportXunYouState()
end

-- Original source @NetworkBusinessModule.lua, lines 137-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetIdcData]
NetworkBusinessModule.SetIdcData = function(self, idc_list)
  if idc_list then
    local idc_rtt_list = {}
    for i, roundtripAddr in pairs(idc_list) do
      for _, service in pairs(idc_list[i].services) do
        if service.result ~= RttTimeResult.RttTime_Timeout then
          local result = service.rtt or 300
          table.insert(idc_rtt_list, result)
        end
      end
    end
    table.sort(idc_rtt_list, function(a, b)
      return a < b
    end)
    Module.NetworkBusiness.Field:SetIdcRttList(idc_rtt_list)
  else
    logerror("[NetworkBusinessModule] setIdcRttData idc_list is nil")
  end
end

-- Original source @NetworkBusinessModule.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetIdcRttList]
NetworkBusinessModule.SetIdcRttList = function(self, idcRttList)
  Module.NetworkBusiness.Field:SetIdcRttList(idcRttList)
end

-- Original source @NetworkBusinessModule.lua, lines 164-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:InitXunYou]
NetworkBusinessModule.InitXunYou = function(self)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    XunYouBusinessLogic.InitXunYou()
  end
end

-- Original source @NetworkBusinessModule.lua, lines 171-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetUserToken]
NetworkBusinessModule.SetUserToken = function(self)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    XunYouBusinessLogic.SetUserToken()
  end
end

-- Original source @NetworkBusinessModule.lua, lines 178-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetUdpEchoAddress]
NetworkBusinessModule.SetUdpEchoAddress = function(self, ip, port)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    XunYouBusinessLogic.SetUdpEchoAddress(ip, port)
  end
end

-- Original source @NetworkBusinessModule.lua, lines 185-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:AddAccelAddress]
NetworkBusinessModule.AddAccelAddress = function(self, ip, port)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    XunYouBusinessLogic.AddAccelAddress(ip, port)
  end
end

-- Original source @NetworkBusinessModule.lua, lines 192-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:ClearAccelerationAddresses]
NetworkBusinessModule.ClearAccelerationAddresses = function(self)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    XunYouBusinessLogic.ClearAccelerationAddresses()
  end
end

-- Original source @NetworkBusinessModule.lua, lines 199-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:IsUDPProxy]
NetworkBusinessModule.IsUDPProxy = function(self)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    return XunYouBusinessLogic.IsUDPProxy()
  end
  return false
end

-- Original source @NetworkBusinessModule.lua, lines 207-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetAccelerationStatus]
NetworkBusinessModule.GetAccelerationStatus = function(self)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    return XunYouBusinessLogic.GetAccelerationStatus()
  end
  return 0
end

-- Original source @NetworkBusinessModule.lua, lines 215-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetWebUIUrl]
NetworkBusinessModule.GetWebUIUrl = function(self, position)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    return XunYouBusinessLogic.GetWebUIUrl(position)
  end
  return ""
end

-- Original source @NetworkBusinessModule.lua, lines 223-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetAccelAddressByDsInfo]
NetworkBusinessModule.SetAccelAddressByDsInfo = function(self, dsInfo)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if not bXunYouEnable then
    return
  end
  if not dsInfo or #dsInfo == 0 then
    return
  end
  for _, info in ipairs(dsInfo) do
    if info and info.Ip and info.Port then
      XunYouBusinessLogic.AddAccelAddress(info.Ip, info.Port)
    end
  end
  Module.NetworkBusiness:BeginRound()
end

-- Original source @NetworkBusinessModule.lua, lines 242-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetEchoAddressByHostInfo]
NetworkBusinessModule.SetEchoAddressByHostInfo = function(self, echoIplist)
  logerror("[NetworkBusinessModule][ SetEchoAddressByHostInfo] domain num", #echoIplist)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if not bXunYouEnable then
    return
  end
  if echoIplist == nil or #echoIplist <= 0 then
    return
  end
  for _, hostInfo in ipairs(echoIplist) do
    logerror("[NetworkBusinessModule][SetEchoAddressByHostInfo] ds_domain", hostInfo.ds_domain)
    if hostInfo.ds_domain then
      local domain = string.split(hostInfo.ds_domain, ":")[1]
      local port = string.split(hostInfo.ds_domain, ":")[2]
      local OneSDKModule = import("DFMGameOneSDK")
      local _OneSDK = OneSDKModule.Get(GetGameInstance())
      if _OneSDK and domain and port then
        local ip = _OneSDK:GetAddressByName(domain)
        logwarning("[NetworkBusinessModule][SetEchoAddressByHostInfo] echoIplist ip, port:", ip, port)
        Module.NetworkBusiness:SetUdpEchoAddress(ip, port)
      end
    end
  end
end

-- Original source @NetworkBusinessModule.lua, lines 269-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:CheckAndShowNetworkQualityWindow]
NetworkBusinessModule.CheckAndShowNetworkQualityWindow = function(self)
  local avgPing = Module.Settlement:GetLastRoomAvgPing()
  local sdPing = Module.Settlement:GetLastRoomSDPing()
  local overTimes = Module.Settlement:GetLastRoomOver200msCounts() or 0
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  local bNQEnable = Module.NetworkBusiness:IsNQWindowEnabled()
  local OverTimesLimit = Module.NetworkBusiness.Config.OverTimes
  local bIsUseXunYou = Module.NetworkBusiness:IsXunYouSpeedNow()
  if overTimes then
    LogAnalysisTool.ReportGamePing(overTimes, bIsUseXunYou)
  end
  logerror("[NetworkBusinessModule] CheckAndShowNetworkQualityWindow avgPing:", avgPing, " sdPing:", sdPing, " bXunYouEnable:", bXunYouEnable, " bNQEnable:", bNQEnable, " OverTimesLimit:", OverTimesLimit, "bIsUseXunYou:", bIsUseXunYou, "overTimes:", overTimes)
  if overTimes > OverTimesLimit and bXunYouEnable and bNQEnable and not bIsUseXunYou then
    avgPing = math.ceil(avgPing)
    
    local function fOnConfirm()
      Module.NetworkBusiness.Field:SetShowNetworkQualityWindowTime()
      local webUrl = Module.NetworkBusiness:GetWebUIUrl(Module.NetworkBusiness.Config.OpenXunYouPosition.LobbyWindow)
      Module.GCloudSDK:OpenUrl(webUrl, 3, false, true, "", false)
      LogAnalysisTool.ReportXunYouWindows(true)
    end
    
    local function fOnCancel()
      Module.NetworkBusiness.Field:SetShowNetworkQualityWindowTime()
      LogAnalysisTool.ReportXunYouWindows(false)
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.NetworkBusiness.Config.Loc.NQWindowTips, fOnConfirm, fOnCancel, Module.NetworkBusiness.Config.Loc.CancelText, Module.NetworkBusiness.Config.Loc.ConfirmText)
  end
end

-- Original source @NetworkBusinessModule.lua, lines 311-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:IsXunYouEnabled]
NetworkBusinessModule.IsXunYouEnabled = function(self)
  if PLATFORM_ANDROID and IsBuildRegionCN() then
    return Server.AccountServer:CheckExpTagIdValid(Module.NetworkBusiness.Config.XunYouABID)
  end
  return false
end

-- Original source @NetworkBusinessModule.lua, lines 320-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:IsNQWindowEnabled]
NetworkBusinessModule.IsNQWindowEnabled = function(self)
  local lastShowTime = Module.NetworkBusiness.Field:GetLastShowNetworkQualityWindowTime()
  if lastShowTime == 0 then
    return true
  end
  local curTime = TimeUtil.GetCurrentTimeMillis()
  local IsNQWindowEnabled = curTime - lastShowTime > Module.NetworkBusiness.Config.NQWindowInterval
  logerror("[NetworkBusinessModule] IsNQWindowEnabled:", IsNQWindowEnabled, "lastShowTime: ", lastShowTime, " curTime:", curTime)
  return IsNQWindowEnabled
end

-- Original source @NetworkBusinessModule.lua, lines 332-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetGuid]
NetworkBusinessModule.GetGuid = function(self)
  local guid = Module.NetworkBusiness.Config.GUID
  if BUILD_REGION_CN_EXPER then
    guid = Module.NetworkBusiness.Config.GUID_Exper
  end
  return guid
end

-- Original source @NetworkBusinessModule.lua, lines 342-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetMailUrl]
NetworkBusinessModule.GetMailUrl = function(self, url)
  logerror("[NetworkBusinessModule] GetMailUrl url:", url)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if not url then
    return true, url
  end
  if not bXunYouEnable then
    return false, url
  end
  if PLATFORM_ANDROID then
    url = XunYouBusinessLogic.GetWebUIUrl(Module.NetworkBusiness.Config.OpenXunYouPosition.Mail)
  end
  if string.find(url, Module.NetworkBusiness.Config.XunYouUrl) then
    local openId = Server.SDKInfoServer:GetOpenIdStr()
    local guid = Module.NetworkBusiness:GetGuid()
    local client_type = Server.AccountServer:GetPlatIdType()
    local result = url .. "/?user_openid=" .. openId .. "&guid=" .. guid .. "&client_type=" .. client_type .. "&go=5"
  end
  LogAnalysisTool.ReportXunYouMail()
  return true, url
end

-- Original source @NetworkBusinessModule.lua, lines 367-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:UpdateXunYouVipStatus]
NetworkBusinessModule.UpdateXunYouVipStatus = function(self)
  logerror("[NetworkBusinessModule] UpdateXunYouVipStatus")
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    local curVipStatus = XunYouBusinessLogic.GetAccelerationStatus()
    local lastLoginVipStatus = Module.NetworkBusiness.Field:GetXunYouVipStatus()
    logerror("[NetworkBusinessModule] UpdateXunYouVipStatus curVipStatus:", curVipStatus, " lastLoginVipStatus:", lastLoginVipStatus)
    if curVipStatus ~= lastLoginVipStatus then
      if Module.NetworkBusiness.Field:CheckNeedMailByStatus(curVipStatus, lastLoginVipStatus) then
        Server.MailServer:UpdateXunYouVipStatus(Module.NetworkBusiness.Config.XunYouVipStatusMailCfgID)
      end
      Module.NetworkBusiness.Field:SetXunYouVipStatus(curVipStatus)
    end
  end
end

-- Original source @NetworkBusinessModule.lua, lines 384-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OnApplicationActive]
NetworkBusinessModule.OnApplicationActive = function(self, bActive)
  logerror("[NetworkBusinessModule] OnApplicationActive bActive:", bActive)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if not bXunYouEnable then
    return
  end
  if bActive then
    XunYouBusinessLogic.GameForeground()
  else
    XunYouBusinessLogic.GameBackground()
  end
end

-- Original source @NetworkBusinessModule.lua, lines 400-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:BeginRound]
NetworkBusinessModule.BeginRound = function(self)
  local bXunYouEnable = Module.NetworkBusiness:IsXunYouEnabled()
  if bXunYouEnable then
    XunYouBusinessLogic.BeginRound()
  end
end

-- Original source @NetworkBusinessModule.lua, lines 408-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:IsXunYouSpeedNow]
NetworkBusinessModule.IsXunYouSpeedNow = function(self)
  return XunYouBusinessLogic.IsXunYouSpeedNow()
end

-- Original source @NetworkBusinessModule.lua, lines 414-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetIdcRtt]
NetworkBusinessModule.GetIdcRtt = function(self, callback)
  IDCLogic.GetIdcRtt(callback)
end

-- Original source @NetworkBusinessModule.lua, lines 418-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetSelectIdc]
NetworkBusinessModule.SetSelectIdc = function(self, area)
end

-- Original source @NetworkBusinessModule.lua, lines 422-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetSelectIdcInfo]
NetworkBusinessModule.GetSelectIdcInfo = function(self, callback)
  IDCLogic.GetSelectIdcInfo(callback)
end

-- Original source @NetworkBusinessModule.lua, lines 426-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OpenSwitchIDCPanel]
NetworkBusinessModule.OpenSwitchIDCPanel = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SwitchIDCPanel)
end

-- Original source @NetworkBusinessModule.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetIdcDesc]
NetworkBusinessModule.GetIdcDesc = function(self, area, delay)
  return IDCLogic.GetIdcDesc(area, delay)
end

-- Original source @NetworkBusinessModule.lua, lines 434-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetCurSelectedIdc]
NetworkBusinessModule.GetCurSelectedIdc = function(self)
  return Module.NetworkBusiness.Field:GetCurSelectedIdc()
end

-- Original source @NetworkBusinessModule.lua, lines 438-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetCurSelectedIdc]
NetworkBusinessModule.SetCurSelectedIdc = function(self, area)
  Module.NetworkBusiness.Field:SetCurSelectedIdc(area)
  IDCLogic.SetSelectIdc(area)
end

-- Original source @NetworkBusinessModule.lua, lines 443-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:IsEnableSwitchIDC]
NetworkBusinessModule.IsEnableSwitchIDC = function(self)
  return IsBuildRegionGA() or IsBuildRegionGlobal()
end

-- Original source @NetworkBusinessModule.lua, lines 454-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:UdpRecvTime]
NetworkBusinessModule.UdpRecvTime = function(self, rtt, seqId, packetnums)
  IDCSpeedLogic.RecvTime(rtt, seqId, packetnums)
  IDCSpeedLogic.CheckAllAddrReady(seqId)
end

-- Original source @NetworkBusinessModule.lua, lines 459-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:GetIdcList]
NetworkBusinessModule.GetIdcList = function(self, fCallback)
  IDCSpeedLogic.GetIdcList(fCallback)
end

-- Original source @NetworkBusinessModule.lua, lines 463-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OnDnsAsyncResloved]
NetworkBusinessModule.OnDnsAsyncResloved = function(self, ip, port, param, seed)
  IDCSpeedLogic.OnDnsAsyncResloved(ip, port, param, seed)
end

return NetworkBusinessModule
