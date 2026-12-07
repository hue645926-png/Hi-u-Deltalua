-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>
-- Debug sources: @EquipmentContainerPreview.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EquipmentContainer_truncated = {}

-- Original source @EquipmentContainerPreview.lua, lines 16-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:Ctor]
EquipmentContainer_truncated.Ctor = function(self)
  self._wtSizeBoxBag = self:Wnd("SizeBox_Bag", UIWidgetBase)
  self._wtSizeBoxChest = self:Wnd("SizeBox_Chest", UIWidgetBase)
  self._wtSizeBoxSafeBox = self:Wnd("SizeBox_SafeBox", UIWidgetBase)
  self._wtGridBag = self:Wnd("Grid_Bag", UIWidgetBase)
  self._wtGridChest = self:Wnd("Grid_Chest", UIWidgetBase)
  self._wtGridSafeBox = self:Wnd("Grid_SafeBox", UIWidgetBase)
  self._spaceSlotTypes = {
    ESlotType.BagContainer,
    ESlotType.ChestHangingContainer,
    ESlotType.SafeBoxContainer
  }
  self._mapType2CellInfo = {}
  self.UNIT_LENGTH = 26
  self._usingCellPool = {
    [ESlotType.BagContainer] = {},
    [ESlotType.ChestHangingContainer] = {},
    [ESlotType.SafeBoxContainer] = {}
  }
  self._freeCellPool = {}
end

-- Original source @EquipmentContainerPreview.lua, lines 37-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:RefreshComponent]
EquipmentContainer_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  local slot = self._item.InSlot
  if slot and slot:IsEquipContainerSlot() and slot.SlotType ~= ESlotType.KeyChain then
    local containerSlotType = slot:GetContainerSlotType()
    self:InitSingleContainerPreview(containerSlotType, slot:GetSlotGroup())
  else
    self:Collapsed()
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_InitMap2CellInfoList].<upvalue:getBagKey>
EquipmentContainer_truncated.InitMap2CellInfoList = function(i, j)
  return i * 100 + j
end

-- Original source @EquipmentContainerPreview.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_InitMap2CellInfoList].<upvalue:getChestKey>
EquipmentContainer_truncated.InitMap2CellInfoList__L55_57 = function(i, j)
  return i * 101 + j
end

-- Original source @EquipmentContainerPreview.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_InitMap2CellInfoList].<upvalue:getSafeBoxKey>
EquipmentContainer_truncated.InitMap2CellInfoList__L59_61 = function(i, j)
  return i * 102 + j
end

-- Original source @EquipmentContainerPreview.lua, lines 66-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:InitMiniContainersPreview]
EquipmentContainer_truncated.InitMiniContainersPreview = function(self, slotGroupId)
  slotGroupId = setdefault(slotGroupId, ESlotGroup.Player)
  self:_InitMap2CellInfoList(slotGroupId)
  self:_InitSpaceMiniStructure(slotGroupId)
end

-- Original source @EquipmentContainerPreview.lua, lines 74-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_InitSpaceMiniStructure]
EquipmentContainer_truncated.InitSpaceMiniStructure = function(self, slotGroupId)
  self:_ResetSpaceStructure()
  local totalHeight = 0
  for _, slotType in pairs(self._spaceSlotTypes) do
    local slot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
    local spaceBatch = slot:GetAllSpaces()
    local length = slot.Length
    local width = slot.Width
    if slotType ~= ESlotType.SafeBoxContainer then
      length = math.min(slot.Length, MAX_LENGTH)
      local oriHeight = totalHeight
      totalHeight = totalHeight + slot.Width
      width = math.min(totalHeight, MAX_WIDTH) - oriHeight
      totalHeight = oriHeight + width
    end
    print(slot.Length, slot.Width)
    print("[EquipmentContainerPreview] length", length, "width", width, length * self.UNIT_LENGTH, width * self.UNIT_LENGTH)
    local fGetKeyFunc = self._mapType2CellInfo[slotType].fGetKeyFunc
    local cellDict = self._mapType2CellInfo[slotType].slotCellDict
    local wtGridPanel = self._mapType2CellInfo[slotType].wtGridPanel
    self._mapType2CellInfo[slotType].wtSizeBox:SetWidthOverride(length * self.UNIT_LENGTH)
    self._mapType2CellInfo[slotType].wtSizeBox:SetHeightOverride(width * self.UNIT_LENGTH)
    self._mapType2CellInfo[slotType].wtSizeBox:SelfHitTestInvisible()
    if 0 < length and 0 < width then
      for i = 1, length do
        wtGridPanel:SetColumnFill(i - 1, 1)
        for j = 1, width do
          wtGridPanel:SetRowFill(j - 1, 1)
          if cellDict[fGetKeyFunc(i - 1, j - 1)] == nil then
            local spaceCell = self:CreateSpaceCell(i - 1, j - 1, 1, 1, wtGridPanel, slotType)
            cellDict[fGetKeyFunc(i - 1, j - 1)] = spaceCell
            if slot:IsPosOccupied(i - 1, j - 1, 1, 1) then
              spaceCell:BP_SetOccupied(true)
            else
              spaceCell:BP_SetOccupied(false)
            end
          end
        end
      end
    else
      wtGridPanel.ColumnFill:Clear()
      wtGridPanel.RowFill:Clear()
    end
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 126-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:InitFullContainersPreview]
EquipmentContainer_truncated.InitFullContainersPreview = function(self, slotGroupId)
  slotGroupId = setdefault(slotGroupId, ESlotGroup.Player)
  self:_InitMap2CellInfoList(slotGroupId)
  self:_InitSpaceFullStructure(slotGroupId)
