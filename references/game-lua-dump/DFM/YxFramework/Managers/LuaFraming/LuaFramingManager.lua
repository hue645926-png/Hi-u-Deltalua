-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaFraming.LuaFramingManager
-- Debug sources: @LuaFramingManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaFramingManager = {}

-- Original source @LuaFramingManager.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:_ExecuteTask].<upvalue:safeUnpack>
LuaFramingManager.ExecuteTask = function(t)
  if t then
    return unpack(t)
  end
end

-- Original source @LuaFramingManager.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:LateUpdate].<upvalue:log>
LuaFramingManager.LateUpdate = function(...)
  loginfo(string.format("LuaFramingManager[FrameCount=%d]", __frameCount), ...)
end

-- Original source @LuaFramingManager.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:FlushByTaskId].<upvalue:logw>
LuaFramingManager.FlushByTaskId = function(...)
  logwarning(string.format("LuaFramingManager[FrameCount=%d]", __frameCount), ...)
end

-- Original source @LuaFramingManager.lua, lines 79-82.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:ObtainTask].<upvalue:genTaskId>
LuaFramingManager.ObtainTask = function()
  global_task_id = global_task_id + 1
  return global_task_id
end

-- Original source @LuaFramingManager.lua, lines 84-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:_ExecuteTask].<upvalue:fCheckCallerValid>
LuaFramingManager.ExecuteTask__L84_100 = function(caller)
  if type(caller) == "table" then
    local hasDestroy = rawget(caller, "_has_destroy_")
    if hasDestroy == true then
      return false
    end
    local cppinst = rawget(caller, "__cppinst")
    if cppinst and not isvalid(cppinst) then
      return false
    end
    return true
  end
  return false
end

-- Original source @LuaFramingManager.lua, lines 122-134.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:Ctor]
LuaFramingManager.Ctor = function(self)
  self.bUpdating = false
  self.bManualyControlled = false
  self.currentExecutingTaskId = 0
  lfm = self
  slua.setPostTickFunction(fPostTickLuaFramingManager)
  self:ResetFrameBudget()
  self:InitTasks()
  Facade.UIManager.Events.evtStackUIChanged:AddListener(self.OnStackUIChanged, self)
end

-- Original source @LuaFramingManager.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:Destroy]
LuaFramingManager.Destroy = function(self)
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(self.OnStackUIChanged, self)
end

-- Original source @LuaFramingManager.lua, lines 143-161.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:SelfUpdateFrameBudget]
LuaFramingManager.SelfUpdateFrameBudget = function(self)
  if self.bManualyControlled then
    log("SelfUpdateFrameBudget ignored due to manualy controlled.")
    return
  end
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  local stackUICount = Facade.UIManager:GetStackUICount()
  if gameFlowType == EGameFlowStageType.Game then
    if 0 < stackUICount then
      self:UpdateFrameBudgetByCfg(EFrameBudgetConfig.Game_StackUI)
    else
      self:UpdateFrameBudgetByCfg(EFrameBudgetConfig.Game)
    end
  else
    self:UpdateFrameBudgetByCfg(EFrameBudgetConfig.FrontEnd)
  end
end

-- Original source @LuaFramingManager.lua, lines 163-171.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:UpdateFrameBudgetByCfg]
LuaFramingManager.UpdateFrameBudgetByCfg = function(self, cfg, bManualyControlled)
  if bManualyControlled ~= nil then
    self.bManualyControlled = bManualyControlled
  end
  local budget = cfg.Budget
  local reason = cfg.Reason
  self:UpdateFrameBudget(budget, reason)
end

-- Original source @LuaFramingManager.lua, lines 173-178.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:UpdateFrameBudget]
LuaFramingManager.UpdateFrameBudget = function(self, budget, reason)
  log("UpdateFrameBudget", budget, reason)
  self.currentFrameBudget = budget
  self.currentFrameBudgetReason = reason
end

-- Original source @LuaFramingManager.lua, lines 180-183.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:ResetFrameBudget]
LuaFramingManager.ResetFrameBudget = function(self)
  self.bManualyControlled = false
  self:SelfUpdateFrameBudget()
end

