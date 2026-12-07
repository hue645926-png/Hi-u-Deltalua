-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic
-- Debug sources: @CollectionRoomUILogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomUILogic = {}

-- Original source @CollectionRoomUILogic.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic].<metatable>[string:__index]
CollectionRoomUILogic.index = function(tbl, k)
  local source = require("DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic")
  return source[k]
end

-- Original source @CollectionRoomUILogic.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_OnStackUIChanged].<upvalue:getField>
CollectionRoomUILogic.OnStackUIChanged = function()
  return Module.CollectionRoom.Field
end

-- Original source @CollectionRoomUILogic.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_UILogicBindEvents]
CollectionRoomUILogic.UILogicBindEvents = function()
  Facade.UIManager.Events.evtStackUIChanged:AddListener(CollectionRoomLogic._OnStackUIChanged)
  Module.MusicPlayer.Config.Events.evtOnMusicPlayerPlayStateChange:AddListener(CollectionRoomLogic._OnMusicPlayerPlayStateChange)
  Server.CollectionRoomServer.Events.evtCollectionRoomCabinetGridChange:AddListener(CollectionRoomLogic._UIOnCollectionRoomCabinetGridChange)
  Server.BlackSiteServer.Events.evtCollectionRoomLevelUpdate:AddListener(CollectionRoomLogic._OnDeviceUpgradeSuccess)
end

-- Original source @CollectionRoomUILogic.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_UILogicUnBindEvents]
CollectionRoomUILogic.UILogicUnBindEvents = function()
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(CollectionRoomLogic._OnStackUIChanged)
  Module.MusicPlayer.Config.Events.evtOnMusicPlayerPlayStateChange:RemoveListener(CollectionRoomLogic._OnMusicPlayerPlayStateChange)
  Server.CollectionRoomServer.Events.evtCollectionRoomCabinetGridChange:RemoveListener(CollectionRoomLogic._UIOnCollectionRoomCabinetGridChange)
  Server.BlackSiteServer.Events.evtCollectionRoomLevelUpdate:RemoveListener(CollectionRoomLogic._OnDeviceUpgradeSuccess)
end

-- Original source @CollectionRoomUILogic.lua, lines 48-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_OnStateChange_UI]
CollectionRoomUILogic.OnStateChange_UI = function(stateChanged, stateArray)
  local inSubStageChange, inSceneChange, showMainPanelChange = table.unpack(stateChanged)
  local bInSubStage, bInScene, bShowMainPanel = table.unpack(stateArray)
  if inSceneChange then
    Facade.UIManager:SetStackBottomKeepMode(not bInScene, "CollectionRoom")
    if bInScene then
      CollectionRoomLogic._BindEscInputEvent()
      getField().bIsPoppingAllUIForEnterCollectionRoom = true
      if CollectionRoomConfig.bUseUIBlackBox then
        Facade.UIManager:SaveCustomBlackBoxWithTransition("CollectionRoom")
      else
        Facade.UIManager:CloseAllPopUI()
        Facade.UIManager:PopAllUI(true, true, MapPopAllUIReason2Str.EnterCollectionRoom)
      end
      getField().bIsPoppingAllUIForEnterCollectionRoom = false
    else
      CollectionRoomLogic._UnBindEscInputEvent()
      if CollectionRoomLogic.IsNeedToClearMemory() then
        Module.Looting:DestroyMainPanel()
      end
    end
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 72-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetUpgradeItems]
CollectionRoomUILogic.GetUpgradeItems = function(cabinetType, slotID)
  if getField().upgradeItems and getField().upgradeItems[cabinetType] and getField().upgradeItems[cabinetType][slotID] then
    return getField().upgradeItems[cabinetType][slotID]
  else
    logerror("CollectionRoomLogic.GetUpgradeItems attempt to index nil")
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 80-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetItemIdByCabinetTypeAndGridId]
CollectionRoomUILogic.GetItemIdByCabinetTypeAndGridId = function(cabinetType, gridId)
  local table = Facade.TableManager:GetTable("CollectionRoomCollection")
  if table then
    for _, config in pairs(table) do
      if (cabinetType == EShowCabinetType.Display and config.SlotType == 1 or cabinetType == EShowCabinetType.Special and config.SlotType == 2) and config.SlotID == gridId then
        return tonumber(config.ItemID)
      end
    end
  end
  return 0
end

-- Original source @CollectionRoomUILogic.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:IsLimitedGrid]
CollectionRoomUILogic.IsLimitedGrid = function(cabinetType, gridId)
  return cabinetType == EShowCabinetType.Display and getField().limitedGridId[gridId] or false
end

-- Original source @CollectionRoomUILogic.lua, lines 99-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:IsVirtualGrid]
CollectionRoomUILogic.IsVirtualGrid = function(cabinetType, gridId)
  if cabinetType == EShowCabinetType.Display then
    local item = Server.CollectionRoomServer:GetCabinetItemByGrid(cabinetType, 1, gridId)
    if not item then
      return true
    end
  end
  return false
end

-- Original source @CollectionRoomUILogic.lua, lines 112-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetItemCapacityByCabinet]
CollectionRoomUILogic.GetItemCapacityByCabinet = function(cabinetType, cabinetId)
  local capacity = 0
  if cabinetType == EShowCabinetType.Display or cabinetType == EShowCabinetType.Special then
    return getField().notLimitedGridId[cabinetType] and #getField().notLimitedGridId[cabinetType] or 0
  elseif cabinetType == EShowCabinetType.WeaponRack then
    return Server.CollectionRoomServer:GetWeaponRackSlotNum()
  else
    local table = Facade.TableManager:GetTable("CollectionDIYCabinet")
    if table then
      for _, config in pairs(table) do
        if config.DIYRackID == cabinetId then
          capacity = capacity + 1
        end
      end
    end
  end
  return capacity
end

-- Original source @CollectionRoomUILogic.lua, lines 131-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetGridIdByCabinetTypeAndRank]
CollectionRoomUILogic.GetGridIdByCabinetTypeAndRank = function(cabinetType, cabinetRank)
  if cabinetType == EShowCabinetType.Display or cabinetType == EShowCabinetType.Special then
    return getField().notLimitedGridId[cabinetType] and getField().notLimitedGridId[cabinetType][cabinetRank] or 0
  end
  return 0
end

-- Original source @CollectionRoomUILogic.lua, lines 138-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetDIYCabinetNum]
CollectionRoomUILogic.GetDIYCabinetNum = function()
  local table = Facade.TableManager:GetTable("CollectionDIYCabinet")
  local diyRackIDs = {}
  local diyCabinetNum = 0
  if table then
    for _, config in pairs(table) do
      if not diyRackIDs[config.DIYRackID] then
        diyRackIDs[config.DIYRackID] = true
        diyCabinetNum = diyCabinetNum + 1
      end
    end
  end
  return diyCabinetNum
end

