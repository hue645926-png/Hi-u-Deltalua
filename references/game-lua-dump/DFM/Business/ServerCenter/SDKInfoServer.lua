-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.SDKInfoServer
-- Debug sources: @SDKInfoServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SDKInfoServer = {}

-- Original source @SDKInfoServer.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetConnectedUrl].<upvalue:log>
SDKInfoServer.GetConnectedUrl = function(...)
  loginfo("[SDKInfoServer]", ...)
end

-- Original source @SDKInfoServer.lua, lines 30-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:Ctor]
SDKInfoServer.Ctor = function(self)
  self.Events = {
    evtPlayerServerNameChanged = LuaEvent:NewIns("SDKInfoServer.evtPlayerServerNameChanged"),
    evtServerAddrSelect = LuaEvent:NewIns("SDKInfoServer.evtServerAddrSelect"),
    evtKeyNode = LuaEvent:NewIns("SDKInfoServer.evtKeyNode"),
    evtServerHotUpdateInfoChanged = LuaEvent:NewIns("SDKInfoServer.evtServerHotUpdateInfoChanged"),
    evtServerAddrNotfound = LuaEvent:NewIns("SDKInfoServer.evtServerAddrNotfound")
  }
  self._playerAdultState = -1
  self._bShouldBlockBrazilLootBoxForGa = true
  self._bShouldBlockBrazilLootBoxForGlobal = false
  self.netbarInfo = {}
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnStartReconnected, self._OnStartReconnected, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnDnsAsyncResloved, self._OnDnsAsyncResloved, self)
  self:InitDataBeforLogin()
end

-- Original source @SDKInfoServer.lua, lines 49-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetDefaultServerAddrKey]
SDKInfoServer.GetDefaultServerAddrKey = function(self)
  if not VersionUtil.IsShipping() then
    local UKismetSystemLibrary = import("KismetSystemLibrary")
    local command = string.lower(UKismetSystemLibrary.GetCommandLine())
    local pos = string.find(command, "-defaultserverkey=")
    if pos ~= nil then
      local zone_command = string.sub(command, pos + #"-defaultserverkey=", #command)
      logerror("SDKInfoServer:GetDefaultServerAddrKey defaultserverkey = ", zone_command)
      local CMDs = StringUtil.StringSplit(zone_command, " ")
      if 0 < #CMDs then
        local addrKey = CMDs[1]
        logerror("SDKInfoServer:GetDefaultServerAddrKey force set defaultServerAddrKey = ", addrKey)
        return addrKey
      else
        logerror("SDKInfoServer:GetDefaultServerAddrKey failed to force set defaultServerAddrKey, CMDs = ", table.dump(CMDs))
      end
    else
      logerror("SDKInfoServer:GetDefaultServerAddrKey -defaultserverkey not found ")
    end
  end
  local defaultServerAddrKey = "daily"
  if not VersionUtil.IsShipping() then
    defaultServerAddrKey = Facade.ConfigManager:GetString("LastServerKey", "")
    if defaultServerAddrKey and defaultServerAddrKey ~= "" then
      logerror("SDKInfoServer:GetDefaultServerAddrKey defaultServerAddrKey = ", defaultServerAddrKey)
      return defaultServerAddrKey
    end
  end
  local platFormName = UGameplayStatics.GetPlatformName()
  local envKey = VersionUtil.GetGameBuildConfiguration()
  if envKey == EGameBuildConfiguration.Default or envKey == EGameBuildConfiguration.Test then
    envKey = EGameBuildConfiguration.Daily
  end
  local serverAddrListAll = self:GetServerAddrList()
  for keyi, addr in pairs(serverAddrListAll) do
    if addr.TargetBuildConfiguration == envKey then
      defaultServerAddrKey = addr.KeyName
    end
  end
  logerror("SDKInfoServer:GetDefaultServerAddrKey last key = ", defaultServerAddrKey)
  return defaultServerAddrKey
end

-- Original source @SDKInfoServer.lua, lines 96-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetServerGroupList]
SDKInfoServer.GetServerGroupList = function(self)
  if self.serverGroupList then
    return self.serverGroupList
  end
  self.serverGroupList = {}
  local serverGroupCount = {}
  local serverGroupsNum = 0
  local serverAddrs = self:GetServerAddrList()
  for keyi, value in pairs(serverAddrs) do
    if value then
      local groupName = tostring(value.groupName)
      if serverGroupCount[groupName] == nil then
        serverGroupCount[groupName] = 1
        serverGroupsNum = serverGroupsNum + 1
        table.insert(self.serverGroupList, {name = groupName, order = serverGroupsNum})
      else
        serverGroupCount[groupName] = serverGroupCount[groupName] + 1
      end
    end
  end

  local function fSortGroup(a, b)
    if a and b then
      return a.order < b.order
    end
  end

  table.sort(self.serverGroupList, fSortGroup)
  return self.serverGroupList
end

-- Original source @SDKInfoServer.lua, lines 130-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetServerAddrList]
SDKInfoServer.GetServerAddrList = function(self)
  local playerInfo = self:GetGamePlayerInfo()

  local function fSortAddr(a, b)
    if a and b then
      return tostring(a.displayName) < tostring(b.displayName)
    end
  end

  if playerInfo then
    self.serverAddrList = {}
    local serverAddrListOriginal
    if VersionUtil.IsRelease() then
      serverAddrListOriginal = Facade.TableManager:GetTable("ServerAddrRelease")
    else
      serverAddrListOriginal = MapleLogic.GetServerAddrInfo()
      serverAddrListOriginal = serverAddrListOriginal or Facade.TableManager:GetTable("ServerAddr")
    end
    local isNoEditor = not IsInEditor()
    for key, addr in pairs(serverAddrListOriginal) do
      local useThisAddr = true
      if useThisAddr and isNoEditor and addr.bEditorOnly then
        useThisAddr = false
      end
      if useThisAddr and VersionUtil.IsShipping() and addr.TargetBuildConfiguration ~= VersionUtil.GetGameBuildConfiguration() then
        useThisAddr = false
      end
      if (not isNoEditor or not addr.bEditorOnly) and PLATFORM_WINDOWS then
        useThisAddr = true
      end
      if useThisAddr then
        addr.KeyName = key
        table.insert(self.serverAddrList, addr)
      end
    end
    table.sort(self.serverAddrList, fSortAddr)
  end
  return self.serverAddrList or {}
end

-- Original source @SDKInfoServer.lua, lines 180-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetMapleServerUrl]
SDKInfoServer.SetMapleServerUrl = function(self, retUrl)
  log("SDKInfoServer:SetMapleServerUrl", retUrl)
  local mapleServerUrl = retUrl
  local serverAddrKey = "customize"
  self:SetSelectAddrKey(serverAddrKey, mapleServerUrl)
end

-- Original source @SDKInfoServer.lua, lines 187-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:InitDataBeforLogin]
SDKInfoServer.InitDataBeforLogin = function(self)
  local url = UGameVersionUtils.GetLauncherParamsByKey("ip")
  if url ~= nil and url ~= "" then
    local ip, port = string.match(url, "(.*):(.*)")
    if ip ~= nil and ip ~= "" and port ~= nil and port ~= "" then
      local serverAddr = {
        ip = ip,
        port = port,
        Urls = {url}
      }
      self:SetSelectAddrKey("customize", url)
      return
    end
  end
  self._gvoiceURL = ""
  local openId = Facade.ConfigManager:GetString("lastOpenId", "")
  self:SetOpenId(openId)
  if IsWeGameEnabled() then
  end
end

-- Original source @SDKInfoServer.lua, lines 216-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetSelectAddrKey]
SDKInfoServer.SetSelectAddrKey = function(self, key, addrStr)
  logerror("SDKInfoServer:SetSelectAddrKey key = ", key)
  self:SetServerAddrKey(key)
  self:UpdateServerAddr(key, addrStr)
end

-- Original source @SDKInfoServer.lua, lines 223-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetSelectAddrKey]
SDKInfoServer.GetSelectAddrKey = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    local serverKey = playerInfo:GetServerAddrKey()
    if not serverKey or serverKey == "" then
      serverKey = self:GetDefaultServerAddrKey()
      self:UpdateServerAddr(serverKey)
    end
    log("[GetSelectAddrKey] ", serverKey)
    return serverKey
  else
    log("[GetSelectAddrKey] playerInfo is nil")
    return nil
  end
end

-- Original source @SDKInfoServer.lua, lines 240-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:FindABTestKey]
SDKInfoServer.FindABTestKey = function(self, key)
  logwarning("FindABTestKey:origin keyName", key)
  local openId = self:GetOpenId()
  local ABTestKey = key
  if math.abs(openId) % 2 == 1 then
    ABTestKey = ABTestKey .. "_abtest_a"
  else
    ABTestKey = ABTestKey .. "_abtest_b"
  end
  logwarning("SDKInfoServer:FindABTestKey target keyName", ABTestKey)
  local hasKey, selectedServerAddr = self:GetServerAddrByKey(ABTestKey)
  if hasKey and selectedServerAddr then
    logwarning("SDKInfoServer:Find ABTestKey, keyName", ABTestKey)
  else
    logwarning("SDKInfoServer: not Find ABTestKey,keyName", ABTestKey)
  end
  return hasKey, ABTestKey
