-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PayModule.Logic.CentauriLogic
-- Debug sources: @CentauriLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CentauriLogic = {}

-- Original source @CentauriLogic.lua, lines 28-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:AddListener]
CentauriLogic.AddListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:AddListener(this._OnLoginSuccess)
  Server.PayServer.Events.evtRechargeDataChanged:AddListener(this._OnServerRechargeDataChanged)
  Server.PayServer.Events.evtOnPayServerError:AddListener(this._OnPayServerError)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:AddListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:AddListener(this._OnSDKWebBrowserCallback)
  Server.CurrencyServer.Events.evtCurrencyRefreshDiamondNum:AddListener(this._OnCurrencyRefreshDiamondNum)
  if IsConsole() then
    Server.PayServer.Events.evtOnFirstEnterModeHall:AddListener(this.ReapplyReceipt)
  end
end

-- Original source @CentauriLogic.lua, lines 42-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:RemoveListener]
CentauriLogic.RemoveListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:RemoveListener(this._OnLoginSuccess)
  Server.PayServer.Events.evtRechargeDataChanged:RemoveListener(this._OnServerRechargeDataChanged)
  Server.PayServer.Events.evtOnPayServerError:RemoveListener(this._OnPayServerError)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:RemoveListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:RemoveListener(this._OnSDKWebBrowserCallback)
  Server.CurrencyServer.Events.evtCurrencyRefreshDiamondNum:RemoveListener(this._OnCurrencyRefreshDiamondNum)
  if IsConsole() then
    Server.PayServer.Events.evtOnFirstEnterModeHall:RemoveListener(this.ReapplyReceipt)
  end
end

-- Original source @CentauriLogic.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_OnLoginSuccess]
CentauriLogic.OnLoginSuccess = function()
  CentauriLogic._Init()
end

