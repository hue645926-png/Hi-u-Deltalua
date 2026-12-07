-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ItemSlot.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemSlot = {}

-- Original source @ItemSlot.lua, lines 49-65.
-- First live path: PRIMARY._G[string:ItemSlot][string:__DebugOnly_ItemFitReasonName]
ItemSlot.ItemSlot_DebugOnly_ItemFitReasonName = function(fitReason)
  if fitReason == ItemSlot.EItemFitReason.Fit then
    return "EItemFitReason.Fit"
  end
  if fitReason == ItemSlot.EItemFitReason.TypeNotFit then
    return "EItemFitReason.TypeNotFit"
  end
  if fitReason == ItemSlot.EItemFitReason.WeaponBulletNotMatch then
    return "EItemFitReason.WeaponBulletNotMatch"
  end
  if fitReason == ItemSlot.EItemFitReason.ArmedForceNotMatch then
    return "EItemFitReason.ArmedForceNotMatch"
  end
  if fitReason == ItemSlot.EItemFitReason.KeyContainerNotAllowInGame then
    return "EItemFitReason.KeyContainerNotAllowInGame"
  end
  if fitReason == ItemSlot.EItemFitReason.ArchiveNotMatchDeadBody then
    return "EItemFitReason.ArchiveNotMatchDeadBody"
  end
  if fitReason == ItemSlot.EItemFitReason.QualityNotFit then
    return "EItemFitReason.QualityNotFit"
  end
  if fitReason == ItemSlot.EItemFitReason.VipExtExpired then
    return "EItemFitReason.VipExtExpired"
  end
  if fitReason == ItemSlot.EItemFitReason.NotAllowedPutInAutoLoot then
    return "EItemFitReason.NotAllowedPutInAutoLoot"
  end
  if fitReason == ItemSlot.EItemFitReason.HasNotMatchSlotPart then
    return "EItemFitReason.HasNotMatchSlotPart"
  end
  if fitReason == ItemSlot.EItemFitReason.OtherReason then
    return "EItemFitReason.OtherReason"
  end
  if fitReason == ItemSlot.EItemFitReason.DeadBodyInterLayer then
    return "EItemFitReason.DeadBodyInterLayer"
  end
  if fitReason == ItemSlot.EItemFitReason.UnCarryableItem then
    return "EItemFitReason.UnCarryableItem"
  end
  if fitReason == ItemSlot.EItemFitReason.ItemIDUnableToPutInTreasure then
    return "EItemFitReason.ItemIDUnableToPutInTreasure"
  end
  return "EItemFitReason.Unknown(" .. tostring(fitReason) .. ")"
end

-- Original source @ItemSlot.lua, lines 67-72.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetKeyByPos]
ItemSlot.ItemSlot_GetKeyByPos = function(i, j, index)
  index = index or 1
  return index * 1000000 + i * 1000 + j
end

-- Original source @ItemSlot.lua, lines 77-115.
-- First live path: PRIMARY._G[string:ItemSlot][string:Ctor].<upvalue:fOldFunc>
ItemSlot.ItemSlot_Ctor = function(self, slotType, groupId, containerItemId)
  self._slotConfig = nil
  self._slotGroupId = groupId
  self._totalCapacity = 0
  self._labelId = -1
  self._containerItemId = 0
  self._containItems = {}
  self._itemsPosition = setmetatable({}, weakmeta_key)
  self._itemsAbsLocX = {}
  self._itemsAbsLocY = {}
  self._orderedItems = {}
  self._slotCells = {}
  self._spaceBatch = {}
  self._spaceSortedIndex = {}
  self._lastSpaceBatch = {}
  self.serverUpdateCount = 0
  self:InitSlot(slotType, groupId, containerItemId)
  DFMGlobalEvents.evtAutoLootOnPCEnabledOrNot:AddListener(self.OnAutoLootOnPCEnabledOrNot, self)
end

-- Original source @ItemSlot.lua, lines 117-123.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitSlot]
ItemSlot.ItemSlot_InitSlot = function(self, slotType, groupId, containerItemId)
  self.SlotType = slotType
  self:InitSlotSize(containerItemId)
end

-- Original source @ItemSlot.lua, lines 128-143.
-- First live path: PRIMARY._G[string:ItemSlot][string:_GetSlotConfig]
ItemSlot.ItemSlot_GetSlotConfig = function(self)
  if self._slotConfig then
    return self._slotConfig
  end
  local bUseChallengeConfig = false
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    bUseChallengeConfig = InGameController:Get():IsSOLTrialsGame()
  else
    bUseChallengeConfig = Server.InventoryServer._hasFetchSOLChallengeItems
  end
  if bUseChallengeConfig then
    return SlotConfig.GetSOLChallengeConfigByType(self.SlotType)
  else
    return SlotConfig.GetSlotConfigByType(self.SlotType)
  end
end

-- Original source @ItemSlot.lua, lines 145-168.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitSlotSize]
ItemSlot.ItemSlot_InitSlotSize = function(self, containerItemId)
  if self:IsContainerSlot() and containerItemId then
    self._containerItemId = containerItemId
    local spaceData = ItemBaseTool.GetSpaceDataByEquipmentId(containerItemId)
    if spaceData then
      if #spaceData.SpaceGrids > 0 then
        self:InitMultiSpaceStructureByGrids(spaceData)
      else
        self:InitSingleSpaceStructure(spaceData.Length, spaceData.Height)
      end
    else
      self:InitSingleSpaceStructure(0, 0)
    end
  else
    local slotConfig = self:_GetSlotConfig()
    local length = slotConfig.Length
    local width = slotConfig.Width
    self:InitSingleSpaceStructure(length, width)
  end
end

-- Original source @ItemSlot.lua, lines 172-179.
-- First live path: PRIMARY._G[string:ItemSlot][string:SetSlotCellData]
ItemSlot.ItemSlot_SetSlotCellData = function(self, i, j, index, loc, item)
  local key = _LocalItemSlotClass.GetKeyByPos(i, j, index)
  if loc == nil or item == nil then
    self._slotCells[key] = nil
  else
    self._slotCells[key] = {Loc = loc, item = item}
  end
end

-- Original source @ItemSlot.lua, lines 183-186.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotCellData]
ItemSlot.ItemSlot_GetSlotCellData = function(self, i, j, index)
  local key = _LocalItemSlotClass.GetKeyByPos(i, j, index)
  return self._slotCells[key]
end

-- Original source @ItemSlot.lua, lines 188-197.
-- First live path: PRIMARY._G[string:ItemSlot][string:CheckPosLocked]
ItemSlot.ItemSlot_CheckPosLocked = function(self, i, j, index)
  local spaceCell = self:GetSpaceByIndex(index)
  if spaceCell then
    local height = spaceCell.height
    return j >= height and j < height
  else
    return false
  end
end

-- Original source @ItemSlot.lua, lines 200-203.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemAtPos]
ItemSlot.ItemSlot_GetItemAtPos = function(self, i, j, index)
  local cellInfo = self:GetSlotCellData(i, j, index)
  return cellInfo and cellInfo.item
end

-- Original source @ItemSlot.lua, lines 205-207.
-- First live path: PRIMARY._G[string:ItemSlot][string:ManualySetSlotSize]
ItemSlot.ItemSlot_ManualySetSlotSize = function(self, length, height)
  self:InitSingleSpaceStructure(length, height)
end

-- Original source @ItemSlot.lua, lines 209-211.
-- First live path: PRIMARY._G[string:ItemSlot][string:SetLabel]
ItemSlot.ItemSlot_SetLabel = function(self, labelId)
  self._labelId = labelId
end

-- Original source @ItemSlot.lua, lines 212-214.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetLabel]
ItemSlot.ItemSlot_GetLabel = function(self)
  return self._labelId
end

-- Original source @ItemSlot.lua, lines 217-223.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItems]
ItemSlot.ItemSlot_GetItems = function(self)
  local ret = {}
  for _, item in ipairs(self._containItems) do
    table.insert(ret, item)
  end
  return ret
end

-- Original source @ItemSlot.lua, lines 225-227.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItems_RefConst]
ItemSlot.ItemSlot_GetItems_RefConst = function(self)
  return self._containItems
end

-- Original source @ItemSlot.lua, lines 229-231.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemsNum]
ItemSlot.ItemSlot_GetItemsNum = function(self)
  return #self._containItems
end

-- Original source @ItemSlot.lua, lines 233-241.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetVisibleItems]
ItemSlot.ItemSlot_GetVisibleItems = function(self)
  local ret = {}
  for _, item in ipairs(self._containItems) do
    if not item:IsInvisibleItem() then
      table.insert(ret, item)
    end
  end
  return ret
end

-- Original source @ItemSlot.lua, lines 243-251.
-- First live path: PRIMARY._G[string:ItemSlot][string:ResetSpaceStructure]
ItemSlot.ItemSlot_ResetSpaceStructure = function(self)
  self.Length = 0
  self.Width = 0
  self._totalCapacity = 0
  self._lastSpaceBatch = {}
  self:_FreeSpaceBatch()
  self._spaceSortedIndex = {}
end

-- Original source @ItemSlot.lua, lines 253-258.
-- First live path: PRIMARY._G[string:ItemSlot][string:_FreeSpaceBatch]
ItemSlot.ItemSlot_FreeSpaceBatch = function(self)
  for index, space in pairs(self._spaceBatch) do
    ItemSlotSpace:PoolFree(space)
  end
  table.clear(self._spaceBatch)
