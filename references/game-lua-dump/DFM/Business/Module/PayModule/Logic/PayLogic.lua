-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PayModule.Logic.PayLogic
-- Debug sources: @PayLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PayLogic = {}

-- Original source @PayLogic.lua, lines 12-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:AddListener]
PayLogic.AddListener = function()
  if Server.PayServer:IsCentauriEnable() then
    CentauriLogic.AddListener()
  elseif Server.PayServer:IsGarenaEnable() then
    CentauriGarenaLogic.AddListener()
  elseif Server.PayServer:IsGoogleEnable() then
    GoogleLogic.AddListener()
  else
    MidasLogic.AddListener()
  end
  Facade.ProtoManager:AddNtfListener("CSUpdatePlayerBalanceNtf", PayLogic.OnRecvBalanceData)
  Module.Login.Config.Events.evtOnLoginSuccess:AddListener(PayLogic._OnLoginSuccess)
  Server.PayServer.Events.evtPaySetCreatorCodeRes:AddListener(PayLogic._OnSetCreatorCode)
end

-- Original source @PayLogic.lua, lines 27-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:RemoveListener]
PayLogic.RemoveListener = function()
  if Server.PayServer:IsCentauriEnable() then
    CentauriLogic.RemoveListener()
  elseif Server.PayServer:IsGarenaEnable() then
    CentauriGarenaLogic.RemoveListener()
  elseif Server.PayServer:IsGoogleEnable() then
    GoogleLogic.RemoveListener()
  else
    MidasLogic.RemoveListener()
  end
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  Module.Login.Config.Events.evtOnLoginSuccess:RemoveListener(PayLogic._OnLoginSuccess)
  Server.PayServer.Events.evtPaySetCreatorCodeRes:RemoveListener(PayLogic._OnSetCreatorCode)
end

-- Original source @PayLogic.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:_OnLoginSuccess]
PayLogic.OnLoginSuccess = function()
  Server.PayServer:ReqPayGetCreatorHubCodeInfo()
end

-- Original source @PayLogic.lua, lines 46-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:_OnSetCreatorCode]
PayLogic.OnSetCreatorCode = function(res)
  if res == 0 then
    Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.PayCreatorCodeBindSuccess)
  else
    Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.PayCreatorCodeBindFailed)
  end
end

-- Original source @PayLogic.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:OnRecvBalanceData]
PayLogic.OnRecvBalanceData = function(ntf)
  logwarning("PayLogic.OnRecvBalanceData ", ntf.notify_time)
  Server.CurrencyServer:ReqAllCurrencyData()
end

-- Original source @PayLogic.lua, lines 59-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:Pay]
PayLogic.Pay = function(pay_info)
  if Server.PayServer:IsGarenaEnable() then
    CentauriGarenaLogic.Pay("")
    return
  end
  if pay_info == nil then
    logerror("PayLogic.Pay pay_info is nil")
    return
  end
  if Server.PayServer:IsCentauriEnable() then
    CentauriLogic.Pay(pay_info.pay_info)
  elseif Server.PayServer:IsGoogleEnable() then
    GoogleLogic.Pay(pay_info.url_params)
  else
    MidasLogic.Pay(pay_info.url_params)
  end
end

-- Original source @PayLogic.lua, lines 80-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:OnPayFinished]
PayLogic.OnPayFinished = function(resultCode, resultMsg)
  if Server.PayServer:IsCentauriEnable() then
    CentauriLogic.OnPayFinished(resultCode, resultMsg)
  elseif Server.PayServer:IsGarenaEnable() then
    CentauriGarenaLogic.OnPayFinished(resultCode, resultMsg)
  end
end

-- Original source @PayLogic.lua, lines 88-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:Recharge]
PayLogic.Recharge = function(productId)
  if Server.PayServer:IsEnable() then
    if Server.PayServer:IsGarenaEnable() then
      CentauriGarenaLogic.Pay(productId)
      return
    end
    if Server.PayServer:IsCentauriEnable() and Server.SDKInfoServer:IsAndroidSelfPublishChannel() then
      CentauriLogic.Pay()
      return
    end
    local chargeItem = Server.PayServer:GetRechargeItem(productId)
    if chargeItem == nil then
      Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.ChargeItemNil)
      return
    end
    local chargeNum = chargeItem.balance + chargeItem.present_balance
    local own = Module.Currency:GetNum(ECurrencyClientId.UnbindDiamond)
    local limit = Module.Currency:GetNumLimit(ECurrencyClientId.UnbindDiamond)
    if limit < chargeNum + own then
      Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.CharegeNumLimit)
      return
    end
    local goodsInfo = {
      product_id = chargeItem.product_id,
      num = 1,
      discount = chargeItem.discount,
      delta = chargeNum,
      business_id = PayLogic.GetBusinessId()
    }
    Module.Pay:ReqBuyGoods(goodsInfo)
    loginfo("PayLogic.Recharge _productId:", chargeItem.product_id)
  else
    Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.RechargeNotOpen)
  end
