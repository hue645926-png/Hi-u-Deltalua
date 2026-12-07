-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField
-- Debug sources: @NetworkBusinessField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkBusinessField = {}

-- Original source @NetworkBusinessField.lua, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:Ctor]
NetworkBusinessField.Ctor = function(self)
  self.mNetworkControlObj = nil
  self._autoFlag = true
  self._vipStatus = {
    2,
    4,
    6
  }
  self._disableVipStatus = {3, 5}
end

-- Original source @NetworkBusinessField.lua, lines 22-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetIsNetworkControlVar]
NetworkBusinessField.SetIsNetworkControlVar = function(self, bNetworkControlVar)
end

-- Original source @NetworkBusinessField.lua, lines 39-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:OnDestroyField]
NetworkBusinessField.OnDestroyField = function(self)
end

-- Original source @NetworkBusinessField.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetXunYouAutoFlag]
NetworkBusinessField.SetXunYouAutoFlag = function(self, bAutoFlag)
  self._autoFlag = bAutoFlag
end

-- Original source @NetworkBusinessField.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetXunYouAutoFlag]
NetworkBusinessField.GetXunYouAutoFlag = function(self)
  return self._autoFlag or false
end

-- Original source @NetworkBusinessField.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetTipsDone]
NetworkBusinessField.SetTipsDone = function(self)
  self._TipsDone = true
end

-- Original source @NetworkBusinessField.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetTipsDone]
NetworkBusinessField.GetTipsDone = function(self)
  return self._TipsDone or false
end

-- Original source @NetworkBusinessField.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetNeedReportXunYouState]
NetworkBusinessField.SetNeedReportXunYouState = function(self, bNeedReport)
  self._NeedReport = bNeedReport or false
end

-- Original source @NetworkBusinessField.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetNeedReportXunYouState]
NetworkBusinessField.GetNeedReportXunYouState = function(self)
  return self._NeedReport or false
end

-- Original source @NetworkBusinessField.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetNetDelay]
NetworkBusinessField.SetNetDelay = function(self, realPing)
  self._NetDelay = realPing or 0
end

-- Original source @NetworkBusinessField.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetNetDelay]
NetworkBusinessField.GetNetDelay = function(self)
  return self._NetDelay or 0
end

-- Original source @NetworkBusinessField.lua, lines 75-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetIdcRttList]
NetworkBusinessField.SetIdcRttList = function(self, idcList)
  if not idcList then
    logerror("[NetworkBusinessField][SetIdcRttList] idcList is nil")
    return
  else
    logerror("[NetworkBusinessField][SetIdcRttList] idcList valid")
  end
  local last_network_level, last_network_ping = Module.NetworkBusiness:GetCurrentNetworkStatusXunYou()
  self._idc_rtt_list = idcList
  local current_network_level, current_ping = Module.NetworkBusiness:GetCurrentNetworkStatusXunYou()
  if last_network_level ~= current_network_level then
    Server.HopeServer.Events.evtNetworkStatusChange:Invoke(current_network_level, current_ping)
  end
  if current_ping ~= last_network_ping then
    Server.HopeServer.Events.evtNetworkPingChange:Invoke(current_ping, current_network_level)
  end
end

-- Original source @NetworkBusinessField.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetIdcRttList]
NetworkBusinessField.GetIdcRttList = function(self)
  return self._idc_rtt_list or {}
end

-- Original source @NetworkBusinessField.lua, lines 102-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetLowestIdcRtt]
NetworkBusinessField.GetLowestIdcRtt = function(self)
  local idcList = self:GetIdcRttList()
  if not idcList or #idcList == 0 then
    logerror("[NetworkBusinessField][GetLowestIdcRtt] idcList is empty! ")
    return 0
  end
  local lowestRtt = 300
  for _, rtt in ipairs(idcList) do
    if rtt and rtt < lowestRtt then
      lowestRtt = rtt
    end
  end
  lowestRtt = math.ceil(lowestRtt)
  if lowestRtt <= 10 then
    lowestRtt = 10
  end
  logerror("[NetworkBusinessField][GetLowestIdcRtt] lowestRtt:", lowestRtt)
  return tonumber(lowestRtt)
end

-- Original source @NetworkBusinessField.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetLastShowNetworkQualityWindowTime]
NetworkBusinessField.GetLastShowNetworkQualityWindowTime = function(self)
  return Facade.ConfigManager:GetNumber("LastNQTime", 0)
end

-- Original source @NetworkBusinessField.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetShowNetworkQualityWindowTime]
NetworkBusinessField.SetShowNetworkQualityWindowTime = function(self)
  local time = TimeUtil.GetCurrentTimeMillis()
  Facade.ConfigManager:SetNumber("LastNQTime", time)
end

-- Original source @NetworkBusinessField.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetXunYouVipStatus]
NetworkBusinessField.GetXunYouVipStatus = function(self)
  return Facade.ConfigManager:GetNumber("XunYouVipStatus", 0)
end

-- Original source @NetworkBusinessField.lua, lines 138-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetXunYouVipStatus]
NetworkBusinessField.SetXunYouVipStatus = function(self, status)
  if not status or status < 0 then
    logerror("[NetworkBusinessField][SetXunYouVipStatus] Invalid status:", status)
    return
  end
  Facade.ConfigManager:SetNumber("XunYouVipStatus", status)
end

-- Original source @NetworkBusinessField.lua, lines 146-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:CheckNeedMailByStatus]
NetworkBusinessField.CheckNeedMailByStatus = function(self, curstatus, lastStatus)
  if table.contains(self._disableVipStatus, curstatus) and table.contains(self._vipStatus, lastStatus) then
    return true
  end
  return false
end

-- Original source @NetworkBusinessField.lua, lines 154-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:SetCurSelectedIdc]
NetworkBusinessField.SetCurSelectedIdc = function(self, area)
  if not area or area == "" then
    logerror("[NetworkBusinessField][SetCurSelectedIdc] Invalid area:", area)
    return
  end
  self._curSelectedIdc = area
end

-- Original source @NetworkBusinessField.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessField][string:GetCurSelectedIdc]
NetworkBusinessField.GetCurSelectedIdc = function(self)
  return self._curSelectedIdc or ""
end

return NetworkBusinessField
