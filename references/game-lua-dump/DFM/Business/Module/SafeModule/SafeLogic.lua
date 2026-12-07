-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SafeModule.SafeLogic
-- Debug sources: @SafeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeLogic = {}

-- Original source @SafeLogic.lua, lines 27-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:AddListener]
SafeLogic.AddListener = function()
  Facade.ProtoManager:AddNtfListener("CSAqNotifyNtf", this._OnCSAqNotifyNtf)
  if not Facade.ModuleManager:IsModuleValid("SystemSetting") then
    trycall(Facade.ModuleManager.InitModule, Facade.ModuleManager, "SystemSetting", false, true)
  end
  Module.SystemSetting.Config.Event.evtSecondaryPasswordStateChanged:AddListener(this.OnSecondaryPasswordStateChanged)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:AddListener(this.OnSecondaryPasswordPwdClicked)
  Module.SystemSetting.Config.Event.evtOnOpenPrivacy:AddListener(this.UpdateSecondPwdInfo)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordForceClosePwdClicked:AddListener(this.OnSecondaryPasswordForceClosePwdClicked)
  Facade.ProtoManager.Events.evtProcessErrorCode:AddListener(this.OnProcessErrorCode)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(this.OnRelayConnected)
end

-- Original source @SafeLogic.lua, lines 40-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:RemoveListener]
SafeLogic.RemoveListener = function()
  Facade.ProtoManager:RemoveNtfListener("CSAqNotifyNtf", this._OnCSAqNotifyNtf)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordStateChanged:RemoveListener(this.OnSecondaryPasswordStateChanged)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:RemoveListener(this.OnSecondaryPasswordPwdClicked)
  Module.SystemSetting.Config.Event.evtOnOpenPrivacy:RemoveListener(this.UpdateSecondPwdInfo)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordForceClosePwdClicked:RemoveListener(this.OnSecondaryPasswordForceClosePwdClicked)
  Facade.ProtoManager.Events.evtProcessErrorCode:RemoveListener(this.OnProcessErrorCode)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(this.OnRelayConnected)
end

-- Original source @SafeLogic.lua, lines 50-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:OpenCustomerService]
SafeLogic.OpenCustomerService = function()
  if IsBuildRegionCN() then
    if IsHD() and IsWeGameEnabled() then
      Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.SafePage_PC)
    else
      Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.SafePage_Mobile)
    end
  elseif IsBuildRegionGlobal() then
    if IsHD() and IsWeGameEnabled() then
      Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.SafePage_Global_PC)
    else
      Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.SafePage_Global_Mobile)
    end
  end
end

-- Original source @SafeLogic.lua, lines 66-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:BackToLogin]
SafeLogic.BackToLogin = function()
  local curflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if IsHD() and IsWeGameEnabled() then
    if WeGameManager ~= nil then
      WeGameManager:NotifyLauncherExit()
    end
    local UKismetSystemLibrary = import("KismetSystemLibrary")
    local EQuitPreference = import("EQuitPreference")
    UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
    return
  end
  if PLATFORM_OPENHARMONY then
    Module.LitePackage:ReleasePufferDownloader()
  end
  if curflow == EGameFlowStageType.Login then
    return
  end
  Module.Login:BackToLogin()
end

-- Original source @SafeLogic.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:IsCustomServiceEnabled]
SafeLogic.IsCustomServiceEnabled = function()
  return Server.AccountServer:CheckExpTagIdValid(Module.Safe.Config.TagID)
end

-- Original source @SafeLogic.lua, lines 94-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:IsBootServiceEnabled]
SafeLogic.IsBootServiceEnabled = function()
  local bTag = Server.AccountServer:CheckExpTagIdValid(Module.Safe.Config.BootTagID)
  local bPlatform = SafeLogic.IsPlatformEnabled()
  logerror("SafeLogic.IsBootServiceEnabled", bTag, bPlatform)
  return bTag and SafeLogic.IsPlatformEnabled()
