-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark
-- Debug sources: @LuaPerfBenchmark.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaPerfBenchmark = {}

-- Original source @LuaPerfBenchmark.lua, lines 6-8.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestAsyncLoadResources].<upvalue:log>
LuaPerfBenchmark.TestAsyncLoadResources = function(...)
  loginfo("[LuaPerfBenchmark]", ...)
end

-- Original source @LuaPerfBenchmark.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestIndexPerfSplitFrames].<upvalue:plog>
LuaPerfBenchmark.TestIndexPerfSplitFrames = function(...)
  LogUtil.Log(4, ELogLevel.Log, "[LuaPerfBenchmark]", ...)
end

-- Original source @LuaPerfBenchmark.lua, lines 15-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:DifferentCalls]
LuaPerfBenchmark.DifferentCalls = function()
  local num = 100000

  local function fCallback()
  end

  local caller = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local event = LuaEvent:NewIns()
  event:AddListener(fCallback, caller)
  local tEvent = LuaPerfTool.SimpleCounter(num, event.Invoke, event)
  log(string.format("LuaEvent cosume: %f s", tEvent))
  local safeCallback = SafeCallBack(fCallback, caller)
  local tSafeCallback = LuaPerfTool.SimpleCounter(num, safeCallback)
  log(string.format("SafeCallBack cosume: %f s", tSafeCallback))
  local call = fCallback
  local tCall = LuaPerfTool.SimpleCounter(num, call)
  log(string.format("Direct call cosume: %f s", tCall))
end

-- Original source @LuaPerfBenchmark.lua, lines 40-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:LuaCBoundaryCall]
LuaPerfBenchmark.LuaCBoundaryCall = function()
  local num = 1000000
  local itemView = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local fSetVisibility = itemView.SetVisibility
  local visibility = ESlateVisibility.SelfHitTestInvisible
  local tSelfHitTestInvisible = LuaPerfTool.SimpleCounter(num, fSetVisibility, itemView, visibility)
  log(string.format("Call SelfHitTestInvisible cosume: %s ms for %d times, each comsume: %s ms", tSelfHitTestInvisible * 1000, num, tSelfHitTestInvisible * 1000 / num))
  local ULuaPerfTest = import("LuaPerfTest")
  local ufunc = ULuaPerfTest.TestSetVisibility_UserWidget
  local cfunc = ULuaPerfTest.TestRawSetVisibility_UserWidget
  local tufunc = LuaPerfTool.SimpleCounter(num, ufunc, itemView, visibility)
  log(string.format("Call ufunction cosume: %s ms for %d times, each comsume: %s ms", tufunc * 1000, num, tufunc * 1000 / num))
  local tcfunc = LuaPerfTool.SimpleCounter(num, cfunc, itemView.__cppinst, visibility)
  log(string.format("Call cfunction cosume: %s ms for %d times, each comsume: %s ms", tcfunc * 1000, num, tcfunc * 1000 / num))
  local uEmptyFunc = ULuaPerfTest.TestEmptyCall
  local cEmptyFunc = ULuaPerfTest.TestRawEmptyCall

  local function luaEmptyFunc()
  end

  local tuEmptyFunc = LuaPerfTool.SimpleCounter(num, uEmptyFunc)
  log(string.format("Call empty ufunction cosume: %s ms for %d times, each comsume: %s ms", tuEmptyFunc * 1000, num, tuEmptyFunc * 1000 / num))
  local tcEmptyFunc = LuaPerfTool.SimpleCounter(num, cEmptyFunc)
  log(string.format("Call empty cfunction cosume: %s ms for %d times, each comsume: %s ms", tcEmptyFunc * 1000, num, tcEmptyFunc * 1000 / num))
  local tluaEmptyFunc = LuaPerfTool.SimpleCounter(num, luaEmptyFunc)
  log(string.format("Call empty luafunction cosume: %s ms for %d times, each comsume: %s ms", tluaEmptyFunc * 1000, num, tluaEmptyFunc * 1000 / num))
end

