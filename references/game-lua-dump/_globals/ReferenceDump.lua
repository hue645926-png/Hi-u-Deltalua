-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ReferenceDump.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReferenceDump = {}

-- Original source @ReferenceDump.lua, lines 1-4.
-- First live path: PRIMARY._G[string:FindRefs].<upvalue:IsArray>
ReferenceDump.FindRefs = function(t)
  return false
end

-- Original source @ReferenceDump.lua, lines 7-57.
-- First live path: PRIMARY._G[string:StepFindRefs]
ReferenceDump.StepFindRefs = function(Instance)
  local visited = {}
  local InsRefs = {}
  local InsRefRefs = {}

  local function f(t)
    if type(t) ~= "function" and type(t) ~= "table" or visited[t] then
      return
    end
    visited[t] = true
    if type(t) == "function" then
      for i = 1, math.huge do
        local name, value = debug.getupvalue(t, i)
        if not name then
          break
        end
        f(value)
        if value == Instance then
          InsRefs[string.format("UpValue: %s", name)] = t
          table.insert(InsRefRefs, name)
        end
      end
    elseif type(t) == "table" then
      local tbName = tostring(t)
      local tbClassName = lua_getfield(t, "_cname") or "DefaultClass"
      local tbInfoStr = string.format("[Table name: %s, class name: %s]", tbName, tbClassName)
      local metatb = debug.getmetatable(t)
      f(metatb)
      for k, v in pairs(t) do
        f(k)
        if k == Instance and (not metatb or metatb.__mode ~= "k" and metatb.__mode ~= "kv") then
          InsRefs[string.format("In table as Key, KeyName: %s -- %s", k, tbInfoStr)] = t
          table.insert(InsRefRefs, t)
        end
        f(v)
        if v == Instance and (not metatb or metatb.__mode ~= "v" and metatb.__mode ~= "kv") then
          InsRefs[string.format("In table as Value, KeyName: %s -- %s", k, tbInfoStr)] = t
          table.insert(InsRefRefs, t)
        end
      end
    end
  end

  f(_G)
  local registryTable = debug.getregistry()
  f(registryTable)
  return InsRefs, InsRefRefs
end