end

-- Original source @SafeLogic.lua, lines 102-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:IsBootInstalled]
SafeLogic.IsBootInstalled = function()
  local bootInstall = UKismetSystemLibrary.GetConsoleVariableIntValue("ACE.IsBootInstall")
  logerror("SafeLogic.IsBootInstalled", bootInstall)
  return bootInstall == 1
end

-- Original source @SafeLogic.lua, lines 109-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:IsBootRunning]
SafeLogic.IsBootRunning = function()
  local bootIsRunning = UKismetSystemLibrary.GetConsoleVariableIntValue("ACE.IsBootRunning")
  logerror("SafeLogic.IsBootRunning", IsBootRunning)
  return bootIsRunning == 1
end

-- Original source @SafeLogic.lua, lines 116-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:GetBootState]
SafeLogic.GetBootState = function()
  local bootState = UKismetSystemLibrary.GetConsoleVariableIntValue("ACE.NeededBootState")
  logerror("SafeLogic.GetBootState", bootState)
  return bootState
end

-- Original source @SafeLogic.lua, lines 122-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:InstallBoot]
SafeLogic.InstallBoot = function()
  local DFSafe = IDFSafe.GetInstance()
  if DFSafe then
    logerror("SafeLogic.InstallBoot")
    local result = DFSafe:InstallBoot()
    if result == 0 then
      Module.Safe:ShowBootWindow(BootType.Restart)
    else
      Module.Safe:ShowBootWindow(BootType.InstallFailed)
    end
    logerror("SafeLogic.InstallBoot result", result)
  end
end

-- Original source @SafeLogic.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:IsPlatformEnabled]
SafeLogic.IsPlatformEnabled = function()
  return IsHD() and not IsConsole() and not IsInEditor()
end

-- Original source @SafeLogic.lua, lines 141-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ConstructFaceExtraJson]
SafeLogic.ConstructFaceExtraJson = function(appletCode, openId, accesstoken)
  local extraInfo = {
    applet_code = appletCode,
    gopenid = openId,
    access_token = accesstoken,
    weapp_id = "gh_e52645511ea7"
  }
  return Json.encode(extraInfo)
end

-- Original source @SafeLogic.lua, lines 151-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:OpenGameSafeProgram]
SafeLogic.OpenGameSafeProgram = function(url)
  local appletCode = url:match("applet_code=([^&]+)")
  local openId = Server.SDKInfoServer:GetOpenId()
  local assess_token = Server.SDKInfoServer:GetAccessToken()
  local contentType = 10007
  local extraJson = SafeLogic.ConstructFaceExtraJson(appletCode, openId, accesstoken)
  UGameFriend.SendMessageLua("WeChat", contentType, "", "", "", url, "", url, extraJson)
end

-- Original source @SafeLogic.lua, lines 160-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:GetAccountProtectionUrl]
SafeLogic.GetAccountProtectionUrl = function(url)
  local channel = 0
  local gameId = Server.SDKInfoServer:GetSDKGameID()
  local language = LocalizeTool.GetCurrentCulture()
  local country = Server.SDKInfoServer:GetRegionNumericCode()
  local areaId = Server.SDKInfoServer:GetZoneId()
  local timeZone = TimeUtil.GetClientTimeZone()
  local platId = Server.AccountServer:GetPlatIdType()
  local nickName = Server.SDKInfoServer:GetUserName()
  local status = 4
  local data = SafeLogic.XOREncodeData()
  url = url .. "?" .. string.format("channel=%s&language=%s&country=%s&areaId=%s&timeZone=%s&plat_id=%s&role_name=%s&status=%s&enc_data=%s", channel, language, country, areaId, timeZone, platId, SafeLogic.encodeURL(nickName), status, data)
  logerror("SafeLogic.GetAccountProtectionUrl before Encode", url)
  url = Module.GCloudSDK:GetEncodeUrl(url)
  logerror("SafeLogic.GetAccountProtectionUrl after Encode", url)
  return url