-- Original source @CentauriLogic.lua, lines 60-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_Init]
CentauriLogic.Init = function()
  if not _centauriIns then
    logerror("CentauriLogic._Init _centauriIns is nil")
    return
  end
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  if IsXboxSeries() and openId == CentauriLogic._CurInitOpenId then
    logerror("CentauriLogic._Init openId is the same as the current openId，skip init")
    return
  end
  local offerId = Server.PayServer:GetOfferId()
  local idcInfo = "{\"release\":{\"k_domain\":\"ms.singaporepaya.com\",\"k_domain_hb\":\"reportms.singaporepaya.com\",\"k_ip_list\":[\"119.28.109.70\"]},\"sandbox\":{\"k_domain\":\"sandbox.centauriglobal.com\",\"k_domain_hb\":\"sandbox.centauriglobal.com\",\"k_ip_list\":[\"101.32.133.41\"]},\"dev\":{\"k_domain\":\"presandbox.centauriglobal.com\",\"k_domain_hb\":\"presandbox.centauriglobal.com\",\"k_ip_list\":[]}}"
  if IsBuildRegionCN() then
    idcInfo = "{\"release\":{\"k_domain\":\"prod-sdk.sgmidas.df.qq.com\",\"k_domain_hb\":\"prod-log.sgmidas.df.qq.com\",\"k_ip_list\":[\"43.163.60.5\"]},\"sandbox\":{\"k_domain\":\"sandbox.centauriglobal.com\",\"k_domain_hb\":\"sandbox.centauriglobal.com\",\"k_ip_list\":[\"101.32.133.41\"]},\"dev\":{\"k_domain\":\"presandbox.centauriglobal.com\",\"k_domain_hb\":\"presandbox.centauriglobal.com\",\"k_ip_list\":[]}}"
  end
  if IsPS5Family() and UGameVersionUtils.IsInReview() then
    idcInfo = "{\"release\":{\"k_domain\":\"ms-sony-submission-env.singaporepaya.com\",\"k_domain_hb\":\"ms-sony-submission-env.singaporepaya.com\",\"k_ip_list\":[]},\"sandbox\":{\"k_domain\":\"sandbox.centauriglobal.com\",\"k_domain_hb\":\"sandbox.centauriglobal.com\",\"k_ip_list\":[\"101.32.133.41\"]},\"dev\":{\"k_domain\":\"presandbox.centauriglobal.com\",\"k_domain_hb\":\"presandbox.centauriglobal.com\",\"k_ip_list\":[]}}"
  end
  local paymentMethod = Module.Pay.Config.CentauriPaymentMethod.UNKNOW
  if PLATFORM_ANDROID then
    if IsChannelStoreAPK() then
      local payMethodMap = {
        [10002] = Module.Pay.Config.CentauriPaymentMethod.SX,
        [10003] = Module.Pay.Config.CentauriPaymentMethod.HW,
        [10004] = Module.Pay.Config.CentauriPaymentMethod.XM,
        [10005] = Module.Pay.Config.CentauriPaymentMethod.OP,
        [10006] = Module.Pay.Config.CentauriPaymentMethod.VO
      }
      local StoreChannel = Server.SDKInfoServer:GetStoreChannel()
      if StoreChannel ~= nil and payMethodMap[StoreChannel] ~= nil then
        paymentMethod = payMethodMap[StoreChannel]
      end
    else
      paymentMethod = Module.Pay.Config.CentauriPaymentMethod.GOOGLE_PLAY
    end
  elseif PLATFORM_IOS then
    paymentMethod = Module.Pay.Config.CentauriPaymentMethod.APPLE_STORE
  elseif PLATFORM_WINDOWS then
    if VersionUtil.IsGameChannelOfficial() then
      paymentMethod = Module.Pay.Config.CentauriPaymentMethod.MP
    elseif VersionUtil.IsGameChannelWeGame() then
      paymentMethod = Module.Pay.Config.CentauriPaymentMethod.MP
    elseif VersionUtil.IsGameChannelSteam() then
      paymentMethod = Module.Pay.Config.CentauriPaymentMethod.STEAM
    elseif VersionUtil.IsGameChannelEpic() then
      paymentMethod = Module.Pay.Config.CentauriPaymentMethod.MP
    else
      paymentMethod = Module.Pay.Config.CentauriPaymentMethod.MP
    end
  elseif IsXboxSeries() then
    paymentMethod = Module.Pay.Config.CentauriPaymentMethod.MICROSOFT_STORE
  elseif IsPS5Family() then
    paymentMethod = Module.Pay.Config.CentauriPaymentMethod.PLAY_STATION
  end
  _centauriIns.EnableLog = _enbleLog
  _centauriIns.EnableSaveLog = _enbleSaveLog
  _centauriIns.IDCInfo = idcInfo
  _centauriIns.bSandbox = not VersionUtil.IsShipping()
  _centauriIns.OpenId = openId
  if IsHD() then
    if IsConsole() then
      _centauriIns.ServerId = tostring(Server.SDKInfoServer:GetAreaId())
    else
      _centauriIns.ServerId = Server.SDKInfoServer:GetZoneId() or "1"
    end
  else
    _centauriIns.ServerId = Server.SDKInfoServer:GetZoneId() or "1"
  end
  _centauriIns.OfferId = offerId
  _centauriIns.RegionCode = Server.PayServer:GetRegistrationRegion()
  _centauriIns.CurrencyCode = Server.PayServer:GetRegistrationCurrencyCode()
  _centauriIns.PaymentMethod = paymentMethod
  _businessId = _centauriIns.BusinessId
  if PLATFORM_WINDOWS and VersionUtil.IsGameChannelSteam() then
    local DlcList = Module.DFOnlineService:GetSubscribedDlcList()
    local SteamID = Module.DFOnlineService:GetSteamID()
    logerror("CentauriLogic._Init Steam Verify DLC, SteamID ", SteamID)
    for i = 1, #DlcList do
      logerror("CentauriLogic._Init Steam DLC ID ", DlcList[i])
    end
    Server.PayServer:ReqVerifySteamDlcOwnership(SteamID, DlcList)
  end
  loginfo("CentauriLogic._Init _businessId:", _businessId)
  logerror("CentauriLogic._Init RegionCode:", Server.PayServer:GetRegistrationRegion(), " Currency:", Server.PayServer:GetRegistrationCurrencyCode())
  _centauriIns:Init()
  CentauriLogic._CurInitOpenId = openId
