-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CoTaskDemo.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CoTaskDemo = {}

-- Original source @CoTaskDemo.lua, lines 5-12.
-- First live path: PRIMARY._G[string:demo_co_start_coroutine].<upvalue:reload_co_case>
CoTaskDemo.demo_co_start_coroutine = function()
  package.loaded["DFM.YxFramework.Core.CoTask.CoTaskDemoTable"] = nil
  return require("DFM.YxFramework.Core.CoTask.CoTaskDemoTable")
end

-- Original source @CoTaskDemo.lua, lines 14-22.
-- First live path: PRIMARY._G[string:demo_co_start_coroutine]
CoTaskDemo.demo_co_start_coroutine__L14_22 = function(TestCaseName, ...)
  local CoCasesTable = reload_co_case()
  local coFunc = CoCasesTable[TestCaseName]
  if coFunc ~= nil then
    DemoCoTaskManager:StartCoroutine(coFunc, ...)
  else
    print("[Error] No Co Test Case Name Found - ", TestCaseName)
  end
end

-- Original source @CoTaskDemo.lua, lines 24-26.
-- First live path: PRIMARY._G[string:demo_co_stop_all_coroutine]
CoTaskDemo.demo_co_stop_all_coroutine = function()
  DemoCoTaskManager:StopAllCoroutines()
end

-- Original source @CoTaskDemo.lua, lines 28-30.
-- First live path: PRIMARY._G[string:demo_co_stop_coroutine]
CoTaskDemo.demo_co_stop_coroutine = function(coIndex)
  DemoCoTaskManager:StopCoroutine(coIndex)
end

-- Original source @CoTaskDemo.lua, lines 32-47.
-- First live path: PRIMARY._G[string:demo_co_test_result_callback]
CoTaskDemo.demo_co_test_result_callback = function()
  local function resultCallback(result)
    print("demo_co_test_result_callback:resultCallback result = ", result)
  end

  local function CoTest()
    print("demo_co_test_result_callback:CoTest Begin")
    co_yield(CoWaitForSeconds(3))
    print("demo_co_test_result_callback:CoTest End")
    return "hello world"
  end

  local CoIndex = DemoCoTaskManager:StartCoroutine(CoTest)
  DemoCoTaskManager:AddCoroutineResultCallback(CoIndex, resultCallback)
end

-- Original source @CoTaskDemo.lua, lines 49-67.
-- First live path: PRIMARY._G[string:demo_co_test_exception_callback]
CoTaskDemo.demo_co_test_exception_callback = function()
  local function exceptionCallback(ex)
    print("demo_co_test_exception_callback:exceptionCallback exception = ", ex)
  end

  local function CoTest()
    print("demo_co_test_exception_callback:CoTest Begin")
    co_yield(CoWaitForSeconds(3))
    print("demo_co_test_exception_callback:CoTest End")
    return "hello world" + 1
  end

  local function CoTest2()
    co_yield(CoCall(CoTest))
  end

  local CoIndex = DemoCoTaskManager:StartCoroutine(CoTest2)
  DemoCoTaskManager:SetCoroutineExceptionCallback(CoIndex, exceptionCallback)
end

-- Original source @CoTaskDemo.lua, lines 69-71.
-- First live path: PRIMARY._G[string:demo_co_debug_print]
CoTaskDemo.demo_co_debug_print = function()
  DemoCoTaskManager:DebugPrintAllStackTrace()
end

-- Original source @CoTaskDemo.lua, lines 80-82.
-- First live path: PRIMARY._G[string:demo_co_object_test].<upvalue:CoTestCaseObject>[string:Ctor]
CoTaskDemo.demo_co_object_test_Ctor = function(self)
  self._coTaskManager = CoTaskManager:NewIns()
end

-- Original source @CoTaskDemo.lua, lines 84-90.
-- First live path: PRIMARY._G[string:demo_co_object_test].<upvalue:CoTestCaseObject>[string:CoObjectCase1]
CoTaskDemo.demo_co_object_test_CoObjectCase1 = function(self)
  print("CoObjectCase1 - Execution!")
  co_yield(CoWaitForSeconds(1))
  local a = 1
  local b = a.b
  co_yield(CoWaitForSeconds(1))
end

-- Original source @CoTaskDemo.lua, lines 92-111.
-- First live path: PRIMARY._G[string:demo_co_object_test].<upvalue:CoTestCaseObject>[string:CoObjectCase2]
CoTaskDemo.demo_co_object_test_CoObjectCase2 = function(self, index)
  if index == nil then
    print("[Error] CoObjectCase2 index is nil")
    return
  end
  print("CoObjectCase2 - BeginExecution! - ", index)
  co_yield(CoWaitForSeconds(2))
  print("CoObjectCase2 Tick after 2 seconds - ", index)
  co_yield(CoCall(self.CoObjectCase1, self))
  co_yield(CoWaitForSeconds(3))
  print("CoObjectCase2 Tick after 3 seconds - ", index)
  co_yield(CoWaitForSeconds(1))
  print("CoObjectCase2 End Execution after 1 second - ", index)
  return index + 100
end

-- Original source @CoTaskDemo.lua, lines 113-114.
-- First live path: PRIMARY._G[string:demo_co_object_test].<upvalue:CoTestCaseObject>[string:Destroy]
CoTaskDemo.demo_co_object_test_Destroy = function(self)
end

-- Original source @CoTaskDemo.lua, lines 118-123.
-- First live path: PRIMARY._G[string:demo_co_object_test]
CoTaskDemo.demo_co_object_test = function()
  if CoTestCaseInst == nil then
    CoTestCaseInst = CoTestCaseObject:NewIns()
  end
  CoTestCaseInst._coTaskManager:StartCoroutine(CoTestCaseInst.CoObjectCase2, CoTestCaseInst, 10)
end

return CoTaskDemo