end

-- Original source @SDKInfoServer.lua, lines 263-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetServerAddrKey]
SDKInfoServer.SetServerAddrKey = function(self, key)
  local hasKey, ABTestKey = self:FindABTestKey(key)
  if hasKey and ABTestKey then
    logwarning("SDKInfoServer:SetServerAddrKey originKeyName targetKeyName", key, ABTestKey)
    key = ABTestKey
  end
  self:SaveServerAddr(key)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and key then
    playerInfo:SetServerAddrKey(key)
  else
    log("[SetServerAddrKey] key or playerInfo is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 279-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetServerName]
SDKInfoServer.GetServerName = function(self)
  local addr = self:GetServerAddr()
  if addr and addr.displayName and addr.displayName ~= "" then
    return addr.displayName
  elseif addr and addr.ip and addr.port then
    return addr.ip .. ":" .. addr.port
  else
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 292-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetLauncherServerInfo]
SDKInfoServer.SetLauncherServerInfo = function(self, selectedServerKey, serverName, addrStr)
  if addrStr ~= nil then
    log("WeGame Launcher Connect With ip:port", addrStr)
    local tmpIpPort = string.split(addrStr, ":")
    local ip, port = tmpIpPort[1], tmpIpPort[2]
    Facade.ConfigManager:SetString("customizeIpPort", string.format("%s:%s", ip, port))
    Facade.ConfigManager:SetString("LastLauncherServerName", serverName)
    self:SetServerAddrKey("customize")
  else
    logerror("SDKInfoServer:SetLauncherServerInfo error, empty ip:port")
  end
end

-- Original source @SDKInfoServer.lua, lines 306-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetServerAddrByKey]
SDKInfoServer.GetServerAddrByKey = function(self, addrKey)
  local serverAddrListAll = self:GetServerAddrList()
  local hasKey = false
  local selectedServerAddr
  for keyi, value in pairs(serverAddrListAll) do
    if value and string.lower(value.KeyName) == string.lower(addrKey) then
      hasKey = true
      selectedServerAddr = value
      break
    end
  end
  return hasKey, selectedServerAddr
end

-- Original source @SDKInfoServer.lua, lines 320-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:UpdateServerAddr]
SDKInfoServer.UpdateServerAddr = function(self, selectedServerKey, addrStr)
  if selectedServerKey == "customize" and addrStr then
    local tmpIpPort = string.split(addrStr, ":")
    local ip, port = tmpIpPort[1], tmpIpPort[2]
    Facade.ConfigManager:SetString("customizeIpPort", string.format("%s:%s", ip, port))
    self:SetServerAddrKey(selectedServerKey)
    logerror("SDKInfoServer:UpdateServerAddr customize", selectedServerKey, addrStr)
    return
  end
  if selectedServerKey and selectedServerKey ~= "" then
    local hasKey, selectedServerAddr = self:GetServerAddrByKey(selectedServerKey)
    if hasKey then
      self:SetServerAddrKey(selectedServerKey)
    end
    logerror("SDKInfoServer:UpdateServerAddr by key", selectedServerKey, hasKey)
  end
end

-- Original source @SDKInfoServer.lua, lines 338-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetConnectedUrl]
SDKInfoServer.GetConnectedUrl__L338_346 = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetConnectedUrl()
  else
    log("[GetConnectedUrl] connectedUrl is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 348-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetConnectedIP]
SDKInfoServer.GetConnectedIP = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetConnectedRealIp()
  else
    log("[GetConnectedIP] connectedIP is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 358-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetGamePlayerInfo]
SDKInfoServer.GetGamePlayerInfo = function(self)
  local UDFMGamePlayerInfo = import("DFMGamePlayerInfo")
  local DFMGamePlayerInfoIns = UDFMGamePlayerInfo.Get(GetGameInstance())
  return DFMGamePlayerInfoIns
end

-- Original source @SDKInfoServer.lua, lines 364-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetServerAddr]
SDKInfoServer.GetServerAddr = function(self)
  local serverKey = self:GetSelectAddrKey()
  local openId = self:GetOpenId()
  if serverKey then
    local hasKey, selectedServerAddr = self:GetServerAddrByKey(serverKey)
    if hasKey then
      return selectedServerAddr
    elseif serverKey == "customize" then
      local addrStr = Facade.ConfigManager:GetString("customizeIpPort")
      local tmpIpPort = string.split(addrStr, ":")
      local ip, port = tmpIpPort[1], tmpIpPort[2]
      local serverAddr = {
        ip = ip,
        port = port,
        Urls = {addrStr}
      }
      return serverAddr
    end
    log("GetServerAddr ", serverKey, hasKey)
  else
    log("GetServerAddr is nil")
    return nil
  end
end

-- Original source @SDKInfoServer.lua, lines 386-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetServerAddrDisplay]
SDKInfoServer.GetServerAddrDisplay = function(self)
  local serverAddr = self:GetServerAddr()
  return self:GetServerAddrDisplayWithFormat(serverAddr)
end

-- Original source @SDKInfoServer.lua, lines 391-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetServerAddrDisplayWithFormat]
SDKInfoServer.GetServerAddrDisplayWithFormat = function(self, serverAddrRow)
  if serverAddrRow then
    local serverAddr = serverAddrRow
    local urlsNum = #serverAddr.Urls or 0
    if serverAddr.displayName then
      if 1 < urlsNum and not VersionUtil.IsShipping() then
        return serverAddr.displayName .. "(" .. urlsNum .. " urls)"
      else
        return serverAddr.displayName
      end
    else
      return serverAddr.ip .. ":" .. serverAddr.port
    end
  end
  return ""
end

-- Original source @SDKInfoServer.lua, lines 408-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SaveServerAddr]
SDKInfoServer.SaveServerAddr = function(self, serverKey)
  serverKey = setdefault(serverKey, "")
  Facade.ConfigManager:SetString("LastServerKey", serverKey)
end