-- Original source @LuaFramingManager.lua, lines 188-203.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:InitTasks]
LuaFramingManager.InitTasks = function(self)
  self.totalTaskCount = 0
  self.id2task = {}
  self.delayAddTasks = deque.new()
  self.tasksOfPriority = {
    [EFrameTaskPriority.Low] = deque.new(),
    [EFrameTaskPriority.Default] = deque.new(),
    [EFrameTaskPriority.Medium] = deque.new(),
    [EFrameTaskPriority.High] = deque.new(),
    [EFrameTaskPriority.SuperHigh] = deque.new()
  }
  self.taskPool = {}
end

-- Original source @LuaFramingManager.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:OnStackUIChanged]
LuaFramingManager.OnStackUIChanged = function(self)
  self:SelfUpdateFrameBudget()
end

-- Original source @LuaFramingManager.lua, lines 209-212.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:OnGameFlowChangeEnter]
LuaFramingManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  self:SelfUpdateFrameBudget()
  self:CheckEnableTick(true)
end

-- Original source @LuaFramingManager.lua, lines 214-217.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:OnGameFlowChangeLeave]
LuaFramingManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:InitTasks()
end

-- Original source @LuaFramingManager.lua, lines 220-229.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:AddTaskInternal]
LuaFramingManager.AddTaskInternal = function(self, newTask)
  self.tasksOfPriority[newTask[5]]:push_right(newTask)
  self.id2task[newTask[6]] = newTask
  if self.totalTaskCount == 0 then
    self:_EnableTick(true)
  end
  self.totalTaskCount = self.totalTaskCount + 1
end

-- Original source @LuaFramingManager.lua, lines 231-245.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:DirectCallFrameTask]
LuaFramingManager.DirectCallFrameTask = function(self, fTaskCallback, caller, param, maxWaitingFrame, priority)
  if USE_SAFE_CALL then
    if caller then
      trycall(fTaskCallback, caller, safeUnpack(param))
    else
      trycall(fTaskCallback, safeUnpack(param))
    end
  elseif caller then
    fTaskCallback(caller, safeUnpack(param))
  else
    fTaskCallback(safeUnpack(param))
  end
end

-- Original source @LuaFramingManager.lua, lines 247-297.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:RegisterFrameTask]
LuaFramingManager.RegisterFrameTask = function(self, fTaskCallback, caller, param, maxWaitingFrame, priority)
  local bShouldFraming = ENABLE_FRAMING
  if CHECK_SHOULD_FRAMING and bShouldFraming then
    local fShouldFraming = caller and caller.ShouldFraming
    if fShouldFraming and not fShouldFraming(caller) then
      bShouldFraming = false
    end
  end
  if not bShouldFraming then
    self:DirectCallFrameTask(fTaskCallback, caller, param, maxWaitingFrame, priority)
    return
  end
  caller = setdefault(caller, DEFAULT_CALLER)
  maxWaitingFrame = setdefault(maxWaitingFrame, DEFAULT_WAITING_FRAME)
  priority = setdefault(priority, DEFAULT_PRIORITY)
  local newTask = self:ObtainTask()
  newTask[1] = fTaskCallback
  newTask[2] = caller
  newTask[3] = param
  newTask[4] = maxWaitingFrame
  newTask[5] = priority
  if PRINT_DEBUG_MSG then
    local debugInfo = debug.getinfo(fTaskCallback)
    local shortSrc = string.match(debugInfo.short_src, ".*/(.*)") or "None"
    local callerName = caller._cname or "Default"
    newTask[7] = string.format("[FrameTask(caller=%s)] %s:%d", callerName, shortSrc, debugInfo.linedefined)
    log(string.format("RegisterFrameTask %s", newTask[7]))
  else
    newTask[7] = caller._cname
  end
  if self.bUpdating then
    self.delayAddTasks:push_right(newTask)
  else
    self:AddTaskInternal(newTask)
  end
  return newTask[6]
end

-- Original source @LuaFramingManager.lua, lines 299-304.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:RegisterFrameMultiTask]
LuaFramingManager.RegisterFrameMultiTask = function(self, fTaskCallback, caller, param, maxWaitingFrame, priority)
  local taskId = self:RegisterFrameTask(fTaskCallback, caller, param, maxWaitingFrame, priority)
  local task = self:GetFrameTask(taskId)
  task[9] = true
  return taskId
