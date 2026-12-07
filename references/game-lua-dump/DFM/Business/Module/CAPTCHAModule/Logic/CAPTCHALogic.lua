-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic
-- Debug sources: @CAPTCHALogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CAPTCHALogic = {}

-- Original source @CAPTCHALogic.lua, lines 23-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:OnInitModule]
CAPTCHALogic.OnInitModule = function()
  loginfo("CAPTCHALogic.OnInitModule")
  trycall(Facade.ServerManager.InitServer, Facade.ServerManager, "CAPTCHA")
  CAPTCHAField = Module.CAPTCHA.Field
  if Module.GCloudSDK.Config then
    Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:AddListener(CAPTCHALogic.OnGCloudWebBrowserCallback)
    Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:AddListener(CAPTCHALogic.OnWebBrowserCallback)
    Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose:AddListener(CAPTCHALogic.StartReportVerificationCodeStatus)
  end
end

-- Original source @CAPTCHALogic.lua, lines 37-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:OnDestroyModule]
CAPTCHALogic.OnDestroyModule = function()
  CAPTCHAField = nil
  if Module.GCloudSDK.Config then
    Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:RemoveListener(CAPTCHALogic.OnGCloudWebBrowserCallback)
    Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:RemoveListener(CAPTCHALogic.OnWebBrowserCallback)
    Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose:RemoveListener(CAPTCHALogic.StartReportVerificationCodeStatus)
  end
end

-- Original source @CAPTCHALogic.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:StartReportVerificationCodeStatus]
CAPTCHALogic.StartReportVerificationCodeStatus = function()
  Timer.DelayCall(1, CAPTCHALogic.ReportVerificationCodeStatus)
end

-- Original source @CAPTCHALogic.lua, lines 53-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:OnWebBrowserCallback]
CAPTCHALogic.OnWebBrowserCallback = function(url)
  print("CAPTCHALogic.OnWebBrowserCallback", url)
  if url ~= "" then
    local result = Json.decode(url)
    if CAPTCHAField and result and table.istable(result) and result.errorMessage and result.errorMessage:find("CAPTCHA") then
      if CAPTCHAField._CAPTCHAResult == nil then
        CAPTCHAField._CAPTCHAResult = result
      elseif CAPTCHAField._CAPTCHAResult.endTime and result.endTime and CAPTCHAField._CAPTCHAResult.endTime < result.endTime then
        CAPTCHAField._CAPTCHAResult = result
      end
    end
  end
end

-- Original source @CAPTCHALogic.lua, lines 72-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:OnGCloudWebBrowserCallback]
CAPTCHALogic.OnGCloudWebBrowserCallback = function(type, url)
  print("CAPTCHALogic.OnGCloudWebBrowserCallback", type, url)
  if type == 100 then
    CAPTCHALogic.StartReportVerificationCodeStatus()
  elseif type == 101 then
    local result = Json.decode(url)
    if result and result.message then
      CAPTCHALogic.OnWebBrowserCallback(result.message)
    end
  end
end

