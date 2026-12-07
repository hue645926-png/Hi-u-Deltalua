-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ShopArenaServer
-- Debug sources: @ShopArenaServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopArenaServer = {}

-- Original source @ShopArenaServer.lua, lines 9-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopArenaServer][string:Ctor]
ShopArenaServer.Ctor = function(self)
  self.Events = {
    evtSellRes = LuaEvent:NewIns("InventoryServer.evtSellRes"),
    evtSOLChallengeShopOpenRed = LuaEvent:NewIns("evtSOLChallengeShopOpenRed")
  }
end

-- Original source @ShopArenaServer.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopArenaServer][string:FetchServerData]
ShopArenaServer.FetchServerData = function(self)
  loginfo("ShopArenaServer:FetchServerData()")
end

-- Original source @ShopArenaServer.lua, lines 22-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopArenaServer][string:ReqMallBatchBuy]
ShopArenaServer.ReqMallBatchBuy = function(self, shopItem_list, cheapBuyScene, fCallback)
  if self.lastBuyTimeStamp and TimeUtil.GetCurrentTimeMillis() - self.lastBuyTimeStamp < 0.5 then
    logerror("ShopServer:DoBuySinglePropReq 0.5s高频发送拦截")
    return
  end
  self.lastBuyTimeStamp = TimeUtil.GetCurrentTimeMillis()
  if not shopItem_list or #shopItem_list == 0 then
    return
  end
  local hasLimitGoods = false

  local function fOnArenaMallBatchBuyRes(res)
    local multiPropMsg = {}
    if res.result == 0 then
      multiPropMsg = {
        bSuccess = true,
        result = res.result,
        shopItemBuyInfoList = shopItem_list,
        prop_changes = res.prop_changes
      }
    else
      multiPropMsg.bSuccess = false
    end
    Server.ShopServer:HandleMultiPropFinished(multiPropMsg, fCallback, true, hasLimitGoods)
  end

  local prop_list = {}
  local price_list = {}
  local arena_prop_info = {}
  local propPrice = 0
  for key, shopItemInfo in pairs(shopItem_list) do
    if shopItemInfo.shopItem then
      local prop_price = clone(shopItemInfo.shopItem:GetRawProp())
      prop_price.prop_info.num = shopItemInfo.curBuyNum
      local shop_price = shopItemInfo.shopItem:GetShopPropBuyPrice() * shopItemInfo.curBuyNum
      local optType = shopItemInfo.shopItem:GetExchangeType()
      local mallBatchArenaBuyInfo = {}
      mallBatchArenaBuyInfo.props = prop_price
      mallBatchArenaBuyInfo.prices_list = {}
      if optType == EShopOptType.Exchange then
        local costList = shopItemInfo.shopItem:GetCostList()
        if costList and 0 < #costList then
          for key, value in pairs(costList) do
            table.insert(mallBatchArenaBuyInfo.prices_list, {
              money_type = value.itemId,
              price = value.num
            })
          end
        end
      else
        table.insert(mallBatchArenaBuyInfo.prices_list, {
          money_type = ECurrencyItemId.SOLChallengeCoin,
          price = shop_price
        })
      end
      table.insert(arena_prop_info, mallBatchArenaBuyInfo)
      if 0 < shopItemInfo.shopItem:GetArenaShopLimitNum() then
        hasLimitGoods = true
      end
    else
      logerror("ShopArenaServer:_ReqMallBatchBuy 传入购买列表错误")
    end
  end
  local req = pb.CSSolChallengeMallBatchBuyReq:New()
  req.sol_challenge_prop_info = arena_prop_info
  req.scene = cheapBuyScene
  req:Request(fOnArenaMallBatchBuyRes)
end

-- Original source @ShopArenaServer.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopArenaServer][string:DoSellItemReq]
ShopArenaServer.DoSellItemReq = function(self, item, sellNum, fSellResultCallback)
  self:DoSellItemsReq({item}, {sellNum}, fSellResultCallback)
end

-- Original source @ShopArenaServer.lua, lines 91-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopArenaServer][string:DoSellItemsReq]
ShopArenaServer.DoSellItemsReq = function(self, shopItem_list, sellNums, fSellResultCallback)
  local function fOnArenaMallSellRes(res)
    if res.result == 0 then
      local currencyRtStr = ""
      
      if res.get_moneys then
        for _, money in ipairs(res.get_moneys) do
          if table.contains(ECurrencyItemId, money.money_type) then
            local currencyClientType = MapCurrencyId2ClientType[money.money_type]
            local iconRtStr = ECurrencyClientType2RichIconTxt[currencyClientType]
            currencyRtStr = string.format("%s %s%s", currencyRtStr, iconRtStr, MathUtil.GetTheThreePositionGradingMethod(money.price))
          end
        end
      end
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILobbyWHSellSuccess)
      if not Server.RecoveryServer:IsInRecoveryState(true) then
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.SellSuccess, currencyRtStr))
      end
      if fSellResultCallback then
        fSellResultCallback(true, res)
      end
    else
      if res.result == Err.MallCallDeposit then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellFailMallCallDeposit)
      elseif res.result == Err.DepositCurrencyOverFlow then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellFailMallCallDeposit)
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellFail)
      end
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHSellError)
      if fSellResultCallback then
        fSellResultCallback(false)
      end
    end
    self.Events.evtSellRes:Invoke(res)
  end

  local sellProps, prices = Server.ShopServer:GenSellPropAndMallRecyclePriceForReq(shopItem_list, sellNums)
  local req = pb.CSSolChallengeMallSellReq:New()
  req.sell_props = sellProps
  req.prices = prices
  req:Request(fOnArenaMallSellRes, {bShowErrTip = true, iDefaultSendNum = 0})
end

-- Original source @ShopArenaServer.lua, lines 138-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopArenaServer][string:IsSolChallengFinish]
ShopArenaServer.IsSolChallengFinish = function(self)
  local isArena = Server.ShopServer:GetShopType() == Server.ShopServer.ShopType.Arena
  return false
end

-- Original source @ShopArenaServer.lua, lines 152-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopArenaServer][string:_ShouldCountNewUnlockForShopReddot]
ShopArenaServer.ShouldCountNewUnlockForShopReddot = function(self, shopItem, shop_type)
  if shop_type ~= Server.ShopServer.ShopType.Arena then
    return true
  end
  return 0 < (shopItem.unlockRound or 0)
end

-- Original source @ShopArenaServer.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopArenaServer][string:IsOpenedSOLChallengShopView]
ShopArenaServer.IsOpenedSOLChallengShopView = function(self)
  return Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.SOLChallengeShopPanel)
end

return ShopArenaServer