end

-- Original source @SafeLogic.lua, lines 178-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:XOREncodeData]
SafeLogic.XOREncodeData = function()
  local deviceModel = ULuaExtension.GetDeviceMakeAndModel()
  local deviceId = ULuaExtension.GetDeviceID()
  local xid = ""
  local UGameGPM = import("DFMGameGPM")
  if UGameGPM then
    xid = UGameGPM:GetXID()
  end
  local deviceInfo = "device=" .. deviceModel .. "&" .. "deviceId=" .. deviceId .. "&" .. "xid=" .. xid
  logerror("SafeLogic.XOREncodeData", deviceInfo)
  if PLATFORM_IOS then
    local UDFMGameTDM = import("DFMGameTDM")
    local tdmIns = UDFMGameTDM.Get(GetGameInstance())
    if tdmIns then
      local idfv = tdmIns:GetIDFV() or ""
      deviceInfo = deviceInfo .. "&" .. "idfv=" .. idfv
    end
  end
  loginfo("deviceInfo:", deviceInfo)
  local dataenc = ULuaExtension.XOREncodeData(deviceInfo, Module.CustomerServices.Config.DeviceInfoEncKey)
  return dataenc
end

-- Original source @SafeLogic.lua, lines 201-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:encodeURL]
SafeLogic.encodeURL = function(s)
  if s == nil then
    return ""
  end
  s = string.gsub(s, "([^%w%.%-_~ ])", function(c)
    return string.format("%%%02X", string.byte(c))
  end)
  return string.gsub(s, " ", "+")
end

-- Original source @SafeLogic.lua, lines 211-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:_OnCSAqNotifyNtf]
SafeLogic.OnCSAqNotifyNtf = function(ntf)
  if ntf and #Ntfs < 10 then
    logerror("SafeLogic._OnCSAqNotifyNtf add ntf")
    table.insert(Ntfs, ntf)
  else
    logerror("SafeLogic._OnCSAqNotifyNtf ntf over ten")
  end
end

-- Original source @SafeLogic.lua, lines 220-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:CheckNtfs]
SafeLogic.CheckNtfs = function()
  if #Ntfs == 0 then
    return
  end
  local ntf = table.remove(Ntfs, 1)
  if not ntf then
    return
  end
  local Info = {
    Content = ntf.notify_msg,
    IsOneBtn = true,
    Title = ntf.title,
    Type = ntf.type,
    ConfirmText = Module.Safe.Config.Loc.ConfirmText
  }
  return Module.Safe:ShowSafePopWindow(Info)
end

-- Original source @SafeLogic.lua, lines 241-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:FetchAqNotifyCallback]
SafeLogic.FetchAqNotifyCallback = function(res)
  Ntfs = {}
  if res.result == 0 then
    for _, ntf in ipairs(res.notifys) do
      if ntf and #Ntfs < 10 then
        logerror("SafeLogic.FetchAqNotifyCallback add ntf")
        table.insert(Ntfs, ntf)
      else
        logerror("SafeLogic.FetchAqNotifyCallback ntf over ten")
      end
    end
  end
end

-- Original source @SafeLogic.lua, lines 290-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:GenerateNonce]
SafeLogic.GenerateNonce = function()
  local chars = "0123456789abcdef"
  local result = {}
  local charLen = #chars
  for i = 1, 32 do
    local idx = math.random(1, charLen)
    result[i] = chars:sub(idx, idx)
  end
  return table.concat(result)
end

-- Original source @SafeLogic.lua, lines 303-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:HashPassword]
SafeLogic.HashPassword = function(plainPwd)
  local salt = Server.AccountServer:GetSalt() or ""
  plainPwd = plainPwd or ""
  return md5.sumhexa(salt .. plainPwd)
end

