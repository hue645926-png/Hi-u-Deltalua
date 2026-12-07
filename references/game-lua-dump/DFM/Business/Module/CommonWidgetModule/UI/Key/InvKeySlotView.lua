-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView
-- Debug sources: @InvKeySlotView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InvKeySlotView = {}

-- Original source @InvKeySlotView.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:GetCellByPos].<upvalue:getKey>
InvKeySlotView.GetCellByPos = function(i, j)
  return 10 * i + j
end

-- Original source @InvKeySlotView.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:Ctor]
InvKeySlotView.Ctor = function(self)
  self._keySpaceCellMapping = {}
  self._bPlayUnlockSuccessAnimNextTick = false
  self._bPlayUnlockFailAnimNextTick = false
  self:_PreInitKeySpaceCells()
end

-- Original source @InvKeySlotView.lua, lines 34-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:_GetSlotSize]
InvKeySlotView.GetSlotSize = function(self)
  local bInFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bInFrontEnd then
    return InvSlotView._GetSlotSize(self)
  else
    local curSpaces = self.itemSlot:GetSpaceBatch()
    local curSpace = curSpaces[self:GetSubSlotId()]
    if curSpace then
      local validNum = curSpace.validNum
      local length = curSpace.length
      local height = math.ceil(validNum / length)
      return length, height
    else
      return 0, 0
    end
  end
end

-- Original source @InvKeySlotView.lua, lines 55-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:RefreshDragHint]
InvKeySlotView.RefreshDragHint = function(self, dragDropInfo, bIsDragEnter)
  local item = dragDropInfo.item
  local keyFeature = item:GetFeature(EFeatureType.Key)
  if keyFeature then
    if ItemOperaTool.CheckKeyMatchIndex(item, self:GetSubSlotId()) then
      self:SetHighlightMode(InvSlotView.EHighlightMode.AvailableSlot)
    else
      self:SetHighlightMode(InvSlotView.EHighlightMode.None)
    end
  end
end

-- Original source @InvKeySlotView.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:GetCellByPos]
InvKeySlotView.GetCellByPos__L73_75 = function(self, row, col)
  return self._keySpaceCellMapping[getKey(row, col)]
end

-- Original source @InvKeySlotView.lua, lines 77-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:GetCellsByState]
InvKeySlotView.GetCellsByState = function(self, state)
  local ret = {}
  for j = 0, ItemConfig.MAX_KEY_CHAIN_HEIGHT - 1 do
    for i = 0, ItemConfig.MAX_KEY_CHAIN_LENGTH - 1 do
      local cell = self._keySpaceCellMapping[getKey(j, i)]
      if cell:GetSpaceState() == state then
        table.insert(ret, cell)
      end
    end
  end
  return ret
end

-- Original source @InvKeySlotView.lua, lines 92-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:PlayUnlockSuccessAnim]
InvKeySlotView.PlayUnlockSuccessAnim = function(self)
  if self._bBgGridDirty then
    self._bPlayUnlockSuccessAnimNextTick = true
  else
    self:_PlayUnlockSuccessAnimNow()
  end
end

-- Original source @InvKeySlotView.lua, lines 102-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:PlayUnlockFailAnim]
InvKeySlotView.PlayUnlockFailAnim = function(self)
  if self._bBgGridDirty then
    self._bPlayUnlockFailAnimNextTick = true
  else
    self:_PlayUnlockFailAnimNow()
  end
end

-- Original source @InvKeySlotView.lua, lines 113-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:_PlayUnlockSuccessAnimNow]
InvKeySlotView.PlayUnlockSuccessAnimNow = function(self)
  local oldSpaces = self.itemSlot:GetLastSpaceBatch()
  local oldSpace = oldSpaces[self:GetSubSlotId()]
  local curSpaces = self.itemSlot:GetSpaceBatch()
  local curSpace = curSpaces[self:GetSubSlotId()]
  if oldSpace and curSpace then
    for j = 0, ItemConfig.MAX_KEY_CHAIN_HEIGHT - 1 do
      for i = 0, ItemConfig.MAX_KEY_CHAIN_LENGTH - 1 do
        if oldSpace:GetSpaceState(j, i) == ItemSlotSpace.ESpaceState.Unlockable and curSpace:GetSpaceState(j, i) == ItemSlotSpace.ESpaceState.Valid then
          local targetAnimCell = self:GetCellByPos(j, i)
          if targetAnimCell then
            targetAnimCell:PlayUnlockAnim()
          end
        end
      end
    end
  end
end

-- Original source @InvKeySlotView.lua, lines 134-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:_PlayUnlockFailAnimNow]
InvKeySlotView.PlayUnlockFailAnimNow = function(self)
  local allUnlockableCells = self:GetCellsByState(ItemSlotSpace.ESpaceState.Unlockable)
  if 0 < #allUnlockableCells then
    local firstCell = allUnlockableCells[1]
    firstCell:PlayInvalidAnim()
  end
end

-- Original source @InvKeySlotView.lua, lines 142-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:_UpdateBgTexData]
InvKeySlotView.UpdateBgTexData = function(self)
  local oldSpaces = self.itemSlot:GetLastSpaceBatch()
  local oldSpace
  if self._bPlayUnlockSuccessAnimNextTick and oldSpaces then
    oldSpace = oldSpaces[self:GetSubSlotId()]
  end
  local showSpace = self.itemSlot:GetSpaceByIndex(self:GetSubSlotId())
  if showSpace then
    for j = 0, ItemConfig.MAX_KEY_CHAIN_HEIGHT - 1 do
      for i = 0, ItemConfig.MAX_KEY_CHAIN_LENGTH - 1 do
        local spaceCell = self._keySpaceCellMapping[getKey(j, i)]
        if spaceCell then
          local showState = showSpace:GetSpaceState(j, i)
          spaceCell:SetKeySpaceCellState(showState)
          spaceCell:SetRefMapId(self:GetSubSlotId())
          if self._bPlayUnlockSuccessAnimNextTick and oldSpace and showState == ItemSlotSpace.ESpaceState.Valid and oldSpace:GetSpaceState(j, i) == ItemSlotSpace.ESpaceState.Unlockable then
            spaceCell:PlayUnlockAnim()
          else
          end
        end
      end
    end
  end
  if self._bPlayUnlockSuccessAnimNextTick then
    self._bPlayUnlockSuccessAnimNextTick = false
  end
  if self._bPlayUnlockFailAnimNextTick then
    self._bPlayUnlockFailAnimNextTick = false
    self:_PlayUnlockFailAnimNow()
  end
end

-- Original source @InvKeySlotView.lua, lines 183-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Key.InvKeySlotView][string:_PreInitKeySpaceCells]
InvKeySlotView.PreInitKeySpaceCells = function(self)
  self._keySpaceCellMapping = {}
  for j = 0, ItemConfig.MAX_KEY_CHAIN_HEIGHT - 1 do
    for i = 0, ItemConfig.MAX_KEY_CHAIN_LENGTH - 1 do
      self._cellsContainer:AddChild(newSpaceCell, j, i)
      newSpaceCell:SetPadding(InvSlotView.ITEM_VIEW_DEFAULT_PADDING)
      self._keySpaceCellMapping[getKey(j, i)] = newSpaceCell
    end
  end
end

return InvKeySlotView
