-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ShopMysteryServer
-- Debug sources: @ShopMysteryServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMysteryServer = {}

-- Original source @ShopMysteryServer.lua, lines 14-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:Ctor]
ShopMysteryServer.Ctor = function(self)
  self.Events = {
    evtMysteryShopItemsRefresh = LuaEvent:NewIns("ShopMysteryServer.evtMysteryShopItemsRefresh"),
    evtMysteryShopFinished = LuaEvent:NewIns("ShopMysteryServer.evtMysteryShopFinished"),
    evtMysteryRaffleStateChange = LuaEvent:NewIns("ShopMysteryServer.evtMysteryRaffleStateChange"),
    evtMysteryCDUp = LuaEvent:NewIns("ShopMysteryServer.evtMysteryCDUp")
  }
  self.curMysteryShopItems = {}
  self.refreshTimeStampList = {}
  self._currentShopMysteryState = DEFALUT_SHOP_MYSTERY_STATE
end

-- Original source @ShopMysteryServer.lua, lines 33-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:OnInitServer]
ShopMysteryServer.OnInitServer = function(self)
end

-- Original source @ShopMysteryServer.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:OnDestroyServer]
ShopMysteryServer.OnDestroyServer = function(self)
  self:RemoveAllLuaEvent()
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @ShopMysteryServer.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:OnLoadingGame2Frontend]
ShopMysteryServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @ShopMysteryServer.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:OnLoadingFrontend2Game]
ShopMysteryServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self.curMysteryShopItems = {}
end

-- Original source @ShopMysteryServer.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:OnGameFlowChangeEnter]
ShopMysteryServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    Timer.FastAddObjTimer(self, 1, 0, self.Update)
  end
end

-- Original source @ShopMysteryServer.lua, lines 67-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:OnGameFlowChangeLeave]
ShopMysteryServer.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    Timer.FastRemoveObjTimer(self)
  end
end

-- Original source @ShopMysteryServer.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:_OnTimeChangeFromServer]
ShopMysteryServer.OnTimeChangeFromServer = function(self)
  self.Events.evtTimeChangeFresh:Invoke()
end

-- Original source @ShopMysteryServer.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:FetchServerData]
ShopMysteryServer.FetchServerData = function(self)
  self:FetchMysteryData()
end

-- Original source @ShopMysteryServer.lua, lines 94-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:DoMysteryShopBuyReq]
ShopMysteryServer.DoMysteryShopBuyReq = function(self, mysteryItem)
  if not mysteryItem then
    logwarning("ShopMysteryServer:DoMysteryShopBuyReq: mysteryItem is nil")
    return
  end
  local bEnoughBuy = mysteryItem:GetIsCostItemEnough()
  if not bEnoughBuy then
    logwarning("ShopMysteryServer:DoMysteryShopBuyReq: cant enough buy")
  end
  local items = {}
  local mallMysteryShopItem = clone(mysteryItem:GetRawProp())
  for _, exchangeProp in ipairs(mallMysteryShopItem.exchanged_props) do
    if ShopHelperTool.GetCostItemGid(exchangeProp.id) then
      exchangeProp.gid = ShopHelperTool.GetCostItemGid(exchangeProp.id)
    end
  end
  table.insert(items, mallMysteryShopItem)
  local req = pb.CSMallMysteryShopBuyReq:New()
  req.items = items

  local function fOnDoMysteryShopBuy(res)
    local singleMysteryPropMsg = {
      bSuccess = true,
      mysteryItemBuyInfo = {mysteryItem = mysteryItem},
      result = res.result,
      prop_changes = res.prop_changes
    }
    if res.result == 0 then
      if res.prop_changes and res.prop_changes.prop_changes and #res.prop_changes.prop_changes > 0 then
        singleMysteryPropMsg.bSuccess = true
        self:HandleSingleMysteryPropFinish(singleMysteryPropMsg)
      end
    else
      singleMysteryPropMsg.bSuccess = false
      self:HandleSingleMysteryPropFinish(singleMysteryPropMsg)
    end
  end

  editordump(req)
  req:Request(fOnDoMysteryShopBuy)
