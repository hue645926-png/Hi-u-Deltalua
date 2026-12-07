-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.PayServer
-- Debug sources: @PayServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PayServer = {}

-- Original source @PayServer.lua, lines 14-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:Ctor]
PayServer.Ctor = function(self)
  self.Events = {
    evtRechargeDataChanged = LuaEvent:NewIns("PayServer.evtRechargeDataChanged"),
    evtOnPayServerError = LuaEvent:NewIns("PayServer.evtOnPayServerError"),
    evtProductInfoChanged = LuaEvent:NewIns("PayServer.evtProductInfoChanged"),
    evtPayQueryMidasRiskInfoLimitRes = LuaEvent:NewIns("PayServer.evtPayQueryMidasRiskInfoLimitRes"),
    evtPayCreatorCodeInfoRes = LuaEvent:NewIns("PayServer.evtPayCreatorCodeInfoRes"),
    evtPaySetCreatorCodeRes = LuaEvent:NewIns("PayServer.evtPaySetCreatorCodeRes")
  }
  if IsConsole() then
    self.Events.evtOnGetProductInfo = LuaEvent:NewIns("PayServer.evtOnGetProductInfo")
    self.Events.evtOnFirstEnterModeHall = LuaEvent:NewIns("PayServer.evtOnFirstEnterModeHall")
  end
  self._offer_id = ""
  self._region_code = nil
  self._currency_code = nil
  self._isServerEnable = false
  self._rechargeItemList = {}
  self._productItemList = {}
  self._registration_region = ""
  self._registration_numericCode = nil
  self._is_creator_code_open = false
  if IsConsole() then
    self._shouldReapplyReceipt = true
  end
  if IsPS5Family() then
    self._bIsPSShopEmpty = false
  end
  self._bGetProductInfo = false
  self._pendingGetProductInfoList = nil
end

-- Original source @PayServer.lua, lines 71-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:MergeProductIdLists]
PayServer.MergeProductIdLists = function(self, list1, list2)
  if list1 == nil and list2 == nil then
    return {}
  elseif list1 == nil then
    return list2
  elseif list2 == nil then
    return list1
  end
  local merged = {}
  local seen = {}
  for _, id in ipairs(list1) do
    if not seen[id] then
      table.insert(merged, id)
      seen[id] = true
    end
  end
  for _, id in ipairs(list2) do
    if not seen[id] then
      table.insert(merged, id)
      seen[id] = true
    end
  end
  return merged
end

-- Original source @PayServer.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:OnDestroyServer]
PayServer.OnDestroyServer = function(self)
end

-- Original source @PayServer.lua, lines 114-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:OnGameFlowChangeEnter]
PayServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if IsConsole() and gameFlowType == EGameFlowStageType.ModeHall and self._shouldReapplyReceipt then
    self._shouldReapplyReceipt = false
    self.Events.evtOnFirstEnterModeHall:Invoke()
    self:FetchServerData()
  end
end

-- Original source @PayServer.lua, lines 123-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:UpdatePSShopState]
PayServer.UpdatePSShopState = function(self, bIsEmpty)
  if not IsPS5Family() then
    return
  end
  self._bIsPSShopEmpty = bIsEmpty
end

-- Original source @PayServer.lua, lines 130-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:IsPS5ShopEmpty]
PayServer.IsPS5ShopEmpty = function(self)
  if not IsPS5Family() then
    return
  end
  return self._bIsPSShopEmpty
end

-- Original source @PayServer.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:OnLoadingGame2Frontend]
PayServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @PayServer.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:FetchServerData]
PayServer.FetchServerData = function(self)
  self:ReqRecharegeItemList()
end

-- Original source @PayServer.lua, lines 151-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:IsEnable]
PayServer.IsEnable = function(self)
  if not self._isServerEnable then
    return false
  end
  return true
end

-- Original source @PayServer.lua, lines 160-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:IsCentauriEnable]
PayServer.IsCentauriEnable = function(self)
  if self:IsGoogleEnable() then
    return false
  elseif IsBuildRegionGlobal() then
    return true
  elseif VersionUtil.IsGameChannelSteam() then
    return true
  end
  return false
end

