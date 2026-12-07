-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>
-- Debug sources: @InGameEquipmentRentalLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameEquipmentRentalL_truncated = {}

-- Original source @InGameEquipmentRentalLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GetItemBase].<upvalue:getField>
InGameEquipmentRentalL_truncated.GetItemBase = function()
  return Module.HUD.Field
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 58-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GetItemBase]
InGameEquipmentRentalL_truncated.GetItemBase__L58_75 = function(itemId)
  if not bEnableItemBasePool then
    local ItemBase = ItemBase:New(itemId)
    return ItemBase
  end
  local ItemBasePool = getField():GetItemBasePool()
  for k, ItemBaseWrap in pairs(ItemBasePool) do
    if ItemBaseWrap.IsUsing == false and ItemBaseWrap.ItemBase and ItemBaseWrap.ItemBase.id == itemId then
      ItemBasePool[k].IsUsing = true
      return ItemBaseWrap.ItemBase
    end
  end
  local ItemBase = ItemBase:New(itemId)
  InGameEquipmentRentalLogic.AddItemBaseToPool(ItemBase)
  return ItemBase
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 77-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:AddItemBaseToPool]
InGameEquipmentRentalL_truncated.AddItemBaseToPool = function(ItemBase)
  if not bEnableItemBasePool then
    return
  end
  local ItemBasePool = getField():GetItemBasePool()
  table.insert(ItemBasePool, {ItemBase = ItemBase, IsUsing = true})
  return nil
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 86-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:RecycleItemBse]
InGameEquipmentRentalL_truncated.RecycleItemBse = function()
  if not bEnableItemBasePool then
    return
  end
  local ItemBasePool = getField():GetItemBasePool()
  if not VersionUtil.IsShipping() then
    loginfo(string.format("[InGameEquipmentRentalLogic] RecycleItemBse PoolNum:%s", #ItemBasePool))
  end
  for k, ItemBaseWrap in pairs(ItemBasePool) do
    ItemBaseWrap.IsUsing = false
  end
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 99-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GenSlotGroupData]
InGameEquipmentRentalL_truncated.GenSlotGroupData = function(slotGroupId, rentalConfigInfo, fRefreshEquipSlotView, fRefreshContainerView)
  logwarning(string.format("[InGameEquipmentRentalLogic] GenSlotGroupData ========================> slotGroupId = %s, typeID = %s, presetID = %s", slotGroupId or "nil", rentalConfigInfo.typeID or "nil", rentalConfigInfo.presetID or "nil"))
  if not slotGroupId or not rentalConfigInfo then
    logerror("[InGameEquipmentRentalLogic] GenSlotGroupData slotGroupId or rentalConfigInfo is nil !!! ")
  end
  local tempItemDataList = {}
  deepcopy(tempItemDataList, rentalConfigInfo.itemDataList)

  local function fEquipmentProcess()
    for _, slotType in ipairs(InGameEquipmentRentalLogic.EquipmentTypeList) do
      local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
      rentalSlot:ResetSlot()
      local itemList = tempItemDataList[slotType]
      InGameEquipmentRentalLogic.GenEquipmentItem(slotGroupId, slotType, itemList, fRefreshEquipSlotView, tempItemDataList)
    end
  end

  local function fContainerProcess(slotType)
    local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
    rentalSlot:ResetSlot()
    local containerType = rentalSlot:GetContainerType()
    if slotType == ESlotType.Pocket then
      rentalSlot:InitPocketContainer()
    else
      local rentalContainerEquipSlot = Server.InventoryServer:GetSlot(containerType, slotGroupId)
      if rentalContainerEquipSlot then
        local equipItem = rentalContainerEquipSlot:GetEquipItem()
        if equipItem then
          local equipId = equipItem.id
          rentalSlot:InitContainerByEquipmentId(equipId)
        end
      end
    end
    local itemList = tempItemDataList[slotType]
    InGameEquipmentRentalLogic.GenContainerItems(slotGroupId, slotType, itemList, fRefreshContainerView)
  end

  fEquipmentProcess()
  for index, slotType in ipairs(InGameEquipmentRentalLogic.ContainerTypeList) do
    fContainerProcess(slotType)
  end
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 175-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GenEquipmentItem]
InGameEquipmentRentalL_truncated.GenEquipmentItem = function(slotGroupId, slotType, itemList, fRefreshEquipSlotView, itemDataList)
  local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
  if itemList and not table.isempty(itemList) then
    for _, itemData in ipairs(itemList) do
      local id = itemData.id
      local num = itemData.num
      local pos = itemData.position
      local rentalEquipItem
      local bIsWeapon = false
      if ItemHelperTool.IsMainWeaponSlotType(pos) or pos == ESlotType.Pistrol then
        local propInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(id)
        if propInfo then
          rentalEquipItem = InGameEquipmentRentalLogic.GetItemBase(propInfo.id)
          rentalEquipItem.num = num
          rentalEquipItem:SetRawPropInfo(propInfo)
          bIsWeapon = true
        end
      else
        rentalEquipItem = InGameEquipmentRentalLogic.GetItemBase(id)
        rentalEquipItem.num = num
      end
      if not VersionUtil.IsShipping() then
        loginfo(string.format("[InGameEquipmentRentalLogic] GenEquipmentItem 推荐的装备 ==> id = %s, num = %s, pos = %s, name = %s", id, num, pos, rentalEquipItem and rentalEquipItem.name))
      end
      if rentalEquipItem then
        if ItemMatchConditionTool.CheckItemMatchSOLCondition(rentalEquipItem, rentalSlot) then
          rentalEquipItem:AddToSlot(rentalSlot)
          Server.InventoryServer:AddItemToList(rentalEquipItem, rentalSlot)
          if bIsWeapon then
            InGameEquipmentRentalLogic.FilledBulletToWeapon(rentalEquipItem, itemDataList)
            local desc = WeaponAssemblyTool.PropInfo_To_Desc(rentalEquipItem:GetRawPropInfo())
            rentalEquipItem:SetRawDescObj(desc)
          end
        else
          logerror(string.format("[InGameEquipmentRentalLogic] GenEquipmentItem 推荐的装备不符合槽位 ==> id = %s, num = %s, pos = %s, name = %s", id, num, pos, rentalEquipItem and rentalEquipItem.name))
        end
      else
        logerror(string.format("[InGameEquipmentRentalLogic] GenEquipmentItem 推荐的装备没item生成 ==> id = %s, num = %s, pos = %s", id, num, pos))
      end
    end
  end
  if fRefreshEquipSlotView then
    fRefreshEquipSlotView()
  end
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 230-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GenContainerItems]
InGameEquipmentRentalL_truncated.GenContainerItems = function(slotGroupId, slotType, itemList, fRefreshContainerView)
  local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
  if itemList and not table.isempty(itemList) then
    for _, itemData in ipairs(itemList) do
      if itemData.num > 0 then
        local id = itemData.id
        local needNum = itemData.num
        local pos = itemData.position
        needNum = InGameEquipmentRentalLogic.TryIncreaseToSlot(id, needNum, pos, slotGroupId)
        local itemName = ItemConfigTool.GetItemName(id)
        if not VersionUtil.IsShipping() then
          loginfo(string.format("[InGameEquipmentRentalLogic] GenContainerItems 推荐的容器道具 ==> id = %s, num = %s, pos = %s, name = %s, neednum = %s", id, itemData.num, pos, itemName, needNum))
        end
      end
    end
  end
  if fRefreshContainerView then
    fRefreshContainerView(slotType)
  end
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 281-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:FilledBulletToWeapon]
InGameEquipmentRentalL_truncated.FilledBulletToWeapon = function(weaponItem, tempItemDataList)
  if weaponItem then
    local bulletItemList = {}
    for index, slotType in ipairs(InGameEquipmentRentalLogic.ContainerTypeList) do
      local itemList = tempItemDataList[slotType]
      if itemList then
        for _, itemData in ipairs(itemList) do
          local id = itemData.id
          local mainType = ItemHelperTool.GetMainTypeById(id)
          if mainType == EItemType.Bullet then
            table.insert(bulletItemList, itemData)
          end
        end
      end
    end
    for _, itemData in ipairs(bulletItemList) do
      if itemData.num > 0 then
        local id = itemData.id
        local pos = itemData.position
        local weaponNeedNum = InGameEquipmentRentalLogic._CheckBulletToWeaponFilled_ByWeaponItem(id, weaponItem)
        if 0 < weaponNeedNum then
          local operateNum = math.min(weaponNeedNum, itemData.num)
          if 0 < operateNum then
            local bulletPropInfo = pb.PropInfo:New()
            bulletPropInfo.id = id
            bulletPropInfo.gid = GetGid()
            bulletPropInfo.num = operateNum
            local load_bullets = weaponItem:GetRawPropInfo().weapon.load_bullets
            table.insert(load_bullets, bulletPropInfo)
            itemData.num = itemData.num - operateNum
            local itemName = ItemConfigTool.GetItemName(id)
            if not VersionUtil.IsShipping() then
              loginfo(string.format("[RentalDataLogic] FilledBulletToWeapon 推荐的武器弹匣 ==> weaponItem = %s, bulletId = %s, num = %s, sourcePos = %s, bulletName = %s, slotGroupId = %s", weaponItem.name, id, operateNum, pos, itemName, slotGroupId))
            end
          end
        end
      end
    end
  end
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 326-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:_CheckBulletToWeaponFilled_ByWeaponItem]
InGameEquipmentRentalL_truncated.CheckBulletToWeaponFilled_ByWeaponItem = function(bulletId, weaponItem)
  local needNum = 0
  if weaponItem and ammoMgr:IsMatchWeapon(weaponItem.id, bulletId) then
    local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(weaponItem:GetRawPropInfo())
    needNum = capacity - currentBulletNum
    if not VersionUtil.IsShipping() then
      loginfo(string.format("[InGameEquipmentRentalLogic] _CheckBulletToWeaponFilled bulletId = %s, Frame = %s", bulletId, UMTAPI_CoreGlobals.GetGFrameCounter()))
    end
  end
  return needNum
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 339-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:_CheckBulletToWeaponFilled]
InGameEquipmentRentalL_truncated.CheckBulletToWeaponFilled = function(bulletId, weaponSlotType, slotGroupId)
  local needNum = 0
  local slot = Server.InventoryServer:GetSlot(weaponSlotType, slotGroupId)
  local weaponItem = slot:GetEquipItem()
  if weaponItem and ammoMgr:IsMatchWeapon(weaponItem.id, bulletId) then
    local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(weaponItem:GetRawPropInfo())
    needNum = capacity - currentBulletNum
    if not VersionUtil.IsShipping() then
      loginfo(string.format("[InGameEquipmentRentalLogic] _CheckBulletToWeaponFilled bulletId = %s, weaponSlotType = %s, slotGroupId = %s, Frame = %s", bulletId, weaponSlotType, slotGroupId, UMTAPI_CoreGlobals.GetGFrameCounter()))
    end
  end
  return needNum, weaponItem
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 355-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:TryIncreaseToSlot]
InGameEquipmentRentalL_truncated.TryIncreaseToSlot = function(itemId, needNum, pos, slotGroupId)
  if 0 < needNum then
    needNum = InGameEquipmentRentalLogic._TryIncreaseToSlotProcess(itemId, needNum, pos, slotGroupId)
  end
  return needNum
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 370-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:_TryIncreaseToSlotProcess]
InGameEquipmentRentalL_truncated.TryIncreaseToSlotProcess = function(itemId, needNum, slotType, slotGroupId)
  local maxStackCount = ItemConfigTool.GetMaxStacksNumById(itemId)
  local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
  while 0 < needNum do
    local operateNum = math.min(needNum, maxStackCount)
    if operateNum == 0 then
      break
    end
    local operateItem = InGameEquipmentRentalLogic.GetItemBase(itemId)
    local targetLoc = rentalSlot:TryFindLocationForItem(operateItem)
    if targetLoc then
      local prop = operateItem:GetRawPropInfo()
      if prop and prop.id == itemId then
        prop.num = operateNum
      else
        prop = pb.PropInfo:New()
        prop.id = itemId
        prop.gid = GetGid()
        prop.num = operateNum
      end
      operateItem:SetRawPropInfo(prop)
      operateItem:FreshRawPropInfoByLoc(targetLoc)
      operateItem:AddToSlot(rentalSlot)
      Server.InventoryServer:AddItemToList(operateItem, rentalSlot)
      rentalSlot:SetItemPosFromLoc(operateItem, targetLoc)
      needNum = needNum - operateNum
    else
      logerror("找不到位置", itemId, operateNum, slotType)
      break
    end
  end
  return needNum
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 410-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GetRentalConfigByPlanID]
InGameEquipmentRentalL_truncated.GetRentalConfigByPlanID = function(planID)
  local rentalConfigList = getField():GetRentalConfigList()
  if rentalConfigList then
    return rentalConfigList[planID]
  end
  return nil
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 418-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GenRentalConfigList]
InGameEquipmentRentalL_truncated.GenRentalConfigList = function()
  local TabNum = getField():GetRentalTabNum()
  if 0 < TabNum then
    return
  end
  loginfo("InGameEquipmentRentalLogic.GenRentalConfigList")
  local rentalTable = Facade.TableManager:GetTable("InGameEquipmentRentalConfig")
  local presetTable = Facade.TableManager:GetTable("InGameEquipmentRentalPresetConfig")
  if rentalTable == nil or presetTable == nil then
    logerror("InGameEquipmentRentalLogic:GenRentalConfigList rentalTable or presetTable = nil!")
    return
  end
  local MaxTypeID = 0
  local rentalDataPriceTable = {}
  for _, row in rentalTable:LessGCPairs() do
    local typeID = row.TypeID
    local presetID = row.PresetID
    local planKey = typeID * 100 + presetID
    rentalDataPriceTable[planKey] = {
      presetPrice = row.PresetPrice,
      applyScore = row.ApplyScore,
      refreshScore = row.RefreshScore,
      presetTitle = row.PresetTitle
    }
    if MaxTypeID < typeID then
      MaxTypeID = typeID
    end
  end
  local rentalConfigList = {}
  for _, row in presetTable:LessGCPairs() do
    local typeID = row.TypeID
    local presetID = row.PresetID
    local position = row.Position
    local planID = typeID * 100 + presetID
    if not rentalConfigList[planID] then
      rentalConfigList[planID] = {
        typeID = typeID,
        presetID = presetID,
        planID = planID,
        presetPrice = 0,
        applyScore = 0,
        refreshScore = 0,
        presetTitle = "",
        itemDataList = {}
      }
      if rentalDataPriceTable[planID] then
        rentalConfigList[planID].presetPrice = rentalDataPriceTable[planID].presetPrice
        rentalConfigList[planID].applyScore = rentalDataPriceTable[planID].applyScore
        rentalConfigList[planID].refreshScore = rentalDataPriceTable[planID].refreshScore
        rentalConfigList[planID].presetTitle = rentalDataPriceTable[planID].presetTitle
      end
    end
    declare_if_nil(rentalConfigList[planID].itemDataList, position, {})
    table.insert(rentalConfigList[planID].itemDataList[position], {
      key = row.Key,
      id = row.ItemID,
      num = row.ItemNum,
      position = position
    })
    table.sort(rentalConfigList[planID].itemDataList[position], function(a, b)
      return a.key < b.key
    end)
  end
  local rentalTabNum = MaxTypeID / 3
  getField():InitRentalConfig(rentalConfigList, rentalTabNum)
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 496-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:OnInGameEquipmentRentalEvent]
InGameEquipmentRentalL_truncated.OnInGameEquipmentRentalEvent = function(RentalEvent, Param1)
  loginfo(string.format("InGameEquipmentRentalLogic::OnInGameEquipmentRentalEvent RentalEvent:%s Param1:%s", RentalEvent, Param1))
  InGameEquipmentRentalLogic.GenRentalConfigList()
  if RentalEvent == InGameEquipmentRentalLogic.ERentalEventID.OpenPanelOnLua then
    local isRentalEquipUIOpened = getField():GetIsRentalEquipUIOpened()
    loginfo(string.format("InGameEquipmentRentalLogic::OnInGameEquipmentRentalEvent isRentalEquipUIOpened:%s", isRentalEquipUIOpened))
    if not isRentalEquipUIOpened then
      InGameEquipmentRentalLogic.OpenPanel(Param1)
    else
      InGameEquipmentRentalLogic:ClosePanel()
    end
  end
  if RentalEvent == InGameEquipmentRentalLogic.ERentalEventID.ClosePanel then
    InGameEquipmentRentalLogic:ClosePanel()
  end
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 518-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:AddListeners]
InGameEquipmentRentalL_truncated.AddListeners = function()
  loginfo("InGameEquipmentRentalLogic::AddListeners")
  UDFMGameplayDelegates.Get(GetGameInstance()).OnInGameEquipmentRentalEvent:Add(InGameEquipmentRentalLogic.OnInGameEquipmentRentalEvent)
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 523-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:RemoveListeners]
InGameEquipmentRentalL_truncated.RemoveListeners = function()
  loginfo("InGameEquipmentRentalLogic::RemoveListeners")
  getField():ClearRentalConfig()
  UDFMGameplayDelegates.Get(GetGameInstance()).OnInGameEquipmentRentalEvent:Remove(InGameEquipmentRentalLogic.OnInGameEquipmentRentalEvent)
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 529-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:OpenPanel]
InGameEquipmentRentalL_truncated.OpenPanel = function(Param1)
  local isRentalEquipUIOpened = getField():GetIsRentalEquipUIOpened()
  loginfo(string.format("InGameEquipmentRentalLogic::OpenPanel isRentalEquipUIOpened:%s", isRentalEquipUIOpened))
  getField():SetIsRentalEquipUIOpened(true)
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if not baseHud then
    logerror("InGameEquipmentRentalLogic.OpenPanel baseHud is nil !!!")
    return
  end
  if not baseHud:IsUseNewHudFramework() then
    InGameEquipmentRentalLogic.OpenPanelOld(Param1)
    return
  end
  baseHud:AddHudOrState("InGameEquipmentRental", nil, false)
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 549-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:ClosePanel]
InGameEquipmentRentalL_truncated.ClosePanel = function()
  local isRentalEquipUIOpened = getField():GetIsRentalEquipUIOpened()
  if not isRentalEquipUIOpened then
    loginfo(string.format("InGameEquipmentRentalLogic::ClosePanel isRentalEquipUIOpened:%s", isRentalEquipUIOpened))
  end
  getField():SetIsRentalEquipUIOpened(false)
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if not baseHud then
    logerror("InGameEquipmentRentalLogic.ClosePanel baseHud is nil !!!")
    return
  end
  if not baseHud:IsUseNewHudFramework() then
    InGameEquipmentRentalLogic.ClosePanelOld()
    return
  end
  baseHud:RemoveHudOrState("InGameEquipmentRental", false, false)
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 570-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:OpenPanelOld]
InGameEquipmentRentalL_truncated.OpenPanelOld = function(Param1)
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if hudStateManager then
    hudStateManager:AddState(UE.GameHUDSate.GHS_InGameEquipmentRental)
  else
    loginfo("InGameEquipmentRentalLogic:OpenPanelOld hudStateManager=nil")
  end
  local equipRentalPanel = getField():GetEquipRentalPanel()
  if not isvalid(equipRentalPanel) then
    local equipRentalPanelHandle = getField():GetEquipRentalPanelHandle()
    if not equipRentalPanelHandle then
      local function fOnPanelMainLoaded(mainPanel)
        loginfo(string.format("InGameEquipmentRentalLogic::OpenPanel fOnPanelMainLoaded"))
        
        getField():SetEquipRentalPanelHandle(nil)
        getField():SetEquipRentalPanel(mainPanel)
      end
      
      equipRentalPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.InGameEquipmentRentalMainPanel, fOnPanelMainLoaded, nil)
      getField():SetEquipRentalPanelHandle(equipRentalPanelHandle)
    end
  else
    Facade.UIManager:EnableLifeFunctionFraming(true)
    Facade.LuaFramingManager:UpdateFrameBudgetByCfg(EFrameBudgetConfig.RentalPanel, true)
    equipRentalPanel:Show()
    Facade.UIManager:EnableLifeFunctionFraming(false)
  end
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 602-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:ClosePanelOld]
InGameEquipmentRentalL_truncated.ClosePanelOld = function()
  Facade.LuaFramingManager:FlushAll()
  Facade.LuaFramingManager:ResetFrameBudget()
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if hudStateManager then
    hudStateManager:RemoveState(UE.GameHUDSate.GHS_InGameEquipmentRental)
  else
    loginfo("InGameEquipmentRentalLogic:ClosePanelOld hudStateManager=nil")
  end
  local equipRentalPanel = getField():GetEquipRentalPanel()
  if equipRentalPanel then
    equipRentalPanel:Hide()
  else
    local equipRentalPanelHandle = getField():GetEquipRentalPanelHandle()
    if equipRentalPanelHandle then
      equipRentalPanelHandle:CancelLoadProcess()
      getField():SetEquipRentalPanelHandle(nil)
    end
  end
