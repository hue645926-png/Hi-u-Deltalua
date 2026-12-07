-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic
-- Debug sources: @IDCSpeedLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IDCSpeedLogic = {}

-- Original source @IDCSpeedLogic.lua, lines 29-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:GetIdcList]
IDCSpeedLogic.GetIdcList = function(fCallback)
  if not IDCSpeedLogic._CheckTime() then
    return
  end
  domainMap = {}

  local function OnCSRoundtripDirRes(res)
    ping_count = ping_count + 1
    local default_conf = {
      client_ping_tick = 150,
      client_udp_timeout = 3000,
      client_ping_packets = 1
    }
    conf = res.client_conf or default_conf
    local ping_tick = conf.client_ping_tick
    local udp_timeout = conf.client_udp_timeout * 0.001
    local use_muti_ping = IDCSpeedLogic._IsEnableMutiPing()
    local idcSelectorIns = UGameSDKMgr.GetGameIdcSelectorIns(GetGameInstance())
    if idcSelectorIns then
      idcSelectorIns:SetUdpConfig(ping_tick, udp_timeout, use_muti_ping, conf.client_ping_packets)
      idcSelectorIns:SetUdpPlayerId(Server.AccountServer:GetPlayerIdStr())
    end
    IDCSpeedLogic._UpdateIdcSetting(res)
    cache_idc_list = res.idc_list or {}
    index = 1
    idc_num = IDCSpeedLogic._GetIdcNum()
    remain_idc_num = idc_num
    seqId2AddrMap = {}
    seqId2RecvStateMap = {}
    reportIDCRoundTripTimeMap = {}
    indexToAddr = {}
    ping_count = 0
    logtable(cache_idc_list, true)
    for i, idc in pairs(cache_idc_list) do
      for j, roundtripAddr in pairs(idc.services) do
        local idc = roundtripAddr.idc
        local vip = roundtripAddr.vip
        local vport = roundtripAddr.vport
        local domain = roundtripAddr.domain
        local access_point = roundtripAddr.access_point or ""
        indexToAddr[index] = roundtripAddr
        local domain_need_reslove = IDCSpeedLogic._NeedResolve(domain)
        if domain_need_reslove then
          _OneSDK:GetAddressByNameFromLua(domain, vport, index, EDnsResloveSeed.Ping)
        else
          IDCSpeedLogic.OnDnsAsyncResloved(vip, vport, index, EDnsResloveSeed.Ping)
        end
        index = index + 1
      end
    end
  end

  local req = pb.CSRoundtripDirReq:New()
  req:Request(OnCSRoundtripDirRes)
end

-- Original source @IDCSpeedLogic.lua, lines 94-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_CheckTime]
IDCSpeedLogic.CheckTime = function()
  if last_requst_time == 0 then
    last_requst_time = os.time()
    return true
  end
  local now = os.time()
  if 20 < now - last_requst_time then
    last_requst_time = now
    return true
  end
  return false
end

-- Original source @IDCSpeedLogic.lua, lines 112-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_IsEnableMutiPing]
IDCSpeedLogic.IsEnableMutiPing = function()
  local apm_level = 0
  local use_muti_ping = true
  local UDFMGameGPM = import("DFMGameGPM")
  UDFMGameGPM.Get(GetWorld())
  if PLATFORM_IOS then
    apm_level = UDFMGameGPM.GetDeviceLevelByQcc("level6")
  elseif PLATFORM_ANDROID then
    apm_level = UDFMGameGPM.GetDeviceLevelByQcc("level6")
  else
    apm_level = 4
  end
  if apm_level <= 1 then
    use_muti_ping = false
  end
  return use_muti_ping
end

-- Original source @IDCSpeedLogic.lua, lines 136-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_GetIdcNum]
IDCSpeedLogic.GetIdcNum = function()
  local idc_num = 0
  for i, idc in pairs(cache_idc_list) do
    for j, roundtripAddr in pairs(idc.services) do
      idc_num = idc_num + 1
    end
  end
  logerror("[idcspeedlogic] idcnum = ", idc_num)
  return idc_num
end

-- Original source @IDCSpeedLogic.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_NeedResolve]
IDCSpeedLogic.NeedResolve = function(domain)
  return domain and domain ~= "" and domainMap[domain] == nil
