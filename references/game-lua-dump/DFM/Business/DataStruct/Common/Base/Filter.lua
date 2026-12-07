-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Filter
-- Debug source: @Filter.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Filter.lua
-- Native chunk: module_bytecode/000030_Filter.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Filter = {}
Filter.ECombineMethod = {DISJUNCTION = 1, CONJUNCTION = 2}

local function IsCallable(x)
  if type(x) == "function" then
    return true
  end
  local mt = getmetatable(x)
  if not mt then
    return false
  end
  return mt.__call ~= nil
end

function Filter.Always()
  return true
end

function Filter.Never()
  return false
end

function Filter.Match(value, pred)
  if pred == nil then
    return true
  end
  if IsCallable(pred) then
    return pred(value)
  end
  if type(pred) == "table" and pred.__fishylibs_filter then
    return pred:Match(value)
  end
  return false
end

function Filter.Filter(list, pred)
  local result = {}
  for _, value in pairs(list) do
    if Filter.Match(value, pred) then
      table.insert(result, value)
    end
  end
  return result
end

function Filter.Create(predicate)
  local obj = {
    __fishylibs_filter = true,
    predicate = predicate,
    combineMethod = nil
  }
  
  function obj:Match(val)
    if not self.combineMethod then
      return Filter.Match(val, self.predicate)
    end
    for _, subPredicate in pairs(self.predicate) do
      local matchResult = Filter.Match(val, subPredicate)
      if self.combineMethod == Filter.ECombineMethod.CONJUNCTION and matchResult == false then
        return false
      end
      if self.combineMethod == Filter.ECombineMethod.DISJUNCTION and matchResult == true then
        return true
      end
    end
    return self.combineMethod == Filter.ECombineMethod.CONJUNCTION
  end
  
  function obj:Filter(list)
    return Filter.Filter(list, self)
  end
  
  return obj
end

function Filter.FirstMatch(list, pred)
  for k, v in pairs(list) do
    if Filter.Match(v, pred) then
      return k, v
    end
  end
  return nil
end

function Filter.FirstMatchV(list, pred)
  local _, v = Filter.FirstMatch(list, pred)
  return v
end

function Filter.AnyMatch(list, pred)
  return Filter.FirstMatch(list, pred) ~= nil
end

function Filter.CombineFilter(combineMethod, predicateList)
  local result = Filter.Create(predicateList)
  result.combineMethod = combineMethod
  return result
end

function Filter.And(predicateList)
  return Filter.CombineFilter(Filter.ECombineMethod.CONJUNCTION, predicateList)
end

function Filter.Or(predicateList)
  return Filter.CombineFilter(Filter.ECombineMethod.DISJUNCTION, predicateList)
end

function Filter.CountIf(list, pred)
  return #Filter.Filter(list, pred)
end

function Filter.Eq(value)
  return function(v)
    return value == v
  end
end

function Filter.IsAny(matches)
  return function(v)
    for _, match in ipairs(matches) do
      if match == v then
        return true
      end
    end
    return false
  end
end

function Filter.FieldEq(fieldName, value)
  return function(v)
    return v[fieldName] == value
  end
end

return Filter