end

-- Original source @ShopMysteryServer.lua, lines 142-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:HandleSingleMysteryPropFinish]
ShopMysteryServer.HandleSingleMysteryPropFinish = function(self, singleMysteryPropMsg)
  local mysteryItemBuyInfo = singleMysteryPropMsg.mysteryItemBuyInfo
  local mysteryItem = mysteryItemBuyInfo.mysteryItem
  mysteryItem.bought = singleMysteryPropMsg.bSuccess
  local shopPropName = mysteryItem.item.name
  local needShowNum = mysteryItem.tradeContentCount > 1
  if needShowNum then
    shopPropName = shopPropName .. string.format("x%s", mysteryItem.tradeContentCount)
  end
  if singleMysteryPropMsg.bSuccess then
    if mysteryItem then
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.ExchangeSuccess, shopPropName))
    else
      logwarning("ShopMysteryServer:HandleSingleMysteryPropFinish： shop item is nil, but buy success")
    end
  else
    if mysteryItem then
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.BuyFail, shopPropName))
    else
      logwarning("ShopMysteryServer:HandleSingleMysteryPropFinish： shop item is nil, buy failed")
    end
    self:FetchMysteryData()
  end
  self.Events.evtMysteryShopFinished:Invoke(singleMysteryPropMsg)
end

-- Original source @ShopMysteryServer.lua, lines 176-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:CheckMysteryItemBuyableWithReason]
ShopMysteryServer.CheckMysteryItemBuyableWithReason = function(self, mysteryItem, bIgnoreEnoughBuy, bIgnoreSpaceEnough)
  local bCanBuy = false
  local reason
  if mysteryItem and self:CheckItemIdIsExchangeAble(mysteryItem.itemId) then
    if mysteryItem:GetIsSufficient() then
      local bEnoughBuy = mysteryItem:GetIsCostItemEnough()
      if bEnoughBuy or bIgnoreEnoughBuy then
        local bSpaceEnough
        if not ShopHelperTool.CheckSItemBelongToCollection(mysteryItem) then
          local slots = Server.InventoryServer:GetAllItemAvaiableDepositSlots(mysteryItem.item)
          if not slots then
            bSpaceEnough = false
          else
            local totalNum = 0
            for _, slot in ipairs(slots) do
              local num = slot:CalNumOfItemCanPlaced(mysteryItem.item.id)
              totalNum = totalNum + num
            end
            local occupySpace = 1
            if mysteryItem.GetCurOccuSpace then
              occupySpace = mysteryItem:GetCurOccuSpace(1)
            end
            if totalNum and totalNum >= occupySpace then
              bSpaceEnough = true
            else
              bSpaceEnough = false
            end
          end
        else
          bSpaceEnough = true
        end
        if bSpaceEnough or bIgnoreSpaceEnough then
          bCanBuy = true
          reason = ECantBuyReason.None
        else
          bCanBuy = false
          reason = ECantBuyReason.NoSpace
        end
      else
        bCanBuy = false
        reason = ECantBuyReason.NotEnoughCost
      end
    else
      bCanBuy = false
      reason = ECantBuyReason.SellOut
    end
  else
    bCanBuy = false
    reason = ECantBuyReason.NotOnSell
  end
  return bCanBuy, reason
end

-- Original source @ShopMysteryServer.lua, lines 237-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:CheckItemIdIsExchangeAble]
ShopMysteryServer.CheckItemIdIsExchangeAble = function(self, id)
  for _, mysteryItem in ipairs(self.curMysteryShopItems) do
    if mysteryItem.itemId == id then
      return true
    end
  end
  return false
end