-- Original source @SDKInfoServer.lua, lines 413-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetOpenId]
SDKInfoServer.SetOpenId = function(self, OpenId)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and OpenId then
    if type(OpenId) == "string" then
      playerInfo:SetOpenIdStr(OpenId)
    elseif type(OpenId) == "number" then
      playerInfo:SetOpenId(OpenId)
    else
      log("[SetOpenId] openId is not number or string")
    end
    local UGameSDKManager = import("GameSDKManager")
    local gameSDKManager = UGameSDKManager.Get(GetGameInstance())
    if gameSDKManager ~= nil then
      gameSDKManager:SetOpenId(OpenId)
    end
  else
    log("[SetOpenId] openId is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 433-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetOpenId]
SDKInfoServer.GetOpenId = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetOpenId()
  else
    log("[GetOpenId] openId is nil")
    return 0
  end
end

-- Original source @SDKInfoServer.lua, lines 443-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetOpenIdStr]
SDKInfoServer.GetOpenIdStr = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetOpenIdStr()
  else
    log("[GetOpenId] openId is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 453-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetUserName]
SDKInfoServer.SetUserName = function(self, UserName)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and UserName then
    playerInfo:SetUsername(UserName)
  else
    log("[SetUserName] UserName is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 462-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetUserName]
SDKInfoServer.GetUserName = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetUsername()
  else
    log("[GetUserName] UserName is nil")
    return "Err UserName"
  end
end

-- Original source @SDKInfoServer.lua, lines 472-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetPictureUrl]
SDKInfoServer.SetPictureUrl = function(self, url)
  if IsXboxSeries() or IsPS5Family() then
    log("[VTS] [SetPictureUrl] skip set pirture url")
    return
  end
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and url then
    playerInfo:SetPictureUrl(url)
  else
    log("[SetPictureUrl] url is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 489-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetPictureUrl]
SDKInfoServer.GetPictureUrl = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetPictureUrl()
  else
    log("[GetPictureUrl] url is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 499-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetAppId]
SDKInfoServer.GetAppId = function(self)
  local channelId = self:GetChannel()
  if channelId == EChannelType.kChannelQQ then
    return UAppSetting.Get().QQAppId
  elseif channelId == EChannelType.kChannelWechat then
    return UAppSetting.Get().WeixinAppId
  end
  return ""
end

-- Original source @SDKInfoServer.lua, lines 509-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetChannel]
SDKInfoServer.GetChannel = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetChannelID()
  else
    log("[GetChannel] channel is nil")
    return 0
  end
end

-- Original source @SDKInfoServer.lua, lines 519-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetChannel]
SDKInfoServer.SetChannel = function(self, channelId)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and channelId then
    playerInfo:SetChannelID(channelId)
  else
    log("[SetChannelID] channel is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 530-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetConfigChannelIdNumber]
SDKInfoServer.GetConfigChannelIdNumber = function(self)
  if IsBuildRegionCN() and PLATFORM_WINDOWS then
    return 10430644
  end
  return self:GetConfigChannelId()
end

-- Original source @SDKInfoServer.lua, lines 537-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetConfigChannelId]
SDKInfoServer.GetConfigChannelId = function(self)
  local configChannelId = ""
  if IsBuildRegionCN() then
    if PLATFORM_OPENHARMONY then
      return "39000001"
    end
    if VersionUtil.IsGameChannelSteam() then
      configChannelId = tostring(EChannelType.kChannelSteam)
    else
      local UDFMGameLogin = import("DFMGameLogin")
      local loginIns = UDFMGameLogin.Get(GetGameInstance())
      if loginIns then
        configChannelId = loginIns:GetConfigChannelID()
      else
        configChannelId = "0"
      end
    end
  elseif IsBuildRegionGlobal() then
    if IsMobile() then
      configChannelId = tostring(self:GetStoreChannel())
    elseif IsWindows() then
      configChannelId = tostring(VersionUtil.GetLauncherChannel())
    elseif VersionUtil.IsGameChannelOfficial() then
      configChannelId = tostring(EChannelType.kChannelLevelInfinite)
    elseif VersionUtil.IsGameChannelWeGame() then
      configChannelId = tostring(EChannelType.kChannelLevelInfinite)
    elseif VersionUtil.IsGameChannelSteam() then
      configChannelId = tostring(EChannelType.kChannelSteam)
    elseif VersionUtil.IsGameChannelEpic() then
      configChannelId = tostring(EChannelType.kChannelLevelInfinite)
    elseif VersionUtil.IsGameChannelGoogle() then
      configChannelId = tostring(EChannelType.kChannelGooglePlay)
    else
      configChannelId = tostring(self:GetChannel())
    end
  elseif IsBuildRegionGA() then
    if IsMobile() then
      configChannelId = tostring(self:GetStoreChannel())
    elseif IsWindows() then
      configChannelId = tostring(VersionUtil.GetLauncherChannel())
    else
      configChannelId = tostring(EChannelType.kChannelGarena)
    end
  end
  return configChannelId
end

-- Original source @SDKInfoServer.lua, lines 589-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetStoreChannel]
SDKInfoServer.GetStoreChannel = function(self)
  if PLATFORM_ANDROID and not IsBuildRegionCN() then
    if self._storeChannel then
      return self._storeChannel
    end
    if UGameVersionUtils.IsAndroidAppBundle() then
      self._storeChannel = 1
      logerror("SDKInfoServer:GetStoreChannel is aab")
    else
      logerror("SDKInfoServer:GetStoreChannel is apk")
      local UDFMGameLogin = import("DFMGameLogin")
      local loginIns = UDFMGameLogin.Get(GetGameInstance())
      if loginIns then
        self._storeChannel = loginIns:GetStoreChannel() or 0
      end
      if IsChannelStoreAPK() then
        self._storeChannel = self._storeChannel + 10000
      end
      if self._storeChannel <= 1 then
        logerror("SDKInfoServer:GetStoreChannel is apk self._storeChannel == ", self._storeChannel)
        self._storeChannel = 20000000
      end
    end
    logerror("SDKInfoServer:GetStoreChannel self._storeChannel", self._storeChannel)
    return self._storeChannel
  end
  return 0
end

-- Original source @SDKInfoServer.lua, lines 624-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsAndroidAppStoreChannel]
SDKInfoServer.IsAndroidAppStoreChannel = function(self)
  if PLATFORM_ANDROID and not IsBuildRegionCN() then
    local bIsAAB = UGameVersionUtils.IsAndroidAppBundle()
    return bIsAAB
  end
  return false
end

-- Original source @SDKInfoServer.lua, lines 634-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsAndroidSelfPublishChannel]
SDKInfoServer.IsAndroidSelfPublishChannel = function(self)
  if PLATFORM_ANDROID and not IsBuildRegionCN() then
    local channel = self:GetStoreChannel()
    if 20000000 <= channel and channel <= 20001000 then
      return true
    end
  end
  return false
end

