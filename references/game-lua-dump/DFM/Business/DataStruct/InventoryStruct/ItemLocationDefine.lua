-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.InventoryStruct.ItemLocationDefine
-- Debug source: @ItemLocationDefine.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/InventoryStruct/ItemLocationDefine.lua
-- Native chunk: module_bytecode/000067_ItemLocationDefine.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ItemLocation = class("ItemLocation", Object)
OverrideClassByDynamicUD(ItemLocation, {
  "Bottom",
  FieldType.Integer
}, {
  "Height",
  FieldType.Integer
}, {
  "ItemSlot",
  FieldType.Table
}, {
  "Left",
  FieldType.Integer
}, {
  "Length",
  FieldType.Integer
}, {
  "Right",
  FieldType.Integer
}, {
  "SubIndex",
  FieldType.Integer
}, {
  "Top",
  FieldType.Integer
}, {
  "X",
  FieldType.Integer
}, {
  "Y",
  FieldType.Integer
}, {
  "bNewlyGet",
  FieldType.Boolean
}, {
  "bRotated",
  FieldType.Boolean
})
local ULuaExtension = import("LuaExtension")
local ItemSlotSpace = require("DFM.Business.DataStruct.InventoryStruct.ItemSlotSpace")
local ObjectPool = require("DFM.YxFramework.Managers.Coroutine.ObjectPool")
ObjectPool.SetClassPoolable(ItemLocation, true)

function ItemLocation:Ctor()
  self:Reset()
end

function ItemLocation:Reset()
  self.ItemSlot = nil
  self.X = 0
  self.Y = 0
  self.Length = 1
  self.Height = 1
  self.SubIndex = 1
  self.bRotated = false
  self.bNewlyGet = false
  self:CalEdge()
end

function ItemLocation:Equal(otherLoc)
  if self.ItemSlot ~= otherLoc.ItemSlot then
    return false
  end
  if self.ItemSlot:IsEquipableSlot() then
    return true
  else
    return self.X == otherLoc.X and self.Y == otherLoc.Y and self.Length == otherLoc.Length and self.Height == otherLoc.Height and self.SubIndex == otherLoc.SubIndex and self.bRotated == otherLoc.bRotated
  end
end

function ItemLocation:Init(itemSlot, x, y, length, height, subIndex, bRotated)
  self.ItemSlot = itemSlot
  self.X = x or 0
  self.Y = y or 0
  self.Length = length or 0
  self.Height = height or 0
  self.SubIndex = subIndex or 0
  self.bRotated = bRotated or false
  self:CalEdge()
end

function ItemLocation:InitFromOtherLocation(otherLoc)
  self.ItemSlot = otherLoc.ItemSlot
  self.X = otherLoc.X
  self.Y = otherLoc.Y
  self.Length = otherLoc.Length
  self.Height = otherLoc.Height
  self.SubIndex = otherLoc.SubIndex
  self.bRotated = otherLoc.bRotated
  self:CalEdge()
end

function ItemLocation:InitFromPb(itemSlot, pbLocation)
  self.ItemSlot = itemSlot
  local subIndex = pbLocation.space_id
  if subIndex == 0 then
    subIndex = 1
  end
  self.X = pbLocation.start_x
  self.Y = pbLocation.start_y
  self.bRotated = pbLocation.rotate
  self.bNewlyGet = pbLocation.is_newly_get
  if self.ItemSlot:IsEquipableSlot() then
    self.Height = 1
    self.Length = 1
  else
    self.Length = pbLocation.x
    self.Height = pbLocation.y
  end
  if self.Length == self.Height then
    self.bRotated = false
  end
  self.SubIndex = subIndex
  self:CalEdge()
end

function ItemLocation:InitFromCppItemLocation(itemSlot, cppItemLocation)
  self.ItemSlot = itemSlot
  self.X = cppItemLocation.X
  self.Y = cppItemLocation.Y
  self.bRotated = cppItemLocation.bRotated
  if self.bRotated then
    self.Length = cppItemLocation.Height
    self.Height = cppItemLocation.Length
  else
    self.Length = cppItemLocation.Length
    self.Height = cppItemLocation.Height
  end
  self.SubIndex = cppItemLocation.GridIndex
  if itemSlot and itemSlot.SlotType == ESlotType.KeyChainContainer then
    local itemSlotSpace = itemSlot:GetSpaceByIndex(cppItemLocation.GridIndex)
    if itemSlotSpace and itemSlotSpace.rawLength ~= itemSlotSpace.length then
      local index = itemSlotSpace.rawLength * cppItemLocation.Y + cppItemLocation.X
      self.X = index % itemSlotSpace.length
      self.Y = math.floor(index / itemSlotSpace.length)
    end
  end
  self:CalEdge()
end

function ItemLocation:InitAnywhereLoc(itemSlot, item)
  self.ItemSlot = itemSlot
  self.X = -1
  self.Y = -1
  local length, height = item:GetSizeInSlot(itemSlot.SlotType)
  self.Length = length
  self.Height = height
  self.SubIndex = 0
  self.bRotated = false
  self:CalEdge()
end

function ItemLocation:InitEquipLoc(itemSlot)
  self.ItemSlot = itemSlot
  self.X = 0
  self.Y = 0
  self.Length = 1
  self.Height = 1
  self.SubIndex = 1
  self.bRotated = false
  self:CalEdge()
end

function ItemLocation:InitContainerLoc(itemSlot)
  self.ItemSlot = itemSlot
  self.X = 0
  self.Y = 0
  self.Length = 1
  self.Height = 1
  self.SubIndex = 0
  self.bRotated = false
  self:CalEdge()