-- Original source @SafeLogic.lua, lines 309-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:BuildSignForPwdSingle].<upvalue:buildBaseFields>
SafeLogic.BuildSignForPwdSingle = function()
  local timestamp = math.floor(os.time())
  local nonce = SafeLogic.GenerateNonce()
  return timestamp, nonce
end

-- Original source @SafeLogic.lua, lines 315-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:BuildSignForPwdSingle]
SafeLogic.BuildSignForPwdSingle__L315_321 = function(plainPwd, pwdHash)
  local secret = Server.AccountServer:GetSecondPwdSecretKey() or ""
  local passwordHash = pwdHash or SafeLogic.HashPassword(plainPwd)
  local timestamp, nonce = buildBaseFields()
  local sign = md5.sumhexa(secret .. passwordHash .. tostring(timestamp) .. nonce)
  return passwordHash, timestamp, nonce, sign
end

-- Original source @SafeLogic.lua, lines 323-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:BuildSignForPwdCheck]
SafeLogic.BuildSignForPwdCheck = function(plainPwd, pwdHash, source)
  local secret = Server.AccountServer:GetSecondPwdSecretKey() or ""
  local passwordHash = pwdHash or SafeLogic.HashPassword(plainPwd)
  local timestamp, nonce = buildBaseFields()
  local sign = md5.sumhexa(secret .. passwordHash .. (source or 0) .. tostring(timestamp) .. nonce)
  return passwordHash, timestamp, nonce, sign
end

-- Original source @SafeLogic.lua, lines 331-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:BuildSignForPwdModify]
SafeLogic.BuildSignForPwdModify = function(oldHash, newPwd)
  local secret = Server.AccountServer:GetSecondPwdSecretKey() or ""
  oldHash = oldHash or ""
  local newHash = SafeLogic.HashPassword(newPwd)
  local timestamp, nonce = buildBaseFields()
  local sign = md5.sumhexa(secret .. oldHash .. newHash .. tostring(timestamp) .. nonce)
  return oldHash, newHash, timestamp, nonce, sign
end

-- Original source @SafeLogic.lua, lines 340-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:BuildSignForSceneModify]
SafeLogic.BuildSignForSceneModify = function(passwordHash, sceneProtect, noPwdLimitEnabled, noPwdLimitAmount)
  local secret = Server.AccountServer:GetSecondPwdSecretKey() or ""
  passwordHash = passwordHash or ""
  local timestamp, nonce = buildBaseFields()
  local sceneProtectStr
  if type(sceneProtect) == "table" then
    local parts = {}
    for i, value in ipairs(sceneProtect) do
      table.insert(parts, tostring(value))
    end
    sceneProtectStr = table.concat(parts, ",")
  else
    sceneProtectStr = tostring(sceneProtect)
  end
  local noPwdLimitEnabledStr = noPwdLimitEnabled and "true" or "false"
  local noPwdLimitAmountStr = tostring(noPwdLimitAmount or 0)
  local sign = md5.sumhexa(secret .. passwordHash .. sceneProtectStr .. noPwdLimitEnabledStr .. noPwdLimitAmountStr .. tostring(timestamp) .. nonce)
  return passwordHash, timestamp, nonce, sign
end

-- Original source @SafeLogic.lua, lines 366-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:BuildSignForForceClose]
SafeLogic.BuildSignForForceClose = function(isCancel)
  local secret = Server.AccountServer:GetSecondPwdSecretKey() or ""
  local timestamp, nonce = buildBaseFields()
  local isCancelStr = isCancel and "true" or "false"
  local sign = md5.sumhexa(secret .. isCancelStr .. tostring(timestamp) .. nonce)
  return timestamp, nonce, sign
end