-- Original source @CAPTCHALogic.lua, lines 86-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:ReportVerificationCodeStatus]
CAPTCHALogic.ReportVerificationCodeStatus = function()
  print("CAPTCHALogic.ReportVerificationCodeStatus")
  if CAPTCHAField and CAPTCHAField._CAPTCHAResult and CAPTCHAField._CAPTCHAResult.ret then
    local result = CAPTCHAField._CAPTCHAResult
    print("CAPTCHALogic.ReportVerificationCodeStatus ret ", Json.encode(result))
    local clientInfo = LogAnalysisTool.GetClientInfoLog()
    local deviceId = clientInfo and clientInfo.device_id or ""
    if result.ret == 0 then
      Server.CAPTCHAServer:SendVerificationCodeTokenReq(result.appid, result.ticket, result.randstr, "", 0, result.bizState or "", result.endTime - result.startTime, CAPTCHAField._lastCAPTCHASceneID, LocalizeTool.GetCurrentCulture())
      Server.CAPTCHAServer:VerificationCodeStatusFlowReq(result.errorCode, result.endTime - result.startTime, CAPTCHAField._lastCAPTCHASceneID, LocalizeTool.GetCurrentCulture(), deviceId)
    elseif result.ret == 2 then
      if result.errorCode == 1 or result.errorCode == 2 then
        local viewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
        Server.CAPTCHAServer:VerificationCodeSkipReq(result.errorCode, result.endTime - result.startTime, result.errorCode, Module.LitePackage:GetNetworkState(), string.format("(%d, %d)", viewportSize.X, viewportSize.Y), CAPTCHAField._lastCAPTCHASceneID)
      end
      Server.CAPTCHAServer:VerificationCodeStatusFlowReq(result.errorCode, result.endTime - result.startTime, CAPTCHAField._lastCAPTCHASceneID, LocalizeTool.GetCurrentCulture(), deviceId)
      if Module.CAPTCHA.Config.ErrorCodeTextMap[result.errorCode] then
        Module.CommonTips:ShowSimpleTip(Module.CAPTCHA.Config.ErrorCodeTextMap[result.errorCode])
      end
    end
    CAPTCHAField._CAPTCHAResult = nil
  end
end

-- Original source @CAPTCHALogic.lua, lines 119-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:GetCAPTCHAUrl]
CAPTCHALogic.GetCAPTCHAUrl = function(scene_id)
  local url = ""
  if CAPTCHAField then
    local userLanguage = LocalizeTool.GetCurrentCulture() or ""
    local vopenid = Server.SDKInfoServer:GetOpenIdStr() or ""
    local clientInfo = LogAnalysisTool.GetClientInfoLog()
    local deviceId = clientInfo and clientInfo.device_id or ""
    url = string.format("%s/%s/Resource/%s?appid=%s&describe=%s&maxStayDuration=%d&userLanguage=%s&vopenid=%s&DeviceId=%s", UAppSetting.GetCDNUrl(), UAppSetting.Get().CDNRoot, CAPTCHAField:GetCAPTCHAUrl(scene_id), CAPTCHAField:GetCAPTCHAAppID(scene_id), CAPTCHALogic.EncodeURL(CAPTCHAField:GetCAPTCHADescribe(scene_id)), CAPTCHAField:GetCAPTCHAMaxDuration(scene_id), CAPTCHALogic.EncodeURL(userLanguage), CAPTCHALogic.EncodeURL(vopenid), CAPTCHALogic.EncodeURL(deviceId))
  end
  print("CAPTCHALogic.GetCAPTCHAUrl", url)
  return url
end

-- Original source @CAPTCHALogic.lua, lines 137-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:ShowCAPTCHA]
CAPTCHALogic.ShowCAPTCHA = function(scene_id)
  if CAPTCHAField then
    CAPTCHAField._lastCAPTCHASceneID = scene_id
    CAPTCHAField._CAPTCHAResult = nil
    local url = CAPTCHALogic.GetCAPTCHAUrl(scene_id)
    Module.GCloudSDK:OpenUrl(url, 3, false, false, "", false, {
      title = Module.CAPTCHA.Config.localTextList.MainPanelTitle,
      width = 400,
      height = 500,
      enableDpiScale = true
    })
  end
end

-- Original source @CAPTCHALogic.lua, lines 154-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:DecodeURL]
CAPTCHALogic.DecodeURL = function(url)
  url = string.gsub(url, "%%(%x%x)", function(h)
    return string.char(tonumber(h, 16))
  end)
  return url
end

-- Original source @CAPTCHALogic.lua, lines 162-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.Logic.CAPTCHALogic][string:EncodeURL]
CAPTCHALogic.EncodeURL = function(url)
  url = string.gsub(url, "([^%w%.%-_~ ])", function(c)
    return string.format("%%%02X", string.byte(c))
  end)
  return string.gsub(url, " ", "+")
end

return CAPTCHALogic