-- Original source @CollectionRoomUILogic.lua, lines 154-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetDisplayOrSpecialGridConfig]
CollectionRoomUILogic.GetDisplayOrSpecialGridConfig = function(cabinetType, gridId)
  local table = Facade.TableManager:GetTable("CollectionRoomCollection")
  if table then
    for _, config in pairs(table) do
      if (cabinetType == EShowCabinetType.Display and config.SlotType == 1 or cabinetType == EShowCabinetType.Special and config.SlotType == 2) and config.SlotID == gridId then
        return config
      end
    end
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 168-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetDIYCabinetBoothNum]
CollectionRoomUILogic.GetDIYCabinetBoothNum = function(cabinetID)
  local collectionDIYCabinetData = getField().collectionDIYCabinetData
  if not collectionDIYCabinetData[cabinetID] then
    return 0
  end
  local num = 0
  for _, _ in pairs(collectionDIYCabinetData[cabinetID]) do
    num = num + 1
  end
  return num
end

-- Original source @CollectionRoomUILogic.lua, lines 181-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetDIYCabinetGridConfig]
CollectionRoomUILogic.GetDIYCabinetGridConfig = function(cabinetId, gridId)
  local table = Facade.TableManager:GetTable("CollectionDIYCabinet")
  if table then
    for _, config in pairs(table) do
      if config.DIYRackID == cabinetId and config.RackSlotID == gridId then
        return config
      end
    end
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 193-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetGridInfoByType]
CollectionRoomUILogic.GetGridInfoByType = function()
  local gridInfoTable = Facade.TableManager:GetTable("CollectionRoomCollection")
  local type2GridInfo = {}
  if gridInfoTable then
    for _, config in ipairs(gridInfoTable) do
      declare_if_nil(type2GridInfo, config.Type, {})
      if CollectionRoomLogic.IsDisplayByItemId(config.itemID) then
        table.insert(type2GridInfo[config.Type], config)
      end
    end
  end
  return type2GridInfo
end

-- Original source @CollectionRoomUILogic.lua, lines 209-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:IsSeasonLimitedItem]
CollectionRoomUILogic.IsSeasonLimitedItem = function(itemID)
  local bIsLimited = false
  local collectionInfos = Facade.TableManager:GetTable("CollectionRoomCollection")
  if collectionInfos then
    for _, config in pairs(collectionInfos) do
      if itemID == config.ItemID and config.IsLimited then
        bIsLimited = true
        break
      end
    end
  end
  return bIsLimited
end

-- Original source @CollectionRoomUILogic.lua, lines 224-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:ShowUpgradePanel]
CollectionRoomUILogic.ShowUpgradePanel = function(cabinetType, gridId, item, bLeaveFocusModeOnHide)
  loginfo("CollectionRoomLogic.ShowUpgradePanel", cabinetType, gridId, item, bLeaveFocusModeOnHide)
  local bIsLimited = false
  local table = Facade.TableManager:GetTable("CollectionRoomCollection")
  if table then
    for _, config in pairs(table) do
      if (config.SlotType == 1 and cabinetType == EShowCabinetType.Display or config.SlotType == 2 and cabinetType == EShowCabinetType.Special) and config.SlotID == gridId then
        bIsLimited = config.IsLimited
        break
      end
    end
  end
  local UIName = "CollectionUpgradePanel"
  if bIsLimited then
    UIName = UIName .. "WithLevel"
  elseif Facade.UIManager:GetStackUIByUINavId(UIName2ID.CollectionRoomMainPanelNoPak) then
    UIName = UIName .. "NoPak"
  end
  Facade.UIManager:AsyncShowUI(UIName2ID[UIName], nil, nil, cabinetType, gridId, item, bIsLimited, bLeaveFocusModeOnHide)
end

-- Original source @CollectionRoomUILogic.lua, lines 250-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_OnMusicPlayerPlayStateChange]
CollectionRoomUILogic.OnMusicPlayerPlayStateChange = function()
  if ItemOperaTool.bIsInCollectionRoom then
    if not Module.MusicPlayer:IsPlayingMusic() then
      Facade.SoundManager:StopBGM()
      Module.MusicPlayer:SetMuiscMode_2D()
    else
      Module.MusicPlayer:SetMuiscMode_3D()
    end
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 262-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_UIOnCollectionRoomCabinetGridChange]
CollectionRoomUILogic.UIOnCollectionRoomCabinetGridChange = function(cabinetGridDiffType, cabinetType, cabinetId, gridId, bFraming)
  loginfo("CollectionRoomLogic._UIOnCollectionRoomCabinetGridChange", cabinetGridDiffType, cabinetType, cabinetId, gridId, bFraming)

  local function handleFunc()
    if cabinetGridDiffType == ECabinetGridDiffType.LockState and cabinetType == EShowCabinetType.WeaponRack then
      Facade.ConfigManager:SetUserBoolean(CollectionRoomConfig.UserValueName.Play_1UnlockAnim, true)
    end
  end

  if bFraming then
    Facade.LuaFramingManager:RegisterFrameTask(handleFunc)
  else
    handleFunc()
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 279-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:IsCabinetCanLevelUp]
CollectionRoomUILogic.IsCabinetCanLevelUp = function(cabinetType, gridId)
  if not Server.CollectionRoomServer:IsCabinetUnlocked(cabinetType) then
    return false
  end
  local gridLevel = Server.CollectionRoomServer:GetCabinetGridLevel(cabinetType, CollectionRoomConfig.EDisplayCabinet.DisplayCabinet_1, gridId)
  gridLevel = gridLevel or 0
  local itemList = CollectionRoomLogic.GetUpgradeItems(cabinetType, gridId)[gridLevel + 1]
  local bShelveItem = Server.CollectionRoomServer:GetCabinetItemByGrid(cabinetType, CollectionRoomConfig.EDisplayCabinet.DisplayCabinet_1, gridId)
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

-- Original source @CollectionRoomUILogic.lua, lines 335-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:ClickRedPoint]
CollectionRoomUILogic.ClickRedPoint = function(itemId, bShelve)
  local displayAndSpecialItemList
  if bShelve then
    displayAndSpecialItemList = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.CollectionRoomShelveMap)
  else
    displayAndSpecialItemList = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.CollectionRoomLevelMap)
  end
  displayAndSpecialItemList[tostring(itemId)] = true
  local tipsRecordKey = bShelve and Server.TipsRecordServer.keys.CollectionRoomShelveMap or Server.TipsRecordServer.keys.CollectionRoomLevelMap
  Server.TipsRecordServer:SetMap(tipsRecordKey, displayAndSpecialItemList)
  Server.CollectionRoomServer.Events.evtIsClickedReddot:Invoke()
end

-- Original source @CollectionRoomUILogic.lua, lines 349-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:IsClickRedPoint]
CollectionRoomUILogic.IsClickRedPoint = function(itemId, bShelve)
  local displayAndSpecialItemList
  if bShelve then
    displayAndSpecialItemList = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.CollectionRoomShelveMap)
  else
    displayAndSpecialItemList = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.CollectionRoomLevelMap)
  end
  return displayAndSpecialItemList[tostring(itemId)]
end