end

-- Original source @ItemSlot.lua, lines 260-262.
-- First live path: PRIMARY._G[string:ItemSlot][string:_ObtainItemSlotSpace]
ItemSlot.ItemSlot_ObtainItemSlotSpace = function(self)
  return ItemSlotSpace:PoolObtain()
end

-- Original source @ItemSlot.lua, lines 266-281.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitSpaceStructureByPb]
ItemSlot.ItemSlot_InitSpaceStructureByPb = function(self, pbGridSizes)
  self._totalCapacity = 0
  if #pbGridSizes == 0 then
    if self:IsEquipableSlot() then
      self:InitSingleSpaceStructure(1, 1)
    else
      self:InitSingleSpaceStructure(0, 0)
    end
  elseif #pbGridSizes == 1 then
    local gridSize = pbGridSizes[1]
    self:InitSingleSpaceStructure(gridSize.length, gridSize.width)
  else
    self:InitMultiSpaceStructure(pbGridSizes)
  end
end

-- Original source @ItemSlot.lua, lines 283-297.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitSingleSpaceStructure]
ItemSlot.ItemSlot_InitSingleSpaceStructure = function(self, length, height)
  local printLogFunc = (ItemSlot.bUseErrorLog or self.SlotType == ESlotType.SafeBoxContainer) and logerror or loginfo
  printLogFunc("ItemSlot:InitSingleSpaceStructure", self:GetSlotGroup(), self.SlotType, length, height)
  self.Length = length
  self.Width = height
  self._totalCapacity = length * height
  self:_FreeSpaceBatch()
  local newSpace = self:_ObtainItemSlotSpace()
  newSpace:Init(1, length, height)
  self._spaceBatch[newSpace.index] = newSpace
  self._spaceSortedIndex = {
    {
      newSpace.index
    }
  }
  self:RefreshInfoByAbsLoc()
end

-- Original source @ItemSlot.lua, lines 300-316.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitMultiSpaceStructure]
ItemSlot.ItemSlot_InitMultiSpaceStructure = function(self, pbGridSizes)
  self.Length = 0
  self.Width = 0
  self._totalCapacity = 0
  self._lastSpaceBatch = self._spaceBatch or {}
  self:_FreeSpaceBatch()
  for _, subSpace in ipairs(pbGridSizes) do
    local newSpace = self:_ObtainItemSlotSpace()
    newSpace:InitFromGridSize(subSpace)
    self._spaceBatch[newSpace.index] = newSpace
    self._totalCapacity = self._totalCapacity + newSpace.length * newSpace.height
  end
  self:SortSpaceIndex()
  self:RefreshInfoByAbsLoc()
end

-- Original source @ItemSlot.lua, lines 318-348.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitMultiSpaceStructureByGrids]
ItemSlot.ItemSlot_InitMultiSpaceStructureByGrids = function(self, spaceRepData)
  self.Length = 0
  self.Width = 0
  self._totalCapacity = 0
  self._lastSpaceBatch = self._spaceBatch or {}
  self:_FreeSpaceBatch()
  local gridArr = spaceRepData.SpaceGrids
  local bShouldCacheRawGeometryData = self:ShouldCacheRawGeometryData()
  if bShouldCacheRawGeometryData then
    spaceRepData = ULuautils.CopyStruct(spaceRepData)
  end
  local printLogFunc = ItemSlot.bUseErrorLog and logerror or loginfo
  for i, grid in ipairs(gridArr) do
    printLogFunc("ItemSlot:InitMultiSpaceStructureByGrids", self:GetSlotGroup(), self.SlotType, grid.ID, grid.Length, grid.Height)
    if bShouldCacheRawGeometryData then
      grid = ULuautils.CopyStruct(grid)
    end
    local newSpace = self:_ObtainItemSlotSpace()
    newSpace:InitFromCppGridSize(grid, spaceRepData)
    self._spaceBatch[newSpace.index] = newSpace
    self._totalCapacity = self._totalCapacity + newSpace.length * newSpace.height
  end
  self:SortSpaceIndex()
  self.Length = spaceRepData.Length
  self.Width = spaceRepData.Height
  self:RefreshInfoByAbsLoc()
end

-- Original source @ItemSlot.lua, lines 351-359.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitSpaceBySpaceRepData]
ItemSlot.ItemSlot_InitSpaceBySpaceRepData = function(self, spaceRepData)
  local printLogFunc = ItemSlot.bUseErrorLog and logerror or loginfo
  printLogFunc("ItemSlot:InitSpaceBySpaceRepData", self:GetSlotGroup(), self.SlotType)
  if #spaceRepData.SpaceGrids > 1 then
    self:InitMultiSpaceStructureByGrids(spaceRepData)
  else
    self:InitSingleSpaceStructure(spaceRepData.Length, spaceRepData.Height)
  end
end

-- Original source @ItemSlot.lua, lines 362-367.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitContainerByEquipmentId]
ItemSlot.ItemSlot_InitContainerByEquipmentId = function(self, equipmentId)
  local spaceData = ItemBaseTool.GetSpaceDataByEquipmentId(equipmentId)
  if spaceData then
    self:InitSpaceBySpaceRepData(spaceData)
  end
end

-- Original source @ItemSlot.lua, lines 370-375.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitPocketContainer]
ItemSlot.ItemSlot_InitPocketContainer = function(self)
  local spaceData = ItemBaseTool.GetPocketSpaceData()
  if spaceData then
    self:InitSpaceBySpaceRepData(spaceData)
  end
end

-- Original source @ItemSlot.lua, lines 377-413.
-- First live path: PRIMARY._G[string:ItemSlot][string:RefreshInfoByAbsLoc]
ItemSlot.ItemSlot_RefreshInfoByAbsLoc = function(self)
  self._itemsAbsLocY = {}
  self._itemsAbsLocX = {}
  self._orderedItems = {}
  for instanceId, loc in pairs(self._itemsPosition) do
    local X, Y = self:GetAbsLocation(loc.SubIndex, loc.X, loc.Y)
    if self:IsNeedOrderItems() then
      self._itemsAbsLocX[instanceId] = X
    end
    self._itemsAbsLocY[instanceId] = {
      top = Y,
      bottom = Y + loc.Height * ItemConfig.DefaultItemViewSize
    }
  end
  if self:IsNeedOrderItems() then
    table.append(self._orderedItems, self._containItems)
    table.sort(self._orderedItems, function(a, b)
      if a == b or a == nil or b == nil then
        return false
      end
      local Ya = self._itemsAbsLocY[a.instanceId].top
      local Yb = self._itemsAbsLocY[b.instanceId].top
      if Ya == nil or Yb == nil then
        return false
      end
      if Ya ~= Yb then
        return Ya < Yb
      end
      local Xa = self._itemsAbsLocX[a.instanceId]
      local Xb = self._itemsAbsLocX[b.instanceId]
      if Xa == nil or Xb == nil then
        return false
      end
      if Xa ~= Xb then
        return Xa < Xb
      end
      return false
    end)
  end
end

-- Original source @ItemSlot.lua, lines 415-428.
-- First live path: PRIMARY._G[string:ItemSlot][string:SortSpaceIndex]
ItemSlot.ItemSlot_SortSpaceIndex = function(self)
  local size2SpaceIndex = {}
  for index, space in pairs(self._spaceBatch) do
    local size = space.length * space.height
    size2SpaceIndex[size] = size2SpaceIndex[size] or {}
    table.insert(size2SpaceIndex[size], index)
  end
  local spaceSizes = table.keys(size2SpaceIndex)
  table.sort(spaceSizes, function(a, b)
    return a < b
  end)
  self._spaceSortedIndex = {}
  for _, size in ipairs(spaceSizes) do
    table.insert(self._spaceSortedIndex, size2SpaceIndex[size])
  end
end

-- Original source @ItemSlot.lua, lines 430-432.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSortedIndex]
ItemSlot.ItemSlot_GetSortedIndex = function(self)
  return self._spaceSortedIndex
end

-- Original source @ItemSlot.lua, lines 434-436.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotSize]
ItemSlot.ItemSlot_GetSlotSize = function(self, spaceIndex)
  return self:GetSlotLength(spaceIndex), self:GetSlotHeight(spaceIndex)
end

-- Original source @ItemSlot.lua, lines 438-445.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotLayoutData]
ItemSlot.ItemSlot_GetSlotLayoutData = function(self)
  local absLength, absHeight = 0, 0
  for index, space in pairs(self._spaceBatch) do
    absLength = math.max(absLength, space.endX)
    absHeight = math.max(absHeight, space.endY)
  end
  return absLength, absHeight
end

-- Original source @ItemSlot.lua, lines 447-454.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotLength]
ItemSlot.ItemSlot_GetSlotLength = function(self, spaceIndex)
  if not spaceIndex or spaceIndex == ItemConfig.DEFAULT_SLOT_SPACE_INDEX then
    return self.Length
  end
  local space = self:GetSpaceByIndex(spaceIndex)
  return space and space.length or 0
end

-- Original source @ItemSlot.lua, lines 456-463.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotHeight]
ItemSlot.ItemSlot_GetSlotHeight = function(self, spaceIndex)
  if not spaceIndex or spaceIndex == ItemConfig.DEFAULT_SLOT_SPACE_INDEX then
    return self.Width
  end
  local space = self:GetSpaceByIndex(spaceIndex)
  return space and space.height or 0
end

