-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ShopStationServer
-- Debug sources: @ShopStationServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopStationServer = {}

-- Original source @ShopStationServer.lua, lines 29-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:Ctor]
ShopStationServer.Ctor = function(self)
  self._bpShopStation = nil
  self._shopStationItemList = {}
  self._lastBuyRequest = nil
  self._incrementWeight = 0
end

-- Original source @ShopStationServer.lua, lines 37-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:OnInitServer]
ShopStationServer.OnInitServer = function(self)
  self.Events = {
    evtPostClientNotifyBuyResult = LuaEvent:NewIns("ShopStationServer.evtPostClientNotifyBuyResult"),
    evtClientHighlightNoEnoughSpace = LuaEvent:NewIns("ShopStationServer.evtClientHighlightNoEnoughSpace"),
    evtClientPreviewPlundering = LuaEvent:NewIns("ShopStationServer.evtClientPreviewPlundering"),
    evtShopStationItemMove = LuaEvent:NewIns("ShopStationServer.evtShopStationItemMove")
  }
  local gameInst = GetGameInstance()
  UDFMGameplayGlobalDelegates.Get(gameInst).OnClientNotifyBuyResult:Add(self._OnClientNotifyBuyResult, self)
end

-- Original source @ShopStationServer.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:OnDestroyServer]
ShopStationServer.OnDestroyServer = function(self)
  local gameInst = GetGameInstance()
  UDFMGameplayGlobalDelegates.Get(gameInst).OnClientNotifyBuyResult:Remove(self._OnClientNotifyBuyResult, self)
end

-- Original source @ShopStationServer.lua, lines 58-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:InitByShopStation]
ShopStationServer.InitByShopStation = function(self, bpShopStation)
  self._bpShopStation = bpShopStation
  self._incrementWeight = 0
  self:_InitBuyListData()
  self:_InitPreviewSlotGroup()
end

-- Original source @ShopStationServer.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:GetShopStationItemList]
ShopStationServer.GetShopStationItemList = function(self)
  return self._shopStationItemList
end

-- Original source @ShopStationServer.lua, lines 70-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:GetShopStationItemByID]
ShopStationServer.GetShopStationItemByID = function(self, id)
  for _, shopStationItem in ipairs(self._shopStationItemList) do
    if id == shopStationItem.id then
      return shopStationItem
    end
  end
  return nil
end

-- Original source @ShopStationServer.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:GetCurrentShopStation]
ShopStationServer.GetCurrentShopStation = function(self)
  return self._bpShopStation
end

