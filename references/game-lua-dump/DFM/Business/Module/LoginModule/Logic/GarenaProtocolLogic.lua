-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic
-- Debug sources: @GarenaProtocolLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GarenaProtocolLogic = {}

-- Original source @GarenaProtocolLogic.lua, lines 79-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:InitEssentialInfo]
GarenaProtocolLogic.InitEssentialInfo = function()
  local regionConfig = this.GetRegionConfig()
  regionCode = regionConfig.code
  locale = regionConfig.locale
  GarenaAppId = UE.INTLSDKAPI.GetConfig("GARENA_APP_SDK_ASSIGN_ID", "", "INTL") or DEFAULT_GARENA_APP_ID
  AccessToken = Server.SDKInfoServer:GetAccessToken()
  ShipURL = string.format("https://%s.connect.garena.com", GarenaAppId)
end

-- Original source @GarenaProtocolLogic.lua, lines 89-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:GetRegionConfig]
GarenaProtocolLogic.GetRegionConfig = function()
  local isVietnam = Server.SDKInfoServer:IsRegionVietnam()
  return isVietnam and REGION_CONFIG.vn or REGION_CONFIG.br
end

-- Original source @GarenaProtocolLogic.lua, lines 95-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:GetLocalizedConfig]
GarenaProtocolLogic.GetLocalizedConfig = function()
  local config = LOCALIZED_CONFIG[regionCode]
  if not config then
    logwarning("GarenaProtocolLogic: regionCode not found, using vn as default")
    return LOCALIZED_CONFIG.vn
  end
  return config
end

-- Original source @GarenaProtocolLogic.lua, lines 105-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:HandleHttpError]
GarenaProtocolLogic.HandleHttpError = function(Infos, errorCode, errorMsg, retryCallback)
  logerror("GarenaProtocolLogic HTTP Error - ", errorMsg, " errorCode: ", errorCode)
  if tostring(errorCode) == ERROR_CODE_TOKEN_EXPIRED then
    this.BackToLogin()
    return true
  end
  if retryCallback and (tostring(errorCode) ~= ERROR_CODE_SUCCESS or not Infos) then
    logerror("GarenaProtocolLogic.HandleHttpError: Invalid response, errorCode: ", errorCode)
    retryCallback()
    return true
  end
  return false
end

-- Original source @GarenaProtocolLogic.lua, lines 123-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:BuildUrlParams]
GarenaProtocolLogic.BuildUrlParams = function(params)
  if not params or next(params) == nil then
    return ""
  end
  local paramList = {}
  for key, value in pairs(params) do
    table.insert(paramList, tostring(key) .. "=" .. tostring(value))
  end
  return table.concat(paramList, "&")
end

-- Original source @GarenaProtocolLogic.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:StartAgeAuth]
GarenaProtocolLogic.StartAgeAuth = function()
  this.InitEssentialInfo()
  this.RequestAgeSettings()
end

-- Original source @GarenaProtocolLogic.lua, lines 147-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:RequestAgeSettings]
GarenaProtocolLogic.RequestAgeSettings = function()
  loginfo("GarenaProtocolLogic.RequestAgeSettings")
  local regionConfig = this.GetRegionConfig()
  local Params = {app_id = GarenaAppId, region = regionCode}
  this.RequestUrl4Json(regionConfig.apiUrl, Params, this.OnAgeSettingsGet)
  this.HandleTimeOutAndLoadUI(this.AgeSettingsOverTime)
end

-- Original source @GarenaProtocolLogic.lua, lines 162-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:RequestAgeInfos]
GarenaProtocolLogic.RequestAgeInfos = function()
  loginfo("GarenaProtocolLogic.RequestAgeInfos")
  local regionConfig = this.GetRegionConfig()
  local Params = {
    app_id = GarenaAppId,
    region = regionCode,
    access_token = AccessToken
  }
  this.RequestUrl4Json(regionConfig.userInfoUrl, Params, this.OnAgeInfosGet)
  this.HandleTimeOutAndLoadUI(this.AgeInfosOverTime)
end

-- Original source @GarenaProtocolLogic.lua, lines 178-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:AgeSettingsOverTime]
GarenaProtocolLogic.AgeSettingsOverTime = function()
  loginfo("GarenaProtocolLogic.AgeSettingsOverTime")
  this.UnHandleTimeOutAndLoadUI()
  local config = this.GetLocalizedConfig()
  if config then
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(config.OverTimeHint, this.RequestAgeSettings, config.RequestInfoText)
  end
end

-- Original source @GarenaProtocolLogic.lua, lines 189-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:AgeInfosOverTime]
GarenaProtocolLogic.AgeInfosOverTime = function()
  loginfo("GarenaProtocolLogic.AgeInfosOverTime")
  this.UnHandleTimeOutAndLoadUI()
  local config = this.GetLocalizedConfig()
  if config then
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(config.OverTimeHint, this.RequestAgeInfos, config.RequestInfoText)
  end
end