-- Original source @SDKInfoServer.lua, lines 656-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetToken]
SDKInfoServer.GetToken = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetToken()
  else
    log("[GetToken] token is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 666-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetToken]
SDKInfoServer.SetToken = function(self, token)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and token and token ~= "" then
    playerInfo:SetToken(token)
  else
    log("[SetToken] token is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 675-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:ParsePayToken]
SDKInfoServer.ParsePayToken = function(self, channelInfo)
  if string.isempty(channelInfo) then
    logerror("[SDKInfoServer] ParsePayToken channelInfo is nil")
    return
  end
  logerror("[SDKInfoServer] ParsePayToken channelInfo:", channelInfo)
  local Json = require("DFM.YxFramework.Plugin.Json.Json").createJson()
  local info = Json.decode(channelInfo)
  if info ~= nil then
    local payToken = info.pay_token or ""
    local playerInfo = self:GetGamePlayerInfo()
    if playerInfo and payToken then
      playerInfo:SetPayToken(payToken)
    else
      log("[SetToken] payToken is nil")
    end
    self:SetCoreUserId(info.garena_sns_openid or "")
    if not IsHD() and not info.garena_sns_openid then
      self:SetCoreUserId(info.uid or "")
    end
    local acessToken = info.access_token or ""
    if not IsHD() and IsBuildRegionGA() then
      acessToken = info.token or ""
    end
    if playerInfo and acessToken then
      playerInfo:SetAccessToken(acessToken)
    end
    local refreshToken = info.refresh_token or ""
    if playerInfo and refreshToken then
      playerInfo:SetRefreshToken(refreshToken)
    end
    if IsBuildRegionCN() and info.health_game_ext then
      local healthInfo = Json.decode(info.health_game_ext)
      if healthInfo and healthInfo.prajna_ext and healthInfo.prajna_ext ~= "" then
        local prajnaInfo = Json.decode(healthInfo.prajna_ext)
        if prajnaInfo then
          local adultType = prajnaInfo.adultType
          self:SetPlayerAdultState(adultType)
        end
      end
    end
  end
end

-- Original source @SDKInfoServer.lua, lines 725-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetAccessToken]
SDKInfoServer.GetAccessToken = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetAccessToken()
  else
    log("[GetAccessToken] AccessToken is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 735-743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetRefreshToken]
SDKInfoServer.GetRefreshToken = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetRefreshToken()
  else
    log("[GetRefreshToken] RefreshToken is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 745-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetPayToken]
SDKInfoServer.GetPayToken = function(self)
  if IsBuildRegionGlobal() then
    return "hy_openkey"
  end
  if IsHD() then
    return self:GetToken()
  end
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetPayToken()
  else
    log("[GetPayToken] payToken is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 763-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetCoreUserId]
SDKInfoServer.GetCoreUserId = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetCoreUserId()
  else
    log("[GetCoreUserId] CoreUserId is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 772-779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetCoreUserId]
SDKInfoServer.SetCoreUserId = function(self, coreUserId)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and coreUserId then
    playerInfo:SetCoreUserId(coreUserId)
  else
    log("[SetCoreUserId] coreUserId is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 781-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetPF]
SDKInfoServer.SetPF = function(self, pf)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and pf then
    logerror("SDKInfoServer:SetPF pf:", pf)
    if PLATFORM_WINDOWS and IsBuildRegionGlobal() and VersionUtil.IsGameChannelEpic() then
      pf = pf:gsub("([^%-]+%-)([^%-]+%-)([^%-]+%-)([^%-]+)", "%1%2%3Epic")
      logerror("SDKInfoServer:SetPF pf epic:", pf)
    end
    playerInfo:SetPf(pf)
  else
    log("[SetPF] pf is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 795-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetPF]
SDKInfoServer.GetPF = function(self)
  if IsConsole() then
    return "xxx-xxx-gameconsole"
  end
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetPf()
  else
    log("[GetPF] pf is nil")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 811-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetPFKey]
SDKInfoServer.SetPFKey = function(self, pfKey)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and pfKey then
    playerInfo:SetPfKey(pfKey)
  else
    log("[SetPFKey] pf is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 820-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetPFKey]
SDKInfoServer.GetPFKey = function(self)
  if IsBuildRegionGlobal() then
    return "hy_pfkey"
  end
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetPfKey()
  else
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 834-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetAreaId]
SDKInfoServer.SetAreaId = function(self, areaId)
  if not IsConsole() then
    return
  end
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo and areaId then
    playerInfo:SetAreaId(areaId)
  else
    log("[SetAreaId] areaId is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 847-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetAreaId]
SDKInfoServer.GetAreaId = function(self)
  if not IsConsole() then
    return
  end
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetAreaId()
  else
    log("[GetAreaId] playerInfo is nil")
    return 1
  end
end

-- Original source @SDKInfoServer.lua, lines 862-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:ParseExtraJson]
SDKInfoServer.ParseExtraJson = function(self, extraJson)
  if string.isempty(extraJson) then
    logerror("[SDKInfoServer] ParseExtraJson extraJson is nil")
    return
  end
  loginfo("[SDKInfoServer] ParseExtraJson extraJson:", extraJson)
  local Json = require("DFM.YxFramework.Plugin.Json.Json").createJson()
  local info = Json.decode(extraJson)
  local platform = string.match(extraJson, "platform=([^\"}]+)")
  if platform then
    platform = platform:gsub("\\", "")
    loginfo("[SDKInfoServer] ParseExtraJson platform:", platform)
    if platform == "1" then
      self:SetLoginSubChannelID(EChannelType.kChannelGarena)
    elseif platform == "3" then
      self:SetLoginSubChannelID(EChannelType.kChannelFacebook)
    elseif platform == "8" then
      self:SetLoginSubChannelID(EChannelType.kChannelGooglePlay)
    elseif platform == "10" then
      self:SetLoginSubChannelID(EChannelType.kChannelApple)
    end
  else
    loginfo("[SDKInfoServer] ParseExtraJson platform is nil")
  end
  if info ~= nil then
    if IsBuildRegionGlobal() then
      local get_status_rsp = info.get_status_rsp
      if get_status_rsp then
        local regionCode = get_status_rsp.region
        if string.isempty(regionCode) then
          loginfo("[SDKInfoServer] ParseExtraJson regionCode is nil")
        else
          self:SetRegionCode(regionCode)
          loginfo("[SDKInfoServer] ParseExtraJson regionCode:", regionCode)
        end
        local adult_check_status = get_status_rsp.adult_check_status or 0
        loginfo("[SDKInfoServer] ParseExtraJson adult_check_status:", adult_check_status)
        self:SetPlayerAdultState(adult_check_status)
      end
    end
  else
    logwarning("[SDKInfoServer] ParseExtraJson get_status_rsp is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 907-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetRegionCode]
SDKInfoServer.SetRegionCode = function(self, regionNumericCode)
  if string.isempty(regionNumericCode) then
    logerror("[SDKInfoServer] SetRegionCode regionNumericCode is nil")
    return
  end
  logerror("[SDKInfoServer] SetRegionCode regionNumericCode:", regionNumericCode)
  local dt = Facade.TableManager:GetTable("RegionCode")
  if dt then
    local regionCodeConfig = dt[regionNumericCode]
    if regionCodeConfig then
      self._regionCode = regionCodeConfig.RegionCode
      self._currencyCode = regionCodeConfig.CurrencyCode
      loginfo("[SDKInfoServer] SetRegionCode regionCode:", self._regionCode, "--currencyCode:", self._currencyCode)
    else
      logwarning("[SDKInfoServer] SetRegionCode regionCodeConfig is nil")
    end
  else
    logwarning("[SDKInfoServer] SetRegionCode dt is nil")
  end
  self._regionNumericCode = regionNumericCode
end

-- Original source @SDKInfoServer.lua, lines 930-932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetRegionNumericCode]
SDKInfoServer.GetRegionNumericCode = function(self)
  return self._regionNumericCode
end

-- Original source @SDKInfoServer.lua, lines 935-937.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetRegionCode]
SDKInfoServer.GetRegionCode = function(self)
  return self._regionCode or ""
end

-- Original source @SDKInfoServer.lua, lines 940-942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetCurrencyCode]
SDKInfoServer.GetCurrencyCode = function(self)
  return self._currencyCode or ""
end

-- Original source @SDKInfoServer.lua, lines 944-960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetRegionNumericCodeByRegionCode]
SDKInfoServer.GetRegionNumericCodeByRegionCode = function(self, RegionNumericCode)
  logerror("[SDKInfoServer] GetRegionNumericCodeByRegionCode regionNumericCode:", RegionNumericCode)
  if string.isempty(RegionNumericCode) then
    logerror("[SDKInfoServer] GetRegionNumericCodeByRegionCode regionNumericCode is nil")
    return
  end
  local dt = Facade.TableManager:GetTable("RegionCode")
  if dt then
    for k, v in pairs(dt) do
      if RegionNumericCode == v.NumericCode then
        return v.RegionCode
      end
    end
  else
    logerror("[SDKInfoServer] GetRegionNumericCodeByRegionCode dt is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 962-1000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetRegionCodeByCurrencyCode]
SDKInfoServer.GetRegionCodeByCurrencyCode = function(self, CurrencyCode)
  logerror("[SDKInfoServer] GetRegionCodeByCurrencyCode CurrencyCode:", CurrencyCode)
  if string.isempty(CurrencyCode) then
    logerror("[SDKInfoServer] GetRegionCodeByCurrencyCode CurrencyCode is nil, fallback to US/USD")
    return "US", "USD"
  end
  if IsHD() and not Server.PayServer:IsGoogleEnable() then
    local dt = Facade.TableManager:GetTable("RegionCode")
    if dt then
      for k, v in pairs(dt) do
        if CurrencyCode == v.CurrencyCode then
          return v.RegionCode
        end
      end
      logerror("[SDKInfoServer] GetRegionCodeByCurrencyCode PC Region not found, fallback to US/USD")
    else
      logerror("[SDKInfoServer] GetRegionCodeByCurrencyCode PC dt is nil, fallback to US/USD")
    end
    return "US", "USD"
  else
    local dt = Facade.TableManager:GetTable("CurrencyCodeLUTConfig")
    if dt then
      for k, v in pairs(dt) do
        if CurrencyCode == v.CurrencyCode then
          if PLATFORM_IOS then
            return v.AppleRegionCode
          elseif PLATFORM_ANDROID or Server.PayServer:IsGoogleEnable() then
            return v.GoogleRegionCode
          end
        end
      end
      logerror("[SDKInfoServer] GetRegionCodeByCurrencyCode Mobile LUT failed, fallback to US/USD")
      return "US", "USD"
    else
      logerror("[SDKInfoServer] GetRegionCodeByCurrencyCode Mobile CurrencyCodeLUTConfig is nil")
      return "US", "USD"
    end
  end
end

-- Original source @SDKInfoServer.lua, lines 1003-1024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetFirstLoginRegion]
SDKInfoServer.SetFirstLoginRegion = function(self, numericCode)
  numericCode = string.format("%03d", tonumber(numericCode))
  loginfo("[SDKInfoServer] SetFirstLoginRegion regionNumericCode:", numericCode)
  if string.isempty(numericCode) then
    logwarning("[SDKInfoServer] SetFirstLoginRegion regionNumericCode is nil")
    return
  end
  local dt = Facade.TableManager:GetTable("RegionCode")
  if dt then
    local regionCodeConfig = dt[numericCode]
    if regionCodeConfig then
      self._firstLoginRegionCode = regionCodeConfig.RegionCode
      self._firstLoginCurrencyCode = regionCodeConfig.CurrencyCode
      loginfo("[SDKInfoServer] SetFirstLoginRegion regionCode:", self._firstLoginRegionCode, "--currencyCode:", self._currencyCode)
    else
      logwarning("[SDKInfoServer] SetFirstLoginRegion regionCodeConfig is nil")
    end
  else
    logwarning("[SDKInfoServer] SetFirstLoginRegion dt is nil")
  end
  self._firstLoginRegionNumericCode = numericCode
end

-- Original source @SDKInfoServer.lua, lines 1027-1045.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetCurrentLoginRegion]
SDKInfoServer.SetCurrentLoginRegion = function(self, numericCode)
  loginfo("[SDKInfoServer] SetCurrentLoginRegion regionNumericCode:", numericCode)
  if string.isempty(numericCode) then
    logwarning("[SDKInfoServer] SetCurrentLoginRegion regionNumericCode is nil")
    return
  end
  local dt = Facade.TableManager:GetTable("RegionCode")
  if dt then
    local regionCodeConfig = dt[numericCode]
    if regionCodeConfig then
      self._currentLoginRegionCode = regionCodeConfig.RegionCode
      loginfo("[SDKInfoServer] SetCurrentLoginRegion regionCode:", self._currentLoginRegionCode)
    else
      logwarning("[SDKInfoServer] SetCurrentLoginRegion regionCodeConfig is nil")
    end
  else
    logwarning("[SDKInfoServer] SetCurrentLoginRegion dt is nil")
  end
end

-- Original source @SDKInfoServer.lua, lines 1047-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetFirstLoginRegion]
SDKInfoServer.GetFirstLoginRegion = function(self)
  return self._firstLoginRegionCode or ""
end

-- Original source @SDKInfoServer.lua, lines 1051-1053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetFirstLoginCurrency]
SDKInfoServer.GetFirstLoginCurrency = function(self)
  return self._firstLoginCurrencyCode or ""
end

-- Original source @SDKInfoServer.lua, lines 1055-1057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetCurrentLoginRegion]
SDKInfoServer.GetCurrentLoginRegion = function(self)
  return self._currentLoginRegionCode or ""
end

-- Original source @SDKInfoServer.lua, lines 1060-1067.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetGVoiceURL]
SDKInfoServer.SetGVoiceURL = function(self, url)
  loginfo("[SDKInfoServer] SetGVoiceURL url:", url)
  if string.isempty(url) then
    logerror("[SDKInfoServer] SetGVoiceURL url is nil")
    return
  end
  self._gvoiceURL = url
end

-- Original source @SDKInfoServer.lua, lines 1069-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetGVoiceURL]
SDKInfoServer.GetGVoiceURL = function(self)
  return self._gvoiceURL
