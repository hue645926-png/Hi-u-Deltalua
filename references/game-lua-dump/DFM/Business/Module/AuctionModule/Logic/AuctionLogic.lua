-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.AuctionModule.Logic.AuctionLogic
-- Debug sources: @AuctionLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AuctionLogic = {}

-- Original source @AuctionLogic.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:_BatchBuyGoodPromiseAllProcess].<upvalue:log>
AuctionLogic.BatchBuyGoodPromiseAllProcess = function(...)
  print("Lzw", "[AuctionLogic]", ...)
end

-- Original source @AuctionLogic.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:AddListeners]
AuctionLogic.AddListeners = function()
  Server.AuctionServer.Events.evtBatchBuyGoodPromiseAllProcess:AddListener(AuctionLogic._BatchBuyGoodPromiseAllProcess)
  Server.GunsmithServer.Events.evtSplitSaleWeaponPostProcess:AddListener(AuctionLogic.SplitSaleWeaponPostProcess)
  Server.AuctionServer.Events.evtGenCollectionList:AddListener(AuctionLogic._GenCollectionList)
  Server.InventoryServer.Events.evtItemMarkStatusChanged:AddListener(AuctionLogic._GenCollectionList)
  Server.InventoryServer.Events.evtItemMove:AddListener(AuctionLogic.OnItemMove)
end

-- Original source @AuctionLogic.lua, lines 29-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:RemoveListeners]
AuctionLogic.RemoveListeners = function()
  if Server.AuctionServer then
    Server.AuctionServer.Events.evtBatchBuyGoodPromiseAllProcess:RemoveListener(AuctionLogic._BatchBuyGoodPromiseAllProcess)
    Server.GunsmithServer.Events.evtSplitSaleWeaponPostProcess:RemoveListener(AuctionLogic.SplitSaleWeaponPostProcess)
    Server.AuctionServer.Events.evtGenCollectionList:RemoveListener(AuctionLogic._GenCollectionList)
  end
  if Server.InventoryServer then
    Server.InventoryServer.Events.evtItemMarkStatusChanged:RemoveListener(AuctionLogic._GenCollectionList)
    Server.InventoryServer.Events.evtItemMove:RemoveListener(AuctionLogic.OnItemMove)
  end
end

-- Original source @AuctionLogic.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:_OnDeviceUpgradeEvent]
AuctionLogic.OnDeviceUpgradeEvent = function(deviceIds)
  if table.contains(deviceIds, 1001) then
    Server.AuctionServer:FetchPlayerInfo()
  end
end

-- Original source @AuctionLogic.lua, lines 53-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:DoBuyGoodProcess]
AuctionLogic.DoBuyGoodProcess = function(propInfo, buyNum, equipPos)
  loginfo("AuctionLogic.DoBuyGoodProcess")
  local totalPrice = propInfo.price * buyNum
  local currencyClientType = MapCurrencyId2ClientType[propInfo.price_currency]
  local playerMoney = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
  if totalPrice > playerMoney then
    ShopHelperTool.ShowNotEnoughTipByCurrencyId(propInfo.price_currency)
    return
  end
  Server.AuctionServer:DoBuyGoodReq(propInfo, buyNum, equipPos)
end

-- Original source @AuctionLogic.lua, lines 73-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:DoMultiPriceBuyProcess]
AuctionLogic.DoMultiPriceBuyProcess = function(itemId, buyNum, preProps, preTotalPrice, fCallback)
  loginfo("AuctionLogic.DoMultiPriceBuyProcess")
  if not buyNum or buyNum and buyNum <= 0 then
    return
  end
  Server.AuctionServer:DoMultiPriceBuyReq(preProps, buyNum, preProps, preTotalPrice, fCallback)
end

-- Original source @AuctionLogic.lua, lines 172-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:checkSaleListToBuy]
AuctionLogic.checkSaleListToBuy = function(saleList, buyNum)
  if saleList and buyNum then
    local props = {}
    local numInProps = 0
    local saleListsNum = 0
    local totalPrice = 0
    for index, value in ipairs(saleList) do
      numInProps = numInProps + value.prop.num
      saleListsNum = saleListsNum + 1
      if buyNum <= numInProps then
        local data = {}
        data[1] = value
        data[2] = buyNum - numInProps + value.prop.num
        props[index] = data
        totalPrice = totalPrice + value.price * (buyNum - numInProps + value.prop.num)
        break
      else
        local data = {}
        data[1] = value
        data[2] = value.prop.num
        props[index] = data
        totalPrice = totalPrice + value.price * value.prop.num
      end
    end
    return props, totalPrice
  end
end

-- Original source @AuctionLogic.lua, lines 204-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:DoBatchBuyGoodReq]
AuctionLogic.DoBatchBuyGoodReq = function(itemList)
  if table.isempty(itemList) then
    return
  end
  local propIds = table.keys(itemList)
  Module.Auction.Field:SetBatchBuyList(itemList)

  local function fDoBatchBuyGoodReq()
    local props = {}
    local originalSaleListInfo = Module.Auction.Field:GetOriginalSaleListInfo()
    if originalSaleListInfo then
      for itemId, neednum in pairs(itemList) do
        local Sale = table.find(originalSaleListInfo, function(data, _)
          return data[1] == itemId
        end)
        if Sale then
          for _, propInfo in pairs(Sale[2].props) do
            table.insert(props, propInfo)
          end
        end
      end
      Server.AuctionServer:DoBatchBuyGoodReq(props, propIds)
    end
  end

  Server.AuctionServer:FetchSaleListBatch(propIds, fDoBatchBuyGoodReq)
end

-- Original source @AuctionLogic.lua, lines 236-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:DoSellGoodProcess]
AuctionLogic.DoSellGoodProcess = function(target, num, price, sellFee, managementFee, durationIndex, portion, currencyId)
  loginfo("AuctionLogic.DoSellGoodProcess")
  local props = {}
  local remainNum = num
  local weaponFeature = target:GetFeature(EFeatureType.Weapon)
  local equipmentFeature = target:GetFeature(EFeatureType.Equipment)
  local batchItems = {}
  if weaponFeature and weaponFeature:IsWeapon() then
    batchItems = {target}
  elseif equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    batchItems = Server.AuctionServer:GetSameArmorItems(target)
  else
    batchItems = Server.AuctionServer:GetSameTypeItems(target)
  end
  for _, item in ipairs(batchItems) do
    local propInfo = clone(item:GetRawPropInfo())
    if not propInfo then
      return false
    end
    if remainNum < item.num then
      propInfo.num = remainNum
    end
    table.insert(props, propInfo)
    remainNum = remainNum - propInfo.num
    if remainNum == 0 then
      break
    end
  end
  local currencyClientType = MapCurrencyId2ClientType[currencyId]
  local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
  if currencyNum and managementFee and managementFee > currencyNum then
    ShopHelperTool.ConfirmExchangeBankNote(managementFee - currencyNum)
    return false
  end
  Server.AuctionServer:DoSellGoodReq(props, currencyId, price, sellFee, managementFee, durationIndex, portion)
  return true
end

-- Original source @AuctionLogic.lua, lines 287-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:DoSplitSellWeaponProcess]
AuctionLogic.DoSplitSellWeaponProcess = function(item, partInfos)
  local socketGUIDMap = {}
  loginfo("AuctionLogic.DoSplitSellWeaponProcess")
  local bAuctionUnlock = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionSell)
  if not bAuctionUnlock then
    Module.CommonTips:ShowSimpleTip(ServerTipCode.AuctionSellLocked)
    return
  end
  local saleInfo = Server.AuctionServer:GetPropSaleInfo(item.id)
  local currencyClientType = MapCurrencyId2ClientType[saleInfo.guide_currency]
  local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
  local totalManagementFee = 0
  for _, partInfo in ipairs(partInfos) do
    totalManagementFee = totalManagementFee + partInfo.insurance_fee
  end
  if currencyNum and totalManagementFee and currencyNum < totalManagementFee then
    ShopHelperTool.ConfirmExchangeBankNote(totalManagementFee - currencyNum)
    return false
  end
  local rootPropInfo = clone(item:GetRawPropInfo())
  local weapDesc = WeaponAssemblyTool.PropInfo_To_Desc(rootPropInfo)
  local removeSocketGUIDs = {}
  local bSplitAll = false
  for _, partInfo in ipairs(partInfos) do
    local itemMainType = ItemHelperTool.GetMainTypeById(partInfo.id)
    if itemMainType and itemMainType == EItemType.Weapon then
      bSplitAll = true
      break
    end
  end
  if bSplitAll then
    local itemComponents = {}
    Server.AuctionServer:GetComponents(item.components, itemComponents)
    for _, component in ipairs(itemComponents) do
      declare_if_nil(socketGUIDMap, component.prop_data.id, {})
      local socketGUID = AuctionLogic.GetSocketGUID(weapDesc, component.prop_data.id, socketGUIDMap[component.prop_data.id])
      socketGUIDMap[component.prop_data.id][socketGUID] = true
      if socketGUID then
        table.insert(removeSocketGUIDs, socketGUID)
      end
    end
  else
    for _, partInfo in ipairs(partInfos) do
      local sellNum = partInfo.sellNum or 1
      for i = 1, sellNum do
        declare_if_nil(socketGUIDMap, partInfo.id, {})
        local socketGUID = AuctionLogic.GetSocketGUID(weapDesc, partInfo.id, socketGUIDMap[partInfo.id])
        socketGUIDMap[partInfo.id][socketGUID] = true
        if socketGUID then
          table.insert(removeSocketGUIDs, socketGUID)
        end
      end
    end
  end
  if not table.isempty(removeSocketGUIDs) then
    table.sort(removeSocketGUIDs, function(a, b)
      return a < b
    end)
    for _, socketGUID in ipairs(removeSocketGUIDs) do
      UAssembleWeaponDataLibrary.AutoRemoveNodeFromDescWithSocketGUID(weapDesc, socketGUID, false)
    end
  end
  local presetWeaponPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(weapDesc)

  local function fOnResCallback(result, newGun)
    if result ~= 0 then
      Module.Auction.Field:SetSplitSaleInfo()
    end
  end

  Module.Auction.Field:SetSplitSaleInfo(partInfos)
  Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(presetWeaponPropInfo, fOnResCallback, nil, nil, 0, nil, nil, nil, true, nil, UpdateWeaponSource.Auction)
