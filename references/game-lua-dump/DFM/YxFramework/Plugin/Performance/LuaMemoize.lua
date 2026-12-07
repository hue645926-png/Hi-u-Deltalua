-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Plugin.Performance.LuaMemoize
-- Debug sources: @LuaMemoize.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaMemoize = {}

-- Original source @LuaMemoize.lua, lines 37-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize][string:memoize].<upvalue:is_callable>
LuaMemoize.memoize = function(f)
  local tf = type(f)
  if tf == "function" then
    return true
  end
  if tf == "table" then
    local mt = getmetatable(f)
    return type(mt) == "table" and is_callable(mt.__call)
  end
  return false
end

-- Original source @LuaMemoize.lua, lines 47-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize][string:memoize].<upvalue:cache_get>
LuaMemoize.memoize__L47_54 = function(cache, params)
  local node = cache
  for i = 1, #params do
    node = node.children and node.children[params[i]]
    if not node then
      return nil
    end
  end
  return node.results
end

-- Original source @LuaMemoize.lua, lines 56-66.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize][string:memoize].<upvalue:cache_put>
LuaMemoize.memoize__L56_66 = function(cache, params, results)
  local node = cache
  local param
  for i = 1, #params do
    param = params[i]
    node.children = node.children or {}
    node.children[param] = node.children[param] or {}
    node = node.children[param]
  end
  node.results = results
end

-- Original source @LuaMemoize.lua, lines 70-90.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize][string:memoize]
LuaMemoize.memoize__L70_90 = function(f, cache)
  cache = cache or {}
  if not is_callable(f) then
    error(string.format("Only functions and callable tables are memoizable. Received %s (a %s)", tostring(f), type(f)))
  end
  return function(...)
    local params = {
      ...
    }
    local results = cache_get(cache, params)
    if not results then
      results = {
        f(...)
      }
      cache_put(cache, params, results)
    end
    return unpack(results)
  end
end

-- Original source @LuaMemoize.lua, lines 94-114.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize][string:memoize_fast_no_args]
LuaMemoize.memoize_fast_no_args = function(f, cache, bCheckUD)
  cache = cache or {}
  if not is_callable(f) then
    error(string.format("Only functions and callable tables are memoizable. Received %s (a %s)", tostring(f), type(f)))
  end

  local function accFunc(...)
    local ud = cache[f]
    if not ud or bCheckUD and type(ud) == "userdata" and not isvalid(ud) then
      ud = f(...)
      cache[f] = ud
    end
    return ud
  end

  functionMapping[accFunc] = f
  return accFunc
end

-- Original source @LuaMemoize.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize][string:quick_memoize_no_args]
LuaMemoize.quick_memoize_no_args = function(t, funcName, cache, bCheckUD)
  t[funcName] = memoize.memoize_fast_no_args(t[funcName], cache, bCheckUD)
end

-- Original source @LuaMemoize.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize][string:force_update_memoize_cache]
LuaMemoize.force_update_memoize_cache = function(t, funcName, cache, newValue)
  cache[t[funcName]] = newValue
end

-- Original source @LuaMemoize.lua, lines 124-134.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize][string:restore]
LuaMemoize.restore = function(t, funcName)
  local accFunc = t[funcName]
  if accFunc then
    local originFunc = functionMapping[accFunc]
    if originFunc then
      t[funcName] = originFunc
      functionMapping[accFunc] = nil
    end
  end
end

-- Original source @LuaMemoize.lua, lines 136-136.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaMemoize].<metatable>[string:__call]
LuaMemoize.call = function(_, ...)
  return memoize.memoize(...)
end

return LuaMemoize
