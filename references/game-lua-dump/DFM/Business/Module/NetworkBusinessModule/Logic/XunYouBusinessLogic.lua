-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic
-- Debug sources: @XunYouBusinessLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local XunYouBusinessLogic = {}

-- Original source @XunYouBusinessLogic.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:OnInitModule]
XunYouBusinessLogic.OnInitModule = function()
end

-- Original source @XunYouBusinessLogic.lua, lines 16-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:ReportXunYouTLog]
XunYouBusinessLogic.ReportXunYouTLog = function()
  local eventID = 1
  local downloadState = 0
  local result = 0
  local curNetDelay = 0
  local speedNetDelay = 0
  if Module.NetworkBusiness.Field:GetTipsDone() == true then
    eventID = 2
  end
  if IXunYou then
    local xunyou = IXunYou.GetXunYou()
    if xunyou and xunyou:IsXunyouInstalled(Module.NetworkBusiness.Config.XunYouID) then
      downloadState = 1
      result = 1
    end
  end
  local networkLevel, realPing = Module.NetworkBusiness:GetCurrentNetworkStatus()
  if realPing then
    speedNetDelay = realPing
  end
  curNetDelay = Module.NetworkBusiness.Field:GetNetDelay()
  logerror("[NetworkBusinessLogic][ReportXunYouTLog] eventID: %d, downloadState: %d, result: %d, curNetDelay: %d, speedNetDelay: %d", eventID, downloadState, result, curNetDelay, speedNetDelay)
  LogAnalysisTool.DoSendXunYouState(eventID, curNetDelay, downloadState, result, speedNetDelay)
end

-- Original source @XunYouBusinessLogic.lua, lines 51-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:InitXunYou]
XunYouBusinessLogic.InitXunYou = function()
  logerror("[XunYouBusinessLogic] InitXunYou")
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      local hooktype = Module.NetworkBusiness.Config.HookType
      local guid = Module.NetworkBusiness:GetGuid()
      local netLibName = Module.NetworkBusiness.Config.NetLibName
      local echoPort = Module.NetworkBusiness.Config.EchoPort
      local result = xyInstance:Initialize(hooktype, guid, netLibName, echoPort)
      logerror("[XunYouBusinessLogic] InitXunYou xyInstance...", hooktype, guid, netLibName, echoPort, result)
      if result == 0 or result == 1 then
        logerror("[XunYouBusinessLogic] InitXunYou success")
        XunYouBusinessLogic.SetUserToken()
      else
        logerror("[XunYouBusinessLogic] InitXunYou failed, result:", result)
      end
    end
  else
    logerror("[XunYouBusinessLogic] IXunYou or IXunYou.GetXunYou is nil")
  end
end

-- Original source @XunYouBusinessLogic.lua, lines 75-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:SetUserToken]
XunYouBusinessLogic.SetUserToken = function()
  logerror("[XunYouBusinessLogic] SetUserToken")
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      local token = Server.SDKInfoServer:GetToken()
      local openid = Server.SDKInfoServer:GetOpenIdStr()
      local appid = Server.SDKInfoServer:GetSDKGameID()
      xyInstance:SetUserToken(openid, token, appid)
    end
  end
end

-- Original source @XunYouBusinessLogic.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:SetUdpEchoAddress]
XunYouBusinessLogic.SetUdpEchoAddress = function(ip, port)
  logerror("[XunYouBusinessLogic] SetUdpEchoAddress ip and port:", ip, port)
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      xyInstance:SetUdpEchoAddress(ip, port)
    end
  end
end

-- Original source @XunYouBusinessLogic.lua, lines 98-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:AddAccelAddress]
XunYouBusinessLogic.AddAccelAddress = function(ip, port)
  logerror("[XunYouBusinessLogic] AddAccelAddress ip and port:", ip, port)
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      xyInstance:AddAccelAddress(ip, port, "udp")
    end
  end
end

-- Original source @XunYouBusinessLogic.lua, lines 108-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:ClearAccelerationAddresses]
XunYouBusinessLogic.ClearAccelerationAddresses = function()
  logerror("[XunYouBusinessLogic] ClearAccelerationAddresses")
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      xyInstance:ClearAccelerationAddresses(ip, port)
    end
  end
end

-- Original source @XunYouBusinessLogic.lua, lines 118-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:IsUDPProxy]
XunYouBusinessLogic.IsUDPProxy = function()
  local bIsUDPProxy = false
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      bIsUDPProxy = xyInstance:IsUDPProxy()
    end
  end
  logerror("[XunYouBusinessLogic] IsUDPProxy bIsUDPProxy:", bIsUDPProxy)
  return false
end

-- Original source @XunYouBusinessLogic.lua, lines 131-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:GetAccelerationStatus]
XunYouBusinessLogic.GetAccelerationStatus = function()
  local status = 0
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      status = xyInstance:GetAccelerationStatus()
    end
  end
  logerror("[XunYouBusinessLogic] GetAccelerationStatus status:", status)
  return status
end

-- Original source @XunYouBusinessLogic.lua, lines 144-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:GetWebUIUrl]
XunYouBusinessLogic.GetWebUIUrl = function(position)
  local webUrl = ""
  if IXunYou and IXunYou.GetXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      webUrl = xyInstance:GetWebUIUrl(position)
    end
  end
  logerror("[XunYouBusinessLogic] GetWebUIUrl webUrl:", webUrl)
  return webUrl
end

-- Original source @XunYouBusinessLogic.lua, lines 157-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:BeginRound]
XunYouBusinessLogic.BeginRound = function()
  logerror("[XunYouBusinessLogic] BeginRound")
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      local openId = Server.SDKInfoServer:GetOpenIdStr()
      local dsroomId = Server.MatchServer:GetDsRoomId()
      xyInstance:BeginRound(openId, dsroomId)
    end
  end
end

-- Original source @XunYouBusinessLogic.lua, lines 169-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:GameForeground]
XunYouBusinessLogic.GameForeground = function()
  logerror("[XunYouBusinessLogic] GameForeground")
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      xyInstance:GameForeground()
    end
  end
end

-- Original source @XunYouBusinessLogic.lua, lines 179-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:GameBackground]
XunYouBusinessLogic.GameBackground = function()
  logerror("[XunYouBusinessLogic] GameForeground")
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      xyInstance:GameBackground()
    end
  end
end

-- Original source @XunYouBusinessLogic.lua, lines 189-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.XunYouBusinessLogic][string:IsXunYouSpeedNow]
XunYouBusinessLogic.IsXunYouSpeedNow = function()
  local bXunYouEnabled = Module.NetworkBusiness:IsXunYouEnabled()
  if IXunYou then
    local xyInstance = IXunYou.GetXunYou()
    if xyInstance then
      if PLATFORM_WINDOWS then
        local state = xyInstance:GetAccelState(Module.NetworkBusiness.Config.XunYouID)
        logerror("[XunYouBusinessLogic] IsXunYouSpeedNow state:", state)
        return state == 1 or state == 2
      elseif bXunYouEnabled then
        return xyInstance:IsAccelOpened()
      else
        return false
      end
    end
  end
end

return XunYouBusinessLogic