-- Original source @CollectionRoomUILogic.lua, lines 361-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:ShevleDIYCabinet]
CollectionRoomUILogic.ShevleDIYCabinet = function(item, diyCabinetId, DIYCabinetInfo)
  CollectionRoomLogic.DIYCabinetInteractNumSelfIncreaseOne(diyCabinetId)
  local rackSlotInfoList = {}
  for sortID, rackSlotList in pairs(DIYCabinetInfo) do
    rackSlotInfoList[sortID - 1] = rackSlotList
  end
  local isValid, faildReason
  for i = #rackSlotInfoList, 1, -1 do
    for _, rackSlotInfo in ipairs(rackSlotInfoList[i]) do
      isValid, faildReason = CollectionRoomLogic.CanPutInDIYCabinetGrid(item, rackSlotInfo)
      if isValid then
        local alreaydItem = Server.CollectionRoomServer:GetCabinetItemByGrid(EShowCabinetType.DIY, diyCabinetId, rackSlotInfo.RackSlotID)
        if not alreaydItem then
          CollectionRoomLogic.DoPlaceCabinet(item, EShowCabinetType.DIY, diyCabinetId, rackSlotInfo.RackSlotID)
          return
        end
      elseif faildReason == CollectionRoomConfig.EDIYPlaceFailReason.ItemTypeMisMatch or faildReason == CollectionRoomConfig.EDIYPlaceFailReason.BindItemCantPlace then
        CollectionRoomLogic.ShowPlaceDIYFaildTip(faildReason)
        return
      end
    end
  end
  Module.CommonTips:ShowSimpleTip(CollectionRoomConfig.PlaceFailReasonTips[2])
end

-- Original source @CollectionRoomUILogic.lua, lines 393-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:ShevleWeaponRack]
CollectionRoomUILogic.ShevleWeaponRack = function(item)
  if not item then
    return
  end
  for gridId = 1, 13 do
    local alreadyItem = Server.CollectionRoomServer:GetCabinetItemByGrid(EShowCabinetType.WeaponRack, 1, gridId)
    if not alreadyItem then
      local cabinetInfo = {
        CanbinetType = EShowCabinetType.WeaponRack,
        SlotType = 1,
        RackSlotID = gridId
      }
      local isValid, faildReason = CollectionRoomLogic.CheckCabinetCanPutInItem(item, cabinetInfo)
      if not isValid then
        CollectionRoomLogic.ShowPlaceDIYFaildTip(faildReason)
      else
        CollectionRoomLogic.DoPlaceCabinet(item, EShowCabinetType.WeaponRack, 1, gridId)
      end
      return
    end
  end
  Module.CommonTips:ShowSimpleTip(CollectionRoomConfig.PlaceFailReasonTips[2])
end

-- Original source @CollectionRoomUILogic.lua, lines 441-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:DoPlaceItemToCabinet]
CollectionRoomUILogic.DoPlaceItemToCabinet = function(item)
  if ItemOperaTool.CheckIsWeaponRackPanel() then
    CollectionRoomLogic.ShevleWeaponRack(item)
  elseif ItemOperaTool.CheckIsDIYCabinetPanel() then
    local cabinetData = getField().collectionDIYCabinetData
    for cabinetID, cabinetInfo in ipairs(cabinetData) do
      CollectionRoomLogic.ShevleDIYCabinet(item, cabinetID, cabinetInfo)
    end
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 455-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:UnShelveDIYCabinet]
CollectionRoomUILogic.UnShelveDIYCabinet = function(itemStruct, targetSlot, weaponRackInfo)
  if itemStruct:IsCollectionCabinetItem() then
    if not targetSlot then
      local allDepositIds = Server.InventoryServer:GetAllDepositIds()
      local curSelectDepositId = Module.Inventory:GetCurDepositId()
      table.insert(allDepositIds, 1, curSelectDepositId)
      allDepositIds = table.unique(allDepositIds, true)
      for _, depositId in ipairs(allDepositIds) do
        local depositSlot = Server.InventoryServer:GetSlot(depositId)
        if depositSlot and depositSlot:CheckItemFitSlot(itemStruct) then
          local targetLocation = depositSlot:TryFindLocationForItem(itemStruct)
          if targetLocation then
            weaponRackInfo = weaponRackInfo or itemStruct._cabinetInfo
            CollectionRoomLogic.WithdrawShowCabinet(itemStruct.cabinetId, itemStruct.gridId, targetLocation, weaponRackInfo)
            return
          end
        end
      end
    end
    Module.CommonTips:ShowSimpleTip(CollectionRoomConfig.Loc.UnablePutinWH)
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 481-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetCollectionItemsNum]
CollectionRoomUILogic.GetCollectionItemsNum = function(itemID, bUnBind)
  local function UnBindCondition(item)
    return item.id == tonumber(itemID) and not item:CheckIsBind()
  end

  local function BindCondition(item)
    return item.id == tonumber(itemID)
  end

  local bindConditionFunc = bUnBind and UnBindCondition or BindCondition
  return Server.InventoryServer:GetItemNumByCondition(bindConditionFunc)
end

-- Original source @CollectionRoomUILogic.lua, lines 494-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetCollectionItemsByCondition]
CollectionRoomUILogic.GetCollectionItemsByCondition = function(itemID, bUnBind)
  local function fIsUnBindItem(item)
    return item.id == tonumber(itemID) and not item:CheckIsBind()
  end

  local function fIsBindSpecifyItem(item)
    return item.id == tonumber(itemID)
  end

  local bindConditionFunc = bUnBind and fIsUnBindItem or fIsBindSpecifyItem
  return Server.InventoryServer:GetItemsByCondition(bindConditionFunc)
end

-- Original source @CollectionRoomUILogic.lua, lines 506-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetDisplayCabinetValue]
CollectionRoomUILogic.GetDisplayCabinetValue = function(cabinetID)
  local displayCabinetPrice = 0
  local displayCabinet = Server.CollectionRoomServer.idToCabinetDataMap and Server.CollectionRoomServer.idToCabinetDataMap[EShowCabinetType.Display]
  local cabinet = displayCabinet and displayCabinet[cabinetID]
  for gridId, grid in pairs(cabinet.grids) do
    if not CollectionRoomLogic.IsLimitedGrid(EShowCabinetType.Display, gridId) and grid.price then
      displayCabinetPrice = displayCabinetPrice + grid.price
    end
  end
  return displayCabinetPrice
end

