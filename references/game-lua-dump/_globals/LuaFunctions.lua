-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaFunctions.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaFunctions = {}

-- Original source @LuaFunctions.lua, lines 7-11.
-- First live path: PRIMARY._G[string:declare_if_nil]
LuaFunctions.declare_if_nil = function(table, key, initValue)
  if not table[key] then
    table[key] = initValue
  end
end

-- Original source @LuaFunctions.lua, lines 13-19.
-- First live path: PRIMARY._G[string:setdefault]
LuaFunctions.setdefault = function(value, default)
  if value ~= nil then
    return value
  else
    return default
  end
end

-- Original source @LuaFunctions.lua, lines 21-27.
-- First live path: PRIMARY._G[string:countstep]
LuaFunctions.countstep = function(value, step)
  if value ~= nil then
    return value + step
  else
    return step
  end
end

-- Original source @LuaFunctions.lua, lines 29-39.
-- First live path: PRIMARY._G[string:isvalid]
LuaFunctions.isvalid = function(tb)
  if tb == nil then
    return false
  end
  if type(tb) == "userdata" and not slua.isValid(tb) then
    return false
  end
  return true
end

-- Original source @LuaFunctions.lua, lines 41-43.
-- First live path: PRIMARY._G[string:isinvalid]
LuaFunctions.isinvalid = function(tb)
  return not isvalid(tb)
end

-- Original source @LuaFunctions.lua, lines 45-60.
-- First live path: PRIMARY._G[string:iscppvalid]
LuaFunctions.iscppvalid = function(t)
  if not t then
    return false
  end
  local tt = type(t)
  if tt == "userdata" then
    return slua.isValid(t)
  elseif tt == "table" then
    local cppinst = rawget(t, "__cppinst")
    if cppinst then
      return slua.isValid(cppinst)
    end
    return false
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 62-67.
-- First live path: PRIMARY._G[string:hasdestroy]
LuaFunctions.hasdestroy = function(obj)
  if type(obj) == "userdata" then
    return not isvalid(obj)
  end
  local _has_destroy_ = obj == nil and true or rawget(obj, "_has_destroy_")
  return _has_destroy_
end

-- Original source @LuaFunctions.lua, lines 69-89.
-- First live path: PRIMARY._G[string:issubclass]
LuaFunctions.issubclass = function(A, B)
  if type(A) == "userdata" and type(B) == "userdata" then
    return ULuautils.IsSubClass(A, B)
  else
    if type(A) == "table" and A.__cppinst then
      return ULuautils.IsSubClass(A.__cppinst, B)
    end
    if type(B) == "table" and B.__cppinst then
      return ULuautils.IsSubClass(A, B.__cppinst)
    end
    if type(A) == "table" and A.__cppinst and type(B) == "table" and B.__cppinst then
      return ULuautils.IsSubClass(A.__cppinst, B.__cppinst)
    end
    print("!!!  error IsSubClass A ro B not userdata ")
    print("!!!   A  ", A, "  type  ", type(A))
    print("!!!   A  ", B, "  type  ", type(B))
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 91-97.
-- First live path: PRIMARY._G[string:getcpp]
LuaFunctions.getcpp = function(t)
  if type(t) == "table" then
    t = t.__cppinst
  end
  getmetatable(t).classname = UKismetSystemLibrary.GetObjectName(getmetatable(t))
  return getmetatable(t).classname
end

-- Original source @LuaFunctions.lua, lines 99-101.
-- First live path: PRIMARY._G[string:checknumber]
LuaFunctions.checknumber = function(value, base)
  return tonumber(value, base) or 0
end

-- Original source @LuaFunctions.lua, lines 103-105.
-- First live path: PRIMARY._G[string:checkint]
LuaFunctions.checkint = function(value)
  return math.round(checknumber(value))
end

-- Original source @LuaFunctions.lua, lines 107-109.
-- First live path: PRIMARY._G[string:checkbool]
LuaFunctions.checkbool = function(value)
  return value ~= nil and value ~= false
end

-- Original source @LuaFunctions.lua, lines 111-116.
-- First live path: PRIMARY._G[string:checktable]
LuaFunctions.checktable = function(value)
  if type(value) ~= "table" then
    value = {}
  end
  return value
end

-- Original source @LuaFunctions.lua, lines 118-121.
-- First live path: PRIMARY._G[string:isset]
LuaFunctions.isset = function(hashtable, key)
  local t = type(hashtable)
  return (t == "table" or t == "userdata") and hashtable[key] ~= nil
end

-- Original source @LuaFunctions.lua, lines 123-127.
-- First live path: PRIMARY._G[string:ensure]
LuaFunctions.ensure = function(isTrue, msg)
  if not isTrue then
    error(msg)
  end
end

-- Original source @LuaFunctions.lua, lines 129-135.
-- First live path: PRIMARY._G[string:combine]
LuaFunctions.combine = function(tb, combineTable)
  for k, v in pairs(combineTable) do
    if type(v) == "function" then
      tb[k] = v
    end
  end
end

-- Original source @LuaFunctions.lua, lines 137-158.
-- First live path: PRIMARY._G[string:extendclass]
LuaFunctions.extendclass = function(classA, classB)
  for k, v in pairs(classB) do
    if type(v) == "function" then
      if k == "Ctor" or k == "Destroy" then
        local fOldFunc = classA[k]
        local fExtndFunc = v
        
        local function fNewFunc(self, ...)
          fOldFunc(self, ...)
          fExtndFunc(self, ...)
        end
        
        v = fNewFunc
      else
        ensure(classA[k] == nil, "Function with same name exists when entend class.")
      end
      classA[k] = v
    end
  end
  rawset(classB, "__ft", true)
end

-- Original source @LuaFunctions.lua, lines 143-146.
-- First live path: PRIMARY._G[string:ItemSlot][string:Ctor]
LuaFunctions.ItemSlot_Ctor = function(self, ...)
  fOldFunc(self, ...)
  fExtndFunc(self, ...)
end

