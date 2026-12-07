-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AutoScrollComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AutoScrollComponent = {}

-- Original source @AutoScrollComponent.lua, lines 42-74.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:Ctor]
AutoScrollComponent.AutoScrollComponent_Ctor = function(self)
  self._bEnabled = true
  self._bValid = true
  self.upMask = nil
  self.downMask = nil
  self.bindScrollBox = nil
  self.scrollMode = AutoScrollComponent.EScrollMode.Linear
  self.scrollSpeed = 1
  self.fScrollCallback = nil
  self.scrollCaller = nil
  self.enterCallback = nil
  self.enterCaller = nil
  self.leaveCallback = nil
  self.leaveCaller = nil
  self.bHideMaskIfNotDragging = true
  self.bHideMaskAtMargin = true
  self.bHideMaskIfNotDragOver = true
  self._bEnableByHD = true
  self._cacheStartOffset = 0
  self._cacheMaxOffset = 0
  self._cacheDeltaTime = 0
  self._scrolldirection = AutoScrollComponent.EScrolldirection.None
  self.bSpecial = false
  if Facade.ModuleManager:IsModuleValid("Looting") then
    self:AddLuaEvent(Module.Looting.Config.Events.evtScrollConfigChanged, self._OnScrollConfigChanged, self)
  end
end

-- Original source @AutoScrollComponent.lua, lines 76-92.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:Destroy]
AutoScrollComponent.AutoScrollComponent_Destroy = function(self)
  self:RemoveAllLuaEvent()
  self.upMask = nil
  self.downMask = nil
  self.bindScrollBox = nil
  self.fScrollCallback = nil
  self.scrollCaller = nil
  self.enterCallback = nil
  self.enterCaller = nil
  self.leaveCallback = nil
  self.leaveCaller = nil
  self.enterUpCallback = nil
  self.enterDownCallback = nil
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @AutoScrollComponent.lua, lines 94-108.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:EnableComponent]
AutoScrollComponent.AutoScrollComponent_EnableComponent = function(self, bEnable)
  if not self._bEnabled then
    return
  end
  if self._bEnableByHD and IsHD() then
    return
  end
  if bEnable then
    LuaTickController:Get():RegisterTick(self)
  else
    self._scrolldirection = AutoScrollComponent.EScrolldirection.None
    LuaTickController:Get():RemoveTick(self)
  end
end

-- Original source @AutoScrollComponent.lua, lines 110-125.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:CheckIsValid]
AutoScrollComponent.AutoScrollComponent_CheckIsValid = function(self)
  local bValid = true
  if self.upMask and not iscppvalid(self.upMask) then
    bValid = false
  end
  if self.downMask and not iscppvalid(self.downMask) then
    bValid = false
  end
  if not bValid then
    logerror("AutoScrollComponent:CheckIsValid: bValid = false, destroy self", self, self.upMask, self.downMask)
    self:Release()
  end
  return bValid
end

-- Original source @AutoScrollComponent.lua, lines 128-156.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:InitComponent]
AutoScrollComponent.AutoScrollComponent_InitComponent = function(self, param)
  if not self._bEnabled then
    return
  end
  self.upMask = param.upMask
  self.downMask = param.downMask
  self.bindScrollBox = param.bindScrollBox
  self.scrollSpeed = param.scrollSpeed
  self.fScrollCallback = param.fScrollCallback
  self.scrollCaller = param.scrollCaller
  self.enterUpCallback = param.enterUpCallback
  self.enterDownCallback = param.enterDownCallback
  self._bEnableByHD = param.bEnableByHD
  self.bHideMaskIfNotDragging = setdefault(param.bHideMaskIfNotDragging, self.bHideMaskIfNotDragging)
  self.bHideMaskAtMargin = setdefault(param.bHideMaskAtMargin, self.bHideMaskAtMargin)
  self.bHideMaskIfNotDragOver = setdefault(param.bHideMaskIfNotDragOver, self.bHideMaskIfNotDragOver)
  self:BindDragMoveArea()
  if self._bEnableByHD and IsHD() then
    return
  end
  if self.bHideMaskIfNotDragging then
    self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalDragStart, self)
    self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalDragStop, self)
    self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalDragStop, self)
  end