end

-- Original source @SDKInfoServer.lua, lines 1079-1093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:ParsePlayerAdultState]
SDKInfoServer.ParsePlayerAdultState = function(self, playerAdultState)
  loginfo("[SDKInfoServer] ParsePlayerAdultState playerAdultState:", playerAdultState)
  if playerAdultState == 0 then
    playerAdultState = -1
  elseif playerAdultState == 1 then
    playerAdultState = -1
  elseif playerAdultState == 2 then
    playerAdultState = 0
  elseif playerAdultState == 3 then
    playerAdultState = 1
  else
    playerAdultState = 0
  end
  self:SetPlayerAdultState(playerAdultState)
end

-- Original source @SDKInfoServer.lua, lines 1095-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetPlayerAdultState]
SDKInfoServer.SetPlayerAdultState = function(self, playerAdultState)
  logerror("[SDKInfoServer] SetPlayerAdultState playerAdultState:", playerAdultState)
  self._playerAdultState = playerAdultState or -1
end

-- Original source @SDKInfoServer.lua, lines 1101-1107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetShouldBlockGAMinorChat]
SDKInfoServer.GetShouldBlockGAMinorChat = function(self)
  if self:IsRegionBrazilGlobal() then
    return self:GetPlayerAdultState() ~= 1
  end
  return self._bShouldBlockGAMinorChat or false
end

-- Original source @SDKInfoServer.lua, lines 1109-1111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetShouldBlockGAMinorChat]
SDKInfoServer.SetShouldBlockGAMinorChat = function(self, bShouldBlockGAMinorChat)
  self._bShouldBlockGAMinorChat = bShouldBlockGAMinorChat
end

-- Original source @SDKInfoServer.lua, lines 1114-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetGlobalRiskCtrlCheck]
SDKInfoServer.GetGlobalRiskCtrlCheck = function(self)
  local bIsInSpecificArea = self:IsRegionJapan() or self:IsRegionKorea()
  return Server.SDKInfoServer:GetPlayerAdultState() <= 0 and bIsInSpecificArea
end

-- Original source @SDKInfoServer.lua, lines 1122-1140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetShouldBlockBrazilLootBox]
SDKInfoServer.GetShouldBlockBrazilLootBox = function(self, needShowTips)
  loginfo("[SDKInfoServer] GetShouldBlockBrazilLootBox _bShouldBlockBrazilLootBoxForGa:", self._bShouldBlockBrazilLootBoxForGa, " _bShouldBlockBrazilLootBoxForGlobal:", self._bShouldBlockBrazilLootBoxForGlobal, "needShowTips", needShowTips, "IsRegionBrazilGAAndBuildGA", self:IsRegionBrazilGAAndBuildGA(), "IsRegionBrazilGlobal", self:IsRegionBrazilGlobal())
  if self._bShouldBlockBrazilLootBoxForGa and self:IsRegionBrazilGAAndBuildGA() or self._bShouldBlockBrazilLootBoxForGlobal and self:IsRegionBrazilGlobal() then
    if needShowTips == true then
      LuaGlobalEvents.evtManagerShowConfirm:Invoke(Module.SystemSetting.Config.Loc.BrazilCantUseTip, nil, nil, "-1", Module.SystemSetting.Config.Loc.Confirm)
    end
    return true
  end
  return false
end

-- Original source @SDKInfoServer.lua, lines 1146-1148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetPlayerAdultState]
SDKInfoServer.GetPlayerAdultState = function(self)
  return self._playerAdultState or -1
end

-- Original source @SDKInfoServer.lua, lines 1150-1152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsRegionJapan]
SDKInfoServer.IsRegionJapan = function(self)
  return self:GetRegionCode() == "JP" and IsBuildRegionGlobal()
end

-- Original source @SDKInfoServer.lua, lines 1154-1156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsRegionKorea]
SDKInfoServer.IsRegionKorea = function(self)
  return self:GetRegionCode() == "KR" and IsBuildRegionGlobal()
end

-- Original source @SDKInfoServer.lua, lines 1158-1160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsRegionBrazilGlobal]
SDKInfoServer.IsRegionBrazilGlobal = function(self)
  return self:GetRegionCode() == "BR" and IsBuildRegionGlobal()
end

-- Original source @SDKInfoServer.lua, lines 1162-1164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsRegionVietnam]
SDKInfoServer.IsRegionVietnam = function(self)
  return (self:GetRegionCode() == "VN" or self:GetFirstLoginRegion() == "VN") and IsBuildRegionGA()
end

-- Original source @SDKInfoServer.lua, lines 1166-1168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsRegionBrazilGA]
SDKInfoServer.IsRegionBrazilGA = function(self)
  return self:GetRegionCode() == "BR" or self:GetFirstLoginRegion() == "BR"
end

-- Original source @SDKInfoServer.lua, lines 1170-1172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsRegionBrazilGAAndBuildGA]
SDKInfoServer.IsRegionBrazilGAAndBuildGA = function(self)
  return (self:GetRegionCode() == "BR" or self:GetFirstLoginRegion() == "BR") and IsBuildRegionGA()
end

-- Original source @SDKInfoServer.lua, lines 1174-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:IsAnyRegionAmerica]
SDKInfoServer.IsAnyRegionAmerica = function(self)
  return (self:GetFirstLoginRegion() == "US" or self:GetCurrentLoginRegion() == "US") and IsBuildRegionGlobal()
end

-- Original source @SDKInfoServer.lua, lines 1178-1199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetLoginRelatedInfo]
SDKInfoServer.SetLoginRelatedInfo = function(self, tab)
  self:SetOpenId(tab.openId or "")
  self:SetToken(tab.token or "")
  self:SetChannel(tonumber(tab.channelId) or 0)
  self:SetUserName(tab.userName or "")
  self:SetPictureUrl(tab.pictureUrl or "")
  self:SetPF(tab.pf or "")
  self:SetPFKey(tab.pfKey or "")
  self:SetRegionCode(tab.regionCode or "")
  self:ParsePlayerAdultState(tab.playerAdultState or "")
  log("SetLoginRelatedInfo", self.openId, self.channelId, self.sdkPicUrl)
  self:ParsePayToken(tab.channelInfo)
  self:ParseExtraJson(tab.extraJson)
  local pf = tab.pf or ""
  if IsBuildRegionCN() and IsHD() and not string.isempty(pf) then
    loginfo("[SDKInfoServer] SetLoginRelatedInfo self.pf before:" .. pf)
    pf = string.gsub(pf, "-web", "-android")
    self:SetPF(pf)
    loginfo("[SDKInfoServer] SetLoginRelatedInfo self.pf after:" .. pf)
  end
end

-- Original source @SDKInfoServer.lua, lines 1201-1207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetConnectInfo]
SDKInfoServer.SetConnectInfo = function(self, connectInfo)
  local playerInfo = self:GetGamePlayerInfo()
  if connectInfo and playerInfo and connectInfo.RealIP and connectInfo.Url then
    playerInfo:SetConnectedRealIp(connectInfo.RealIP)
    playerInfo:SetConnectedUrl(connectInfo.Url)
  end
end

-- Original source @SDKInfoServer.lua, lines 1209-1215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetLastConnectChannelID]
SDKInfoServer.SetLastConnectChannelID = function(self, channelId)
  logwarning("[SDKInfoServer] SetLastConnectChannelID channelId:", channelId)
  if channelId == nil then
    channelId = 0
  end
  Facade.ConfigManager:SetNumber("ChannelID", channelId)
end

-- Original source @SDKInfoServer.lua, lines 1217-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetLastConnectChannelID]
SDKInfoServer.GetLastConnectChannelID = function(self)
  return Facade.ConfigManager:GetNumber("ChannelID", 0)
end

-- Original source @SDKInfoServer.lua, lines 1221-1224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:_OnStartReconnected]
SDKInfoServer.OnStartReconnected = function(self)
  Facade.ProtoManager:TryDisConnectServer()
  self:TrySDKConnect()
end

-- Original source @SDKInfoServer.lua, lines 1226-1236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:TrySDKConnect]
SDKInfoServer.TrySDKConnect = function(self)
  self.Events.evtKeyNode:Invoke("PointReport", {
    Login = "TrySDKConnect"
  })
  if Facade.ProtoManager:GetDNSResolvedAsync() == true then
    logerror("[SDKInfoServer] MakeConnectInfoAsync")
    self:MakeConnectInfoAsync()
  else
    logerror("[SDKInfoServer] MakeConnectInfo")
    local connectInfo = self:MakeConnectInfo()
    Facade.ProtoManager:TryConnectServer(connectInfo)
  end
end

