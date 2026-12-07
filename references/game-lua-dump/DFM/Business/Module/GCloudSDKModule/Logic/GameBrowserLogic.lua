-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic
-- Debug sources: @GameBrowserLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameBrowserLogic = {}

-- Original source @GameBrowserLogic.lua, lines 16-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:OpenUrl]
GameBrowserLogic.OpenUrl = function(url, screenType, isFullScreen, isUseURLEncode, extraJson, isBrowser, scheduleID, scheduleCallBack, muteGameBGM)
  if not isBrowser and not IsConsole() then
    if Module.GCloudSDK.Field:GetWebBrowserOpengingState() then
      logerror("GameBrowserLogic.OpenUrl is already opening")
      return
    end
    Module.GCloudSDK.Field:SetScheduleID(scheduleID)
    Module.GCloudSDK.Field:SetScheduleCallback(scheduleCallBack)
    Module.GCloudSDK.Field:SetMuteGameBGM(muteGameBGM or false)
    Module.GCloudSDK.Field:SetWebBrowserOpengingState(true)
  end
  screenType = screenType or 1
  if PLATFORM_WINDOWS then
    screenType = 2
  end
  isFullScreen = isFullScreen or false
  isUseURLEncode = isUseURLEncode == nil or isUseURLEncode
  isBrowser = isBrowser or false
  UDFMGameBrowser.OpenUrl(url, screenType, isFullScreen, isUseURLEncode, extraJson, isBrowser)
end

-- Original source @GameBrowserLogic.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:SimpleOpenUrl]
GameBrowserLogic.SimpleOpenUrl = function(url)
  UDFMGameBrowser.SimpleOpenUrl(url)
end

-- Original source @GameBrowserLogic.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:OnWebViewOptNotify]
GameBrowserLogic.OnWebViewOptNotify = function(type, jsonData)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:Invoke(type, jsonData)
end

-- Original source @GameBrowserLogic.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:LaunchURL]
GameBrowserLogic.LaunchURL = function(url)
  return UDFMGameBrowser.LaunchURL(url, "", "")
end

-- Original source @GameBrowserLogic.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:GetEncodeUrl]
GameBrowserLogic.GetEncodeUrl = function(url)
  return UDFMGameBrowser.GetEncodeUrl(url)
end

-- Original source @GameBrowserLogic.lua, lines 81-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:OpenSDKWebBrowserUrl]
GameBrowserLogic.OpenSDKWebBrowserUrl = function(params)
  loginfo("GameBrowserLogic.OpenSDKWebBrowserUrl url:", params.url or "")
  if Module.GCloudSDK.Field:GetWebBrowserOpengingState() then
    logerror("GameBrowserLogic.OpenSDKWebBrowserUrl", "WebBrowser is already opening")
    return
  end
  Module.GCloudSDK.Field:SetScheduleID(params.scheduleID)
  Module.GCloudSDK.Field:SetScheduleCallback(params.scheduleCallBack)
  Module.GCloudSDK.Field:SetMuteGameBGM(params.muteGameBGM or false)
  Module.GCloudSDK.Field:SetWebBrowserOpengingState(true)
  params.title = params.title or ""
  if params.width_scale then
    params.width_scale = math.clamp(params.width_scale, 0.27, 1)
  elseif params.width == nil then
    params.width_scale = 1
  end
  if params.height_scale then
    params.height_scale = math.clamp(params.height_scale, 0.43, 1)
  elseif params.height == nil then
    params.height_scale = 1
  end
  params.showBackBtn = params.showBackBtn or false
  params.showFowardBtn = params.showFowardBtn or false
  params.showRefreshBtn = params.showRefreshBtn or false
  params.showOutsideWebBrowserBtn = params.showOutsideWebBrowserBtn or false
  Facade.UIManager:AsyncShowUI(UIName2ID.SDKWebBrowserPanel, GameBrowserLogic.OnSDKWebBrowserPanelCreateFinished, nil, params)
end

-- Original source @GameBrowserLogic.lua, lines 115-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:GetDataFromUrl]
GameBrowserLogic.GetDataFromUrl = function(url)
  local data = {}
  local index = string.find(url, "?")
  local paramstr = ""
  if index then
    paramstr = string.sub(url, index + 1)
  end
  for params in string.gmatch(paramstr, "[^%&%?]+") do
    for key, value in string.gmatch(params, "(.+)=(.*)") do
      data[key] = value
    end
  end
  return data
end

