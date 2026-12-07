-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @EplliseView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EplliseView = {}

-- Original source @EplliseView.lua, lines 12-15.
-- First live path: PRIMARY._G[string:EplliseView][string:Ctor]
EplliseView.EplliseView_Ctor = function(self)
  self._actives = {}
  self._deactives = {}
end

-- Original source @EplliseView.lua, lines 17-20.
-- First live path: PRIMARY._G[string:EplliseView][string:Destroy]
EplliseView.EplliseView_Destroy = function(self)
  self._actives = nil
  self._deactives = nil
end

-- Original source @EplliseView.lua, lines 22-32.
-- First live path: PRIMARY._G[string:EplliseView][string:Reset]
EplliseView.EplliseView_Reset = function(self)
  local count = #self._actives
  for i = count, 1, -1 do
    local instance = self._actives[i]
    if instance.Reset then
      instance:Reset()
    end
    self._actives[i] = nil
    table.insert(self._deactives, instance)
  end
end

-- Original source @EplliseView.lua, lines 34-51.
-- First live path: PRIMARY._G[string:EplliseView][string:_InternalAddChild]
EplliseView.EplliseView_InternalAddChild = function(self)
  local child
  local count = #self._deactives
  if 0 < count then
    child = self._deactives[count]
    self._deactives[count] = nil
    table.insert(self._actives, child)
    return child
  end
  child = EplliseString:NewIns()
  if child == nil then
    return child
  end
  table.insert(self._actives, child)
  return child
end

-- Original source @EplliseView.lua, lines 54-78.
-- First live path: PRIMARY._G[string:EplliseView][string:CheckEplliseIntersect]
EplliseView.EplliseView_CheckEplliseIntersect = function(self, stringA, stringB, targetDistance, period)
  local aLeftMost = stringA:LeftMost()
  local aAverage = stringA:GetAverage()
  local aRightMost = stringA:RightMost()
  local bLeftMost = stringB:LeftMost()
  local bAverage = stringB:GetAverage()
  local bRightMost = stringB:RightMost()
  local diff = bAverage - aAverage
  if math.abs(diff) >= period * 0.5 then
    if 0 < diff then
      aLeftMost = aLeftMost + period
      aRightMost = aRightMost + period
    else
      bLeftMost = bLeftMost + period
      bRightMost = bRightMost + period
    end
  end
  if aLeftMost >= bLeftMost then
    return aLeftMost < bRightMost + targetDistance
  end
  return bLeftMost < aRightMost + targetDistance
end

-- Original source @EplliseView.lua, lines 82-132.
-- First live path: PRIMARY._G[string:EplliseView][string:SpaceOut]
EplliseView.EplliseView_SpaceOut = function(self, items, targetDistance, period)
  local ttemStrings = {}
  for index, value in ipairs(items) do
    local itemString = self:_InternalAddChild()
    if itemString == nil then
      logerror("EplliseView:SpaceOut --- new EplliseString error !!!")
      return
    end
    itemString:SetData(value, targetDistance)
    table.insert(ttemStrings, itemString)
  end
  local isMerge = false
  while 1 < #ttemStrings do
    for index, itemString in ipairs(ttemStrings) do
      itemString:SpaceOut()
    end
    local prevString = ttemStrings[1]
    local i = 2
    while i <= #ttemStrings + 1 and not (#ttemStrings <= 1) do
      local index = i
      if i > #ttemStrings then
        index = 1
      end
      local string = ttemStrings[index]
      if self:CheckEplliseIntersect(prevString, string, targetDistance, period) then
        isMerge = true
        prevString:Merge(string, period)
        table.remove(ttemStrings, index)
        i = i - 1
      else
        prevString = string
      end
      i = i + 1
    end
    if not isMerge then
      break
    end
    isMerge = false
  end
  for index, value in ipairs(ttemStrings) do
    value:ApplySpacing(period)
  end
end

return EplliseView