-- Original source @ReferenceDump.lua, lines 59-157.
-- First live path: PRIMARY._G[string:FindRefs]
ReferenceDump.FindRefs__L59_157 = function(Instance, bIgnoreWeakMeta)
  bIgnoreWeakMeta = setdefault(bIgnoreWeakMeta, false)
  local visited = {}
  local InsRefs = {}

  local function f(t, TraceBack)
    if type(t) ~= "function" and type(t) ~= "table" and type(t) ~= "thread" or visited[t] then
      return
    end
    visited[t] = true
    if type(t) == "function" and t ~= f then
      for i = 1, math.huge do
        local name, value = debug.getupvalue(t, i)
        if not name then
          break
        end
        local UpValueTraceBack = string.format("%s -> [UpValue: %s]", TraceBack, name)
        f(value, UpValueTraceBack)
        if value == Instance then
          table.insert(InsRefs, UpValueTraceBack)
        end
      end
    elseif IsArray(t) then
      for i, v in pairs(t) do
        local ArrayTraceBack = string.format("%s -> [%s]", TraceBack, i)
        f(v, ArrayTraceBack)
        if v == Instance then
          table.insert(InsRefs, ArrayTraceBack)
        end
      end
    elseif type(t) == "table" then
      local meta = debug.getmetatable(t)
      local bIsWeakMeta = meta and meta.__mode == "kv"
      local bIsWeakMeta_Key = bIsWeakMeta or meta and meta.__mode == "k"
      local bIsWeakMeta_Value = bIsWeakMeta or meta and meta.__mode == "b"
      f(meta, string.format("%s -> [元表]", TraceBack))
      local tbName = tostring(t)
      local tbClassName = lua_getfield(t, "_cname") or "DefaultClass"
      local tbInfoStr = string.format("[Table name: %s, class name: %s]", tbName, tbClassName)
      local keyname = ""
      for k, v in pairs(t) do
        keyname = tostring(k)
        if not bIsWeakMeta_Key or not bIgnoreWeakMeta then
          local KeyTraceBack
          if bIsWeakMeta_Key then
            KeyTraceBack = string.format("%s -> [%s Ref in table as Weak! Key] -- %s", TraceBack, keyname, tbInfoStr)
          else
            KeyTraceBack = string.format("%s -> [%s Ref in table as Key] -- %s", TraceBack, keyname, tbInfoStr)
          end
          f(k, KeyTraceBack)
          if k == Instance and (not bIsWeakMeta_Key or not bIgnoreWeakMeta) then
            table.insert(InsRefs, KeyTraceBack)
          end
        end
        if not bIsWeakMeta_Value or not bIgnoreWeakMeta then
          local ValueTraceBack
          if bIsWeakMeta_Value then
            ValueTraceBack = string.format("%s -> [%s Ref in table as Weak!! Value] -- %s", TraceBack, keyname, tbInfoStr)
          else
            ValueTraceBack = string.format("%s -> [%s Ref in table as Value] -- %s", TraceBack, keyname, tbInfoStr)
          end
          f(v, ValueTraceBack)
          if v == Instance and (not bIsWeakMeta_Value or not bIgnoreWeakMeta) then
            table.insert(InsRefs, ValueTraceBack)
          end
        end
      end
    elseif type(t) == "thread" then
      for i = 1, math.huge do
        local info = debug.getinfo(t, i, "f")
        if not info then
          break
        end
        for j = 1, math.huge do
          local n, v = debug.getlocal(t, i, j)
          if not n then
            break
          end
          local FuncTraceBack = string.format("%s -> [Ref as function local value, func name: ", TraceBack, info.source)
          f(v, FuncTraceBack)
          if v == Instance then
            table.insert(InsRefs, FuncTraceBack)
          end
        end
      end
    end
  end

  f(_G, "[_G]")
  local registryTable = debug.getregistry()
  f(registryTable, "[Registry Table]")
  return InsRefs
end

-- Original source @ReferenceDump.lua, lines 159-229.
-- First live path: PRIMARY._G[string:FindInstanceByCondition]
ReferenceDump.FindInstanceByCondition = function(ConditionFunc)
  local visited = {}
  local AllMatchValues = {}
  visited[AllMatchValues] = true

  local function f(t)
    local type_t = type(t)
    if type_t ~= "function" and type_t ~= "table" and type_t ~= "thread" or visited[t] then
      return
    end
    visited[t] = true
    if type_t == "function" and t ~= f then
      for i = 1, math.huge do
        local name, value = debug.getupvalue(t, i)
        if not name then
          break
        end
        f(value)
        if ConditionFunc(value) then
          AllMatchValues[value] = true
        end
      end
    elseif IsArray(t) then
      for i, v in pairs(t) do
        f(v)
        if ConditionFunc(v) then
          AllMatchValues[v] = true
        end
      end
    elseif type_t == "table" then
      local meta = debug.getmetatable(t)
      f(meta)
      for k, v in pairs(t) do
        f(k)
        if ConditionFunc(k) then
          AllMatchValues[k] = true
        end
        f(v)
        if ConditionFunc(v) then
          AllMatchValues[v] = true
        end
      end
    elseif type_t == "thread" then
      for i = 1, math.huge do
        local info = debug.getinfo(t, i, "f")
        if not info then
          break
        end
        for j = 1, math.huge do
          local n, v = debug.getlocal(t, i, j)
          if not n then
            break
          end
          f(v)
          if ConditionFunc(v) then
            AllMatchValues[v] = true
          end
        end
      end
    end
  end

  f(_G)
  local registryTable = debug.getregistry()
  f(registryTable)
  return AllMatchValues
end

