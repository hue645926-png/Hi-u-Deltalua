-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PayModule.Logic.MidasLogic
-- Debug sources: @MidasLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MidasLogic = {}

-- Original source @MidasLogic.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:AddListener]
MidasLogic.AddListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:AddListener(this._OnLoginSuccess)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:AddListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:AddListener(this._OnSDKWebBrowserCallback)
end

-- Original source @MidasLogic.lua, lines 68-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:RemoveListener]
MidasLogic.RemoveListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:RemoveListener(this._OnLoginSuccess)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:RemoveListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:RemoveListener(this._OnSDKWebBrowserCallback)
end

-- Original source @MidasLogic.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:_OnLoginSuccess]
MidasLogic.OnLoginSuccess = function()
  MidasLogic._Init()
end

-- Original source @MidasLogic.lua, lines 78-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:_Init]
MidasLogic.Init = function()
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  local zoneId = "1"
  local goodsZoneId = "1"
  local offerId = Server.PayServer:GetOfferId()
  if VersionUtil.IsShipping() then
    _env = "release"
  end
  local channelId = Server.SDKInfoServer:GetChannel()
  local pay_token = Server.PayServer:GetPayToken()
  _midasIns.EnableLog = _enbleLog
  _midasIns.ProcessName = _processName
  _midasIns.IDC = _idc
  _midasIns.IDCInfo = _idcInfo
  _midasIns.Env = _env
  _midasIns.OpenId = openId
  _midasIns.OpenKey = pay_token.openkey
  _midasIns.SessionId = pay_token.session_id
  _midasIns.SessionType = pay_token.session_type
  _midasIns.PF = pay_token.pf
  _midasIns.PFKey = pay_token.pfkey
  _midasIns.ZoneId = zoneId
  _midasIns.OfferId = offerId
  if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
    local bIsQRCodeLogin = Facade.ConfigManager:GetBoolean("bIsQRCodeLogin", false)
    loginfo("[MidasLogic] Pay bIsQRCodeLogin:", bIsQRCodeLogin)
    local appExtends = ""
    appExtends = "enableScanPay=1"
    local extrasJsonData = Json.encode(_extras)
    _midasIns.AppExtends = appExtends
    _midasIns.Extras = extrasJsonData
    loginfo("[MidasLogic] Pay appExtends:", appExtends)
    loginfo("[MidasLogic] Pay extrasJsonData:", extrasJsonData)
  elseif PLATFORM_IOS then
    _midasIns.GoodsZoneId = goodsZoneId
  end
  _businessId = _midasIns.BusinessId
  _midasIns:Init()
end

-- Original source @MidasLogic.lua, lines 133-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:Pay]
MidasLogic.Pay = function(goodsTokenUrl)
  if DFHD_LUA == 1 then
    loginfo("MidasLogic.Pay PC")
    local pay_token = Server.PayServer:GetPayToken()
    local sandbox = "0"
    if _env == "test" then
      sandbox = "1"
    end
    local param = {
      sandbox = sandbox,
      goodstokenurl = goodsTokenUrl,
      pf = pay_token.pf,
      session_id = pay_token.session_id,
      session_type = pay_token.session_type,
      openid = pay_token.openid,
      openkey = pay_token.openkey,
      wxappid = _wxappid,
      use_msdk_broswer = _use_msdk_browser
    }
    local jsonData = Json.encode(param)
    local jsonStr = tostring(jsonData)
    jsonStr = string.encodeunicode(jsonStr)
    local urlParam = string.urlencode(jsonStr)
    local url = _pc_url .. "?param=" .. urlParam
    loginfo("MidasLogic.Pay offerid:", _midasIns.OfferId)
    if _use_msdk_browser then
      local extraJson = "{\"webview_window_scale\":0.5}"
      loginfo("[MidasLogic] Pay msdk url:", url, " --extraJson:", extraJson)
      Module.GCloudSDK:OpenUrl(url, 2, false, true, extraJson)
    else
      loginfo("[MidasLogic] Pay df sdk url:", url)
      local webContentTitle = Module.Pay.Config.Loc.WebViewTitle
      local webContentWidth = _webContentWidth
      local webContentHeight = _webContentHeight
      Module.GCloudSDK:OpenSDKWebBrowserUrl({
        url = url,
        title = webContentTitle,
        width = webContentWidth,
        height = webContentHeight,
        enableDpiScale = true
      })
    end
  else
    loginfo("MidasLogic.Pay Mobile")
    _midasIns.TokenType = EMidasTokenType.GETTOKENTYPE_SERVER
    _midasIns.GoodsTokenUrl = goodsTokenUrl
    loginfo("MidasLogic.Pay offerid:", _midasIns.OfferId)
    _midasIns:Pay()
  end
end

-- Original source @MidasLogic.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:ReapplyReceipt]
MidasLogic.ReapplyReceipt = function()
  _midasIns:Reprovide()
end

-- Original source @MidasLogic.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:GetProductInfo]
MidasLogic.GetProductInfo = function(productIdList)
end

-- Original source @MidasLogic.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:GetBusinessId]
MidasLogic.GetBusinessId = function()
  return _businessId
end

-- Original source @MidasLogic.lua, lines 202-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:_OnGCloudSDKWebBrowserCallback]
MidasLogic.OnGCloudSDKWebBrowserCallback = function(type, jsonData)
  loginfo("MidasLogic._OnThirdSDKWebBrowserCallback type:", type, " jsonData:", jsonData)
  if string.isempty(jsonData) then
    loginfo("MidasLogic._OnThirdSDKWebBrowserCallback no json data, type:", type)
    return
  end
  local json = Json.decode(jsonData)
  if json then
    local midasRetCode = json.midasRetCode
    if midasRetCode then
      loginfo("MidasLogic._OnThirdSDKWebBrowserCallback midasRetCode:", midasRetCode)
      Module.Pay:OnMidasPayFinished(midasRetCode)
    end
  end
end

-- Original source @MidasLogic.lua, lines 218-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.MidasLogic][string:_OnSDKWebBrowserCallback]
MidasLogic.OnSDKWebBrowserCallback = function(param)
  loginfo("MidasLogic._OnSDKWebBrowserCallback param:", param)
  if string.isempty(param) then
    loginfo("MidasLogic._OnSDKWebBrowserCallback no param")
    return
  end
  local json = Json.decode(param)
  if json then
    local type = json.type
    loginfo("MidasLogic._OnSDKWebBrowserCallback type:", type)
    local midasRetCode = json.midasRetCode
    if midasRetCode then
      loginfo("MidasLogic._OnSDKWebBrowserCallback midasRetCode:", midasRetCode)
      Module.Pay:OnMidasPayFinished(midasRetCode)
    end
  end
end

return MidasLogic