end

-- Original source @AutoScrollComponent.lua, lines 158-167.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:SetSleepAndMove]
AutoScrollComponent.AutoScrollComponent_SetSleepAndMove = function(self, SleepTime, MoveTime, moveDistance)
  self.scrollMode = AutoScrollComponent.EScrollMode.SleepAndMove
  self._sleepTime = SleepTime
  self.m_MoveTime = MoveTime
  self._roundTime = self._sleepTime + self.m_MoveTime
  self.m_moveDistance = moveDistance
  self._moveSpeed = self.m_moveDistance / self.m_MoveTime
end

-- Original source @AutoScrollComponent.lua, lines 169-176.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:SetConstantAccelerationMode]
AutoScrollComponent.AutoScrollComponent_SetConstantAccelerationMode = function(self, acceleration, minSpeed, maxSpeed)
  self.scrollMode = AutoScrollComponent.EScrollMode.ConstantAcceleration
  self.scrollSpeed = minSpeed
  self._acceleration = acceleration
  self._minSpeed = minSpeed
  self._maxSpeed = maxSpeed
end

-- Original source @AutoScrollComponent.lua, lines 178-189.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:_OnScrollConfigChanged]
AutoScrollComponent.AutoScrollComponent_OnScrollConfigChanged = function(self)
  if not self._bEnabled then
    return
  end
  if self.scrollMode == AutoScrollComponent.EScrollMode.ConstantAcceleration then
    local acceleration = Module.Looting.Config.SCROLL_ACCELERATION
    local minSpeed = Module.Looting.Config.SCROLL_MIN_SPEED
    local maxSpeed = Module.Looting.Config.SCROLL_MAX_SPEED
    loginfo("AutoScrollComponent:_OnScrollConfigChanged", acceleration, minSpeed, maxSpeed)
    self:SetConstantAccelerationMode(acceleration, minSpeed, maxSpeed)
  end
end

