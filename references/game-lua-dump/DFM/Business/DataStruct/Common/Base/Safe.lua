-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Safe
-- Debug source: @Safe.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Safe.lua
-- Native chunk: module_bytecode/000035_Safe.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Safe = {}
local Table = require("DFM.Business.DataStruct.Common.Base.Table")

local function min(a, b)
  return a < b and a or b
end

function Safe.SafeGetter(t, pathTable)
  local success, result = pcall(function()
    local val = t
    for _, key in ipairs(pathTable) do
      val = val[key]
    end
    return val
  end)
  if success then
    return result
  else
    return nil
  end
end

function Safe.SafeSetter(t, pathTable, value, bCreatePathAlong)
  local noerr, success = pcall(function()
    local path = t
    for i = 1, #pathTable - 1 do
      local key = pathTable[i]
      if key == nil then
        return false
      end
      if path[key] == nil then
        if bCreatePathAlong then
          path[key] = {}
        else
          return false
        end
      end
      path = path[key]
    end
    path[pathTable[#pathTable]] = value
    return true
  end)
  return noerr and success
end

function Safe.SafeUnpack(t, i, j)
  if type(t) ~= "table" then
    return nil
  end
  return table.unpack(t, i, j)
end

function Safe.SafeCall(func, optErrHandler, ...)
  optErrHandler = optErrHandler or function(err)
  end
  if type(func) ~= "function" then
    optErrHandler("Trying to call a non-function! Actual type is: " .. type(func))
    return
  end
  local results = {
    pcall(func, ...)
  }
  local success = results[1]
  if success then
    table.remove(results, 1)
    return Safe.SafeUnpack(results)
  else
    optErrHandler(results[2])
  end
end

function Safe.SafeCaller(t, pathTable, optErrHandler, ...)
  local func = Safe.SafeGetter(t, pathTable)
  return Safe.SafeCall(func, optErrHandler, ...)
end

function Safe.SafeMethodCaller(t, pathTable, optErrHandler, ...)
  local prevVal
  local val = t
  for _, key in ipairs(pathTable) do
    if type(val) ~= "table" then
      return nil
    end
    prevVal = val
    val = val[key]
  end
  local func = val
  local caller = prevVal
  return Safe.SafeCall(func, optErrHandler, caller, ...)
end

function Safe.MakePathTableFromString(path)
  local cachedPath = {}
  local begin = 1
  local dot = string.find(path, ".", begin, true)
  while dot do
    table.insert(cachedPath, string.sub(path, begin, dot - 1))
    begin = dot + 1
    dot = string.find(path, ".", begin, true)
  end
  table.insert(cachedPath, string.sub(path, begin, #path))
  return cachedPath
end

function Safe.MakePathTable(...)
  local abbrPath = {
    ...
  }
  return Safe.ExpandAbbrevPathTable(abbrPath)
end

function Safe.ExpandAbbrevPathTable(abbrPath)
  if abbrPath == nil then
    return {}
  end
  if type(abbrPath) == "string" then
    return Safe.MakePathTableFromString(abbrPath)
  end
  local result = {}
  for _, arg in ipairs(abbrPath) do
    if type(arg) == "string" then
      Table.Concat(result, Safe.MakePathTableFromString(arg))
    else
      table.insert(result, arg)
    end
  end
  return result
end

function Safe.PathRelation(a, b)
  for i = 1, min(#a, #b) do
    if a[i] ~= b[i] then
      return {unrelated = true}
    end
  end
  if #a > #b then
    return {child = true}
  end
  if #a == #b then
    return {equal = true}
  end
  if #a < #b then
    return {parent = true}
  end
end

function Safe.MakeGetter(path, ...)
  local pt = Safe.MakePathTable(path, ...)
  return function(t)
    return Safe.SafeGetter(t, pt)
  end
end

function Safe.MakeSetter(path, ...)
  local pt = Safe.MakePathTable(path, ...)
  return function(t, value, bCreatePathAlong)
    return Safe.SafeSetter(t, pt, value, bCreatePathAlong)
  end
end

function Safe.MakeBoundGetter(obj, path, ...)
  local pt = Safe.MakePathTable(path, ...)
  return function()
    return Safe.SafeGetter(obj, pt)
  end
end

function Safe.MakeBoundSetter(obj, path, ...)
  local pt = Safe.MakePathTable(path, ...)
  return function(value, bCreatePathAlong)
    return Safe.SafeSetter(obj, pt, value, bCreatePathAlong)
  end
end

function Safe.MakeCaller(optErrHandler, path, ...)
  local pt = Safe.MakePathTable(path, ...)
  return function(t, ...)
    return Safe.SafeCaller(t, pt, optErrHandler, ...)
  end
end

function Safe.MakeMethodCaller(optErrHandler, path, ...)
  local pt = Safe.MakePathTable(path, ...)
  return function(t, ...)
    return Safe.SafeMethodCaller(t, pt, optErrHandler, ...)
  end
end

function Safe.Get(obj, ...)
  return Safe.SafeGetter(obj, Safe.ExpandAbbrevPathTable({
    ...
  }))
end

function Safe.RecursiveRemove(t, pathTable)
  if type(t) ~= "table" then
    return false
  end
  local path = t
  local visitedTablesInfo = {}
  for i = 1, #pathTable - 1 do
    local currKey = pathTable[i]
    if currKey == nil then
      return false
    end
    if type(path[currKey]) ~= "table" then
      return false
    end
    table.insert(visitedTablesInfo, {
      table = path[currKey],
      keyInParent = currKey,
      parent = path
    })
    path = path[currKey]
  end
  if pathTable[#pathTable] == nil then
    return false
  end
  path[pathTable[#pathTable]] = nil
  for i = #visitedTablesInfo, 1, -1 do
    if next(visitedTablesInfo[i].table, nil) == nil then
      visitedTablesInfo[i].parent[visitedTablesInfo[i].keyInParent] = nil
    end
  end
  return true
end

return Safe