-- Original source @LuaPerfBenchmark.lua, lines 82-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestIndexPerf]
LuaPerfBenchmark.TestIndexPerf = function()
  local num = 100000
  local itemView = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local tmp, a, b
  a = os.clock()
  for i = 1, num do
    tmp = itemView.InitComponents
  end
  b = os.clock()
  plog(string.format("rawget cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.IsChildOf
  end
  b = os.clock()
  plog(string.format("super rawget cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.SetVisibility
  end
  b = os.clock()
  plog(string.format("get ufunction cosume: %s ms", (b - a) * 1000))
end

-- Original source @LuaPerfBenchmark.lua, lines 120-171.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestIndexPerfSplitFrames]
LuaPerfBenchmark.TestIndexPerfSplitFrames__L120_171 = function()
  local num = 500000
  local itemView = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local tmp, a, b
  a = os.clock()
  for i = 1, num do
    tmp = itemView.bIsCppObject
  end
  b = os.clock()
  plog(string.format("rawget cosume: %s ms", (b - a) * 1000))
  Timer.DelayCall(0, function()
    a = os.clock()
    for i = 1, num do
      tmp = itemView.IsChildOf
    end
    b = os.clock()
    plog(string.format("lua vtable method cosume: %s ms", (b - a) * 1000))
    Timer.DelayCall(0, function()
      a = os.clock()
      for i = 1, num do
        tmp = itemView.SetVisibility
      end
      b = os.clock()
      plog(string.format("get native function cosume: %s ms", (b - a) * 1000))
      Timer.DelayCall(0, function()
        a = os.clock()
        for i = 1, num do
          tmp = itemView.GetLastDragCurveData
        end
        b = os.clock()
        plog(string.format("get ufunction cosume: %s ms", (b - a) * 1000))
      end)
    end)
  end)
end

-- Original source @LuaPerfBenchmark.lua, lines 174-264.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestRawIndexPref]
LuaPerfBenchmark.TestRawIndexPref = function()
  collectgarbage("stop")
  local num = 100000
  local itemView = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local tmp, a, b
  a = os.clock()
  for i = 1, num do
    tmp = getmetatable(itemView)
  end
  b = os.clock()
  plog(string.format("getmetatable cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.SetVisibility
  end
  b = os.clock()
  plog(string.format("UFunction cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.bHandleClick
  end
  b = os.clock()
  plog(string.format("UProperty cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.Visibility
  end
  b = os.clock()
  plog(string.format("UProperty (already exported) cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.GetWidgetFromName
  end
  b = os.clock()
  plog(string.format("Native function cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.TestExportField
  end
  b = os.clock()
  plog(string.format("Native property cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.aaaaa
  end
  b = os.clock()
  plog(string.format("Nil cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView:GetVisibility()
  end
  b = os.clock()
  plog(string.format("GetVisibility cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView:GetIsVisible()
  end
  b = os.clock()
  plog(string.format("GetIsVisible cosume: %s ms", (b - a) * 1000))
  collectgarbage("restart")
end

-- Original source @LuaPerfBenchmark.lua, lines 266-285.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestStructIndex]
LuaPerfBenchmark.TestStructIndex = function()
  local num = 100000
  local itemView = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local tmp, a, b
  a = os.clock()
  for i = 1, num do
    tmp = itemView.TestColor
  end
  b = os.clock()
  plog(string.format("index TestColor cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView.Visibility
  end
  b = os.clock()
  plog(string.format("index Visibility cosume: %s ms", (b - a) * 1000))
end

-- Original source @LuaPerfBenchmark.lua, lines 287-309.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPropertyCache]
LuaPerfBenchmark.TestPropertyCache = function()
  local num = 100000
  local itemView = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local tmp, a, b
  local ULuaPerfTest = import("LuaPerfTest")
  itemView.get_visibility = ULuaPerfTest.TestRawGetVisibility_UserWidget
  a = os.clock()
  for i = 1, num do
    tmp = itemView.Visibility
  end
  b = os.clock()
  plog(string.format("property (no cache) cosume: %s ms", (b - a) * 1000))
  a = os.clock()
  for i = 1, num do
    tmp = itemView:get_visibility()
  end
  b = os.clock()
  plog(string.format("property (wich getter cache) cosume: %s ms", (b - a) * 1000))
end

-- Original source @LuaPerfBenchmark.lua, lines 311-347.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestObjReuse]
LuaPerfBenchmark.TestObjReuse = function()
  local num = 100000
  local tmp, a, b
  collectgarbage("stop")
  a = os.clock()
  for i = 1, num do
    tmp = LuaObject:NewIns()
    tmp.aaa = 1
    tmp:RemoveAllLuaEvent()
  end
  b = os.clock()
  plog(string.format("Create LuaObject cosume: %s ms", (b - a) * 1000))
  tmp = LuaObject:NewIns()

  function tmp.reset(t)
    t.aaa = 0
  end

  a = os.clock()
  for i = 1, num do
    tmp:reset()
    tmp.aaa = 1
    tmp:RemoveAllLuaEvent()
  end
  b = os.clock()
  plog(string.format("Reuse LuaObject cosume: %s ms", (b - a) * 1000))
  collectgarbage("restart")
end

-- Original source @LuaPerfBenchmark.lua, lines 349-368.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestGC]
LuaPerfBenchmark.TestGC = function()
  local num = 100000
  local tmp, a, b
  collectgarbage("stop")
  for i = 1, num do
    tmp = LuaObject:NewIns()
  end
  collectgarbage("restart")
  a = os.clock()
  collectgarbage("collect")
  collectgarbage("collect")
  b = os.clock()
  plog(string.format("gc cosume: %s ms", (b - a) * 1000))
end

-- Original source @LuaPerfBenchmark.lua, lines 370-376.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:WarehousePerf]
LuaPerfBenchmark.WarehousePerf = function()
  HookLib.StartPerfHook(1)

  local function fCallback()
    HookLib.StopPerfHook()
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseMain, fCallback)
end

-- Original source @LuaPerfBenchmark.lua, lines 378-384.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestUIPerf]
LuaPerfBenchmark.TestUIPerf = function()
  HookLib.StartPerfHook(1)

  local function fCallback()
    HookLib.StopPerfHook()
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.EmptyTestUI, fCallback)
end

-- Original source @LuaPerfBenchmark.lua, lines 392-399.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestRawUIPerf]
LuaPerfBenchmark.TestRawUIPerf = function()
  HookLib.StartPerfHook(1)
  local bpPath = "/Game/BluePrints/UI/UMG/System/PerfTestUI/EmptyTestUI.EmptyTestUI_C"
  local bp = slua.dontCallLoadObject(bpPath)
  local ui = Facade.UIManager:FinalCreateUI(UIName2ID.EmptyTestUI, bp)
  ui:AddToViewport(110)
  HookLib.StopPerfHook()
end

-- Original source @LuaPerfBenchmark.lua, lines 401-413.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestManyUICreation]
LuaPerfBenchmark.TestManyUICreation = function()
  local num = 10
  local bpPath = "/Game/BluePrints/UI/UMG/System/PerfTestUI/EmptyTestUI.EmptyTestUI_C"
  local bp = slua.dontCallLoadObject(bpPath)

  local function fTask(bp)
    local ui = Facade.UIManager:FinalCreateUI(UIName2ID.EmptyTestUI, bp)
    ui:AddToViewport(110)
  end

  local time = LuaPerfTool.SimpleCounter(num, fTask, bp)
  log(string.format("Create %d EmptyTestUI cost %f ms", num, time * 1000))
end

-- Original source @LuaPerfBenchmark.lua, lines 415-418.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:WarehouseForAWhile]
LuaPerfBenchmark.WarehouseForAWhile = function()
  LuaPerfTool.StatAWhile(2)
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseMain)
end

-- Original source @LuaPerfBenchmark.lua, lines 420-425.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:DelayCallPerf]
LuaPerfBenchmark.DelayCallPerf = function()
  local function f()
    LuaGlobalEvents.evtManagerShowTip:Invoke("Hello world.")
  end

  LuaPerfTool.StatTask(Timer.DelayCall, 1, f)
end

-- Original source @LuaPerfBenchmark.lua, lines 428-472.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestReObjectPerf]
LuaPerfBenchmark.TestReObjectPerf = function()
  collectgarbage("stop")
  local num = 1

  local function fTask1(bUsePool)
    local timer = Timer:NewIns(0.01, 1)
    timer:Release()
  end

  local function fTask2(bUsePool)
    local timer = Timer:NewIns(0.01, 1)
    local delegateIns = SafeCallBack(function(...)
    end)
    timer:AddListener(delegateIns, nil)
    timer:Start()
    timer:Release()
  end

  local function fTask3(bUsePool)
    handle = Timer.DelayCall(0.01, function(...)
    end)
    Timer.CancelDelay(handle)
  end

  Timer._config_is_pool_enable = true
  DelegateUtil._is_using_pool = true
  local t11 = LuaPerfTool.SimpleCounter(num, fTask1)
  local t12 = LuaPerfTool.SimpleCounter(num, fTask2)
  local t13 = LuaPerfTool.SimpleCounter(num, fTask3)
  Timer._config_is_pool_enable = false
  DelegateUtil._is_using_pool = false
  local t21 = LuaPerfTool.SimpleCounter(num, fTask1)
  local t22 = LuaPerfTool.SimpleCounter(num, fTask2)
  local t23 = LuaPerfTool.SimpleCounter(num, fTask3)
  log(t11, t21)
  log(t12, t22)
  log(t13, t23)
  collectgarbage("restart")
end

-- Original source @LuaPerfBenchmark.lua, lines 474-492.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:InspectReObjectPerf]
LuaPerfBenchmark.InspectReObjectPerf = function()
  local function fTask1()
    Timer._config_is_pool_enable = true
    
    for i = 1, 10 do
      local timer = Timer:NewIns()
      timer:Release()
    end
  end

  local function fTask2()
    Timer._config_is_pool_enable = false
    for i = 1, 10 do
      local timer = Timer:NewIns()
      timer:Release()
    end
  end

  LuaPerfTool.StatTask(fTask1)
  LuaPerfTool.StatTask(fTask2)
end

-- Original source @LuaPerfBenchmark.lua, lines 497-515.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestEmptyFunctionCall]
LuaPerfBenchmark.TestEmptyFunctionCall = function()
  collectgarbage("stop")
  local num = 1000000
  local ULuaPerfTest = import("LuaPerfTest")
  local func1 = ULuaPerfTest.TestEmptyCall
  local func2 = ULuaPerfTest.TestEmptyCall_CppBinding

  local function func3()
  end

  local t1 = LuaPerfTool.SimpleCounter(num, func1)
  local t2 = LuaPerfTool.SimpleCounter(num, func2)
  local t3 = LuaPerfTool.SimpleCounter(num, func3)
  log(string.format("Call empty ufunction %d times : %f s", num, t1))
  log(string.format("Call empty cfunction %d times : %f s", num, t2))
  log(string.format("Call empty luafunction %d times : %f s", num, t3))
  collectgarbage("restart")
end

-- Original source @LuaPerfBenchmark.lua, lines 517-545.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestEmptyFunctionCallWithSimpleParams]
LuaPerfBenchmark.TestEmptyFunctionCallWithSimpleParams = function()
  collectgarbage("stop")
  local num = 1000000
  local ULuaPerfTest = import("LuaPerfTest")
  local funcName = "TestEmptyCall"
  local suffix = "_MultiParams"
  local n1 = funcName .. suffix
  local n2 = funcName .. suffix .. "_CppBinding"
  local func1 = ULuaPerfTest[n1]
  local func2 = ULuaPerfTest[n2]

  local function func3(...)
  end

  local param1 = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local t1 = LuaPerfTool.SimpleCounter(num, func1, param1, FVector2D(0, 0), "fff", 1, 2)
  local t2 = LuaPerfTool.SimpleCounter(num, func2, param1, FVector2D(0, 0), "fff", 1, 2)
  local t3 = LuaPerfTool.SimpleCounter(num, func3, param1, FVector2D(0, 0), "fff", 1, 2)
  log(string.format("Call empty ufunction with string param %d times : %f s", num, t1))
  log(string.format("Call empty cfunction with string param %d times : %f s", num, t2))
  log(string.format("Call empty luafunction with string param %d times : %f s", num, t3))
  ULuaPerfTest.TestCallInCpp()
  collectgarbage("restart")
end

-- Original source @LuaPerfBenchmark.lua, lines 547-577.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestEmptyCallWithIndexing]
LuaPerfBenchmark.TestEmptyCallWithIndexing = function()
  collectgarbage("stop")
  local num = 1000000
  local ULuaPerfTest = import("LuaPerfTest")
  local param1 = Facade.UIManager:CreateSubUI(UIName2ID.DragItemPreview)
  local param2 = FVector2D(0, 0)
  local param3 = "FFF"
  local param4 = 1
  local param5 = 2
  local t
  local t1 = os.clock()
  for i = 1, num do
    t = ULuaPerfTest.TestEmptyCall
  end
  local t2 = os.clock()
  for i = 1, num do
    t = ULuaPerfTest.TestEmptyCall_MultiParams
  end
  local t3 = os.clock()
  plog(string.format("Call empty ufunction with indexing %d times : %f s", num, t2 - t1))
  plog(string.format("Call empty cfunction with indexing %d times : %f s", num, t3 - t2))
  collectgarbage("restart")
end

-- Original source @LuaPerfBenchmark.lua, lines 579-603.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestClosureCall]
LuaPerfBenchmark.TestClosureCall = function()
  collectgarbage("stop")
  local num = 1000000
  local j = 0

  local function func1()
    j = j + 1
  end

  local function func2(i)
    i = i + 1
  end

  local t1 = LuaPerfTool.SimpleCounter(num, func1)
  local t2 = LuaPerfTool.SimpleCounter(num, func2, 1)
  log(string.format("Call closure function %d times : %f s", num, t1))
  log(string.format("Call normal function %d times : %f s", num, t2))
  collectgarbage("restart")
  local ins = userdata
  ins.RemoveFromParent(ins)
  UIUtil.RemoveFromParent(ins)
end

-- Original source @LuaPerfBenchmark.lua, lines 611-633.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestObjectCreation]
LuaPerfBenchmark.TestObjectCreation = function()
  local num = 100000
  local num2 = 100
  collectgarbage("stop")

  local function func1()
    local obj = LuaObject:NewIns()
  end

  local function func2()
    local obj = LuaUIBaseView:NewIns()
  end

  local function func3()
    Facade.UIManager:CreateSubUI(UIName2ID.IVWarehouseTemplate)
  end

  local t1 = LuaPerfTool.SimpleCounter(num, func1)
  local t2 = LuaPerfTool.SimpleCounter(num, func2)
  local t3 = LuaPerfTool.SimpleCounter(num2, func3)
  plog(string.format("Create %d LuaObject : %f", num, t1))
  plog(string.format("Create %d LuaUIBaseView : %f", num, t2))
  plog(string.format("Create %d IVWarehouseTemplate : %f", num2, t3))
  collectgarbage("restart")
