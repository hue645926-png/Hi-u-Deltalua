-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CurrencyModule.CurrencyModule
-- Debug sources: @CurrencyModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CurrencyModule = {}

-- Original source @CurrencyModule.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:Ctor]
CurrencyModule.Ctor = function(self)
  self:AddLuaEvent(Server.CurrencyServer.Events.evtCurrencyExchangeFinished, self._OnEvtCurrencyExchangeFinished, self)
end

-- Original source @CurrencyModule.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:_OnEvtCurrencyExchangeFinished]
CurrencyModule.OnEvtCurrencyExchangeFinished = function(self, bSucceed)
  if bSucceed then
    Module.CommonTips:ShowSimpleTip(Module.Currency.Config.Loc.ExchangeSuccess)
  else
    Module.CommonTips:ShowSimpleTip(Module.Currency.Config.Loc.ExchangeFail)
  end
end

-- Original source @CurrencyModule.lua, lines 29-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetNum]
CurrencyModule.GetNum = function(self, id)
  if self.Config.OverrideGetNumFunc[id] then
    return self.Config.OverrideGetNumFunc[id]()
  end
  local num = self:GetAgentNum(id)
  if num then
    return num
  end
  return Server.CurrencyServer:GetNum(id)
end

-- Original source @CurrencyModule.lua, lines 48-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetRealNum]
CurrencyModule.GetRealNum = function(self, id)
  if self.Config.OverrideGetNumFunc[id] then
    return self.Config.OverrideGetNumFunc[id]()
  end
  local num = self:GetAgentNum(id)
  if num then
    return num
  end
  return Server.CurrencyServer:GetRealNum(id)
end

-- Original source @CurrencyModule.lua, lines 65-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetAgentNum]
CurrencyModule.GetAgentNum = function(self, id)
  if id == ECurrencyClientId.RankCoin then
    return Server.RankingServer:GetMallPropCoins()
  end
end

-- Original source @CurrencyModule.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetNumByItemId]
CurrencyModule.GetNumByItemId = function(self, itemId)
  return Server.CurrencyServer:GetNumByItemId(itemId)
end

-- Original source @CurrencyModule.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetNumLimit]
CurrencyModule.GetNumLimit = function(self, id)
  return self:GetNumLimitByItemId(self:GetItemId(id))
end

-- Original source @CurrencyModule.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetNumLimitByItemId]
CurrencyModule.GetNumLimitByItemId = function(self, itemId)
  return Server.CurrencyServer:GetNumLimitByItemId(itemId)
end

-- Original source @CurrencyModule.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetAllNum]
CurrencyModule.GetAllNum = function(self, id)
  return Server.CurrencyServer:GetAllNum(id)
end

-- Original source @CurrencyModule.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetName]
CurrencyModule.GetName = function(self, id)
  return Server.CurrencyServer:GetName(id)
end

-- Original source @CurrencyModule.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetNameByItemId]
CurrencyModule.GetNameByItemId = function(self, itemId)
  return Server.CurrencyServer:GetName(self:ConvertCurrencyIdByItemId(itemId))
end

-- Original source @CurrencyModule.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetCurrencyType]
CurrencyModule.GetCurrencyType = function(self, id)
  return Server.CurrencyServer:GetCurrencyType(id)
end

-- Original source @CurrencyModule.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetBindType]
CurrencyModule.GetBindType = function(self, id)
  return Server.CurrencyServer:GetBindType(id)
end

-- Original source @CurrencyModule.lua, lines 132-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetItemId]
CurrencyModule.GetItemId = function(self, id)
  if self:GetBindType(id) == ECurrencyBindType.BindAndUnbind then
    id = self:GetUnbindId(id)
  end
  return Server.CurrencyServer:GetItemId(id)
end

-- Original source @CurrencyModule.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetUnbindId]
CurrencyModule.GetUnbindId = function(self, id)
  return Server.CurrencyServer:GetUnbindId(id)
end

-- Original source @CurrencyModule.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetBindId]
CurrencyModule.GetBindId = function(self, id)
  return Server.CurrencyServer:GetBindId(id)
end

-- Original source @CurrencyModule.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetTransactionDesc]
CurrencyModule.GetTransactionDesc = function(self, id)
  return CurrencyLogic.GetTransactionDesc(id)
end

-- Original source @CurrencyModule.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetImgPath]
CurrencyModule.GetImgPath = function(self, id)
  return Server.CurrencyServer:GetImgPath(id)
end

-- Original source @CurrencyModule.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetImgPathByItemId]
CurrencyModule.GetImgPathByItemId = function(self, itemId)
  return Server.CurrencyServer:GetImgPath(self:ConvertCurrencyIdByItemId(itemId))
end

