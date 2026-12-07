-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Sort
-- Debug source: @Sort.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Sort.lua
-- Native chunk: module_bytecode/000036_Sort.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Sort = {}

function Sort.LeftPartition(left, right)
  assert(left < right)
  return left, math.floor((left + right) / 2)
end

function Sort.RightPartition(left, right)
  assert(left < right)
  local _, lr = Sort.LeftPartition(left, right)
  return lr + 1, right
end

function Sort.MergeSort(list, less, left, right)
  if less == nil then
    function less(a, b)
      return a < b
    end
  end
  if left == nil then
    left = 1
  end
  if right == nil then
    right = #list
  end
  if not (left < right) then
    return list
  end
  local ll, lr = Sort.LeftPartition(left, right)
  local rl, rr = Sort.RightPartition(left, right)
  Sort.MergeSort(list, less, ll, lr)
  Sort.MergeSort(list, less, rl, rr)
  local l = ll
  local r = rl
  while true do
    if less(list[r], list[l]) then
      local tmp = table.remove(list, r)
      table.insert(list, l, tmp)
      r = r + 1
      l = l + 1
    else
      l = l + 1
    end
    if right < r or r <= l then
      break
    end
  end
  return list
end

function Sort.IsSorted(list, less, left, right)
  if less == nil then
    function less(a, b)
      return a < b
    end
  end
  if left == nil then
    left = 1
  end
  if right == nil then
    right = #list
  end
  if not (left < right) then
    return
  end
  for i = left + 1, right do
    if less(list[i], list[i - 1]) then
      return false
    end
  end
  return true
end

function Sort.TrackedMergeSort(list, less, left, right)
  local proxyList = {}
  for idx, item in ipairs(list) do
    proxyList[idx] = {data = item, srcIdx = idx}
  end
  local fLess = Sort.By(function(proxyItem)
    return proxyItem.data
  end, less)
  Sort.MergeSort(proxyList, fLess, left, right)
  local result = {}
  local srcIdxList = {}
  for idx, proxyItem in ipairs(proxyList) do
    result[idx] = proxyItem.data
    srcIdxList[idx] = proxyItem.srcIdx
  end
  return result, srcIdxList
end

Sort.ThreeWayCompResult = {
  LESS = -1,
  EQUAL = 0,
  GREATER = 1
}

function Sort.LessTo3Way(lessFunc)
  return function(a, b)
    if lessFunc(a, b) then
      return Sort.ThreeWayCompResult.LESS
    end
    if lessFunc(b, a) then
      return Sort.ThreeWayCompResult.GREATER
    end
    return Sort.ThreeWayCompResult.EQUAL
  end
end

function Sort.ThreeWayToLess(threeWayComp)
  return function(a, b)
    return threeWayComp(a, b) == Sort.ThreeWayCompResult.LESS
  end
end

function Sort.Preferenced(lessFuncList)
  local comparators = {}
  for _, less in ipairs(lessFuncList) do
    table.insert(comparators, Sort.LessTo3Way(less))
  end
  return Sort.ThreeWayToLess(Sort.PreferencedThreeWay(comparators))
end

function Sort.PreferencedMatch(predicateList)
  return function(a, b)
    for idx, predicate in ipairs(predicateList) do
      local pa = predicate(a)
      local pb = predicate(b)
      if pa and not pb then
        return true
      end
      if pb and not pa then
        return false
      end
    end
    return false
  end
end

function Sort.PreferencedThreeWay(threeWayFuncList)
  return function(a, b)
    for _, comparator in ipairs(threeWayFuncList) do
      local result = comparator(a, b)
      if result ~= Sort.ThreeWayCompResult.EQUAL then
        return result
      end
    end
    return Sort.ThreeWayCompResult.EQUAL
  end
end

local function NormalizeToken(token)
  if type(token) == "boolean" then
    return token and 1 or 0
  end
  if token == nil then
    return 0
  end
  return token
end

function Sort.By(tokenFunc, optfTokenLess, bInvert)
  return function(x, y)
    local tokenX = NormalizeToken(tokenFunc(x))
    local tokenY = NormalizeToken(tokenFunc(y))
    if bInvert then
      tokenX, tokenY = tokenY, tokenX
    end
    local less
    if optfTokenLess then
      less = optfTokenLess(tokenX, tokenY)
    else
      less = tokenX < tokenY
    end
    return less
  end
