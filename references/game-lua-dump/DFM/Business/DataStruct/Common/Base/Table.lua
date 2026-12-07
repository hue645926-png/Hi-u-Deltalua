-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Table
-- Debug source: @Table.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Table.lua
-- Native chunk: module_bytecode/000037_Table.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Table = {}

function Table.Transform(t, funcTransform)
  local result = {}
  for k, v in pairs(t) do
    local pairsTable = funcTransform(k, v)
    if type(pairsTable) == "table" then
      for _, newPair in pairs(pairsTable) do
        if #newPair == 1 then
          table.insert(result, newPair[1])
        elseif #newPair == 2 then
          result[newPair[1]] = newPair[2]
        end
      end
    end
  end
  return result
end

function Table.Concat(dst, src, i, j)
  if #src == 0 then
    return
  end
  if i == nil then
    i = 1
  end
  if j == nil then
    j = #src
  end
  for idx = i, j do
    table.insert(dst, src[idx])
  end
end

function Table.ConcatMultiple(dst, ...)
  for _, src in ipairs({
    ...
  }) do
    Table.Concat(dst, src)
  end
end

function Table.Exchange(t)
  local result = {}
  for k, v in pairs(t) do
    result[v] = k
  end
  return result
end

function Table.Keys(t)
  local keys = {}
  for k in pairs(t) do
    table.insert(keys, k)
  end
  return keys
end

function Table.Slice(t, i, j)
  if j == nil then
    j = #t
  end
  local result = {}
  for k = i, j do
    table.insert(result, t[k])
  end
  return result
end

function Table.CopyAppend(t, elem)
  local copy = {}
  for _, v in ipairs(t) do
    table.insert(copy, v)
  end
  table.insert(copy, elem)
  return copy
end

function Table.PairsCount(t)
  local count = 0
  for k, v in pairs(t) do
    count = count + 1
  end
  return count
end

function Table.ToList(t)
  local result = {}
  for k, v in pairs(t) do
    table.insert(result, v)
  end
  return result
end

function Table.TransformToList(t, transform)
  local result = {}
  for k, v in pairs(t) do
    local data = transform(v)
    if data then
      table.insert(result, data)
    end
  end
  return result
end

function Table.CollectPairs(t, tKeys)
  local result = {}
  for _, k in pairs(tKeys) do
    result[k] = t[k]
  end
  return result
end

function Table.CollectValues(t, tKeys)
  local result = {}
  for _, k in pairs(tKeys) do
    table.insert(result, t[k])
  end
  return result
end

function Table.IndexMap(t, key)
  local result = {}
  for k, v in pairs(t) do
    if v[key] ~= nil then
      result[v[key]] = v
    end
  end
  return result
end

function Table.CollectField(t, field)
  local result = {}
  for _, v in pairs(t) do
    table.insert(result, v[field])
  end
  return result
end

function Table.Flatten(arr, n)
  if n == 0 then
    return arr
  end
  local result = {}
  for _, v in ipairs(arr) do
    Table.Concat(result, Table.Flatten(v, n - 1))
  end
  return result
end

function Table.Map(k, t, def)
  local result = t[k]
  if result == nil then
    return def
  end
  return result
end

Table.FlattenByPath_Flatten_MT = {}

function Table.FlattenByPath_Flatten(key)
  return setmetatable({key}, Table.FlattenByPath_Flatten_MT)
end

local function Flatten_GetMarkedKey(v)
  if getmetatable(v) == Table.FlattenByPath_Flatten_MT then
    return v[1]
  end
end

function Table.FlattenByPath_Pass(values, path)
  local key = Flatten_GetMarkedKey(path)
  if not key then
    for k, v in pairs(values) do
      values[k] = v[path]
    end
    return values
  end
  local result = {}
  for k, t in pairs(values) do
    for _, v in pairs(t[key]) do
      table.insert(result, v)
    end
  end
  return result
end

function Table.FlattenByPath(t, ...)
  local values = {t}
  return Table.FlattenArrayByPath(values, ...)
end

function Table.FlattenArrayByPath(t, ...)
  local values = {}
  if t then
    for _, v in ipairs(t) do
      table.insert(values, v)
    end
  end
  for _, v in ipairs({
    ...
  }) do
    values = Table.FlattenByPath_Pass(values, v)
  end
  return values
end

function Table.Contains(t, v)
  for _, v2 in ipairs(t) do
    if v2 == v then
      return true
    end
  end
  return false
end

function Table.Bin(arr, fieldKeyOrFunc)
  local func = type(fieldKeyOrFunc) == "function" and fieldKeyOrFunc or function(v)
    return v[fieldKeyOrFunc]
  end
  local result = {}
  for _, v in ipairs(arr) do
    local key = func(v)
    if not result[key] then
      result[key] = {}
    end
    table.insert(result[key], v)
  end
  return result
end

return Table
