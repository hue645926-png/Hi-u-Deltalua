-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic
-- Debug sources: @CentauriGarenaLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CentauriGarenaLogic = {}

-- Original source @CentauriGarenaLogic.lua, lines 31-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:AddListener]
CentauriGarenaLogic.AddListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:AddListener(this._OnLoginSuccess)
  Server.PayServer.Events.evtRechargeDataChanged:AddListener(this._OnServerRechargeDataChanged)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:AddListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:AddListener(this._OnSDKWebBrowserCallback)
end

-- Original source @CentauriGarenaLogic.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:RemoveListener]
CentauriGarenaLogic.RemoveListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:RemoveListener(this._OnLoginSuccess)
  Server.PayServer.Events.evtRechargeDataChanged:RemoveListener(this._OnServerRechargeDataChanged)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:RemoveListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:RemoveListener(this._OnSDKWebBrowserCallback)
end

-- Original source @CentauriGarenaLogic.lua, lines 47-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_Init].<upvalue:find_region>
CentauriGarenaLogic.Init = function(data, region)
  for _, value in pairs(data) do
    if string.find(value.RegionCode, region) ~= nil then
      return value
    end
  end
  return nil
end

-- Original source @CentauriGarenaLogic.lua, lines 55-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_OnLoginSuccess]
CentauriGarenaLogic.OnLoginSuccess = function()
  if not IsBuildRegionGA() then
    return
  end
  CentauriGarenaLogic._Init()
end

-- Original source @CentauriGarenaLogic.lua, lines 61-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_Init]
CentauriGarenaLogic.Init__L61_126 = function()
  if CentauriGarenaLogic.UseMShop() then
    _region = Server.PayServer:GetRegistrationRegion()
    _access_token = Server.SDKInfoServer:GetAccessToken()
    local dt = Facade.TableManager:GetTable("GarenaPayUrl")
    if dt then
      logerror("CentauriGarenaLogic start init region " .. _region)
      local payUrlConfig = find_region(dt, _region)
      if not payUrlConfig then
        logerror("CentauriGarenaLogic not find region, try SG")
        payUrlConfig = find_region(dt, "SG")
      end
      if not payUrlConfig then
        logerror("CentauriGarenaLogic:_OnLoginSuccess payUrlConfig is nil")
        return
      end
      if VersionUtil.IsShipping() then
        _pc_url = payUrlConfig.ProductionURL
      else
        _pc_url = payUrlConfig.SandboxURL
      end
    else
      return
    end
    local source = Server.SDKInfoServer:IsAndroidSelfPublishChannel() and "emb" or "epc"
    _pc_url = _pc_url .. (_pc_url:sub(-1) ~= "?" and "&" or "") .. "source=" .. source .. "&app_id=" .. _appid .. "&access_token=" .. _access_token
    if not string.find(_pc_url, "region=") then
      _pc_url = _pc_url .. "&region=" .. _region
    end
    return
  end
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  local zoneId = Server.SDKInfoServer:GetZoneId()
  local offerId = Server.PayServer:GetOfferId()
  if VersionUtil.IsShipping() then
    _env = "release"
    _idc = "singaporegarena"
  end
  local pay_token = Server.PayServer:GetPayToken()
  logerror("CentauriGarenaLogic _OnLoginSuccess offerId:", offerId, " zoneid:", zoneId, " pf:", pay_token.pf)
  _garenaIns.IDC = _idc
  _garenaIns.IDCInfo = _idcInfo
  _garenaIns.Env = _env
  _garenaIns.OpenId = openId
  _garenaIns.PF = pay_token.pf
  _garenaIns.ZoneId = zoneId .. "_0"
  _garenaIns.OfferId = offerId
  _garenaIns.CurContry = "TW"
  _garenaIns.CurCurrency = "TWD"
  _garenaIns.payChannel = "os_garena"
  local extras = "serverId=" .. zoneId .. "&roleId=0&local=zh_TW&garena_channelid=0"
  if PLATFORM_IOS then
    extras = extras .. "&prefix=garena.df.dc."
  end
  _garenaIns.ChannelExtras = extras
  logerror("CentauriGarenaLogic _Init params:", "IDC:", _idc, "IDCInfo:", _idcInfo, "Env:", _env)
  logerror("CentauriGarenaLogic _Init params:", "OpenId:", openId, "PF:", pay_token.pf, "ZoneId:", zoneId .. "_0")
  logerror("CentauriGarenaLogic _Init params:", "OfferId:", offerId, "CurContry:", "TW", "CurCurrency:", "TWD", "payChannel:", "os_garena")
  logerror("CentauriGarenaLogic _Init params:", "ChannelExtras:", extras)
  _garenaIns:Init()
end

-- Original source @CentauriGarenaLogic.lua, lines 128-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:GetProductInfo]
CentauriGarenaLogic.GetProductInfo = function(productIdList)
  if CentauriGarenaLogic.UseMShop() then
    return
  end
  logerror("CentauriGarenaLogic GetProductInfo")
  _garenaIns:GetProductInfo()
  CentauriGarenaLogic._AddGetProductInfoLoading()