end

-- Original source @LuaPerfBenchmark.lua, lines 636-643.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototype].<upvalue:d>[string:_parentclass][string:_parentclass][string:_parentclass][string:Ctor]
LuaPerfBenchmark.parentclass_parentclass_Ctor = function(self)
  self[1] = 1
  self[2] = 1
  self[3] = 1
  self[4] = 1
  self[5] = 1
  self.a = "a"
end

-- Original source @LuaPerfBenchmark.lua, lines 646-653.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototype].<upvalue:d>[string:_parentclass][string:_parentclass][string:Ctor]
LuaPerfBenchmark.parentclass_parentclass_Ctor__L646_653 = function(self)
  self[6] = 1
  self[7] = 1
  self[8] = 1
  self[9] = 1
  self[10] = 1
  self.b = "b"
end

-- Original source @LuaPerfBenchmark.lua, lines 656-663.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototype].<upvalue:d>[string:_parentclass][string:Ctor]
LuaPerfBenchmark.TestPrototype_parentclass_Ctor = function(self)
  self[11] = 1
  self[12] = 1
  self[13] = 1
  self[14] = 1
  self[15] = 1
  self.c = "c"
end

-- Original source @LuaPerfBenchmark.lua, lines 666-673.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototype].<upvalue:d>[string:Ctor]
LuaPerfBenchmark.TestPrototype_Ctor = function(self)
  self[16] = 1
  self[17] = 1
  self[18] = 1
  self[19] = 1
  self[20] = 1
  self.d = "d"
