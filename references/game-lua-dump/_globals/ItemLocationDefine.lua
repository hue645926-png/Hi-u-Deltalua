-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ItemLocationDefine.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemLocationDefine = {}

-- Original source @ItemLocationDefine.lua, lines 26-28.
-- First live path: PRIMARY._G[string:ItemLocation][string:Ctor]
ItemLocationDefine.ItemLocation_Ctor = function(self)
  self:Reset()
end

-- Original source @ItemLocationDefine.lua, lines 30-41.
-- First live path: PRIMARY._G[string:ItemLocation][string:Reset]
ItemLocationDefine.ItemLocation_Reset = function(self)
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

-- Original source @ItemLocationDefine.lua, lines 44-56.
-- First live path: PRIMARY._G[string:ItemLocation][string:Equal]
ItemLocationDefine.ItemLocation_Equal = function(self, otherLoc)
  if self.ItemSlot ~= otherLoc.ItemSlot then
    return false
  end
  if self.ItemSlot:IsEquipableSlot() then
    return true
  else
    return self.X == otherLoc.X and self.Y == otherLoc.Y and self.Length == otherLoc.Length and self.Height == otherLoc.Height and self.SubIndex == otherLoc.SubIndex and self.bRotated == otherLoc.bRotated
  end
end

-- Original source @ItemLocationDefine.lua, lines 59-69.
-- First live path: PRIMARY._G[string:ItemLocation][string:Init]
ItemLocationDefine.ItemLocation_Init = function(self, itemSlot, x, y, length, height, subIndex, bRotated)
  self.ItemSlot = itemSlot
  self.X = x or 0
  self.Y = y or 0
  self.Length = length or 0
  self.Height = height or 0
  self.SubIndex = subIndex or 0
  self.bRotated = bRotated or false
  self:CalEdge()
end

-- Original source @ItemLocationDefine.lua, lines 72-82.
-- First live path: PRIMARY._G[string:ItemLocation][string:InitFromOtherLocation]
ItemLocationDefine.ItemLocation_InitFromOtherLocation = function(self, otherLoc)
  self.ItemSlot = otherLoc.ItemSlot
  self.X = otherLoc.X
  self.Y = otherLoc.Y
  self.Length = otherLoc.Length
  self.Height = otherLoc.Height
  self.SubIndex = otherLoc.SubIndex
  self.bRotated = otherLoc.bRotated
  self:CalEdge()
end

-- Original source @ItemLocationDefine.lua, lines 86-118.
-- First live path: PRIMARY._G[string:ItemLocation][string:InitFromPb]
ItemLocationDefine.ItemLocation_InitFromPb = function(self, itemSlot, pbLocation)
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

-- Original source @ItemLocationDefine.lua, lines 122-149.
-- First live path: PRIMARY._G[string:ItemLocation][string:InitFromCppItemLocation]
ItemLocationDefine.ItemLocation_InitFromCppItemLocation = function(self, itemSlot, cppItemLocation)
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

-- Original source @ItemLocationDefine.lua, lines 153-165.
-- First live path: PRIMARY._G[string:ItemLocation][string:InitAnywhereLoc]
ItemLocationDefine.ItemLocation_InitAnywhereLoc = function(self, itemSlot, item)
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

-- Original source @ItemLocationDefine.lua, lines 168-178.
-- First live path: PRIMARY._G[string:ItemLocation][string:InitEquipLoc]
ItemLocationDefine.ItemLocation_InitEquipLoc = function(self, itemSlot)
  self.ItemSlot = itemSlot
  self.X = 0
  self.Y = 0
  self.Length = 1
  self.Height = 1
  self.SubIndex = 1
  self.bRotated = false
  self:CalEdge()
end

-- Original source @ItemLocationDefine.lua, lines 180-190.
-- First live path: PRIMARY._G[string:ItemLocation][string:InitContainerLoc]
ItemLocationDefine.ItemLocation_InitContainerLoc = function(self, itemSlot)
  self.ItemSlot = itemSlot
  self.X = 0
  self.Y = 0
  self.Length = 1
  self.Height = 1
  self.SubIndex = 0
  self.bRotated = false
  self:CalEdge()
end

-- Original source @ItemLocationDefine.lua, lines 192-199.
-- First live path: PRIMARY._G[string:ItemLocation][string:SetRotation]
ItemLocationDefine.ItemLocation_SetRotation = function(self, bRotated)
  if bRotated ~= nil then
    self.bRotated = bRotated
    self:CalEdge()
  end
end

-- Original source @ItemLocationDefine.lua, lines 201-206.
-- First live path: PRIMARY._G[string:ItemLocation][string:SetPosition]
ItemLocationDefine.ItemLocation_SetPosition = function(self, X, Y)
  self.X = X
  self.Y = Y
  self:CalEdge()
end

