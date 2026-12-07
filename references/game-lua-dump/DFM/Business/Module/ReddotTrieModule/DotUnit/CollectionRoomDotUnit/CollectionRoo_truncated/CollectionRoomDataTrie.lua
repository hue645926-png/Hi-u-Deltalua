-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>
-- Debug sources: @CollectionRoomDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoo_truncated = {}

-- Original source @CollectionRoomDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:InitTrie]
CollectionRoo_truncated.InitTrie = function(self)
  self:GenerateSubTrie(CollectionRoomManifest)
end

-- Original source @CollectionRoomDataTrie.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckCabinetUnLockFun]
CollectionRoo_truncated.CheckCabinetUnLockFun = function(id)
  return false
end

-- Original source @CollectionRoomDataTrie.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckCollectionCanShelveFun]
CollectionRoo_truncated.CheckCollectionCanShelveFun = function(id)
  local deviceData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
  if not deviceData or deviceData:GetLevel() == 0 then
    return false
  end
  return CollectionRoomDataTrie.CheckItemCanShelveFun()
end

-- Original source @CollectionRoomDataTrie.lua, lines 31-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckCabinetCanLevelFun]
CollectionRoo_truncated.CheckCabinetCanLevelFun = function(id)
  local deviceData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
  if not deviceData or deviceData:GetLevel() == 0 then
    return false
  end
  return CollectionRoomDataTrie.CheckItemCanShelveFun(true)
end

-- Original source @CollectionRoomDataTrie.lua, lines 41-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckLimitCanShelveFun]
CollectionRoo_truncated.CheckLimitCanShelveFun = function(id)
  local deviceData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
  if not deviceData or deviceData:GetLevel() == 0 then
    return false
  end
  return CollectionRoomDataTrie.CheckLimitedItemCanShelveFun(true)
end

-- Original source @CollectionRoomDataTrie.lua, lines 50-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckRegularCanShelveFun]
CollectionRoo_truncated.CheckRegularCanShelveFun = function(id)
  local deviceData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
  if not deviceData or deviceData:GetLevel() == 0 then
    return false
  end
  return CollectionRoomDataTrie.CheckLimitedItemCanShelveFun(false)
end

-- Original source @CollectionRoomDataTrie.lua, lines 59-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckRegularLimitCanShelveFun]
CollectionRoo_truncated.CheckRegularLimitCanShelveFun = function(id)
  local deviceData = Server.BlackSiteServer:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
  if not deviceData or deviceData:GetLevel() == 0 then
    return false
  end
  return CollectionRoomDataTrie.CheckRegularLimitItemCanShelveFun()
end

-- Original source @CollectionRoomDataTrie.lua, lines 72-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckLimitedItemCanShelveFun]
CollectionRoo_truncated.CheckLimitedItemCanShelveFun = function(bLimit)
  local collectionItems = Server.CollectionRoomServer:GetCollectionItemInfo()
  for _, itemInfo in ipairs(collectionItems) do
    local gotoLogic = bLimit and itemInfo.IsLimited or not bLimit and not itemInfo.IsLimited
    if gotoLogic then
      local isInDisplayTime = true
      if Module and Module.CollectionRoom and Module.CollectionRoom.IsDisplayByItemId then
        isInDisplayTime = Module.CollectionRoom:IsDisplayByItemId(itemInfo.ItemID)
      end
      if not isInDisplayTime then
        logerror("CollectionRoomDataTrie.CheckLimitedItemCanShelveFun itemID=" .. tostring(itemInfo.ItemID) .. " not allowed to display before reveal time")
      end
      if isInDisplayTime and Server.CollectionRoomServer:IsCabinetUnlocked(itemInfo.SlotType) and CollectionRoomDataTrie.CheckCabinetShelveFun(itemInfo, true) then
        return true
      end
    end
  end
  return false
end