end

-- Original source @LuaPerfBenchmark.lua, lines 675-722.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototype]
LuaPerfBenchmark.TestPrototype = function()
  local num = 100000

  local function func1()
    local t1 = d:NewIns()
  end

  local function func2()
    local t2 = setmetatable({
      [1] = 1,
      [2] = 1,
      [3] = 1,
      [4] = 1,
      [5] = 1,
      [6] = 1,
      [7] = 1,
      [8] = 1,
      [9] = 1,
      [10] = 1,
      [11] = 1,
      [12] = 1,
      [13] = 1,
      [14] = 1,
      [15] = 1,
      [16] = 1,
      [17] = 1,
      [18] = 1,
      [19] = 1,
      [20] = 1,
      a = "a",
      b = "b",
      c = "c",
      d = "d"
    }, d)
    rawset(t2, "_meta_", d)
    rawset(t2, "_has_destroy_", false)
    rawset(t2, "_cname", d._cname)
  end

  collectgarbage("stop")
  local t1 = LuaPerfTool.SimpleCounter(num, func1)
  local t2 = LuaPerfTool.SimpleCounter(num, func2)
  plog(string.format("[Old] Create obj : %f", t1))
  plog(string.format("[New] Create obj : %f", t2))
  collectgarbage("restart")
  collectgarbage("collect")
  collectgarbage("collect")