end

-- Original source @LuaFramingManager.lua, lines 306-323.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:FlushAll]
LuaFramingManager.FlushAll = function(self)
  local currentExecutingTaskId = self.currentExecutingTaskId
  local a = getPlatformTimeSecond()
  for i = 1, #order_priorities do
    local tasks = self.tasksOfPriority[order_priorities[i]]
    for task in tasks:iter_left() do
      if task[6] ~= currentExecutingTaskId then
        self:_ExecuteTask(task, true)
      end
    end
  end
  local b = getPlatformTimeSecond()
  if PRINT_DEBUG_MSG then
    log(string.format("FlushAll cost=%f", (b - a) * 1000))
  end
end

-- Original source @LuaFramingManager.lua, lines 325-339.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:FlushOne]
LuaFramingManager.FlushOne = function(self, caller)
  local currentExecutingTaskId = self.currentExecutingTaskId
  for i = 1, #order_priorities do
    local tasks = self.tasksOfPriority[order_priorities[i]]
    for task in tasks:iter_left() do
      if task[2] == caller and task[6] ~= currentExecutingTaskId then
        self:_ExecuteTask(task, true)
        return
      end
    end
  end
end

-- Original source @LuaFramingManager.lua, lines 341-348.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:FlushByTaskId]
LuaFramingManager.FlushByTaskId__L341_348 = function(self, id)
  local task = self:GetFrameTask(id)
  if task then
    self:_ExecuteTask(task, true)
  else
    logw("LuaFramingManager:FlushByTaskId id not found", id)
  end
end

-- Original source @LuaFramingManager.lua, lines 350-365.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:CancelAllFrameTasks]
LuaFramingManager.CancelAllFrameTasks = function(self, caller)
  for i = 1, #order_priorities do
    local tasks = self.tasksOfPriority[order_priorities[i]]
    for task in tasks:iter_left() do
      if task[2] == caller then
        task[8] = true
      end
    end
  end
  for task in self.delayAddTasks:iter_right() do
    if task[2] == caller then
      task[8] = true
    end
  end
end

-- Original source @LuaFramingManager.lua, lines 367-378.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:CancelFrameTask]
LuaFramingManager.CancelFrameTask = function(self, id)
  local task = self.id2task[id]
  if task then
    task[8] = true
  end
  for task in self.delayAddTasks:iter_right() do
    if task[6] == id then
      task[8] = true
    end
  end
end

-- Original source @LuaFramingManager.lua, lines 380-390.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:GetFrameTask]
LuaFramingManager.GetFrameTask = function(self, id)
  local task = self.id2task[id]
  if task == nil then
    return nil
  end
  if task[6] ~= id then
    logw("LuaFramingManager:GetFrameTask found task but not match", id, task[6])
    return nil
  end
  return task
end

-- Original source @LuaFramingManager.lua, lines 392-473.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:LateUpdate]
LuaFramingManager.LateUpdate__L392_473 = function(self, delta)
  if self.totalTaskCount == 0 then
    return
  end
  local start = os.clock()
  local budgetCount = getCostThisFrame() * 1000
  local currentFrame = LuaTickController:Get():GetFrameIndex()
  __frameCount = currentFrame
  local bReachFrameBudget = 0 >= self.currentFrameBudget - budgetCount
  if PRINT_DEBUG_MSG then
    log(string.format("Current lua cost = %f, budget = %f, available cost for this frame = %f", budgetCount, self.currentFrameBudget, self.currentFrameBudget - budgetCount))
  end
  if bReachFrameBudget then
    return
  end
  self.bUpdating = true
  for i = 1, #order_priorities do
    local bCanPop = true
    local tasks = self.tasksOfPriority[order_priorities[i]]
    for task in tasks:iter_left() do
      local bFinish = task[8]
      if not bFinish then
        bFinish, bReachFrameBudget = self:_ExecuteTask(task, false)
        if PRINT_DEBUG_MSG then
          log(string.format("Reach frame budget=%fms, current frame cost=%fms", self.currentFrameBudget, budgetCount))
        end
      end
      if not bFinish then
        bCanPop = false
      end
      if bFinish and bCanPop then
        self.id2task[task[6]] = nil
        tasks:pop_left()
        self:FreeTask(task)
        self.totalTaskCount = self.totalTaskCount - 1
        if self.totalTaskCount == 0 then
          self:_EnableTick(false)
        end
      end
      if bReachFrameBudget then
        break
      end
    end
    if bReachFrameBudget then
      break
    end
  end
  local task = self.delayAddTasks:pop_left()
  while task do
    if not task[8] then
      self:AddTaskInternal(task)
    end
    task = self.delayAddTasks:pop_left()
  end
  self.bUpdating = false
  if PRINT_DEBUG_MSG then
    local costThisFrame = getCostThisFrame() * 1000
    log(string.format("Total lua cost this frame = %fms", costThisFrame))
    local stop = os.clock()
    log(string.format("Total lua cost this frame(2) = %fms", (stop - start) * 1000))
  end