-- Original source @AutoScrollComponent.lua, lines 191-296.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:BindDragMoveArea]
AutoScrollComponent.AutoScrollComponent_BindDragMoveArea = function(self)
  if not self._bEnabled then
    return
  end

  local function fOnDragEnterUp()
    self._scrolldirection = AutoScrollComponent.EScrolldirection.Up
    self._cacheStartOffset = self.bindScrollBox:GetScrollOffset()
    self._cacheDeltaTime = 0
    if self.bHideMaskIfNotDragOver then
      self.upMask:SetRenderOpacity(1)
      self.upMask:SetType(0)
    end
    Module.Inventory.Config.Events.evtAutoScrollVisible:Invoke(true, false)
    if self.enterUpCallback then
      self.enterUpCallback(true)
    end
  end

  local function fOnDragLeaveUp()
    self._scrolldirection = AutoScrollComponent.EScrolldirection.None
    if self.bHideMaskIfNotDragOver then
      self.upMask:SetRenderOpacity(0)
    end
    Module.Inventory.Config.Events.evtAutoScrollVisible:Invoke(true, true)
    if self.enterUpCallback then
      self.enterUpCallback(false)
    end
  end

  local function fOnDropUp()
    self._scrolldirection = AutoScrollComponent.EScrolldirection.None
    if self.bHideMaskIfNotDragOver then
      self.upMask:SetRenderOpacity(0)
    end
    Module.Inventory.Config.Events.evtAutoScrollVisible:Invoke(true, true)
    if self.enterUpCallback then
      self.enterUpCallback(false)
    end
  end

  local function fOnDragEnterDown()
    self._scrolldirection = AutoScrollComponent.EScrolldirection.Down
    self._cacheStartOffset = self.bindScrollBox:GetScrollOffset()
    self._cacheDeltaTime = 0
    if self.bHideMaskIfNotDragOver then
      self.downMask:SetRenderOpacity(1)
      self.downMask:SetType(0)
    end
    Module.Inventory.Config.Events.evtAutoScrollVisible:Invoke(false, false)
    if self.enterDownCallback then
      self.enterDownCallback(true)
    end
  end

  local function fOnDragLeaveDown()
    self._scrolldirection = AutoScrollComponent.EScrolldirection.None
    if self.bHideMaskIfNotDragOver then
      self.downMask:SetRenderOpacity(0)
    end
    Module.Inventory.Config.Events.evtAutoScrollVisible:Invoke(false, true)
    if self.enterDownCallback then
      self.enterDownCallback(false)
    end
  end

  local function fOnDropDown()
    self._scrolldirection = AutoScrollComponent.EScrolldirection.None
    if self.bHideMaskIfNotDragOver then
      self.downMask:SetRenderOpacity(0)
    end
    Module.Inventory.Config.Events.evtAutoScrollVisible:Invoke(false, true)
    if self.enterDownCallback then
      self.enterDownCallback(false)
    end
  end

  if self.upMask then
    self.upMask:BindDragEnter(fOnDragEnterUp)
    self.upMask:BindDragLeave(fOnDragLeaveUp)
    self.upMask:BindDrop(fOnDropUp)
    if self.bHideMaskIfNotDragging then
      self.upMask:SetRenderOpacity(0)
    end
  end
  if self.downMask then
    self.downMask:BindDragEnter(fOnDragEnterDown)
    self.downMask:BindDragLeave(fOnDragLeaveDown)
    self.downMask:BindDrop(fOnDropDown)
    if self.bHideMaskIfNotDragging then
      self.downMask:SetRenderOpacity(0)
    end
  end
end

-- Original source @AutoScrollComponent.lua, lines 298-300.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:Update]
AutoScrollComponent.AutoScrollComponent_Update = function(self, delta)
  self:AutoScroll(delta)
end

-- Original source @AutoScrollComponent.lua, lines 302-327.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:AutoScroll]
AutoScrollComponent.AutoScrollComponent_AutoScroll = function(self, delta)
  if not self._bEnabled then
    return
  end
  if self._scrolldirection == AutoScrollComponent.EScrolldirection.None then
    return
  end
  self._cacheDeltaTime = self._cacheDeltaTime + delta
  if self.bSpecial then
    self._cacheMaxOffset = self.bindScrollBox:GetScrollOffsetOfEnd()
  end
  local finalOffset = self:_CheckMaskVisibility()
  if self.bSpecial then
    self.bindScrollBox:SetScrollOffsetV2(finalOffset)
  else
    self.bindScrollBox:SetScrollOffset(finalOffset)
  end
  self.bindScrollBox:InvalidateLayoutAndVolatility()
  if self.fScrollCallback and self.scrollCaller then
    self.fScrollCallback(self.scrollCaller, finalOffset)
  end
  Module.CommonWidget.Config.Events.evtScrollBoxStartScroll:Invoke(self.bindScrollBox)
end