end

-- Original source @LuaPerfBenchmark.lua, lines 724-774.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:CreateLuaUIBaseViewPrototype]
LuaPerfBenchmark.CreateLuaUIBaseViewPrototype = function()
  local t2 = setmetatable({
    _meta_ = LuaUIBaseView,
    _has_destroy_ = false,
    _is_enable_ = true,
    _event_handle_map_ = setmetatable({}, weakmeta),
    bIsCppObject = true,
    _bIgnoreWorldForceGc = false,
    bIsUIWidgetBase = false,
    _bActive = true,
    lifeAnimHandle = nil,
    _bInLayer = false,
    _curUIState = LuaUIBaseView.EUIState.Init,
    _bFirstOpen = true,
    _shouldRecoveryVisibility = true,
    _recoveryForShowVisibility = nil,
    _recoveryForHideVisibility = nil
  }, LuaUIBaseView)
  t2._cname = "Something"
  if t2:GetIsPoolManaged() then
  end
  if MemTool and MemTool.CppObj_TrackWeak then
    table.insert(MemTool.CppObj_TrackWeak, t2)
  end
  Facade.UIManager:CacheUIForCurrentFrame(t2)
  return t2
end

-- Original source @LuaPerfBenchmark.lua, lines 776-796.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototype_LuaUIBaseView]
LuaPerfBenchmark.TestPrototype_LuaUIBaseView = function()
  local num = 100000

  local function func1()
    local obj = LuaUIBaseView:NewIns()
  end

  local function func2()
    local obj = LuaPerfBenchmark.CreateLuaUIBaseViewPrototype()
  end

  collectgarbage("stop")
  local t1 = LuaPerfTool.SimpleCounter(num, func1)
  local t2 = LuaPerfTool.SimpleCounter(num, func2)
  plog(string.format("[Old] Create LuaUIBaseView : %f", t1))
  plog(string.format("[New] Create LuaUIBaseView : %f", t2))
  collectgarbage("restart")
  collectgarbage("collect")
  collectgarbage("collect")