-- Original source @CollectionRoomUILogic.lua, lines 521-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetTypeItemNum]
CollectionRoomUILogic.GetTypeItemNum = function(itemType)
  local gridInfoTable = Facade.TableManager:GetTable("CollectionRoomCollection")
  local itemsNum = 0
  local unLockNums = 0
  if gridInfoTable then
    for _, config in ipairs(gridInfoTable) do
      if itemType == 9 then
        if CollectionRoomLogic.IsDisplayByItemId(config.itemID) then
          itemsNum = itemsNum + 1
          local cabinetItem = Server.CollectionRoomServer:GetCabinetItemByGrid(config.SlotType, 1, config.SlotID)
          if cabinetItem then
            unLockNums = unLockNums + 1
          end
        end
      elseif itemType == 10 then
        if CollectionRoomLogic.IsSeasonLimitedItem(tostring(config.itemID)) and CollectionRoomLogic.IsDisplayByItemId(config.itemID) then
          itemsNum = itemsNum + 1
          local cabinetItem = Server.CollectionRoomServer:GetCabinetItemByGrid(config.SlotType, 1, config.SlotID)
          if cabinetItem then
            unLockNums = unLockNums + 1
          end
        end
      elseif config.Type == itemType and CollectionRoomLogic.IsDisplayByItemId(config.itemID) then
        itemsNum = itemsNum + 1
        local cabinetItem = Server.CollectionRoomServer:GetCabinetItemByGrid(config.SlotType, 1, config.SlotID)
        if cabinetItem then
          unLockNums = unLockNums + 1
        end
      end
    end
  end
  return itemsNum, unLockNums
end

-- Original source @CollectionRoomUILogic.lua, lines 564-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetTypeLimitedItemNum]
CollectionRoomUILogic.GetTypeLimitedItemNum = function(itemType, slotSubType)
  local gridInfoTable = Facade.TableManager:GetTable("CollectionRoomCollection")
  local itemsNum = 0
  local unLockNums = 0
  if gridInfoTable then
    for _, config in ipairs(gridInfoTable) do
      if config.IsLimited and CollectionRoomLogic.IsDisplayByItemId(config.itemID) then
        local match = false
        if itemType == 9 then
          match = true
        elseif itemType == 10 then
          match = CollectionRoomLogic.IsSeasonLimitedItem(tostring(config.itemID))
        else
          match = config.Type == itemType
        end
        local subTypeMatch = slotSubType == nil or config.SlotSubType == slotSubType
        if match and subTypeMatch then
          itemsNum = itemsNum + 1
          local cabinetItem = Server.CollectionRoomServer:GetCabinetItemByGrid(config.SlotType, 1, config.SlotID)
          if cabinetItem then
            unLockNums = unLockNums + 1
          end
        end
      end
    end
  end
  return itemsNum, unLockNums
end

-- Original source @CollectionRoomUILogic.lua, lines 599-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetUpgradeCost]
CollectionRoomUILogic.GetUpgradeCost = function(upgradeItemList, cabinetType, cabinetId, gridId)
  local itemStructList, submitDataList, zeroStoredItemList = {}, {}, {}
  local gridLevelUpCost = Server.CollectionRoomServer:GetGridLevelUpSubmitItems(cabinetType, cabinetId, gridId)
  for index, value in ipairs(upgradeItemList) do
    local function fIsSpecifyBindItem(item)
      return item.id == value.itemID and not item:CheckIsBind()
    end
    
    local function fIsSpecifyUnBindItem(item)
      return item.id == value.itemID
    end
    
    local remainNum
    if not gridLevelUpCost[value.itemID] then
      remainNum = tonumber(value.item2Quan)
    elseif gridLevelUpCost[value.itemID] and gridLevelUpCost[value.itemID] <= value.item2Quan then
      remainNum = tonumber(value.item2Quan) - gridLevelUpCost[value.itemID]
    end
    local items, bBind
    if tonumber(value.item2Bind) == 0 then
      items = Server.InventoryServer:GetItemsByCondition(fIsSpecifyBindItem)
      bBind = 1
    elseif tonumber(value.item2Bind) == 1 then
      items = Server.InventoryServer:GetItemsByCondition(fIsSpecifyUnBindItem)
      bBind = -1
    end
    if table.isempty(items) then
      local item = ItemBase:NewIns(tonumber(value.itemID))
      table.insert(zeroStoredItemList, item)
    else
      if tonumber(value.itemID) == 15209500055 then
        table.sort(items, function(a, b)
          local aCount = a:GetPokerCountInPokerBox()
          local bCount = b:GetPokerCountInPokerBox()
          return aCount < bCount
        end)
      end
      local map = {}
      for _, item in ipairs(items) do
        local key
        key = item.id .. "-" .. item.bindType
        if not map[key] then
          map[key] = true
          itemStructList[item] = {
            itemStruct = item,
            matchSubmitObjId = value.itemID
          }
        end
      end
      table.insert(submitDataList, {
        submitObjId = value.itemID,
        numSubmited = tonumber(value.item2Quan) - remainNum,
        numNeeded = tonumber(value.item2Quan),
        submitItemStruct = items[1],
        bindType = bBind
      })
    end
  end
  return itemStructList, submitDataList, zeroStoredItemList
end

-- Original source @CollectionRoomUILogic.lua, lines 673-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:JudgeHaveItemCanShevle]
CollectionRoomUILogic.JudgeHaveItemCanShevle = function(cabinetType)
  local collectionItems = Facade.TableManager:GetTable("CollectionRoomCollection")
  for _, itemInfo in ipairs(collectionItems) do
    if itemInfo.SlotType == cabinetType and Server.CollectionRoomServer:IsCabinetUnlocked(itemInfo.SlotType) and CollectionRoomLogic.CheckCabinetShelveFun(itemInfo) then
      return true
    end
  end
  return false
end

-- Original source @CollectionRoomUILogic.lua, lines 683-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:CheckCabinetShelveFun]
CollectionRoomUILogic.CheckCabinetShelveFun = function(itemInfo)
  local bShevle = Server.CollectionRoomServer:GetCabinetItemByGrid(itemInfo.SlotType, 1, itemInfo.SlotID)
  local itemId = itemInfo.ItemID
  if bShevle or CollectionRoomLogic.IsClickRedPoint(itemId, true) or itemInfo.IsLimited then
    return false
  else
    local itemNumInWH = CollectionRoomLogic.GetCollectionItemsNum(tonumber(itemId), true)
    return 0 < itemNumInWH
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 700-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetFilterList]
CollectionRoomUILogic.GetFilterList = function(itemList, idx)
  local filterList = {}
  if idx == 0 then
    filterList = itemList
  elseif idx == 1 then
    filterList = CollectionRoomLogic.FilterByShelve(itemList, true)
  elseif idx == 2 then
    filterList = CollectionRoomLogic.FilterByShelve(itemList, false)
  elseif idx == 3 then
    filterList = CollectionRoomLogic.FilterByLimit(itemList)
  end
  return filterList
end

