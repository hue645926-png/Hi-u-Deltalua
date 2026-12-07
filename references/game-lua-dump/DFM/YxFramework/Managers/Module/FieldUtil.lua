-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Module.FieldUtil
-- Debug sources: @FieldUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FieldUtil = {}

-- Original source @FieldUtil.lua, lines 16-40.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:DeclareProperty]
FieldUtil.DeclareProperty = function(obj, key, defaultValue)
  local rawFuncKey = FieldUtil.GenRawFuncKey(key)
  local setterKey = GlobalStr.SET .. rawFuncKey
  local getterKey = GlobalStr.GET .. rawFuncKey
  local customSetter = obj[setterKey]
  if customSetter == nil then
    rawset(obj, setterKey, function(self, value)
      return FieldUtil.RealSetValue(self, key, value)
    end)
  end
  local customGetter = obj[getterKey]
  if customGetter == nil then
    rawset(obj, getterKey, function(self)
      return FieldUtil.RealGetValue(self, key)
    end)
  end
  if defaultValue ~= nil then
    FieldUtil.RealSetValue(obj, key, defaultValue)
  else
    FieldUtil.RealSetValue(obj, key, false)
  end
end

-- Original source @FieldUtil.lua, lines 45-52.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:GenRawFuncKey]
FieldUtil.GenRawFuncKey = function(key)
  local num = string.len(key)
  local pre = string.sub(key, 1, 1)
  local suf = string.sub(key, 1 - num)
  local start = string.upper(pre)
  local rawFuncKey = start .. suf
  return rawFuncKey
end

-- Original source @FieldUtil.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:GenRawPropertyKey]
FieldUtil.GenRawPropertyKey = function(key)
  local rawPropertyKey = "_" .. key
  return rawPropertyKey
end

-- Original source @FieldUtil.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:RealSetValue]
FieldUtil.RealSetValue = function(obj, key, value)
  if not mapField2Table[obj] then
    mapField2Table[obj] = {}
  end
  local rawPropertyKey = FieldUtil.GenRawPropertyKey(key)
  return rawset(mapField2Table[obj], rawPropertyKey, value)
end

-- Original source @FieldUtil.lua, lines 70-76.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:RealGetValue]
FieldUtil.RealGetValue = function(obj, key)
  local rawPropertyKey = FieldUtil.GenRawPropertyKey(key)
  if not mapField2Table[obj] then
    mapField2Table[obj] = {}
  end
  return rawget(mapField2Table[obj], rawPropertyKey)
end

-- Original source @FieldUtil.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:ReadSetKeyFuncName]
FieldUtil.ReadSetKeyFuncName = function(key)
  return GlobalStr.SET .. FieldUtil.GenRawFuncKey(key)
end

-- Original source @FieldUtil.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:ReadGetKeyFuncName]
FieldUtil.ReadGetKeyFuncName = function(key)
  return GlobalStr.GET .. FieldUtil.GenRawFuncKey(key)
end

-- Original source @FieldUtil.lua, lines 89-93.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:ReadFieldTable]
FieldUtil.ReadFieldTable = function(obj)
  if mapField2Table[obj] then
    return clone(mapField2Table[obj])
  end
end

-- Original source @FieldUtil.lua, lines 98-110.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldUtil][string:ClearFieldTable]
FieldUtil.ClearFieldTable = function(obj)
  if mapField2Table[obj] and type(mapField2Table[obj]) == GlobalStr.TABLE then
    if next(mapField2Table[obj]) then
      for key, value in pairs(mapField2Table[obj]) do
        mapField2Table[obj][key] = false
      end
    else
      mapField2Table[obj] = {}
    end
  else
    logframe("mapField2Table[obj] isnt table", mapField2Table[obj])
  end
end

return FieldUtil