-- Original source @SafeLogic.lua, lines 374-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:BuildSignForNoPwdLimitSet]
SafeLogic.BuildSignForNoPwdLimitSet = function(plainPwd, enabled, threshold)
  local secret = Server.AccountServer:GetSecondPwdSecretKey() or ""
  local passwordHash = SafeLogic.HashPassword(plainPwd)
  local timestamp, nonce = buildBaseFields()
  local enabledStr = enabled and "true" or "false"
  local sign = md5.sumhexa(tostring(timestamp) .. nonce .. passwordHash .. enabledStr .. tostring(threshold) .. secret)
  return passwordHash, timestamp, nonce, sign
end

-- Original source @SafeLogic.lua, lines 383-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:UpdateSecondPwdInfo]
SafeLogic.UpdateSecondPwdInfo = function(bIsVerify)
  local function callback(res)
    if res.result == 0 then
      Server.AccountServer:SetSecondPwdInfo(res)
      
      Server.AccountServer:SetSalt(res.salt)
      Server.AccountServer:SetSecondPwdSecretKey(res.secret_key)
      Module.SystemSetting:SetPwdState(res.status == SecondPwdStatus.Enabled)
      if bIsVerify then
        Module.SystemSetting.Config.Event.evtFreeLimitChanged:Invoke()
      end
    end
  end

  Server.AccountServer:ReqSecondPwdGetStatus(callback)
end

-- Original source @SafeLogic.lua, lines 398-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:OnSecondaryPasswordStateChanged]
SafeLogic.OnSecondaryPasswordStateChanged = function()
  local state = Module.SystemSetting:GetPwdState()
  local pwdInfo = Server.AccountServer:GetSecondPwdInfo()
  local bIsValid = false
  if state then
    bIsValid = SafeLogic.IsValidOpen(pwdInfo)
  else
    bIsValid = SafeLogic.IsValidClosed(pwdInfo)
  end
  if state and pwdInfo.status == SecondPwdStatus.ForceClose then
    Module.SystemSetting:SetPwdState(false)
    return
  end
  if state then
    SafeLogic.ProcessOpenSecondPwd(pwdInfo)
  else
    SafeLogic.ProcessCloseSecondPwd(pwdInfo)
  end
end

-- Original source @SafeLogic.lua, lines 421-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:IsValidOpen]
SafeLogic.IsValidOpen = function(pwdInfo)
  local bIsValid = false
  if not pwdInfo then
    return bIsValid
  end
  bIsValid = pwdInfo.status == SecondPwdStatus.NotSet or pwdInfo.status == SecondPwdStatus.Disabled
  return bIsValid
end

-- Original source @SafeLogic.lua, lines 431-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:IsValidClosed]
SafeLogic.IsValidClosed = function(pwdInfo)
  local bIsValid = false
  if not pwdInfo then
    return bIsValid
  end
  bIsValid = pwdInfo.status == SecondPwdStatus.Enabled
  return bIsValid
end

-- Original source @SafeLogic.lua, lines 442-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ProcessOpenSecondPwd]
SafeLogic.ProcessOpenSecondPwd = function(pwdInfo)
  local param = {}
  if pwdInfo.status == SecondPwdStatus.NotSet or pwdInfo.status == SecondPwdStatus.Disabled then
    function param.CallBack(res, pwdHash)
      if res.result == 0 then
        local param = {}
        
        param.PwdHash = pwdHash
        param.IsFirstSet = true
        Module.Safe:ShowSecondPwdProtectPanel(param)
      end
      SafeLogic.ProcessPwdKeyCallBack(SecondPwdKey.Set, res)
    end
    
    param.IsFirstSet = true
    Module.Safe:ShowSecondPwdSetPanel(param)
  end
end

-- Original source @SafeLogic.lua, lines 459-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ProcessCloseSecondPwd]
SafeLogic.ProcessCloseSecondPwd = function(pwdInfo)
  if pwdInfo.status == SecondPwdStatus.Enabled then
    local param = {}
    
    function param.CallBack(res, pwdHash)
      SafeLogic.ProcessVerifyCallback(SecondPwdKey.Close, pwdHash, res)
    end
    
    param.IsCheck = true
    param.Source = SecondPwdCheck.CSInvalid
    Module.Safe:ShowSecondPwdVerifyPanel(param)
  end
