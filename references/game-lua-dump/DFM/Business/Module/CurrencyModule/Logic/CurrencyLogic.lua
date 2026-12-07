-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CurrencyModule.Logic.CurrencyLogic
-- Debug sources: @CurrencyLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CurrencyLogic = {}

-- Original source @CurrencyLogic.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.Logic.CurrencyLogic][string:GetTransactionDesc]
CurrencyLogic.GetTransactionDesc = function(id)
  local transactionDesc = Server.CurrencyServer:GetTransactionDesc(id)
  if string.isempty(transactionDesc) and Module.Currency:GetCurrencyType(id) == ECurrencyType.Play then
    if Module.Currency:GetBindType(id) == ECurrencyBindType.Bind then
      return Module.Currency.Config.Loc.AvaliableForAllTransactionExceptAuction
    else
      return Module.Currency.Config.Loc.AvailableForAllTransaction
    end
  end
  return transactionDesc
end

-- Original source @CurrencyLogic.lua, lines 30-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.Logic.CurrencyLogic][string:HasEnoughMoney]
CurrencyLogic.HasEnoughMoney = function(id, price)
  price = price or 0
  local num = Module.Currency:GetNum(id)
  return price <= num
end

-- Original source @CurrencyLogic.lua, lines 41-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.Logic.CurrencyLogic][string:HasEnoughMoneyByItemId]
CurrencyLogic.HasEnoughMoneyByItemId = function(itemId, price, bindType)
  local currencyId = Module.Currency:ConvertCurrencyIdByItemId(itemId, bindType)
  if Module.Currency:IsCurrencyExist(currencyId) then
    return CurrencyLogic.HasEnoughMoney(currencyId, price)
  else
    logwarning("[CurrencyLogic] HasEnoughMoneyByItemId currencyId not exist")
  end
  return false
end

-- Original source @CurrencyLogic.lua, lines 56-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.Logic.CurrencyLogic][string:CheckEnoughMoney]
CurrencyLogic.CheckEnoughMoney = function(id, price, callback, bExchange)
  local bEnough = false
  local lackNum = 0
  price = price or 0
  local num = Module.Currency:GetNum(id)
  if price > num then
    lackNum = price - num
    if bExchange then
      if id == ECurrencyClientId.Diamond then
        if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemStore) ~= EFirstLockResult.Open then
          Module.CommonTips:ShowSimpleTip(Module.Store.Config.Loc.StoreLocked)
          return
        end
        local name = Module.Currency:GetName(id)
        local tilte = Module.Currency.Config.Loc.ChargeTips
        tilte = string.format(tilte, name)
        local confirmStr = Module.Currency.Config.Loc.ChargeBtnConfirm
        local cancelStr = Module.Currency.Config.Loc.ChargeBtnCancel
        
        local function confirmHandle()
          Module.Store:ShowStoreRechargeMainPanle()
        end
        
        local function cancelHandle()
          loginfo("[CurrencyLogic] CheckEnoughMoney cancel charge")
        end
        
        Module.CommonTips:ShowConfirmWindow(tilte, confirmHandle, cancelHandle, cancelStr, confirmStr)
        return
      else
        local exchangeId, exchangeRatio = Module.Currency:GetExchangeInfo(id)
        if 0 < exchangeId and 0 < exchangeRatio then
          do
            local needExchangeNum = math.ceil(lackNum / exchangeRatio)
            local exchangeOwnNum = Module.Currency:GetNum(exchangeId)
            loginfo(string.format("[CurrencyLogic] CheckEnoughMoney go to exchange srcId:%d exchangeId:%d srcNum:%d exchangeOwnNum:%d", id, exchangeId, num, exchangeOwnNum))
            local imgId = Module.Currency:GetRichTxtImgId(id)
            local lackNumStr = MathUtil.GetNumberFormatStr(lackNum)
            local name = Module.Currency:GetName(id)
            local exchangeImgId = Module.Currency:GetRichTxtImgId(exchangeId)
            local exchangeNumStr = MathUtil.GetNumberFormatStr(needExchangeNum)
            local exchangeName = Module.Currency:GetName(exchangeId)
            local param = {
              name = name,
              imgId = imgId,
              lackNumStr = lackNumStr,
              exchangeImgId = exchangeImgId,
              exchangeNumStr = exchangeNumStr,
              exchangeName = exchangeName
            }
            local tilte = StringUtil.PluralTextFormat(Module.Currency.Config.Loc.ExchangeTips, param)
            local confirmStr = string.format(Module.Currency.Config.Loc.ExchangeBtnConfirm, exchangeImgId, exchangeNumStr)
            local cancelStr = Module.Currency.Config.Loc.ExchangeBtnCancel
            
            local function confirmHandle()
              if exchangeOwnNum >= needExchangeNum then
                loginfo("[CurrencyLogic] CheckEnoughMoney go to exchange")
                
                local function exchangeCallback(bSuccess)
                  if bSuccess then
                    callback(true, 0)
                  else
                    callback(false, lackNum)
                  end
                end
                
                Module.Currency:Exchange(exchangeId, needExchangeNum, id, exchangeCallback)
              else
                loginfo("[CurrencyLogic] CheckEnoughMone exchange currency not enough, go to exchange")
                
                local function exchangeCurrencyCallback(bExchangeEnough, lackExchangeNum)
                  if bExchangeEnough then
                  else
                    callback(false, lackNum)
                  end
                end
                
                CurrencyLogic.CheckEnoughMoney(exchangeId, needExchangeNum - exchangeOwnNum, exchangeCurrencyCallback, true)
              end
            end
            
            local function cancelHandle()
              loginfo("[CurrencyLogic] CheckEnoughMoney cancel exchange")
            end
            
            Module.CommonTips:ShowConfirmWindow(tilte, confirmHandle, cancelHandle, cancelStr, confirmStr)
            return
          end
        end
      end
    end
  else
    bEnough = true
  end
  if callback ~= nil then
    callback(bEnough, lackNum)
  end
end

-- Original source @CurrencyLogic.lua, lines 160-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.Logic.CurrencyLogic][string:ExchangeByItemId]
CurrencyLogic.ExchangeByItemId = function(srcItemId, srcNum, dstItemId, callback)
  srcItemId = srcItemId or 0
  srcNum = srcNum or 0
  dstItemId = dstItemId or 0
  if 0 < srcItemId and 0 < srcNum and 0 < dstItemId then
    Server.CurrencyServer:ReqCurrencyExchange(srcItemId, srcNum, dstItemId, callback)
  else
    logwarning("[Currency] Logic Exchange info error")
    if callback then
      callback(false)
    end
  end
end

-- Original source @CurrencyLogic.lua, lines 178-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.Logic.CurrencyLogic][string:GetExchangeInfo]
CurrencyLogic.GetExchangeInfo = function(id)
  if CurrencyLogic.IsTina(id) then
    return ECurrencyClientId.AimenGold, CurrencyExchangeCnt
  end
  local itemId = Module.Currency:GetItemId(id)
  local exchangeItemId, exchangeRatio = Module.Currency:GetExchangeInfoByItemId(itemId)
  local exchangeId = Module.Currency:ConvertCurrencyIdByItemId(exchangeItemId)
  return exchangeId, exchangeRatio
end

-- Original source @CurrencyLogic.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.Logic.CurrencyLogic][string:IsTina]
CurrencyLogic.IsTina = function(id)
  return id == ECurrencyClientId.Tina
end

return CurrencyLogic
