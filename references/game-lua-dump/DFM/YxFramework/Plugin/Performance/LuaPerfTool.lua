-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Plugin.Performance.LuaPerfTool
-- Debug sources: @LuaPerfTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaPerfTool = {}

-- Original source @LuaPerfTool.lua, lines 37-37.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:SetSampleSpecificPoints].<upvalue:fEmptyFunc>
LuaPerfTool.SetSampleSpecificPoints = function()
end

-- Original source @LuaPerfTool.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:AddObjFuncCache]
LuaPerfTool.AddObjFuncCache = function(obj, ...)
  local keys = {
    ...
  }
  local class = obj:Class()
  for i, key in ipairs(keys) do
    rawset(obj, key, class[key])
  end
end

-- Original source @LuaPerfTool.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:ShouldSampleSpecificPoints]
LuaPerfTool.ShouldSampleSpecificPoints = function()
  return bSampleSpecificPoints
end

-- Original source @LuaPerfTool.lua, lines 51-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:SetSampleSpecificPoints]
LuaPerfTool.SetSampleSpecificPoints__L51_61 = function(bSet)
  bSampleSpecificPoints = bSet
  if bSet then
    CycleCounterLib.Start = fStartCycleCounter
    CycleCounterLib.Stop = fStopCycleCounter
  else
    CycleCounterLib.Start = fEmptyFunc
    CycleCounterLib.Stop = fEmptyFunc
  end
end

-- Original source @LuaPerfTool.lua, lines 63-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:StopLuaSample].<upvalue:executeCommand>
LuaPerfTool.StopLuaSample = function(command)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), command, nil)
end

-- Original source @LuaPerfTool.lua, lines 76-82.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:EnablePerfMode]
LuaPerfTool.EnablePerfMode = function(bEnable)
  updateErrorHandleCache()
  VersionUtil.ForceEnablePerformanceMode(bEnable)
  ToggleLuaDebugTraceback(not bEnable)
end

-- Original source @LuaPerfTool.lua, lines 87-96.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:SimpleCounter]
LuaPerfTool.SimpleCounter = function(num, callback, ...)
  local t1 = getPlatformTimeSecond()
  for i = 1, num do
    callback(...)
  end
  local t2 = getPlatformTimeSecond()
  return t2 - t1
end

-- Original source @LuaPerfTool.lua, lines 100-106.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:StatTask]
LuaPerfTool.StatTask = function(func, ...)
  assert(type(func) == "function")
  HookLib.StartPerfHook(1)
  func(...)
  HookLib.StopPerfHook()
end

-- Original source @LuaPerfTool.lua, lines 110-116.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:StatAWhile]
LuaPerfTool.StatAWhile = function(time)
  HookLib.StartPerfHook(1)
  Timer.DelayCall(time, function()
    HookLib.StopPerfHook()
  end)
end

-- Original source @LuaPerfTool.lua, lines 118-122.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:StatGC]
LuaPerfTool.StatGC = function()
  HookLib.StartPerfHook(1)
  collectgarbage("collect")
  HookLib.StopPerfHook()
end

-- Original source @LuaPerfTool.lua, lines 124-132.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:SampleAWhile]
LuaPerfTool.SampleAWhile = function(time)
  executeCommand("stat StartFile")
  HookLib.StartPerfHook(1)
  Timer.DelayCall(time, function()
    HookLib.StopPerfHook()
    executeCommand("stat StopFile")
  end)
end

-- Original source @LuaPerfTool.lua, lines 134-159.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:StartLuaSample]
LuaPerfTool.StartLuaSample = function(bUseLuaSymbol)
  if bUseLuaSymbol then
    LuaSymbolTool.EnableLuaSymbol()
  else
    HookLib.StartPerfHook()
  end
  collectgarbage("stop")
  toggleLuaLog(false)
  executeCommand("r.LogVerbosity 0")
  executeCommand("slua.StartCollectUFuncCallData")
  toggleRecords(true)
  LuaPerfTool.SetSampleSpecificPoints(true)
  executeCommand("stat StartFile")
end

-- Original source @LuaPerfTool.lua, lines 161-190.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:StopLuaSample]
LuaPerfTool.StopLuaSample__L161_190 = function(bUseLuaSymbol)
  if bUseLuaSymbol then
  else
    HookLib.StopPerfHook()
  end
  collectgarbage("restart")
  toggleLuaLog(true)
  executeCommand("r.LogVerbosity 9")
  executeCommand("slua.StopCollectUFuncCallData")
  slua.dumpUFuncRecord()
  toggleRecords(false)
  dumpRecords()
  clearRecords()
  LuaPerfTool.SetSampleSpecificPoints(false)
  executeCommand("stat StopFile")
end

-- Original source @LuaPerfTool.lua, lines 192-250.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfTool][string:SluaTestCase]
LuaPerfTool.SluaTestCase = function()
  local SluaTestCase = import("SluaTestCase")
  local t = SluaTestCase()
  local f1 = t.EmptyFunc
  local TestCount = 1000000
  local start = os.clock()
  for i = 1, TestCount do
    f1(t)
  end
  print("1m call EmptyFunc, take time", os.clock() - start)
  local start = os.clock()
  for i = 1, TestCount do
    t:ReturnInt()
  end
  print("1m call ReturnInt, take time", os.clock() - start)
  local start = os.clock()
  for i = 1, TestCount do
    t:ReturnIntWithInt(i)
  end
  print("1m call ReturnIntWithInt, take time", os.clock() - start)
  local start = os.clock()
  for i = 1, TestCount do
    t:FuncWithStr("hello world")
  end
  print("1m call FuncWithStr, take time", os.clock() - start)
  local t = PerfTest(0)
  local f2 = t.EmptyFunc
  local start = os.clock()
  for i = 1, TestCount do
    f2(t)
  end
  print("1m call EmptyFunc(cppbinding), take time", os.clock() - start)
  local start = os.clock()
  for i = 1, TestCount do
    t:ReturnInt()
  end
  print("1m call ReturnInt(cppbinding), take time", os.clock() - start)
  local start = os.clock()
  for i = 1, TestCount do
    t:ReturnIntWithInt(i)
  end
  print("1m call ReturnIntWithInt(cppbinding), take time", os.clock() - start)
  local start = os.clock()
  for i = 1, TestCount do
    t:FuncWithStr("hello world")
  end
  print("1m call FuncWithStr(cppbinding), take time", os.clock() - start)
end

return LuaPerfTool