end

-- Original source @AuctionLogic.lua, lines 359-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:SplitSaleWeaponPostProcess]
AuctionLogic.SplitSaleWeaponPostProcess = function(res, newGun)
  loginfo("AuctionLogic.SplitSaleWeaponPostProcess")
  if res.result == 0 then
    local partInfos = Module.Auction.Field:GetSplitSaleInfo()
    if not partInfos then
      return
    end
    for index, partInfo in ipairs(partInfos) do
      local props = {}
      for _, prop in pairs(partInfo.props) do
        local curGid = prop.gid
        local itemMainType = ItemHelperTool.GetMainTypeById(partInfo.id)
        if itemMainType == EItemType.Weapon then
          curGid = newGun.gid
        end
        local playerItems = Server.InventoryServer:GetItemsIterator(ESlotGroup.Player)
        for _, eachItem in playerItems, nil, nil do
          if eachItem.gid == curGid and Server.AuctionServer:CheckPropCanSell(eachItem) then
            local propInfo = clone(eachItem:GetRawPropInfo())
            if propInfo then
              table.insert(props, propInfo)
              break
            else
              logerror("AuctionLogic.SplitSaleWeaponPostProcess No such propInfo in Inventory item id:", eachItem.id, "item gid:", eachItem.gid)
            end
          end
        end
      end
      partInfo.props = props
    end
    Server.AuctionServer:DoBatchSellReq(partInfos)
    Module.Auction.Field:SetSplitSaleInfo()
  end
end

-- Original source @AuctionLogic.lua, lines 395-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetSocketGUID]
AuctionLogic.GetSocketGUID = function(desc, itemId, socketGUIDMap)
  local nodes = desc.WeaponParts
  for _, value in pairs(nodes) do
    local socketGUID = value.SocketGUID
    local itemID = value.ItemId
    if itemID == itemId and not socketGUIDMap[socketGUID] then
      return socketGUID
    end
  end
end

-- Original source @AuctionLogic.lua, lines 406-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:DoReSplitSellWeaponProcess]
AuctionLogic.DoReSplitSellWeaponProcess = function(item, partInfos, order)
  local function fReSplitSellWeaponCallback()
    local realItem = Module.Auction.Field:GetSplitSaleItem()
    
    AuctionLogic.DoSplitSellWeaponProcess(realItem, partInfos)
    Module.Auction.Field:SetSplitSaleItem()
  end

  Server.AuctionServer:DoPullOffGoodReq(order, order.prop.num, fReSplitSellWeaponCallback)
end

-- Original source @AuctionLogic.lua, lines 415-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:OnItemMove]
AuctionLogic.OnItemMove = function(moveItemInfo)
  if moveItemInfo and moveItemInfo.ChangeReason == ePropChangeReason.AuctionPulloff then
    Module.Auction.Field:SetSplitSaleItem(moveItemInfo.item)
  end
end

-- Original source @AuctionLogic.lua, lines 424-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:WeaponBulletRemoveOperation]
AuctionLogic.WeaponBulletRemoveOperation = function(playerWeapon, fCallback)
  local lastCommonds = {}
  if playerWeapon then
    local propInfo = playerWeapon:GetRawPropInfo()
    local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
    if not table.isempty(bullets) then
      for _, bulletPropInfo in ipairs(bullets) do
        local id = bulletPropInfo.id
        local gid = bulletPropInfo.gid
        local operateNum = bulletPropInfo.num
        logwarning(string.format("AuctionLogic.WeaponBulletRemoveOperation 武器卸下子弹 playerWeapon.id = %s, playerWeapon.name= %s , id = %s, operateNum = %s", playerWeapon.id, playerWeapon.name, id, operateNum))
        Module.Gunsmith:AddBulletOperateCmd(lastCommonds, BulletOperateType.eBulletOperate_UnLoad, id, gid, operateNum, playerWeapon.id, playerWeapon.gid)
      end
    end
  end

  local function fCSDepositOperateBulletRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  if not table.isempty(lastCommonds) then
    Server.GunsmithServer:CSDepositOperateBulletReq(lastCommonds, fCSDepositOperateBulletRes, false)
  elseif fCallback then
    fCallback()
  end
end

-- Original source @AuctionLogic.lua, lines 454-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:OffSelfOrder]
AuctionLogic.OffSelfOrder = function(order)
  if order then
    if order.state == OrderState.OrderRacked then
      local itemInfo = ItemConfigTool.GetItemConfigById(order.prop.id)
      local itemName = itemInfo.Name
      local type = ItemHelperTool.GetMainTypeById(order.prop.id)
      if type == EItemType.Weapon then
        local functionId = WeaponAssemblyTool.GetFunctionIdByPresetID(order.prop.id, EArmedForceMode.SOL)
        local functionItem = ItemBase:NewIns(functionId)
        itemName = functionItem.name
      end
      local title = AuctionConfig.Loc.PullOffWindowTitle
      local text = string.format(AuctionConfig.Loc.PullOffWindowText, itemName)
      local cancelTxt = AuctionConfig.Loc.PullOffCancel
      local confirmTxt = AuctionConfig.Loc.PullOffConfirm
      local confirmSound = DFMAudioRes.UIAHOffShelfConfirm
      
      local function confirmHandle(num)
        num = num or 1
        Server.AuctionServer:DoPullOffGoodReq(order, num)
      end
      
      if order.prop.num > 1 then
        Facade.UIManager:AsyncShowUI(UIName2ID.AuctionOffShelfCountableWindow, nil, nil, text, Module.Auction.Config.Loc.TheShelvesNumber, nil, order.prop.num, confirmHandle, nil, cancelTxt, confirmTxt, confirmSound)
      else
        Module.CommonTips:ShowConfirmWindow(text, confirmHandle, nil, cancelTxt, confirmTxt, confirmSound)
      end
      return
    end
    Server.AuctionServer:DoPullOffGoodReq(order, order.prop.num)
  end
end

-- Original source @AuctionLogic.lua, lines 489-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetSearchRecords]
AuctionLogic.GetSearchRecords = function()
  loginfo("AuctionLogic.GetSearchRecords")
  return Facade.ConfigManager:GetUserArray(SEARCH_RECORDS_KEY, {})
end

-- Original source @AuctionLogic.lua, lines 494-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:RemoveSearchRecord]
AuctionLogic.RemoveSearchRecord = function(propId)
  loginfo("AuctionLogic.RemoveSearchRecord")
  local tmpRecords = Facade.ConfigManager:GetUserArray(SEARCH_RECORDS_KEY, {})
  table.removebyvalue(tmpRecords, propId)
  Facade.ConfigManager:SetUserArray(SEARCH_RECORDS_KEY, tmpRecords)
  Module.Auction.Config.Events.evtSearchRecordsChanged:Invoke(tmpRecords)
end

-- Original source @AuctionLogic.lua, lines 502-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:AddSearchRecord]
AuctionLogic.AddSearchRecord = function(propId)
  loginfo("AuctionLogic.AddSearchRecord")
  local tmpRecords = Facade.ConfigManager:GetUserArray(SEARCH_RECORDS_KEY, {})
  if not table.contains(tmpRecords, propId) then
    table.insert(tmpRecords, 1, propId)
  else
    table.removebyvalue(tmpRecords, propId)
    table.insert(tmpRecords, 1, propId)
  end
  if #tmpRecords > SEARCH_RECORDS_MAX_NUM then
    table.remove(tmpRecords, #tmpRecords)
  end
  Facade.ConfigManager:SetUserArray(SEARCH_RECORDS_KEY, tmpRecords)
  Module.Auction.Config.Events.evtSearchRecordsChanged:Invoke(tmpRecords)
end

-- Original source @AuctionLogic.lua, lines 523-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetInputGuidePrice]
AuctionLogic.GetInputGuidePrice = function(item, saleInfo)
  if not item then
    return 0
  end
  if not saleInfo then
    return 0
  end
  local guidePrice = table.isempty(saleInfo.sale_lists) and saleInfo.guide_price or saleInfo.sale_lists[1].price
  local shopBuyPrice = AuctionLogic.CheckItemPurchasePriceInShop(item.id)
  guidePrice = guidePrice and shopBuyPrice and math.min(shopBuyPrice - 1, guidePrice) or guidePrice
  return guidePrice or 0