end

-- Original source @IDCSpeedLogic.lua, lines 158-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:OnDnsAsyncResloved]
IDCSpeedLogic.OnDnsAsyncResloved = function(ip, port, param, seed)
  logerror("[idcspeedlogic] OnDnsAsyncResloved ip:", ip, " port:", port, " param:", param, " seed:", seed)
  if IsInEditor() then
    Timer.DelayCall(0.1, function()
      if seed == EDnsResloveSeed.Ping then
        IDCSpeedLogic._AddPingTask(ip, port, param)
        IDCSpeedLogic._CreateReportHandle()
      end
    end)
  elseif seed == EDnsResloveSeed.Ping then
    IDCSpeedLogic._AddPingTask(ip, port, param)
    IDCSpeedLogic._CreateReportHandle()
  end
end

-- Original source @IDCSpeedLogic.lua, lines 178-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_AddPingTask]
IDCSpeedLogic.AddPingTask = function(ip, port, index)
  if not remain_idc_num or remain_idc_num == nil then
    logerror("[idcspeedlogic] idcnum is nil, please check the logs")
    return
  end
  remain_idc_num = remain_idc_num - 1
  local is_target_addr = false
  local addr
  if type(index) == "number" then
    addr = indexToAddr[index]
  else
    logerror("[idcspeedlogic] index is not a number")
  end
  if not addr or addr == nil then
    logerror("[idcspeedlogic] addr is nil")
    return
  end
  if addr.domain == nil then
    logerror("[idcspeedlogic] addr domain is nil")
    return
  end
  if domainMap[addr.domain] == nil then
    domainMap[addr.domain] = ip
  end
  if domainMap[addr.domain] == addr.vip then
    is_target_addr = true
  end
  if is_target_addr then
    logerror("[idcspeedlogic] final ping: domain = ", addr.domain, " ip = ", ip, " port = ", port)
    local ipv6 = ip
    if PLATFORM_IOS or IsXboxSeries() then
      ipv6 = IDCSpeedLogic._GetIPv6Address(ip)
    end
    seqId = seqId + 1
    seqId2AddrMap[seqId] = addr
    local idcSelectorIns = UGameSDKMgr.GetGameIdcSelectorIns(GetGameInstance())
    if idcSelectorIns and ipv6 and port and seqId then
      idcSelectorIns:AddUdpIpAddr(ipv6, port, seqId)
      ping_count = ping_count + 1
    end
  end
end

-- Original source @IDCSpeedLogic.lua, lines 235-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_CreateReportHandle]
IDCSpeedLogic.CreateReportHandle = function()
  if remain_idc_num == 0 then
    local udp_timeout = conf.client_udp_timeout * 0.001
    if _timerDelayReportIdcSpeed then
      logwarning("[idcspeedlogic] delay handle is already exist")
      return
    end
    local idcSelectorIns = UGameSDKMgr.GetGameIdcSelectorIns(GetGameInstance())
    idcSelectorIns:SetEnable(true)
    local delay_time = udp_timeout * (ping_count + 1) + 0.01 * ping_count
    _timerDelayReportIdcSpeed = Timer.DelayCall(delay_time, IDCSpeedLogic._ReportIdcSpeed, self)
    logerror("[idcspeedlogic] create delay report handle, delay_time = ", delay_time, "ping_count = ", ping_count)
  end
end

-- Original source @IDCSpeedLogic.lua, lines 252-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_ReportIdcSpeed]
IDCSpeedLogic.ReportIdcSpeed = function()
  if _timerDelayReportIdcSpeed then
    Timer.CancelDelay(_timerDelayReportIdcSpeed)
    _timerDelayReportIdcSpeed = nil
  end
  local idcSelectorIns = UGameSDKMgr.GetGameIdcSelectorIns(GetGameInstance())
  if idcSelectorIns then
    idcSelectorIns:SetEnable(false)
  end
  local idc_list = IDCSpeedLogic._GetReportIDCRoundTripTimeMap()
  IDCSpeedLogic._ReportTimeoutIDC(idc_list)

  local function OnCSReportIDCRes(res)
    logtable(res, true)
  end

  local req = pb.CSReportIDCReq:New()
  req.idc_list = idc_list
  req.client_ip = idcSelectorIns:GetLocalIPAddr()
  req.version = UGameVersionUtils.GetAppProductVersion()
  if #req.idc_list == 0 then
    return
  end
  req.network = Server.SDKInfoServer:GetNetworkType()
  req.mobile_network = Server.SDKInfoServer:GetNetWorkDetailInfo()
  req:Request(OnCSReportIDCRes)
  index = 1
  idc_num = 0
  remain_idc_num = 0
  indexToAddr = {}
  seqId2AddrMap = {}
  seqId2RecvStateMap = {}
  reportIDCRoundTripTimeMap = {}
  domainMap = {}
  Module.NetworkBusiness:SetIdcData(idc_list)
