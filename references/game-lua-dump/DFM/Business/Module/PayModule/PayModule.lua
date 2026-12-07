-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PayModule.PayModule
-- Debug sources: @PayModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PayModule = {}

-- Original source @PayModule.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:Ctor]
PayModule.Ctor = function(self)
end

-- Original source @PayModule.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnInitModule]
PayModule.OnInitModule = function(self)
  PayLogic.AddListener()
end

-- Original source @PayModule.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnDestroyModule]
PayModule.OnDestroyModule = function(self)
  PayLogic.RemoveListener()
end

-- Original source @PayModule.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:IsWebShopEnable]
PayModule.IsWebShopEnable = function(self)
  return CentauriLogic.IsWebShopEnable()
end

-- Original source @PayModule.lua, lines 52-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:ReqBuyGoods]
PayModule.ReqBuyGoods = function(self, goodsInfo)
  local function reqcallback(res)
    if res.result == 0 then
      if res.midas_result_info == nil then
        logerror("PayModule ResBuyGoods res.midas_result_info is nil")
        
        return
      end
      self:Pay(res.midas_result_info)
      logtable(res.midas_result_info)
    else
      logerror("PayModule ResBuyGoods res.result:" .. tostring(res.result))
      Server.PayServer.Events.evtOnPayServerError:Invoke(res.result)
    end
  end

  Server.PayServer:ReqBuyGoods(goodsInfo, reqcallback)
  logtable(goodsInfo)
end

-- Original source @PayModule.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:PayWebShop]
PayModule.PayWebShop = function(self, productId, bRecharge)
  CentauriLogic.PayWebShop(productId, bRecharge)
end

-- Original source @PayModule.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:Pay]
PayModule.Pay = function(self, pay_info)
  PayLogic.Pay(pay_info)
end

-- Original source @PayModule.lua, lines 83-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnPayFinished]
PayModule.OnPayFinished = function(self, resultCode, resultMsg)
  if resultCode == 0 then
    loginfo("PayModule:OnPayFinished suc")
    Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.PaySuc)
  else
    logerror("PayModule:OnPayFinished resultCode:", resultCode, " resultMsg:", resultMsg)
  end
  Module.Pay.Config.Events.evtOnPayFinished:Invoke(resultCode)
  PayLogic.OnPayFinished(resultCode, resultMsg)
  Server.CurrencyServer:ReqAllCurrencyData()
end

-- Original source @PayModule.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:ReapplyReceipt]
PayModule.ReapplyReceipt = function(self)
  PayLogic.ReapplyReceipt()
end

-- Original source @PayModule.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:Recharge]
PayModule.Recharge = function(self, productId)
  PayLogic.Recharge(productId)
end

-- Original source @PayModule.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:PayGoods]
PayModule.PayGoods = function(self, productId)
  PayLogic.PayGoods(productId)
end

-- Original source @PayModule.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:GetBusinessId]
PayModule.GetBusinessId = function(self)
  return PayLogic.GetBusinessId()
end

-- Original source @PayModule.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:GetProductInfo]
PayModule.GetProductInfo = function(self, productIdList)
  PayLogic.GetProductInfo(productIdList)
end

-- Original source @PayModule.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnMidasInitFinished]
PayModule.OnMidasInitFinished = function(self, result)
  loginfo("PayModule:OnPayInitFinished result:", result)
end

-- Original source @PayModule.lua, lines 152-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnMidasPayFinished]
PayModule.OnMidasPayFinished = function(self, resultCode, resultInerCode, resultMsg, appExtends, realSaveNum, payChannel)
  loginfo("PayModule:OnMidasPayFinished resultCode:", resultCode, "resultInerCode:", resultInerCode, "resultMsg:", resultMsg, "payChannel:", payChannel)
  self:OnPayFinished(resultCode, resultMsg)
end

-- Original source @PayModule.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnMidasReprovideFinished]
PayModule.OnMidasReprovideFinished = function(self, result)
  loginfo("PayModule:OnPayReprovideFinished result:", result)
end

-- Original source @PayModule.lua, lines 164-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnMidasLoginExpired]
PayModule.OnMidasLoginExpired = function(self)
  loginfo("PayModule:OnPayLoginExpired")
  Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.LoginExpired)
  Server.PayServer:ReqAccountUpdatePayToken()