-- Original source @GarenaProtocolLogic.lua, lines 200-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:HandleTimeOutAndLoadUI]
GarenaProtocolLogic.HandleTimeOutAndLoadUI = function(callbackFunc)
  if not callbackFunc then
    logerror("GarenaProtocolLogic.HandleTimeOutAndLoadUI: callbackFunc is nil")
    return
  end
  local handle = Timer.DelayCall(DEFAULT_TIMEOUT_SECONDS, callbackFunc)
  Module.Login.Field:SetVnAgeInfoRequestHandle(handle)
  local loadingWidgetHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PostLaunchWaitWidget)
  Module.Login.Field:SetGarenaLoadingUIHandle(loadingWidgetHandle)
end

-- Original source @GarenaProtocolLogic.lua, lines 216-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:UnHandleTimeOutAndLoadUI]
GarenaProtocolLogic.UnHandleTimeOutAndLoadUI = function()
  local handle = Module.Login.Field:GetVnAgeInfoRequestHandle()
  if handle then
    Timer.CancelDelay(handle)
    Module.Login.Field:SetVnAgeInfoRequestHandle(nil)
  end
  local loadingWidgetHandle = Module.Login.Field:GetGarenaLoadingUIHandle()
  if loadingWidgetHandle then
    Facade.UIManager:CloseUIByHandle(loadingWidgetHandle)
    Module.Login.Field:SetGarenaLoadingUIHandle(nil)
  end
end

-- Original source @GarenaProtocolLogic.lua, lines 233-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:OnAgeSettingsGet]
GarenaProtocolLogic.OnAgeSettingsGet = function(HttpRequest, HttpResponse, bSucceeded)
  loginfo("GarenaProtocolLogic.OnAgeSettingsGet")
  if not bSucceeded then
    logerror("GarenaProtocolLogic.OnAgeSettingsGet: Request failed")
    return
  end
  this.UnHandleTimeOutAndLoadUI()
  local AgeSettings, errorCode = this.OnHttpRequestCompleted(HttpRequest, HttpResponse, bSucceeded)
  if this.HandleHttpError(AgeSettings, errorCode, "OnAgeSettingsGet", this.AgeSettingsOverTime) then
    return
  end
  local bIsRequired = AgeSettings.is_form_required or false
  AgeAuthURL = AgeSettings.web_url or AgeAuthURL
  loginfo("GarenaProtocolLogic.OnAgeSettingsGet web_url: ", AgeAuthURL)
  loginfo("GarenaProtocolLogic.OnAgeSettingsGet is_form_required: ", bIsRequired)
  if bIsRequired then
    this.RequestAgeInfos()
  else
    this.BackToLogin()
  end
end

-- Original source @GarenaProtocolLogic.lua, lines 265-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:OnAgeInfosGet]
GarenaProtocolLogic.OnAgeInfosGet = function(HttpRequest, HttpResponse, bSucceeded)
  loginfo("GarenaProtocolLogic.OnAgeInfosGet")
  if not bSucceeded then
    logerror("GarenaProtocolLogic.OnAgeInfosGet: Request failed")
    return
  end
  this.UnHandleTimeOutAndLoadUI()
  local AgeInfos, errorCode = this.OnHttpRequestCompleted(HttpRequest, HttpResponse, bSucceeded)
  if this.HandleHttpError(AgeInfos, errorCode, "OnAgeInfosGet", this.AgeInfosOverTime) then
    return
  end
  local bIsAdult = AgeInfos.age_group == "ADULT" or false
  local bIsSkipped = AgeInfos.has_user_skipped or false
  local bIsIdentified = AgeInfos.has_user_identified or false
  loginfo("GarenaProtocolLogic.OnAgeInfosGet AgeInfos.age_group: ", AgeInfos.age_group)
  loginfo("GarenaProtocolLogic.OnAgeInfosGet bIsAdult: ", bIsAdult)
  loginfo("GarenaProtocolLogic.OnAgeInfosGet bIsSkipped: ", bIsSkipped)
  loginfo("GarenaProtocolLogic.OnAgeInfosGet bIsIdentified: ", bIsIdentified)
  if bIsSkipped or bIsIdentified then
    this.BackToLogin()
    if Server.SDKInfoServer:IsRegionBrazilGA() then
      Server.SDKInfoServer:SetShouldBlockGAMinorChat(not bIsAdult)
    end
  else
    local config = this.GetLocalizedConfig()
    if config then
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(config.FirstHintText, this.OpenGarenaAgeAuthPage, config.GoToAuthText)
    end
  end
end

-- Original source @GarenaProtocolLogic.lua, lines 309-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:OpenGarenaAgeAuthPage]
GarenaProtocolLogic.OpenGarenaAgeAuthPage = function()
  loginfo("GarenaProtocolLogic.OpenGarenaAgeAuthPage")
  if not AgeAuthURL or not AccessToken then
    logerror("GarenaProtocolLogic.OpenGarenaAgeAuthPage: Missing required parameters")
    return
  end
  local finalURL = string.format("%s?region=%s&locale=%s&access_token=%s&app_id=%s", AgeAuthURL, regionCode, locale, AccessToken, GarenaAppId)
  Module.GCloudSDK:OpenUrl(finalURL)
  if IsHD() then
    Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose:AddListener(this.GarenaOnWebBrowserClose_PC)
  else
    Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:AddListener(this.GarenaOnWebBrowserClose_Mobile)
  end