-- Original source @PayServer.lua, lines 177-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:IsGarenaEnable]
PayServer.IsGarenaEnable = function(self)
  if IsBuildRegionGA() then
    return true
  end
  return false
end

-- Original source @PayServer.lua, lines 184-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqVerifySteamDlcOwnership]
PayServer.ReqVerifySteamDlcOwnership = function(self, steamId, appIdList)
  local req = pb.CSShopVerifyDLCOwnershipNtf:New()
  req.steam_id = steamId
  req.dlc_app_id_list = appIdList
  req:Request()
end

-- Original source @PayServer.lua, lines 191-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqBuyGoods]
PayServer.ReqBuyGoods = function(self, goodsInfo, callback)
  local need_riskctl_check = Server.SDKInfoServer:GetGlobalRiskCtrlCheck()
  local req = pb.CSBuyGoodsReq:New()
  req.product_id = goodsInfo.product_id
  req.quantity = goodsInfo.num
  req.discount = goodsInfo.discount
  req.delta = goodsInfo.delta
  req.provide_midas_appid = goodsInfo.business_id
  req.pay_channel = self:GetPayChannel()
  req.need_riskctl_check = need_riskctl_check
  req:Request(callback)
end

-- Original source @PayServer.lua, lines 206-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqAccountUpdatePayToken]
PayServer.ReqAccountUpdatePayToken = function(self)
  local function callback(res)
    loginfo("PayServer ReqAccountUpdatePayToken res result:", res.result)
  end

  if self._region_code == nil or self._region_code == "" then
    local overrideCurrency
    self._region_code, overrideCurrency = Server.SDKInfoServer:GetRegionCodeByCurrencyCode(self._currency_code)
    if overrideCurrency then
      logerror("PayServer ReqAccountUpdatePayToken Region not found, fallback to US/USD")
      self._currency_code = overrideCurrency
    end
  end
  local req = pb.CSAccountUpdatePayTokenReq:New()
  req.token = self:GetPayToken()
  logerror("PayServer ReqAccountUpdatePayToken ", req.token.region, " ", req.token.currency_type)
  logerror("PayServer ReqAccountUpdatePayToken self _region_code", self._region_code)
  logerror("PayServer ReqAccountUpdatePayToken self _currency_code", self._currency_code)
  req:Request(callback)
end

-- Original source @PayServer.lua, lines 229-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetPayToken]
PayServer.GetPayToken = function(self)
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  local openKey = ""
  local sessionId = ""
  local sessionType = ""
  local pf = Server.SDKInfoServer:GetPF()
  local pfkey = Server.SDKInfoServer:GetPFKey()
  local payChannel = self:GetPayChannel()
  local subChannel = "1"
  local regionCode = self._region_code or self:GetRegistrationRegion()
  local currencyCode = self._currency_code or self:GetRegistrationCurrencyCode()
  if IsBuildRegionGlobal() and IsHD() and not self:IsGoogleEnable() then
    regionCode = self:GetRegistrationRegion()
    currencyCode = self:GetRegistrationCurrencyCode()
  end
  local cancelUrl, returnUrl
  local channelId = Server.SDKInfoServer:GetChannel()
  if self:IsCentauriEnable() or self:IsGoogleEnable() then
    openKey = "hy_openkey"
    sessionId = "hy_gameid"
    sessionType = "st_dummy"
  elseif self:IsGarenaEnable() then
    openKey = Server.SDKInfoServer:GetToken()
    sessionId = "hy_gameid"
    sessionType = "st_dummy"
  elseif channelId == EChannelType.kChannelWechat then
    openKey = Server.SDKInfoServer:GetToken()
    sessionId = "itopid"
    sessionType = "itop"
  elseif channelId == EChannelType.kChannelQQ then
    openKey = Server.SDKInfoServer:GetPayToken()
    sessionId = "itopid"
    sessionType = "itop"
  else
    openKey = "openKey"
    sessionId = "hy_gameid"
    sessionType = "st_dummy"
  end
  local token = {
    openid = openId,
    openkey = openKey,
    session_id = sessionId,
    session_type = sessionType,
    pf = pf,
    pfkey = pfkey,
    reason = nil,
    pay_channel = payChannel,
    sub_channel = subChannel,
    region = regionCode,
    currency_type = currencyCode,
    cancel_url = cancelUrl,
    return_url = returnUrl
  }
  return token