end

-- Original source @CentauriGarenaLogic.lua, lines 137-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:OnGetProductInfoFinished]
CentauriGarenaLogic.OnGetProductInfoFinished = function(_, respInfo)
  CentauriGarenaLogic._RemoveGetProductInfoLoading()
  if string.isempty(respInfo) then
    logerror("CentauriGarenaLogic.OnGetProductInfoFinished respInfo is nil")
    return
  end
  local resp = Json.decode(respInfo)
  if resp == nil then
    logerror("CentauriGarenaLogic.OnGetProductInfoFinished respInfo not json :", respInfo)
    return
  end
  if resp.ret ~= "0" and resp.ret ~= 0 then
    logerror("CentauriGarenaLogic.OnGetProductInfoFinished resultCode:", resp.ret)
    return
  end
  Server.PayServer:RefreshProductInfo(resp.productInfo)
end

-- Original source @CentauriGarenaLogic.lua, lines 156-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_AddPayLock]
CentauriGarenaLogic.AddPayLock = function()
  logerror("CentauriGarenaLogic._AddPayLock _bPay = true")
  _bPay = true
  _payTimerHandle = Timer.DelayCall(_payTimeout, function()
    logerror("CentauriGarenaLogic._AddPayLock Timeout _bPay = false")
    _bPay = false
  end)
end

-- Original source @CentauriGarenaLogic.lua, lines 165-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_AddGetProductInfoLoading]
CentauriGarenaLogic.AddGetProductInfoLoading = function()
  if IsMobile() and IsBuildRegionGA() then
    logerror("Pay CentauriGarenaLogic:AddGetProductInfoLoading")
    if CentauriGarenaLogic._getProductInfoLoading then
      logerror("Pay CentauriGarenaLogic:AddGetProductInfoLoading is loading now")
      return
    end
    if CentauriGarenaLogic._getProductInfoLoadingTimer then
      Timer.CancelDelay(CentauriGarenaLogic._getProductInfoLoadingTimer)
      CentauriGarenaLogic._getProductInfoLoadingTimer = nil
    end
    CentauriGarenaLogic._getProductInfoLoadingTimer = Timer.DelayCall(15, function()
      logerror("Pay CentauriGarenaLogic:AddGetProductInfoLoading RemoveGetProductInfoLoading by Timer")
      LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
    end, CentauriGarenaLogic)
    CentauriGarenaLogic._getProductInfoLoading = true
  end
end

-- Original source @CentauriGarenaLogic.lua, lines 188-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_RemoveGetProductInfoLoading]
CentauriGarenaLogic.RemoveGetProductInfoLoading = function()
  if IsMobile() and IsBuildRegionGA() then
    logerror("Pay CentauriGarenaLogic:RemoveGetProductInfoLoading")
    if CentauriGarenaLogic._getProductInfoLoading then
      if CentauriGarenaLogic._getProductInfoLoadingTimer then
        Timer.CancelDelay(CentauriGarenaLogic._getProductInfoLoadingTimer)
        CentauriGarenaLogic._getProductInfoLoadingTimer = nil
      end
      LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
      CentauriGarenaLogic._getProductInfoLoading = false
    end
  end
end

-- Original source @CentauriGarenaLogic.lua, lines 202-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:IsGetProductInfoLoading]
CentauriGarenaLogic.IsGetProductInfoLoading = function()
  if IsMobile() and IsBuildRegionGA() then
    return CentauriGarenaLogic._getProductInfoLoading
  end
  return false
end

-- Original source @CentauriGarenaLogic.lua, lines 210-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_RemovePayLock]
CentauriGarenaLogic.RemovePayLock = function()
  logerror("CentauriGarenaLogic._RemovePayLock _bPay = false")
  _bPay = false
  if _payTimerHandle then
    logerror("CentauriGarenaLogic._RemovePayLock CancelDelay")
    Timer.CancelDelay(_payTimerHandle)
    _payTimerHandle = nil
  end
end

-- Original source @CentauriGarenaLogic.lua, lines 220-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:OnPayFinished]
CentauriGarenaLogic.OnPayFinished = function(resultCode, resultMsg)
  if PLATFORM_IOS or PLATFORM_ANDROID then
    CentauriGarenaLogic._RemovePayLock()
    if resultCode == 0 and not CentauriGarenaLogic.UseMShop() then
      local productId = CentauriGarenaLogic.GetCachedProductId()
      local num = 0
      if productId and productId ~= 0 then
        local item = Server.PayServer:GetRechargeItem(productId)
        if item == nil then
          item = Server.PayServer:GetProductItem(productId)
        end
        if item then
          num = item.original_price
          local multiplier = 100
          if item.decimal_point then
            multiplier = 10 ^ item.decimal_point
          end
          num = num / multiplier
          logerror("PayModule:OnGarenaPayFinished ProductId OriginalPrice DecimalPoint", productId, item.original_price, item.decimal_point)
        else
          logerror("PayModule:OnGarenaPayFinished Cached ProductId is Invalid", productId)
          return
        end
      end
      Module.GCloudSDK:OnPaySucceedReport(Server.PayServer:GetCurrencyCode(), num)
    end
  end