-- Original source @LuaFunctions.lua, lines 160-169.
-- First live path: PRIMARY._G[string:enum2string]
LuaFunctions.enum2string = function(enum, value)
  assert(type(enum) == "table")
  for k, v in pairs(enum) do
    if v == value then
      return k
    end
  end
  return string.format("enum2string value not found in enum", value)
end

-- Original source @LuaFunctions.lua, lines 174-177.
-- First live path: PRIMARY._G[string:math][string:round]
LuaFunctions.math_round = function(value)
  value = checknumber(value)
  return math.floor(value + 0.5)
end

-- Original source @LuaFunctions.lua, lines 179-187.
-- First live path: PRIMARY._G[string:math][string:clamp]
LuaFunctions.math_clamp = function(value, minValue, maxValue)
  if value < minValue then
    return minValue
  end
  if maxValue < value then
    return maxValue
  end
  return value
end

-- Original source @LuaFunctions.lua, lines 189-192.
-- First live path: PRIMARY._G[string:math][string:lerp]
LuaFunctions.math_lerp = function(curValue, targetValue, alpha)
  alpha = math.clamp(alpha, 0, 1)
  return curValue + (targetValue - curValue) * alpha
end

-- Original source @LuaFunctions.lua, lines 194-201.
-- First live path: PRIMARY._G[string:math][string:interpto]
LuaFunctions.math_interpto = function(curValue, targetValue, delta, speed)
  if speed <= 0 then
    return curValue
  end
  local dist = targetValue - curValue
  local deltaStep = dist * math.clamp(delta * speed, 0, 1)
  return curValue + deltaStep
end

-- Original source @LuaFunctions.lua, lines 203-220.
-- First live path: PRIMARY._G[string:math][string:newrandomseed]
LuaFunctions.math_newrandomseed = function()
  local ok, socket = pcall(function()
    return require("socket")
  end)
  if ok then
    math.randomseed(socket.gettime() * 1000)
  else
    math.randomseed(os.time())
  end
  math.random()
  math.random()
  math.random()
  math.random()
end

-- Original source @LuaFunctions.lua, lines 223-228.
-- First live path: PRIMARY._G[string:math][string:ceil]
LuaFunctions.math_ceil = function(x)
  if type(x) == "userdata" then
    return oldceil(LuaUint64.value(x))
  end
  return oldceil(x)
end

-- Original source @LuaFunctions.lua, lines 231-236.
-- First live path: PRIMARY._G[string:math][string:floor]
LuaFunctions.math_floor = function(x)
  if type(x) == "userdata" then
    return oldfloor(LuaUint64.value(x))
  end
  return oldfloor(x)
end

-- Original source @LuaFunctions.lua, lines 240-309.
-- First live path: PRIMARY._G[string:editordump]
LuaFunctions.editordump = function(data, showMetatable, lastCount)
  if _WITH_EDITOR ~= 1 then
    return
  end
  local output = "editordump\n"

  local function append(...)
    local args = {
      ...
    }
    local str
    if not pcall(function()
      str = string.format(table.unpack(args))
    end) then
      str = args[1]
    end
    output = output .. str
  end

  local dumpDic = {}

  local function dumpex(data, showMetatable, lastCount)
    if type(data) ~= "table" then
      if type(data) == "string" then
        append("\"" .. data .. "\"")
      else
        append(tostring(data))
      end
    else
      append(" " .. tostring(data))
      if not dumpDic[data] then
        dumpDic[data] = true
        local count = lastCount or 0
        count = count + 1
        append(" {\n")
        if showMetatable then
          for i = 1, count do
            append("\t")
          end
          local mt = getmetatable(data)
          append("\"__metatable\" = ")
          dumpex(mt, showMetatable, count)
          append(",\n")
        end
        for key, value in pairs(data) do
          for i = 1, count do
            append("\t")
          end
          if type(key) == "string" then
            append("\"" .. key .. "\" =")
          elseif type(key) == "number" then
            append("[" .. key .. "] = ")
          else
            append(tostring(key))
          end
          dumpex(value, showMetatable, count)
          append(",\n")
        end
        for i = 1, lastCount or 0 do
          append("\t")
        end
        append("}")
      end
    end
    if not lastCount then
      append("\n")
    end
  end

  dumpex(data, showMetatable, lastCount)
  print(output)
end

-- Original source @LuaFunctions.lua, lines 312-353.
-- First live path: PRIMARY._G[string:clone]
LuaFunctions.clone = function(t, cache, bIncludeMetaTable)
  if type(t) ~= "table" then
    if type(t) == "userdata" and IsDynamicUD(t) then
      return CloneDynamicUD(t)
    end
    return t
  end
  cache = cache or {}
  bIncludeMetaTable = setdefault(bIncludeMetaTable, true)
  local result = {}
  cache[t] = result
  local key, value = next(t, nil)
  while key do
    if type(value) == "table" then
      if not cache[value] then
        cache[value] = clone(value, cache)
      end
      result[key] = cache[value]
    else
      result[key] = value
    end
    key, value = next(t, key)
  end
  if bIncludeMetaTable then
    local mt = getmetatable(t)
    if mt then
      setmetatable(result, mt)
    end
  end
  return result
end

-- Original source @LuaFunctions.lua, lines 355-404.
-- First live path: PRIMARY._G[string:deepcopy]
LuaFunctions.deepcopy = function(dst, src, bIncludeMetaTable)
  if IsDynamicUD(src) then
    if IsDynamicUD(dst) then
      CloneDynamicUD(src, dst)
    else
      for k, v in pairs(src) do
        if type(v) == "table" and v ~= src then
          if type(dst[k]) ~= "table" then
            dst[k] = {}
          end
          deepcopy(dst[k], v)
        else
          dst[k] = v
        end
      end
    end
    return
  end
  bIncludeMetaTable = setdefault(bIncludeMetaTable, true)
  local key, value = next(src, nil)
  while key do
    if type(value) == "table" and value ~= src then
      if type(dst[key]) ~= "table" then
        dst[key] = {}
      end
      deepcopy(dst[key], value)
    else
      dst[key] = value
    end
    key, value = next(src, key)
  end
  if bIncludeMetaTable then
    local mt = getmetatable(src)
    if mt then
      setmetatable(dst, mt)
    end
  end