-- Original source @CollectionRoomDataTrie.lua, lines 96-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckRegularLimitItemCanShelveFun]
CollectionRoo_truncated.CheckRegularLimitItemCanShelveFun = function()
  local collectionItems = Server.CollectionRoomServer:GetCollectionItemInfo()
  for _, itemInfo in ipairs(collectionItems) do
    local isRegularLimitItem = itemInfo.IsLimited and itemInfo.SlotSubType == 1
    local isInDisplayTime = true
    if Module and Module.CollectionRoom and Module.CollectionRoom.IsDisplayByItemId then
      isInDisplayTime = Module.CollectionRoom:IsDisplayByItemId(itemInfo.ItemID)
    end
    if isRegularLimitItem and not isInDisplayTime then
      logerror("CollectionRoomDataTrie.CheckRegularLimitItemCanShelveFun itemID=" .. tostring(itemInfo.ItemID) .. " not allowed to display before reveal time")
    end
    if isRegularLimitItem and isInDisplayTime and Server.CollectionRoomServer:IsCabinetUnlocked(itemInfo.SlotType) and CollectionRoomDataTrie.CheckCabinetShelveFun(itemInfo, true) then
      return true
    end
  end
  return false
end

-- Original source @CollectionRoomDataTrie.lua, lines 125-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckItemCanShelveFun]
CollectionRoo_truncated.CheckItemCanShelveFun = function(bListPanel)
  local collectionItems = Server.CollectionRoomServer:GetCollectionItemInfo()
  for _, itemInfo in ipairs(collectionItems) do
    local isInDisplayTime = true
    if Module and Module.CollectionRoom and Module.CollectionRoom.IsDisplayByItemId then
      isInDisplayTime = Module.CollectionRoom:IsDisplayByItemId(itemInfo.ItemID)
    end
    if not isInDisplayTime then
      logerror("CollectionRoomDataTrie.CheckItemCanShelveFun itemID=" .. tostring(itemInfo.ItemID) .. " not allowed to display before reveal time")
    end
    if isInDisplayTime and Server.CollectionRoomServer:IsCabinetUnlocked(itemInfo.SlotType) and CollectionRoomDataTrie.CheckCabinetShelveFun(itemInfo, bListPanel) then
      return true
    end
  end
  return false
end

-- Original source @CollectionRoomDataTrie.lua, lines 143-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckCabinetShelveFun]
CollectionRoo_truncated.CheckCabinetShelveFun = function(itemInfo, bListPanel)
  local bShevle = Server.CollectionRoomServer:GetCabinetItemByGrid(itemInfo.SlotType, 1, itemInfo.SlotID)
  local itemId = itemInfo.ItemID
  local bShowLimitedReddot = false
  if not bListPanel and not bShevle then
    bShevle = itemInfo.IsLimited
  end
  if bShevle or CollectionRoomDataTrie.IsClickRedPoint(itemId, true) then
    return false
  else
    local function bindCondition(item)
      return item.id == tonumber(itemId) and not item:CheckIsBind() and item.InSlot:IsExtContainerSlot()
    end
    
    local itemNumInWH = Server.InventoryServer:GetItemNumByCondition(bindCondition)
    return 0 < itemNumInWH
  end
end

-- Original source @CollectionRoomDataTrie.lua, lines 167-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:CheckCabinetCanLevelUp]
CollectionRoo_truncated.CheckCabinetCanLevelUp = function()
  local collectionItems = Server.CollectionRoomServer:GetCollectionItemInfo()
  for _, itemInfo in ipairs(collectionItems) do
    local upgradeItems = CollectionRoomDataTrie.GetCabinetUpgradeData(itemInfo)
    local canLevelUp = CollectionRoomDataTrie.IsCabinetCanLevelUp(upgradeItems, itemInfo.SlotType, itemInfo.SlotID)
    local cabinetIsUnLock = Server.CollectionRoomServer:IsCabinetUnlocked(itemInfo.SlotType)
    if not CollectionRoomDataTrie.IsClickRedPoint(itemInfo.ItemID, false) and canLevelUp and cabinetIsUnLock then
      return true
    end
  end
  return false