-- Original source @SDKInfoServer.lua, lines 1239-1293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:MakeConnectInfo]
SDKInfoServer.MakeConnectInfo = function(self)
  local SdkGameId = UAppSetting.Get().SdkGameId
  local AuthType = UAppSetting.Get().AuthType
  local info = FConnectServerInfo()
  info.Channel = self:GetChannel() or 0
  logwarning("[MakeConnectInfo] login channelId", info.Channel)
  local Urls = slua.Array(EPropertyClass.Str)
  local serverAddr = self:GetServerAddr()
  local FullUrls = self:GetUrlList(serverAddr)
  if FullUrls == nil or #FullUrls == 0 then
    logerror("[MakeConnectInfo] no server info")
    self.Events.evtServerAddrNotfound:Invoke()
    return
  end
  for key, url in pairs(FullUrls) do
    local urlParts = string.split(url, ";")
    local randomIndex = math.random(1, #urlParts)
    local selectedUrl = urlParts[randomIndex]
    logerror("[MakeConnectInfo] selectedUrl ", selectedUrl)
    local resloveUrl
    for ip, port in selectedUrl:gmatch("tcp://(.+):(%d+)") do
      if ip and port then
        resloveUrl = self:ResloveConnectUrl(ip, port)
        if resloveUrl and resloveUrl ~= "" then
          Urls:Add(resloveUrl)
        end
      end
    end
    if resloveUrl == nil or resloveUrl == "" then
      logerror("[MakeConnectInfo] create url fail with key:selectedUrl ", key, selectedUrl)
    end
  end
  info.Urls = Urls
  local openId = self:GetOpenIdStr()
  if openId and openId ~= "" then
    info.OpenId = openId
  else
    info.OpenId = self:GetUserName()
  end
  info.Token = self:GetToken() or ""
  if AuthType ~= nil and AuthType ~= "" and type(AuthType) == "number" then
    info.AuthType = AuthType
  else
    info.AuthType = 4096
  end
  info.Appid = SdkGameId
  log("[MakeConnectInfo] SdkGameId and openId:", SdkGameId, openId)
  return info
end

-- Original source @SDKInfoServer.lua, lines 1295-1315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:ResloveConnectUrl]
SDKInfoServer.ResloveConnectUrl = function(self, ip, port)
  local ipType = MathUtil.GetIPType(ip)
  local ipReslove = ip
  if ipType == MathUtil.EIPType.string then
    local _OneSDK = OneSDKModule.Get(GetGameInstance())
    ipReslove = _OneSDK:GetAddressByName(ip)
  end
  ipType = MathUtil.GetIPType(ipReslove)
  local Result
  if ipType == MathUtil.EIPType.IPv6 then
    Result = "tcp://[" .. ipReslove .. "]:" .. port
  else
    Result = "tcp://" .. ipReslove .. ":" .. port
  end
  return Result
end

-- Original source @SDKInfoServer.lua, lines 1318-1352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:MakeConnectInfoAsync]
SDKInfoServer.MakeConnectInfoAsync = function(self)
  self.UrlNum = 0
  self.Urls = {}
  local serverAddr = self:GetServerAddr()
  local FullUrls = self:GetUrlList(serverAddr)
  if FullUrls == nil or #FullUrls == 0 then
    logerror("SDKInfoServer:no server info")
    self.Events.evtServerAddrNotfound:Invoke()
    return
  end

  local function f()
    logerror("[MakeConnectInfoAsync] timeout dns error")
    self:_StartConnectServer()
  end

  self._dsInfoTimeHandler = Timer.DelayCall(3, f)
  local index = 1
  for key, url in pairs(FullUrls) do
    local urlParts = string.split(url, ";")
    local randomIndex = math.random(1, #urlParts)
    local selectedUrl = urlParts[randomIndex]
    logerror("[MakeConnectInfoAsync] selectedUrl ", selectedUrl)
    local resloveUrl
    for ip, port in selectedUrl:gmatch("tcp://(.+):(%d+)") do
      if ip and port then
        self.UrlNum = self.UrlNum + 1
        self:ResloveConnectUrlAsync(ip, port, index)
        index = index + 1
      end
    end
  end
end

-- Original source @SDKInfoServer.lua, lines 1354-1367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:ResloveConnectUrlAsync]
SDKInfoServer.ResloveConnectUrlAsync = function(self, ip, port, priority)
  local ipType = MathUtil.GetIPType(ip)
  if ipType == MathUtil.EIPType.string then
    local _OneSDK = OneSDKModule.Get(GetGameInstance())
    _OneSDK:GetAddressByNameFromLua(ip, port, priority, EDnsResloveSeed.Login)
    logerror("[ResloveConnectUrlAsync] domain:port:", ip, port)
  else
    self:_OnDnsAsyncResloved(ip, port, priority, EDnsResloveSeed.Login)
    logerror("[ResloveConnectUrlAsync] ip:port", ip, port)
  end
end

-- Original source @SDKInfoServer.lua, lines 1369-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:_OnDnsAsyncResloved]
SDKInfoServer.OnDnsAsyncResloved = function(self, ip, port, priority, seed)
  if EDnsResloveSeed and EDnsResloveSeed.Login and seed == EDnsResloveSeed.Login then
    self.UrlNum = self.UrlNum - 1
    local url = self:MakeUrl(ip, port)
    table.insert(self.Urls, {url = url, priority = priority})
    logerror("[OnDnsAsyncResloved] ip, port, priority, wait urlNums, EDnsResloveSeed.Login", ip, port, priority, self.UrlNum)
    if self.UrlNum == 0 then
      self:_StartConnectServer()
    end
  end
end

-- Original source @SDKInfoServer.lua, lines 1383-1421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:_StartConnectServer]
SDKInfoServer.StartConnectServer = function(self)
  logerror("SDKInfoServer:_StartConnectServer...")
  if self._dsInfoTimeHandler then
    Timer.CancelDelay(self._dsInfoTimeHandler)
    self._dsInfoTimeHandler = nil
  end
  local SdkGameId = UAppSetting.Get().SdkGameId
  local AuthType = UAppSetting.Get().AuthType
  local info = FConnectServerInfo()
  table.sort(self.Urls, function(a, b)
    return a.priority < b.priority
  end)
  local realUrls = slua.Array(EPropertyClass.Str)
  for _, item in ipairs(self.Urls) do
    logerror("SDKInfoServer:_StartConnectServer url and priority:", item.url, item.priority)
    realUrls:Add(item.url)
  end
  info.Channel = self:GetChannel() or 0
  info.Urls = realUrls
  local openId = self:GetOpenIdStr()
  if openId and openId ~= "" then
    info.OpenId = openId
  else
    info.OpenId = self:GetUserName()
  end
  info.Token = self:GetToken() or ""
  if AuthType ~= nil and AuthType ~= "" and type(AuthType) == "number" then
    info.AuthType = AuthType
  else
    info.AuthType = 4096
  end
  info.Appid = SdkGameId
  Facade.ProtoManager:TryConnectServer(info)
end

-- Original source @SDKInfoServer.lua, lines 1425-1435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:MakeUrl]
SDKInfoServer.MakeUrl = function(self, ip, port)
  local ipType = MathUtil.GetIPType(ip)
  local Result
  if ipType == MathUtil.EIPType.IPv6 then
    Result = "tcp://[" .. ip .. "]:" .. port
  else
    Result = "tcp://" .. ip .. ":" .. port
  end
  return Result
end