end

-- Original source @InGameEquipmentRentalLogic.lua, lines 626-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:PreCreateUIs]
InGameEquipmentRentalL_truncated.PreCreateUIs = function(task)
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if not baseHud then
    if task then
      Module.Preload:NotifyAsyncTaskDone(task)
    end
    logerror("InGameEquipmentRentalLogic.PreCreateUIs baseHud is nil !!!")
    return
  end
  if baseHud:IsUseNewHudFramework() then
    if task then
      Module.Preload:NotifyAsyncTaskDone(task)
    end
    return
  end
  getField():SetIsRentalEquipUIOpened(false)
  loginfo("InGameEquipmentRentalLogic:PreCreateUIs")

  local function fOnPanelMainLoaded(ui)
    loginfo("InGameEquipmentRentalLogic:PreCreateUIs Finish")
    getField():SetEquipRentalPanelHandle(nil)
    getField():SetEquipRentalPanel(ui)
    local isRentalEquipUIOpened = getField():GetIsRentalEquipUIOpened()
    loginfo(string.format("InGameEquipmentRentalLogic::PreCreateUIs Finish isRentalEquipUIOpened:%s", isRentalEquipUIOpened))
    if not isRentalEquipUIOpened then
      ui:Hide(true, true)
    end
    if task then
      Module.Preload:NotifyAsyncTaskDone(task)
    end
  end

  local mainPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.InGameEquipmentRentalMainPanel, fOnPanelMainLoaded, nil)
  getField():SetEquipRentalPanelHandle(mainPanelHandle)
end

return InGameEquipmentRentalL_truncated