end

-- Original source @AuctionLogic.lua, lines 540-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetWeaponGuidePrice]
AuctionLogic.GetWeaponGuidePrice = function(item)
  local sellPrice = 0
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local function GetSellPriceFromPropInfo(propInfo)
      if not propInfo.num then
        loginfo("propInfo num should not be zero, id = ", propInfo.id)
        
        return 0
      end
      local num = math.max(propInfo.num, 1)
      local comTotalSellPrice = Server.AuctionServer:GetSimpleAuctionPrice(propInfo.id) * num
      for _, component in ipairs(propInfo.components) do
        comTotalSellPrice = comTotalSellPrice + GetSellPriceFromPropInfo(component.prop_data)
      end
      return comTotalSellPrice
    end
    
    if item.rawPropInfo then
      sellPrice = sellPrice + GetSellPriceFromPropInfo(item.rawPropInfo)
    elseif item.RawDescObj then
      sellPrice = 0
      for key, part in pairs(item.RawDescObj:GetAllParts()) do
        sellPrice = sellPrice + Server.AuctionServer:GetSimpleAuctionPrice(part.ItemId) * part.Num
      end
    end
  else
    sellPrice = Server.AuctionServer:GetSimpleAuctionPrice(item.id)
  end
  return sellPrice
end

-- Original source @AuctionLogic.lua, lines 576-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetArmorGuidePrice]
AuctionLogic.GetArmorGuidePrice = function(item)
  if not item then
    return 0
  end
  local durabilitylvl = Server.AuctionServer:CheckEquipmentLevel(item)
  local saleInfo = Server.AuctionServer:GetPropSaleInfo(item.id, durabilitylvl)
  if not saleInfo then
    return 0
  end
  local guidePrice = table.isempty(saleInfo.sale_lists) and saleInfo.guide_price or saleInfo.sale_lists[1].price
  local shopBuyPrice = AuctionLogic.CheckItemPurchasePriceInShop(item.id)
  guidePrice = guidePrice and shopBuyPrice and math.min(shopBuyPrice - 1, guidePrice) or guidePrice
  return guidePrice or 0
end

-- Original source @AuctionLogic.lua, lines 597-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:JumpToMainPanelProcess]
AuctionLogic.JumpToMainPanelProcess = function(subViewType)
  Facade.UIManager:AsyncShowUI(UIName2ID.AuctionMainPanel, nil, nil, subViewType)
end

-- Original source @AuctionLogic.lua, lines 605-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:JumpToPagePanelProcess]
AuctionLogic.JumpToPagePanelProcess = function(pageSubId)
  local mapMainId2PageInfoList = Module.Auction.Field:GetPageInfoMap()
  if pageSubId and not table.isempty(mapMainId2PageInfoList) then
    for mainId, pageInfoList in pairs(mapMainId2PageInfoList) do
      if not table.isempty(pageInfoList) then
        for _, pageInfo in ipairs(pageInfoList) do
          if pageInfo.PageSubId == pageSubId then
            Module.Auction.Field:SetMainTabStartIndex(pageInfo.MainPageOrder)
            Module.Auction.Field:SetSubTabStartIndex(pageInfo.SubPageOrder)
            Facade.UIManager:AsyncShowUI(UIName2ID.AuctionMainPanel, nil, nil, EAuctionSubViewType.TypeList)
            return
          end
        end
      end
    end
  end
  Module.CommonTips:ShowSimpleTip(Module.Auction.Config.Loc.NoSuchItemForSale)
  return
end

-- Original source @AuctionLogic.lua, lines 629-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:JumpToRelatedSearchPanelProcess]
AuctionLogic.JumpToRelatedSearchPanelProcess = function(itemId)
  local allMatchItemIds = AuctionLogic.SetRelatedSearchData(itemId) or {}
  if table.isempty(allMatchItemIds) then
    return
  end

  local function onUILoaded(ui)
    if Module.Auction.Field:GetRelatedSearchIds() and not table.isempty(Module.Auction.Field:GetRelatedSearchIds()) then
      Server.AuctionServer:FetchTypeList(Module.Auction.Field:GetRelatedSearchIds(), true)
    end
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.AuctionMainPanel, onUILoaded, nil, subViewType)
end

-- Original source @AuctionLogic.lua, lines 645-698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:JumpToBuyDetailViewProcess]
AuctionLogic.JumpToBuyDetailViewProcess = function(itemId, equipPos, callback, bExternalCall, durabilityLvl)
  bExternalCall = setdefault(bExternalCall, true)
  durabilityLvl = setdefault(durabilityLvl, 0)
  local openUINavIdList = {}
  if itemId then
    local item = ItemBase:NewIns(itemId, 1, 0, false, ESlotGroup.None)
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    local type = ItemHelperTool.GetMainTypeById(item.id)
    
    local function onUILoaded(ui)
      if Server.AuctionServer:CheckIsInSaleList(itemId) then
        local param = {skip = nil, limit = nil}
        Server.AuctionServer:FetchSaleList(itemId, param)
      else
        ui:Init()
      end
      if bExternalCall then
        LogAnalysisTool.DoSendAuctionEnterCountFlowLog()
      end
    end
    
    if weaponFeature and weaponFeature:IsWeapon() and type ~= EItemType.Weapon and not bExternalCall then
      Facade.UIManager:AsyncShowUI(UIName2ID.SaleListViewWeapon, onUILoaded, nil, Module.Auction.Config.ESaleType.Weapon, item, equipPos, callback, durabilityLvl)
      table.insert(openUINavIdList, UIName2ID.SaleListViewWeapon)
    elseif equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
      if durabilityLvl == 0 then
        durabilityLvl = 1
      end
      Facade.UIManager:AsyncShowUI(UIName2ID.SaleListViewArmor, onUILoaded, nil, Module.Auction.Config.ESaleType.Armor, item, equipPos, callback, durabilityLvl)
      table.insert(openUINavIdList, UIName2ID.SaleListViewArmor)
    else
      if weaponFeature and weaponFeature:IsWeapon() and type ~= EItemType.Weapon and bExternalCall then
        item = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(itemId)
      end
      Facade.UIManager:AsyncShowUI(UIName2ID.SaleListViewOther, onUILoaded, nil, Module.Auction.Config.ESaleType.Other, item, equipPos, callback, durabilityLvl)
      table.insert(openUINavIdList, UIName2ID.SaleListViewOther)
    end
  else
    Module.Auction:ShowMainPanel()
    table.insert(openUINavIdList, UIName2ID.AuctionMainPanel)
  end
  return openUINavIdList
end

-- Original source @AuctionLogic.lua, lines 703-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:OpenSellPopViewProcess]
AuctionLogic.OpenSellPopViewProcess = function(item)
  if item then
    if Server.AuctionServer:GetPropSaleInfo(item.id) then
      LogAnalysisTool.DoSendAuctionPlayerSearchPropFlowLog(item.id)
      local weaponFeature = item:GetFeature(EFeatureType.Weapon)
      local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
      local durabilityLvl = Server.AuctionServer:CheckEquipmentLevel(item)
      
      local function onUILoadedNonPresetWeapon(ui)
        Server.BlackSiteServer:BlackSiteGetAuctionTaxDiscountReq()
        ui:Init(item)
        local fetchCallback = CreateCallBack(function(ui, saleInfos)
          loginfo("AuctionLogic.OpenSellPopViewProcess onUILoadedNonPresetWeapon fetchCallback")
          ui:InitBySaleInfos(saleInfos)
        end, ui)
        local propIds = AuctionLogic.GetWeaponAllPartsIds(item)
        local itemBase = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(item.id)
        if #propIds == 1 then
          if itemBase and itemBase.id then
            Server.AuctionServer:FetchSaleList(itemBase.id, nil, fetchCallback)
          end
        elseif not table.isempty(propIds) then
          if itemBase and itemBase.id then
            table.insert(propIds, itemBase.id)
          end
          Server.AuctionServer:FetchSaleListBatch(propIds, fetchCallback)
        end
      end
      
      local function onUILoadedCommon(ui)
        Server.BlackSiteServer:BlackSiteGetAuctionTaxDiscountReq()
        ui:Init()
        local fetchCallback = CreateCallBack(function(ui, saleInfos)
          loginfo("AuctionLogic.OpenSellPopViewProcess onUILoadedCommon fetchCallback")
          ui:Init(saleInfos)
        end, ui)
        if weaponFeature and weaponFeature:IsWeapon() and AuctionLogic.JudgeItemTypeIsWeapon(item) then
          local presetId = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(item.id)
          Server.AuctionServer:FetchSaleList(presetId, nil, fetchCallback)
        else
          Server.AuctionServer:FetchSaleList(item.id, nil, fetchCallback)
        end
      end
      
      Timer.DelayCall(0, function()
        if weaponFeature and weaponFeature:IsWeapon() and not AuctionLogic.JudgeItemTypeIsWeapon(item) then
          Facade.UIManager:AsyncShowUI(UIName2ID.ShelveWindowWeapon, onUILoadedNonPresetWeapon, nil, Module.Auction.Config.ESaleType.Weapon)
        elseif equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
          Facade.UIManager:AsyncShowUI(UIName2ID.SaleListWindowSell, onUILoadedCommon, nil, Module.Auction.Config.ESaleListWindowType.Sell, Module.Auction.Config.ESaleType.Armor, item, nil, nil, durabilityLvl)
        else
          Facade.UIManager:AsyncShowUI(UIName2ID.SaleListWindowSell, onUILoadedCommon, nil, Module.Auction.Config.ESaleListWindowType.Sell, Module.Auction.Config.ESaleType.Other, item, nil, nil, durabilityLvl)
        end
      end)
    else
      logerror("AuctionLogic.OpenSellPopViewProcess PropSaleInfo is nil")
    end
  end