end

-- Original source @LuaFramingManager.lua, lines 476-532.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:_ExecuteTask]
LuaFramingManager.ExecuteTask__L476_532 = function(self, task, bFlush)
  self.currentExecutingTaskId = task[6]
  local start = getPlatformTimeSecond()
  local param = task[3]
  local bCallerValid = fCheckCallerValid(task[2])
  local bMultiTask = task[9]
  local bFinish = false
  local bCallStatus = true
  local bReachFrameBudget = false
  if bCallerValid then
    while not bFinish and (not bReachFrameBudget or bFlush) do
      if task[2] ~= DEFAULT_CALLER then
        if USE_SAFE_CALL then
          bCallStatus, bFinish = trycall(task[1], task[2], safeUnpack(param))
        else
          bFinish = task[1](task[2], safeUnpack(param))
        end
      elseif USE_SAFE_CALL then
        bCallStatus, bFinish = trycall(task[1], safeUnpack(param))
      else
        bFinish = task[1](safeUnpack(param))
      end
      if not bCallStatus then
        logw(string.format("Executing frame task: %s failed, abort", task[7]))
        bFinish = true
        task[8] = true
      end
      if not bMultiTask then
        bFinish = true
        task[8] = true
      else
      end
      bReachFrameBudget = getCostThisFrame() * 1000 > self.currentFrameBudget
    end
  else
    bFinish = true
    task[8] = true
  end
  local stop = getPlatformTimeSecond()
  local cost = (stop - start) * 1000
  if PRINT_DEBUG_MSG then
    log(string.format("Executing frame task: %s, cost = %f", task[7], cost))
  end
  self.currentExecutingTaskId = 0
  return bFinish, bReachFrameBudget, cost
end

-- Original source @LuaFramingManager.lua, lines 534-541.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:_EnableTick]
LuaFramingManager.EnableTick = function(self, bEnable)
  local bIsFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bIsFrontEnd then
    bEnable = true
  end
  slua.enablePostTick(bEnable)
end

-- Original source @LuaFramingManager.lua, lines 543-550.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:CheckEnableTick]
LuaFramingManager.CheckEnableTick = function(self, bIncludeTick)
  local bEnableTick = self.totalTaskCount > 0
  self:_EnableTick(bEnableTick)
  if bIncludeTick then
    LuaTickController:Get():CheckEnableTick(true)
  end
end

-- Original source @LuaFramingManager.lua, lines 552-567.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:ObtainTask]
LuaFramingManager.ObtainTask__L552_567 = function(self)
  local num = #self.taskPool
  local task
  if 0 < num then
    task = self.taskPool[num]
    self.taskPool[num] = nil
  else
    task = table.create(8, 8)
  end
  task[6] = genTaskId()
  task[7] = ""
  task[8] = false
  task[9] = false
  return task
end

-- Original source @LuaFramingManager.lua, lines 569-571.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaFraming.LuaFramingManager][string:FreeTask]
LuaFramingManager.FreeTask = function(self, task)
  table.insert(self.taskPool, task)
end

return LuaFramingManager