end

-- Original source @IDCSpeedLogic.lua, lines 297-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_ReportTimeoutIDC]
IDCSpeedLogic.ReportTimeoutIDC = function(idc_list)
  if has_report_timeout then
    logerror("[idcspeedlogic] has report timeout already")
    return
  end
  for i, roundtripAddr in pairs(idc_list) do
    for _, service in pairs(idc_list[i].services) do
      if service.result == RttTimeResult.RttTime_Timeout then
        local idc = roundtripAddr.idc
        local ip = service.addr.vip
        local port = service.addr.vport
        local playerid = Server.AccountServer:GetPlayerId()
        local result = RttTimeResult.RttTime_Timeout
        LogAnalysisTool.DoSendIDCTimeoutLog(idc, ip, port, playerid, result)
      end
    end
  end
  has_report_timeout = true
end

-- Original source @IDCSpeedLogic.lua, lines 322-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_GetReportIDCRoundTripTimeMap]
IDCSpeedLogic.GetReportIDCRoundTripTimeMap = function()
  local result = reportIDCRoundTripTimeMap or {}
  local idcMap = {}
  for _, idcObj in ipairs(result) do
    idcMap[idcObj.idc] = idcObj
  end
  for seqId, seqAddr in pairs(seqId2AddrMap) do
    local idc = seqAddr.idc
    local vip = seqAddr.vip
    local vport = seqAddr.vport
    local accessPoint = seqAddr.access_point or ""
    local roundtripTime = {
      rtt = 0,
      addr = seqAddr,
      result = RttTimeResult.RttTime_Timeout
    }
    local idcObj = idcMap[idc]
    if not idcObj then
      idcObj = {
        idc = idc,
        services = {}
      }
      table.insert(result, idcObj)
      idcMap[idc] = idcObj
      logwarning("[idcspeedlogic] GetReportIDCRoundTripTimeMap add timeout idc: access point:", accessPoint, "vip and port:", vip, vport, "for idc:", idc)
    end
    if not idcObj.serviceMap then
      idcObj.serviceMap = {}
      for _, service in ipairs(idcObj.services) do
        local key = string.format("%s:%d", service.addr.vip, service.addr.vport)
        idcObj.serviceMap[key] = true
      end
    end
    local serviceKey = string.format("%s:%d", vip, vport)
    if not idcObj.serviceMap[serviceKey] then
      table.insert(idcObj.services, roundtripTime)
      idcObj.serviceMap[serviceKey] = true
      logwarning("[idcspeedlogic] GetReportIDCRoundTripTimeMap add timeout access point:", accessPoint, "vip and port:", vip, vport, "for idc:", idc)
    end
  end
  for _, idcObj in ipairs(result) do
    idcObj.serviceMap = nil
  end
  logtable(result, true)
  return result
end

-- Original source @IDCSpeedLogic.lua, lines 385-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:CheckAllAddrReady]
IDCSpeedLogic.CheckAllAddrReady = function(seqId)
  if not seqId or type(seqId) ~= "number" or not seqId2AddrMap[seqId] then
    logwarning("[idcspeedlogic] invalid seqId:", seqId)
    return
  end
  seqId2RecvStateMap[seqId] = true
  local bready = true
  for tempSeqId in pairs(seqId2AddrMap) do
    if not seqId2RecvStateMap[tempSeqId] then
      bready = false
      break
    end
  end
  if bready then
    logwarning("[idcspeedlogic] all idc address results received, start report now")
    IDCSpeedLogic._ReportIdcSpeed()
  end