end

-- Original source @LuaFunctions.lua, lines 410-426.
-- First live path: PRIMARY._G[string:simpleclone]
LuaFunctions.simpleclone = function(src, isCpyMetaTable)
  local dest = {}
  if type(src) == "table" then
    for key, value in pairs(src) do
      dest[key] = value
    end
  elseif type(src) == "userdata" and IsDynamicUD(src) then
    return CloneDynamicUD(src)
  end
  if isCpyMetaTable then
    local scrMeta = getmetatable(src)
    setmetatable(dest, scrMeta)
  end
  return dest
end

-- Original source @LuaFunctions.lua, lines 428-437.
-- First live path: PRIMARY._G[string:table][string:nums]
LuaFunctions.table_nums = function(t)
  if t == nil then
    return 0
  end
  local count = 0
  for k, v in pairs(t or {}) do
    count = count + 1
  end
  return count
end

-- Original source @LuaFunctions.lua, lines 440-448.
-- First live path: PRIMARY._G[string:table][string:first]
LuaFunctions.table_first = function(t)
  if t == nil then
    return nil
  end
  for k, v in pairs(t or {}) do
    return v
  end
  return nil
end

-- Original source @LuaFunctions.lua, lines 450-460.
-- First live path: PRIMARY._G[string:table][string:keys]
LuaFunctions.table_keys = function(hashtable)
  local keys = {}
  if hashtable then
    for k, v in pairs(hashtable) do
      keys[#keys + 1] = k
    end
  else
    error("hashtable is nil", hashtable)
  end
  return keys
end

-- Original source @LuaFunctions.lua, lines 462-468.
-- First live path: PRIMARY._G[string:table][string:values]
LuaFunctions.table_values = function(hashtable)
  local values = {}
  for k, v in pairs(hashtable) do
    values[#values + 1] = v
  end
  return values
end

-- Original source @LuaFunctions.lua, lines 470-474.
-- First live path: PRIMARY._G[string:table][string:merge]
LuaFunctions.table_merge = function(dest, src)
  for k, v in pairs(src) do
    dest[k] = v
  end
end

-- Original source @LuaFunctions.lua, lines 476-489.
-- First live path: PRIMARY._G[string:table][string:insertto]
LuaFunctions.table_insertto = function(dest, src, begin)
  begin = checkint(begin)
  if begin <= 0 then
    begin = #dest + 1
  end
  local len = #src
  if len <= 0 then
    return dest
  end
  for i = 0, len - 1 do
    dest[i + begin] = src[i + 1]
  end
end

-- Original source @LuaFunctions.lua, lines 491-498.
-- First live path: PRIMARY._G[string:table][string:indexof]
LuaFunctions.table_indexof = function(array, value, begin)
  for i = begin or 1, #array do
    if array[i] == value then
      return i
    end
  end
  return 0
end

-- Original source @LuaFunctions.lua, lines 500-507.
-- First live path: PRIMARY._G[string:table][string:keyof]
LuaFunctions.table_keyof = function(hashtable, value)
  for k, v in pairs(hashtable) do
    if v == value then
      return k
    end
  end
  return 0
end

-- Original source @LuaFunctions.lua, lines 509-520.
-- First live path: PRIMARY._G[string:table][string:removeByFunc]
LuaFunctions.table_removeByFunc = function(tb, conditionFunc)
  if tb ~= nil and next(tb) ~= nil then
    for i = #tb, 1, -1 do
      if conditionFunc(tb[i]) then
        table.remove(tb, i)
      end
    end
  end
end

-- Original source @LuaFunctions.lua, lines 522-537.
-- First live path: PRIMARY._G[string:table][string:removebyvalue]
LuaFunctions.table_removebyvalue = function(array, value, bRemoveAll)
  local c, i, max = 0, 1, #array
  while i <= max do
    if array[i] == value then
      table.remove(array, i)
      c = c + 1
      i = i - 1
      max = max - 1
      if not bRemoveAll then
        break
      end
    end
    i = i + 1
  end
  return c
end

-- Original source @LuaFunctions.lua, lines 539-553.
-- First live path: PRIMARY._G[string:table][string:removebyvalueret]
LuaFunctions.table_removebyvalueret = function(array, value, bRemoveAll)
  local ret = {}
  for i = 1, #array do
    if array[i] == value then
      table.insert(ret, i)
      if not bRemoveAll then
        break
      end
    end
  end
  for idx = #ret, 1, -1 do
    table.remove(array, ret[idx])
  end
  return ret
end

-- Original source @LuaFunctions.lua, lines 555-559.
-- First live path: PRIMARY._G[string:table][string:map]
LuaFunctions.table_map = function(t, fn)
  for k, v in pairs(t) do
    t[k] = fn(v, k)
  end
end

-- Original source @LuaFunctions.lua, lines 561-565.
-- First live path: PRIMARY._G[string:table][string:walk]
LuaFunctions.table_walk = function(t, fn)
  for k, v in pairs(t) do
    fn(v, k)
  end
end

-- Original source @LuaFunctions.lua, lines 567-573.
-- First live path: PRIMARY._G[string:table][string:filter]
LuaFunctions.table_filter = function(t, fn)
  for k, v in pairs(t) do
    if not fn(v, k) then
      t[k] = nil
    end
  end
end

-- Original source @LuaFunctions.lua, lines 575-581.
-- First live path: PRIMARY._G[string:table][string:find]
LuaFunctions.table_find = function(t, fn)
  for k, v in pairs(t) do
    if fn(v, k) then
      return v, k
    end
  end
end

-- Original source @LuaFunctions.lua, lines 583-590.
-- First live path: PRIMARY._G[string:table][string:contains]
LuaFunctions.table_contains = function(t, value)
  for k, v in pairs(t) do
    if v == value then
      return true
    end
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 592-599.
-- First live path: PRIMARY._G[string:table][string:containskey]
LuaFunctions.table_containskey = function(t, value)
  for k, v in pairs(t) do
    if k == value then
      return true
    end
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 601-612.
-- First live path: PRIMARY._G[string:table][string:mapcontainsclear]
LuaFunctions.table_mapcontainsclear = function(t, value)
  local ret = {}
  for k, v in pairs(t) do
    if v == value then
      table.insert(ret, k)
    end
  end
  for _, k in ipairs(ret) do
    t[k] = nil
  end
  return ret
end

-- Original source @LuaFunctions.lua, lines 614-627.
-- First live path: PRIMARY._G[string:table][string:arrcontainsclear]
LuaFunctions.table_arrcontainsclear = function(array, value)
  local ret = {}
  if array ~= nil and next(array) ~= nil then
    for i = #array, 1, -1 do
      if array[i] == value then
        table.insert(ret, i)
      end
    end
    for idx = #ret, 1, -1 do
      table.remove(array, ret[idx])
    end
  end
  return ret
end

-- Original source @LuaFunctions.lua, lines 632-644.
-- First live path: PRIMARY._G[string:table][string:insertionSort]
LuaFunctions.table_insertionSort = function(list, comp)
  if comp then
    for i = 2, #list do
      local tmp = list[i]
      local j = i - 1
      while 1 <= j and comp(tmp, list[j]) do
        list[j + 1] = list[j]
        j = j - 1
      end
      list[j + 1] = tmp
    end
  end
end

-- Original source @LuaFunctions.lua, lines 647-666.
-- First live path: PRIMARY._G[string:table][string:directlyInsert]
LuaFunctions.table_directlyInsert = function(list, value, comp)
  local sortType = setdefault(comp, function(a, b)
    return a < b
  end)
  local len = #list
  for i = len, 0, -1 do
    if i == 0 then
      list[1] = value
    elseif sortType(value, list[i]) then
      list[i + 1] = list[i]
    else
      list[i + 1] = value
      break
    end
  end
end

-- Original source @LuaFunctions.lua, lines 671-687.
-- First live path: PRIMARY._G[string:table][string:orderfindkey]
LuaFunctions.table_orderfindkey = function(t, value, bOrder)
  local length = #t
  if bOrder then
    for i = 1, length do
      if t[i] == value then
        return i
      end
    end
  else
    for i = -length, -1 do
      if t[-i] == value then
        return -i
      end
    end
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 692-708.
-- First live path: PRIMARY._G[string:table][string:orderfindkeyByFunc]
LuaFunctions.table_orderfindkeyByFunc = function(t, processFunc, bOrder)
  local length = #t
  if bOrder then
    for i = 1, length do
      if processFunc(t[i]) == true then
        return i
      end
    end
  else
    for i = -length, -1 do
      if processFunc(t[-i]) == true then
        return -i
      end
    end
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 710-720.
-- First live path: PRIMARY._G[string:table][string:isInList]
LuaFunctions.table_isInList = function(v, t)
  if not t then
    return false
  end
  for _, value in ipairs(t or {}) do
    if value == v then
      return true
    end
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 722-730.
-- First live path: PRIMARY._G[string:table][string:findall]
LuaFunctions.table_findall = function(t, fn)
  local Ret = {}
  for k, v in pairs(t) do
    if fn(v, k) then
      table.insert(Ret, v)
    end
  end
  return Ret
end

-- Original source @LuaFunctions.lua, lines 732-738.
-- First live path: PRIMARY._G[string:table][string:getkeys]
LuaFunctions.table_getkeys = function(t)
  local list = {}
  for k, v in pairs(t) do
    list[#list + 1] = k
  end
  return list
end

-- Original source @LuaFunctions.lua, lines 740-746.
-- First live path: PRIMARY._G[string:table][string:getkeynum]
LuaFunctions.table_getkeynum = function(t)
  local count = 0
  for i, v in pairs(t) do
    count = count + 1
  end
  return count
end

-- Original source @LuaFunctions.lua, lines 748-764.
-- First live path: PRIMARY._G[string:table][string:unique]
LuaFunctions.table_unique = function(t, bArray)
  local check = {}
  local n = {}
  local idx = 1
  for k, v in pairs(t) do
    if not check[v] then
      if bArray then
        n[idx] = v
        idx = idx + 1
      else
        n[k] = v
      end
      check[v] = true
    end
  end
  return n
end

-- Original source @LuaFunctions.lua, lines 766-770.
-- First live path: PRIMARY._G[string:table][string:empty]
LuaFunctions.table_empty = function(t)
  for k in pairs(t) do
    t[k] = nil
  end
end

-- Original source @LuaFunctions.lua, lines 772-774.
-- First live path: PRIMARY._G[string:table][string:isempty]
LuaFunctions.table_isempty = function(t)
  return not t or next(t) == nil
end

-- Original source @LuaFunctions.lua, lines 777-797.
-- First live path: PRIMARY._G[string:table][string:_dump]
LuaFunctions.table_dump = function(t, prefix)
  prefix = prefix or ""
  local subPrefix = prefix .. "  "
  local str = "\n" .. prefix .. "{\n"
  if type(t) ~= "table" then
    str = subPrefix .. str .. tostring(t)
  else
    for k, v in pairs(t) do
      str = str .. subPrefix .. k .. ":"
      if type(v) ~= "table" then
        str = str .. tostring(v)
      else
        str = str .. table._dump(v, subPrefix)
      end
      str = str .. ",\n"
    end
  end
  str = str .. prefix .. "}"
  return str
end

-- Original source @LuaFunctions.lua, lines 799-803.
-- First live path: PRIMARY._G[string:table][string:dump]
LuaFunctions.table_dump__L799_803 = function(t)
  local str = table._dump(t)
  return str
end

-- Original source @LuaFunctions.lua, lines 805-811.
-- First live path: PRIMARY._G[string:table][string:exchangekv]
LuaFunctions.table_exchangekv = function(t)
  local exchangeT = {}
  for k, v in pairs(t) do
    exchangeT[v] = k
  end
  return exchangeT
end

-- Original source @LuaFunctions.lua, lines 813-820.
-- First live path: PRIMARY._G[string:table][string:tolist]
LuaFunctions.table_tolist = function(t)
  local array = {}
  local insert = table.insert
  for _, v in pairs(t) do
    insert(array, v)
  end
  return array
end

-- Original source @LuaFunctions.lua, lines 822-828.
-- First live path: PRIMARY._G[string:table][string:append]
LuaFunctions.table_append = function(dst, src)
  local insert = table.insert
  for _, v in ipairs(src) do
    insert(dst, v)
  end
  return dst
end

-- Original source @LuaFunctions.lua, lines 830-847.
-- First live path: PRIMARY._G[string:table][string:partial]
LuaFunctions.table_partial = function(func, ...)
  local curriedArgs = table.pack(...)
  local curriedArgsNum = curriedArgs.n
  return function(...)
    local Args = {}
    for Idx = 1, curriedArgsNum do
      Args[Idx] = curriedArgs[Idx]
    end
    local reservedArgs = table.pack(...)
    local reservedArgsNum = reservedArgs.n
    for Idx = 1, reservedArgsNum do
      Args[Idx + curriedArgsNum] = reservedArgs[Idx]
    end
    return func(table.unpack(Args, 1, curriedArgsNum + reservedArgsNum))
  end
end

-- Original source @LuaFunctions.lua, lines 850-870.
-- First live path: PRIMARY._G[string:table][string:equal]
LuaFunctions.table_equal = function(dst, src)
  if src and dst then
    if #src == 0 and #dst == 0 then
      return true
    end
    if #src ~= #dst then
      return false
    end
    for i, v in ipairs(src) do
      if dst[i] ~= v then
        return false
      end
    end
    return true
  else
    if src == nil and dst == nil then
      return true
    end
    return false
  end
end

-- Original source @LuaFunctions.lua, lines 873-892.
-- First live path: PRIMARY._G[string:table][string:equal_map]
LuaFunctions.table_equal_map = function(dst, src)
  if src and dst then
    for k, v in pairs(src) do
      if dst[k] ~= v then
        return false
      end
    end
    for k, v in pairs(dst) do
      if src[k] ~= v then
        return false
      end
    end
    return true
  else
    if src == nil and dst == nil then
      return true
    end
    return false
  end
end

-- Original source @LuaFunctions.lua, lines 903-908.
-- First live path: PRIMARY._G[string:string][string:htmlspecialchars]
LuaFunctions.string_htmlspecialchars = function(input)
  for k, v in pairs(string._htmlspecialchars_set) do
    input = string.gsub(input, k, v)
  end
  return input
end

-- Original source @LuaFunctions.lua, lines 910-915.
-- First live path: PRIMARY._G[string:string][string:restorehtmlspecialchars]
LuaFunctions.string_restorehtmlspecialchars = function(input)
  for k, v in pairs(string._htmlspecialchars_set) do
    input = string.gsub(input, v, k)
  end
  return input
end

-- Original source @LuaFunctions.lua, lines 917-919.
-- First live path: PRIMARY._G[string:string][string:nl2br]
LuaFunctions.string_nl2br = function(input)
  return string.gsub(input, "\n", "<br />")
end

-- Original source @LuaFunctions.lua, lines 921-927.
-- First live path: PRIMARY._G[string:string][string:text2html]
LuaFunctions.string_text2html = function(input)
  input = string.gsub(input, "\t", "    ")
  input = string.htmlspecialchars(input)
  input = string.gsub(input, " ", "&nbsp;")
  input = string.nl2br(input)
  return input
end

-- Original source @LuaFunctions.lua, lines 929-945.
-- First live path: PRIMARY._G[string:string][string:split]
LuaFunctions.string_split = function(input, delimiter)
  input = tostring(input)
  delimiter = tostring(delimiter)
  if delimiter == "" then
    return false
  end
  local pos, arr = 0, {}
  for st, sp in function()
    return string.find(input, delimiter, pos, true)
  end, nil, nil do
    table.insert(arr, string.sub(input, pos, st - 1))
    pos = sp + 1
  end
  table.insert(arr, string.sub(input, pos))
  return arr
end

-- Original source @LuaFunctions.lua, lines 947-949.
-- First live path: PRIMARY._G[string:string][string:ltrim]
LuaFunctions.string_ltrim = function(input)
  return string.gsub(input, "^[ \t\n\r]+", "")
end

-- Original source @LuaFunctions.lua, lines 951-953.
-- First live path: PRIMARY._G[string:string][string:rtrim]
LuaFunctions.string_rtrim = function(input)
  return string.gsub(input, "[ \t\n\r]+$", "")
end

-- Original source @LuaFunctions.lua, lines 955-958.
-- First live path: PRIMARY._G[string:string][string:trim]
LuaFunctions.string_trim = function(input)
  input = string.gsub(input, "^[ \t\n\r]+", "")
  return string.gsub(input, "[ \t\n\r]+$", "")
end

-- Original source @LuaFunctions.lua, lines 960-962.
-- First live path: PRIMARY._G[string:string][string:ucfirst]
LuaFunctions.string_ucfirst = function(input)
  return string.upper(string.sub(input, 1, 1)) .. string.sub(input, 2)
end

-- Original source @LuaFunctions.lua, lines 965-981.
-- First live path: PRIMARY._G[string:string][string:charunicode]
LuaFunctions.string_charunicode = function(char)
  local codepoint = utf8.codepoint(char)
  if codepoint < 65536 then
    return "%u" .. string.upper(string.format("%04x", codepoint))
  end
  local p = codepoint - 65536
  local h = math.floor(p / 1024 + 55296)
  local l = math.fmod(p, 1024) + 56320
  return "%u" .. string.upper(string.format("%04x", h)) .. "%u" .. string.upper(string.format("%04x", l))
end

-- Original source @LuaFunctions.lua, lines 984-1013.
-- First live path: PRIMARY._G[string:string][string:encodeunicode]
LuaFunctions.string_encodeunicode = function(str)
  local len = #str
  local newStr = ""
  local i = 1
  while len >= i do
    local curByte = string.byte(str, i)
    local byteCount = 1
    if 0 < curByte and curByte <= 127 then
      byteCount = 1
    elseif 192 <= curByte and curByte < 223 then
      byteCount = 2
    elseif 224 <= curByte and curByte < 239 then
      byteCount = 3
    elseif 240 <= curByte and curByte <= 247 then
      byteCount = 4
    end
    local char = string.sub(str, i, i + byteCount - 1)
    i = i + byteCount
    if 1 < byteCount then
      newStr = newStr .. string.charunicode(char)
    else
      newStr = newStr .. char
    end
  end
  return newStr
end

-- Original source @LuaFunctions.lua, lines 1015-1017.
-- First live path: PRIMARY._G[string:string][string:urlencode].<upvalue:urlencodechar>
LuaFunctions.string_urlencode = function(char)
  return "%" .. string.format("%02X", string.byte(char))
end

-- Original source @LuaFunctions.lua, lines 1019-1026.
-- First live path: PRIMARY._G[string:string][string:urlencode]
LuaFunctions.string_urlencode__L1019_1026 = function(input)
  input = string.gsub(tostring(input), "\n", "\r\n")
  input = string.gsub(input, "([^%w%.%- ])", urlencodechar)
  return string.gsub(input, " ", "+")
end

-- Original source @LuaFunctions.lua, lines 1028-1040.
-- First live path: PRIMARY._G[string:string][string:urldecode]
LuaFunctions.string_urldecode = function(input)
  input = string.gsub(input, "+", " ")
  input = string.gsub(input, "%%(%x%x)", function(h)
    return string.char(checknumber(h, 16))
  end)
  input = string.gsub(input, "\r\n", "\n")
  return input
end

-- Original source @LuaFunctions.lua, lines 1042-1060.
-- First live path: PRIMARY._G[string:string][string:utf8len]
LuaFunctions.string_utf8len = function(input)
  local len = string.len(input)
  local left = len
  local cnt = 0
  local arr = {
    0,
    192,
    224,
    240,
    248,
    252
  }
  while left ~= 0 do
    local tmp = string.byte(input, -left)
    local i = #arr
    while arr[i] do
      if tmp >= arr[i] then
        left = left - i
        break
      end
      i = i - 1
    end
    cnt = cnt + 1
  end
  return cnt
end

-- Original source @LuaFunctions.lua, lines 1062-1096.
-- First live path: PRIMARY._G[string:string][string:utf8sub]
LuaFunctions.string_utf8sub = function(input, i, j)
  if i == 0 then
    i = 1
  end
  if j == nil then
    j = -1
  end
  if i == nil or j == 0 or 0 < i * j and i > j then
    return ""
  end
  local lenAccArr = {}
  lenAccArr[0] = 0
  local len = string.len(input)
  local left = len
  local cnt = 0
  local arr = {
    0,
    192,
    224,
    240,
    248,
    252
  }
  while left ~= 0 do
    local tmp = string.byte(input, -left)
    local k = #arr
    while arr[k] do
      if tmp >= arr[k] then
        cnt = cnt + 1
        lenAccArr[cnt] = lenAccArr[cnt - 1] + k
        left = left - k
        break
      end
      k = k - 1
    end
  end
  if i < 0 then
    i = math.max(1, cnt + i + 1)
  end
  if j < 0 then
    j = math.max(1, cnt + j + 1)
  end
  if i > j then
    return ""
  end
  return string.sub(input, lenAccArr[i - 1] + 1, lenAccArr[j])
end

-- Original source @LuaFunctions.lua, lines 1099-1116.
-- First live path: PRIMARY._G[string:string][string:insertSub]
LuaFunctions.string_insertSub = function(ss, s, inPos)
  local function utf8ByteCnt(char)
    local arr = {
      0,
      
      192,
      224,
      240,
      248,
      252
    }
    for i = #arr, 1, -1 do
      if char >= arr[i] then
        return i
      end
    end
  end

  local curIndex = 1
  local curPos = 1
  while inPos > curPos do
    local char = string.byte(ss, curIndex)
    curIndex = curIndex + utf8ByteCnt(char)
    curPos = curPos + 1
  end
  return ss:sub(1, curIndex - 1) .. s .. ss:sub(curIndex)
end

-- Original source @LuaFunctions.lua, lines 1118-1128.
-- First live path: PRIMARY._G[string:string][string:formatnumberthousands]
LuaFunctions.string_formatnumberthousands = function(num)
  local formatted = tostring(checknumber(num))
  local k
  while true do
    formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
    if k == 0 then
      break
    end
  end
  return formatted
end

-- Original source @LuaFunctions.lua, lines 1130-1143.
-- First live path: PRIMARY._G[string:string][string:isempty]
LuaFunctions.string_isempty = function(str)
  if str == nil then
    return true
  end
  local s = tostring(str)
  if s == nil then
    return true
  end
  if s == "" then
    return true
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 1145-1147.
-- First live path: PRIMARY._G[string:string][string:starts_with]
LuaFunctions.string_starts_with = function(str, start)
  return str:sub(1, #start) == start
end

-- Original source @LuaFunctions.lua, lines 1149-1151.
-- First live path: PRIMARY._G[string:string][string:ends_with]
LuaFunctions.string_ends_with = function(str, ending)
  return ending == "" or str:sub(-#ending) == ending
end

-- Original source @LuaFunctions.lua, lines 1153-1159.
-- First live path: PRIMARY._G[string:string][string:sub_start]
LuaFunctions.string_sub_start = function(str, start)
  if string.starts_with(str, start) then
    local startIdx = #start + 1
    local endIdx = #str
    return str:sub(startIdx, endIdx)
  end
end

-- Original source @LuaFunctions.lua, lines 1161-1165.
-- First live path: PRIMARY._G[string:string][string:instead]
LuaFunctions.string_instead = function(s, num, c)
  local pre = string.sub(s, 1, num - 1)
  local suf = string.sub(s, num + 1, -1)
  return pre .. c .. suf
end

-- Original source @LuaFunctions.lua, lines 1168-1173.
-- First live path: PRIMARY._G[string:string][string:format]
LuaFunctions.string_format = function(fmt, ...)
  if type(fmt) == "string" then
    return oldformat(fmt, ...)
  end
  return loc_format(fmt, ...)
end

-- Original source @LuaFunctions.lua, lines 1176-1181.
-- First live path: PRIMARY._G[string:string][string:len]
LuaFunctions.string_len = function(s)
  if type(s) == "userdata" then
    s = tostring(s)
  end
  return oldlen(s)
end

-- Original source @LuaFunctions.lua, lines 1184-1189.
-- First live path: PRIMARY._G[string:string][string:match]
LuaFunctions.string_match = function(s, pattern, init)
  if type(s) == "userdata" then
    s = tostring(s)
  end
  return oldmatch(s, pattern, init)
end

-- Original source @LuaFunctions.lua, lines 1192-1197.
-- First live path: PRIMARY._G[string:string][string:sub]
LuaFunctions.string_sub = function(s, i, j)
  if type(s) == "userdata" then
    s = tostring(s)
  end
  return oldsub(s, i, j)
end

-- Original source @LuaFunctions.lua, lines 1200-1205.
-- First live path: PRIMARY._G[string:string][string:gmatch]
LuaFunctions.string_gmatch = function(s, pattern, init)
  if type(s) == "userdata" then
    s = tostring(s)
  end
  return oldgmatch(s, pattern, init)
end

-- Original source @LuaFunctions.lua, lines 1208-1213.
-- First live path: PRIMARY._G[string:string][string:gsub]
LuaFunctions.string_gsub = function(s, pattern, repl, n)
  if type(s) == "userdata" then
    s = tostring(s)
  end
  return oldgsub(s, pattern, repl, n)
end

-- Original source @LuaFunctions.lua, lines 1216-1221.
-- First live path: PRIMARY._G[string:string][string:find]
LuaFunctions.string_find = function(s, pattern, init, plain)
  if type(s) == "userdata" then
    s = tostring(s)
  end
  return oldfind(s, pattern, init, plain)
end

-- Original source @LuaFunctions.lua, lines 1224-1244.
-- First live path: PRIMARY._G[string:table][string:concat]
LuaFunctions.table_concat = function(list, sep, i, j)
  if type(list) ~= "table" then
    return ""
  end
  if #list == 0 then
    return ""
  end
  for k, v in pairs(list) do
    if type(v) == "userdata" then
      list[k] = tostring(v)
    end
  end
  if type(sep) == "userdata" then
    sep = tostring(sep)
  end
  return oldconcat(list, sep, i, j)
end

-- Original source @LuaFunctions.lua, lines 1249-1256.
-- First live path: PRIMARY._G[string:isexist_ori]
LuaFunctions.isexist_ori = function(path)
  local function func()
    require(path)
  end

  return xpcall(func, function()
    path = {}
  end)
end

-- Original source @LuaFunctions.lua, lines 1259-1265.
-- First live path: PRIMARY._G[string:istable]
LuaFunctions.istable = function(path)
  if isexist(path) then
    local t = require(path)
    return type(t) == "table"
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 1272-1295.
-- First live path: PRIMARY._G[string:lua_getfield]
LuaFunctions.lua_getfield = function(t, k)
  local v = rawget(t, k)
  if v then
    return v
  end
  local class = getmetatable(t)
  while class do
    v = rawget(class, k)
    if v then
      if type(v) == funcstr then
        rawset(t, k, v)
      end
      return v
    end
    local meta = getmetatable(class)
    if meta ~= class then
      class = meta
    else
      loginfo("Error meta here", class, meta, t._traceback)
      return nil
    end
  end
  return v
end

-- Original source @LuaFunctions.lua, lines 1298-1310.
-- First live path: PRIMARY._G[string:isexistfunc]
LuaFunctions.isexistfunc = function(t, funcname)
  local class = getmetatable(t)
  while class do
    local v = rawget(class, funcname)
    if v and type(v) == "function" then
      return true
    end
    class = getmetatable(class)
  end
  return false
end

-- Original source @LuaFunctions.lua, lines 1315-1321.
-- First live path: PRIMARY._G[string:addfunc]
LuaFunctions.addfunc = function(des_t, src_t)
  for k, v in pairs(src_t) do
    if type(v) == "function" and k ~= "Ctor" and k ~= "Destroy" and not rawget(des_t, k) then
      des_t[k] = v
    end
  end
end

-- Original source @LuaFunctions.lua, lines 1323-1332.
-- First live path: PRIMARY._G[string:__gcForTable]
LuaFunctions.gcForTable = function(t)
  if t._has_destroy_ or rawget(t, "__ismeta") then
    return
  else
    local function f()
      t:Release()
    end
    
    trycall(f)
  end
end

-- Original source @LuaFunctions.lua, lines 1334-1356.
-- First live path: PRIMARY._G[string:get_ctor_list]
LuaFunctions.get_ctor_list = function(cls)
  if not cls then
    return {}
  end
  if cls._ctor_list then
    return cls._ctor_list
  end
  local ctorList = {}
  local super = cls:Super()
  local superCtorList = get_ctor_list(super)
  for _, ctor in ipairs(superCtorList) do
    table.insert(ctorList, ctor)
  end
  local ctor = cls.Ctor
  if ctor then
    table.insert(ctorList, ctor)
  end
  cls._ctor_list = ctorList
  return ctorList
end

-- Original source @LuaFunctions.lua, lines 1363-1385.
-- First live path: PRIMARY._G[string:get_destroy_list]
LuaFunctions.get_destroy_list = function(cls)
  if not cls then
    return {}
  end
  if gMapCls2DestroyFuncs[cls] then
    return gMapCls2DestroyFuncs[cls]
  end
  local destroyList = {}
  local super = cls:Super()
  local superDestroyList = get_destroy_list(super)
  for _, destroy in ipairs(superDestroyList) do
    table.insert(destroyList, destroy)
  end
  local destroy = cls.Destroy
  if destroy then
    table.insert(destroyList, destroy)
  end
  gMapCls2DestroyFuncs[cls] = destroyList
  return destroyList
end

-- Original source @LuaFunctions.lua, lines 1387-1409.
-- First live path: PRIMARY._G[string:get_releasepool_list]
LuaFunctions.get_releasepool_list = function(cls)
  if not cls then
    return {}
  end
  if gMapCls2ReleasePools[cls] then
    return gMapCls2ReleasePools[cls]
  end
  local releasepoolList = {}
  local super = cls:Super()
  local superDestroyList = get_releasepool_list(super)
  for _, destroy in ipairs(superDestroyList) do
    table.insert(releasepoolList, destroy)
  end
  local releasepool = cls.ReleasePool
  if releasepool then
    table.insert(releasepoolList, releasepool)
  end
  gMapCls2ReleasePools[cls] = releasepoolList
  return releasepoolList
end

-- Original source @LuaFunctions.lua, lines 1413-1425.
-- First live path: PRIMARY._G[string:ctor_recursively]
LuaFunctions.ctor_recursively = function(theclass, ins, ...)
  if theclass == nil then
    return
  end
  local super = theclass:Super()
  if super then
    ctor_recursively(super, ins, ...)
  end
  local Ctor = rawget(theclass, ctorStr)
  if Ctor then
    Ctor(ins, ...)
  end
end

-- Original source @LuaFunctions.lua, lines 1429-1441.
-- First live path: PRIMARY._G[string:intern_destroy]
LuaFunctions.intern_destroy = function(theclass, ins, ...)
  if theclass == nil then
    return
  end
  local Destroy = rawget(theclass, destroyStr)
  if Destroy then
    Destroy(ins, ...)
  end
  local super = theclass.Super and theclass:Super()
  if super then
    intern_destroy(super, ins, ...)
  end
end

-- Original source @LuaFunctions.lua, lines 1450-1486.
-- First live path: PRIMARY._G[string:__indexcpp]
LuaFunctions.indexcpp = function(t, k)
  local v
  local class = getmetatable(t)
  while class do
    v = rawget(class, k)
    if v then
      if type(v) == "function" then
        rawset(t, k, v)
      end
      return v
    end
    local meta = getmetatable(class)
    if meta ~= class then
      class = meta
    else
      print("Error meta here", class, meta, t._traceback)
      return nil
    end
  end
  local LuaPropertyNotFoundInCpp = rawget(t, 2)
  if LuaPropertyNotFoundInCpp and LuaPropertyNotFoundInCpp[k] then
    return nil
  end
  local cppinst = rawget(t, _cppinstance_str)
  if isvalid(cppinst) then
    local retType
    v, retType = __newCppIndex(cppinst, k)
    if retType == 3 or retType == 4 then
      rawset(t, k, v)
    elseif retType == 0 then
      LuaPropertyNotFoundInCpp[k] = true
    end
  end
  return v
end

-- Original source @LuaFunctions.lua, lines 1492-1494.
-- First live path: PRIMARY._G[string:__optimizedIndexCpp].<upvalue:bIsFunction>
LuaFunctions.optimizedIndexCpp = function(value)
end

-- Original source @LuaFunctions.lua, lines 1497-1499.
-- First live path: PRIMARY._G[string:__optimizedIndexCpp].<upvalue:getClsCache>
LuaFunctions.optimizedIndexCpp__L1497_1499 = function(t)
  return rawget(t, "_cppClsCache")
end

-- Original source @LuaFunctions.lua, lines 1502-1504.
-- First live path: PRIMARY._G[string:__optimizedIndexCpp].<upvalue:add2ClsCache>.<upvalue:pushNil>
LuaFunctions.optimizedIndexCpp__L1502_1504 = function()
  return nil
end

-- Original source @LuaFunctions.lua, lines 1507-1514.
-- First live path: PRIMARY._G[string:__optimizedIndexCpp].<upvalue:add2ClsCache>
LuaFunctions.optimizedIndexCpp__L1507_1514 = function(t, k, ret)
  local cppClsCache = getClsCache(t)
  if ret then
    cppClsCache[t] = ret
  else
    cppClsCache[t] = pushNil
  end
end

-- Original source @LuaFunctions.lua, lines 1516-1559.
-- First live path: PRIMARY._G[string:__optimizedIndexCpp]
LuaFunctions.optimizedIndexCpp__L1516_1559 = function(t, k)
  local ret
  local luacls = rawget(t, "_meta_")
  ret = rawget(luacls, k)
  if ret then
    if type(ret) == "function" then
      rawset(t, k, ret)
    end
    return ret
  end
  local cppClsCache = getClsCache(t)
  if cppClsCache then
    ret = rawget(cppClsCache, k)
    if ret then
      if bIsFunction(ret) then
        rawset(t, k, ret)
      else
        ret = ret(t)
      end
      return ret
    end
  end
  local cppinst = rawget(t, _cppinstance_str)
  if cppinst then
    local ret = __newCppIndex(cppinst, k)
    add2ClsCache(ret)
    if bIsFunction(ret) then
      rawset(t, k, ret)
    else
      ret = ret(t)
    end
    return ret
  end
end

-- Original source @LuaFunctions.lua, lines 1563-1583.
-- First live path: PRIMARY._G[string:__nodeindex]
LuaFunctions.nodeindex = function(t, k)
  local v
  local class = getmetatable(t)
  while class do
    v = rawget(class, k)
    if v then
      if type(v) == GlobalStr.FUNCTION then
        rawset(t, k, v)
      end
      return v
    end
    local meta = getmetatable(class)
    if meta ~= class then
      class = meta
    else
      print("Error meta here", class, meta, t._traceback)
      return nil
    end
  end
  return v
end

-- Original source @LuaFunctions.lua, lines 1585-1587.
-- First live path: PRIMARY._G[string:__nodenewindex]
LuaFunctions.nodenewindex = function(t, k, v)
  rawset(t, k, v)
end

return LuaFunctions