-- Original source @SDKInfoServer.lua, lines 1437-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:TryGetCustomServerUrlList]
SDKInfoServer.TryGetCustomServerUrlList = function(self)
  local KismetSystemLibrary = import("KismetSystemLibrary")
  local StringUtil = require("DFM.YxFramework.Util.StringUtil")
  local commandline
  local hardcodeUrlListResult = {}
  if KismetSystemLibrary ~= nil then
    commandline = string.lower(KismetSystemLibrary.GetCommandLine())
  else
    return false, hardcodeUrlListResult
  end
  local pos = string.find(commandline, "-serverurl=")
  if pos ~= nil then
    local IdPos = string.find(commandline, "-serverurl=") + #"-serverurl="
    local zone_command = string.sub(commandline, IdPos, #commandline)
    local cmds = StringUtil.StringSplit(zone_command, " ")
    local ip = cmds[1] or ""
    if string.find(commandline, ":") == nil then
      ip = ip .. ":55010"
    end
    hardcodeUrlListResult[1] = "tcp://" .. ip
    logerror("SDKInfoServer GetUrlList connect custom server: ", hardcodeUrlListResult[1])
    local noticeText = "正在连接自定义服务器" .. ip .. "..."
    local ConfirmQuitGame = "继续"
    Module.GCloudSDK:ShowCommonTip(noticeText, ConfirmQuitGame, nil, true, nil, nil, true)
    return true, hardcodeUrlListResult
  end
  return false, hardcodeUrlListResult
end

-- Original source @SDKInfoServer.lua, lines 1469-1507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:TryGetPrefutureUrlList]
SDKInfoServer.TryGetPrefutureUrlList = function(self)
  local KismetSystemLibrary = import("KismetSystemLibrary")
  local StringUtil = require("DFM.YxFramework.Util.StringUtil")
  local commandline
  local hardcodeUrlListResult = {}
  if KismetSystemLibrary ~= nil then
    commandline = string.lower(KismetSystemLibrary.GetCommandLine())
  else
    return false, hardcodeUrlListResult
  end
  local pos = string.find(commandline, "-prefuture=")
  if pos ~= nil and string.find(commandline, "-prerelease") ~= nil then
    local IdPos = string.find(commandline, "-prefuture=") + #"-prefuture="
    local zone_command = string.sub(commandline, IdPos, #commandline)
    local cmds = StringUtil.StringSplit(zone_command, " ")
    local id = cmds[1] or ""
    if string.len(id) == 1 then
      id = id .. "-a"
    end
    local serverId = string.sub(id, 1, 1)
    local serverGroup = string.sub(id, 3, 3)
    if string.match(serverId, "%d") and (serverGroup == "a" or serverGroup == "b") then
      hardcodeUrlListResult[1] = "tcp://lobby-prefuture" .. id .. ".dgameglobal.com:55010"
      logerror("SDKInfoServer GetUrlList connect prefuture: ", hardcodeUrlListResult[1])
      local noticeText = "正在连接未来" .. id .. "..."
      local ConfirmQuitGame = "继续"
      Module.GCloudSDK:ShowCommonTip(noticeText, ConfirmQuitGame, nil, true, nil, nil, true)
      return true, hardcodeUrlListResult
    else
      logerror("SDKInfoServer GetUrlList prefuture parameter format invalid: ", id)
    end
  end
  return false, hardcodeUrlListResult
end

-- Original source @SDKInfoServer.lua, lines 1509-1563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetUrlList]
SDKInfoServer.GetUrlList = function(self, serverAddr)
  if IsConsole() then
    logerror("SDKInfoServer IsConsole, TryGetCustomServerUrlList")
    local isCustomServer, customServerUrlListResult = self:TryGetCustomServerUrlList()
    if isCustomServer then
      return customServerUrlListResult
    end
  end
  if IsConsole() and VersionUtil.IsShipping() then
    logerror("SDKInfoServer IsConsole, TryGetPrefutureUrlList")
    local isPrefuture, prefutureUrlListResult = self:TryGetPrefutureUrlList()
    if isPrefuture then
      return prefutureUrlListResult
    end
  end
  if serverAddr == nil then
    logerror("SDKInfoServer GetUrlList serverAddr is nil")
    return
  end
  local TargetUrls = serverAddr.Urls
  if VersionUtil.IsGlobalConsole() then
    logerror("SDKInfoServer GetUrlList IsGlobalConsole")
    if serverAddr.ConsoleUrls and #serverAddr.ConsoleUrls > 0 then
      logerror("SDKInfoServer GetUrlList use ConsoleUrls")
      TargetUrls = serverAddr.ConsoleUrls
    end
  end
  local urlListResult = {}
  for key, urlInfo in pairs(TargetUrls) do
    local TargetServer = EServerType.Default
    if VersionUtil.IsShipping() then
      if VersionUtil.IsPreRelease() then
        TargetServer = EServerType.PreRelease
      elseif VersionUtil.IsInReview() then
        TargetServer = EServerType.Review
      end
    end
    if urlInfo.Type == TargetServer and urlInfo.Url and urlInfo.Url ~= "" then
      urlListResult[#urlListResult + 1] = urlInfo.Url
    end
  end
  if #urlListResult == 0 then
    urlListResult[1] = "tcp://" .. serverAddr.ip .. ":" .. serverAddr.port
  end
  return urlListResult
end

-- Original source @SDKInfoServer.lua, lines 1565-1567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetEditorLoginList]
SDKInfoServer.GetEditorLoginList = function(self)
  return UAppSetting.Get().LoginSetting.EditorLoginList
end

-- Original source @SDKInfoServer.lua, lines 1569-1571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetWindowsLoginList]
SDKInfoServer.GetWindowsLoginList = function(self)
  return UAppSetting.Get().LoginSetting.WindowsLoginList
end

-- Original source @SDKInfoServer.lua, lines 1573-1575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetAndroidLoginList]
SDKInfoServer.GetAndroidLoginList = function(self)
  return UAppSetting.Get().LoginSetting.AndroidLoginList
end

-- Original source @SDKInfoServer.lua, lines 1577-1579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetXSXLoginList]
SDKInfoServer.GetXSXLoginList = function(self)
  return UAppSetting.Get().LoginSetting.XSXLoginList
end

-- Original source @SDKInfoServer.lua, lines 1581-1583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetPS5LoginList]
SDKInfoServer.GetPS5LoginList = function(self)
  return UAppSetting.Get().LoginSetting.PS5LoginList
end

-- Original source @SDKInfoServer.lua, lines 1585-1595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetIOSLoginList]
SDKInfoServer.GetIOSLoginList = function(self)
  local iOSLoginList = UAppSetting.Get().LoginSetting.IOSLoginList
  local UDFMGameLogin = import("DFMGameLogin")
  local loginIns = UDFMGameLogin.Get(GetGameInstance())
  local resultList = StringUtil.StringSplit(iOSLoginList, ",")
  if loginIns:IsWechatInstalled() == false and table.indexof(resultList, tostring(EChannelType.kChannelWechat)) > 0 then
    table.removebyvalue(resultList, tostring(EChannelType.kChannelWechat))
  end
  return table.concat(resultList, ",")
end

-- Original source @SDKInfoServer.lua, lines 1597-1633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetLoginList]
SDKInfoServer.GetLoginList = function(self)
  local loginlist
  if _WITH_EDITOR == 1 then
    loginlist = Server.SDKInfoServer:GetEditorLoginList()
  elseif PLATFORM_WINDOWS or PLATFORM_MAC then
    loginlist = Server.SDKInfoServer:GetWindowsLoginList()
  elseif PLATFORM_ANDROID then
    loginlist = Server.SDKInfoServer:GetAndroidLoginList()
    if IsChannelStoreAPK() then
      if Server.SDKInfoServer:GetStoreChannel() == 10003 then
        loginlist = "3,131"
      elseif Server.SDKInfoServer:GetStoreChannel() == 10002 then
        loginlist = "3,6,131"
      end
    end
  elseif PLATFORM_OPENHARMONY then
    loginlist = Server.SDKInfoServer:GetAndroidLoginList()
  elseif PLATFORM_IOS then
    loginlist = Server.SDKInfoServer:GetIOSLoginList()
  elseif IsXboxSeries() then
    loginlist = Server.SDKInfoServer:GetXSXLoginList()
  elseif IsPS5Family() then
    loginlist = Server.SDKInfoServer:GetPS5LoginList()
  else
    logerror("SDKInfoServer GetLoginList platform is not defined")
  end
  return loginlist
end

-- Original source @SDKInfoServer.lua, lines 1635-1664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetVersionUpdateInfo]
SDKInfoServer.GetVersionUpdateInfo = function(self)
  log("GetVersionUpdateInfo start")
  local clientVersion = VersionUtil.GetAppVersion()
  local resVersion = VersionUtil.GetResVersion()
  local hotUpdateVersion = Facade.ConfigManager:GetString("LastHotUpdateVersion", "")
  if hotUpdateVersion == "" then
    hotUpdateVersion = clientVersion
  end
  if clientVersion == "" or resVersion == "" or hotUpdateVersion == "" then
    logerror("SDKInfoServer:GetVersionUpdateInfo clientVersion or resVersion is error")
    return
  end

  local function onCSPatchCheckVersionRes(res)
    if res ~= nil and res.result ~= 0 and res.rules ~= nil and 0 < #res.rules then
      log("GetVersionUpdateInfo Invoke")
      Server.SDKInfoServer.Events.evtServerHotUpdateInfoChanged:Invoke()
    end
  end

  local req = pb.CSPatchCheckVersionReq:New()
  req.client_version = string.match(clientVersion, "^%d+%.%d+%.%d+") or "0"
  req.res_version = tonumber(string.match(resVersion, "%d+$")) or 0
  req.hotfix_version = tonumber(string.match(hotUpdateVersion, "%d+$")) or 0
  req.platform = Server.AccountServer:GetPlatIdType()
  loginfo("SDKInfoServer:GetVersionUpdateInfo req ", req.client_version, req.res_version, req.hotfix_version, req.platform)
  req:Request(onCSPatchCheckVersionRes)
end

-- Original source @SDKInfoServer.lua, lines 1667-1685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetLaunchForm]
SDKInfoServer.SetLaunchForm = function(self, extraJson)
  logerror("SDKInfoServer:SetLaunchForm ", extraJson)
  if extraJson == nil then
    return
  end
  local launchForm = 0
  if string.find(extraJson, "sq_gamecenter") then
    launchForm = 4
  elseif string.find(extraJson, "WX_GameCenter") then
    launchForm = 3
  end
  logerror("SDKInfoServer:SetLaunchForm ", launchForm)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    playerInfo:SetLaunchFrom(launchForm)
  end
end

-- Original source @SDKInfoServer.lua, lines 1687-1702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetLaunchChannelId]
SDKInfoServer.GetLaunchChannelId = function(self)
  local launchForm = 0
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    launchForm = playerInfo:GetLaunchFrom()
  end
  local channelId = 0
  if launchForm == 4 then
    channelId = EChannelType.kChannelQQ
  elseif launchForm == 3 then
    channelId = EChannelType.kChannelWechat
  end
  logerror("SDKInfoServer:GetLaunchChannelId = ", channelId)
  return channelId
