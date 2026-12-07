-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.StoreStruct.StoreItemStruct
-- Debug source: @StoreItemStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/StoreStruct/StoreItemStruct.lua
-- Native chunk: module_bytecode/000110_StoreItemStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local StoreItemStruct = class("StoreItemStruct", LuaObject)

function StoreItemStruct:Ctor(serverInfo, clientInfo)
  self:RefreshServerInfo(serverInfo)
  self:InitClientInfo(clientInfo)
end

function StoreItemStruct:InitClientInfo(clientInfo)
  if clientInfo == nil then
    logerror("[StoreItemStruct] InitClientInfo clientInfo is nil:", self.storeItemId)
    return
  end
  self.name = clientInfo.Name or ""
  self.nameSort = clientInfo.NameSort or 0
  self.titleName = clientInfo.TitleName or ""
  self.imgPath = clientInfo.ImgPath or ""
  self.mainTabId = clientInfo.MainTabId
  self.subTabId = clientInfo.SubTabId
  self.avatarId = clientInfo.AvatarId
  self.bAvatarWithSuit = clientInfo.bAvatarWithSuit
  self.baseItemId = clientInfo.BaseItemId
  self.bpTechTips = clientInfo.BpTechTips or ""
  self.dyeTips = clientInfo.DyeTips or ""
  self.designerStory = clientInfo.DesignerStory or ""
  self.desc = clientInfo.Desc or ""
  self.boxDesc = clientInfo.BoxDescText or ""
  self.onceLimitNum = clientInfo.OnceLimitNum or 0
end

function StoreItemStruct:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("[StoreItemStruct] RefreshServerInfo serverInfo is nil")
    return
  end
  self.storeItemId = serverInfo.shop_id
  self.itemId = serverInfo.goods_id
  self.begin_time = serverInfo.active_begin_time
  self.end_time = serverInfo.active_end_time
  self.payment_list = serverInfo.payment_list
  self.inventory_type_list = serverInfo.inventory_type_list
  self.batch_item_list = serverInfo.batch_item_list
  self.limit_type = serverInfo.limit_type
  self.limit_num = serverInfo.limit_num
  self.bBought = false
  self.bought_num = 0
  self.bFreePick = serverInfo.free_pick
end

function StoreItemStruct:RefreshServerRecordInfo(recordInfo)
  if recordInfo == nil then
    logerror("[StoreItemStruct] RefreshServerRecordInfo recordInfo is nil")
    return
  end
  self.bought_time = recordInfo.bought_time or 0
  self.bought_num = recordInfo.bought_num or 0
  self.bBought = false
end

function StoreItemStruct:MarkBuyRecord()
  self.bBought = true
end

function StoreItemStruct:GetDefaultPayment()
  if self.payment_list ~= nil then
    return self.payment_list[1]
  end
  return nil
end

function StoreItemStruct:GetPaymentByIndex(index)
  if self.payment_list ~= nil and self.payment_list[index] ~= nil then
    return self.payment_list[index]
  end
  return nil
end

function StoreItemStruct:GetPrice()
  local price = 0
  local currencyItemId = 0
  local payment = self:GetDefaultPayment()
  if payment ~= nil then
    local time = TimeUtil.GetCurrentTime()
    local enable_discount = payment.enable_discount and time >= payment.discount_begin_time and time < payment.discount_end_time
    price = 0
    if enable_discount then
      price = payment.discount_price
    else
      price = payment.price
    end
    currencyItemId = payment.item
  end
  if self.batch_item_list ~= nil then
    for index, item in pairs(self.batch_item_list) do
      local itemData = Server.StoreServer:GetStoreItemByItemId(item.id)
      if itemData ~= nil and itemData:IsOwn() then
        local itemPrice = item.price or 0
        price = price - itemPrice
      end
    end
  end
  return price, currencyItemId
end

function StoreItemStruct:GetOwnList()
  local ownList = {}
  if self.batch_item_list ~= nil then
    for index, item in pairs(self.batch_item_list) do
      local itemData = Server.StoreServer:GetStoreItemByItemId(item.id)
      if itemData ~= nil and itemData:IsOwn() then
        table.insert(ownList, item.id)
      end
    end
  end
  return ownList
end

function StoreItemStruct:IsOwn()
  if self.mainTabId == EStoreMainTab.Hero then
    return Server.HeroServer:IsCanUseHero(self.itemId)
  elseif self.mainTabId == EStoreMainTab.Gun and self.subTabId ~= EStoreSpecialSubTab.GunTheme then
    return Server.CollectionServer:IsOwnedWeaponSkin(self.itemId)
  end
  local bOwn = true
  if self.batch_item_list ~= nil and #self.batch_item_list > 0 then
    for index, item in pairs(self.batch_item_list) do
      local itemData = Server.StoreServer:GetStoreItemByItemId(item.id)
      if itemData ~= nil and itemData:IsOwn() then
      else
        return false
      end
    end
  else
    bOwn = self.bBought
  end
  return bOwn
end

function StoreItemStruct:IsLimit()
  if self.mainTabId == EStoreMainTab.Hero or self.mainTabId == EStoreMainTab.Gun then
    return false
  end
  if self.limit_type == 0 then
    return false
  end
  local bought_num = self.bought_num or 0
  local limit_num = self.limit_num or 0
  return bought_num >= limit_num
end

function StoreItemStruct:GetLimitBuyNum()
  if self.mainTabId == EStoreMainTab.Hero or self.mainTabId == EStoreMainTab.Gun then
    return 0, 0
  end
  if self.limit_type == 0 then
    return 0, 0
  end
  local bought_num = self.bought_num or 0
  local limit_num = self.limit_num or 0
  local remain_num = limit_num - bought_num
  return limit_num, remain_num
end

function StoreItemStruct:CheckWillExceedMaxStacksNum(payment_idx)
  payment_idx = setdefault(payment_idx, 1)
  local payment = self:GetPaymentByIndex(payment_idx)
  if payment ~= nil then
    local buyNum = setdefault(payment.num, 0)
    if self.inventory_type_list ~= nil then
      local limitNum = Server.InventoryServer:GetMaxStacksNumById(self.itemId)
      if limitNum == 0 then
        return false
      end
      for _, inventory_type in pairs(self.inventory_type_list) do
        if inventory_type == 1 then
          local ownNum = Server.InventoryServer:GetItemNumById(self.itemId, ESlotGroup.Player)
          if limitNum < ownNum + buyNum then
            return true
          end
        elseif inventory_type == 2 then
          local ownNum = Server.InventoryServer:GetItemNumById(self.itemId, ESlotGroup.MPApply)
          if limitNum < ownNum + buyNum then
            return true
          end
        elseif inventory_type == 3 then
          local prop = Server.CollectionServer:GetCollectionPropById(self.itemId)
          if prop and prop.num and limitNum < prop.num + buyNum then
            return true
          end
        elseif inventory_type == 5 then
          return Server.HeroServer:IsCanUseHero(self.itemId)
        end
      end
    end
  else
    logerror("[StoreItemStruct] CheckExceedMaxStacksNum payment is nil")
  end
  return false
end

return StoreItemStruct
