-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Timer.TimerManager
-- Debug sources: @TimerManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TimerManager = {}

-- Original source @TimerManager.lua, lines 20-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:Ctor]
TimerManager.Ctor = function(self)
  if not bUseCppTimer() then
    LuaTickController:Get():RegisterTick(self)
  end
  self._mapGid2Timer = {}
  self._timerGidList = {}
  self._mapTimerGid2PendingEnable = {}
  self._bIsUpdating = false
  self._pcallCheckFeq = 30
end

-- Original source @TimerManager.lua, lines 37-51.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:AddTimer]
TimerManager.AddTimer = function(self, timer)
  if hasdestroy(self) then
    timer:Release()
    return
  end
  local timerGid = timer.timerGid
  if self._bIsUpdating then
    self._mapTimerGid2PendingEnable[timerGid] = true
  elseif not table.contains(self._timerGidList, timerGid) then
    table.insert(self._timerGidList, timerGid)
  end
  self._mapGid2Timer[timerGid] = timer
end

-- Original source @TimerManager.lua, lines 53-72.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:RemoveTimer]
TimerManager.RemoveTimer = function(self, timer, bForce)
  bForce = setdefault(bForce, false)
  if hasdestroy(self) then
    timer:Release()
    return
  end
  local timerGid = timer.timerGid
  if self._bIsUpdating then
    self._mapTimerGid2PendingEnable[timerGid] = false
    if self._mapGid2Timer[timerGid] == nil or bForce then
      self._mapGid2Timer[timerGid] = nil
    else
      self._mapGid2Timer[timerGid] = timer
    end
  else
    table.removebyvalue(self._timerGidList, timerGid)
    self._mapGid2Timer[timerGid] = nil
    self._mapTimerGid2PendingEnable[timerGid] = nil
  end
end

-- Original source @TimerManager.lua, lines 74-136.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:Update]
TimerManager.Update = function(self, dt)
  self._bIsUpdating = true
  local luaFrameIndex = LuaTickController:Get():GetFrameIndex()
  local pcallCheckFlag = luaFrameIndex % self._pcallCheckFeq == 0
  local timerGidList = self._timerGidList
  local timerGidListCnt = #timerGidList
  for i = 1, timerGidListCnt do
    local timerGid = timerGidList[i]
    local timer = self._mapGid2Timer[timerGid]
    if timer then
      if timer.InnerUpdate then
        if pcallCheckFlag then
          local pcallState = pcall(timer.InnerUpdate, timer, dt)
          if not pcallState then
            self.RemoveTimer(self, timer, true)
            print(timer, timer._cname, "timer.InnerUpdate pcallState is false")
          end
        else
          timer.InnerUpdate(timer, dt)
        end
      else
        print(timer, timer._cname, "timer.InnerUpdate is nil")
      end
    else
    end
  end
  self._bIsUpdating = false
  local bClearNewTimerList = false
  for timerGid, bPendingEnable in pairs(self._mapTimerGid2PendingEnable) do
    bClearNewTimerList = true
    local timer = self._mapGid2Timer[timerGid]
    if timer then
      if bPendingEnable then
        self.AddTimer(self, timer)
      else
        self.RemoveTimer(self, timer)
      end
    elseif not bPendingEnable then
      table.removebyvalue(self._timerGidList, timerGid)
    end
  end
  if bClearNewTimerList then
    self._mapTimerGid2PendingEnable = {}
  end
end

-- Original source @TimerManager.lua, lines 138-147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:Destroy]
TimerManager.Destroy = function(self)
  LuaTickController:Get():RemoveTick(self)
  for _, timer in ipairs(self._mapGid2Timer) do
    timer:Release()
  end
  self._mapGid2Timer = {}
  self._timerGidList = {}
  self._mapTimerGid2PendingEnable = {}
end

-- Original source @TimerManager.lua, lines 149-150.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:Reset]
TimerManager.Reset = function(self)
end

-- Original source @TimerManager.lua, lines 153-157.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:OnGameFlowChangeLeave]
TimerManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if not GF_CheckIsLoadingFlowType(gameFlowType) then
    self:Reset()
  end
end

-- Original source @TimerManager.lua, lines 160-161.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:OnGameFlowChangeEnter]
TimerManager.OnGameFlowChangeEnter = function(self, gameFlowType)
end

-- Original source @TimerManager.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Timer.TimerManager][string:OnPostManagerCleanUp]
TimerManager.OnPostManagerCleanUp = function(self)
  self:Reset()
end

return TimerManager
