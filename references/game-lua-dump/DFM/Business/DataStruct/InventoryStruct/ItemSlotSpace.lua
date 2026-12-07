-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.InventoryStruct.ItemSlotSpace
-- Debug source: @ItemSlotSpace.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/InventoryStruct/ItemSlotSpace.lua
-- Native chunk: module_bytecode/000070_ItemSlotSpace.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ObjectPool = require("DFM.YxFramework.Managers.Coroutine.ObjectPool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local UInventoryUtil = import("InventoryUtil")
local ItemSlotSpace = class("ItemSlotSpace", LuaObject)
ObjectPool.SetClassPoolable(ItemSlotSpace, true)

local function log(...)
  loginfo("[ItemSlotSpace]", ...)
end

local EGeometryType = {
  Default = 0,
  PbGridSize = 1,
  CppGridSize = 2,
  KeyChainSpace = 3
}
ItemSlotSpace.ESpaceState = {
  Valid = 0,
  Unlockable = 1,
  Invalid = 2,
  OutOfRange = 3
}

function ItemSlotSpace:Ctor()
  self.bIsMultiSpace = false
  self.geometrySource = nil
  self.index = ItemConfig.DEFAULT_SLOT_SPACE_INDEX
  self.rawLength = 0
  self.length = 0
  self.height = 0
  self.sizeX = 0
  self.sizeY = 0
  self.startX = ItemConfig.DefaultSlotSpaceHalfPadding
  self.startY = ItemConfig.DefaultSlotSpaceHalfPadding
  self.endX = 0
  self.endY = 0
  self.uiStartX = 0
  self.uiStartY = 0
  self.baseCnt = 0
  self.totalLocked = {}
  self.unlocked = {}
  self.validNum = 0
  self.unlockableNum = 0
  self.invalidNum = 0
  self.bFullyLocked = false
end

function ItemSlotSpace:Init(index, length, height)
  self.geometrySource = {
    EGeometryType.Default
  }
  self.index = index
  self.length = length
  self.height = height
  self.sizeX = self.length * ItemConfig.DefaultItemViewSize
  self.sizeY = self.height * ItemConfig.DefaultItemViewSize
  self.endX = self.startX + self.sizeX + ItemConfig.DefaultSlotSpaceHalfPadding
  self.endY = self.startY + self.sizeY + ItemConfig.DefaultSlotSpaceHalfPadding
end

function ItemSlotSpace:InitFromGridSize(pbGridSize)
  self.geometrySource = {
    EGeometryType.PbGridSize,
    pbGridSize
  }
  self.index = pbGridSize.id
  self.length = pbGridSize.length
  self.height = pbGridSize.width
  self.baseCnt = pbGridSize.base_cnt
  self.totalLocked = pbGridSize.total_locked
  self.unlocked = pbGridSize.unlocked
  self.bFullyLocked = not pbGridSize.is_map_unlocked
  self.sizeX = self.length * ItemConfig.DefaultItemViewSize
  self.sizeY = self.height * ItemConfig.DefaultItemViewSize
  self.endX = self.startX + self.sizeX + ItemConfig.DefaultSlotSpaceHalfPadding
  self.endY = self.startY + self.sizeY + ItemConfig.DefaultSlotSpaceHalfPadding
  if #self.totalLocked > 0 or #self.unlocked > 0 then
    self:_PostInitKeyChainSpace()
  end
end

function ItemSlotSpace:InitFromCppGridSize(cppGridSize, spaceRepData)
  if not isvalid(cppGridSize) or not isvalid(spaceRepData) then
    return
  end
  self.geometrySource = {
    EGeometryType.CppGridSize,
    cppGridSize,
    spaceRepData
  }
  self.index = cppGridSize.ID
  self.length = cppGridSize.Length
  self.height = cppGridSize.Height
  local LogicHalfUnitX = cppGridSize.LogicHalfUnitX
  local LogicHalfUnitY = cppGridSize.LogicHalfUnitY
  local LogicHalfOffsetX = cppGridSize.LogicHalfOffsetX
  local LogicHalfOffsetY = cppGridSize.LogicHalfOffsetY
  self.startX = (-spaceRepData.OriginHalfUnitX + LogicHalfUnitX - self.length) * (ItemConfig.DefaultItemViewSize / 2)
  self.startX = self.startX + (LogicHalfOffsetX + -spaceRepData.OriginHalfOffsetX + 1) * ItemConfig.DefaultSlotSpaceHalfPadding
  self.startY = (-spaceRepData.OriginHalfUnitY + LogicHalfUnitY - self.height) * (ItemConfig.DefaultItemViewSize / 2)
  self.startY = self.startY + (LogicHalfOffsetY + -spaceRepData.OriginHalfOffsetY + 1) * ItemConfig.DefaultSlotSpaceHalfPadding
  self.sizeX = self.length * ItemConfig.DefaultItemViewSize
  self.sizeY = self.height * ItemConfig.DefaultItemViewSize
  self.endX = self.startX + self.sizeX + ItemConfig.DefaultSlotSpaceHalfPadding
  self.endY = self.startY + self.sizeY + ItemConfig.DefaultSlotSpaceHalfPadding
end

function ItemSlotSpace:InitFromKeyChainSpaceInfo(spaceInfo)
  if not isvalid(spaceInfo) then
    return
  end
  self.geometrySource = {
    EGeometryType.KeyChainSpace,
    spaceInfo
  }
  self.index = spaceInfo.Index
  self.rawLength = spaceInfo.Length
  if IsHD() or ItemOperaTool.CheckRunWarehouseLogic() then
    self.length = spaceInfo.Length
  else
    self.length = math.min(spaceInfo.Length, UInventoryUtil.GetLootingKeyChainContainerMaxLength())
  end
  self.height = 0
  self.baseCnt = spaceInfo.BaseCount
  self.totalLocked = {}
  for _, v in pairs(spaceInfo.TotalLocked) do
    table.insert(self.totalLocked, v)
  end
  self.unlocked = {}
  for _, v in pairs(spaceInfo.Unlocked) do
    table.insert(self.unlocked, v)
  end
  if 0 < #self.totalLocked or 0 < #self.unlocked then
    self:_PostInitKeyChainSpace()
  end
  self.sizeX = self.length * ItemConfig.DefaultItemViewSize
  self.sizeY = self.height * ItemConfig.DefaultItemViewSize
  self.endX = self.startX + self.sizeX + ItemConfig.DefaultSlotSpaceHalfPadding
  self.endY = self.startY + self.sizeY + ItemConfig.DefaultSlotSpaceHalfPadding
end

function ItemSlotSpace:RecalculateGeometry()
  if self.geometrySource then
    local type = self.geometrySource[1]
    if type == EGeometryType.Default then
      self:Init(self.index, self.length, self.height)
    elseif type == EGeometryType.PbGridSize then
      self:InitFromGridSize(self.geometrySource[2])
    elseif type == EGeometryType.CppGridSize then
      self:InitFromCppGridSize(self.geometrySource[2], self.geometrySource[3])
    elseif type == EGeometryType.KeyChainSpace then
      self:InitFromKeyChainSpaceInfo(self.geometrySource[2])
    end
  end
end

function ItemSlotSpace:CheckAbsPosInside(x, y)
  return x >= self.startX and y >= self.startY and x < self.endX and y < self.endY
end

function ItemSlotSpace:Absolute2Local(x, y)
  return x - self.startX, y - self.startY
end

function ItemSlotSpace:Local2Absolute(x, y)
  return self.startX + x, self.startY + y
end

function ItemSlotSpace:_PostInitKeyChainSpace()
  self.bIsMultiSpace = true
  local total = self.baseCnt
  local validNum = self.baseCnt
  local unlockableNum = 0
  for i, num in ipairs(self.unlocked) do
    validNum = validNum + num
  end
  for i, num in ipairs(self.totalLocked) do
    total = total + num
    if unlockableNum == 0 and 0 < num then
      unlockableNum = num
      if self.unlocked[i] then
        unlockableNum = unlockableNum - self.unlocked[i]
      end
    end
  end
  self.height = math.ceil(total / self.length)
  self.validNum = validNum
  self.unlockableNum = unlockableNum
  self.invalidNum = total - self.validNum - self.unlockableNum
end

function ItemSlotSpace:GetNextUnlockLvlWithNum()
  local allLvlNums = #self.totalLocked
  for i = 1, allLvlNums do
    local remain = self.totalLocked[i] - (self.unlocked[i] or 0)
    if 0 < remain then
      return i, remain
    end
  end
  return 0, 0
end

function ItemSlotSpace:IsFullyLocked()
  return self.bFullyLocked
end

function ItemSlotSpace:GetSpaceState(row, col)
  if row < 0 or row >= self.height or col < 0 or col >= self.length then
    return ItemSlotSpace.ESpaceState.OutOfRange
  end
  if not self.bIsMultiSpace then
    if col < self.length and row < self.height then
      return ItemSlotSpace.ESpaceState.Valid
    else
      return ItemSlotSpace.ESpaceState.OutOfRange
    end
  else
    local pos = row * self.length + col + 1
    if pos <= self.validNum then
      return ItemSlotSpace.ESpaceState.Valid
    elseif pos <= self.validNum + self.unlockableNum then
      return ItemSlotSpace.ESpaceState.Unlockable
    elseif pos <= self.validNum + self.unlockableNum + self.invalidNum then
      return ItemSlotSpace.ESpaceState.Invalid
    else
      return ItemSlotSpace.ESpaceState.OutOfRange
    end
  end
  return ItemSlotSpace.ESpaceState.OutOfRange
end

return ItemSlotSpace