end

-- Original source @CentauriLogic.lua, lines 189-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:Pay]
CentauriLogic.Pay = function(pay_info)
  loginfo("CentauriLogic.Pay ", debug.traceback())
  if not _centauriIns then
    logerror("CentauriLogic.Pay _centauriIns is nil")
    return
  end
  if _bIsGettingProductInfo == true then
    logerror("CentauriLogic.Pay _bIsGettingProductInfo is true, deny paying request")
    return
  end
  _centauriIns.Url = ""
  _centauriIns.PayChannel = ""
  if PLATFORM_ANDROID and Server.SDKInfoServer:IsAndroidSelfPublishChannel() then
    local url = "https://www.midasbuy.com/midasbuy/"
    if not VersionUtil.IsShipping() then
      url = "https://sandbox.midasbuy.com/midasbuy/"
    end
    local registrationRegion = Server.PayServer:GetRegistrationRegion()
    local regionURL = Server.PayServer:GetMidasbuyURL(registrationRegion)
    regionURL = string.lower(regionURL)
    if regionURL == "" then
      url = url .. "?appid=1460000764"
    else
      url = url .. regionURL .. "/buy/?appid=1460000764"
    end
    
    local function urlEncode(url)
      if url == nil then
        return ""
      end
      url = string.gsub(url, "([^%w%-%.%_%~])", function(c)
        return string.format("%%%02X", string.byte(c))
      end)
      return url
    end
    
    local openId = Server.AccountServer:GetPlayerIdStr()
    local playerId = Module.RoleInfo:GOpenIdEncryption(openId)
    local zoneId = tostring(Server.SDKInfoServer:GetZoneId())
    local playerName = Server.SDKInfoServer:GetUserName()
    local storeChannel = tostring(Server.SDKInfoServer:GetStoreChannel())
    url = url .. "&openid=" .. openId
    url = url .. "&charac_id=" .. playerId
    url = url .. "&zoneid=" .. zoneId
    url = url .. "&charac_name=" .. playerName
    url = url .. "&from=__mds_buy_dfm.pack." .. storeChannel
    if VersionUtil.IsShipping() and not VersionUtil.IsRelease() then
      url = "https://www.midasbuy.com/static_page/newversion.html?redirect=" .. urlEncode(url)
    end
    logerror("[CentauriLogic] Pay MidasBuy url:", url)
    local webContentTitle = Module.Pay.Config.Loc.WebViewTitle
    Module.GCloudSDK:OpenUrl(url, 1, false, true, "{\"webview_window_scale\":1}", false, {useSDKWebBrowser = true})
    Module.GCloudSDK:OnPayMidasbuyReport()
    return
  end
  if PLATFORM_WINDOWS and _bPay then
    logerror("CentauriLogic.Pay _bPay")
    Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.NotPayFinish)
    return
  end
  logerror("CentauriLogic.Pay pay_info:", pay_info)
  _centauriIns.PayInfo = pay_info
  if PLATFORM_ANDROID or PLATFORM_IOS then
    local pay_info_decode = Json.decode(pay_info)
    
    local function tryGet(t, ...)
      local current = t
      for i = 1, select("#", ...) do
        local key = select(i, ...)
        if current[key] ~= nil then
          current = current[key]
        else
          return nil
        end
      end
      return current
    end
    
    if pay_info_decode == nil then
      logerror("CentauriLogic.Pay pay_info_decode is nil")
    else
      local price = 0
      local currency = tryGet(pay_info_decode, "data", "transaction", "currency")
      local productID = tryGet(pay_info_decode, "data", "purchase_list", 1, "product_id")
      local original_price_multiplier = 100
      if currency and productID then
        local productItemData = Server.PayServer:GetRechargeItem(productID) or Server.PayServer:GetProductItem(productID)
        if productItemData then
          if productItemData.decimal_point then
            original_price_multiplier = 10 ^ productItemData.decimal_point
          end
          price = ""
          if productItemData.original_price then
            price = productItemData.original_price / original_price_multiplier
          end
          logerror("CentauriLogic.Pay currency&price: ", currency, price)
          logerror("CentauriLogic.Pay multiplier: ", original_price_multiplier)
          _Currency = currency
          _Price = tostring(price)
        else
          logerror("CentauriLogic.Pay productID not found ", productID)
        end
      else
        logerror("CentauriLogic.Pay currency or productId not found")
      end
    end
  end
  if PLATFORM_WINDOWS then
    CentauriLogic._RemovePayLock()
    CentauriLogic._AddPayLock()
  end
  _centauriIns:Pay()