end

-- Original source @PayModule.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnCtiLogCallback]
PayModule.OnCtiLogCallback = function(self, result)
  loginfo("PayModule:OnCtiLogCallback result:", result)
end

-- Original source @PayModule.lua, lines 197-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnCtiFinished]
PayModule.OnCtiFinished = function(self, resultType, resultCode, resultInerCode, resultMsg, appExtends, respInfo, errDetail)
  loginfo("PayModule:OnCtiFinished resultCode:", resultCode, "resultInerCode:", resultInerCode, "resultMsg:", resultMsg, "errDetail:", errDetail, "respInfo:", respInfo, "resultType:", resultType)
  if resultType == Module.Pay.Config.CentauriCallback.Pay then
    if PLATFORM_WINDOWS then
      if resultInerCode == "SDK_CHANNEL_OVERLAY_NOT_ENABLE" then
        logerror("PayModule:OnCtiFinished resultInerCode:SDK_CHANNEL_OVERLAY_NOT_ENABLE")
        Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.SDK_CHANNEL_OVERLAY_NOT_ENABLE)
      elseif resultInerCode == "RISK_BLACK_PRODUCTION" then
        logerror("PayModule:OnCtiFinished resultInerCode:RISK_BLACK_PRODUCTION errDetail", errDetail)
        local bGetSecondErrMsg = false
        if not string.isempty(errDetail) then
          local function getSecondErrMsg(str)
            local endPos = str:find(":") or str:find(",") or #str + 1
            
            local value = str:sub(1, (endPos or #str + 1) - 1)
            return value
          end
          
          local secondErrMsg = getSecondErrMsg(errDetail)
          if not string.isempty(secondErrMsg) then
            local tip = Module.Pay.Config.Loc["RISK_BLACK_PRODUCTION_" .. secondErrMsg]
            if not string.isempty(tip) then
              bGetSecondErrMsg = true
              Module.CommonTips:ShowSimpleTip(tip)
            end
          end
        end
        if not bGetSecondErrMsg then
          Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.RISK_BLACK_PRODUCTION)
        end
      end
    end
    if VersionUtil.IsGameChannelSteam() then
      self:OnPayFinished(resultCode, resultMsg)
    elseif IsConsole() then
      self:OnPayFinished(resultCode, resultMsg)
    else
      PayLogic.OnCtiFinished(resultCode, respInfo)
    end
  elseif resultType == Module.Pay.Config.CentauriCallback.GetProductInfo then
    PayLogic.OnGetProductInfoFinished(resultCode, respInfo)
  elseif resultType == Module.Pay.Config.CentauriCallback.ReapplyReceipt then
    PayLogic.OnReapplyReceiptFinished(resultCode, respInfo)
  end
  if IsConsole() and resultMsg == "Please init sdk first" then
    CentauriLogic.ReInit()
  end
end

-- Original source @PayModule.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnGarenaInitCallback]
PayModule.OnGarenaInitCallback = function(self, result)
  logerror("PayModule:OnGarenaInitCallback result:", result)
end

-- Original source @PayModule.lua, lines 263-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnGarenaGetLocalPrice]
PayModule.OnGarenaGetLocalPrice = function(self, result)
  logerror("PayModule:OnGarenaGetLocalPrice result:", result)
  PayLogic.OnGetProductInfoFinished(0, result)
end

-- Original source @PayModule.lua, lines 280-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:OnGarenaPayFinished]
PayModule.OnGarenaPayFinished = function(self, resultCode, resultInerCode, resultMsg, appExtends, reqType, realSaveNum)
  logerror("PayModule:OnGarenaPayFinished resultCode:", resultCode, "resultInerCode:", resultInerCode, "resultMsg:", resultMsg, "appExtends:", appExtends, "reqType:", reqType, "realSaveNum:", realSaveNum)
  self:OnPayFinished(resultCode, resultMsg)
end

-- Original source @PayModule.lua, lines 288-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.PayModule][string:IsGetProductInfoLoading]
PayModule.IsGetProductInfoLoading = function(self)
  if IsMobile() and IsBuildRegionGA() then
    return CentauriGarenaLogic.IsGetProductInfoLoading()
  end
  return false
end

return PayModule