end

-- Original source @IDCSpeedLogic.lua, lines 407-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:RecvTime]
IDCSpeedLogic.RecvTime = function(rtt, seqId, packetnums)
  if not seqId or type(seqId) ~= "number" then
    logwarning("[idcspeedlogic] seqId error:", seqId)
    return
  end
  if not rtt or type(rtt) ~= "number" then
    logwarning("[idcspeedlogic] rtt error:", rtt)
    return
  end
  if not packetnums or type(packetnums) ~= "number" then
    logwarning("[idcspeedlogic] packetnums error:", packetnums)
    return
  end
  if seqId2AddrMap[seqId] == nil then
    logwarning("[idcspeedlogic] receive but not found seqId:", seqId)
    return
  end
  local addr = seqId2AddrMap[seqId] or {}
  if not addr or not addr.idc then
    logwarning("[idcspeedlogic] receive seqId but no found for addr:", seqId)
    return
  end
  local result = RttTimeResult.RttTime_OK
  if rtt >= conf.client_udp_timeout or rtt < 0 then
    result = RttTimeResult.RttTime_Timeout
    rtt = 3000
  end
  local roundinfo = {
    rtt = rtt,
    addr = addr,
    packet_loss = 100 - packetnums * 10,
    result = result
  }
  IDCSpeedLogic.ConstructReportStruct(roundinfo)
end

-- Original source @IDCSpeedLogic.lua, lines 451-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:ConstructReportStruct]
IDCSpeedLogic.ConstructReportStruct = function(roundinfo)
  local addr = roundinfo.addr
  local idc = addr.idc
  local access_point = addr.access_point or ""
  local targetVIP = addr.vip
  local targetVPort = addr.vport
  logwarning("[idcspeedlogic] roundinfo: idc", idc, " domain:", addr.domain, " addr:", targetVIP .. ":" .. targetVPort, " rtt:", roundinfo.rtt, " result:", roundinfo.result)
  local targetIDCItem
  for _, item in ipairs(reportIDCRoundTripTimeMap) do
    if item.idc == idc then
      targetIDCItem = item
      break
    end
  end
  if targetIDCItem then
    for j, server in ipairs(targetIDCItem.services) do
      if server.addr.vip == targetVIP and server.addr.vport == targetVPort then
        targetIDCItem.services[j] = roundinfo
        return
      end
    end
    table.insert(targetIDCItem.services, roundinfo)
    return
  end
  local newIDCItem = {
    idc = idc,
    services = {roundinfo}
  }
  table.insert(reportIDCRoundTripTimeMap, newIDCItem)
end

-- Original source @IDCSpeedLogic.lua, lines 493-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_GetIPv6Address]
IDCSpeedLogic.GetIPv6Address = function(ipv4Address)
  local ipv6MappingPrefix = "0000:0000:0000:0000:0000:ffff:"
  local ipv4Octets = {}
  for octet in string.gmatch(ipv4Address, "%d+") do
    table.insert(ipv4Octets, tonumber(octet))
  end
  if #ipv4Octets ~= 4 then
    return nil
  end
  local ipv6Suffix = string.format("%02x%02x:%02x%02x", ipv4Octets[1], ipv4Octets[2], ipv4Octets[3], ipv4Octets[4])
  return ipv6MappingPrefix .. ipv6Suffix
end

-- Original source @IDCSpeedLogic.lua, lines 514-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_UpdateIdcSetting]
IDCSpeedLogic.UpdateIdcSetting = function(res)
  local tickTime = res.client_conf and res.client_conf.client_ping_tick or 0
  local bEnableTick = res.client_conf and res.client_conf.client_ping_switch or false
  local newTickInterval = tickTime or 30
  if bEnableTick == false then
    if Module.Reconnect.Field:GetDsInterfaceHandler() then
      ReconnectLogic.StopDsCountTimer()
    end
    return
  end
  logerror("[idcspeedlogic] update idc setting,  interval ", newTickInterval)
  if Module.Reconnect.Field:GetDsInterfaceHandler() then
    Module.Reconnect.Field:GetDsInterfaceHandler():SetIntervalValue(newTickInterval)
  end
end

return IDCSpeedLogic