end

-- Original source @CentauriLogic.lua, lines 369-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:IsWebShopEnable]
CentauriLogic.IsWebShopEnable = function()
  return false
end

-- Original source @CentauriLogic.lua, lines 381-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:GetStoreCountryCode]
CentauriLogic.GetStoreCountryCode = function()
  if not _centauriIns then
    logerror("CentauriLogic.GetStoreCountryCode _centauriIns is nil")
    return false
  end
  if _storeCountryCodeAlpha3 == nil then
    _storeCountryCodeAlpha3 = _centauriIns:GetStoreCountryCode()
    logerror("CentauriLogic.GetStoreCountryCode _storeCountryCodeAlpha3", _storeCountryCodeAlpha3)
  end
  local dt = Facade.TableManager:GetTable("RegionCode")
  if dt and _storeCountryCodeAlpha3 then
    for _, region in pairs(dt) do
      if region.RegionCodeAlpha3 == _storeCountryCodeAlpha3 then
        _storeCountryCodeAlpha2 = string.lower(region.RegionCode)
        logerror("CentauriLogic.GetStoreCountryCode _storeCountryCodeAlpha2", _storeCountryCodeAlpha2)
        break
      end
    end
  end
  return _storeCountryCodeAlpha2
end

-- Original source @CentauriLogic.lua, lines 403-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:PayWebShop]
CentauriLogic.PayWebShop = function(productId, bRecharge)
  logerror("CentauriLogic.PayWebShop", productId, bRecharge)
  local shopcode = ""
  if PLATFORM_IOS then
    shopcode = "dfminapp"
  elseif PLATFORM_ANDROID then
    shopcode = "dfminapp_google"
  end
  local region = CentauriLogic.GetStoreCountryCode()
  local appid = "1460000764"
  local pageid = ""
  if bRecharge then
    pageid = "buy"
  else
    pageid = "shop"
  end
  local openid = Server.SDKInfoServer:GetOpenIdStr()
  local charac_name = Server.SDKInfoServer:GetUserName()
  charac_name = string.encodeunicode(charac_name)
  charac_name = string.urlencode(charac_name)
  local redirecturl = string.urlencode("schema:tencent102814453://")
  local urlParams = {}
  urlParams.shopcode = shopcode
  urlParams.region = region
  urlParams.appid = appid
  urlParams.pageid = pageid
  urlParams.product_id = productId
  urlParams.openid = openid
  urlParams.zoneid = tostring(Server.SDKInfoServer:GetZoneId())
  urlParams.charac_id = Module.RoleInfo:GOpenIdEncryption(openid)
  urlParams.charac_name = Server.SDKInfoServer:GetUserName()
  urlParams.from = "__mds_buy_dfm.inapp_store"
  urlParams.redirecturl = redirecturl
  local urlParam = ""
  for key, value in pairs(urlParams) do
    urlParam = urlParam .. key .. "=" .. value .. "&"
  end
  urlParam = string.sub(urlParam, 1, #urlParam - 1)
  local url = "https://www.midasbuy.com/midasbuyinapp?" .. urlParam
  if not VersionUtil.IsShipping() then
    url = "https://sandbox.midasbuy.com/midasbuyinapp?" .. urlParam
  end
  url = Module.GCloudSDK:GetEncodeUrl(url)
  logerror("[CentauriLogic] Pay _PayWebShop url:", url)
  _centauriIns.Url = url
  _centauriIns.PayChannel = "os_web"
  _centauriIns:Pay()
  Module.GCloudSDK:OnPayMidasbuyReport()
end

-- Original source @CentauriLogic.lua, lines 468-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_AddPayLock]
CentauriLogic.AddPayLock = function()
  if PLATFORM_WINDOWS then
    loginfo("CentauriLogic._AddPayLock _bPay = true")
    _bPay = true
    _payTimerHandle = Timer.DelayCall(_payTimeout, function()
      loginfo("CentauriLogic._AddPayLock _bPay = false")
      _bPay = false
    end)
  end
