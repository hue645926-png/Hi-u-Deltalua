-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Plugin.Performance.LuaSymbolTool
-- Debug sources: @LuaSymbolTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaSymbolTool = {}

-- Original source @LuaSymbolTool.lua, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:TestFTBenchmark].<upvalue:log>
LuaSymbolTool.TestFTBenchmark = function(...)
  loginfo("[LuaSymbolTool]", ...)
end

-- Original source @LuaSymbolTool.lua, lines 75-102.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:AddSymbolsGlobal].<upvalue:get_process_function>.<upvalue:ft_process_cls>
LuaSymbolTool.AddSymbolsGlobal = function(name, cls)
  if rawget(cls, "__ft") then
    return EProcessResult.HasProcessed
  end
  local super = rawget(cls, "_parentclass")
  if super and super ~= cls and super ~= LuaSingleton and not rawget(super, "__ft") then
    return EProcessResult.WaitForParent
  end
  if type(cls) ~= "table" then
    return EProcessResult.ShouldSkip
  end
  local creator = ULuaFunctionForward[name]
  if not creator then
    return EProcessResult.ShouldSkip
  end
  for k, v in pairs(cls) do
    if type(v) == "function" and not fIsCFunction(v) then
      local map = mapping[v]
      if map then
        cls[k] = map
      else
        map = creator(v)
        cls[k] = map
        mapping[v] = map
      end
    end
  end
  rawset(cls, "__ft", true)
  return EProcessResult.Success
end

-- Original source @LuaSymbolTool.lua, lines 104-145.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:AddSymbolsGlobal].<upvalue:ft_travel_G>
LuaSymbolTool.AddSymbolsGlobal__L104_145 = function()
  local visited = {}

  local function f(t)
    if type(t) ~= "function" and type(t) ~= "table" or visited[t] or protection[t] then
      return
    end
    visited[t] = true
    if type(t) == "table" then
      local changeIndexs = {}
      if t ~= nil then
        for k, v in pairs(t) do
          f(k)
          f(v)
          if type(v) == "function" then
            local map = mapping[v]
            if map then
              t[k] = map
            end
          end
        end
      end
    elseif type(t) == "function" then
      local bIsCFunction = fIsCFunction(t)
      for i = 1, math.huge do
        local k, v = debug.getupvalue(t, i)
        if not k then
          break
        end
        f(k)
        f(v)
        if type(v) == "function" and not bIsCFunction then
          local map = mapping[v]
          if map then
            debug.setupvalue(t, i, map)
          end
        end
      end
    end
  end

  f(_G)
  local registryTable = debug.getregistry()
  f(registryTable)
end

-- Original source @LuaSymbolTool.lua, lines 147-195.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:AddSymbolsGlobal].<upvalue:get_process_function>.<upvalue:ft_process_cls_methods>
LuaSymbolTool.AddSymbolsGlobal__L147_195 = function(name, cls)
  if rawget(cls, "__ft") then
    return EProcessResult.HasProcessed
  end
  local super = rawget(cls, "_parentclass")
  if super and super ~= cls and not rawget(super, "__ft") then
    return EProcessResult.WaitForParent
  end
  rawset(cls, "__ft", true)
  if type(cls) ~= "table" then
    return EProcessResult.ShouldSkip
  end
  if rawget(cls, "__ismeta") then
    cls._ctor_list = nil
    gMapCls2DestroyFuncs[cls] = nil
  end
  for k, v in pairs(cls) do
    if type(v) == "function" and not fIsCFunction(v) then
      local map = mapping[v]
      if map then
        cls[k] = map
      else
        local creator = ULuaFunctionForward.TryFindCreatorForMethod(name, k)
        if creator then
          map = creator(v)
        else
          local statName = string.format("LUASYMBOL_%s_%s", name, k)
          map = ULuaFunctionForward.GetStatWrapFunction(statName, v)
          log(string.format("Function doesn't have exported symbol, cls = %s, function = %s, use auto stat wrap", name, k))
        end
        cls[k] = map
        mapping[v] = map
      end
    end
  end
  if rawget(cls, "__ismeta") then
    get_ctor_list(cls)
    get_destroy_list(cls)
  end
  return EProcessResult.Success
end

-- Original source @LuaSymbolTool.lua, lines 197-205.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:AddSymbolsGlobal].<upvalue:get_process_function>
LuaSymbolTool.AddSymbolsGlobal__L197_205 = function()
  if level == 1 then
    return ft_process_cls
  elseif level == 2 then
    return ft_process_cls_methods
  end
  return nil
end