-- Original source @CollectionRoomUILogic.lua, lines 716-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:UpdateListBySort]
CollectionRoomUILogic.UpdateListBySort = function(itemList, idx)
  local function sortByValueUP(a, b)
    local itemA = ItemBase:NewIns(a.itemID)
    
    local itemB = ItemBase:NewIns(b.itemID)
    if itemA:GetSingleSellPrice() == itemB:GetSingleSellPrice() then
      return a.ID < b.ID
    else
      return itemA:GetSingleSellPrice() < itemB:GetSingleSellPrice()
    end
  end

  local function sortByValueDown(a, b)
    local itemA = ItemBase:NewIns(a.itemID)
    local itemB = ItemBase:NewIns(b.itemID)
    if itemA:GetSingleSellPrice() == itemB:GetSingleSellPrice() then
      return a.ID < b.ID
    else
      return itemA:GetSingleSellPrice() > itemB:GetSingleSellPrice()
    end
  end

  local function sortByLevelUP(a, b)
    local itemALevel = Server.CollectionRoomServer:GetCabinetGridLevel(a.cabinetType, CollectionRoomConfig.EDisplayCabinet.DisplayCabinet_1, a.gridID)
    itemALevel = a.isLimited and -1 or itemALevel
    local itemBLevel = Server.CollectionRoomServer:GetCabinetGridLevel(b.cabinetType, CollectionRoomConfig.EDisplayCabinet.DisplayCabinet_1, b.gridID)
    itemBLevel = b.isLimited and -1 or itemBLevel
    if itemALevel == itemBLevel then
      return a.ID < b.ID
    else
      return itemALevel < itemBLevel
    end
  end

  local function sortByLevelDown(a, b)
    local itemALevel = Server.CollectionRoomServer:GetCabinetGridLevel(a.cabinetType, CollectionRoomConfig.EDisplayCabinet.DisplayCabinet_1, a.gridID)
    itemALevel = a.isLimited and -1 or itemALevel
    local itemBLevel = Server.CollectionRoomServer:GetCabinetGridLevel(b.cabinetType, CollectionRoomConfig.EDisplayCabinet.DisplayCabinet_1, b.gridID)
    itemBLevel = b.isLimited and -1 or itemBLevel
    if itemALevel == itemBLevel then
      return a.ID < b.ID
    else
      return itemALevel > itemBLevel
    end
  end

  if idx == 0 then
  elseif idx == 1 then
    table.sort(itemList, sortByValueUP)
  elseif idx == 2 then
    table.sort(itemList, sortByValueDown)
  elseif idx == 3 then
    table.sort(itemList, sortByLevelUP)
  elseif idx == 4 then
    table.sort(itemList, sortByLevelDown)
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 774-785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:FilterByShelve]
CollectionRoomUILogic.FilterByShelve = function(itemList, bShelve)
  local list = {}
  for index, config in ipairs(itemList) do
    local itemPropInfo = Server.CollectionRoomServer:GetCabinetItemByGrid(config.cabinetType, CollectionRoomConfig.EDisplayCabinet.DisplayCabinet_1, config.gridID)
    if bShelve and itemPropInfo then
      table.insert(list, config)
    elseif not bShelve and not itemPropInfo then
      table.insert(list, config)
    end
  end
  return list
end

-- Original source @CollectionRoomUILogic.lua, lines 787-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:FilterByLimit]
CollectionRoomUILogic.FilterByLimit = function(itemList)
  local list = {}
  for index, config in ipairs(itemList) do
    local isLimitedItem = CollectionRoomLogic.IsSeasonLimitedItem(tostring(config.itemID))
    if isLimitedItem then
      table.insert(list, config)
    end
  end
  return list
end

-- Original source @CollectionRoomUILogic.lua, lines 804-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetSearchRecords]
CollectionRoomUILogic.GetSearchRecords = function()
  loginfo("CollectionRoomLogic.GetSearchRecords")
  return Facade.ConfigManager:GetUserArray("CollectionRoomSearchRecords", {})
end

-- Original source @CollectionRoomUILogic.lua, lines 809-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:RemoveSearchRecord]
CollectionRoomUILogic.RemoveSearchRecord = function(propId)
  loginfo("CollectionRoomLogic.RemoveSearchRecord")
  local tmpRecords = Facade.ConfigManager:GetUserArray("CollectionRoomSearchRecords", {})
  table.removebyvalue(tmpRecords, propId)
  Facade.ConfigManager:SetUserArray("CollectionRoomSearchRecords", tmpRecords)
end

-- Original source @CollectionRoomUILogic.lua, lines 816-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:AddSearchRecord]
CollectionRoomUILogic.AddSearchRecord = function(propId)
  loginfo("CollectionRoomLogic.AddSearchRecord")
  local tmpRecords = Facade.ConfigManager:GetUserArray("CollectionRoomSearchRecords", {})
  if not table.contains(tmpRecords, propId) then
    table.insert(tmpRecords, 1, propId)
  else
    table.removebyvalue(tmpRecords, propId)
    table.insert(tmpRecords, 1, propId)
  end
  if 30 < #tmpRecords then
    table.remove(tmpRecords, #tmpRecords)
  end
  Facade.ConfigManager:SetUserArray("CollectionRoomSearchRecords", tmpRecords)
end

-- Original source @CollectionRoomUILogic.lua, lines 832-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:DIYCabinetInteractNumSelfIncreaseOne]
CollectionRoomUILogic.DIYCabinetInteractNumSelfIncreaseOne = function(cabinetId)
  if cabinetId then
    getField().diyCabinetInteractNum[cabinetId] = (getField().diyCabinetInteractNum[cabinetId] or 0) + 1
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 840-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_BindEscInputEvent]
CollectionRoomUILogic.BindEscInputEvent = function()
  if not IsHD() then
    return
  end
  if not CollectionRoomLogic._OnNotifyInputTypeChangedHandle then
    CollectionRoomLogic._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CollectionRoomLogic._OnInputTypeChanged)
  end
  CollectionRoomLogic._OnInputTypeChanged()
end

-- Original source @CollectionRoomUILogic.lua, lines 850-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_OnInputTypeChanged]
CollectionRoomUILogic.OnInputTypeChanged = function()
  local curInputType = WidgetUtil.GetCurrentInputType()
  if curInputType == EGPInputType.Gamepad then
    if CollectionRoomLogic.actionBackHandle then
      local inputMonitor = Facade.UIManager:GetInputMonitor()
      inputMonitor:RemoveDisplayActoinBingingForHandle(CollectionRoomLogic.actionBackHandle)
      CollectionRoomLogic.actionBackHandle = nil
    end
    UGPGameplayDelegates.Get(GetGameInstance()).OnOpenSystemSettingHDEntrance:Bind(CollectionRoomLogic._ToggleSettingEntrance)
  else
    if not CollectionRoomLogic.actionBackHandle then
      local inputMonitor = Facade.UIManager:GetInputMonitor()
      CollectionRoomLogic.actionBackHandle = inputMonitor:AddDisplayActionBinding("Back", EInputEvent.IE_Pressed, CollectionRoomLogic._ToggleSettingEntrance, nil, EDisplayInputActionPriority.UI_HUD)
    end
    UGPGameplayDelegates.Get(GetGameInstance()).OnOpenSystemSettingHDEntrance:Clear()
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 875-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_UnBindEscInputEvent]
CollectionRoomUILogic.UnBindEscInputEvent = function()
  if not IsHD() then
    return
  end
  if CollectionRoomLogic._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(CollectionRoomLogic._OnNotifyInputTypeChangedHandle)
    CollectionRoomLogic._OnNotifyInputTypeChangedHandle = nil
  end
  if CollectionRoomLogic.actionBackHandle then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:RemoveDisplayActoinBingingForHandle(CollectionRoomLogic.actionBackHandle)
    CollectionRoomLogic.actionBackHandle = nil
  end
  UGPGameplayDelegates.Get(GetGameInstance()).OnOpenSystemSettingHDEntrance:Clear()