end

-- Original source @PayServer.lua, lines 294-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetPayChannel]
PayServer.GetPayChannel = function(self)
  local payChannel = ""
  if self:IsGoogleEnable() then
    payChannel = "gwallet"
  elseif self:IsCentauriEnable() then
    if PLATFORM_ANDROID then
      payChannel = "gwallet"
      if IsBuildRegionGlobal() and IsChannelStoreAPK() then
        local payChannelMap = {
          [10002] = "os_samsung",
          [10003] = "os_huawei",
          [10004] = "os_xiaomi",
          [10005] = "os_oppo",
          [10006] = "os_vivo"
        }
        local StoreChannel = Server.SDKInfoServer:GetStoreChannel()
        if StoreChannel ~= nil and payChannelMap[StoreChannel] ~= nil then
          payChannel = payChannelMap[StoreChannel]
        end
      end
    elseif PLATFORM_IOS then
      payChannel = "iap"
    elseif PLATFORM_WINDOWS then
      if VersionUtil.IsGameChannelOfficial() then
        payChannel = "os_midaspay"
      elseif VersionUtil.IsGameChannelWeGame() then
        payChannel = "os_midaspay"
      elseif VersionUtil.IsGameChannelSteam() then
        payChannel = "os_steam"
      elseif VersionUtil.IsGameChannelEpic() then
        payChannel = "os_midaspay"
      else
        payChannel = "os_midaspay"
      end
    elseif IsXboxSeries() then
      payChannel = "os_microsoftstore"
    elseif IsPS5Family() then
      payChannel = "os_ps5"
    end
  elseif PLATFORM_IOS then
    payChannel = "iap"
  end
  return payChannel
end

-- Original source @PayServer.lua, lines 345-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqRecharegeItemList]
PayServer.ReqRecharegeItemList = function(self)
  local function fOnCSGetRechargeConfigRes(res)
    if res.result == 0 then
      logerror("PayServer:ReqRecharegeItemList")
      
      logtable(res)
      self._isServerEnable = res.is_open
      local allRechargeItemNum = {}
      for k, v in ipairs(res.recharge_list) do
        allRechargeItemNum[v.product_id] = v.balance
      end
      for k, v in ipairs(res.recharge_list) do
        if self._rechargeItemList[v.product_id] then
          self._rechargeItemList[v.product_id]:RefreshServerInfo(v)
          self._rechargeItemList[v.product_id]:ParsePresent(v.present_rule, allRechargeItemNum)
        else
          self._rechargeItemList[v.product_id] = PayRechargeItemStruct:New(v)
          self._rechargeItemList[v.product_id]:ParsePresent(v.present_rule, allRechargeItemNum)
        end
      end
      self.Events.evtRechargeDataChanged:Invoke()
    else
      logerror("PayServer:ReqRecharegeItemList res.result:" .. tostring(res.result))
    end
  end

  local req = pb.CSGetRechargeConfigReq:New()
  local channel = Server.SDKInfoServer:GetChannel() or EChannelType.kChannelNone
  if channel == EChannelType.kChannelNone then
    req:Request(fOnCSGetRechargeConfigRes, {
      whiteListErrorShow = {
        Err.PayCallMidasFailed
      }
    })
  else
    req:Request(fOnCSGetRechargeConfigRes)
  end
end

-- Original source @PayServer.lua, lines 381-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetRechargeItemList]
PayServer.GetRechargeItemList = function(self)
  local list = table.tolist(self._rechargeItemList)
  table.sort(list, function(a, b)
    return a.gear < b.gear
  end)
  return list
end

-- Original source @PayServer.lua, lines 390-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetRechargeItem]
PayServer.GetRechargeItem = function(self, productId)
  if IsBuildRegionGA() then
    logerror("PayServer:GetRechargeItem Garena Remove Prefix", productId, productId:gsub("^garena.df.dc.", ""))
    productId = productId:gsub("^garena.df.dc.", "")
  end
  if productId and self._rechargeItemList then
    return self._rechargeItemList[productId]
  end
  logerror("PayServer:GetRechargeItem not found ", productId)
  return nil