end

-- Original source @LuaPerfBenchmark.lua, lines 801-813.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototypePerfForUI].<upvalue:ctor_recursively>
LuaPerfBenchmark.TestPrototypePerfForUI = function(theclass, stop, ins, ...)
  if theclass == nil or theclass == stop then
    return
  end
  local super = theclass:Super()
  if super then
    ctor_recursively(super, stop, ins, ...)
  end
  local Ctor = rawget(theclass, ctorStr)
  if Ctor then
    Ctor(ins, ...)
  end
end

-- Original source @LuaPerfBenchmark.lua, lines 816-834.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototypePerfForUI].<upvalue:checkLuaInject>
LuaPerfBenchmark.TestPrototypePerfForUI__L816_834 = function(t)
  local super = t:Class()
  local hasImpl = rawget(super, "_hasImpl")
  if hasImpl == nil then
    hasImpl = false
    local start_with = string.starts_with
    for k, v in pairs(super) do
      if not hasImpl and type(v) == "function" and start_with(k, "Imp_") then
        hasImpl = true
      end
    end
    rawset(super, "_hasImpl", hasImpl)
  end
  if hasImpl then
    t:InjectLua()
  end
end

-- Original source @LuaPerfBenchmark.lua, lines 836-895.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestPrototypePerfForUI]
LuaPerfBenchmark.TestPrototypePerfForUI__L836_895 = function(self)
  collectgarbage("stop")
  local cls = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate")

  local function func1()
    local ui = Facade.UIManager:CreateSubUI(UIName2ID.IVWarehouseTemplate)
  end

  cls.NewIns = LuaUIBaseView.NewIns
  cls.NewOnCallFromCpp = LuaUIBaseView.NewOnCallFromCpp
  cls.NewOn = LuaUIBaseView.NewOn
  func1()

  local function func2()
    local ui = Facade.UIManager:CreateSubUI(UIName2ID.IVWarehouseTemplate)
  end

  function cls:NewIns(...)
    local ins = LuaPerfBenchmark.CreateLuaUIBaseViewPrototype()
    rawset(ins, "_meta_", self)
    ctor_recursively(self, LuaUIBaseView, ins, ...)
    return ins
  end

  function cls:NewOnCallFromCpp(inscpp, ...)
    local ins = LuaPerfBenchmark.CreateLuaUIBaseViewPrototype()
    rawset(ins, "_meta_", self)
    rawset(ins, _cppinstance_str, inscpp)
    if self:ShouldAutoCheckLuaInject() then
      checkLuaInject(ins)
    end
    ctor_recursively(self, LuaUIBaseView, ins, ...)
    return ins
  end

  function cls:NewOn(inscpp, ...)
    local ins = LuaPerfBenchmark.CreateLuaUIBaseViewPrototype()
    rawset(ins, "_meta_", self)
    rawset(ins, _cppinstance_str, inscpp)
    if inscpp then
      FLuaSimpleBind.DynamicBindByTable(ins, inscpp, false)
    end
    if self:ShouldAutoCheckLuaInject() then
      checkLuaInject(ins)
    end
    ctor_recursively(self, LuaUIBaseView, ins, ...)
    return ins
  end

  func2()