-- Original source @GameBrowserLogic.lua, lines 133-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:GetUrlFromData]
GameBrowserLogic.GetUrlFromData = function(data)
  local str = ""
  local bfirstTime = true
  for key, value in pairs(data) do
    if bfirstTime then
      bfirstTime = false
      str = str .. string.format("?%s=%s", key, value)
    else
      str = str .. string.format("&%s=%s", key, value)
    end
  end
  return str
end

-- Original source @GameBrowserLogic.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:urlDecode]
GameBrowserLogic.urlDecode = function(str)
  str = string.gsub(str, "+", " ")
  str = string.gsub(str, "%%(%x%x)", function(h)
    return string.char(tonumber(h, 16))
  end)
  return str
end

-- Original source @GameBrowserLogic.lua, lines 159-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:GetWebBrowserDataFromUrl]
GameBrowserLogic.GetWebBrowserDataFromUrl = function(url)
  local data = GameBrowserLogic.GetDataFromUrl(url)
  if data.WebBrowserData and data.WebBrowserData ~= "" then
    data.WebBrowserData = GameBrowserLogic.urlDecode(data.WebBrowserData)
    local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
    local Json = JsonFactory.createJson()
    local urlData = Json.decode(data.WebBrowserData, 1)
    return urlData
  end
  return {}
end

-- Original source @GameBrowserLogic.lua, lines 174-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:GetAdditionalInfo]
GameBrowserLogic.GetAdditionalInfo = function(webBrowserData)
  local url = webBrowserData.url or ""
  local data = GameBrowserLogic.GetDataFromUrl(url)
  if webBrowserData.additionalParams then
    for param in string.gmatch(webBrowserData.additionalParams, "[^%#]+") do
      if param == "openid" then
        data.openid = Server.SDKInfoServer:GetOpenIdStr()
      elseif param == "language" then
        data.laugue = LocalizeTool.GetCurrentCulture()
      elseif param == "zoneid" then
        data.zoneid = Server.SDKInfoServer:GetZoneId()
      elseif param == "area_id" then
        data.area_id = Server.PayServer:GetRegistrationnumericCode()
      elseif param == "regioncode" then
        data.regioncode = Server.SDKInfoServer:GetFirstLoginRegion()
      elseif param == "access_token" then
        data.access_token = Server.SDKInfoServer:GetAccessToken()
      end
    end
    data.info = GameBrowserLogic.GenerateMD5Hash(data)
  end
  local index = string.find(url, "?")
  if index then
    url = string.sub(url, 1, index - 1)
  end
  url = url .. GameBrowserLogic.GetUrlFromData(data)
  return url
end

-- Original source @GameBrowserLogic.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:OnSDKWebBrowserPanelCreateFinished]
GameBrowserLogic.OnSDKWebBrowserPanelCreateFinished = function(uiIns)
  Module.GCloudSDK.Field:SetSDKWebBrowserPanel(uiIns)
end

-- Original source @GameBrowserLogic.lua, lines 207-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:CloseSDKWebBrowserPanel]
GameBrowserLogic.CloseSDKWebBrowserPanel = function()
  local panel = Module.GCloudSDK.Field:GetSDKWebBrowserPanel()
  if panel then
    Facade.UIManager:CloseUI(panel)
    Module.GCloudSDK.Field:SetSDKWebBrowserPanel(nil)
  end
end

-- Original source @GameBrowserLogic.lua, lines 215-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:GenerateMD5Hash]
GameBrowserLogic.GenerateMD5Hash = function(data, secret)
  local sortByAsicData = {
    {
      key = "appSecret",
      value = secret or "ed7xWDmA"
    }
  }
  for _key, _value in pairs(data) do
    sortByAsicData[#sortByAsicData + 1] = {key = _key, value = _value}
  end
  table.sort(sortByAsicData, function(A, B)
    return A.key < B.key
  end)
  local origin = ""
  for i, v in ipairs(sortByAsicData) do
    if v.value ~= "" then
      origin = origin .. v.key .. v.value
    end
  end
  local ret = ""
  if UDFMGameBrowser and UDFMGameBrowser.GetMD5Hash then
    ret = UDFMGameBrowser.GetMD5Hash(origin)
  end
  return ret
end

-- Original source @GameBrowserLogic.lua, lines 247-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameBrowserLogic][string:CallJS]
GameBrowserLogic.CallJS = function(jsonJSParams)
  if UDFMGameBrowser and UDFMGameBrowser.CallJS then
    UDFMGameBrowser.CallJS(jsonJSParams)
  end
end

return GameBrowserLogic
