-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @EplliseString.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EplliseString = {}

-- Original source @EplliseString.lua, lines 12-23.
-- First live path: PRIMARY._G[string:EplliseString][string:Ctor]
EplliseString.EplliseString_Ctor = function(self)
  self.items = {}
  self.targetDistance = nil
end

-- Original source @EplliseString.lua, lines 25-31.
-- First live path: PRIMARY._G[string:EplliseString][string:SetData]
EplliseString.EplliseString_SetData = function(self, items, targetDistance)
  self.items = {}
  self.targetDistance = targetDistance
  table.insert(self.items, items)
  self:CacAverage()
end

-- Original source @EplliseString.lua, lines 33-35.
-- First live path: PRIMARY._G[string:EplliseString][string:Reset]
EplliseString.EplliseString_Reset = function(self)
  self.items = {}
end

-- Original source @EplliseString.lua, lines 38-44.
-- First live path: PRIMARY._G[string:EplliseString][string:SpaceOut]
EplliseString.EplliseString_SpaceOut = function(self)
  if #self.items < 1 then
    return
  end
  self:CacAverage()
end

-- Original source @EplliseString.lua, lines 47-68.
-- First live path: PRIMARY._G[string:EplliseString][string:Merge]
EplliseString.EplliseString_Merge = function(self, other, period)
  local diff = other.average - self.average
  if math.abs(diff) >= period * 0.5 then
    if 0 < diff then
      for key, item in pairs(other.items) do
        item.length = item.length - period
      end
    else
      for key, item in pairs(other.items) do
        item.length = item.length + period
      end
    end
  end
  for key, value in ipairs(other.items) do
    table.insert(self.items, value)
  end
  self:CacAverage()
end

-- Original source @EplliseString.lua, lines 70-77.
-- First live path: PRIMARY._G[string:EplliseString][string:ApplySpacing]
EplliseString.EplliseString_ApplySpacing = function(self, period)
  self:RawLengthSort(period)
  local d = self:LeftMost()
  for index, value in ipairs(self.items) do
    value.length = d
    d = d + self.targetDistance
  end
end

-- Original source @EplliseString.lua, lines 79-100.
-- First live path: PRIMARY._G[string:EplliseString][string:RawLengthSort]
EplliseString.EplliseString_RawLengthSort = function(self, period)
  table.sort(self.items, function(itemA, itemB)
    local rawLengthA = itemA:GetRawLength()
    local rawLengthB = itemB:GetRawLength()
    local diff = rawLengthA - rawLengthB
    if math.abs(diff) >= period * 0.5 then
      if 0 < diff then
        rawLengthA = rawLengthA - period
      else
        rawLengthA = rawLengthA + period
      end
    end
    local diff = rawLengthA - rawLengthB
    if math.abs(diff) < SORT_LENGTH_BIAS then
      local socketIDA = itemA:GetSocketID()
      local socketIDB = itemB:GetSocketID()
      return socketIDA < socketIDB
    end
    return rawLengthB > rawLengthA
  end)
end

-- Original source @EplliseString.lua, lines 102-104.
-- First live path: PRIMARY._G[string:EplliseString][string:GetAverage]
EplliseString.EplliseString_GetAverage = function(self)
  return self.average
end

-- Original source @EplliseString.lua, lines 107-109.
-- First live path: PRIMARY._G[string:EplliseString][string:LeftMost]
EplliseString.EplliseString_LeftMost = function(self)
  return self.average - self.midOffset
end

-- Original source @EplliseString.lua, lines 112-114.
-- First live path: PRIMARY._G[string:EplliseString][string:RightMost]
EplliseString.EplliseString_RightMost = function(self)
  return self.average + self.midOffset
end

-- Original source @EplliseString.lua, lines 117-126.
-- First live path: PRIMARY._G[string:EplliseString][string:CacAverage]
EplliseString.EplliseString_CacAverage = function(self)
  local d = 0
  for index, value in ipairs(self.items) do
    d = d + value.length
  end
  d = d / #self.items
  self.average = d
  self.midOffset = (#self.items - 1) * self.targetDistance * 0.5
end

return EplliseString