end

-- Original source @AuctionLogic.lua, lines 775-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:OpenResellPopViewProcess]
AuctionLogic.OpenResellPopViewProcess = function(item, onUILoaded, onUILoadedCommon)
  LogAnalysisTool.DoSendAuctionPlayerSearchPropFlowLog(item.id)
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local durabilityLvl = Server.AuctionServer:CheckEquipmentLevel(item)
  if weaponFeature and weaponFeature:IsWeapon() and not AuctionLogic.JudgeItemTypeIsWeapon(item) then
    Facade.UIManager:AsyncShowUI(UIName2ID.ShelveWindowWeapon, onUILoaded, nil, Module.Auction.Config.ESaleType.Weapon)
  elseif equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    Facade.UIManager:AsyncShowUI(UIName2ID.SaleListWindowSell, onUILoadedCommon, nil, Module.Auction.Config.ESaleListWindowType.Resell, Module.Auction.Config.ESaleType.Armor, item, nil, nil, durabilityLvl)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.SaleListWindowSell, onUILoadedCommon, nil, Module.Auction.Config.ESaleListWindowType.Resell, Module.Auction.Config.ESaleType.Other, item, nil, nil, durabilityLvl)
  end
end

-- Original source @AuctionLogic.lua, lines 801-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:OpenViewOrderPopProcess]
AuctionLogic.OpenViewOrderPopProcess = function(item, onUILoaded)
  if item then
    if Server.AuctionServer:GetPropSaleInfo(item.id) then
      local weaponFeature = item:GetFeature(EFeatureType.Weapon)
      local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
      local durabilityLvl = Server.AuctionServer:CheckEquipmentLevel(item)
      LogAnalysisTool.DoSendAuctionPlayerSearchPropFlowLog(item.id)
      if weaponFeature and weaponFeature:IsWeapon() and not AuctionLogic.JudgeItemTypeIsWeapon(item) then
        Facade.UIManager:AsyncShowUI(UIName2ID.SaleListWindowView, onUILoaded, nil, Module.Auction.Config.ESaleListWindowType.View, Module.Auction.Config.ESaleType.Weapon, item, nil, nil, durabilityLvl)
      elseif equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
        Facade.UIManager:AsyncShowUI(UIName2ID.SaleListWindowView, onUILoaded, nil, Module.Auction.Config.ESaleListWindowType.View, Module.Auction.Config.ESaleType.Armor, item, nil, nil, durabilityLvl)
      else
        item = weaponFeature and weaponFeature:IsWeapon() and AuctionLogic.JudgeItemTypeIsWeapon(item) and WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(item.id) or item
        Facade.UIManager:AsyncShowUI(UIName2ID.SaleListWindowView, onUILoaded, nil, Module.Auction.Config.ESaleListWindowType.View, Module.Auction.Config.ESaleType.Other, item, nil, nil, durabilityLvl)
      end
    else
      logerror("AuctionLogic.OpenViewOrderPopProcess PropSaleInfo is nil")
    end
  end
end

-- Original source @AuctionLogic.lua, lines 828-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:JudgeItemTypeIsWeapon]
AuctionLogic.JudgeItemTypeIsWeapon = function(item)
  local bItemBase = true
  if not item or not item.id then
    logerror("AuctionLogic.JudgeItemTypeIsWeapon item is nil")
    bItemBase = false
    return bItemBase
  end
  local type = ItemHelperTool.GetMainTypeById(item.id)
  if type == EItemType.Weapon then
    return bItemBase
  end
  local itemBase = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(item.id)
  local BaseWeaponFeature = itemBase and itemBase:GetFeature(EFeatureType.Weapon)
  local RawPropInfo = item:GetRawPropInfo()
  local BaseRawPropInfo = BaseWeaponFeature and BaseWeaponFeature._rawPropInfo or nil
  if RawPropInfo and BaseRawPropInfo then
    local itemComponents = {}
    local baseComponents = {}
    Server.AuctionServer:GetComponents(RawPropInfo.components, itemComponents)
    Server.AuctionServer:GetComponents(BaseRawPropInfo.components, baseComponents)
    if #itemComponents == #baseComponents then
      for _, component in ipairs(itemComponents) do
        if not table.find(baseComponents, function(v, k)
          return v.prop_data.id == component.prop_data.id
        end) then
          bItemBase = false
          break
        end
      end
    else
      bItemBase = false
    end
  else
    bItemBase = false
  end
  return bItemBase
end

-- Original source @AuctionLogic.lua, lines 866-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetJumpInfoByItemId]
AuctionLogic.GetJumpInfoByItemId = function(itemId, durabilityLvl)
  if itemId and Server.AuctionServer:CheckIsInSaleList(itemId) then
    local saleInfo = Server.AuctionServer:GetPropSaleInfo(itemId, durabilityLvl)
    if saleInfo then
      local dataArray = {}
      local data = {
        bUnlock = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy),
        curNum = saleInfo.cur_num,
        guideCurrency = saleInfo.guide_currency,
        averagePriceStr = saleInfo.average_price and saleInfo.average_price > 0 and MathUtil.GetNumberFormatStr(saleInfo.average_price) or "--",
        averagePrice = saleInfo.average_price or 0,
        guidePrice = saleInfo.guide_price or 0,
        jumpArgs = itemId
      }
      table.insert(dataArray, data)
      return dataArray
    else
      logwarning("AuctionLogic.GetJumpInfoByItemId PropSaleInfo is nil or Auction Buy is Locked!")
    end
  else
    logwarning("AuctionLogic.GetJumpInfoByItemId itemId is nil")
  end
  return nil
end

-- Original source @AuctionLogic.lua, lines 891-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetWeaponAllPartsIds]
AuctionLogic.GetWeaponAllPartsIds = function(item)
  local ids = {}

  local function GetWeaponAllPartsIdsFromPropInfo(propInfo)
    local itemRow = ItemConfigTool.GetItemConfigById(propInfo.id)
    if itemRow and not itemRow.IsModelOnly then
      table.insert(ids, propInfo.id)
    end
    for _, component in ipairs(propInfo.components) do
      GetWeaponAllPartsIdsFromPropInfo(component.prop_data)
    end
  end

  if item.rawPropInfo then
    GetWeaponAllPartsIdsFromPropInfo(item.rawPropInfo)
  elseif item.RawDescObj then
    for key, part in pairs(item.RawDescObj:GetAllParts()) do
      table.insert(ids, part.ItemId)
    end
  end
  return ids
end

-- Original source @AuctionLogic.lua, lines 914-929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:CheckItemInSaleList]
AuctionLogic.CheckItemInSaleList = function(item)
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local propIds = AuctionLogic.GetWeaponAllPartsIds(item)
    for _, propId in ipairs(propIds) do
      if not Server.AuctionServer:CheckIsInSaleList(propId) then
        return false
      end
    end
  elseif not Server.AuctionServer:CheckIsInSaleList(item.id) then
    return false
  end
  return true
end

-- Original source @AuctionLogic.lua, lines 935-965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:SellGoodBeforeProcess]
AuctionLogic.SellGoodBeforeProcess = function(item)
  if not item then
    return
  end
  if not Server.AuctionServer:CheckPropCanSell(item, true) then
    return
  end
  if not Server.AuctionServer:CheckTransactionSellIsOpenById(item.id) then
    Module.CommonTips:ShowSimpleTip(AuctionConfig.Loc.TransactionSellClose)
    return
  end
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) and equipmentFeature:GetDurabilityPercent() < 1 then
    local function onConfirm(bIsChecked)
      AuctionLogic.OpenRepairPanel(item)
    end
    
    local function fLoadFinCallback(uiIns)
    end
    
    local text = Module.Auction.Config.Loc.AuctionSaleLowDurabilityIsNotFull
    local cancelText = "-1"
    Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, fLoadFinCallback, nil, text, noticeText, onConfirm, onCancel, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, nil, ignoreGc)
  else
    Module.Auction.Config.Events.evtAuctionSellAuctionClicked:Invoke()
    AuctionLogic.ShowSellGoodPopupProcess(item)
  end
end