end

-- Original source @CentauriLogic.lua, lines 480-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_RemovePayLock]
CentauriLogic.RemovePayLock = function()
  if PLATFORM_WINDOWS then
    loginfo("CentauriLogic._RemovePayLock _bPay = false")
    _bPay = false
    if _payTimerHandle then
      loginfo("CentauriLogic._RemovePayLock CancelDelay")
      Timer.CancelDelay(_payTimerHandle)
      _payTimerHandle = nil
    end
  end
end

-- Original source @CentauriLogic.lua, lines 493-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:OnCtiFinished]
CentauriLogic.OnCtiFinished = function(resultCode, respInfo)
  loginfo("CentauriLogic.OnCtiFinished resultCode:", resultCode, "--respInfo:", respInfo)
  if PLATFORM_WINDOWS then
    if resultCode == 0 and not string.isempty(respInfo) and string.starts_with(respInfo, "http") then
      local webContentTitle = Module.Pay.Config.Loc.WebViewTitle
      local scale = 0.8
      _bCheckWebBrowserPaySuc = true
      Module.GCloudSDK:OpenSDKWebBrowserUrl({
        url = respInfo,
        title = webContentTitle,
        width_scale = scale,
        height_scale = scale
      })
      if PLATFORM_WINDOWS then
        CentauriLogic._RemovePayLock()
      end
    end
  elseif PLATFORM_ANDROID or PLATFORM_IOS then
    loginfo("CentauriLogic.OnCtiFinished Mobile Pay Finished")
    if resultCode == 0 then
      Module.GCloudSDK:OnPaySucceedReport(_Currency, _Price)
      loginfo("CentauriLogic.OnCtiFinished ReportRevenue", _Currency, _Price)
    end
    Module.Pay:OnPayFinished(resultCode, respInfo)
  end
end

-- Original source @CentauriLogic.lua, lines 518-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:OnPayFinished]
CentauriLogic.OnPayFinished = function(resultCode, resultMsg)
  if PLATFORM_WINDOWS then
    CentauriLogic._RemovePayLock()
  end
end