end

-- Original source @SafeLogic.lua, lines 471-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ProcessVerifyCallback]
SafeLogic.ProcessVerifyCallback = function(key, pwdHash, res)
  if res and res.result == 0 then
    local function callback(res)
      SafeLogic.ProcessPwdKeyCallBack(key, res)
    end
    
    if key == SecondPwdKey.Open then
      local passwordHash, timestamp, nonce, sign = SafeLogic.BuildSignForPwdSingle(nil, pwdHash)
      Server.AccountServer:ReqSecondPwdEnable(passwordHash, timestamp, nonce, sign, callback)
    elseif key == SecondPwdKey.Close then
      local passwordHash, timestamp, nonce, sign = SafeLogic.BuildSignForPwdSingle(nil, pwdHash)
      Server.AccountServer:ReqSecondPwdDisable(passwordHash, timestamp, nonce, sign, callback)
    elseif key == SecondPwdKey.ProtectScene then
      local param = {}
      param.PwdHash = pwdHash
      param.bIsFirstSet = false
      Module.Safe:ShowSecondPwdProtectPanel(param)
    elseif key == SecondPwdKey.Modify then
      local param = {}
      param.bIsSet = false
      param.oldHash = pwdHash
      param.CallBack = callback
      Module.Safe:ShowSecondPwdSetPanel(param)
    elseif key == SecondPwdKey.Proto then
      Module.Safe.Config.Events.evtOnSecondPwdVerifyNtf:Invoke(true)
    elseif key == SecondPwdKey.FreeLimit then
      local param = {}
      param.PwdHash = pwdHash
      param.bIsFirstSet = false
      Module.Safe:ShowFreeLimitSetPanel(param)
    elseif key == SecondPwdKey.Verify then
    end
  else
    if key == SecondPwdKey.Proto then
      Module.Safe.Config.Events.evtOnSecondPwdVerifyNtf:Invoke(false)
    end
    SafeLogic.ProcessPwdKeyCallBack(key, res)
  end
end

-- Original source @SafeLogic.lua, lines 511-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ProcessPwdKeyCallBack]
SafeLogic.ProcessPwdKeyCallBack = function(key, res)
  if res and res.result == 0 then
    if key == SecondPwdKey.Open then
      Module.CommonTips:ShowSimpleTip(Module.Safe.Config.Loc.SecondPwdOpenSuccess)
    elseif key == SecondPwdKey.Close then
      Module.CommonTips:ShowSimpleTip(Module.Safe.Config.Loc.SecondPwdCloseSuccess)
    elseif key == SecondPwdKey.Set then
      Module.CommonTips:ShowSimpleTip(Module.Safe.Config.Loc.SecondPwdSetSuccess)
    elseif key == SecondPwdKey.ForceClose then
      Module.CommonTips:ShowSimpleTip(Module.Safe.Config.Loc.SecondPwdForceCloseSuccess)
    elseif key == SecondPwdKey.CancelForceClose then
      Module.CommonTips:ShowSimpleTip(Module.Safe.Config.Loc.SecondPwdCancelCloseSuccess)
    elseif key == SecondPwdKey.ProtectScene then
      Module.CommonTips:ShowSimpleTip(Module.Safe.Config.Loc.SecondPwdProtectSceneSuccess)
    else
      if key == SecondPwdKey.Modify then
        Module.CommonTips:ShowSimpleTip(Module.Safe.Config.Loc.SecondPwdModifySuccess)
      else
      end
    end
  end
  SafeLogic.UpdateSecondPwdInfo()
end