end

-- Original source @GarenaProtocolLogic.lua, lines 331-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:GarenaOnWebBrowserClose_Mobile]
GarenaProtocolLogic.GarenaOnWebBrowserClose_Mobile = function(type, jsonData)
  loginfo("GarenaProtocolLogic.GarenaOnWebBrowserClose_Mobile type:", type, " jsonData:", jsonData)
  if type == WEB_BROWSER_CLOSE_TYPE then
    Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:RemoveListener(this.GarenaOnWebBrowserClose_Mobile)
    this.RequestAgeInfos()
  end
end

-- Original source @GarenaProtocolLogic.lua, lines 342-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:GarenaOnWebBrowserClose_PC]
GarenaProtocolLogic.GarenaOnWebBrowserClose_PC = function()
  loginfo("GarenaProtocolLogic.GarenaOnWebBrowserClose_PC")
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose:RemoveListener(this.GarenaOnWebBrowserClose_PC)
  this.RequestAgeInfos()
end

-- Original source @GarenaProtocolLogic.lua, lines 355-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:RequestUrl4Json]
GarenaProtocolLogic.RequestUrl4Json = function(Url, Params, callbackFunc)
  if not Url or not callbackFunc then
    logerror("GarenaProtocolLogic.RequestUrl4Json: Invalid parameters")
    return
  end
  local HttpModule = FHttpModule.Get()
  local HttpRequest = HttpModule:CreateRequest()
  local finalUrl = this.CombineRequestUrl(Url, Params)
  local HttpDelegate = HttpRequest:OnProcessRequestComplete()
  HttpDelegate:Bind(callbackFunc)
  HttpRequest:SetURL(finalUrl)
  HttpRequest:SetVerb("Get")
  HttpRequest:ProcessRequest()
end

-- Original source @GarenaProtocolLogic.lua, lines 375-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:CombineRequestUrl]
GarenaProtocolLogic.CombineRequestUrl = function(BaseUrl, Params)
  if not BaseUrl then
    logerror("GarenaProtocolLogic.CombineRequestUrl: BaseUrl is nil")
    return ""
  end
  local baseURL = VersionUtil.IsShipping() and ShipURL or TestURL
  if not baseURL then
    logerror("GarenaProtocolLogic.CombineRequestUrl: baseURL is nil")
    return ""
  end
  local paramString = this.BuildUrlParams(Params)
  local finalURL = baseURL .. BaseUrl
  if paramString and paramString ~= "" then
    finalURL = finalURL .. "?" .. paramString
  end
  loginfo("GarenaProtocolLogic.CombineRequestUrl URL: ", finalURL)
  return finalURL
end

-- Original source @GarenaProtocolLogic.lua, lines 400-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:OnHttpRequestCompleted]
GarenaProtocolLogic.OnHttpRequestCompleted = function(HttpRequest, HttpResponse, bSucceeded)
  local url = HttpResponse and HttpResponse:GetURL() or "unknown"
  local data
  local errorCode = ERROR_CODE_SUCCESS
  loginfo("GarenaProtocolLogic.OnHttpRequestCompleted URL: ", url, ", bSucceeded: ", bSucceeded)
  if bSucceeded and HttpResponse then
    local json = HttpResponse:GetContentAsString()
    loginfo("GarenaProtocolLogic.OnHttpRequestCompleted JSON: ", json)
    if json and json ~= "" then
      local json_tb = Json.decode(json)
      if json_tb and isvalid(json_tb) then
        data = json_tb.data
        errorCode = json_tb.code or ERROR_CODE_SUCCESS
      else
        logerror("GarenaProtocolLogic.OnHttpRequestCompleted: Failed to decode JSON, URL: ", url)
        logerror("GarenaProtocolLogic.OnHttpRequestCompleted: Failed to decode JSON, JSON: ", json)
      end
    else
      logerror("GarenaProtocolLogic.OnHttpRequestCompleted: Empty response")
    end
  end
  return data, errorCode
end

-- Original source @GarenaProtocolLogic.lua, lines 434-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:BackToLogin]
GarenaProtocolLogic.BackToLogin = function()
  local LoginInteractLogic = require("DFM.Business.Module.LoginModule.LoginInteractLogic")
  if LoginInteractLogic and LoginInteractLogic.ProcessLoginConnect then
    LoginInteractLogic.ProcessLoginConnect()
  else
    logerror("GarenaProtocolLogic.BackToLogin: LoginInteractLogic not found")
  end
end

-- Original source @GarenaProtocolLogic.lua, lines 444-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.GarenaProtocolLogic][string:ConfirmExitGame]
GarenaProtocolLogic.ConfirmExitGame = function()
  loginfo("GarenaProtocolLogic Confirm ExitGame")
  UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
end

return GarenaProtocolLogic