end

-- Original source @CollectionRoomUILogic.lua, lines 891-903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_ToggleSettingEntrance]
CollectionRoomUILogic.ToggleSettingEntrance = function()
  loginfo("CollectionRoomLogic._ToggleSettingEntrance")
  if not ItemOperaTool.bIsInCollectionRoom then
    return
  end
  if Facade.UIManager:GetStackUICount() > 0 then
    return
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBack)
  Facade.UIManager:AsyncShowUI(UIName2ID.SafeHouse3DExitPanel)
end

-- Original source @CollectionRoomUILogic.lua, lines 905-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:IsDisplayByItemId]
CollectionRoomUILogic.IsDisplayByItemId = function(itemID)
  local displayTable = Facade.TableManager:GetTable("Collection2DDisplay")
  for _, info in pairs(displayTable) do
    if info.ItemID == tostring(itemID) then
      local curTimetamp = Facade.ClockManager:GetLocalTimestamp()
      local specifiedTimeStr = info.LimitedRevealTime
      local Y, M, D, h, m, s = string.match(specifiedTimeStr, "(%d+)-(%d+)-(%d+),(%d+):(%d+):(%d+)")
      if not (Y and M and D and h and m) or not s then
        logerror("Collection2DDisplay LimitedRevealTime format error, itemID=" .. tostring(itemID))
        return true
      end
      local specifiedTimetamp = os.time({
        year = Y,
        month = M,
        day = D,
        hour = h,
        min = m,
        sec = s
      })
      return curTimetamp > specifiedTimetamp
    end
  end
  return true
end

-- Original source @CollectionRoomUILogic.lua, lines 923-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetDisplayCabinetGridLevelCache]
CollectionRoomUILogic.GetDisplayCabinetGridLevelCache = function(inGridId)
  return getField().displayGridIdToLevel[inGridId]
end

-- Original source @CollectionRoomUILogic.lua, lines 931-953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:DoPlaceCabinet]
CollectionRoomUILogic.DoPlaceCabinet = function(item, cabinetType, cabinetId, targetGridId)
  if not item then
    return
  end
  if Server.InventoryServer:GetItemByGid(item.gid) then
    local shelveItemInfo = Server.CollectionRoomServer:GetCabinetItemByGrid(cabinetType, cabinetId, targetGridId)
    if shelveItemInfo then
      local targetItem = ItemBase:New(shelveItemInfo.id, shelveItemInfo.num, shelveItemInfo.gid)
      Server.CollectionRoomServer:ExchangeShowCabinet(cabinetType, cabinetId, targetGridId, item, targetItem)
    else
      Server.CollectionRoomServer:ShelveShowCabinet(cabinetType, cabinetId, targetGridId, item.gid)
    end
  elseif item:IsCollectionCabinetItem() and item.gridId ~= targetGridId then
    Server.CollectionRoomServer:MoveShowCabinet(cabinetType, cabinetId, item.gridId, targetGridId)
  end
  if cabinetType == EShowCabinetType.WeaponRack then
    getField().weaponRackShelveNum = getField().weaponRackShelveNum + 1
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 956-971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:WithdrawShowCabinet]
CollectionRoomUILogic.WithdrawShowCabinet = function(cabinetId, gridId, itemLocation, cabinetInfo)
  local cabinetType
  if ItemOperaTool.CheckIsDIYCabinetPanel() then
    cabinetType = EShowCabinetType.DIY
  elseif cabinetInfo then
    cabinetType = cabinetInfo.CanbinetType
    cabinetId = cabinetInfo.SlotType
    gridId = cabinetInfo.RackSlotID
  end
  if cabinetType == EShowCabinetType.WeaponRack then
    getField().weaponRackWithdrawNum = getField().weaponRackWithdrawNum + 1
  end
  Server.CollectionRoomServer:WithdrawShowCabinet(cabinetType, cabinetId, gridId, itemLocation)
end

-- Original source @CollectionRoomUILogic.lua, lines 974-977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:PlaceCollectionByItemID]
CollectionRoomUILogic.PlaceCollectionByItemID = function(cabinetType, cabinetId, gridId, itemId)
  local items = CollectionRoomLogic.GetCollectionItemsByCondition(itemId, true)
  CollectionRoomLogic.DoPlaceCabinet(items[1], cabinetType, cabinetId, gridId)
end

-- Original source @CollectionRoomUILogic.lua, lines 980-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:UnEquipItemAnyWhere]
CollectionRoomUILogic.UnEquipItemAnyWhere = function(cabinetType, cabinetId, gridId, item)
  local targetSlot
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  allDepositIds = table.unique(allDepositIds, true)
  for _, depositId in ipairs(allDepositIds) do
    local depositSlot = Server.InventoryServer:GetSlot(depositId)
    if depositSlot and depositSlot:CheckItemFitSlot(item) then
      local itemLocation = depositSlot:TryFindLocationForItem(item)
      if itemLocation then
        Server.CollectionRoomServer:WithdrawShowCabinet(cabinetType, cabinetId, gridId, itemLocation)
        return
      end
    end
  end
  Module.CommonTips:ShowSimpleTip(CollectionRoomConfig.Loc.UnablePutinWH)
end

-- Original source @CollectionRoomUILogic.lua, lines 1008-1021.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetCollectionRoomTotalValue]
CollectionRoomUILogic.GetCollectionRoomTotalValue = function()
  local upgradeValue = CollectionRoomLogic.GetCollectionRoomUpgradeValue()
  local displayCabinetValue, seasonLimitedValue = CollectionRoomLogic.GetCollectionRoomCabinetValue(EShowCabinetType.Display)
  local specialCabinetValue = CollectionRoomLogic.GetCollectionRoomCabinetValue(EShowCabinetType.Special)
  local totalValue = upgradeValue + displayCabinetValue + seasonLimitedValue + specialCabinetValue
  local diyCabinetValues = {}
  for cabinetId = 1, CollectionRoomLogic.GetDIYCabinetNum() do
    diyCabinetValues[cabinetId] = CollectionRoomLogic.GetCollectionRoomCabinetValue(EShowCabinetType.DIY, cabinetId)
    totalValue = totalValue + diyCabinetValues[cabinetId]
  end
  local weaponRackValue = CollectionRoomLogic.GetCollectionRoomCabinetValue(EShowCabinetType.WeaponRack)
  totalValue = totalValue + weaponRackValue
  return totalValue, upgradeValue, displayCabinetValue, specialCabinetValue, diyCabinetValues, seasonLimitedValue, weaponRackValue
end