-- Original source @ReferenceDump.lua, lines 231-336.
-- First live path: PRIMARY._G[string:FindRefsByCondition]
ReferenceDump.FindRefsByCondition = function(ConditionFunc, bIgnoreWeakMeta)
  bIgnoreWeakMeta = setdefault(bIgnoreWeakMeta, false)
  local visited = {}
  local InsRefs = {}

  local function try_match(v, trackback)
    if ConditionFunc(v) then
      if not InsRefs[v] then
        InsRefs[v] = {}
      end
      table.insert(InsRefs[v], trackback)
    end
  end

  local function f(t, TraceBack)
    if type(t) ~= "function" and type(t) ~= "table" and type(t) ~= "thread" or visited[t] then
      return
    end
    visited[t] = true
    if type(t) == "function" and t ~= f then
      for i = 1, math.huge do
        local name, value = debug.getupvalue(t, i)
        if not name then
          break
        end
        local UpValueTraceBack = string.format([=[
  %s
  	-> [UpValue: %s]]=], TraceBack, name)
        f(value, UpValueTraceBack)
        try_match(value, UpValueTraceBack)
      end
    elseif IsArray(t) then
      for i, v in pairs(t) do
        local ArrayTraceBack = string.format([=[
  %s
  	-> [%s]]=], TraceBack, i)
        f(v, ArrayTraceBack)
        try_match(v, ArrayTraceBack)
      end
    elseif type(t) == "table" then
      local meta = debug.getmetatable(t)
      local bIsWeakMeta = meta and meta.__mode == "kv"
      local bIsWeakMeta_Key = bIsWeakMeta or meta and meta.__mode == "k"
      local bIsWeakMeta_Value = bIsWeakMeta or meta and meta.__mode == "b"
      local MetaTraceBack = string.format("%s\n\t-> [元表]", TraceBack)
      f(meta, MetaTraceBack)
      try_match(meta, MetaTraceBack)
      local tbName = tostring(t)
      local tbClassName = lua_getfield(t, "_cname") or "DefaultClass"
      local tbInfoStr = string.format("[Table name: %s, class name: %s]", tbName, tbClassName)
      local keyname = ""
      for k, v in pairs(t) do
        keyname = tostring(k)
        if not bIsWeakMeta_Key or not bIgnoreWeakMeta then
          local KeyTraceBack
          if bIsWeakMeta_Key then
            KeyTraceBack = string.format([[
  %s
  	-> [Ref in table as Weak! Key, Value is %s]	%s]], TraceBack, v, tbInfoStr)
          else
            KeyTraceBack = string.format([[
  %s
  	-> [Ref in table as Key, Value is %s]	%s]], TraceBack, v, tbInfoStr)
          end
          f(k, KeyTraceBack)
          if not bIsWeakMeta_Key or not bIgnoreWeakMeta then
            try_match(k, KeyTraceBack)
          end
        end
        if not bIsWeakMeta_Value or not bIgnoreWeakMeta then
          local ValueTraceBack
          if bIsWeakMeta_Value then
            ValueTraceBack = string.format([[
  %s
  	-> [Ref in table as Weak!! Value, Key is %s]	%s]], TraceBack, keyname, tbInfoStr)
          else
            ValueTraceBack = string.format([[
  %s
  	-> [Ref in table as Value, Key is %s]	%s]], TraceBack, keyname, tbInfoStr)
          end
          f(v, ValueTraceBack)
          if not bIsWeakMeta_Value or not bIgnoreWeakMeta then
            try_match(v, ValueTraceBack)
          end
        end
      end
    elseif type(t) == "thread" then
      for i = 1, math.huge do
        local info = debug.getinfo(t, i, "f")
        if not info then
          break
        end
        for j = 1, math.huge do
          local n, v = debug.getlocal(t, i, j)
          if not n then
            break
          end
          local FuncTraceBack = string.format([[
  %s
  	-> [Ref as function local value, func name: ]], TraceBack, info.source)
          f(v, FuncTraceBack)
          try_match(v, FuncTraceBack)
        end
      end
    end
  end

  visited[coroutine.running()] = true
  f(_G, [=[

  	-> [_G]]=])
  local registryTable = debug.getregistry()
  f(registryTable, [=[

  	-> [Registry Table]]=])
  return InsRefs
end

return ReferenceDump