-- Original source @ItemSlot.lua, lines 467-473.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSpaceByIndex]
ItemSlot.ItemSlot_GetSpaceByIndex = function(self, index)
  if index then
    return self._spaceBatch[index]
  end
  return nil
end

-- Original source @ItemSlot.lua, lines 475-483.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSpaceByAbsPos]
ItemSlot.ItemSlot_GetSpaceByAbsPos = function(self, x, y)
  for index, space in pairs(self._spaceBatch) do
    if space:CheckAbsPosInside(x, y) then
      return space
    end
  end
  return nil
end

-- Original source @ItemSlot.lua, lines 489-491.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetAllSpacesIndex]
ItemSlot.ItemSlot_GetAllSpacesIndex = function(self)
  return table.keys(self._spaceBatch)
end

-- Original source @ItemSlot.lua, lines 493-500.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSpacesNum]
ItemSlot.ItemSlot_GetSpacesNum = function(self)
  if self._spaceBatch then
    return table.nums(self._spaceBatch)
  else
    return 0
  end
end

-- Original source @ItemSlot.lua, lines 506-508.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetActualPosInSlot]
ItemSlot.ItemSlot_GetActualPosInSlot = function(self, X, Y)
  return X, Y
end

-- Original source @ItemSlot.lua, lines 511-560.
-- First live path: PRIMARY._G[string:ItemSlot][string:AddItem]
ItemSlot.ItemSlot_AddItem = function(self, item, bRefreshView, bSendPosChangedEvt)
  bRefreshView = setdefault(bRefreshView, true)
  bSendPosChangedEvt = setdefault(bSendPosChangedEvt, true)
  local oldSlot = item.InSlot
  if self:HasItem(item) then
    loginfo("[]already in slot...item_id=,slot_type=", item.id, self.SlotType)
    return
  end
  if oldSlot then
    table.removebyvalue(oldSlot._containItems, item)
    oldSlot:ClearItemPosCache(item)
  end
  if self.SlotType == ESlotType.SafeBox then
    logerror("ItemSlot:AddItem", self:GetSlotGroup(), self.SlotType, item:ToString())
  end
  table.insert(self._containItems, item)
  if item.InSlot ~= self then
    item.InSlot = self
  end
  if item:IsBullet() then
    if self:IsBulletSlot() then
      item.maxStackCount = DFMGlobalConst.GetGlobalConstNumber("BulletMaxStack", 300)
    else
      local itemConfig = ItemConfigTool.GetItemConfigById(item.id)
      if itemConfig then
        if itemConfig.MaxStackCount == 0 then
          item.maxStackCount = 1
        else
          item.maxStackCount = itemConfig.MaxStackCount
        end
      else
        logwarning("ItemBase:AddToSlot config not found, id = %d", item.id)
        item.maxStackCount = 1
      end
    end
  end
  if bSendPosChangedEvt and self.SlotType ~= ESlotType.None and oldSlot and oldSlot.SlotType ~= ESlotType.None then
    ItemSlot.evtItemPosChanged:Invoke(item, oldSlot)
  end
  return {
    Item = item,
    OldSlot = oldSlot,
    NewSlot = self
  }
end

-- Original source @ItemSlot.lua, lines 563-572.
-- First live path: PRIMARY._G[string:ItemSlot][string:RemoveItem]
ItemSlot.ItemSlot_RemoveItem = function(self, item)
  if item.InSlot and item.InSlot.SlotType == self.SlotType then
    table.removebyvalue(self._containItems, item)
    item.InSlot = nil
    Server.InventoryServer:RemoveItemFromList(item.instanceId, self._slotGroupId)
    self:ClearItemPosCache(item)
  end
end

-- Original source @ItemSlot.lua, lines 574-594.
-- First live path: PRIMARY._G[string:ItemSlot][string:ClearItemPosCache]
ItemSlot.ItemSlot_ClearItemPosCache = function(self, item)
  local itemLoc = self._itemsPosition[item.instanceId]
  if itemLoc then
    for i, j in itemLoc:GetPointIter() do
      local cellData = self:GetSlotCellData(i, j, itemLoc.SubIndex)
      if cellData and cellData.item ~= nil and cellData.item ~= item then
        loginfo("[ItemSlot-SetItemPosFromLoc]:xxxxxxxxxxxx")
      else
        self:SetSlotCellData(i, j, itemLoc.SubIndex, nil, nil)
        loginfo("[ItemSlot-SetItemPosFromLoc]:TTTTTTTTTTTT")
      end
    end
    self._itemsPosition[item.instanceId] = nil
    self._itemsAbsLocY[item.instanceId] = nil
    if self:IsNeedOrderItems() then
      self._itemsAbsLocX[item.instanceId] = nil
      table.removebyvalue(self._orderedItems, item)
    end
  end
end

-- Original source @ItemSlot.lua, lines 596-601.
-- First live path: PRIMARY._G[string:ItemSlot][string:RemoveItemByGID]
ItemSlot.ItemSlot_RemoveItemByGID = function(self, gid)
  local item = Server.InventoryServer:GetItemByGid(gid, self:GetSlotGroup())
  if item then
    self:RemoveItem(item)
  end
end

-- Original source @ItemSlot.lua, lines 603-608.
-- First live path: PRIMARY._G[string:ItemSlot][string:ResetSlot]
ItemSlot.ItemSlot_ResetSlot = function(self)
  self.serverUpdateCount = 0
  self:InitSlotSize()
  self:ClearItems()
end

-- Original source @ItemSlot.lua, lines 610-622.
-- First live path: PRIMARY._G[string:ItemSlot][string:ClearItems]
ItemSlot.ItemSlot_ClearItems = function(self)
  local totolNum = #self._containItems
  for i = totolNum, 1, -1 do
    self._containItems[i]:RemoveSelf()
  end
  self._containItems = {}
  self._itemsPosition = setmetatable({}, weakmeta_key)
  self._itemsAbsLocX = {}
  self._itemsAbsLocY = {}
  self._orderedItems = {}
  self._slotCells = {}
end

-- Original source @ItemSlot.lua, lines 625-631.
-- First live path: PRIMARY._G[string:ItemSlot][string:HasItem]
ItemSlot.ItemSlot_HasItem = function(self, item)
  if table.indexof(self._containItems, item) > 0 then
    return true
  else
    return false
  end
end

-- Original source @ItemSlot.lua, lines 634-641.
-- First live path: PRIMARY._G[string:ItemSlot][string:HasItemByGid]
ItemSlot.ItemSlot_HasItemByGid = function(self, itemGid)
  for _, item in pairs(self._containItems) do
    if item.gid == itemGid then
      return true
    end
  end
  return false
end

-- Original source @ItemSlot.lua, lines 643-650.
-- First live path: PRIMARY._G[string:ItemSlot][string:HasItemByItemID]
ItemSlot.ItemSlot_HasItemByItemID = function(self, itemID)
  for _, item in pairs(self._containItems) do
    if item.id == itemID then
      return true
    end
  end
  return false
end

-- Original source @ItemSlot.lua, lines 654-659.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetEquipItem]
ItemSlot.ItemSlot_GetEquipItem = function(self)
  if not self:IsEquipableSlot() or #self._containItems == 0 then
    return nil
  end
  return self._containItems[1]
end

-- Original source @ItemSlot.lua, lines 661-667.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetContainerSlot]
ItemSlot.ItemSlot_GetContainerSlot = function(self)
  local containerSlotType = self:GetContainerSlotType()
  if 0 < containerSlotType then
    return Server.InventoryServer:GetSlot(containerSlotType, self:GetSlotGroup())
  end
  return nil
end

-- Original source @ItemSlot.lua, lines 669-674.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetExtItem]
ItemSlot.ItemSlot_GetExtItem = function(self)
  if not self:IsExtendSlot() or #self._containItems == 0 then
    return nil
  end
  return self._containItems[1]
end

-- Original source @ItemSlot.lua, lines 677-685.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemNumById]
ItemSlot.ItemSlot_GetItemNumById = function(self, id)
  local totalNum = 0
  for _, item in ipairs(self._containItems) do
    if item.id == id then
      totalNum = totalNum + item.num
    end
  end
  return totalNum
end