end

-- Original source @PayLogic.lua, lines 130-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:PayGoods]
PayLogic.PayGoods = function(productId)
  if Server.PayServer:IsEnable() then
    if Server.PayServer:IsGarenaEnable() then
      CentauriGarenaLogic.PayGoods(productId)
      return
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.RechargeNotOpen)
  end
end

-- Original source @PayLogic.lua, lines 141-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:ReapplyReceipt]
PayLogic.ReapplyReceipt = function()
  if Server.PayServer:IsCentauriEnable() then
    CentauriLogic.ReapplyReceipt()
  elseif Server.PayServer:IsGoogleEnable() then
    GoogleLogic.ReapplyReceipt()
  else
    MidasLogic.ReapplyReceipt()
  end
end

-- Original source @PayLogic.lua, lines 152-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:OnReapplyReceiptFinished]
PayLogic.OnReapplyReceiptFinished = function(resultCode, respInfo)
  if Server.PayServer:IsCentauriEnable() and IsConsole() then
    CentauriLogic.OnReapplyReceiptFinished(resultCode, respInfo)
  end
end

-- Original source @PayLogic.lua, lines 159-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:GetProductInfo]
PayLogic.GetProductInfo = function(productIdList)
  local seen = {}
  local uniqueList = {}
  if productIdList then
    for _, productId in ipairs(productIdList) do
      if not seen[productId] then
        seen[productId] = true
        table.insert(uniqueList, productId)
      end
    end
    productIdList = uniqueList
  end
  if Server.PayServer:IsCentauriEnable() then
    CentauriLogic.GetProductInfo(productIdList)
  elseif Server.PayServer:IsGarenaEnable() then
    CentauriGarenaLogic.GetProductInfo(productIdList)
  elseif Server.PayServer:IsGoogleEnable() then
    GoogleLogic.GetProductInfo(productIdList)
  else
    MidasLogic.GetProductInfo(productIdList)
  end
end

-- Original source @PayLogic.lua, lines 183-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:OnCtiFinished]
PayLogic.OnCtiFinished = function(resultCode, respInfo)
  if Server.PayServer:IsCentauriEnable() then
    CentauriLogic.OnCtiFinished(resultCode, respInfo)
  end
end

-- Original source @PayLogic.lua, lines 189-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:OnGetProductInfoFinished]
PayLogic.OnGetProductInfoFinished = function(resultCode, respInfo)
  if Server.PayServer:IsCentauriEnable() then
    CentauriLogic.OnGetProductInfoFinished(resultCode, respInfo)
  elseif Server.PayServer:IsGarenaEnable() then
    CentauriGarenaLogic.OnGetProductInfoFinished(resultCode, respInfo)
  end
end

-- Original source @PayLogic.lua, lines 197-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:GetBusinessId]
PayLogic.GetBusinessId = function()
  if Server.PayServer:IsCentauriEnable() then
    return CentauriLogic.GetBusinessId()
  elseif Server.PayServer:IsGoogleEnable() then
    return GoogleLogic.GetBusinessId()
  else
    return MidasLogic.GetBusinessId()
  end
end

-- Original source @PayLogic.lua, lines 207-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:GetCachedProductId]
PayLogic.GetCachedProductId = function()
  if Server.PayServer.IsGarenaEnable() then
    return CentauriGarenaLogic.GetCachedProductId()
  else
    logerror("PayLogic.GetCachedProductId is not Garena")
    return 0
  end
end

-- Original source @PayLogic.lua, lines 216-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:UseMShop]
PayLogic.UseMShop = function()
  if Server.PayServer.IsGarenaEnable() then
    return CentauriGarenaLogic.UseMShop()
  end
  return false
end

return PayLogic