-- Original source @AutoScrollComponent.lua, lines 329-360.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:GetfinalOffsetOfCurrentFrame]
AutoScrollComponent.AutoScrollComponent_GetfinalOffsetOfCurrentFrame = function(self)
  local finalOffset = self._cacheStartOffset
  local dir
  if self._scrolldirection == AutoScrollComponent.EScrolldirection.Up then
    dir = -1
  else
    dir = 1
  end
  if self.scrollMode == AutoScrollComponent.EScrollMode.Linear then
    local step = dir * self.scrollSpeed
    finalOffset = self._cacheStartOffset + self._cacheDeltaTime * step
  elseif self.scrollMode == AutoScrollComponent.EScrollMode.SleepAndMove then
    local curRound = math.modf(self._cacheDeltaTime / self._roundTime)
    local LeftDelta = math.fmod(self._cacheDeltaTime, self._roundTime)
    local moveDistance = curRound * self.m_moveDistance
    if LeftDelta > self._sleepTime then
      moveDistance = moveDistance + (LeftDelta - self._sleepTime) * self._moveSpeed
    end
    finalOffset = self._cacheStartOffset + moveDistance * dir
  elseif self.scrollMode == AutoScrollComponent.EScrollMode.ConstantAcceleration then
    local currentSpeed = math.clamp(self.scrollSpeed + self._cacheDeltaTime * self._acceleration, self._minSpeed, self._maxSpeed)
    local step = dir * currentSpeed
    finalOffset = self._cacheStartOffset + self._cacheDeltaTime * step
  end
  finalOffset = math.clamp(finalOffset, -100, self._cacheMaxOffset + 100)
  return finalOffset
end

-- Original source @AutoScrollComponent.lua, lines 362-404.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:_CheckMaskVisibility]
AutoScrollComponent.AutoScrollComponent_CheckMaskVisibility = function(self)
  if not self._bEnabled then
    return
  end
  local finalOffset = self:GetfinalOffsetOfCurrentFrame()
  local tolerance = 0.1
  if tolerance > self._cacheMaxOffset and self.bHideMaskAtMargin then
    finalOffset = 0
    if self.upMask then
      self.upMask:SetRenderOpacity(0)
    end
    if self.downMask then
      self.downMask:SetRenderOpacity(0)
    end
    return finalOffset
  end
  if tolerance >= finalOffset then
    finalOffset = 0
    if self.bHideMaskAtMargin and self.upMask then
      self.upMask:SetRenderOpacity(0)
    end
  elseif finalOffset >= self._cacheMaxOffset - tolerance then
    finalOffset = self._cacheMaxOffset
    if self.bHideMaskAtMargin and self.downMask then
      self.downMask:SetRenderOpacity(0)
    else
    end
  end
  return finalOffset
end

-- Original source @AutoScrollComponent.lua, lines 406-431.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:_OnGlobalDragStart]
AutoScrollComponent.AutoScrollComponent_OnGlobalDragStart = function(self)
  if not self._bEnabled or not self:CheckIsValid() then
    return
  end
  if not hasdestroy(self.bindScrollBox) then
    self._cacheMaxOffset = self.bindScrollBox:GetScrollOffsetOfEnd()
  end
  if not hasdestroy(self.upMask) then
    self.upMask:Visible()
    if self.bHideMaskIfNotDragOver then
      self.upMask:SetRenderOpacity(0)
    end
  end
  if not hasdestroy(self.downMask) then
    self.downMask:Visible()
    if self.bHideMaskIfNotDragOver then
      self.downMask:SetRenderOpacity(0)
    end
  end
  self:_CheckMaskVisibility()
end

-- Original source @AutoScrollComponent.lua, lines 433-444.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:_OnGlobalDragStop]
AutoScrollComponent.AutoScrollComponent_OnGlobalDragStop = function(self)
  if not self._bEnabled or not self:CheckIsValid() then
    return
  end
  self._scrolldirection = AutoScrollComponent.EScrolldirection.None
  if not hasdestroy(self.upMask) then
    self.upMask:Collapsed()
  end
  if not hasdestroy(self.downMask) then
    self.downMask:Collapsed()
  end
end

-- Original source @AutoScrollComponent.lua, lines 447-449.
-- First live path: PRIMARY._G[string:AutoScrollComponent][string:UpdateCacheMaxOffset]
AutoScrollComponent.AutoScrollComponent_UpdateCacheMaxOffset = function(self)
  self._cacheMaxOffset = self.bindScrollBox:GetScrollOffsetOfEnd()
end

return AutoScrollComponent