end

-- Original source @CollectionRoomDataTrie.lua, lines 181-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:IsCabinetCanLevelUp]
CollectionRoo_truncated.IsCabinetCanLevelUp = function(upgradeItems, cabinetType, gridId)
  local gridLevel = Server.CollectionRoomServer:GetCabinetGridLevel(cabinetType, 1, gridId)
  gridLevel = gridLevel or 0
  local itemList = upgradeItems[gridLevel + 1]
  local bShelveItem = Server.CollectionRoomServer:GetCabinetItemByGrid(cabinetType, 1, gridId)
  if table.isempty(itemList) or not bShelveItem then
    return false
  end
  local upgradItem2Info = {}
  for key, value in ipairs(itemList.items) do
    if value ~= "17020000010" then
      declare_if_nil(upgradItem2Info, key, {})
      upgradItem2Info[key].itemID = tonumber(value)
      upgradItem2Info[key].item2Bind = tonumber(itemList.bindInfo[key])
      upgradItem2Info[key].item2Quan = tonumber(itemList.quantity[key])
    else
      upgradItem2Info.currency = tonumber(itemList.quantity[key])
    end
  end
  local canLevelUp = true
  if upgradItem2Info.currency then
    if upgradItem2Info.currency > Server.InventoryServer:GetPlayerCurrencyNum() then
    end
    canLevelUp = true
  end
  for index, value in ipairs(upgradItem2Info) do
    local function fIsSpecifyBindItem(item)
      return item.id == value.itemID and not item:CheckIsBind()
    end
    
    local function fIsSpecifyUnBindItem(item)
      return item.id == value.itemID
    end
    
    local items
    if tonumber(value.item2Bind) == 0 then
      items = Server.InventoryServer:GetItemsByCondition(fIsSpecifyBindItem)
    elseif tonumber(value.item2Bind) == 1 then
      items = Server.InventoryServer:GetItemsByCondition(fIsSpecifyUnBindItem)
    end
    if table.isempty(items) or #items < tonumber(value.item2Quan) then
      canLevelUp = false
      break
    end
  end
  return canLevelUp
end

-- Original source @CollectionRoomDataTrie.lua, lines 235-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:GetCabinetUpgradeData]
CollectionRoo_truncated.GetCabinetUpgradeData = function(gridInfo)
  local upgradeItems = {}
  if gridInfo.Level1Item and gridInfo.Level1ItemBind and gridInfo.Level1ItemQuan then
    local itemList1 = {}
    itemList1.items = string.split(gridInfo.Level1Item, ",")
    itemList1.bindInfo = string.split(gridInfo.Level1ItemBind, ",")
    itemList1.quantity = string.split(gridInfo.Level1ItemQuan, ",")
    table.insert(upgradeItems, itemList1)
  end
  if gridInfo.Level2Item and gridInfo.Level2ItemBind and gridInfo.Level2ItemQuan then
    local itemList2 = {}
    itemList2.items = string.split(gridInfo.Level2Item, ",")
    itemList2.bindInfo = string.split(gridInfo.Level2ItemBind, ",")
    itemList2.quantity = string.split(gridInfo.Level2ItemQuan, ",")
    table.insert(upgradeItems, itemList2)
  end
  return upgradeItems
end

-- Original source @CollectionRoomDataTrie.lua, lines 264-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.CollectionRoo<truncated>][string:IsClickRedPoint]
CollectionRoo_truncated.IsClickRedPoint = function(itemId, bShelve)
  local displayAndSpecialItemList
  if bShelve then
    displayAndSpecialItemList = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.CollectionRoomShelveMap)
  else
    displayAndSpecialItemList = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.CollectionRoomLevelMap)
  end
  return displayAndSpecialItemList[tostring(itemId)]
end

return CollectionRoo_truncated