end

-- Original source @CentauriGarenaLogic.lua, lines 252-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:Pay]
CentauriGarenaLogic.Pay = function(productId)
  if CentauriGarenaLogic.UseMShop() then
    logerror("[CentauriGarenaLogic] Pay mshop url:", _pc_url)
    local webContentTitle = Module.Pay.Config.Loc.WebViewTitle
    if PLATFORM_WINDOWS and IsBuildRegionGA() then
      local scale = 0.8
      Module.GCloudSDK:OpenSDKWebBrowserUrl({
        url = _pc_url .. "&app_point_amount=" .. productId,
        title = webContentTitle,
        width_scale = scale,
        height_scale = scale
      })
    else
      Module.GCloudSDK:OpenUrl(_pc_url .. "&app_point_amount=" .. productId, 1, false, true, "{\"webview_window_scale\":1}", false, {useSDKWebBrowser = true})
    end
    return
  end
  if PLATFORM_IOS or PLATFORM_ANDROID then
    if _bPay then
      logerror("CentauriGarenaLogic.Pay _bPay")
      Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.NotPayFinish)
      return
    end
    CentauriGarenaLogic._RemovePayLock()
    CentauriGarenaLogic._AddPayLock()
  end
  logerror("[CentauriGarenaLogic] Pay productId :", productId)
  _garenaIns.productId = productId
  _ProductId = productId
  _garenaIns:Pay()
end

-- Original source @CentauriGarenaLogic.lua, lines 281-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:PayGoods]
CentauriGarenaLogic.PayGoods = function(productId)
  if CentauriGarenaLogic.UseMShop() then
    logerror("[CentauriGarenaLogic] Pay mshop url:", _pc_url)
    local scale = 0.8
    local viewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
    local webContentWidth = viewportSize.X * scale
    local webContentHeight = viewportSize.Y * scale
    local webContentTitle = Module.Pay.Config.Loc.WebViewTitle
    if PLATFORM_WINDOWS and IsBuildRegionGA() then
      Module.GCloudSDK:OpenSDKWebBrowserUrl({
        url = _pc_url .. "&app_item_id=" .. productId,
        title = webContentTitle,
        width_scale = scale,
        height_scale = scale
      })
    else
      Module.GCloudSDK:OpenUrl(_pc_url .. "&app_item_id=" .. productId, 1, false, true, "{\"webview_window_scale\":1}", false, {useSDKWebBrowser = true})
    end
    Module.GCloudSDK:OnPayMidasbuyReport()
    return
  end
  logerror("[CentauriGarenaLogic] PayGoods productId :", productId)
  _garenaIns.productId = productId
  _ProductId = productId
  _garenaIns:PayGoods()
end

-- Original source @CentauriGarenaLogic.lua, lines 306-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_OnServerRechargeDataChanged]
CentauriGarenaLogic.OnServerRechargeDataChanged = function()
  local rechargeItemList = Server.PayServer:GetRechargeItemList()
  logerror("[CentauriGarenaLogic] _OnServerRechargeDataChanged")
  if rechargeItemList == nil then
    logerror("CentauriLogic._OnServerRechargeDataChanged rechargeItemList is nil")
    return
  end
  local productIdList = {}
  for _, rechargeItem in pairs(rechargeItemList) do
    table.insert(productIdList, rechargeItem.product_id)
  end
  CentauriGarenaLogic.GetProductInfo(productIdList)
end

-- Original source @CentauriGarenaLogic.lua, lines 320-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_OnGCloudSDKWebBrowserCallback]
CentauriGarenaLogic.OnGCloudSDKWebBrowserCallback = function(type, jsonData)
  loginfo("CentauriGarenaLogic._OnThirdSDKWebBrowserCallback type:", type, " jsonData:", jsonData)
  if jsonData and jsonData ~= "" then
    local JsonData = Json.decode(jsonData)
    if JsonData.goToRecharge then
      Module.Store:ShowStoreRechargeMainPanle()
    end
  end
end

-- Original source @CentauriGarenaLogic.lua, lines 330-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:_OnSDKWebBrowserCallback]
CentauriGarenaLogic.OnSDKWebBrowserCallback = function(param)
  loginfo("CentauriGarenaLogic._OnSDKWebBrowserCallback param:", param)
  if param == "goToRecharge" then
    loginfo("CentauriGarenaLogic._OnSDKWebBrowserCallback goToRecharge")
    Module.Store:ShowStoreRechargeMainPanle()
  end
end

-- Original source @CentauriGarenaLogic.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:UseMShop]
CentauriGarenaLogic.UseMShop = function()
  return IsHD() or Server.SDKInfoServer:IsAndroidSelfPublishChannel()
end

-- Original source @CentauriGarenaLogic.lua, lines 343-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.CentauriGarenaLogic][string:GetCachedProductId]
CentauriGarenaLogic.GetCachedProductId = function()
  return _ProductId
end

return CentauriGarenaLogic