-- Original source @ItemSlot.lua, lines 689-822.
-- First live path: PRIMARY._G[string:ItemSlot][string:CheckItemFitSlot]
ItemSlot.ItemSlot_CheckItemFitSlot = function(self, item, bIgnorePartsCheck)
  bIgnorePartsCheck = setdefault(bIgnorePartsCheck, false)
  local bCheckRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if table.contains(SpecialPropsSlots, self.SlotType) and (not bCheckRunWarehouseLogic or not ItemOperaTool.IsSpecialPropSlotsUnlocked()) then
    return false
  end
  local slotConfig = self:_GetSlotConfig()
  if not slotConfig:CheckItemFit(item.id) then
    return false, ItemSlot.EItemFitReason.TypeNotFit
  end
  if slotConfig:CheckItemQualityFit(item.quality) then
    return false, ItemSlot.EItemFitReason.QualityNotFit
  end
  if not bIgnorePartsCheck then
    local bHasNotMatchSlotPart, notMatchSlotPartIds = item:CheckHasNotMatchSlotPart(self.SlotType)
    if bHasNotMatchSlotPart then
      return false, ItemSlot.EItemFitReason.HasNotMatchSlotPart, notMatchSlotPartIds
    end
  end
  if bCheckRunWarehouseLogic then
    local itemNotFit, canMoveMaxNum = ItemMatchConditionTool.CheckCanMoveToSlot(item, self.SlotType)
    if canMoveMaxNum then
      return false, ItemSlot.EItemFitReason.ItemNumNotFit, nil, canMoveMaxNum
    elseif itemNotFit then
      return false, ItemSlot.EItemFitReason.ItemNotFit
    end
    if not ItemMatchConditionTool.CheckExpirePartWeaponToSlot(item, self.SlotType) then
      return false, ItemSlot.EItemFitReason.VipExtExpired
    end
  end
  if ItemSlot.ENABLE_CHECK_FOR_AUTOLOOT and Module.Looting:IsInAutoLootState() and item.InSlot and self._slotGroupId ~= item.InSlot:GetSlotGroup() then
    local lootObjectType = Server.LootingServer:GetCurrentInteractorType()
    if lootObjectType == EGamePickupType.NearbyPickups or self.SlotType ~= ESlotType.NearbyPickups then
      return false, ItemSlot.EItemFitReason.NotAllowedPutInAutoLoot
    end
  end
  if bCheckRunWarehouseLogic and ItemOperaTool.VerifyTargetSlotState(self, bShowTip) then
    return false, ItemSlot.EItemFitReason.VipExtExpired
  end
  if not bCheckRunWarehouseLogic and self:IsKeyContainerSlot() then
    return false, ItemSlot.EItemFitReason.KeyContainerNotAllowInGame
  end
  if ItemHelperTool.IsArmedForceWithTDMSlotType(self.SlotType) then
    if ItemHelperTool.IsArmedForce1PropByItem(item) and ItemHelperTool.IsArmedForceProp1SlotType(self.SlotType) then
      return true, ItemSlot.EItemFitReason.Fit
    elseif ItemHelperTool.IsArmedForce2PropByItem(item) and ItemHelperTool.IsArmedForceProp2SlotType(self.SlotType) then
      return true, ItemSlot.EItemFitReason.Fit
    else
      logwarning("CheckItemFitSlot IsArmedForceWithTDMSlotType but item.gameItemType is Valid", item.id, item.name, item.gameItemType)
      return false, ItemSlot.EItemFitReason.ArmedForceNotMatch
    end
  elseif self.SlotType ~= ESlotType.MainContainer and ItemHelperTool.IsArmedForceUniquePropById(item.id) then
    return false, ItemSlot.EItemFitReason.ArmedForceNotMatch
  end
  if self.SlotType == ESlotType.NearbyContainer then
    local box = Server.LootingServer:GetCurrentInteractingBox()
    if isvalid(box) and box:IsDeadbodyInterLayerBox() and not box:IsAllowPutInItem(item.gid) then
      return false, ItemSlot.EItemFitReason.DeadBodyInterLayer
    end
  end
  if self.SlotType == ESlotType.ArchiveContainer then
    if self:GetSlotGroup() ~= ESlotGroup.DeadBody then
      return false, ItemSlot.EItemFitReason.ArchiveNotMatchDeadBody
    end
    local itemFeature = item:GetFeature(EFeatureType.Default)
    if not itemFeature or not itemFeature:IsArchiveItem() then
      return false, ItemSlot.EItemFitReason.TypeNotFit
    end
    local bMatch = true
    local archiveInfo = item:GetArchiveInfo()
    if archiveInfo.BeKilledUin == 0 then
      bMatch = false
    end
    if bMatch and not archiveInfo.bBornInCurrentRoom then
      bMatch = false
    end
    local interactor = Server.LootingServer:GetCurrentInteractingBox()
    if bMatch and interactor and interactor.GetKilledInfo and interactor:GetKilledInfo().BeKilledUin ~= archiveInfo.BeKilledUin then
      bMatch = false
    end
    if not bMatch then
      return false, ItemSlot.EItemFitReason.ArchiveNotMatchDeadBody
    end
  end
  if not bCheckRunWarehouseLogic then
    local rawCppInfo = item:GetRawCppInfo()
    if rawCppInfo and rawCppInfo:IsItemUnCarryable(self.SlotType) then
      return false, ItemSlot.EItemFitReason.UnCarryableItem
    end
    if self.SlotType == ESlotType.NearbyContainer then
      local lootObj = Server.LootingServer:GetCurrentInteractingBox()
      if lootObj then
        if lootObj.GetPickupBoxType and lootObj:GetPickupBoxType() == EPickupBoxType.EPickupBoxType_SendGiftBox and not UTreasurePackItemConfigWrapper.IsTreasurePackItem(item.id) then
          return false, ItemSlot.EItemFitReason.ItemIDUnableToPutInTreasure
        end
        if lootObj.InventoryIdName == "99010000081" and ItemConfigTool.IsMandelBrickOrRedBrick(item.id) then
          return false, ItemSlot.EItemFitReason.MandelBrickNotPutInTreasure
        end
      end
    end
  end
  return true, ItemSlot.EItemFitReason.Fit
end

-- Original source @ItemSlot.lua, lines 824-831.
-- First live path: PRIMARY._G[string:ItemSlot][string:CheckVIPSlotIsExpired]
ItemSlot.ItemSlot_CheckVIPSlotIsExpired = function(self)
  if self.SlotType == ESlotType.ExtensionVIP then
    local equipItem = self:GetEquipItem()
    return ItemBaseTool.GetItemExpiredState(equipItem)
  else
    return false
  end
end

-- Original source @ItemSlot.lua, lines 834-842.
-- First live path: PRIMARY._G[string:ItemSlot][string:CheckVipContainerIsExpired]
ItemSlot.ItemSlot_CheckVipContainerIsExpired = function(self)
  if self.SlotType == ESlotType.VipDepositContainer then
    local extItemSlot = Server.InventoryServer:GetSlot(ESlotType.ExtensionVIP)
    local equipItem = extItemSlot and extItemSlot:GetEquipItem()
    if equipItem then
      return ItemBaseTool.GetItemExpiredState(equipItem)
    end
  end
end

-- Original source @ItemSlot.lua, lines 844-846.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsEquipSlot]
ItemSlot.ItemSlot_IsEquipSlot = function(self)
  return self:_GetSlotConfig():IsEquipSlot()
end

-- Original source @ItemSlot.lua, lines 848-850.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsVipSlot]
ItemSlot.ItemSlot_IsVipSlot = function(self)
  return self:_GetSlotConfig():IsVipSlot()
end

-- Original source @ItemSlot.lua, lines 852-854.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsExtContainerSlot]
ItemSlot.ItemSlot_IsExtContainerSlot = function(self)
  return self:_GetSlotConfig():IsExtContainerSlot()
end

-- Original source @ItemSlot.lua, lines 856-858.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsExtendSlot]
ItemSlot.ItemSlot_IsExtendSlot = function(self)
  return self:_GetSlotConfig():IsExtendSlot()
end

-- Original source @ItemSlot.lua, lines 860-862.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsVipContainerSlot]
ItemSlot.ItemSlot_IsVipContainerSlot = function(self)
  return self:_GetSlotConfig():IsVipContainerSlot()
end

-- Original source @ItemSlot.lua, lines 864-866.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsVipExtSlot]
ItemSlot.ItemSlot_IsVipExtSlot = function(self)
  return self:_GetSlotConfig():IsVipExtSlot()
end

-- Original source @ItemSlot.lua, lines 868-870.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsEquipableSlot]
ItemSlot.ItemSlot_IsEquipableSlot = function(self)
  return self:_GetSlotConfig():IsEquipableSlot()
end

-- Original source @ItemSlot.lua, lines 872-874.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsMedicineSlot]
ItemSlot.ItemSlot_IsMedicineSlot = function(self)
  return self:_GetSlotConfig():IsMedicineSlot()
end

-- Original source @ItemSlot.lua, lines 880-882.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsWeaponSlot]
ItemSlot.ItemSlot_IsWeaponSlot = function(self)
  return self:_GetSlotConfig():IsWeaponSlot()
end

-- Original source @ItemSlot.lua, lines 884-886.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsMainWeaponSlot]
ItemSlot.ItemSlot_IsMainWeaponSlot = function(self)
  return self:_GetSlotConfig():IsMainWeaponSlot()
end

-- Original source @ItemSlot.lua, lines 888-890.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsSOLMeleeWeaponSlot]
ItemSlot.ItemSlot_IsSOLMeleeWeaponSlot = function(self)
  return self:_GetSlotConfig():IsSOLMeleeWeaponSlot()
end

-- Original source @ItemSlot.lua, lines 892-894.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsMpMeleeWeaponSlot]
ItemSlot.ItemSlot_IsMpMeleeWeaponSlot = function(self)
  return self:_GetSlotConfig():IsMpMeleeWeaponSlot()
end

-- Original source @ItemSlot.lua, lines 896-898.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsPistrolSlot]
ItemSlot.ItemSlot_IsPistrolSlot = function(self)
  return self:_GetSlotConfig():IsPistrolSlot()
end

-- Original source @ItemSlot.lua, lines 900-902.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsDepositorySlot]
ItemSlot.ItemSlot_IsDepositorySlot = function(self)
  return self:_GetSlotConfig():IsDepositorySlot()
end

-- Original source @ItemSlot.lua, lines 904-906.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsContainerSlot]
ItemSlot.ItemSlot_IsContainerSlot = function(self)
  return self:_GetSlotConfig():IsContainerSlot()
end