-- Original source @ShopMysteryServer.lua, lines 246-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:FetchMysteryData]
ShopMysteryServer.FetchMysteryData = function(self, fCallback)
  local oldState = self._currentShopMysteryState

  local function fOnGetMysteryShopItems(res)
    if res.result == 0 then
      self._currentShopMysteryState = #res.items == 0 and EMysteryState.NotRaffled or EMysteryState.Raffled
      if oldState ~= self._currentShopMysteryState then
        self.Events.evtMysteryRaffleStateChange:Invoke(self._currentShopMysteryState)
      end
      self:_InitMysteryShopItems(res.items)
      self.Events.evtMysteryShopItemsRefresh:Invoke(self.curMysteryShopItems)
      if fCallback then
        fCallback(res.count_down_seconds)
      end
      self.refreshTimeStamp = res.count_down_seconds
    end
  end

  local req = pb.CSMallGetMysteryShopItemsReq:New()
  req:Request(fOnGetMysteryShopItems, {bEnableHighFrequency = true})
end

-- Original source @ShopMysteryServer.lua, lines 267-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:DoReqRaffleMysteryShopItems]
ShopMysteryServer.DoReqRaffleMysteryShopItems = function(self, fCallback)
  self._currentShopMysteryState = EMysteryState.Raffling
  local oldState = self._currentShopMysteryState

  local function fOnFetchRaffleMysteryShopItems(res)
    if res.result == 0 then
      if self._currentShopMysteryState == EMysteryState.Raffling then
        if #res.items == 0 then
          self._currentShopMysteryState = EMysteryState.NotRaffled
        end
        self:_InitMysteryShopItems(res.items)
        self.Events.evtMysteryShopItemsRefresh:Invoke(self.curMysteryShopItems)
        self._currentShopMysteryState = EMysteryState.Raffled
      end
    elseif res.result == Err.MallMysteryShopHasBeenRaffled then
      logerror("ShopMysteryServer:DoReqRaffleMysteryShopItems MallMysteryShopHasBeenRaffled")
      self._currentShopMysteryState = EMysteryState.Raffled
      self:FetchMysteryData()
    else
      logerror("ShopMysteryServer:DoReqRaffleMysteryShopItems res.result = ", res.result)
      self._currentShopMysteryState = EMysteryState.NotRaffled
      self.Events.evtMysteryShopItemsRefresh:Invoke({})
    end
    if oldState ~= self._currentShopMysteryState then
      self.Events.evtMysteryRaffleStateChange:Invoke(self._currentShopMysteryState)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSMallMysteryShopRaffleReq:New()
  req:Request(fOnFetchRaffleMysteryShopItems)
end

-- Original source @ShopMysteryServer.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:FreshMysteryShopItems]
ShopMysteryServer.FreshMysteryShopItems = function(self)
  self.Events.evtMysteryShopItemsRefresh:Invoke(self.curMysteryShopItems)
end

-- Original source @ShopMysteryServer.lua, lines 304-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:_InitMysteryShopItems]
ShopMysteryServer.InitMysteryShopItems = function(self, props)
  self.curMysteryShopItems = {}
  if 0 < #props then
    for _, prop in pairs(props) do
      local mysteryShopItem = ShopMysteryItemStruct:NewIns(prop)
      table.insert(self.curMysteryShopItems, mysteryShopItem)
    end
  end
end

-- Original source @ShopMysteryServer.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:GetMysteryState]
ShopMysteryServer.GetMysteryState = function(self)
  return self._currentShopMysteryState
end

-- Original source @ShopMysteryServer.lua, lines 319-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopMysteryServer][string:GetHasGreatEarn]
ShopMysteryServer.GetHasGreatEarn = function(self)
  if self.curMysteryShopItems then
    for index, shopItem in ipairs(self.curMysteryShopItems) do
      if shopItem.isGreatEarn then
        return true
      end
    end
  end
  return false
end

return ShopMysteryServer
