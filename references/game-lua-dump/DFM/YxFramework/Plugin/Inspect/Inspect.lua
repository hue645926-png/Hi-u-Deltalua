-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Plugin.Inspect.Inspect
-- Debug sources: @Inspect.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Inspect = {}

-- Original source @Inspect.lua, lines 29-29.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:KEY].<metatable>[string:__tostring]
Inspect.KEY_tostring = function()
  return "inspect.KEY"
end

-- Original source @Inspect.lua, lines 30-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:METATABLE].<metatable>[string:__tostring]
Inspect.METATABLE_tostring = function()
  return "inspect.METATABLE"
end

-- Original source @Inspect.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putValue].<upvalue:smartQuote>
Inspect.inspect_index_putValue = function(str)
  if str:match("\"") and not str:match("'") then
    return "'" .. str .. "'"
  end
  return "\"" .. str:gsub("\"", "\\\"") .. "\""
end

-- Original source @Inspect.lua, lines 55-59.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putValue].<upvalue:escape>
Inspect.inspect_index_putValue__L55_59 = function(str)
  return (str:gsub("\\", "\\\\"):gsub("(%c)%f[0-9]", longControlCharEscapes):gsub("%c", shortControlCharEscapes))
end

-- Original source @Inspect.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putKey].<upvalue:isIdentifier>
Inspect.inspect_index_putKey = function(str)
  return type(str) == "string" and str:match("^[_%a][_%a%d]*$")
end

-- Original source @Inspect.lua, lines 65-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putTable].<upvalue:getNonSequentialKeys>.<upvalue:isSequenceKey>
Inspect.inspect_index_putTable = function(k, sequenceLength)
  return type(k) == "number" and 1 <= k and k <= sequenceLength and math.floor(k) == k
end

-- Original source @Inspect.lua, lines 77-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putTable].<upvalue:getNonSequentialKeys>.<upvalue:sortKeys>
Inspect.inspect_index_putTable__L77_92 = function(a, b)
  local ta, tb = type(a), type(b)
  if ta == tb and (ta == "string" or ta == "number") then
    return a < b
  end
  local dta, dtb = defaultTypeOrders[ta], defaultTypeOrders[tb]
  if dta and dtb then
    return defaultTypeOrders[ta] < defaultTypeOrders[tb]
  elseif dta then
    return true
  elseif dtb then
    return false
  end
  return ta < tb
end

-- Original source @Inspect.lua, lines 96-104.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putTable].<upvalue:getNonSequentialKeys>.<upvalue:getSequenceLength>
Inspect.inspect_index_putTable__L96_104 = function(t)
  local len = 1
  local v = rawget(t, len)
  while v ~= nil do
    len = len + 1
    v = rawget(t, len)
  end
  return len - 1
end

-- Original source @Inspect.lua, lines 106-114.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putTable].<upvalue:getNonSequentialKeys>
Inspect.inspect_index_putTable__L106_114 = function(t)
  local keys = {}
  local sequenceLength = getSequenceLength(t)
  for k, _ in pairs(t) do
    if not isSequenceKey(k, sequenceLength) then
      table.insert(keys, k)
    end
  end
  table.sort(keys, sortKeys)
  return keys, sequenceLength
end

-- Original source @Inspect.lua, lines 116-124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putTable].<upvalue:getToStringResultSafely>
Inspect.inspect_index_putTable__L116_124 = function(t, mt)
  local __tostring = type(mt) == "table" and rawget(mt, "__tostring")
  local str, ok
  if type(__tostring) == "function" then
    ok, str = pcall(__tostring, t)
    str = ok and str or "error: " .. tostring(str)
  end
  if type(str) == "string" and 0 < #str then
    return str
  end
end

-- Original source @Inspect.lua, lines 126-143.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:countTableAppearances>
Inspect.inspect = function(t, tableAppearances)
  tableAppearances = tableAppearances or {}
  if type(t) == "table" then
    if not tableAppearances[t] then
      tableAppearances[t] = 1
      for k, v in pairs(t) do
        countTableAppearances(k, tableAppearances)
        countTableAppearances(v, tableAppearances)
      end
      countTableAppearances(getmetatable(t), tableAppearances)
    else
      tableAppearances[t] = tableAppearances[t] + 1
    end
  end
  return tableAppearances
end

-- Original source @Inspect.lua, lines 145-149.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:processRecursive>.<upvalue:makePath>.<upvalue:copySequence>
Inspect.inspect__L145_149 = function(s)
  local copy, len = {}, #s
  for i = 1, len do
    copy[i] = s[i]
  end
  return copy, len
end

-- Original source @Inspect.lua, lines 151-158.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:processRecursive>.<upvalue:makePath>
Inspect.inspect__L151_158 = function(path, ...)
  local keys = {
    ...
  }
  local newPath, len = copySequence(path)
  for i = 1, #keys do
    newPath[len + i] = keys[i]
  end
  return newPath
end