end

-- Original source @PayServer.lua, lines 404-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetProductItem]
PayServer.GetProductItem = function(self, productId)
  if IsBuildRegionGA() then
    logerror("PayServer:GetProductItem Garena Remove Prefix", productId, productId:gsub("^garena.df.dc.", ""))
    productId = productId:gsub("^garena.df.dc.", "")
  end
  if productId and self._productItemList then
    return self._productItemList[productId]
  end
  logerror("PayServer:GetProductItem not found ", productId)
  return nil
end

-- Original source @PayServer.lua, lines 418-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:RefreshProductInfo]
PayServer.RefreshProductInfo = function(self, productInfoList)
  if productInfoList == nil then
    logerror("PayServer:RefreshProductInfo productInfoList is nil")
    return
  end
  local region_code = ""
  local currency_code = ""
  for _, productInfo in pairs(productInfoList) do
    if IsBuildRegionGA() then
      local id = ""
      if PLATFORM_ANDROID then
        id = productInfo.id
        currency_code = productInfo.priceCode
      elseif PLATFORM_IOS then
        id = tostring(productInfo.item_id)
        currency_code = productInfo.currency
      end
      if string.isempty(id) then
        logerror("PayServer:RefreshProductInfo GA id is empty")
      elseif self._rechargeItemList[id] then
        logerror("PayServer:RefreshProductInfo GA rechargeItem id:", id)
        self._rechargeItemList[id]:RefreshGAProductInfo(productInfo)
      else
        logerror("PayServer:RefreshProductInfo GA productItem id:", id)
        if self._productItemList[id] then
          self._productItemList[id]:RefreshGAProductInfo(productInfo)
        else
          local fakeServerInfo = {product_id = id}
          self._productItemList[id] = PayRechargeItemStruct:New(fakeServerInfo)
          self._productItemList[id]:RefreshGAProductInfo(productInfo)
        end
      end
    else
      if string.isempty(productInfo.unified_product_id) then
        logerror("PayServer:RefreshProductInfo Global unified_product_id is empty")
      elseif self._rechargeItemList[productInfo.unified_product_id] then
        logerror("PayServer:RefreshProductInfo Global rechargeItem unified_product_id:", productInfo.unified_product_id)
        self._rechargeItemList[productInfo.unified_product_id]:RefreshProductInfo(productInfo)
      else
        logerror("PayServer:RefreshProductInfo Global productItem unified_product_id:", productInfo.unified_product_id)
        if self._productItemList[productInfo.unified_product_id] then
          self._productItemList[productInfo.unified_product_id]:RefreshProductInfo(productInfo)
        else
          local fakeServerInfo = {
            product_id = productInfo.unified_product_id
          }
          self._productItemList[productInfo.unified_product_id] = PayRechargeItemStruct:New(fakeServerInfo)
          self._productItemList[productInfo.unified_product_id]:RefreshProductInfo(productInfo)
        end
      end
      region_code = productInfo.region_code
      currency_code = productInfo.currency_code
      logerror("PayServer:RefreshProductInfo Global region_code ", region_code)
      logerror("PayServer:RefreshProductInfo Global currency_code ", currency_code)
    end
  end
  self._region_code = region_code
  self._currency_code = currency_code
  if PLATFORM_WINDOWS then
    self._registration_region = region_code
    self._registration_currencyCode = currency_code
  end
  self:ReqAccountUpdatePayToken()
  if IsConsole() then
    self.Events.evtOnGetProductInfo:Invoke()
  end
  self.Events.evtProductInfoChanged:Invoke()
end

-- Original source @PayServer.lua, lines 501-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:SetOfferId]
PayServer.SetOfferId = function(self, offerId)
  self._offer_id = offerId
  logerror("PayServer SetOfferId offerId:", offerId)
end

-- Original source @PayServer.lua, lines 506-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetOfferId]
PayServer.GetOfferId = function(self)
  return self._offer_id
end