-- Original source @AuctionLogic.lua, lines 972-996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:ShowSellGoodPopupProcess]
AuctionLogic.ShowSellGoodPopupProcess = function(item)
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local function fBulletRemoveCallback(res)
      if res == nil or res and res.result == 0 then
        if res and res.result and res.result == 0 then
          Module.CommonTips:ShowSimpleTip(Module.Auction.Config.Loc.WeaponBulletRemove)
        end
        AuctionLogic.OpenSellPopViewProcess(item)
      elseif res and res.result and res.result ~= 0 then
        if res.result == Err.DepositSpaceNotEnough then
          Module.CommonTips:ShowSimpleTip(Module.Auction.Config.Loc.BulletRemoveDepositSpaceNotEnough)
        else
          Facade.ProtoManager:ManuelHandleErrCode(res)
        end
      end
    end
    
    AuctionLogic.WeaponBulletRemoveOperation(item, fBulletRemoveCallback)
  else
    AuctionLogic.OpenSellPopViewProcess(item)
  end
end

-- Original source @AuctionLogic.lua, lines 1002-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:ShowResellGoodPopupProcess]
AuctionLogic.ShowResellGoodPopupProcess = function(order)
  if not order or not order.prop then
    return
  end
  if not Server.AuctionServer:CheckTransactionSellIsOpenById(order.prop.id) then
    Module.CommonTips:ShowSimpleTip(AuctionConfig.Loc.TransactionSellClose)
    return
  end
  local propInfo = order.prop
  local item = ItemBase:NewIns(propInfo.id, propInfo.num, propInfo.gid, false)
  if not item then
    return
  end
  item:SetRawPropInfo(propInfo)
  if not Server.AuctionServer:GetPropSaleInfo(item.id) then
    logerror("AuctionLogic.OpenResellPopViewProcess PropSaleInfo is nil")
    return
  end

  local function FetchSaleList(fetchCallback)
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:IsWeapon() then
      local propIds = AuctionLogic.GetWeaponAllPartsIds(item)
      if #propIds == 1 then
        if item and item.id then
          Server.AuctionServer:FetchSaleList(item.id, nil, fetchCallback)
        end
      else
        local itemBase = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(item.id)
        if not table.isempty(propIds) then
          if itemBase and itemBase.id then
            table.insert(propIds, itemBase.id)
          end
          Server.AuctionServer:FetchSaleListBatch(propIds, fetchCallback)
        end
      end
    else
      Server.AuctionServer:FetchSaleList(item.id, nil, fetchCallback)
    end
  end

  local function onUILoaded(ui)
    Server.BlackSiteServer:BlackSiteGetAuctionTaxDiscountReq()
    ui:InitFromOrder(order)
    local fetchCallback = CreateCallBack(function(ui, saleInfos)
      loginfo("AuctionLogic.ShowResellGoodPopupProcess onUILoaded fetchCallback")
      ui:InitBySaleInfos(saleInfos)
    end, ui)
    FetchSaleList(fetchCallback)
  end

  local function onUILoadedCommon(ui)
    Server.BlackSiteServer:BlackSiteGetAuctionTaxDiscountReq()
    ui:Init(order)
    local fetchCallback = CreateCallBack(function(ui, saleInfos)
      loginfo("AuctionLogic.ShowResellGoodPopupProcess onUILoadedCommon fetchCallback")
      ui:Init(saleInfos)
    end, ui)
    FetchSaleList(fetchCallback)
  end

  AuctionLogic.OpenResellPopViewProcess(item, onUILoaded, onUILoadedCommon)
end

-- Original source @AuctionLogic.lua, lines 1068-1106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:ShowViewOrderPopupProcess]
AuctionLogic.ShowViewOrderPopupProcess = function(order)
  if not order then
    return
  end
  local propInfo = order.prop
  local item = ItemBase:NewIns(propInfo.id, propInfo.num, propInfo.gid, false)
  if not item then
    return
  end
  item:SetRawPropInfo(propInfo)

  local function onUILoaded(ui)
    Server.BlackSiteServer:BlackSiteGetAuctionTaxDiscountReq()
    ui:Init(order)
    local fetchCallback = CreateCallBack(function(ui, saleInfos)
      loginfo("AuctionLogic.ShowViewOrderPopupProcess onUILoaded fetchCallback")
      ui:Init(saleInfos)
    end, ui)
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:IsWeapon() then
      local propIds = AuctionLogic.GetWeaponAllPartsIds(item)
      if #propIds == 1 then
        if item and item.id then
          Server.AuctionServer:FetchSaleList(item.id, nil, fetchCallback)
        end
      else
        local itemBase = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(item.id)
        if not table.isempty(propIds) then
          if itemBase and itemBase.id then
            table.insert(propIds, itemBase.id)
          end
          Server.AuctionServer:FetchSaleListBatch(propIds, fetchCallback)
        end
      end
    else
      Server.AuctionServer:FetchSaleList(item.id, nil, fetchCallback)
    end
  end

  AuctionLogic.OpenViewOrderPopProcess(item, onUILoaded)
end

-- Original source @AuctionLogic.lua, lines 1111-1115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:ShowAddSlotPopupProcess]
AuctionLogic.ShowAddSlotPopupProcess = function()
  local function onUILoaded(ui)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.AuctionAddSlotPop, onUILoaded, nil)
end

-- Original source @AuctionLogic.lua, lines 1127-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:DoCheckSaleList]
AuctionLogic.DoCheckSaleList = function(itemList, fCallback)
  if table.isempty(itemList) then
    return
  end
  Module.Auction.Field:SetCheckSaleListInfo({itemList, fCallback})
  Server.AuctionServer:FetchSaleListBatch(table.keys(itemList), AuctionLogic._OnSaleListBatchFetched)
end

-- Original source @AuctionLogic.lua, lines 1136-1197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:_OnSaleListBatchFetched]
AuctionLogic.OnSaleListBatchFetched = function(res)
  Module.Auction.Field:SetOriginalSaleListInfo(nil)
  local checkSaleListInfo = Module.Auction.Field:GetCheckSaleListInfo()
  Module.Auction.Field:SetCheckSaleListInfo(nil)
  if checkSaleListInfo then
    local itemList = checkSaleListInfo[1]
    local fCallback = checkSaleListInfo[2]
    local callbackParam = {}
    if res and res.result == 0 then
      for id, num in pairs(itemList) do
        local foundInfo = table.find(res.sale_lists, function(data, _)
          return data.prop_id == id
        end)
        if foundInfo then
          local remainNum = num
          local props = {}
          for idx, prop in pairs(foundInfo.sale_lists) do
            local optNum = math.min(remainNum, prop.selling_num)
            local propInfo = {
              [1] = prop,
              [2] = optNum
            }
            table.insert(props, propInfo)
            remainNum = remainNum - optNum
            if remainNum == 0 then
              break
            end
          end
          local bNumEnough = true
          if 0 < remainNum then
            bNumEnough = false
          end
          local prices = {}
          for idx, propInfo in pairs(props) do
            local currencyId = propInfo[1].price_currency
            prices[currencyId] = prices[currencyId] or 0
            prices[currencyId] = prices[currencyId] + propInfo[1].price * propInfo[2]
          end
          local saleInfo = {
            bNumEnough = bNumEnough,
            prices = prices,
            props = props
          }
          table.insert(callbackParam, {id, saleInfo})
        else
          local saleInfo = {bNumEnough = false}
          table.insert(callbackParam, {id, saleInfo})
        end
      end
      Module.Auction.Field:SetOriginalSaleListInfo(callbackParam)
      fCallback(callbackParam)
    end
  end
end