-- Original source @LuaSymbolTool.lua, lines 207-232.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:AddSymbolsGlobal].<upvalue:ft_override_require>
LuaSymbolTool.AddSymbolsGlobal__L207_232 = function()
  local fOldRequire = require

  function require(modname)
    local result = package.loaded[modname]
    if result then
      return result
    end
    local filename = modname:match("[^%.]+$")
    local creator = ULuaFunctionForward.TryFindCreatorForMethod(filename, "require")
    local fWrapRequire = fOldRequire
    if creator then
      fWrapRequire = creator(fOldRequire)
    end
    local cls = fWrapRequire(modname)
    if type(cls) ~= "table" then
      return cls
    end
    if rawget(cls, "__ft") then
      return cls
    end
    local result = get_process_function()(filename, cls)
    log("ft_override_require", filename, result)
    return cls
  end

  local creator = ULuaFunctionForward.TryFindCreatorForMethod("Lua", "require")
  if creator then
    require = creator(require)
  end
end

-- Original source @LuaSymbolTool.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:EnableLuaSymbol]
LuaSymbolTool.EnableLuaSymbol = function()
  LuaSymbolTool.AddSymbolsGlobal()
end

-- Original source @LuaSymbolTool.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:IsLuaSymbolOn]
LuaSymbolTool.IsLuaSymbolOn = function()
  return bLuaSymbolOn
end

-- Original source @LuaSymbolTool.lua, lines 244-315.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:AddSymbolsGlobal]
LuaSymbolTool.AddSymbolsGlobal__L244_315 = function()
  if bLuaSymbolOn then
    LuaGlobalEvents.evtServerShowTip:Invoke("lua符号已启用")
    return
  end
  bLuaSymbolOn = true
  slua.console("r.LuaDataTableCheckLargeIteration 0")
  local list = {}
  local extras = {}
  for path, cls in pairs(package.loaded) do
    if type(cls) == "table" and not filters[path] then
      list[cls] = path
    end
  end
  list[_G] = "Global"
  for cls, path in pairs(list) do
    local super = rawget(cls, "_parentclass")
    if super and not list[super] and not extras[super] then
      log("extras", super._cname)
      extras[super] = true
    end
  end
  local i = 0
  local totalNums = table.nums(list)
  while 0 < table.nums(list) do
    for cls, path in pairs(list) do
      local filename
      if path == "Global" then
        filename = "Global"
      else
        filename = path:match("[^%.]+$")
      end
      if get_process_function()(filename, cls) ~= EProcessResult.WaitForParent then
        list[cls] = nil
      end
    end
    for cls, _ in pairs(extras) do
      if get_process_function()("Default", cls) ~= EProcessResult.WaitForParent then
        extras[cls] = nil
      end
    end
    i = i + 1
    assert(i < 100, "Dead loop trigger")
  end
  ft_override_require()
  ft_travel_G()
  ULuautils.MarkLuaSymbolOn()
  slua.console("r.LuaDataTableCheckLargeIteration 1")
  log(string.format("LuaSymbolTool.AddSymbolsGlobal num=%d", totalNums))
  LuaGlobalEvents.evtServerShowTip:Invoke(string.format("lua符号替换成功，总计%d个文件", totalNums))
end

-- Original source @LuaSymbolTool.lua, lines 373-386.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:TestFT]
LuaSymbolTool.TestFT = function()
  local d = 1

  local function foo(a, b, c)
    log("gTestFunctionTransfer", a, b, c, d, e)
    return c, b, a
  end

  local a, b, c = 1, "Hello World", GetWorld()
  log(foo(a, b, c))
  local fooWrap = ULuaDebugUtil.TestCreateLuaFunctionForward(foo)
  log(fooWrap(a, b, c))
  ULuaFunctionForward.Test_Function_Transfer_Create()
end

-- Original source @LuaSymbolTool.lua, lines 388-400.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:TestFTStack]
LuaSymbolTool.TestFTStack = function()
  local function foo1()
    ULuautils.TestEnsureFailed()
  end

  local function foo2(f)
    f()
  end

  foo1 = __ft_custom(foo1, 1)
  foo2 = __ft_custom(foo2, 2)
  foo2(foo1)
end

-- Original source @LuaSymbolTool.lua, lines 404-428.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaSymbolTool][string:TestFTBenchmark]
LuaSymbolTool.TestFTBenchmark__L404_428 = function()
  local a, b, c = 1, "Hello world", GetWorld()
  local bEmptyFunction = false
  local foo
  if bEmptyFunction then
    function foo()
      return c, b, a
    end
  else
    function foo()
      for i = 1, 10 do
        a = a + 1
      end
      return c, b, a
    end
  end
  local num = 1000000
  local t1 = LuaPerfTool.SimpleCounter(num, foo)
  foo = __ft_custom(foo, 3)
  local t2 = LuaPerfTool.SimpleCounter(num, foo)
  log(string.format("gTestFTBenchmark num = %d, t1 = %f, t2 = %f", num, t1, t2))
end

return LuaSymbolTool