-- Original source @PayServer.lua, lines 510-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqAccountUpdateRiskctlInfo]
PayServer.ReqAccountUpdateRiskctlInfo = function(self, age)
  local function callback(res)
    loginfo("PayServer ReqAccountUpdateRiskctlInfo res result:", res.result)
  end

  local req = pb.CSAccountUpdateRiskctlInfoReq:New()
  req.adult_status = Server.SDKInfoServer:GetPlayerAdultState()
  req.register_region = Server.SDKInfoServer:GetRegionCode()
  req.player_age = age or 0
  req:Request(callback)
end

-- Original source @PayServer.lua, lines 521-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:OnCSUpdatePlayerBalanceNtf]
PayServer.OnCSUpdatePlayerBalanceNtf = function(self, ntf)
  if ntf.reason == UpdatePlayerBalanceReason.UpdateBalanceRechargeCurrency then
    Server.CurrencyServer:ReqAllCurrencyData()
  end
end

-- Original source @PayServer.lua, lines 527-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetRegistrationRegion]
PayServer.GetRegistrationRegion = function(self)
  return self._registration_region or ""
end

-- Original source @PayServer.lua, lines 531-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetRegistrationnumericCode]
PayServer.GetRegistrationnumericCode = function(self)
  return self._registration_numericCode or ""
end

-- Original source @PayServer.lua, lines 535-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetRegistrationCurrencyCode]
PayServer.GetRegistrationCurrencyCode = function(self)
  return self._registration_currencyCode or ""
end

-- Original source @PayServer.lua, lines 539-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetCurrencyCode]
PayServer.GetCurrencyCode = function(self)
  return self._currency_code
end

-- Original source @PayServer.lua, lines 543-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:SetRegistrationRegion]
PayServer.SetRegistrationRegion = function(self, regionNumericCode)
  if not regionNumericCode then
    logerror("[PayServer] SetRegistrationRegion regionNumericCode is nil")
    return
  end
  local regionNumericCodeStr = string.format("%03d", regionNumericCode)
  logerror("[PayServer] SetRegistrationRegion regionNumericCode:", regionNumericCode, "regionNumericCodeStr:", regionNumericCodeStr)
  if string.isempty(regionNumericCodeStr) then
    logerror("[PayServer] SetRegistrationRegion regionNumericCodeStr is nil")
    return
  end
  local dt = Facade.TableManager:GetTable("RegionCode")
  if dt then
    local regionCodeConfig = dt[regionNumericCodeStr]
    if regionCodeConfig then
      self._registration_region = regionCodeConfig.RegionCode
      self._registration_numericCode = regionCodeConfig.NumericCode
      self._registration_currencyCode = regionCodeConfig.CurrencyCode
      local currencyCodes = regionCodeConfig.CurrencyCodes
      local payChannel = self:GetPayChannel()
      if currencyCodes then
        local currencyCode = currencyCodes:Get(payChannel)
        if currencyCode then
          self._registration_currencyCode = currencyCode
          loginfo("[PayServer] SetRegistrationRegion registration_currencyCode payChannel:", payChannel, "currencyCode:", currencyCode)
        else
          logwarning("[PayServer] SetRegistrationRegion registration_currencyCode payChannel:", payChannel, "is not config")
        end
      end
      logerror("[PayServer] SetRegistrationRegion regionCode:", self._registration_region)
      logerror("[PayServer] SetRegistrationRegion regionnumericCode:", self._registration_numericCode)
      logerror("[PayServer] SetRegistrationRegion registration_currencyCode:", self._registration_currencyCode)
    else
      logerror("[PayServer] SetRegistrationRegion regionCodeConfig is nil")
    end
  else
    logerror("[PayServer] SetRegistrationRegion dt is nil")
  end
end

-- Original source @PayServer.lua, lines 585-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:IsGoogleEnable]
PayServer.IsGoogleEnable = function(self)
  local ChannelId = Server.SDKInfoServer:GetChannel()
  return IsHD() and (ChannelId == EChannelType.kChannelGooglePlay or ChannelId == EChannelType.kChannelGooglePGS)
end

