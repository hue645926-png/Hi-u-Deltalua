-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Deep
-- Debug source: @Deep.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Deep.lua
-- Native chunk: module_bytecode/000028_Deep.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Deep = {}
local Safe = require("DFM.Business.DataStruct.Common.Base.Safe")

function Deep.DeepEqual(x, y, maxDepth, __loopGuard)
  if __loopGuard == nil then
    __loopGuard = {}
  end
  if type(x) ~= type(y) then
    return false
  end
  if type(x) ~= "table" then
    return x == y
  end
  if maxDepth and maxDepth == 0 then
    return x == y
  end
  if __loopGuard[x] == y then
    return true
  end
  __loopGuard[x] = y
  local setOfComparedKeys = {}
  for k, _ in pairs(x) do
    setOfComparedKeys[k] = true
    if not Deep.DeepEqual(x[k], y[k], maxDepth and maxDepth - 1 or nil, __loopGuard) then
      return false
    end
  end
  for k, _ in pairs(y) do
    if not setOfComparedKeys[k] then
      setOfComparedKeys[k] = true
      if not Deep.DeepEqual(x[k], y[k], maxDepth and maxDepth - 1 or nil, __loopGuard) then
        return false
      end
    end
  end
  return true
end

function Deep.DeepCopy(val, maxDepth, __refRedirectTable)
  if __refRedirectTable == nil then
    __refRedirectTable = {}
  end
  if maxDepth and maxDepth == 0 then
    return val
  end
  if type(val) ~= "table" then
    return val
  end
  if __refRedirectTable[val] ~= nil then
    return __refRedirectTable[val]
  end
  local result = {}
  __refRedirectTable[val] = result
  for k, v in pairs(val) do
    result[k] = Deep.DeepCopy(v, maxDepth and maxDepth - 1 or nil, __refRedirectTable)
  end
  return result
end

function Deep.MakeDeepCopier(maxDepth)
  return function(val)
    return Deep.DeepCopy(val, maxDepth)
  end
end

function Deep.MakeDeepEqualityTest(maxDepth)
  return function(a, b)
    return Deep.DeepEqual(a, b, maxDepth)
  end
end

function Deep.MakeCustomCopier(copyInfos)
  local compiledCopyInfos = {}
  for i, copyInfo in ipairs(copyInfos) do
    local copyMethod = copyInfo.copyMethod
    if type(copyMethod) ~= "function" then
      copyMethod = Deep.MakeDeepCopier(copyMethod)
    end
    compiledCopyInfos[i] = {
      getter = Safe.MakeGetter(copyInfo.path),
      setter = Safe.MakeSetter(copyInfo.path),
      copyMethod = copyMethod
    }
  end
  return function(src)
    local result = {}
    for _, copyInfo in ipairs(compiledCopyInfos) do
      local data = copyInfo.getter(src)
      local copy = copyInfo.copyMethod(data)
      copyInfo.setter(result, copy, true)
    end
    return result
  end
end

function Deep.MakeCustomEqualityTest(testInfos)
  local compiledTestInfos = {}
  for i, testInfo in ipairs(testInfos) do
    local testMethod = testInfo.testMethod
    if type(testMethod) ~= "function" then
      testMethod = Deep.MakeDeepEqualityTest(testMethod)
    end
    compiledTestInfos[i] = {
      getter = Safe.MakeGetter(testInfo.path),
      testMethod = testMethod
    }
  end
  return function(a, b)
    for _, testInfo in ipairs(compiledTestInfos) do
      local dataA = testInfo.getter(a)
      local dataB = testInfo.getter(b)
      local bEqual = testInfo.testMethod(dataA, dataB)
      if not bEqual then
        return false
      end
    end
    return true
  end
end

return Deep