end

-- Original source @EquipmentContainerPreview.lua, lines 132-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_InitSpaceFullStructure]
EquipmentContainer_truncated.InitSpaceFullStructure = function(self, slotGroupId)
  self:_ResetSpaceStructure()
  for _, slotType in pairs(self._spaceSlotTypes) do
    self:_InitializeSlotSpace(slotType, slotGroupId)
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:InitSingleContainerPreview]
EquipmentContainer_truncated.InitSingleContainerPreview = function(self, slotType, slotGroupId, unitLength)
  self.UNIT_LENGTH = unitLength or self.UNIT_LENGTH
  slotGroupId = setdefault(slotGroupId, ESlotGroup.Player)
  self:_InitMap2CellInfoList(slotGroupId)
  self:_OnlyShowTargetSpaceStructure(slotType, slotGroupId)
end

-- Original source @EquipmentContainerPreview.lua, lines 149-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_OnlyShowTargetSpaceStructure]
EquipmentContainer_truncated.OnlyShowTargetSpaceStructure = function(self, slotType, slotGroupId)
  self:_ResetSpaceStructure()
  self:_InitializeSlotSpace(slotType, slotGroupId)
end

-- Original source @EquipmentContainerPreview.lua, lines 154-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:PreviewSlotHighlightByNum]
EquipmentContainer_truncated.PreviewSlotHighlightByNum = function(self, slotType, slotGroupId, itemId, changeNum, fCheckFilterFunc)
  local slot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
  local length = slot.Length
  local width = slot.Width
  local fGetKeyFunc = self._mapType2CellInfo[slotType].fGetKeyFunc
  local cellDict = self._mapType2CellInfo[slotType].slotCellDict
  local wtGridPanel = self._mapType2CellInfo[slotType].wtGridPanel
  if 0 < length and 0 < width then
    for i = 1, length do
      for j = 1, width do
        local spaceCell = cellDict[fGetKeyFunc(i - 1, j - 1)]
        if slot:IsPosOccupied(i - 1, j - 1, 1, 1) then
          spaceCell:BP_SetOccupied(true)
        else
          spaceCell:BP_SetOccupied(false)
        end
        spaceCell:StopAllAnimations()
      end
    end
  end
  local locations = slot:TryChangeLocationsByItemNum(itemId, changeNum, fCheckFilterFunc)
  print(changeNum, "[change num]")
  editordump(locations)
  if 0 < length and 0 < width then
    for j = 1, width do
      for i = 1, length do
        local spaceCell = cellDict[fGetKeyFunc(i - 1, j - 1)]
        if self:_IsPosNeedChange(i - 1, j - 1, 1, 1, locations) then
          if 0 < changeNum then
            spaceCell:BP_SetTryCarry(true)
          else
            spaceCell:BP_SetTryCarry(false)
          end
          spaceCell:PlayAnimation(spaceCell.changeLoopAni, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
        end
      end
    end
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 197-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_IsPosNeedChange]
EquipmentContainer_truncated.IsPosNeedChange = function(self, x, y, length, width, locations)
  for i, loc in ipairs(locations) do
    local x0, y0, x1, y1 = loc.start_x, loc.start_y, loc.x, loc.y
    if x >= x0 and y >= y0 and length <= x1 and width <= y1 and x < x0 + x1 and y < y0 + y1 then
      return true
    end
  end
  return false
end

-- Original source @EquipmentContainerPreview.lua, lines 210-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_InitMap2CellInfoList]
EquipmentContainer_truncated.InitMap2CellInfoList__L210_236 = function(self, slotGroupId)
  for _, slotType in pairs(self._spaceSlotTypes) do
    local slot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
    if slotType == ESlotType.BagContainer then
      self._mapType2CellInfo[slotType] = {
        wtGridPanel = self._wtGridBag,
        wtSizeBox = self._wtSizeBoxBag,
        fGetKeyFunc = getBagKey,
        slotCellDict = {}
      }
    elseif slotType == ESlotType.ChestHangingContainer then
      self._mapType2CellInfo[slotType] = {
        wtGridPanel = self._wtGridChest,
        wtSizeBox = self._wtSizeBoxChest,
        fGetKeyFunc = getChestKey,
        slotCellDict = {}
      }
    else
      self._mapType2CellInfo[slotType] = {
        wtGridPanel = self._wtGridSafeBox,
        wtSizeBox = self._wtSizeBoxSafeBox,
        fGetKeyFunc = getSafeBoxKey,
        slotCellDict = {}
      }
    end
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 238-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:CreateSpaceCell]
EquipmentContainer_truncated.CreateSpaceCell = function(self, x0, y0, length, width, parent, slotType)
  local comSpaceItem = self:_GetNewCell(slotType)
  local cellGridSlot = parent:AddChildToGrid(comSpaceItem, y0, x0)
  if width then
    cellGridSlot:SetRowSpan(width)
  end
  if length then
    cellGridSlot:SetColumnSpan(length)
  end
  cellGridSlot:SetPadding(FMargin(1, 1, 1, 1))
  return comSpaceItem