-- Original source @ItemSlot.lua, lines 908-911.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsGridContainerSlot]
ItemSlot.ItemSlot_IsGridContainerSlot = function(self)
  local slotConfig = self:_GetSlotConfig()
  return slotConfig:IsContainerSlot() or slotConfig:IsDepositorySlot()
end

-- Original source @ItemSlot.lua, lines 913-915.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsGameNearbySlot]
ItemSlot.ItemSlot_IsGameNearbySlot = function(self)
  return self:_GetSlotConfig():IsGameNearbySlot()
end

-- Original source @ItemSlot.lua, lines 917-919.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsEquipContainerSlot]
ItemSlot.ItemSlot_IsEquipContainerSlot = function(self)
  return self:_GetSlotConfig():IsEquipContainerSlot()
end

-- Original source @ItemSlot.lua, lines 921-923.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsEquipChestAndBagSlot]
ItemSlot.ItemSlot_IsEquipChestAndBagSlot = function(self)
  return self:_GetSlotConfig():IsEquipChestAndBagSlot()
end

-- Original source @ItemSlot.lua, lines 925-927.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsEquipSafeBoxAndKeyChain]
ItemSlot.ItemSlot_IsEquipSafeBoxAndKeyChain = function(self)
  return self:_GetSlotConfig():IsEquipSafeBoxAndKeyChain()
end

-- Original source @ItemSlot.lua, lines 929-931.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsEquipment]
ItemSlot.ItemSlot_IsEquipment = function(self)
  return self:_GetSlotConfig():IsEquipment()
end

-- Original source @ItemSlot.lua, lines 933-935.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsBulletSlot]
ItemSlot.ItemSlot_IsBulletSlot = function(self)
  return self:_GetSlotConfig():IsBulletSlot()
end

-- Original source @ItemSlot.lua, lines 937-939.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsEquipmentSlot]
ItemSlot.ItemSlot_IsEquipmentSlot = function(self)
  return self:_GetSlotConfig():IsEquipmentSlot()
end

-- Original source @ItemSlot.lua, lines 941-943.
-- First live path: PRIMARY._G[string:ItemSlot][string:CheckTypesAndGroup]
ItemSlot.ItemSlot_CheckTypesAndGroup = function(self, slotTypes, slotGroup)
  return table.contains(slotTypes, self.SlotType) and self:GetSlotGroup() == slotGroup
end

-- Original source @ItemSlot.lua, lines 946-948.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsPlayerBagRefSlot]
ItemSlot.ItemSlot_IsPlayerBagRefSlot = function(self)
  return self:CheckTypesAndGroup(bagRefSlots, ESlotGroup.Player)
end

-- Original source @ItemSlot.lua, lines 950-952.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsTempSlot]
ItemSlot.ItemSlot_IsTempSlot = function(self)
  return self.SlotType == ESlotType.TempContainer or self.SlotType == ESlotType.TempSubContainer
end

-- Original source @ItemSlot.lua, lines 954-956.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsKeyContainerSlot]
ItemSlot.ItemSlot_IsKeyContainerSlot = function(self)
  return self:_GetSlotConfig():IsKeyContainerSlot()
end

-- Original source @ItemSlot.lua, lines 958-960.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsSafeBoxContainerSlot]
ItemSlot.ItemSlot_IsSafeBoxContainerSlot = function(self)
  return self:_GetSlotConfig():IsSafeBoxContainerSlot()
end

-- Original source @ItemSlot.lua, lines 962-974.
-- First live path: PRIMARY._G[string:ItemSlot][string:InitKeyChainStructFromItemInfo]
ItemSlot.ItemSlot_InitKeyChainStructFromItemInfo = function(self, itemInfo)
  local spaceInfoArr = itemInfo.KeyChainSpaceArr
  local printLogFunc = ItemSlot.bUseErrorLog and logerror or loginfo
  self:_FreeSpaceBatch()
  for _, spaceInfo in pairs(spaceInfoArr) do
    printLogFunc("ItemSlot:InitKeyChainStructFromItemInfo", self:GetSlotGroup(), self.SlotType, spaceInfo.Index, spaceInfo.Length)
    local newSpace = self:_ObtainItemSlotSpace()
    newSpace:InitFromKeyChainSpaceInfo(spaceInfo)
    self._spaceBatch[newSpace.index] = newSpace
  end
  self:SortSpaceIndex()
end

-- Original source @ItemSlot.lua, lines 978-982.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetContainerType]
ItemSlot.ItemSlot_GetContainerType = function(self)
  if self:IsContainerSlot() then
    return math.floor(self.SlotType / 1000)
  end
end

-- Original source @ItemSlot.lua, lines 986-1001.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetContainerSlotType]
ItemSlot.ItemSlot_GetContainerSlotType = function(self)
  if self:IsEquipContainerSlot() then
    return self.SlotType * 1000 + 1
  end
  return -1
end

-- Original source @ItemSlot.lua, lines 1004-1008.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetExtSlotByExtContainerSlot]
ItemSlot.ItemSlot_GetExtSlotByExtContainerSlot = function(self)
  if self:IsDepositorySlot() then
    return self.SlotType * 1000 + 1
  end
end

-- Original source @ItemSlot.lua, lines 1012-1018.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetUsedCapacity]
ItemSlot.ItemSlot_GetUsedCapacity = function(self)
  local usedCapacity = 0
  for i, item in ipairs(self._containItems) do
    usedCapacity = usedCapacity + item.size
  end
  return usedCapacity
end

-- Original source @ItemSlot.lua, lines 1024-1026.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetRemainingSpaceSize]
ItemSlot.ItemSlot_GetRemainingSpaceSize = function(self)
  return self._totalCapacity - self:GetUsedCapacity()
end

-- Original source @ItemSlot.lua, lines 1028-1035.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsContainerSlotFull]
ItemSlot.ItemSlot_IsContainerSlotFull = function(self)
  if not self:IsContainerSlot() then
    return nil
  end
  local usedCapacity = self:GetUsedCapacity()
  return usedCapacity >= self._totalCapacity
end

-- Original source @ItemSlot.lua, lines 1037-1044.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsContainerSlotEnough]
ItemSlot.ItemSlot_IsContainerSlotEnough = function(self, needSize)
  if not self:IsContainerSlot() then
    return nil
  end
  local remainCapacity = self:GetRemainingSpaceSize()
  return needSize <= remainCapacity
end

-- Original source @ItemSlot.lua, lines 1047-1049.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotGroup]
ItemSlot.ItemSlot_GetSlotGroup = function(self)
  return self._slotGroupId
end

-- Original source @ItemSlot.lua, lines 1051-1053.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotGroupIsTempRental]
ItemSlot.ItemSlot_GetSlotGroupIsTempRental = function(self)
  return self._slotGroupId == ESlotGroup.Rental_1 or self._slotGroupId == ESlotGroup.Rental_2 or self._slotGroupId == ESlotGroup.Rental_3
end

-- Original source @ItemSlot.lua, lines 1055-1057.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetTotalCapacity]
ItemSlot.ItemSlot_GetTotalCapacity = function(self)
  return self._totalCapacity
end

-- Original source @ItemSlot.lua, lines 1059-1061.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotCells]
ItemSlot.ItemSlot_GetSlotCells = function(self)
  return self._slotCells
end

-- Original source @ItemSlot.lua, lines 1063-1065.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSpaceBatch]
ItemSlot.ItemSlot_GetSpaceBatch = function(self)
  return self._spaceBatch
end

-- Original source @ItemSlot.lua, lines 1067-1069.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetLastSpaceBatch]
ItemSlot.ItemSlot_GetLastSpaceBatch = function(self)
  return self._lastSpaceBatch
end

-- Original source @ItemSlot.lua, lines 1071-1073.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSelfSlotConfig]
ItemSlot.ItemSlot_GetSelfSlotConfig = function(self)
  return self:_GetSlotConfig()
end

-- Original source @ItemSlot.lua, lines 1075-1077.
-- First live path: PRIMARY._G[string:ItemSlot][string:SetSelfSlotConfig]
ItemSlot.ItemSlot_SetSelfSlotConfig = function(self, config)
  self._slotConfig = config
end

-- Original source @ItemSlot.lua, lines 1084-1091.
-- First live path: PRIMARY._G[string:ItemSlot][string:SetItemPosFromPb]
ItemSlot.ItemSlot_SetItemPosFromPb = function(self, item, propLoc)
  local newLoc = ItemLocation:NewIns()
  newLoc:InitFromPb(self, propLoc)
  self:SetItemPosFromLoc(item, newLoc)
  return newLoc
end

-- Original source @ItemSlot.lua, lines 1095-1116.
-- First live path: PRIMARY._G[string:ItemSlot][string:SetItemPosFromCppItemLocation]
ItemSlot.ItemSlot_SetItemPosFromCppItemLocation = function(self, item, cppItemLocation)
  local newLoc
  if self.SlotType == ESlotType.NearbyPickups then
    newLoc = self:GetCachedLoc(item.gid)
    if not (newLoc and newLoc:CheckLocationValidInSlot()) or newLoc:CheckLocationUsed() then
      newLoc = self:TryFindLocationForItem(item)
      self:SetCachedLoc(item.gid, newLoc)
      if not newLoc then
        error("散落物不可能空间不足！")
      end
    end
  else
    newLoc = ItemLocation:NewIns()
    newLoc:InitFromCppItemLocation(self, cppItemLocation)
  end
  self:SetItemPosFromLoc(item, newLoc)
  return newLoc
end