end

function ItemLocation:SetRotation(bRotated)
  if bRotated ~= nil then
    self.bRotated = bRotated
    self:CalEdge()
  end
end

function ItemLocation:SetPosition(X, Y)
  self.X = X
  self.Y = Y
  self:CalEdge()
end

function ItemLocation:SetIndex(index)
  self.SubIndex = index
  self:CalEdge()
end

function ItemLocation:ToPbLocation()
  local pbLocation = {}
  pbLocation.pos = self.ItemSlot.SlotType
  local actualX, actualY = self.ItemSlot:GetActualPosInSlot(self.X, self.Y)
  pbLocation.start_x = actualX
  pbLocation.start_y = actualY
  if self:IsAnywhere() then
    pbLocation.space_id = 0
  else
    pbLocation.space_id = self.SubIndex
  end
  pbLocation.rotate = self.bRotated
  if self.ItemSlot:IsEquipableSlot() then
    pbLocation.x = 0
    pbLocation.y = 0
  else
    pbLocation.x = self.Length
    pbLocation.y = self.Height
  end
  return pbLocation
end

function ItemLocation:GetActualSize()
  return self.Length, self.Height
end

function ItemLocation:FixLocationForComplexSlot()
  if self.ItemSlot and self.SubIndex == 0 then
    if self.ItemSlot:GetSpacesNum() > 1 then
      local space = self.ItemSlot:GetSpaceByAbsPos(self.X, self.Y)
      if space then
        self.SubIndex = space.index
        self.X, self.Y = space:Absolute2Local(self.X, self.Y)
      end
    else
      self.SubIndex = 1
    end
  else
  end
end

function ItemLocation:CalEdge()
  self:FixLocationForComplexSlot()
  local actualLength, actualHeight = self:GetActualSize()
  self.Left = self.X or 0
  self.Top = self.Y or 0
  self.Right = (self.X or 0) + actualLength - 1
  self.Bottom = (self.Y or 0) + actualHeight - 1
end

function ItemLocation:ContainPoint(x, y)
  if x < self.Left or x > self.Right or y < self.Top or y > self.Bottom then
    return false
  end
  return true
end

function ItemLocation:CheckSwapValid(otherLocation)
  return self.Left <= otherLocation.Left and self.Right >= otherLocation.Right and self.Top <= otherLocation.Top and self.Bottom >= otherLocation.Bottom or self.Left >= otherLocation.Left and self.Right <= otherLocation.Right and self.Top >= otherLocation.Top and self.Bottom <= otherLocation.Bottom
end

function ItemLocation:CheckLocationUsed(ignoreItemGids)
  if self:IsAnywhere() then
    return false, {}
  end
  local cellData, overlapItems = nil, {}
  for i = self.Left, self.Right do
    for j = self.Top, self.Bottom do
      cellData = self.ItemSlot:GetSlotCellData(i, j, self.SubIndex)
      if cellData and cellData.item and (not ignoreItemGids or not ignoreItemGids[cellData.item.gid]) then
        table.insert(overlapItems, cellData.item)
      end
    end
  end
  overlapItems = table.unique(overlapItems, true)
  return 0 < #overlapItems, overlapItems
end

function ItemLocation:CheckLocationValidInSlot()
  if not self.ItemSlot then
    return false
  end
  if self.SubIndex == 0 or self.X == -1 and self.Y == -1 then
    return true
  end
  local spaceCell = self.ItemSlot:GetSpaceByIndex(self.SubIndex)
  if not spaceCell then
    return false
  end
  return spaceCell:GetSpaceState(self.Top, self.Left) == ItemSlotSpace.ESpaceState.Valid and spaceCell:GetSpaceState(self.Bottom, self.Right) == ItemSlotSpace.ESpaceState.Valid
end

function ItemLocation:GetPointIter()
  local i, j = self.X - 1, self.Y
  return function()
    i = i + 1
    if i > self.Right then
      i = self.Left
      j = j + 1
    end
    if j <= self.Bottom then
      return i, j
    end
  end
end

function ItemLocation:IsAnywhere()
  return self.SubIndex == 0 or 0 > self.X and 0 > self.Y
end

function ItemLocation:GetAbsolutePos()
  local absX = self.X * ItemConfig.DefaultItemViewSize
  local absY = self.Y * ItemConfig.DefaultItemViewSize
  if self.SubIndex > 0 then
    local space = self.ItemSlot:GetSpaceByIndex(self.SubIndex)
    if space then
      absX = absX + space.startX
      absY = absY + space.startY
    end
  else
    absX = absX + ItemConfig.DefaultSlotSpaceHalfPadding
    absY = absY + ItemConfig.DefaultSlotSpaceHalfPadding
  end
  return absX, absY
end

function ItemLocation:GetAbsoluteEdge()
  local absX, absY = self:GetAbsolutePos()
  local left, top, right, bottom = absX, absY, absX + self.Length * ItemConfig.DefaultItemViewSize, absY + self.Height * ItemConfig.DefaultItemViewSize
  return left, top, right, bottom
end

function ItemLocation:CheckSameLocation(x, y, index, bRotated)
  if index == 0 then
    local space = self.ItemSlot:GetSpaceByIndex(self.SubIndex)
    local absX, absY = space:Local2Absolute(self.X, self.Y)
    return absX == x and absY == y
  else
    return self.X == x and self.Y == y and self.SubIndex == index and self.bRotated == bRotated
  end
end

return ItemLocation