end

-- Original source @EquipmentContainerPreview.lua, lines 251-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_ResetSpaceStructure]
EquipmentContainer_truncated.ResetSpaceStructure = function(self)
  for _, slotType in pairs(self._spaceSlotTypes) do
    local wtGridPanel = self._mapType2CellInfo[slotType].wtGridPanel
    self:_ClearCells(slotType)
    wtGridPanel:ClearChildren()
    wtGridPanel:ForceLayoutPrepass()
    for i = 1, wtGridPanel.ColumnFill:Num() do
      wtGridPanel:SetColumnFill(i - 1, 0)
    end
    for j = 1, wtGridPanel.RowFill:Num() do
      wtGridPanel:SetRowFill(j - 1, 0)
    end
    wtGridPanel.ColumnFill:Clear()
    wtGridPanel.RowFill:Clear()
    self._mapType2CellInfo[slotType].slotCellDict = {}
    self._mapType2CellInfo[slotType].wtSizeBox:SetWidthOverride(0)
    self._mapType2CellInfo[slotType].wtSizeBox:SetHeightOverride(0)
    self._mapType2CellInfo[slotType].wtSizeBox:Collapsed()
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 275-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_InitializeSlotSpace]
EquipmentContainer_truncated.InitializeSlotSpace = function(self, slotType, slotGroupId)
  local slot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
  local length = slot.Length
  local width = slot.Width
  print("length", length, "width", width, length * self.UNIT_LENGTH, width * self.UNIT_LENGTH)
  local fGetKeyFunc = self._mapType2CellInfo[slotType].fGetKeyFunc
  local cellDict = self._mapType2CellInfo[slotType].slotCellDict
  local wtGridPanel = self._mapType2CellInfo[slotType].wtGridPanel
  self._mapType2CellInfo[slotType].wtSizeBox:SetWidthOverride(length * self.UNIT_LENGTH)
  self._mapType2CellInfo[slotType].wtSizeBox:SetHeightOverride(width * self.UNIT_LENGTH)
  self._mapType2CellInfo[slotType].wtSizeBox:SelfHitTestInvisible()
  if 0 < length and 0 < width then
    for i = 1, length do
      wtGridPanel:SetColumnFill(i - 1, 1)
      for j = 1, width do
        wtGridPanel:SetRowFill(j - 1, 1)
        if cellDict[fGetKeyFunc(i - 1, j - 1)] == nil then
          local spaceCell = self:CreateSpaceCell(i - 1, j - 1, 1, 1, wtGridPanel, slotType)
          cellDict[fGetKeyFunc(i - 1, j - 1)] = spaceCell
          if slot:IsPosOccupied(i - 1, j - 1, 1, 1) then
            spaceCell:BP_SetOccupied(true)
          else
            spaceCell:BP_SetOccupied(false)
          end
        end
      end
    end
  else
    wtGridPanel.ColumnFill:Clear()
    wtGridPanel.RowFill:Clear()
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 310-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:OnAnimFinished]
EquipmentContainer_truncated.OnAnimFinished = function(self, anim)
end

-- Original source @EquipmentContainerPreview.lua, lines 313-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_GetNewCell]
EquipmentContainer_truncated.GetNewCell = function(self, slotType)
  if not table.isempty(self._freeCellPool) then
    local lastIdx = table.maxn(self._freeCellPool)
    local freeCell = self._freeCellPool[lastIdx]
    self._freeCellPool[lastIdx] = nil
    table.insert(self._usingCellPool[slotType], freeCell)
    return freeCell
  else
    local newCell = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.EquipmentSpaceItemWT)
    table.insert(self._usingCellPool[slotType], newCell)
    return newCell
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 327-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:_ClearCells]
EquipmentContainer_truncated.ClearCells = function(self, slotType)
  if slotType then
    table.merge(self._freeCellPool, self._usingCellPool[slotType])
    self._usingCellPool[slotType] = {}
  else
    for slotType, _ in pairs(self._usingCellPool) do
      table.merge(self._freeCellPool, self._usingCellPool[slotType])
      self._usingCellPool[slotType] = {}
    end
  end
end

-- Original source @EquipmentContainerPreview.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.EquipmentContainer<truncated>][string:SetUnitSize]
EquipmentContainer_truncated.SetUnitSize = function(self, unitLength)
  self.UNIT_LENGTH = unitLength or self.UNIT_LENGTH
end

return EquipmentContainer_truncated