-- Original source @ItemSlot.lua, lines 1120-1127.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetCachedLoc]
ItemSlot.ItemSlot_GetCachedLoc = function(self, gid)
  if not self._preCachedItemLoc then
    return nil
  end
  local targetCachedLoc = self._preCachedItemLoc[gid]
  return targetCachedLoc
end

-- Original source @ItemSlot.lua, lines 1129-1134.
-- First live path: PRIMARY._G[string:ItemSlot][string:SetCachedLoc]
ItemSlot.ItemSlot_SetCachedLoc = function(self, gid, itemLoc)
  if not self._preCachedItemLoc then
    self._preCachedItemLoc = {}
  end
  self._preCachedItemLoc[gid] = itemLoc
end

-- Original source @ItemSlot.lua, lines 1136-1138.
-- First live path: PRIMARY._G[string:ItemSlot][string:ClearCachedLoc]
ItemSlot.ItemSlot_ClearCachedLoc = function(self)
  self._preCachedItemLoc = {}
end

-- Original source @ItemSlot.lua, lines 1144-1189.
-- First live path: PRIMARY._G[string:ItemSlot][string:SetItemPosFromLoc]
ItemSlot.ItemSlot_SetItemPosFromLoc = function(self, item, newLoc)
  local oldLoc = self._itemsPosition[item.instanceId]
  if oldLoc then
    for i, j in oldLoc:GetPointIter() do
      self:SetSlotCellData(i, j, oldLoc.SubIndex, nil, nil)
    end
  end
  self._itemsPosition[item.instanceId] = newLoc
  self._itemsAbsLocY[item.instanceId] = nil
  if self:IsNeedOrderItems() then
    self._itemsAbsLocX[item.instanceId] = nil
    table.removebyvalue(self._orderedItems, item)
  end
  if newLoc then
    local X, Y = self:GetAbsLocation(newLoc.SubIndex, newLoc.X, newLoc.Y)
    self._itemsAbsLocY[item.instanceId] = {
      top = Y,
      bottom = Y + newLoc.Height * ItemConfig.DefaultItemViewSize
    }
    if self:IsNeedOrderItems() then
      self._itemsAbsLocX[item.instanceId] = X
      local insertPos = #self._orderedItems + 1
      for i, Item in ipairs(self._orderedItems) do
        local ItemY = self._itemsAbsLocY[Item.instanceId].top
        if Y < ItemY or Y == ItemY and X < self._itemsAbsLocX[Item.instanceId] then
          insertPos = i
          break
        end
      end
      table.insert(self._orderedItems, insertPos, item)
    end
    for i, j in newLoc:GetPointIter() do
      local cellData = self:GetSlotCellData(i, j, newLoc.SubIndex)
      if cellData and cellData.item ~= nil and cellData.item ~= item then
        logerror(string.format("ItemSlot:SetItemPosFromLoc cover cellData[Loc=(X=%d,Y=%d),Item=(Name=%s,Gid=%d)] for Item=(Name=%s,Gid=%d)", i, j, cellData.item.name or "None", cellData.item.instanceId or 0, item.name or "None", item.instanceId or 0))
        if not ItemOperaTool.CheckRunWarehouseLogic() then
          Server.LootingServer:MarkNeedReloadAllItems("CellConflict")
        end
        break
      end
    end
    for i, j in newLoc:GetPointIter() do
      self:SetSlotCellData(i, j, newLoc.SubIndex, newLoc, item)
    end
  end
end

-- Original source @ItemSlot.lua, lines 1191-1195.
-- First live path: PRIMARY._G[string:ItemSlot][string:OnAutoLootOnPCEnabledOrNot]
ItemSlot.ItemSlot_OnAutoLootOnPCEnabledOrNot = function(self)
  if not IsConsole() and ItemSlot.bNeedOrderItemsOnPC and self:IsNeedOrderItems() then
    self:RefreshInfoByAbsLoc()
  end
end

-- Original source @ItemSlot.lua, lines 1197-1199.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsNeedOrderItems]
ItemSlot.ItemSlot_IsNeedOrderItems = function(self)
  return (IsConsole() or ItemSlot.bNeedOrderItemsOnPC) and (self._slotGroupId == ESlotGroup.DeadBody or self._slotGroupId == ESlotGroup.Nearby) and not self:IsEquipableSlot()
end

-- Original source @ItemSlot.lua, lines 1201-1203.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemsPosition]
ItemSlot.ItemSlot_GetItemsPosition = function(self)
  return self._itemsPosition
end

-- Original source @ItemSlot.lua, lines 1206-1210.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemLocation]
ItemSlot.ItemSlot_GetItemLocation = function(self, item)
  if item then
    return self._itemsPosition[item.instanceId]
  end
end

-- Original source @ItemSlot.lua, lines 1212-1214.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemsAbsLocY]
ItemSlot.ItemSlot_GetItemsAbsLocY = function(self)
  return self._itemsAbsLocY
end

-- Original source @ItemSlot.lua, lines 1216-1222.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemAbsLocY]
ItemSlot.ItemSlot_GetItemAbsLocY = function(self, item)
  local absLocY = self._itemsAbsLocY[item.instanceId]
  if absLocY then
    return absLocY.top, absLocY.bottom
  end
  return 0, 0
end

-- Original source @ItemSlot.lua, lines 1224-1226.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetOrderedItems]
ItemSlot.ItemSlot_GetOrderedItems = function(self)
  return self._orderedItems
end

-- Original source @ItemSlot.lua, lines 1231-1357.
-- First live path: PRIMARY._G[string:ItemSlot][string:TryFindLocationForItem]
ItemSlot.ItemSlot_TryFindLocationForItem = function(self, item, ignoreItemGids)
  ignoreItemGids = setdefault(ignoreItemGids, {})
  local itemLength, itemHeight = item:GetSizeInSlot(self.SlotType)
  if itemLength == 0 and itemHeight == 0 then
    return
  end
  local indexArray = table.keys(self._spaceBatch)
  if self:IsEquipableSlot() and not self:GetEquipItem() and #indexArray == 1 then
    if not self:GetEquipItem() then
      local newLoc = ItemLocation:NewIns()
      newLoc:Init(self, 0, 0, 1, 1, indexArray[1], false)
      return newLoc
    end
    return
  end
  local foundLoc
  local bHasFound = false

  local function CompareLocation(lLoc, rLoc)
    return self:CompareLocation(lLoc.SubIndex, lLoc.X, lLoc.Y, rLoc.SubIndex, rLoc.X, rLoc.Y)
  end

  if GNewLoc then
    GNewLoc:Reset()
  else
    GNewLoc = ItemLocation:NewIns()
  end
  local newLoc = GNewLoc

  local function FindEmptyLocation(index, bRotated)
    local length = bRotated and itemHeight or itemLength
    local height = bRotated and itemLength or itemHeight
    newLoc:Init(self, 0, 0, length, height, index, bRotated)
    local spaceLength = self._spaceBatch[index].length
    local spaceHeight = self._spaceBatch[index].height
    if length > spaceLength or height > spaceHeight then
      return false
    end
    for j = 0, spaceHeight - height do
      for i = 0, spaceLength - length do
        newLoc:SetPosition(i, j)
        local bUsed, _ = newLoc:CheckLocationUsed(ignoreItemGids)
        local bValid = newLoc:CheckLocationValidInSlot()
        if not bUsed and bValid and (not bHasFound or CompareLocation(newLoc, foundLoc)) then
          bHasFound = true
          if not foundLoc then
            foundLoc = ItemLocation:NewIns()
          end
          foundLoc:InitFromOtherLocation(newLoc)
          return true
        end
      end
    end
    return false
  end

  local index2EmptyGridNum = {}
  for _, loc in pairs(self._itemsPosition) do
    local index = loc.SubIndex
    index2EmptyGridNum[index] = index2EmptyGridNum[index] or 0
    index2EmptyGridNum[index] = index2EmptyGridNum[index] + loc.Length * loc.Height
  end
  local emptyGridNum2size2indexArray = {}
  local emptyGridNumList = {}
  local spaceSizeList = {}
  for index, slotSpace in pairs(self._spaceBatch) do
    local spaceSize = slotSpace.length * slotSpace.height
    table.insert(spaceSizeList, spaceSize)
    if index2EmptyGridNum[index] then
      index2EmptyGridNum[index] = math.max(spaceSize - index2EmptyGridNum[index], 0)
    else
      index2EmptyGridNum[index] = spaceSize
    end
    emptyGridNum2size2indexArray[index2EmptyGridNum[index]] = emptyGridNum2size2indexArray[index2EmptyGridNum[index]] or {}
    emptyGridNum2size2indexArray[index2EmptyGridNum[index]][spaceSize] = emptyGridNum2size2indexArray[index2EmptyGridNum[index]][spaceSize] or {}
    table.insert(emptyGridNum2size2indexArray[index2EmptyGridNum[index]][spaceSize], index)
    table.insert(emptyGridNumList, index2EmptyGridNum[index])
  end
  emptyGridNumList = table.unique(emptyGridNumList, true)
  table.sort(emptyGridNumList, function(a, b)
    if a == b or a == nil or b == nil then
      return false
    end
    return a < b
  end)
  spaceSizeList = table.unique(spaceSizeList, true)
  table.sort(spaceSizeList, function(a, b)
    if a == b or a == nil or b == nil then
      return false
    end
    return a < b
  end)
  local itemSize = itemLength * itemHeight
  for _, emptyGridNum in ipairs(emptyGridNumList) do
    local size2indexArray = emptyGridNum2size2indexArray[emptyGridNum]
    if emptyGridNum >= itemSize then
      for _, spaceSize in ipairs(spaceSizeList) do
        if size2indexArray[spaceSize] then
          for _, index in ipairs(size2indexArray[spaceSize]) do
            if (self.SlotType ~= ESlotType.KeyChainContainer or ItemOperaTool.CheckKeyMatchIndex(item, index)) and not FindEmptyLocation(index, false) and itemLength ~= itemHeight then
              FindEmptyLocation(index, true)
            end
          end
        end
      end
      if bHasFound then
        return foundLoc
      end
    end
  end