-- Original source @PayServer.lua, lines 590-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:FillClientGwalletInfo]
PayServer.FillClientGwalletInfo = function(self, gwallet_info)
  local language = LocalizeTool.GetCurrentCulture()
  if language == "zh" then
    language = "zh-Hans"
  end
  if REGION_CN then
    language = "zh-CN"
  end
  gwallet_info.req_from = IsHD() and ClientGwalletReqType.From_Pc or ClientGwalletReqType.From_Mobile
  gwallet_info.user_ip = ""
  gwallet_info.language_code = language
  gwallet_info.user_access_token = Server.SDKInfoServer:GetRefreshToken()
  logerror("PayServer:FillClientGwalletInfo()")
  logtable(gwallet_info, true)
end

-- Original source @PayServer.lua, lines 609-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqUpdateGwalletInfo]
PayServer.ReqUpdateGwalletInfo = function(self)
  local req = pb.CSAccountUpdateGwalletInfoReq:New()
  req.gwallet_info = req.gwallet_info or pb.ClientGwalletInfo:New()
  self:FillClientGwalletInfo(req.gwallet_info)

  local function fOnCSAccountUpdateGwalletInfoRes(res)
    if res.result == 0 then
      log("PayServer:ReqUpdateGwalletInfo success")
    else
      logerror("PayServer:ReqUpdateGwalletInfo res.result:" .. tostring(res.result))
    end
  end

  req:Request(fOnCSAccountUpdateGwalletInfoRes)
  logerror("PayServer:ReqUpdateGwalletInfo()")
end

-- Original source @PayServer.lua, lines 625-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:GetMidasbuyURL]
PayServer.GetMidasbuyURL = function(self, region_code)
  local dt = Facade.TableManager:GetTable("MidasbuyURLConfig")
  for _, value in pairs(dt) do
    if string.lower(region_code) == string.lower(value.RegionCode) then
      return value.URLString
    end
  end
  logerror("PayServer:GetMidasbuyURL region is not configured, using KG ", region_code)
  return "KG"
end

-- Original source @PayServer.lua, lines 636-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqGetProductInfo]
PayServer.ReqGetProductInfo = function(self, productIdList, fOnCSPayQueryRechargeGoodListRes)
  if productIdList == nil then
    logerror("PayServer:ReqGetProductInfo productIdList is nil")
    return
  end
  if #productIdList < 1 then
    logerror("PayServer:ReqGetProductInfo productIdList is zero")
    return
  end
  if self._bGetProductInfo then
    logerror("PayServer:ReqGetProductInfo _bGetProductInfo, pending request")
    self._pendingGetProductInfoList = self:MergeProductIdLists(self._pendingGetProductInfoList, productIdList)
    return
  end
  self._bGetProductInfo = true
  local req = pb.CSPayQueryRechargeGoodListReq:New()
  req.product_id_list = productIdList

  local function fOnCSPayQueryRechargeGoodListRes(res)
    self._bGetProductInfo = false
    if res.result == 0 then
      logerror("PayServer:ReqGetProductInfo success")
      local productInfoList = {}
      for _, MidasRechargeProductItem in pairs(res.product_list) do
        local productInfo = {}
        productInfo.unified_product_id = MidasRechargeProductItem.product_id
        productInfo.platform_product_id = MidasRechargeProductItem.channel_product_id
        productInfo.product_name = MidasRechargeProductItem.product_name
        local channel_info = MidasRechargeProductItem.channel_info_return
        if nil == channel_info then
          logerror("PayServer:ReqGetProductInfo channel info is nil!")
        else
          productInfo.currency_code = channel_info.local_currency
          productInfo.original_price = channel_info.local_price_micros
          productInfo.current_price = channel_info.local_price_micros
          productInfo.display_price = channel_info.local_formatted_price
        end
        productInfo.decimal_point = 6
        table.insert(productInfoList, productInfo)
      end
      Server.PayServer:RefreshProductInfo(productInfoList)
    else
      logerror("PayServer:ReqGetProductInfo res.result:" .. tostring(res.result))
    end
    if self._pendingGetProductInfoList and 0 < #self._pendingGetProductInfoList then
      logerror("PayServer:ReqGetProductInfo process pending request for", #self._pendingGetProductInfoList, "requests")
      local pendingList = self._pendingGetProductInfoList
      self._pendingGetProductInfoList = nil
      Timer.DelayCall(0.1, function()
        logerror("PayServer:ReqGetProductInfo process pending request Exec")
        self:ReqGetProductInfo(pendingList)
      end)
    end
  end

  req:Request(fOnCSPayQueryRechargeGoodListRes, {bEnableHighFrequency = true})
  logerror("PayServer:ReqGetProductInfo()")
end

-- Original source @PayServer.lua, lines 713-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqMidasReprovide]
PayServer.ReqMidasReprovide = function(self, callback)
  local req = pb.CSPayDoMidasReprovideReq:New()
  req:Request(callback)
  logerror("PayServer:ReqMidasReprovide()")