end

-- Original source @LuaPerfBenchmark.lua, lines 900-925.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestUDGet]
LuaPerfBenchmark.TestUDGet = function()
  CycleCounterLib.Create("t1")
  CycleCounterLib.Create("t2")
  CycleCounterLib.Create("t3")
  local InGameController = require("DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController")
  local self = InGameController:Get()
  local foo = self.GetGPCharacter
  local foo_faster = memoize.memoize_fast_no_args(foo, {}, true)
  local foo_fastest = memoize.memoize_fast_no_args(foo, {}, false)
  local num = 10000
  local t1 = LuaPerfTool.SimpleCounter(num, foo, self)
  local t2 = LuaPerfTool.SimpleCounter(num, foo_faster, self)
  local t3 = LuaPerfTool.SimpleCounter(num, foo_fastest, self)
  log(string.format("Call GetGPCharacter %d times : %f s", num, t1))
  log(string.format("Call Cached GetGPCharacter %d times : %f s", num, t2))
  log(string.format("Call Cached GetGPCharacter (Don't CheckUD) %d times : %f s", num, t3))
end

-- Original source @LuaPerfBenchmark.lua, lines 927-943.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark][string:TestAsyncLoadResources]
LuaPerfBenchmark.TestAsyncLoadResources__L927_943 = function()
  local testPathFmt = "/Game/UI/UIAtlas/FrontEnd/F_Common/F_Common/BakedSprite/F_Common_WeaponPart_Icon_0%d.F_Common_WeaponPart_Icon_0%d"
  local num = 10

  local function fCallback()
  end

  local count = 0

  local function foo()
    count = count + 1
    local path = string.format(testPathFmt, count, count)
    Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, path, fCallback)
  end

  local t = LuaPerfTool.SimpleCounter(num, foo)
  log(string.format("TestAsyncLoadResources %d times : %f ms", num, t * 1000))
end

return LuaPerfBenchmark