-- Original source @AuctionLogic.lua, lines 1201-1287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:_BatchBuyGoodPromiseAllProcess]
AuctionLogic.BatchBuyGoodPromiseAllProcess__L1201_1287 = function(resList)
  local errorList = {}
  for key, resinfo in pairs(resList) do
    if resinfo.res.result ~= 0 then
      local errorType = resinfo.res.result
      if errorList[errorType] then
        table.insert(errorList[errorType], resinfo)
      else
        errorList[errorType] = {resinfo}
      end
    end
  end
  if not table.isempty(errorList) then
    if errorList[Err.DepositSpaceNotEnough] then
      local failedTable = {}
      for _, value in pairs(errorList[Err.DepositSpaceNotEnough]) do
        failedTable[value.data[1].prop.id] = failedTable[value.data[1].prop.id] and failedTable[value.data[1].prop.id] + 1 or 1
      end
      Module.Auction.Field:SetOriginalSaleListInfo(nil)
      Module.Auction.Field:SetBatchBuyList(nil)
      local errorTip = ""
      for key, value in pairs(failedTable) do
        if errorTip ~= "" then
          errorTip = errorTip .. ","
        end
        local itemName = ItemConfigTool.GetItemConfigById(key).Name
        errorTip = errorTip .. itemName
        if value ~= 1 then
          errorTip = errorTip .. "*" .. value
        end
      end
      Module.CommonTips:ShowSimpleTip(string.format("【%s】%s", errorTip, ServerTipCode.BuyAuctionFailedNotEnough))
      log("_BatchBuyGoodPromiseAllProcess:Err.DepositSpaceNotEnough   ", string.format("【%s】%s", errStr, ServerTipCode.BuyAuctionFailedNotEnough))
    else
      for type, errorTypeList in pairs(errorList) do
        if type == Err.AuctionPropNotEnough then
          log("_BatchBuyGoodPromiseAllProcess:Err.AuctionPropNotEnough")
          local errorProps = {}
          for index, resinfo in ipairs(errorTypeList) do
            if errorProps[resinfo.data[1].prop.id] then
              table.insert(errorProps[resinfo.data[1].prop.id], resinfo)
            else
              errorProps[resinfo.data[1].prop.id] = {resinfo}
            end
          end
          
          local function fFetchSaleListBatchCallback()
            AuctionLogic._DoTotalPriceProcess(errorProps)
          end
          
          Server.AuctionServer:FetchSaleListBatch(table.keys(errorProps), fFetchSaleListBatchCallback)
        elseif type ~= 0 or #res.order == 0 then
          local errStrTable = {}
          local batchBuyList = Module.Auction.Field:GetBatchBuyList()
          for index, resinfo in ipairs(errorTypeList) do
            local porpName = ItemConfigTool.GetItemConfigById(resinfo.data[1].prop.id).Name
            table.insert(errStrTable, porpName)
            batchBuyList[resinfo.data[1].prop.id] = nil
          end
          local failedTips = ServerTipCode.ChangesInItemTransactionInformation
          if type == Err.DepositCurrencyNotEnough then
            failedTips = ServerTipCode.CurrencyNotEnoughBuyAuctionFailed
            Module.CommonTips:ShowSimpleTip(string.format("【%s】%s", table.concat(errStrTable, ","), failedTips))
          else
            Module.CommonTips:ShowSimpleTip(failedTips)
          end
          log("_BatchBuyGoodPromiseAllProcess:Err.type ~= 0 or #res.order == 0   ", string.format("【%s】%s,%s", table.concat(errStrTable, ","), ServerTipCode.BuyAuctionFailed, type))
        end
      end
    end
  elseif table.isempty(errorList) and not table.isempty(resList) then
    Module.Auction.Field:SetOriginalSaleListInfo(nil)
    Module.Auction.Field:SetBatchBuyList(nil)
    Module.CommonTips:ShowSimpleTip(Module.Auction.Config.Loc.MissingItemsHaveBeenFilled)
  end
  Module.Auction.Config.Events.evtBatchBuyGoodFinished:Invoke()
end

-- Original source @AuctionLogic.lua, lines 1290-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:_DoTotalPriceProcess]
AuctionLogic.DoTotalPriceProcess = function(errorProps)
  local buyProps = {}
  local soldOutPropNameList = {}
  local underSoldPropNameList = {}
  local originalSaleListInfo = Module.Auction.Field:GetOriginalSaleListInfo()
  for id, errList in pairs(errorProps) do
    for _, propInfo in pairs(errList) do
      local oldSale = table.find(originalSaleListInfo, function(data, _)
        return data[1] == propInfo.data[1].prop.id
      end)
      local oldProp = table.find(oldSale[2].props, function(data, _)
        return data[1].prop.gid == propInfo.data[1].prop.gid
      end)
      local newSale = Server.AuctionServer:GetPropSaleInfo(oldSale[1])
      local newProp = table.find(newSale.sale_lists, function(data, _)
        return data.prop.gid == propInfo.data[1].prop.gid
      end)
      if newProp and newProp.selling_num >= propInfo.data[2] then
        oldProp = newProp
        local propInfo = {
          [1] = newProp,
          [2] = propInfo.data[2]
        }
        table.insert(buyProps, propInfo)
      elseif #newSale.sale_lists > 0 then
        local remainNum = propInfo.data[2]
        table.removebyvalue(oldSale[2].props, oldProp)
        for idx, prop in pairs(newSale.sale_lists) do
          local optNum = math.min(remainNum, prop.selling_num)
          local propInfo = {
            [1] = prop,
            [2] = optNum
          }
          table.insert(oldSale[2].props, propInfo)
          table.insert(buyProps, propInfo)
          remainNum = remainNum - optNum
          if remainNum == 0 then
            break
          end
        end
        if remainNum ~= 0 then
          local porpName = ItemConfigTool.GetItemConfigById(oldSale[1]).Name
          table.insert(underSoldPropNameList, porpName)
          log("_DoTotalPriceProcess:UnderSoldFailed ", porpName, remainNum)
        end
      else
        table.removebyvalue(oldSale[2].props, oldProp)
        local porpName = ItemConfigTool.GetItemConfigById(oldSale[1]).Name
        table.insert(soldOutPropNameList, porpName)
        log("_DoTotalPriceProcess:SoldOut ", porpName)
      end
      local prices = {}
      for idx, propInfo in pairs(oldSale[2].props) do
        local currencyId = propInfo[1].price_currency
        prices[currencyId] = prices[currencyId] or 0
        prices[currencyId] = prices[currencyId] + propInfo[1].price * propInfo[2]
      end
      oldSale[2].prices = prices
    end
  end

  local function fOnConfirmCallbackIns()
    Server.AuctionServer:DoBatchBuyGoodReq(buyProps, table.keys(errorProps))
  end

  if 0 < #buyProps then
    local totalPrice = 0
    local batchBuyList = Module.Auction.Field:GetBatchBuyList()
    for _, eachItem in pairs(originalSaleListInfo) do
      local id = eachItem[1]
      local bNumEnough = eachItem[2].bNumEnough
      for priceType, priceValue in pairs(eachItem[2].prices) do
        if batchBuyList[id] ~= nil then
          totalPrice = totalPrice + priceValue
        end
      end
    end
    local title = string.format(Module.Auction.Config.Loc.PriceFluctuationAdjustment, MathUtil.GetNumberFormatStr(totalPrice))
    Module.CommonTips:ShowConfirmWindow(title, fOnConfirmCallbackIns)
  end
  if 0 < #soldOutPropNameList then
    local soldOutPropNamestr = table.concat(soldOutPropNameList, ",")
    Module.CommonTips:ShowSimpleTip(string.format(ServerTipCode.BatchBuyAuctionFailed, soldOutPropNamestr))
  end
  if 0 < #underSoldPropNameList then
    local underSoldPropNamestr = table.concat(underSoldPropNameList, ",")
    Module.CommonTips:ShowSimpleTip(string.format(Module.Auction.Config.Loc.UnderSoldFailed, underSoldPropNamestr))
  end
end

-- Original source @AuctionLogic.lua, lines 1386-1403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetMinPrice]
AuctionLogic.GetMinPrice = function(itemId, fResultCallback)
  local function fOnFetchFinished(saleInfos)
    if saleInfos then
      local saleInfo = Server.AuctionServer:GetPropSaleInfo(itemId, nil, saleInfos)
      
      if saleInfo and saleInfo.sale_lists and not table.isempty(saleInfo.sale_lists) and fResultCallback then
        fResultCallback(saleInfo.sale_lists[1].price)
        return
      end
    end
    if fResultCallback then
      fResultCallback(nil)
      return
    end
  end

  Server.AuctionServer:FetchSaleList(itemId, nil, fOnFetchFinished)
end

-- Original source @AuctionLogic.lua, lines 1408-1435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetMinPriceBatch]
AuctionLogic.GetMinPriceBatch = function(itemIds, fResultCallback)
  if (not itemIds or type(itemIds) ~= "table" or table.isempty(itemIds)) and fResultCallback then
    fResultCallback({})
    return
  end

  local function fOnFetchFinished(saleInfos)
    local mapMinPrice = {}
    for _, itemId in ipairs(itemIds) do
      if saleInfos then
        local saleInfo = Server.AuctionServer:GetPropSaleInfo(itemId, nil, saleInfos)
        if saleInfo and saleInfo.sale_lists and not table.isempty(saleInfo.sale_lists) then
          mapMinPrice[itemId] = saleInfo.sale_lists[1].price
        else
          mapMinPrice[itemId] = nil
        end
      else
        mapMinPrice[itemId] = nil
      end
    end
    if fResultCallback then
      fResultCallback(mapMinPrice)
      return
    end
  end

  Server.AuctionServer:FetchSaleListBatch(itemIds, fOnFetchFinished)
end

-- Original source @AuctionLogic.lua, lines 1437-1473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:_GenCollectionList]
AuctionLogic.GenCollectionList = function(id)
  local inventoryServer = Server.InventoryServer
  local collectionList = {}
  if id then
    collectionList = Module.Auction.Field:GetCollectionProps()
    local findMarkProp = table.find(collectionList, function(v, k)
      return v.prop.id == id
    end)
    local itemMarkProp = inventoryServer:GetItemMarkProp(id)
    if itemMarkProp then
      table.removebyvalue(collectionList, findMarkProp)
      table.insert(collectionList, itemMarkProp)
    else
      table.removebyvalue(collectionList, findMarkProp)
    end
  else
    local allItemMarkProps = Server.InventoryServer:GetAllItemMarkProps()
    if allItemMarkProps then
      allItemMarkProps = table.tolist(allItemMarkProps)
      Module.Auction.Field:SetCollectionProps(allItemMarkProps)
    end
  end
  Module.Auction.Config.Events.evtCollectListChanged:Invoke()
end

-- Original source @AuctionLogic.lua, lines 1475-1484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:CheckItemIsCollected]
AuctionLogic.CheckItemIsCollected = function(itemId)
  local bCollected = false
  for _, markProp in ipairs(Module.Auction.Field:GetCollectionProps()) do
    if itemId and itemId == markProp.prop.id then
      bCollected = true
      break
    end
  end
  return bCollected