end

-- Original source @PayServer.lua, lines 719-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqPayQueryMidasRiskInfo]
PayServer.ReqPayQueryMidasRiskInfo = function(self, source, fCallbackContinue, fCallbackLimit)
  local req = pb.CSPayQueryMidasRiskInfoReq:New()
  req.source = source
  logerror("PayServer:ReqPayQueryMidasRiskInfo() source", source)

  local function fPayQueryMidasRiskInfoRes(res)
    if res.result == 0 then
      logerror("PayServer:ReqPayQueryMidasRiskInfo success level", res.level, " SOLNeedNum", res.SOLNeedNum, " MPNeedNum", res.MPNeedNum, " relation", res.relation, " SOLMatchNum", res.SOLMatchNum, " MPMatchNum", res.MPMatchNum)
      if 0 >= res.level then
        logerror("PayServer:ReqPayQueryMidasRiskInfo level <= 0 level", res.level)
        if fCallbackContinue then
          fCallbackContinue()
        end
      else
        logerror("PayServer:ReqPayQueryMidasRiskInfo level > 0 level", res.level)
        Server.PayServer.Events.evtPayQueryMidasRiskInfoLimitRes:Invoke(res)
        if fCallbackLimit then
          fCallbackLimit()
        end
      end
    else
      logerror("PayServer:ReqPayQueryMidasRiskInfo res.result:" .. tostring(res.result))
      if fCallbackContinue then
        fCallbackContinue()
      end
    end
  end

  req:Request(fPayQueryMidasRiskInfoRes)
end

-- Original source @PayServer.lua, lines 757-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:IsCreatorCodeOpen]
PayServer.IsCreatorCodeOpen = function(self)
  return self._is_creator_code_open
end

-- Original source @PayServer.lua, lines 761-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqPayGetCreatorHubCodeInfo]
PayServer.ReqPayGetCreatorHubCodeInfo = function(self)
  local req = pb.CSPayGetCreatorHubCodeInfoReq:New()

  local function fPayGetCreatorHubCodeInfoRes(res)
    if res.result == 0 then
      logerror("PayServer:ReqPayGetCreatorHubCodeInfo success, user_id ", res.user_id, " user_name ", res.user_name, " code ", res.code, " expire_time ", res.expire_time)
      Server.PayServer.Events.evtPayCreatorCodeInfoRes:Invoke(res)
      self._is_creator_code_open = res.is_open
    else
      logerror("PayServer:ReqPayGetCreatorHubCodeInfo failed ", res.result)
    end
  end

  req:Request(fPayGetCreatorHubCodeInfoRes)
end

-- Original source @PayServer.lua, lines 775-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PayServer][string:ReqPaySetCreatorHubCode]
PayServer.ReqPaySetCreatorHubCode = function(self, code)
  if not code or code == "" then
    logerror("PayServer:ReqPaySetCreatorHubCode code is nil or empty")
    return
  end
  local req = pb.CSPaySetCreatorHubCodeReq:New()
  req.code = code
  logerror("PayServer:ReqPaySetCreatorHubCode code is '", code, "'")

  local function fPaySetCreatorHubCodeRes(res)
    if res.result == 0 then
      logerror("PayServer:ReqPaySetCreatorHubCode success, user_id ", res.user_id, " user_name", res.user_name)
      Server.PayServer.Events.evtPayCreatorCodeInfoRes:Invoke(res)
    else
      logerror("PayServer:ReqPaySetCreatorHubCode failed ", res.result)
    end
    Server.PayServer.Events.evtPaySetCreatorCodeRes:Invoke(res.result)
  end

  req:Request(fPaySetCreatorHubCodeRes)
end

return PayServer