end

-- Original source @ItemSlot.lua, lines 1359-1376.
-- First live path: PRIMARY._G[string:ItemSlot][string:CompareLocation]
ItemSlot.ItemSlot_CompareLocation = function(self, lidx, lx, ly, ridx, rx, ry)
  if lidx ~= ridx then
    local lX, lY = self:GetAbsLocation(lidx, lx, ly)
    local rX, rY = self:GetAbsLocation(ridx, rx, ry)
    if lY ~= rY then
      return lY < rY
    end
    if lX ~= rX then
      return lX < rX
    end
    return lidx < ridx
  else
    if ly ~= ry then
      return ly < ry
    end
    return lx < rx
  end
end

-- Original source @ItemSlot.lua, lines 1378-1386.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetAbsLocation]
ItemSlot.ItemSlot_GetAbsLocation = function(self, index, x, y)
  local space = self._spaceBatch[index]
  if space then
    local X = space.startX + x * ItemConfig.DefaultItemViewSize
    local Y = space.startY + y * ItemConfig.DefaultItemViewSize
    return X, Y
  end
  return -1, -1
end

-- Original source @ItemSlot.lua, lines 1388-1398.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemInSlotNumById]
ItemSlot.ItemSlot_GetItemInSlotNumById = function(self, itemId, fCheckFilterFunc)
  local num = 0
  if self._containItems and next(self._containItems) then
    for i, Item in ipairs(self._containItems) do
      if Item.id == itemId and fCheckFilterFunc(Item) then
        num = num + Item.num
      end
    end
  end
  return num
end

-- Original source @ItemSlot.lua, lines 1400-1415.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetItemCanMergeNumById]
ItemSlot.ItemSlot_GetItemCanMergeNumById = function(self, itemId, fCheckFilterFunc)
  local canFillNum = 0
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  if 1 < maxStackNum and self._containItems and next(self._containItems) then
    for i, item in ipairs(self._containItems) do
      if item.id == itemId and fCheckFilterFunc(item) and maxStackNum > item.num then
        canFillNum = canFillNum + (maxStackNum - item.num)
      end
    end
  end
  return canFillNum
end

-- Original source @ItemSlot.lua, lines 1418-1501.
-- First live path: PRIMARY._G[string:ItemSlot][string:TryChangeLocationsByItemNum]
ItemSlot.ItemSlot_TryChangeLocationsByItemNum = function(self, itemId, changeNum, fCheckFilterFunc)
  fCheckFilterFunc = setdefault(fCheckFilterFunc, function()
    return true
  end)
  local cacheItemsChanged = {}
  local fakeGid = -1
  local ret = {}
  local carryNum = self:GetItemInSlotNumById(itemId, fCheckFilterFunc)
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  local canFillNum = self:GetItemCanMergeNumById(itemId, fCheckFilterFunc)
  if changeNum ~= 0 then
    if 0 < changeNum then
      local extraNum = changeNum - canFillNum
      local needNum = changeNum
      if 0 < canFillNum then
        if self._containItems and next(self._containItems) then
          for i, item in ipairs(self._containItems) do
            if 0 < needNum and item.id == itemId and fCheckFilterFunc(item) then
              local targetLoc = self:GetItemLocation(item)
              if not targetLoc then
                break
              end
              cacheItemsChanged[item] = targetLoc
              needNum = needNum - (maxStackNum - item.num)
            end
          end
        end
        for item, loc in pairs(cacheItemsChanged) do
          table.insert(ret, loc:ToPbLocation())
        end
      end
      if not (0 < extraNum and 0 < needNum) then
        goto lbl_187
      end
      local changeSingleNum = math.ceil(extraNum / maxStackNum)
      cacheItemsChanged = {}
      while 0 < changeSingleNum do
        local tmpItem = ItemBase:NewIns(itemId, 1, fakeGid, false, ESlotGroup.None)
        fakeGid = fakeGid - 1
        local targetLoc = self:TryFindLocationForItem(tmpItem)
        if not targetLoc then
          break
        end
        cacheItemsChanged[tmpItem] = targetLoc
        self:SetItemPosFromLoc(tmpItem, targetLoc)
        changeSingleNum = changeSingleNum - 1
      end
      for item, Loc in pairs(cacheItemsChanged) do
        table.insert(ret, Loc:ToPbLocation())
        self:SetItemPosFromLoc(item, nil)
      end
    else
      local changeSingleNum = math.ceil(math.abs(changeNum) / maxStackNum)
      print(changeSingleNum, "changeSingleNum")
      if self._containItems and next(self._containItems) then
        for i, item in ipairs(self._containItems) do
          if 0 < changeSingleNum and item.id == itemId and fCheckFilterFunc(item) then
            local targetLoc = self:GetItemLocation(item)
            if not targetLoc then
              break
            end
            cacheItemsChanged[item] = targetLoc
            self:SetItemPosFromLoc(item, nil)
            changeSingleNum = changeSingleNum - 1
          end
        end
      end
      for item, loc in pairs(cacheItemsChanged) do
        table.insert(ret, loc:ToPbLocation())
        self:SetItemPosFromLoc(item, loc)
      end
    end
  end
  ::lbl_187::
  print("changeLocNum:", #ret, "changeNum:", changeNum, "canFillNum:", canFillNum)
  return ret
end

-- Original source @ItemSlot.lua, lines 1503-1592.
-- First live path: PRIMARY._G[string:ItemSlot][string:CalNumOfItemCanPlaced]
ItemSlot.ItemSlot_CalNumOfItemCanPlaced = function(self, itemId)
  local ret = 0
  local itemConfig = ItemConfigTool.GetItemConfigById(itemId)
  if not itemConfig then
    return ret
  end
  local length, height = itemConfig.Length, itemConfig.Width
  local newLoc = ItemLocation:NewIns()
  local tmpItem = ItemBase:NewIns(itemId)

  local function f(length, height, i, j, index)
    newLoc:Init(self, i, j, length, height, index)
    local bUsed, _ = newLoc:CheckLocationUsed()
    local bValid = newLoc:CheckLocationValidInSlot()
    return not bUsed and bValid
  end

  local key, bValid
  for index, slotSpace in pairs(self._spaceBatch) do
    local bIndexValid = true
    if self.SlotType == ESlotType.KeyChainContainer and not ItemOperaTool.CheckKeyMatchIndex(item, index) then
      bIndexValid = false
    end
    if bIndexValid then
      local spaceLength = slotSpace.length
      local spaceHeight = slotSpace.height
      for j = 0, spaceHeight - height do
        for i = 0, spaceLength - length do
          if self:GetSlotCellData(i, j, index) == nil then
            bValid = f(length, height, i, j, index)
            bValid = bValid or f(height, length, i, j, index)
            if bValid then
              for i, j in newLoc:GetPointIter() do
                key = ItemSlot.GetKeyByPos(i, j, index)
                self._slotCells[key] = {item = tmpItem, marked = true}
              end
              ret = ret + 1
            end
          end
        end
      end
    end
    if slotSpace.length ~= slotSpace.height and bIndexValid then
      local spaceLength = slotSpace.length
      local spaceHeight = slotSpace.height
      for j = 0, spaceHeight - length do
        for i = 0, spaceLength - height do
          if self:GetSlotCellData(i, j, index) == nil then
            bValid = f(length, height, i, j, index)
            bValid = bValid or f(height, length, i, j, index)
            if bValid then
              local repeteated = false
              for i, j in newLoc:GetPointIter() do
                key = ItemSlot.GetKeyByPos(i, j, index)
                if self._slotCells[key] ~= nil and not self._slotCells[key].marked then
                  repeteated = true
                else
                  self._slotCells[key] = {item = tmpItem, marked = true}
                end
              end
              if not repeteated then
                ret = ret + 1
              end
            end
          end
        end
      end
    end
  end
  for k, v in pairs(self._slotCells) do
    if v.marked then
      self._slotCells[k] = nil
    end
  end
  return ret
end

-- Original source @ItemSlot.lua, lines 1594-1609.
-- First live path: PRIMARY._G[string:ItemSlot][string:IsPosOccupied]
ItemSlot.ItemSlot_IsPosOccupied = function(self, x, y, length, height)
  if self._containItems and next(self._containItems) then
    for i, item in ipairs(self._containItems) do
      local location = self:GetItemLocation(item)
      if not location then
        return false
      end
      local x0, y0, x1, y1 = location.X, location.Y, location.Length, location.Height
      if x >= x0 and y >= y0 and length <= x1 and height <= y1 and x < x0 + x1 and y < y0 + y1 then
        return true
      end
    end
  end
  return false
end

-- Original source @ItemSlot.lua, lines 1611-1613.
-- First live path: PRIMARY._G[string:ItemSlot][string:HasSubSlot]
ItemSlot.ItemSlot_HasSubSlot = function(self)
  return self:GetSpacesNum() > 1
end

-- Original source @ItemSlot.lua, lines 1615-1622.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSlotName]
ItemSlot.ItemSlot_GetSlotName = function(self)
  local slotConfig = self:_GetSlotConfig()
  if slotConfig then
    return slotConfig.name
  else
    return ""
  end
