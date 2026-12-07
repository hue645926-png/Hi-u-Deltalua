-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LoginUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginUtil = {}

-- Original source @LoginUtil.lua, lines 9-41.
-- First live path: PRIMARY._G[string:LoginUtil][string:ParseLoginRet]
LoginUtil.LoginUtil_ParseLoginRet = function(ret)
  local tab = {}
  tab.methodID = ret.methodNameID
  tab.retCode = ret.retCode
  tab.thirdCode = ret.thirdCode
  tab.retMsg = ret.retMsg
  tab.openId = ret.openID
  tab.token = ret.token
  tab.tokenExpire = ret.tokenExpire
  tab.firstLogin = ret.firstLogin
  tab.regChannelDis = ret.regChannelDis
  tab.userName = ret.userName
  tab.gender = ret.gender
  tab.birthdate = ret.birthdate
  tab.pictureUrl = ret.pictureUrl
  tab.pf = ret.pf
  tab.pfKey = ret.pfKey
  tab.realNameAuth = ret.realNameAuth
  tab.channelId = ret.channelID
  tab.channel = ret.channel
  tab.channelInfo = ret.channelInfo
  tab.confirmCode = ret.confirmCode
  tab.confirmCodeExpireTime = ret.confirmCodeExpireTime
  tab.bindList = ret.bindList
  tab.extraJson = ret.extraJson
  tab.regionCode = ret.regionCode
  tab.playerAdultState = ret.playerAdultState
  if IsWeGameEnabled() and IsHD() then
    tab.wg_login_info = ret.wg_login_info
  end
  logtable(tab, true)
  return tab
end

-- Original source @LoginUtil.lua, lines 61-71.
-- First live path: PRIMARY._G[string:LoginUtil][string:ParseBaseRet]
LoginUtil.LoginUtil_ParseBaseRet = function(ret)
  local tab = {}
  tab.methodNameID = ret.methodNameID
  tab.retCode = ret.retCode
  tab.retMsg = ret.retMsg
  tab.thirdCode = ret.thirdCode
  tab.thirdMsg = ret.thirdMsg
  tab.extraJson = ret.extraJson
  logtable(tab, true)
  return tab
end

-- Original source @LoginUtil.lua, lines 73-80.
-- First live path: PRIMARY._G[string:LoginUtil][string:InitHearbeatConnect]
LoginUtil.LoginUtil_InitHearbeatConnect = function()
  Facade.ProtoManager:InitHeartBeatThread()
  Facade.ProtoManager:ResetSystemReconnectState()
  Facade.ProtoManager:StartHeartbeatTimer()
  Facade.ProtoManager:SetEnableReconnect(true)
  Module.GCloudSDK:InitWhenLoginSuccess()
end

-- Original source @LoginUtil.lua, lines 82-99.
-- First live path: PRIMARY._G[string:LoginUtil][string:IsSimulator]
LoginUtil.LoginUtil_IsSimulator = function()
  local isMobile = IsMobile()
  local isSimulator = false
  local isGamePad = false
  if isMobile then
    local UGameTss = import("DFMGameTss")
    local gameTssIns = UGameTss.Get(GetGameInstance())
    if gameTssIns then
      local emulatorName = gameTssIns:GetEmulatorName()
      logerror(StringUtil.SequentialFormat("[LoginUtil] GetClientType emulatorName:{0}", tostring(emulatorName)))
      if not string.isempty(emulatorName) and LoginUtil.IsSimulatorInWhiteList() == false then
        isSimulator = true
      end
    end
  end
  return isSimulator
end

-- Original source @LoginUtil.lua, lines 101-111.
-- First live path: PRIMARY._G[string:LoginUtil][string:IsSimulatorInWhiteList]
LoginUtil.LoginUtil_IsSimulatorInWhiteList = function()
  local UGameTss = import("DFMGameTss")
  local gameTssIns = UGameTss.Get(GetGameInstance())
  if gameTssIns then
    local emulatorName = gameTssIns:GetEmulatorName()
    return emulatorName == "YYX-CloudMatrix1" or emulatorName == "YYX-CloudMatrix2" or emulatorName == "YYX-CloudMatrix3" or false
  end
  return false
end

-- Original source @LoginUtil.lua, lines 113-116.
-- First live path: PRIMARY._G[string:LoginUtil][string:GetLoginTraceStr]
LoginUtil.LoginUtil_GetLoginTraceStr = function(zoneId, playerId)
  local trace = string.format("[LoginInfo]|zone=%d&playerID=%s&time=%d&duration=900", zoneId, playerId, os.time() - 60)
  return trace
end

-- Original source @LoginUtil.lua, lines 118-129.
-- First live path: PRIMARY._G[string:LoginUtil][string:GetLoginCodeStr]
LoginUtil.LoginUtil_GetLoginCodeStr = function(code)
  local region = 1
  if IsBuildRegionGlobal() then
    region = 2
  elseif IsBuildRegionGlobal() then
    region = 3
  end
  local codeStr = string.format("[LoginCode]|code=%d&region=%d", code, region)
  return codeStr
end

-- Original source @LoginUtil.lua, lines 131-137.
-- First live path: PRIMARY._G[string:LoginUtil][string:GetClientInfoStr]
LoginUtil.LoginUtil_GetClientInfoStr = function()
  local build_version = VersionUtil.GetVersionFull()
  local res_version = VersionUtil.GetResVersion()
  local lua_version = VersionUtil.GetLuaVersion()
  local clientinfo = string.format("[VersionInfo]|client_version=%s&res_version=%s&lua_version=%s", build_version, res_version, lua_version)
  return clientinfo
end

return LoginUtil