end

function Sort.SortBy(list, tokenFunc, sorterFunc, optfTokenLess, bInvert)
  local proxyList = {}
  for idx, item in ipairs(list) do
    proxyList[idx] = {
      data = item,
      token = tokenFunc(item)
    }
  end
  local fLess = Sort.ByField("token", optfTokenLess, bInvert)
  local sorter = sorterFunc or table.sort
  sorter(proxyList, fLess)
  for idx, proxy in ipairs(proxyList) do
    proxyList[idx] = proxy.data
  end
  return proxyList
end

function Sort.ByField(fieldKey, optfLess, bInvert)
  return Sort.By(function(x)
    return x[fieldKey]
  end, optfLess, bInvert)
end

function Sort.Invert(fLess)
  local threeWay = Sort.LessTo3Way(fLess)
  return function(a, b)
    return threeWay(b, a) == Sort.ThreeWayCompResult.LESS
  end
end

function Sort.MatchCriteria(fBool)
  return function(a, b)
    return fBool(a) and not fBool(b)
  end
end

function Sort.Reverse(list)
  local result = {}
  for idx, value in ipairs(list) do
    result[#list + 1 - idx] = value
  end
  return result
end

function Sort.Partition(criteria, fLessWithinPartition, fLessOutsidePartition)
  return function(a, b)
    local ca = criteria(a)
    local cb = criteria(b)
    if ca and not cb then
      return true
    end
    if cb and not ca then
      return false
    end
    if ca and cb then
      if fLessWithinPartition then
        return fLessWithinPartition(a, b)
      else
        return false
      end
    end
    if not ca and not cb then
      if fLessOutsidePartition then
        return fLessOutsidePartition(a, b)
      else
        return false
      end
    end
  end
end

function Sort.FindMin(list, fLess)
  if #list == 0 then
    return nil, nil
  end
  local minIdx = 1
  local minVal = list[1]
  for i = 2, #list do
    local value = list[i]
    if fLess(value, minVal) then
      minIdx = i
      minVal = value
    end
  end
  return minIdx, minVal
end

function Sort.FindPreferred(list, fPreference)
  return Sort.FindMin(list, fPreference)
end

function Sort.FindMax(list, fLess)
  return Sort.FindMin(list, function(a, b)
    return fLess(b, a)
  end)
end

function Sort.BisectFindFirst(list, predicate)
  if #list == 0 then
    return nil
  end
  local left = 1
  local right = #list
  while left <= right do
    local mid = math.floor((left + right) / 2)
    if predicate(list[mid]) then
      right = mid - 1
    else
      left = mid + 1
    end
  end
  if left <= #list and predicate(list[left]) then
    return left
  else
    return nil
  end
end

function Sort.BisectFind(list, targetToken, tokenFunc)
  local tokens
  if tokenFunc then
    tokens = {}
    for i, v in ipairs(list) do
      tokens[i] = tokenFunc(v)
    end
  else
    tokens = list
  end
  local idx = Sort.BisectFindFirst(tokens, function(token)
    return token >= targetToken
  end)
  if idx and tokens[idx] == targetToken then
    return idx
  else
    return nil
  end
end

function Sort.Less(a, b)
  return a < b
end

function Sort.Greater(a, b)
  return b < a
end

function Sort.LEQ(a, b)
  return a <= b
end

function Sort.GEQ(a, b)
  return b <= a
end

function Sort.stableSort(t, comp)
  comp = comp or function(a, b)
    return a < b
  end
  local wrapped = {}
  for i = 1, #t do
    wrapped[i] = {
      idx = i,
      val = t[i]
    }
  end
  table.sort(wrapped, function(a, b)
    if comp(a.val, b.val) then
      return true
    elseif comp(b.val, a.val) then
      return false
    else
      return a.idx < b.idx
    end
  end)
  local result = {}
  for i = 1, #wrapped do
    result[i] = wrapped[i].val
  end
  return result
end

return Sort