-- Original source @ShopStationServer.lua, lines 84-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:IncreByNum]
ShopStationServer.IncreByNum = function(self, id, num)
  num = 1
  local data = self:GetShopStationItemByID(id)
  if not data then
    return false
  end
  local playerUin = Facade.GameFlowManager:GetPlayerUin()
  local availableBuyNum = self._bpShopStation:GetAvailableBuyNum(data.id, playerUin)
  local targetNum = data.curSelectNum + num
  if availableBuyNum ~= -1 and availableBuyNum < targetNum then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ShopStation_ReachLimit)
    return false
  end
  local curAllocLocNum = #data.curAllocLoc
  local maxStackNum = data.refItem.maxStackCount
  local stack = math.ceil(targetNum / maxStackNum)
  local lastItemNum = targetNum - (stack - 1) * maxStackNum
  if curAllocLocNum < stack then
    local targetSlot = Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer, ESlotGroup.ShopStationPreview)
    local previewItem = ItemBase:NewIns(data.itemId, lastItemNum)
    local loc = targetSlot:TryFindLocationForItem(previewItem)
    if loc then
      targetSlot:AddItem(previewItem)
      targetSlot:SetItemPosFromLoc(previewItem, loc)
      Server.LootingServer:MarkItemDirty(previewItem.gid)
      table.insert(data.curAllocLoc, loc)
      table.insert(data.previewItems, previewItem)
      self._incrementWeight = self._incrementWeight + previewItem.weight
      local itemMoveInfo = {
        item = previewItem,
        OldLoc = nil,
        NewLoc = loc,
        bInternalMove = false,
        Reason = PropChangeType.Add
      }
      Server.LootingServer:AddPendingItemMoveEvent(itemMoveInfo)
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ShopStation_NoEnoughSpace)
      self.Events.evtClientHighlightNoEnoughSpace:Invoke()
      return false
    end
  else
    local lastPreviewItem = data.previewItems[#data.previewItems]
    lastPreviewItem.num = lastItemNum
    Server.LootingServer:MarkItemDirty(lastPreviewItem.gid)
    self._incrementWeight = self._incrementWeight + lastPreviewItem.weight
    local loc = lastPreviewItem.InSlot:GetItemLocation(lastPreviewItem)
    local itemMoveInfo = {
      item = lastPreviewItem,
      OldLoc = loc,
      NewLoc = loc,
      bInternalMove = false,
      Reason = PropChangeType.Modify
    }
    Server.LootingServer:AddPendingItemMoveEvent(itemMoveInfo)
  end
  data.curSelectNum = data.curSelectNum + num
  self.Events.evtShopStationItemMove:Invoke(self._incrementWeight)
  return true
end

-- Original source @ShopStationServer.lua, lines 166-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:DecreByNum]
ShopStationServer.DecreByNum = function(self, id, num)
  num = 1
  local data = self:GetShopStationItemByID(id)
  if not data then
    return false
  end
  if data.curSelectNum <= 0 then
    return false
  end
  local targetNum = data.curSelectNum - num
  local curAllocLocNum = #data.curAllocLoc
  local maxStackNum = data.refItem.maxStackCount
  local stack = math.ceil(targetNum / maxStackNum)
  local lastItemNum = targetNum - (stack - 1) * maxStackNum
  if curAllocLocNum > stack then
    local targetSlot = Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer, ESlotGroup.ShopStationPreview)
    local lastPreviewItem = data.previewItems[#data.previewItems]
    data.previewItems[#data.previewItems] = nil
    local lastPreviewLoc = data.curAllocLoc[#data.curAllocLoc]
    data.curAllocLoc[#data.curAllocLoc] = nil
    self._incrementWeight = self._incrementWeight - lastPreviewItem.weight
    targetSlot:RemoveItem(lastPreviewItem)
    Server.LootingServer:MarkItemDirty(lastPreviewItem.gid)
    local itemMoveInfo = {
      item = lastPreviewItem,
      OldLoc = lastPreviewLoc,
      NewLoc = nil,
      bInternalMove = false,
      Reason = PropChangeType.Del
    }
    Server.LootingServer:AddPendingItemMoveEvent(itemMoveInfo)
  else
    local lastPreviewItem = data.previewItems[#data.previewItems]
    lastPreviewItem.num = lastItemNum
    Server.LootingServer:MarkItemDirty(lastPreviewItem.gid)
    self._incrementWeight = self._incrementWeight - lastPreviewItem.weight
    local loc = lastPreviewItem.InSlot:GetItemLocation(lastPreviewItem)
    local itemMoveInfo = {
      item = lastPreviewItem,
      OldLoc = loc,
      NewLoc = loc,
      bInternalMove = false,
      Reason = PropChangeType.Modify
    }
    Server.LootingServer:AddPendingItemMoveEvent(itemMoveInfo)
  end
  data.curSelectNum = targetNum
  self.Events.evtShopStationItemMove:Invoke(self._incrementWeight)
  return true
end

-- Original source @ShopStationServer.lua, lines 234-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:ProcessBuyRequest]
ShopStationServer.ProcessBuyRequest = function(self)
  local character = Facade.GameFlowManager:GetCharacter()
  local comp = character.CurrencyInGameComponent
  if not comp or not self._bpShopStation then
    return false
  end
  if self._lastBuyRequest then
    return false
  end
  local request = FPlayerPurchaseInfo()
  request.PlayerUin = Facade.GameFlowManager:GetPlayerUin()
  local itemArr = request.PurchaseItemInfoArr
  itemArr:Clear()
  for _, data in ipairs(self._shopStationItemList) do
    if data.curSelectNum > 0 then
      local purchaseItemInfo = FPurchaseItemInfo()
      purchaseItemInfo.ID = data.id
      purchaseItemInfo.ItemId = tostring(data.itemId)
      purchaseItemInfo.Num = data.curSelectNum
      local locArr = purchaseItemInfo.TargetLocations
      locArr:Clear()
      for _, allocLoc in ipairs(data.curAllocLoc) do
        local attachLoc = FItemAttachLocation()
        attachLoc.Pos = allocLoc.ItemSlot.SlotType
        attachLoc.X = allocLoc.X
        attachLoc.Y = allocLoc.Y
        attachLoc.bRotated = allocLoc.bRotated
        attachLoc.Index = allocLoc.SubIndex
        locArr:Add(attachLoc)
      end
      purchaseItemInfo.TargetLocations = locArr
      itemArr:Add(purchaseItemInfo)
    end
  end
  request.PurchaseItemInfoArr = itemArr
  comp:ServerBuyShopStationItem(self._bpShopStation, request)
  self._lastBuyRequest = request
  return true
end

-- Original source @ShopStationServer.lua, lines 281-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:PlunderFromDeadbody]
ShopStationServer.PlunderFromDeadbody = function(self)
  local character = Facade.GameFlowManager:GetCharacter()
  local comp = character.CurrencyInGameComponent
  if not comp then
    return false
  end
  local curDeadbody = Server.LootingServer:GetCurrentInteractingBox()
  if not curDeadbody then
    return false
  end
  local currency = curDeadbody:GetDeadbodyCurrency()
  if currency <= 0 then
    return false
  end
  comp:ServerPlunderFromDeadbody(curDeadbody)
  comp.CurrencyInGame = comp.CurrencyInGame + currency
  curDeadbody.DeadbodyCurrency = 0
  self.Events.evtClientPreviewPlundering:Invoke()
end

-- Original source @ShopStationServer.lua, lines 308-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:CheckItemIsBuyPreview]
ShopStationServer.CheckItemIsBuyPreview = function(self, item)
  for _, shopStationItem in ipairs(self._shopStationItemList) do
    if table.contains(shopStationItem.previewItems, item) then
      return true
    end
  end
  return false
end

-- Original source @ShopStationServer.lua, lines 321-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:_InitBuyListData]
ShopStationServer.InitBuyListData = function(self)
  if not self._bpShopStation then
    return
  end
  self._shopStationItemList = {}
  local IDArray = self._bpShopStation.SellingIDArray
  local shopStationTable = Facade.TableManager:GetTable("ShopStationItemConfigTable")
  for _, id in ipairs(IDArray) do
    local config = shopStationTable[id]
    if config then
      local itemId = tonumber(config.ItemId)
      local fakeItem = ItemBase:NewIns(itemId)
      local shopStationItem = {
        id = id,
        itemId = itemId,
        config = config,
        refItem = fakeItem,
        previewItems = {},
        curSelectNum = 0,
        curAllocLoc = {}
      }
      table.insert(self._shopStationItemList, shopStationItem)
    end
  end
end

-- Original source @ShopStationServer.lua, lines 350-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:_InitPreviewSlotGroup]
ShopStationServer.InitPreviewSlotGroup = function(self)
  for _, slotType in ipairs(PREVIEW_SLOT_TYPES) do
    local previewSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.ShopStationPreview)
    previewSlot:ClearItems()
    local originSlot = Server.InventoryServer:GetSlot(slotType)
    previewSlot:ManualySetSlotSize(originSlot.Length, originSlot.Width)
    local allItems = originSlot:GetItems()
    for _, item in ipairs(allItems) do
      local newItem = ItemBase:New(item.id, item.num)
      local rawCppInfo = item:GetRawCppInfo()
      newItem:SetRawCppInfo(rawCppInfo)
      newItem:AddToSlot(previewSlot, false)
      previewSlot:SetItemPosFromCppItemLocation(newItem, rawCppInfo.ItemSpaceLocation)
    end
  end
end

-- Original source @ShopStationServer.lua, lines 369-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopStationServer][string:_CollectPreviewSimulationMoves]
ShopStationServer.CollectPreviewSimulationMoves = function(self)
  local ret = {}
  for _, slotType in ipairs(PREVIEW_SLOT_TYPES) do
    local previewSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.ShopStationPreview)
    local allItems = previewSlot:GetItems()
    for _, item in ipairs(allItems) do
      if self:CheckItemIsBuyPreview(item) then
        local loc = previewSlot:GetItemLocation(item)
        local itemMoveInfo = {
          item = item,
          OldLoc = loc,
          NewLoc = loc,
          bInternalMove = false,
          Reason = PropChangeType.Modify
        }
        table.insert(ret, itemMoveInfo)
      end
    end
  end
  return ret
end

return ShopStationServer