-- Original source @ItemLocationDefine.lua, lines 208-212.
-- First live path: PRIMARY._G[string:ItemLocation][string:SetIndex]
ItemLocationDefine.ItemLocation_SetIndex = function(self, index)
  self.SubIndex = index
  self:CalEdge()
end

-- Original source @ItemLocationDefine.lua, lines 215-241.
-- First live path: PRIMARY._G[string:ItemLocation][string:ToPbLocation]
ItemLocationDefine.ItemLocation_ToPbLocation = function(self)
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

-- Original source @ItemLocationDefine.lua, lines 243-245.
-- First live path: PRIMARY._G[string:ItemLocation][string:GetActualSize]
ItemLocationDefine.ItemLocation_GetActualSize = function(self)
  return self.Length, self.Height
end

-- Original source @ItemLocationDefine.lua, lines 247-265.
-- First live path: PRIMARY._G[string:ItemLocation][string:FixLocationForComplexSlot]
ItemLocationDefine.ItemLocation_FixLocationForComplexSlot = function(self)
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

-- Original source @ItemLocationDefine.lua, lines 267-276.
-- First live path: PRIMARY._G[string:ItemLocation][string:CalEdge]
ItemLocationDefine.ItemLocation_CalEdge = function(self)
  self:FixLocationForComplexSlot()
  local actualLength, actualHeight = self:GetActualSize()
  self.Left = self.X or 0
  self.Top = self.Y or 0
  self.Right = (self.X or 0) + actualLength - 1
  self.Bottom = (self.Y or 0) + actualHeight - 1
end

-- Original source @ItemLocationDefine.lua, lines 278-283.
-- First live path: PRIMARY._G[string:ItemLocation][string:ContainPoint]
ItemLocationDefine.ItemLocation_ContainPoint = function(self, x, y)
  if x < self.Left or x > self.Right or y < self.Top or y > self.Bottom then
    return false
  end
  return true
end

-- Original source @ItemLocationDefine.lua, lines 286-291.
-- First live path: PRIMARY._G[string:ItemLocation][string:CheckSwapValid]
ItemLocationDefine.ItemLocation_CheckSwapValid = function(self, otherLocation)
  return self.Left <= otherLocation.Left and self.Right >= otherLocation.Right and self.Top <= otherLocation.Top and self.Bottom >= otherLocation.Bottom or self.Left >= otherLocation.Left and self.Right <= otherLocation.Right and self.Top >= otherLocation.Top and self.Bottom <= otherLocation.Bottom
end

-- Original source @ItemLocationDefine.lua, lines 295-325.
-- First live path: PRIMARY._G[string:ItemLocation][string:CheckLocationUsed]
ItemLocationDefine.ItemLocation_CheckLocationUsed = function(self, ignoreItemGids)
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

-- Original source @ItemLocationDefine.lua, lines 327-344.
-- First live path: PRIMARY._G[string:ItemLocation][string:CheckLocationValidInSlot]
ItemLocationDefine.ItemLocation_CheckLocationValidInSlot = function(self)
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

-- Original source @ItemLocationDefine.lua, lines 347-361.
-- First live path: PRIMARY._G[string:ItemLocation][string:GetPointIter]
ItemLocationDefine.ItemLocation_GetPointIter = function(self)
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

-- Original source @ItemLocationDefine.lua, lines 363-365.
-- First live path: PRIMARY._G[string:ItemLocation][string:IsAnywhere]
ItemLocationDefine.ItemLocation_IsAnywhere = function(self)
  return self.SubIndex == 0 or 0 > self.X and 0 > self.Y
end

-- Original source @ItemLocationDefine.lua, lines 367-382.
-- First live path: PRIMARY._G[string:ItemLocation][string:GetAbsolutePos]
ItemLocationDefine.ItemLocation_GetAbsolutePos = function(self)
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

-- Original source @ItemLocationDefine.lua, lines 384-389.
-- First live path: PRIMARY._G[string:ItemLocation][string:GetAbsoluteEdge]
ItemLocationDefine.ItemLocation_GetAbsoluteEdge = function(self)
  local absX, absY = self:GetAbsolutePos()
  local left, top, right, bottom = absX, absY, absX + self.Length * ItemConfig.DefaultItemViewSize, absY + self.Height * ItemConfig.DefaultItemViewSize
  return left, top, right, bottom
end

-- Original source @ItemLocationDefine.lua, lines 391-399.
-- First live path: PRIMARY._G[string:ItemLocation][string:CheckSameLocation]
ItemLocationDefine.ItemLocation_CheckSameLocation = function(self, x, y, index, bRotated)
  if index == 0 then
    local space = self.ItemSlot:GetSpaceByIndex(self.SubIndex)
    local absX, absY = space:Local2Absolute(self.X, self.Y)
    return absX == x and absY == y
  else
    return self.X == x and self.Y == y and self.SubIndex == index and self.bRotated == bRotated
  end
end

return ItemLocationDefine