end

-- Original source @AuctionLogic.lua, lines 1490-1503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetSaleListByPrefixs]
AuctionLogic.GetSaleListByPrefixs = function(prefixs)
  local matchmap = {}
  local saleList = Server.AuctionServer:GetPropSaleList()
  for itemId, saleInfo in pairs(saleList) do
    local idStr = tostring(itemId)
    for _, prefix in ipairs(prefixs) do
      local prefixStr = tostring(prefix)
      if string.sub(idStr, 1, string.len(prefixStr)) == prefixStr then
        matchmap[itemId] = saleInfo
      end
    end
  end
  return matchmap
end

-- Original source @AuctionLogic.lua, lines 1505-1514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:OpenRepairPanel]
AuctionLogic.OpenRepairPanel = function(item)
  local function loadFinCall(uiIns)
    local function repairSuccessCallback()
      Module.Auction.Config.Events.evtAuctionSellAuctionClicked:Invoke()
      
      Module.Auction:JumpToSellPage(item)
    end
    
    uiIns:BindRepairCallBack(repairSuccessCallback)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseRepairWindow, loadFinCall, nil, item)
end

-- Original source @AuctionLogic.lua, lines 1516-1523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:OpenSellPage]
AuctionLogic.OpenSellPage = function(item)
  if not item then
    return
  end
  if Server.AuctionServer:CheckPropCanSell(item, true) then
    Module.Auction:JumpToSellPage(item)
  end
end

-- Original source @AuctionLogic.lua, lines 1525-1536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetPriceAfterTax]
AuctionLogic.GetPriceAfterTax = function(item, singlePrice, sellNum, saleInfo, discount)
  if item and singlePrice and sellNum and saleInfo and saleInfo.fee_args then
    local durationIndex = 1
    local fee = Server.AuctionServer:GetShelveFee(item, singlePrice, sellNum, durationIndex, discount, saleInfo.fee_args)
    if fee.tax and fee.management then
      local taxFee = fee.tax
      local managementFee = fee.management
      local priceAfterTax = singlePrice * sellNum - taxFee - managementFee
      return priceAfterTax
    end
  end
end

-- Original source @AuctionLogic.lua, lines 1538-1590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:SetHoverdInstruction]
AuctionLogic.SetHoverdInstruction = function(caller, itemWidget, item, info, forceChangeState, fHoverCallbackIns)
  if IsHD() then
    local summaryList = {}
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:IsWeapon() then
      summaryList = {
        {
          actionName = "SearchRelated",
          func = function()
            AuctionLogic.RelatedSearch(item.id)
          end,
          caller = caller,
          optionalStr = nil
        }
      }
    else
      summaryList = {
        {
          actionName = AuctionLogic.CheckItemIsCollected(item.id) and "AuctionCancelCollect" or "AuctionCollect",
          func = function()
            AuctionLogic.CollectWidgetItem(caller, itemWidget, item, info, forceChangeState, fHoverCallbackIns)
          end,
          caller = caller,
          optionalStr = nil
        },
        {
          actionName = "SearchRelated",
          func = function()
            AuctionLogic.RelatedSearch(item.id)
          end,
          caller = caller,
          optionalStr = nil
        }
      }
    end
    local contents = {
      {
        id = UIName2ID.Assembled_CommonMessageTips_V1,
        data = {
          textContent = tostring(item.name)
        }
      },
      {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {
          textContent = AuctionLogic.GetSimpleDecription(item.id)
        }
      },
      {
        id = UIName2ID.Assembled_CommonKeyTips_V2,
        data = {summaryList = summaryList}
      }
    }
    itemWidget:SetGivenInstructionContents(contents)
    itemWidget:BindHoverCallback(fHoverCallbackIns)
  end
end

-- Original source @AuctionLogic.lua, lines 1592-1613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:CollectWidgetItem]
AuctionLogic.CollectWidgetItem = function(caller, itemWidget, item, info, forceChangeState, fHoverCallbackIns)
  if itemWidget and item then
    if Module.Auction.Field:GetbDelayChangeCollection() then
      return
    end
    
    local function fOnCallback(res)
      if res and res.result == 0 then
        forceChangeState = setdefault(forceChangeState, true)
        if forceChangeState then
          itemWidget:PlayAnimationForward(itemWidget.Hightlight, 1.0, true)
          AuctionLogic.SetHoverdInstruction(caller, itemWidget, item, info, nil, fHoverCallbackIns)
        end
        itemWidget:ShowGivenInstruction()
      end
    end
    
    Server.InventoryServer:ToggleItemMarkStatus(item.id, fOnCallback)
    Module.Auction.Field:SetbDelayChangeCollection(true)
    Timer.DelayCall(1, function()
      Module.Auction.Field:SetbDelayChangeCollection(false)
    end, caller)
  end
end

-- Original source @AuctionLogic.lua, lines 1615-1627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetSimpleDecription]
AuctionLogic.GetSimpleDecription = function(itemId)
  local auctionRelatedSearchTable = AuctionConfig.AuctionRelatedSearchTable
  if auctionRelatedSearchTable then
    for _, relatedSearchMap in pairs(auctionRelatedSearchTable) do
      if relatedSearchMap and relatedSearchMap.ItemID and relatedSearchMap.ItemID == itemId and relatedSearchMap and relatedSearchMap.SimpleDescription and type(relatedSearchMap.SimpleDescription) == "userdata" then
        return relatedSearchMap.SimpleDescription
      end
    end
  end
  return ""
end

-- Original source @AuctionLogic.lua, lines 1629-1634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:RelatedSearch]
AuctionLogic.RelatedSearch = function(itemId)
  AuctionLogic.SetRelatedSearchData(itemId)
  if Module.Auction.Field:GetRelatedSearchIds() and not table.isempty(Module.Auction.Field:GetRelatedSearchIds()) then
    Server.AuctionServer:FetchTypeList(Module.Auction.Field:GetRelatedSearchIds(), true)
  end
end

-- Original source @AuctionLogic.lua, lines 1636-1646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:SetRelatedSearchData]
AuctionLogic.SetRelatedSearchData = function(itemId)
  local relatedIds = AuctionLogic.SearchRelatedItemIds(itemId)
  local allMatchItemIds = relatedIds or {}
  if table.isempty(allMatchItemIds) then
    Module.CommonTips:ShowSimpleTip(AuctionConfig.Loc.NoRelatedItem)
    Module.Auction.Field:SetRelatedSearchIds()
  else
    Module.Auction.Field:SetRelatedSearchIds(allMatchItemIds)
  end
  return allMatchItemIds
end

-- Original source @AuctionLogic.lua, lines 1648-1748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:SearchRelatedItemIds]
AuctionLogic.SearchRelatedItemIds = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  if itemMainType == EItemType.CollectableItem then
    if itemSubType == ECollectableType.Key then
      local tabIds = AuctionLogic.FindAuctionTabIds(itemId)
      return tabIds
    else
      local ids = {itemId}
      return ids
    end
  elseif itemMainType == EItemType.Equipment then
    local ids = {}
    local tabIds = AuctionLogic.FindAuctionTabIds(itemId)
    if tabIds then
      for _, tabId in ipairs(tabIds) do
        if ItemConfigTool.GetItemQuality(tabId) == ItemConfigTool.GetItemQuality(itemId) then
          table.insert(ids, tabId)
        end
      end
    end
    return ids
  elseif itemMainType == EItemType.Medicine then
    local tabIds = AuctionLogic.FindAuctionTabIds(itemId)
    return tabIds
  elseif itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver then
    local ids = {}
    local presetId = itemId
    local resId = itemId
    if itemMainType == EItemType.Weapon then
      table.insert(ids, presetId)
      resId = WeaponAssemblyTool.GetFunctionIdByPresetID(itemId)
    end
    if itemMainType == EItemType.Receiver then
      presetId = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(itemId)
      table.insert(ids, presetId)
    end
    local bulletItems = WeaponHelperTool.GetAmmoListForWeapon(resId)
    local tabIds = AuctionLogic.FindAuctionTabIds(bulletItems[1])
    if tabIds then
      for _, tabId in ipairs(tabIds) do
        table.insert(ids, tabId)
      end
    end
    local AdaptersIds = UAssembleWeaponDataLibrary.GetReceiverIDValidInstallList(resId, {})
    if AdaptersIds then
      for _, adapterId in ipairs(AdaptersIds) do
        if Server.AuctionServer:CheckIsInSaleList(adapterId) then
          table.insert(ids, adapterId)
        end
      end
    end
    return ids
  elseif itemMainType == EItemType.Adapter then
    local ids = {}
    local weaponIds = UAssembleWeaponDataLibrary.GetPartInstallReceiverList(itemId)
    if weaponIds then
      for _, weaponId in ipairs(weaponIds) do
        local presetId = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(weaponId)
        if Server.AuctionServer:CheckIsInSaleList(presetId) then
          table.insert(ids, presetId)
        end
      end
    end
    local adapterIds = UAssembleWeaponDataLibrary.GetReceiverIDValidInstallList(itemId, {})
    if adapterIds then
      for _, adapterId in ipairs(adapterIds) do
        if Server.AuctionServer:CheckIsInSaleList(adapterId) then
          table.insert(ids, adapterId)
        end
      end
    end
    return ids
  elseif itemMainType == EItemType.Bullet then
    local ids = {}
    local tabIds = AuctionLogic.FindAuctionTabIds(itemId)
    ids = tabIds
    local weaponIds = WeaponHelperTool.GetBulletApplyWeapon(itemId)
    if weaponIds then
      for _, weaponId in ipairs(weaponIds) do
        local presetId = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(weaponId)
        if Server.AuctionServer:CheckIsInSaleList(presetId) then
          table.insert(ids, presetId)
        end
      end
    end
    return ids
  else
    return {}
  end