-- Original source @CentauriLogic.lua, lines 525-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:GetProductInfo]
CentauriLogic.GetProductInfo = function(productIdList)
  loginfo("CentauriLogic.GetProductInfo productIdList:", productIdList, debug.traceback())
  if not _centauriIns then
    logerror("CentauriLogic.GetProductInfo _centauriIns is nil")
    return
  end
  if productIdList == nil then
    logerror("CentauriLogic.GetProductInfo productIdList is nil")
    return
  end
  if #productIdList < 1 then
    logerror("CentauriLogic.GetProductInfo productIdList is zero")
    return
  end
  if _bIsReapplyingReceipt then
    logerror("CentauriLogic.GetProductInfo _bReapplyingReceipt, pending request")
    _pendingGetProductInfoList = Server.PayServer:MergeProductIdLists(_pendingGetProductInfoList, productIdList)
    return
  end
  if _bIsGettingProductInfo then
    logerror("CentauriLogic.GetProductInfo _bGetProductInfo, pending request")
    _pendingGetProductInfoList = Server.PayServer:MergeProductIdLists(_pendingGetProductInfoList, productIdList)
    return
  end
  _bIsGettingProductInfo = true
  _centauriIns.SkuLists = productIdList
  _centauriIns:GetProductInfo()
end

-- Original source @CentauriLogic.lua, lines 557-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:OnGetProductInfoFinished]
CentauriLogic.OnGetProductInfoFinished = function(resultCode, respInfo)
  _bIsGettingProductInfo = false
  if resultCode ~= 0 then
    logerror("CentauriLogic.OnGetProductInfoFinished resultCode:", resultCode)
    return
  end
  if string.isempty(respInfo) then
    logerror("CentauriLogic.OnGetProductInfoFinished respInfo is nil")
    return
  end
  if IsPS5Family() then
    if respInfo == "[]" then
      Server.PayServer:UpdatePSShopState(true)
      logerror("CentauriLogic.OnGetProductInfoFinished respInfo is []")
      return
    end
    Server.PayServer:UpdatePSShopState(false)
  end
  logerror("CentauriLogic.OnGetProductInfoFinished respInfo:", respInfo)
  local productInfoList = Json.decode(respInfo)
  Server.PayServer:RefreshProductInfo(productInfoList)
  if _pendingGetProductInfoList ~= nil then
    logerror("CentauriLogic.OnGetProductInfoFinished execute pending GetProductInfo")
    local pendingList = _pendingGetProductInfoList
    _pendingGetProductInfoList = nil
    CentauriLogic.GetProductInfo(pendingList)
  end
end

-- Original source @CentauriLogic.lua, lines 592-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:OnReapplyReceiptFinished]
CentauriLogic.OnReapplyReceiptFinished = function(resultCode, respInfo)
  logerror("CentauriLogic.OnReapplyReceiptFinished")
  if IsConsole() then
    if resultCode ~= 0 then
      logerror("CentauriLogic.OnReapplyReceiptFinished resultCode:", resultCode)
    else
      Server.CurrencyServer:ReqAllCurrencyData()
    end
  end
  _bIsReapplyingReceipt = false
  if _pendingGetProductInfoList ~= nil then
    logerror("CentauriLogic.OnReapplyReceiptFinished execute pending GetProductInfo")
    local pendingList = _pendingGetProductInfoList
    _pendingGetProductInfoList = nil
    CentauriLogic.GetProductInfo(pendingList)
  end
end

-- Original source @CentauriLogic.lua, lines 615-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:ReapplyReceipt]
CentauriLogic.ReapplyReceipt = function()
  loginfo("CentauriLogic.ReapplyReceipt", debug.traceback())
  if not _centauriIns then
    logerror("CentauriLogic.ReapplyReceipt _centauriIns is nil")
    return
  end
  if _bIsGettingProductInfo then
    logerror("CentauriLogic.ReapplyReceipt _bGetProductInfo")
    return
  end
  logerror("CentauriLogic.ReapplyReceipt")
  _bIsReapplyingReceipt = true
  _centauriIns:ReapplyReceipt()
end

-- Original source @CentauriLogic.lua, lines 631-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_OnServerRechargeDataChanged]
CentauriLogic.OnServerRechargeDataChanged = function()
  local rechargeItemList = Server.PayServer:GetRechargeItemList()
  if rechargeItemList == nil then
    logerror("CentauriLogic._OnServerRechargeDataChanged rechargeItemList is nil")
    return
  end
  local productIdList = {}
  for _, rechargeItem in pairs(rechargeItemList) do
    table.insert(productIdList, rechargeItem.product_id)
  end
  CentauriLogic.GetProductInfo(productIdList)