end

-- Original source @ItemSlot.lua, lines 1624-1630.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetBottomOfAllItems]
ItemSlot.ItemSlot_GetBottomOfAllItems = function(self)
  local bottom = 0
  for gid, loc in pairs(self._itemsPosition) do
    bottom = math.max(bottom, loc.Bottom)
  end
  return bottom
end

-- Original source @ItemSlot.lua, lines 1633-1642.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetStackCount]
ItemSlot.ItemSlot_GetStackCount = function(self, srcItem)
  local canStackNum = 0
  local allItems = self:GetItems()
  for _, inItem in ipairs(allItems) do
    if ItemBaseTool.CheckItemCanCombine(srcItem, inItem) then
      canStackNum = canStackNum + (inItem.maxStackCount - inItem.num)
    end
  end
  return canStackNum
end

-- Original source @ItemSlot.lua, lines 1644-1650.
-- First live path: PRIMARY._G[string:ItemSlot][string:RecalculateGeometry]
ItemSlot.ItemSlot_RecalculateGeometry = function(self)
  loginfo(string.format("ItemSlot:RecalculateGeometry slottype=%d slotgroup=%d", self.SlotType, self._slotGroupId))
  for index, space in pairs(self._spaceBatch) do
    space:RecalculateGeometry()
  end
  self:RefreshInfoByAbsLoc()
end

-- Original source @ItemSlot.lua, lines 1652-1669.
-- First live path: PRIMARY._G[string:ItemSlot][string:ShouldCacheRawGeometryData]
ItemSlot.ItemSlot_ShouldCacheRawGeometryData = function(self)
  local inGameController = InGameController:Get()
  if inGameController:IsArena() and self:GetSlotGroup() == ESlotGroup.Player then
    return true
  end
  if ItemOperaTool.CheckRunWarehouseLogic() and self:GetSlotGroup() == ESlotGroup.Player then
    if table.contains(AllContainerSlots, self.SlotType) or self.SlotType == ESlotType.MainContainer then
      return true
    end
    local allExtIds = Server.InventoryServer:GetAllExtIds()
    for _, extId in ipairs(allExtIds) do
      if self.SlotType == extId then
        return true
      end
    end
  end
  return self:GetSlotGroup() == ESlotGroup.MainRental
end

-- Original source @ItemSlot.lua, lines 1674-1685.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetContaineItemsByIndex]
ItemSlot.ItemSlot_GetContaineItemsByIndex = function(self, index)
  local ret = {}
  local loc
  for _, item in ipairs(self._containItems) do
    loc = self:GetItemLocation(item)
    if loc and loc.SubIndex == index then
      table.insert(ret, item)
    end
  end
  return ret
end

-- Original source @ItemSlot.lua, lines 1696-1710.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetFirstItem]
ItemSlot.ItemSlot_GetFirstItem = function(self)
  local minX, minY = math.maxinteger, math.maxinteger
  local targetItemGID = 0
  for itemGID, loc in pairs(self._itemsPosition) do
    local x, y = loc:GetAbsolutePos()
    if minY > y or y == minY and minX > x then
      minX = x
      minY = y
      targetItemGID = itemGID
    end
  end
  return targetItemGID
end

-- Original source @ItemSlot.lua, lines 1713-1755.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetSortedItemsPosition]
ItemSlot.ItemSlot_GetSortedItemsPosition = function(self)
  local mt = {
    __index = self._itemsPosition,
    __newindex = function(_, key, value)
      self._itemsPosition[key] = value
    end,
    __pairs = function()
      local keys = {}
      for key in pairs(self._itemsPosition) do
        table.insert(keys, key)
      end
      table.sort(keys, function(a, b)
        local locA, locB = self._itemsPosition[a], self._itemsPosition[b]
        if locA.Y ~= locB.Y then
          return locA.Y < locB.Y
        else
          return locA.X < locB.X
        end
      end)
      local i = 0
      return function()
        i = i + 1
        if keys[i] then
          return keys[i], self._itemsPosition[keys[i]]
        end
      end
    end
  }
  local tblB = {}
  setmetatable(tblB, mt)
  return tblB
end

-- Original source @ItemSlot.lua, lines 1759-1783.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetFirstItem_CanPutInDIYCabinet]
ItemSlot.ItemSlot_GetFirstItem_CanPutInDIYCabinet = function(self)
  local minX, minY = math.maxinteger, math.maxinteger
  local targetItemGID = 0
  local targetTable = self:GetSortedItemsPosition()
  for itemGID, loc in pairs(targetTable) do
    local x, y = loc:GetAbsolutePos()
    if minY > y or y == minY and minX > x then
      local bIsFocusAble = false
      if itemGID ~= 0 then
        local targetItem = Server.InventoryServer:GetItemByGid(itemGID, self:GetSlotGroup())
        if targetItem then
          bIsFocusAble = targetItem:CanPutInDIYCabinet()
        end
      end
      if bIsFocusAble then
        minX = x
        minY = y
        targetItemGID = itemGID
      end
    end
  end
  return targetItemGID
end

-- Original source @ItemSlot.lua, lines 1785-1799.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetLastItem]
ItemSlot.ItemSlot_GetLastItem = function(self)
  local maxX, maxY = math.mininteger, math.mininteger
  local targetItemGID = 0
  for itemGID, loc in pairs(self._itemsPosition) do
    local x, y = loc:GetAbsolutePos()
    if maxY < y or y == maxY and maxX < x then
      maxX = x
      maxY = y
      targetItemGID = itemGID
    end
  end
  return targetItemGID
end

-- Original source @ItemSlot.lua, lines 1801-1870.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetNearestItemPosInDirection]
ItemSlot.ItemSlot_GetNearestItemPosInDirection = function(self, x, y, index, direction, bLoop)
  assert(math.type(direction) == "integer" and 0 <= direction and direction <= 3)
  if self:IsBatchSlot() and bLoop then
    logwarning("GetNearestItemPosInDirection batch slot not support loop")
    bLoop = false
  end
  local minDistance, minSubDistance = math.maxinteger, math.maxinteger
  local minLocation
  local targetItemGID = 0
  local overlapItem = self:GetItemAtPos(x, y, index)
  local overlapItemGID = 0
  local top, bottom, left, right = 0, 0, 0, 0
  if overlapItem then
    overlapItemGID = overlapItem.gid
    local overlapItemLoc = self:GetItemLocation(overlapItem)
    left, top, right, bottom = overlapItemLoc:GetAbsoluteEdge()
  else
    local absX, absY = self:GetAbsLocation(index, x, y)
    top, bottom, left, right = absY, absY, absX, absX
  end
  for itemGID, loc in pairs(self._itemsPosition) do
    local eachX, eachY = loc:GetAbsolutePos()
    if (direction == 2 and top > eachY or direction == 3 and bottom < eachY or direction == 0 and left > eachX or direction == 1 and right < eachX) and itemGID ~= overlapItemGID then
      local distanceX = math.abs(left - eachX)
      local distanceY = math.abs(top - eachY)
      local distance = (direction == 2 or direction == 3) and distanceY or distanceX
      local subDistance = (direction == 2 or direction == 3) and distanceX or distanceY
      if minDistance > distance then
        minDistance = distance
        minSubDistance = subDistance
        minLocation = loc
        targetItemGID = itemGID
      elseif distance == minDistance and subDistance < minSubDistance then
        minDistance = distance
        minSubDistance = subDistance
        minLocation = loc
        targetItemGID = itemGID
      end
    end
  end
  if targetItemGID == 0 and bLoop then
    if direction == 2 then
      return self:GetNearestItemPosInDirection(x, self.Width + 1, index, direction, false)
    elseif direction == 3 then
      return self:GetNearestItemPosInDirection(x, -1, index, direction, false)
    end
  end
  if targetItemGID then
    return targetItemGID
  end
  return 0
end

-- Original source @ItemSlot.lua, lines 1873-1909.
-- First live path: PRIMARY._G[string:ItemSlot][string:GetNavNextTarget]
ItemSlot.ItemSlot_GetNavNextTarget = function(self, currentItem, bInvert)
  bInvert = setdefault(bInvert, false)
  local currentItemLocation = self:GetItemLocation(currentItem)
  assert(currentItemLocation)
  local factorX, factorY = 1, 10
  local absX, absY = currentItemLocation:GetAbsolutePos()
  local minValue = math.maxinteger
  local targetItemGID
  local tolerance = 0.001
  for itemGID, loc in pairs(self._itemsPosition) do
    local x, y = loc:GetAbsolutePos()
    local bValid = itemGID ~= currentItem.gid
    if bInvert then
      bValid = bValid and (absY > y or tolerance > math.abs(y - absY) and absX > x)
    else
      bValid = bValid and (absY < y or tolerance > math.abs(y - absY) and absX < x)
    end
    if bValid then
      local value = 0
      if bInvert then
        value = (absX - x) * factorX + math.max(absY - y, 0) * factorY
      else
        value = (x - absX) * factorX + math.max(y - absY, 0) * factorY
      end
      if minValue > value then
        minValue = value
        targetItemGID = itemGID
      end
    end
  end
  return targetItemGID
end

return ItemSlot