-- Original source @CollectionRoomUILogic.lua, lines 1024-1096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetCollectionRoomUpgradeValue]
CollectionRoomUILogic.GetCollectionRoomUpgradeValue = function()
  local blackSiteUpgradeValue = 0
  local gridUpgradeCostValue = 0
  for cabinetType, cabinetGroup in pairs(Server.CollectionRoomServer.idToCabinetDataMap) do
    for cabinetId, cabinetData in pairs(cabinetGroup) do
      for gridId, cabinetGridData in pairs(cabinetData.grids) do
        if (cabinetType == EShowCabinetType.Display or cabinetType == EShowCabinetType.Special) and 0 < cabinetGridData.level then
          for level = 1, cabinetGridData.level do
            if getField().upgradeItems and getField().upgradeItems[cabinetType] and getField().upgradeItems[cabinetType][cabinetGridData.id] and getField().upgradeItems[cabinetType][cabinetGridData.id][level] then
              local upgradeItems = getField().upgradeItems[cabinetType][cabinetGridData.id][level]
              for index = 1, #upgradeItems.items do
                local itemId = upgradeItems.items[index]
                if not string.isempty(itemId) then
                  local quantity = tonumber(upgradeItems.quantity[index])
                  if itemId == "17020000010" then
                    gridUpgradeCostValue = gridUpgradeCostValue + quantity
                  else
                    gridUpgradeCostValue = gridUpgradeCostValue + Server.ShopServer:GetShopDynamicGuidePrice(tonumber(itemId)) * quantity
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  local weaponRackTaskFinishValue = 0
  local tasks = Server.CollectionRoomServer:GetWeaponRackTaskList()
  if tasks then
    for _, task in pairs(tasks) do
      local config = getField():GetWeaponRackUnlockConfig(task.task_id)
      if config then
        for _, costItem in pairs(task.cost_item_list) do
          weaponRackTaskFinishValue = weaponRackTaskFinishValue + Server.ShopServer:GetShopDynamicGuidePrice(costItem.item_id) * costItem.num
        end
        if task.is_prized then
          weaponRackTaskFinishValue = weaponRackTaskFinishValue + config.SlotUnlockMoney
        end
      end
    end
  end
  return blackSiteUpgradeValue + gridUpgradeCostValue + weaponRackTaskFinishValue
end

-- Original source @CollectionRoomUILogic.lua, lines 1098-1129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetCollectionRoomCabinetValue]
CollectionRoomUILogic.GetCollectionRoomCabinetValue = function(cabinetType, cabinetId)
  if cabinetType ~= EShowCabinetType.DIY then
    cabinetId = 1
  end
  local totalValue = 0
  local seasonLimitedValue = 0
  local cabinetGroup = Server.CollectionRoomServer.idToCabinetDataMap[cabinetType]
  if cabinetGroup then
    local cabinetData = cabinetGroup[cabinetId]
    if cabinetData then
      for _, cabinetGridData in pairs(cabinetData.grids) do
        if cabinetGridData.item and cabinetGridData.item.id ~= 0 then
          local value = 0
          if cabinetType == EShowCabinetType.WeaponRack then
            local item = Server.CollectionRoomServer:GetWeaponItemBaseStruct(cabinetGridData.item.gid)
            if item then
              value = item:GetTotalSellPrice()
            end
          else
            value = Server.ShopServer:GetShopDynamicGuidePrice(cabinetGridData.item.id)
          end
          if cabinetType == EShowCabinetType.Display and CollectionRoomLogic.IsLimitedGrid(cabinetType, cabinetGridData.id) then
            seasonLimitedValue = seasonLimitedValue + value
          else
            totalValue = totalValue + value
          end
        end
      end
    end
  end
  return totalValue, seasonLimitedValue
end

-- Original source @CollectionRoomUILogic.lua, lines 1131-1151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetItemNumByCabinet]
CollectionRoomUILogic.GetItemNumByCabinet = function(cabinetType, cabinetId)
  if cabinetType ~= EShowCabinetType.DIY then
    cabinetId = 1
  end
  if not Server.CollectionRoomServer.idToCabinetDataMap[cabinetType] then
    return 0
  end
  local cabinetData = Server.CollectionRoomServer.idToCabinetDataMap[cabinetType][cabinetId]
  if not cabinetData then
    return 0
  end
  local num = 0
  for _, grid in pairs(cabinetData.grids) do
    if grid.item and (cabinetType ~= EShowCabinetType.Display or not CollectionRoomLogic.IsLimitedGrid(cabinetType, grid.id)) then
      num = num + 1
    end
  end
  return num
end