end

-- Original source @CentauriLogic.lua, lines 645-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:GetBusinessId]
CentauriLogic.GetBusinessId = function()
  return _businessId
end

-- Original source @CentauriLogic.lua, lines 650-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_OnPayServerError]
CentauriLogic.OnPayServerError = function(errorCode)
  if errorCode == Err.PayRiskCtlCheckFailed then
    if Server.SDKInfoServer:IsRegionJapan() then
      Facade.UIManager:AsyncShowUI(UIName2ID.PayComplianceConfirmWindow, nil, nil, Module.Pay.Config.Loc.PayJapanComplianceLimitTitle, Module.Pay.Config.Loc.PayJapanComplianceLimitTip)
    elseif Server.SDKInfoServer:IsRegionKorea() then
      Facade.UIManager:AsyncShowUI(UIName2ID.PayComplianceConfirmWindow, nil, nil, Module.Pay.Config.Loc.PayKoreaComplianceLimitTitle, Module.Pay.Config.Loc.PayKoreaComplianceLimitTip)
    end
  elseif errorCode == Err.PayRiskCtlCheckAgain then
    if Server.SDKInfoServer:IsRegionJapan() then
      Facade.UIManager:AsyncShowUI(UIName2ID.PayJapanComplianceWindow)
    elseif Server.SDKInfoServer:IsRegionKorea() then
      local age = 0
      if 0 < Server.SDKInfoServer:GetPlayerAdultState() then
        age = 25
      else
        age = 13
      end
      Server.PayServer:ReqAccountUpdateRiskctlInfo(age)
    end
  end
end

-- Original source @CentauriLogic.lua, lines 678-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_OnGCloudSDKWebBrowserCallback]
CentauriLogic.OnGCloudSDKWebBrowserCallback = function(type, jsonData)
  loginfo("CentauriLogic._OnThirdSDKWebBrowserCallback type:", type, " jsonData:", jsonData)
  CentauriLogic._CheckWebBrowserPaySuc()
  if jsonData and jsonData ~= "" then
    local JsonData = Json.decode(jsonData)
    if JsonData.goToRecharge then
      Module.Store:ShowStoreRechargeMainPanle()
    end
  end
end

-- Original source @CentauriLogic.lua, lines 689-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_OnSDKWebBrowserCallback]
CentauriLogic.OnSDKWebBrowserCallback = function(param)
  loginfo("CentauriLogic._OnSDKWebBrowserCallback param:", param)
  CentauriLogic._CheckWebBrowserPaySuc()
  if param == "goToRecharge" then
    loginfo("CentauriLogic._OnSDKWebBrowserCallback goToRecharge")
    Module.Store:ShowStoreRechargeMainPanle()
  end
end

-- Original source @CentauriLogic.lua, lines 698-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_CheckWebBrowserPaySuc]
CentauriLogic.CheckWebBrowserPaySuc = function()
  _bCheckWebBrowserPaySuc = true
  Server.CurrencyServer:ReqAllCurrencyData()
end

-- Original source @CentauriLogic.lua, lines 703-713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriLogic][string:_OnCurrencyRefreshDiamondNum]
CentauriLogic.OnCurrencyRefreshDiamondNum = function(oldDiamondNum, newDiamondNum)
  oldDiamondNum = oldDiamondNum or 0
  newDiamondNum = newDiamondNum or 0
  loginfo("CentauriLogic._OnCurrencyRefreshDiamondNum ", oldDiamondNum, newDiamondNum, _bCheckWebBrowserPaySuc)
  if _bCheckWebBrowserPaySuc then
    _bCheckWebBrowserPaySuc = false
    if oldDiamondNum < newDiamondNum then
      Module.Pay:OnPayFinished(0)
    end
  end
end

return CentauriLogic