-- Original source @Inspect.lua, lines 160-183.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:processRecursive>
Inspect.inspect__L160_183 = function(process, item, path, visited)
  if item == nil then
    return nil
  end
  if visited[item] then
    return visited[item]
  end
  local processed = process(item, path)
  if type(processed) == "table" then
    local processedCopy = {}
    visited[item] = processedCopy
    local processedKey
    for k, v in pairs(processed) do
      processedKey = processRecursive(process, k, makePath(path, k, inspect.KEY), visited)
      if processedKey ~= nil then
        processedCopy[processedKey] = processRecursive(process, v, makePath(path, processedKey), visited)
      end
    end
    local mt = processRecursive(process, getmetatable(processed), makePath(path, inspect.METATABLE), visited)
    setmetatable(processedCopy, mt)
    processed = processedCopy
  end
  return processed
end

-- Original source @Inspect.lua, lines 192-200.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:puts]
Inspect.inspect_index_puts = function(self, ...)
  local args = {
    ...
  }
  local buffer = self.buffer
  local len = #buffer
  for i = 1, #args do
    len = len + 1
    buffer[len] = args[i]
  end
end

-- Original source @Inspect.lua, lines 202-206.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:down]
Inspect.inspect_index_down = function(self, f)
  self.level = self.level + 1
  f()
  self.level = self.level - 1
end

-- Original source @Inspect.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:tabify]
Inspect.inspect_index_tabify = function(self)
  self:puts(self.newline, string.rep(self.indent, self.level))
end

-- Original source @Inspect.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:alreadyVisited]
Inspect.inspect_index_alreadyVisited = function(self, v)
  return self.ids[v] ~= nil
end

-- Original source @Inspect.lua, lines 216-225.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:getId]
Inspect.inspect_index_getId = function(self, v)
  local id = self.ids[v]
  if not id then
    local tv = type(v)
    id = (self.maxIds[tv] or 0) + 1
    self.maxIds[tv] = id
    self.ids[v] = id
  end
  return tostring(id)
end

-- Original source @Inspect.lua, lines 227-232.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putKey]
Inspect.inspect_index_putKey__L227_232 = function(self, k)
  if isIdentifier(k) then
    return self:puts(k)
  end
  self:puts("[")
  self:putValue(k)
  self:puts("]")
end

-- Original source @Inspect.lua, lines 234-288.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putTable]
Inspect.inspect_index_putTable__L234_288 = function(self, t)
  if t == inspect.KEY or t == inspect.METATABLE then
    self:puts(tostring(t))
  elseif self:alreadyVisited(t) then
    self:puts("<table ", self:getId(t), ">")
  elseif self.level >= self.depth then
    self:puts("{...}")
  else
    if self.tableAppearances[t] > 1 then
      self:puts("<", self:getId(t), ">")
    end
    local nonSequentialKeys, sequenceLength = getNonSequentialKeys(t)
    local mt = getmetatable(t)
    local toStringResult = getToStringResultSafely(t, mt)
    self:puts("{")
    self:down(function()
      if toStringResult then
        self:puts(" -- ", escape(toStringResult))
        if 1 <= sequenceLength then
          self:tabify()
        end
      end
      local count = 0
      for i = 1, sequenceLength do
        if 0 < count then
          self:puts(",")
        end
        self:puts(" ")
        self:putValue(t[i])
        count = count + 1
      end
      for _, k in ipairs(nonSequentialKeys) do
        if 0 < count then
          self:puts(",")
        end
        self:tabify()
        self:putKey(k)
        self:puts(" = ")
        self:putValue(t[k])
        count = count + 1
      end
      if mt then
        if 0 < count then
          self:puts(",")
        end
        self:tabify()
        self:puts("<metatable> = ")
        self:putValue(mt)
      end
    end)
    if 0 < #nonSequentialKeys or mt then
      self:tabify()
    elseif 0 < sequenceLength then
      self:puts(" ")
    end
    self:puts("}")
  end
end

-- Original source @Inspect.lua, lines 290-302.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect].<upvalue:Inspector_mt>[string:__index][string:putValue]
Inspect.inspect_index_putValue__L290_302 = function(self, v)
  local tv = type(v)
  if tv == "string" then
    self:puts(smartQuote(escape(v)))
  elseif tv == "number" or tv == "boolean" or tv == "nil" then
    self:puts(tostring(v))
  elseif tv == "table" then
    self:putTable(v)
  else
    self:puts("<", tv, " ", self:getId(v), ">")
  end
end

-- Original source @Inspect.lua, lines 306-332.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect][string:inspect]
Inspect.inspect__L306_332 = function(root, options)
  options = options or {}
  local depth = options.depth or math.huge
  local newline = options.newline or "\n"
  local indent = options.indent or "  "
  local process = options.process
  if process then
    root = processRecursive(process, root, {}, {})
  end
  local inspector = setmetatable({
    depth = depth,
    level = 0,
    buffer = {},
    ids = {},
    maxIds = {},
    newline = newline,
    indent = indent,
    tableAppearances = countTableAppearances(root)
  }, Inspector_mt)
  inspector:putValue(root)
  return table.concat(inspector.buffer)
end

-- Original source @Inspect.lua, lines 334-334.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Inspect.Inspect].<metatable>[string:__call]
Inspect.call = function(_, ...)
  return inspect.inspect(...)
end

return Inspect