end

-- Original source @SDKInfoServer.lua, lines 1704-1706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SavePlayerNameConf]
SDKInfoServer.SavePlayerNameConf = function(self, res)
  self.unicodeConf = res
end

-- Original source @SDKInfoServer.lua, lines 1708-1710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetPlayerNameConf]
SDKInfoServer.GetPlayerNameConf = function(self)
  return self.unicodeConf
end

-- Original source @SDKInfoServer.lua, lines 1712-1720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetNetBarInfo]
SDKInfoServer.SetNetBarInfo = function(self, bIsNetBarMachine, tokenBuff, tokenLen, ip, macSize, macs)
  logerror("[NetBar] SetNetBarInfo...")
  self.netbarInfo.bIsNetBarMachine = bIsNetBarMachine
  self.netbarInfo.tokenBuff = tokenBuff
  self.netbarInfo.tokenLen = tokenLen
  self.netbarInfo.ip = ip
  self.netbarInfo.macSize = macSize
  self.netbarInfo.macs = macs
end

-- Original source @SDKInfoServer.lua, lines 1722-1724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetNetBarInfo]
SDKInfoServer.GetNetBarInfo = function(self)
  return self.netbarInfo
end

-- Original source @SDKInfoServer.lua, lines 1727-1730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetNetBarToken]
SDKInfoServer.GetNetBarToken = function(self)
  logerror("[NetBar] netbar_token = ", self.netbarInfo.tokenBuff)
  return self.netbarInfo.tokenBuff
end

-- Original source @SDKInfoServer.lua, lines 1732-1742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetNetBarMacs]
SDKInfoServer.GetNetBarMacs = function(self)
  local result = {}
  logerror("[NetBar] macs = ", self.netbarInfo.macs)
  local t = string.split(self.netbarInfo.macs, ";")
  for i, v in ipairs(t) do
    if v ~= "" then
      table.insert(result, v)
    end
  end
  return result
end

-- Original source @SDKInfoServer.lua, lines 1744-1751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetZoneId]
SDKInfoServer.SetZoneId = function(self, zoneId)
  if zoneId and zoneId ~= 0 then
    local playerInfo = self:GetGamePlayerInfo()
    if playerInfo then
      playerInfo:SetZoneId(zoneId)
    end
  end
end

-- Original source @SDKInfoServer.lua, lines 1753-1775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetZoneId]
SDKInfoServer.GetZoneId = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    local zoneId = playerInfo:GetZoneId()
    if zoneId and zoneId ~= 0 then
      logerror("[SDKInfoServer] ZoneId form server = ", zoneId)
      return zoneId
    end
  end
  local selectedKey = self:GetSelectAddrKey()
  local number = string.match(selectedKey, "%d+")
  if number then
    local zoneId = tonumber(number)
    if VersionUtil.IsPreRelease() and VersionUtil.GetGameBuildConfiguration() == EGameBuildConfiguration.Release then
      zoneId = tonumber(number) + 1
    end
    logerror("[SDKInfoServer] ZoneId from local = ", zoneId)
    return zoneId
  else
    return 0
  end
end

-- Original source @SDKInfoServer.lua, lines 1777-1781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetINTLComplianceInfo]
SDKInfoServer.SetINTLComplianceInfo = function(self, info)
  logerror("[SDKInfoServer] SetINTLComplianceInfo")
  self.INTLComplianceInfo = nil
  self.INTLComplianceInfo = info
end

-- Original source @SDKInfoServer.lua, lines 1783-1785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetINTLComplianceInfo]
SDKInfoServer.GetINTLComplianceInfo = function(self)
  return self.INTLComplianceInfo
end

-- Original source @SDKInfoServer.lua, lines 1787-1789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetClientIp]
SDKInfoServer.SetClientIp = function(self, clientIp)
  self._clientIp = clientIp
end

-- Original source @SDKInfoServer.lua, lines 1791-1793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetClientIp]
SDKInfoServer.GetClientIp = function(self)
  return self._clientIp
end

-- Original source @SDKInfoServer.lua, lines 1795-1798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetWeLoginInfo]
SDKInfoServer.SetWeLoginInfo = function(self, info)
  logerror("[SDKInfoServer] SetWeLoginInfo info:", info)
  self._wg_login_info = info
end

-- Original source @SDKInfoServer.lua, lines 1800-1807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetWeLoginInfo]
SDKInfoServer.GetWeLoginInfo = function(self)
  if self._wg_login_info then
    return self._wg_login_info
  else
    logerror("[GetWeLoginInfo] wg_login_info is nil ")
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 1809-1811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetLoginRegionCode]
SDKInfoServer.SetLoginRegionCode = function(self, regionCode)
  self._LoginRegionCode = regionCode
end

-- Original source @SDKInfoServer.lua, lines 1813-1815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetLoginRegionCode]
SDKInfoServer.GetLoginRegionCode = function(self)
  return self._LoginRegionCode
end

-- Original source @SDKInfoServer.lua, lines 1817-1832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetLoginThirdType]
SDKInfoServer.SetLoginThirdType = function(self, channel)
  local thirdType = "unknown"
  if channel == EChannelType.kChannelGuest then
    thirdType = "guest"
  elseif channel == EChannelType.kChannelFacebook then
    thirdType = "facebook"
  elseif channel == EChannelType.kChannelGooglePlay then
    thirdType = "google"
  elseif channel == EChannelType.kChannelGarena then
    thirdType = "garena"
  elseif channel == EChannelType.kChannelApple then
    thirdType = "apple"
  end
  loginfo("SDKInfoServer:SetLoginThirdType channel:", channel, thirdType)
  self._LoginThirdType = thirdType
end

-- Original source @SDKInfoServer.lua, lines 1834-1836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetLoginThirdType]
SDKInfoServer.GetLoginThirdType = function(self)
  return self._LoginThirdType
end

-- Original source @SDKInfoServer.lua, lines 1838-1845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetNetWorkDetailInfo]
SDKInfoServer.GetNetWorkDetailInfo = function(self)
  local playerInfo = self:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetNetWorkDetailInfo()
  else
    return ""
  end
end

-- Original source @SDKInfoServer.lua, lines 1847-1849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetNetworkType]
SDKInfoServer.SetNetworkType = function(self, type)
  self._networkType = type
end

-- Original source @SDKInfoServer.lua, lines 1851-1853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetNetworkType]
SDKInfoServer.GetNetworkType = function(self)
  return self._networkType
end

-- Original source @SDKInfoServer.lua, lines 1855-1858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetLoginSubChannelID]
SDKInfoServer.SetLoginSubChannelID = function(self, channel)
  loginfo("SDKInfoServer:SetLoginSubChannelID channel:", channel)
  self._loginSubChannelID = channel
end

-- Original source @SDKInfoServer.lua, lines 1860-1866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetLoginSubChannelID]
SDKInfoServer.GetLoginSubChannelID = function(self)
  if self._loginSubChannelID then
    return self._loginSubChannelID
  else
    return self:GetChannel()
  end
end

-- Original source @SDKInfoServer.lua, lines 1868-1874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetLastSubChannelID]
SDKInfoServer.SetLastSubChannelID = function(self, channelId)
  logwarning("[SDKInfoServer] SetLastSubChannelID channelId:", channelId)
  if channelId == nil then
    channelId = 0
  end
  Facade.ConfigManager:SetNumber("SubChannelID", channelId)
end

-- Original source @SDKInfoServer.lua, lines 1876-1878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetLastSubChannelID]
SDKInfoServer.GetLastSubChannelID = function(self)
  return Facade.ConfigManager:GetNumber("SubChannelID", 0)
end

-- Original source @SDKInfoServer.lua, lines 1880-1882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetSDKGameID]
SDKInfoServer.GetSDKGameID = function(self)
  return UAppSetting.Get().SdkGameId
end

-- Original source @SDKInfoServer.lua, lines 1884-1886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetSteamCNRealNameAuth]
SDKInfoServer.SetSteamCNRealNameAuth = function(self, authToken)
  self._SteamCNRealNameAuthToken = authToken
end

-- Original source @SDKInfoServer.lua, lines 1888-1890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetSteamCNRealNameAuth]
SDKInfoServer.GetSteamCNRealNameAuth = function(self)
  return self._SteamCNRealNameAuthToken
end

-- Original source @SDKInfoServer.lua, lines 1892-1898.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetXID]
SDKInfoServer.GetXID = function(self)
  local UDFMGameGPM = import("DFMGameGPM")
  if UDFMGameGPM then
    return UDFMGameGPM:GetXID()
  end
  return ""
end

-- Original source @SDKInfoServer.lua, lines 1900-1903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:SetPrajnaInfo]
SDKInfoServer.SetPrajnaInfo = function(self, adultType, isRealName)
  self._adultType = adultType
  self._isRealName = isRealName
end

-- Original source @SDKInfoServer.lua, lines 1905-1907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SDKInfoServer][string:GetPrajnaInfo]
SDKInfoServer.GetPrajnaInfo = function(self)
  return self._adultType, self._isRealName
end

return SDKInfoServer