end

-- Original source @AuctionLogic.lua, lines 1750-1772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:FindAuctionTabIds]
AuctionLogic.FindAuctionTabIds = function(itemId)
  if not itemId then
    return {}
  end

  local function splitToNumbers(str)
    if not str or type(str) ~= "string" then
      return {}
    end
    local t = {}
    for num in string.gmatch(str, "%d+") do
      table.insert(t, tonumber(num))
    end
    return t
  end

  local propSlotConfig = Facade.TableManager:GetTable("PropSlotSubConfig")
  for tabIndex, slotInfo in pairs(propSlotConfig) do
    if string.find(slotInfo.PagePropTypes, tostring(itemId)) then
      return splitToNumbers(slotInfo.PagePropTypes)
    end
  end
  return {}
end

-- Original source @AuctionLogic.lua, lines 1774-1838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetSlotInstructionContent]
AuctionLogic.GetSlotInstructionContent = function()
  local contents = {}
  table.insert(contents, {
    id = UIName2ID.Assembled_CommonMessageTips_V1,
    data = {
      textContent = AuctionConfig.Loc.SlotNum
    }
  })
  local initRackCnt = Server.AuctionServer:GetInitRackCnt()
  local InitialSlotText = string.format(AuctionConfig.Loc.InitialSlot, initRackCnt)
  if InitialSlotText then
    table.insert(contents, {
      id = UIName2ID.Assembled_CommonMessageTips_V1,
      data = {textContent = InitialSlotText}
    })
  end
  local SlotNumBySafeHouse = Server.AuctionServer:GetSafehouseRackCnt()
  if SlotNumBySafeHouse then
    local SlotBySafeHouseText = string.format(AuctionConfig.Loc.SlotBySafeHouse, SlotNumBySafeHouse)
    if SlotBySafeHouseText then
      table.insert(contents, {
        id = UIName2ID.Assembled_CommonMessageTips_V1,
        data = {textContent = SlotBySafeHouseText}
      })
    end
  end
  return contents
end

-- Original source @AuctionLogic.lua, lines 1840-1852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:MaxAndMinValueYProcess]
AuctionLogic.MaxAndMinValueYProcess = function(maxValue, minValue, lineAdaptationParam)
  local adjustParam
  if math.abs(maxValue - minValue) > 1.0E-10 and lineAdaptationParam > maxValue / minValue then
    local tempParam = (lineAdaptationParam * minValue - maxValue) / (maxValue + minValue)
    adjustParam = tempParam * (maxValue - minValue) / (lineAdaptationParam - 1 - 2 * tempParam)
  end
  if adjustParam then
    maxValue = maxValue + adjustParam
    minValue = minValue - adjustParam
  end
  maxValue, minValue = AuctionLogic.SameCellsValueYProcess(maxValue, minValue)
  return maxValue, minValue
end

-- Original source @AuctionLogic.lua, lines 1854-1861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:SameCellsValueYProcess]
AuctionLogic.SameCellsValueYProcess = function(maxValue, minValue)
  local bSame = maxValue == minValue
  if bSame then
    maxValue = maxValue + 1
    minValue = minValue - 1
  end
  return maxValue, minValue
end

-- Original source @AuctionLogic.lua, lines 1863-1879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetRecentBougthRecord]
AuctionLogic.GetRecentBougthRecord = function()
  local boughtRecords = Server.AuctionServer:GetBoughtRecords()
  local recentBoughtIds = {}
  for _, v in ipairs(boughtRecords) do
    if not table.contains(recentBoughtIds, v.prop.id) and #recentBoughtIds < AuctionConfig.RecordReservedNum then
      table.insert(recentBoughtIds, v.prop.id)
    end
  end
  local recentBoughtInfo = {}
  for _, id in ipairs(recentBoughtIds) do
    if Server.AuctionServer:CheckIsInSaleList(id) then
      table.insert(recentBoughtInfo, Server.AuctionServer:GetPropSaleInfo(id))
    end
  end
  recentBoughtInfo = AuctionLogic.RemoveTransactionNoOpenSaleInfo(recentBoughtInfo)
  return recentBoughtInfo
end

-- Original source @AuctionLogic.lua, lines 1881-1891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:RemoveTransactionNoOpenSaleInfo]
AuctionLogic.RemoveTransactionNoOpenSaleInfo = function(saleInfoList)
  local finalSaleInfoList = {}
  if saleInfoList and type(saleInfoList) == "table" then
    for _, saleInfo in ipairs(saleInfoList) do
      if Server.AuctionServer:CheckTransactionSellIsOpenById(saleInfo.prop_id, saleInfo.durability_lvl) then
        table.insert(finalSaleInfoList, saleInfo)
      end
    end
  end
  return finalSaleInfoList
end

-- Original source @AuctionLogic.lua, lines 1893-1907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:CheckItemPurchasePriceInShop]
AuctionLogic.CheckItemPurchasePriceInShop = function(itemId)
  if not itemId then
    return
  end
  local item = ItemBase:NewIns(itemId)
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  local type = ItemHelperTool.GetMainTypeById(item.id)
  if weaponFeature and weaponFeature:IsWeapon() and type == EItemType.Weapon then
    local functionId = WeaponAssemblyTool.GetFunctionIdByPresetID(itemId, EArmedForceMode.SOL)
    if functionId then
      return Server.ShopServer:CheckItemPurchasePriceById(functionId)
    end
  end
  return Server.ShopServer:CheckItemPurchasePriceById(itemId)
end

-- Original source @AuctionLogic.lua, lines 1909-1927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetItemNameTermTextConvert]
AuctionLogic.GetItemNameTermTextConvert = function(itemId)
  local itemTable = Module.Auction.Config.ItemTable
  local itemInfo = itemTable[itemId]
  if not itemInfo then
    return
  end
  local textConvertMap = Module.Auction.Field:GetTextConvertMap()
  if textConvertMap[itemId] then
    return textConvertMap[itemId]
  else
    local bSuccess, textConvert = UGPBlueprintUtils.ConvertTermText(tostring(itemInfo.Name), "")
    if bSuccess then
      Module.Auction.Field:SetTextConvertMap(itemId, textConvert)
      return textConvert
    else
      return itemInfo.Name
    end
  end
end

-- Original source @AuctionLogic.lua, lines 1930-1947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetEquipmentFullName]
AuctionLogic.GetEquipmentFullName = function(item)
  if not item then
    logerror("AuctionLogic.GetEquipmentFullName item is nil")
    return ""
  end
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    local durabilityLvl = Server.AuctionServer:CheckEquipmentLevel(item)
    if durabilityLvl == AuctionConfig.EDurabilityLevel.New then
      return StringUtil.Key2StrFormat(Module.Auction.Config.Loc.DurabilityLevelNew, {
        name = item.name
      })
    elseif durabilityLvl == AuctionConfig.EDurabilityLevel.Good then
      return StringUtil.Key2StrFormat(Module.Auction.Config.Loc.DurabilityLevelGood, {
        name = item.name
      })
    elseif durabilityLvl == AuctionConfig.EDurabilityLevel.Worn then
      return StringUtil.Key2StrFormat(Module.Auction.Config.Loc.DurabilityLevelWorn, {
        name = item.name
      })
    end
  end
  return item.name or ""
end

-- Original source @AuctionLogic.lua, lines 1950-1968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLogic][string:GetEquipmentFullNameById]
AuctionLogic.GetEquipmentFullNameById = function(itemId, durabilityLvl)
  if not itemId then
    logerror("AuctionLogic.GetEquipmentFullNameById itemId is nil")
    return ""
  end
  local item = ItemBase:NewIns(itemId)
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    durabilityLvl = durabilityLvl or Server.AuctionServer:CheckEquipmentLevel(item)
    if durabilityLvl == AuctionConfig.EDurabilityLevel.New then
      return StringUtil.Key2StrFormat(Module.Auction.Config.Loc.DurabilityLevelNew, {
        name = item.name
      })
    elseif durabilityLvl == AuctionConfig.EDurabilityLevel.Good then
      return StringUtil.Key2StrFormat(Module.Auction.Config.Loc.DurabilityLevelGood, {
        name = item.name
      })
    elseif durabilityLvl == AuctionConfig.EDurabilityLevel.Worn then
      return StringUtil.Key2StrFormat(Module.Auction.Config.Loc.DurabilityLevelWorn, {
        name = item.name
      })
    end
  end
  return item.name or ""
end

return AuctionLogic