-- Original source @CurrencyModule.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetRichTxtImgId]
CurrencyModule.GetRichTxtImgId = function(self, id)
  return Server.CurrencyServer:GetRichTxtImgId(id)
end

-- Original source @CurrencyModule.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetRichTxtImgByItemId]
CurrencyModule.GetRichTxtImgByItemId = function(self, itemId)
  return Server.CurrencyServer:GetRichTxtImgId(self:ConvertCurrencyIdByItemId(itemId))
end

-- Original source @CurrencyModule.lua, lines 193-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetRichIconTxt]
CurrencyModule.GetRichIconTxt = function(self, id)
  local imgId = Server.CurrencyServer:GetRichTxtImgId(id)
  return string.format(self.Config.RichIconTxt, imgId)
end

-- Original source @CurrencyModule.lua, lines 201-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetRichIconTxtV2]
CurrencyModule.GetRichIconTxtV2 = function(self, id)
  local imgId = Server.CurrencyServer:GetRichTxtImgId(id)
  return string.format(self.Config.RichIconTxtV2, imgId)
end

-- Original source @CurrencyModule.lua, lines 209-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetNotEnoughTips]
CurrencyModule.GetNotEnoughTips = function(self, id)
  local name = Server.CurrencyServer:GetName(id)
  return string.format(self.Config.NotEnoughTips, name)
end

-- Original source @CurrencyModule.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:ConvertCurrencyIdByItemId]
CurrencyModule.ConvertCurrencyIdByItemId = function(self, itemId)
  return Server.CurrencyServer:ConvertCurrencyIdByItemId(itemId)
end

-- Original source @CurrencyModule.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:ConvertCurrencyId]
CurrencyModule.ConvertCurrencyId = function(self, id, bindType)
  return Server.CurrencyServer:ConvertCurrencyId(id, bindType)
end

-- Original source @CurrencyModule.lua, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:IsCurrencyExist]
CurrencyModule.IsCurrencyExist = function(self, id)
  return Server.CurrencyServer:IsCurrencyExist(id)
end

-- Original source @CurrencyModule.lua, lines 241-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:HasEnoughMoney]
CurrencyModule.HasEnoughMoney = function(self, id, price)
  return CurrencyLogic.HasEnoughMoney(id, price)
end

-- Original source @CurrencyModule.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:HasEnoughMoneyByItemId]
CurrencyModule.HasEnoughMoneyByItemId = function(self, itemId, price, bindType)
  return CurrencyLogic.HasEnoughMoneyByItemId(itemId, price, bindType)
end

-- Original source @CurrencyModule.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:CheckEnoughMoney]
CurrencyModule.CheckEnoughMoney = function(self, id, price, callback, bExchange)
  CurrencyLogic.CheckEnoughMoney(id, price, callback, bExchange)
end

-- Original source @CurrencyModule.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:CheckEnoughMoneyByItemId]
CurrencyModule.CheckEnoughMoneyByItemId = function(self, itemId, price, callback, bExchange)
  self:CheckEnoughMoney(self:ConvertCurrencyIdByItemId(itemId), price, callback, bExchange)
end

-- Original source @CurrencyModule.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetExchangeInfo]
CurrencyModule.GetExchangeInfo = function(self, id)
  return CurrencyLogic.GetExchangeInfo(id)
end

-- Original source @CurrencyModule.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetExchangeInfoByItemId]
CurrencyModule.GetExchangeInfoByItemId = function(self, itemId)
  return Server.CurrencyServer:GetExchangeInfoByItemId(itemId)
end

-- Original source @CurrencyModule.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:OpenExchangeView]
CurrencyModule.OpenExchangeView = function(self, srcId, srcNum, dstId, bEnableAdjust, callback)
  Facade.UIManager:AsyncShowUI(UIName2ID.CurrencyExchange, nil, nil, srcId, srcNum, dstId, bEnableAdjust, callback)
end

-- Original source @CurrencyModule.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:Exchange]
CurrencyModule.Exchange = function(self, srcId, srcNum, dstId, callback)
  self:ExchangeByItemId(self:GetItemId(srcId), srcNum, self:GetItemId(dstId), callback)
end

-- Original source @CurrencyModule.lua, lines 313-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:ExchangeByItemId]
CurrencyModule.ExchangeByItemId = function(self, srcItemId, srcNum, dstItemId, callback)
  CurrencyLogic.ExchangeByItemId(srcItemId, srcNum, dstItemId, callback)
end

-- Original source @CurrencyModule.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CurrencyModule.CurrencyModule][string:GetStoreBuyItemId]
CurrencyModule.GetStoreBuyItemId = function(self, id)
  return Server.CurrencyServer:GetStoreBuyItemId(id)
end

return CurrencyModule