-- Original source @CollectionRoomUILogic.lua, lines 1154-1182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:CanPutInDIYCabinetGrid]
CollectionRoomUILogic.CanPutInDIYCabinetGrid = function(item, cabinetInfo)
  local shelveItemInfo = Server.CollectionRoomServer:GetCabinetItemByGrid(cabinetInfo.CanbinetType, 1, cabinetInfo.RackSlotID)
  if shelveItemInfo then
    if item:IsCollectionCabinetItem() then
      local targetItem = ItemBase:New(shelveItemInfo.id, shelveItemInfo.num, shelveItemInfo.gid)
      if CollectionRoomLogic.CheckCabinetCanPutInItem(item, cabinetInfo) and CollectionRoomLogic.CheckCabinetCanPutInItem(targetItem, item._cabinetInfo) then
        return true
      else
        return false, CollectionRoomConfig.EDIYPlaceFailReason.SizeSwapMisMatch
      end
    else
      local isValid, reason = CollectionRoomLogic.CheckCabinetCanPutInItem(item, cabinetInfo)
      if isValid and CollectionRoomLogic.CheckCabinetCanExchangeItem(shelveItemInfo, item) then
        return true
      else
        if isValid then
          reason = CollectionRoomConfig.EDIYPlaceFailReason.ExchangeFailed
        end
        return false, reason
      end
    end
  else
    return CollectionRoomLogic.CheckCabinetCanPutInItem(item, cabinetInfo)
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 1191-1206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetWeaponRackJumpAreaByGridId]
CollectionRoomUILogic.GetWeaponRackJumpAreaByGridId = function(gridId)
  if gridId == 1 then
    return 4
  end
  local totalExcludeFirst = 12
  local halfCount = totalExcludeFirst / 2
  local offsetID = gridId - 1
  if halfCount >= offsetID then
    return math.ceil(offsetID / 2)
  else
    local halfOffsetID = offsetID - halfCount
    return math.ceil(halfOffsetID / 2) + 4
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 1209-1288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:CheckCabinetCanPutInItem]
CollectionRoomUILogic.CheckCabinetCanPutInItem = function(item, cabinetInfo)
  if not item then
    return
  end
  if not item.id then
    return
  end
  if cabinetInfo.CanbinetType == EShowCabinetType.WeaponRack then
    local itemMainType = ItemHelperTool.GetMainTypeById(item.id)
    if itemMainType ~= EItemType.Weapon and itemMainType ~= EItemType.Receiver then
      return false, CollectionRoomConfig.EDIYPlaceFailReason.ItemTypeMisMatch
    end
    local isExpiredItem = item.IsExpiredItem and item:IsExpiredItem()
    if isExpiredItem then
      return false, CollectionRoomConfig.EDIYPlaceFailReason.TimeLimitedWeapon
    end
    local propInfo = item.GetRawPropInfo and item:GetRawPropInfo()
    if propInfo then
      local bHasExpirationPart = WeaponAssemblyTool.HasExpirationPart(propInfo)
      if bHasExpirationPart then
        return false, CollectionRoomConfig.EDIYPlaceFailReason.TimeLimitedWeapon
      end
    end
    local bItemAlreadyOnWeaponRack = item.IsCollectionCabinetItem and item:IsCollectionCabinetItem() and item._cabinetInfo and item._cabinetInfo.CanbinetType == EShowCabinetType.WeaponRack
    local shelveItemInfo = Server.CollectionRoomServer:GetCabinetItemByGrid(EShowCabinetType.WeaponRack, 1, cabinetInfo.RackSlotID)
    if not shelveItemInfo and not bItemAlreadyOnWeaponRack then
      local placedNum = CollectionRoomLogic.GetItemNumByCabinet(EShowCabinetType.WeaponRack)
      local totalNum = Server.CollectionRoomServer:GetWeaponRackSlotNum()
      if placedNum >= totalNum then
        return false, CollectionRoomConfig.EDIYPlaceFailReason.WeaponRackSlotFull
      end
    end
    return true
  elseif cabinetInfo.CanbinetType == EShowCabinetType.DIY then
    local itemMainID = ItemHelperTool.GetMainTypeById(item.id)
    local cabinetSlotType = cabinetInfo.SlotType
    local bannedItemTable = string.split(cabinetInfo.BannedItemID, ",")
    if itemMainID ~= 15 then
      return false, CollectionRoomConfig.EDIYPlaceFailReason.ItemTypeMisMatch
    end
    if item:CheckIsBind() then
      return false, CollectionRoomConfig.EDIYPlaceFailReason.BindItemCantPlace
    end
    if banneditemid ~= 0 and table.contains(bannedItemTable, tostring(item.id)) then
      return false, CollectionRoomConfig.EDIYPlaceFailReason.ItemTypeMisMatch
    end
    if cabinetSlotType == 1 and (1 < item.length or 1 < item.width) then
      return false, CollectionRoomConfig.EDIYPlaceFailReason.SizeMisMatch
    end
    local itemIDString = ULuautils.GetUInt64String(item.id)
    local ItemIDBanExemptionPrefix = UCollectionRoomConstantWrap.GetConstantByName("ItemIDBanExemptionPrefix")
    local prefixArray = string.split(ItemIDBanExemptionPrefix, ",")
    for _, prefix in pairs(prefixArray) do
      if string.starts_with(itemIDString, prefix) then
        return true
      end
    end
    local itemIDBanPrefix = UCollectionRoomConstantWrap.GetConstantByName("ItemIDBanPrefix")
    prefixArray = string.split(itemIDBanPrefix, ",")
    for _, prefix in pairs(prefixArray) do
      if string.starts_with(itemIDString, prefix) then
        return false, CollectionRoomConfig.EDIYPlaceFailReason.ItemTypeMisMatch
      end
    end
    return true
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 1291-1318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:CheckCabinetCanExchangeItem]
CollectionRoomUILogic.CheckCabinetCanExchangeItem = function(shelveItemInfo, item)
  local targetItem = ItemBase:New(shelveItemInfo.id, shelveItemInfo.num, shelveItemInfo.gid)
  local targetLen = targetItem.width
  local targetWidth = targetItem.length
  if targetItem.length <= item.length and targetItem.width <= item.width then
    return true
  elseif targetLen <= item.length and targetWidth <= item.width then
    return true
  end
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  allDepositIds = table.unique(allDepositIds, true)
  for _, depositId in ipairs(allDepositIds) do
    local depositSlot = Server.InventoryServer:GetSlot(depositId)
    if depositSlot and depositSlot:CheckItemFitSlot(item) then
      local itemLocation = depositSlot:TryFindLocationForItem(item)
      if itemLocation then
        return true
      end
    end
  end
  return false
end

-- Original source @CollectionRoomUILogic.lua, lines 1321-1324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:ShowPlaceDIYFaildTip]
CollectionRoomUILogic.ShowPlaceDIYFaildTip = function(faildReason)
  local tipsTxt = CollectionRoomConfig.PlaceFailReasonTips[faildReason]
  Module.CommonTips:ShowSimpleTip(tipsTxt)
end

-- Original source @CollectionRoomUILogic.lua, lines 1326-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:GetItemInfoByCabinetType]
CollectionRoomUILogic.GetItemInfoByCabinetType = function(cabinetType, slotID)
  local gridIDToItem = getField().gridIdToItemMap
  if gridIDToItem and gridIDToItem[cabinetType] and gridIDToItem[cabinetType][slotID] then
    return gridIDToItem[cabinetType][slotID]
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 1333-1338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_OnDeviceUpgradeSuccess]
CollectionRoomUILogic.OnDeviceUpgradeSuccess = function(deviceId)
  if deviceId == EBlackSiteDeviceName2Id.CollectionRoom then
    Server.CollectionRoomServer:FetchServerData()
    Server.CollectionRoomServer.Events.evtIsClickedReddot:Invoke()
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 1340-1359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_OnStackUIChanged]
CollectionRoomUILogic.OnStackUIChanged__L1340_1359 = function()
  local mainPanel = Facade.UIManager:GetStackUIByUINavId(UIName2ID.CollectionRoomMainPanel)
  if not getField().mainPanel and mainPanel then
    getField().mainPanel = mainPanel
    CollectionRoomLogic._OnStateChange(nil, nil, true)
  elseif getField().mainPanel and not mainPanel then
    getField().mainPanel = nil
    CollectionRoomLogic._OnStateChange(nil, nil, false)
  end
  local stackUICount = Facade.UIManager:GetStackUICount()
  local bInCollectionRoomSubStage = Facade.GameFlowManager:GetCurrentSubStage() == ESubStage.CollectionRoom
  if ItemOperaTool.bIsInCollectionRoom and stackUICount == 0 then
    CollectionRoomLogic.SetViewTargetToPawn()
    if not bInCollectionRoomSubStage then
      loginfo("CollectionRoomLogic._OnStackUIChanged to 0")
      Facade.GameFlowManager:EnterSubStage(ESubStage.CollectionRoom)
    end
  end
end

-- Original source @CollectionRoomUILogic.lua, lines 1361-1366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomUILogic][string:_CheckShow_1SceneUnLockPopUI]
CollectionRoomUILogic.CheckShow_1SceneUnLockPopUI = function()
  if Facade.ConfigManager:GetUserBoolean(CollectionRoomConfig.UserValueName.Play_1SceneAnim, false) then
    Facade.ConfigManager:SetUserBoolean(CollectionRoomConfig.UserValueName.Play_1SceneAnim, false)
    Timer.DelayCall(1, Facade.UIManager.AsyncShowUI, Facade.UIManager, UIName2ID.FloorUnLockPopUI)
  end
end

return CollectionRoomUILogic