-- Original source @SafeLogic.lua, lines 534-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:OnSecondaryPasswordPwdClicked]
SafeLogic.OnSecondaryPasswordPwdClicked = function(id, args)
  local key = SecondPwdKey.None
  local source = 0
  local param = {}
  param.IsCheck = true
  if id == UIName2ID.SecondPwdProtectPanel then
    key = SecondPwdKey.ProtectScene
    param.Source = SecondPwdKey.ProtectScene
  elseif id == UIName2ID.SecondPwdSetPanel then
    key = SecondPwdKey.Modify
    param.Source = SecondPwdCheck.CSModifyPassword
  elseif id == UIName2ID.SecondPwdVerifyPanel then
    key = SecondPwdKey.Verify
    param.IsCheck = false
  elseif id == UIName2ID.SecondPwdFreeLitmitSetPanel then
    key = SecondPwdKey.FreeLimit
    param.Source = SecondPwdCheck.CSModifyNoPwdLimit
  end
  if key == SecondPwdKey.None then
    return
  end

  function param.CallBack(res, pwdHash)
    SafeLogic.ProcessVerifyCallback(key, pwdHash, res)
  end

  Module.Safe:ShowSecondPwdVerifyPanel(param)
end

-- Original source @SafeLogic.lua, lines 565-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:OnSecondaryPasswordForceClosePwdClicked]
SafeLogic.OnSecondaryPasswordForceClosePwdClicked = function(bIsCancel)
  local pwdInfo = Server.AccountServer:GetSecondPwdInfo()
  local bIsValid = false
  if bIsCancel and pwdInfo.status == SecondPwdStatus.ForceClose then
    bIsValid = true
  end
  if not bIsCancel and (pwdInfo.status == SecondPwdStatus.Enabled or pwdInfo.status == SecondPwdStatus.Disabled) then
    bIsValid = true
  end
  if not bIsValid then
    return
  end
  if bIsCancel then
    SafeLogic.ShowCancelCloseWindow()
  else
    SafeLogic.ShowForceCloseWindow()
  end
end

-- Original source @SafeLogic.lua, lines 589-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ShowForceCloseWindow]
SafeLogic.ShowForceCloseWindow = function()
  local param = {
    Type = Module.Safe.Config.SafeCommonType.SecondPwdForceClosed,
    Content = Module.Safe.Config.Loc.SecondPwdSetForceCloseTips,
    IsOneBtn = false,
    ConfirmText = Module.Safe.Config.Loc.ConfirmText,
    CancelText = Module.Safe.Config.Loc.CancelText,
    ConfirmCallback = SafeLogic._ForceCloseCallBack,
    CancelCallback = SafeLogic.UpdateSecondPwdInfo
  }
  Module.Safe:ShowSafePopWindow(param)
end

-- Original source @SafeLogic.lua, lines 602-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ShowCancelCloseWindow]
SafeLogic.ShowCancelCloseWindow = function()
  local pwdInfo = Server.AccountServer:GetSecondPwdInfo()
  if pwdInfo.force_close_finish then
    local timeStr = ""
    if IsBuildRegionCN() then
      timeStr = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(pwdInfo.force_close_finish)
    else
      timeStr = TimeUtil.TransUnixTimestamp2YYMMDDHHMMSSString(pwdInfo.force_close_finish)
    end
    local param = {
      Type = Module.Safe.Config.SafeCommonType.SecondPwdCancelClosed,
      Content = string.format(Module.Safe.Config.Loc.SecondPwdSetCancelForceCloseTips, timeStr),
      IsOneBtn = false,
      ConfirmText = Module.Safe.Config.Loc.ConfirmText,
      CancelText = Module.Safe.Config.Loc.CancelText,
      ConfirmCallback = SafeLogic._CancelCloseCallBack
    }
    Module.Safe:ShowSafePopWindow(param)
  end
end

-- Original source @SafeLogic.lua, lines 624-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:_ForceCloseCallBack]
SafeLogic.ForceCloseCallBack = function()
  local function callback(res)
    SafeLogic.ProcessPwdKeyCallBack(SecondPwdKey.ForceClose, res)
  end

  local timestamp, nonce, sign = SafeLogic.BuildSignForForceClose(false)
  Server.AccountServer:ReqSecondPwdForceClose(false, timestamp, nonce, sign, callback)
end

-- Original source @SafeLogic.lua, lines 632-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:_CancelCloseCallBack]
SafeLogic.CancelCloseCallBack = function()
  local function callback(res)
    SafeLogic.ProcessPwdKeyCallBack(SecondPwdKey.CancelForceClose, res)
  end

  local timestamp, nonce, sign = SafeLogic.BuildSignForForceClose(true)
  Server.AccountServer:ReqSecondPwdForceClose(true, timestamp, nonce, sign, callback)
end

-- Original source @SafeLogic.lua, lines 640-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:OnProcessErrorCode]
SafeLogic.OnProcessErrorCode = function(errorcode, res)
  logerror("OnProcessErrorCode:", errorcode)
  local bIsShowing = Facade.UIManager:GetPopUIByUINavId(UIName2ID.SecondPwdVerifyPanel, false)
  if not bIsShowing and errorcode == Err.PlayerInfoSecondPwdRequired then
    if res and res.CheckFailedPlayerIds and #res.CheckFailedPlayerIds > 0 then
      SafeLogic.ProcessMatchFailedBySecondPwdLimit(res)
    else
      SafeLogic.ShowVerifyPanel()
    end
  end
  if errorcode == Err.AuctionNeedFaceVerify then
    Module.GCloudSDK:ShowFaceWindow(res.face_verify_url)
  end
end

-- Original source @SafeLogic.lua, lines 659-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ShowVerifyPanel]
SafeLogic.ShowVerifyPanel = function()
  logerror("SafeLogic.ShowVerifyPanel..")
  local param = {}

  function param.CallBack(res, pwdHash)
    SafeLogic.ProcessVerifyCallback(SecondPwdKey.Proto, pwdHash, res)
  end

  param.IsCheck = false
  param.Source = 0
  Module.Safe:ShowSecondPwdVerifyPanel(param)
end

-- Original source @SafeLogic.lua, lines 670-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:ProcessMatchFailedBySecondPwdLimit]
SafeLogic.ProcessMatchFailedBySecondPwdLimit = function(res)
  logerror("SafeLogic.ProcessMatchFailedBySecondPwdLimit..")
  local playerIds = res.CheckFailedPlayerIds
  if not playerIds or #playerIds == 0 then
    return
  end
  local members = Server.TeamServer:GetMembers()
  local myId = Server.AccountServer:GetPlayerId()
  local bContainMe = false
  local teammateNames = {}
  logerror("myId", myId)
  logerror("type:", type(myId))
  for i = 1, #playerIds do
    local idStr = playerIds[i]
    if idStr == myId or tostring(idStr) == myId then
      bContainMe = true
    else
      local member = members[idStr] or members[playerIds[i]]
      if member then
        table.insert(teammateNames, member.PlayerName)
      end
    end
  end
  local bHasTeammate = 0 < #teammateNames

  local function showTeammateTips()
    local nameStr = teammateNames[1]
    for i = 2, #teammateNames do
      nameStr = string.format("%s、%s", nameStr, teammateNames[i])
    end
    nameStr = string.format("<customstyle color=\"Color_Highlight01\">%s</>", nameStr)
    local tips = string.format(Module.Safe.Config.Loc.TeamMateNeedVerifySecondPwd, nameStr)
    Module.CommonTips:ShowSimpleTip(tips, 5)
  end

  if bContainMe and bHasTeammate then
    SafeLogic.ShowVerifyPanel()
    showTeammateTips()
  elseif bContainMe then
    SafeLogic.ShowVerifyPanel()
  else
    showTeammateTips()
  end
end

-- Original source @SafeLogic.lua, lines 725-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeLogic][string:OnRelayConnected]
SafeLogic.OnRelayConnected = function()
  SafeLogic.UpdateSecondPwdInfo(true)
end

return SafeLogic
