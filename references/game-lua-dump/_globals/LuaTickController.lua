-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaTickController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaTickController = {}

-- Original source @LuaTickController.lua, lines 34-63.
-- First live path: PRIMARY._G[string:LuaTickController][string:Ctor]
LuaTickController.LuaTickController_Ctor = function(self)
  self._updateTickers = setmetatable({}, weakmeta_key)
  self._lateUpdateTickers = setmetatable({}, weakmeta_key)
  self._delayRemoveTickObjs = {}
  self._bTicking = false
  self._deltaTime = 0
  self._frameIndex = 0
  self._tickObjsCount = 0
  self._bSafeTick = false
end

-- Original source @LuaTickController.lua, lines 65-68.
-- First live path: PRIMARY._G[string:LuaTickController][string:_CheckInsCanTick].<upvalue:IsUpdataAble>
LuaTickController.LuaTickController_CheckInsCanTick = function(luaClassIns)
  local fUpdate = luaClassIns.Update
  return fUpdate and type(fUpdate) == GlobalStr.FUNCTION
end

-- Original source @LuaTickController.lua, lines 69-72.
-- First live path: PRIMARY._G[string:LuaTickController][string:_CheckInsCanTick].<upvalue:IsLateUpdataAble>
LuaTickController.LuaTickController_CheckInsCanTick__L69_72 = function(luaClassIns)
  local fUpdate = luaClassIns.LateUpdate
  return fUpdate and type(fUpdate) == GlobalStr.FUNCTION
end

-- Original source @LuaTickController.lua, lines 74-76.
-- First live path: PRIMARY._G[string:LuaTickController][string:_CheckInsCanTick]
LuaTickController.LuaTickController_CheckInsCanTick__L74_76 = function(self, luaClassIns)
  return type(luaClassIns) == GlobalStr.TABLE and (IsUpdataAble(luaClassIns) or IsLateUpdataAble(luaClassIns))
end

-- Original source @LuaTickController.lua, lines 78-80.
-- First live path: PRIMARY._G[string:LuaTickController][string:_IsRegistered]
LuaTickController.LuaTickController_IsRegistered = function(self, luaClassIns)
  return self._updateTickers[luaClassIns] ~= nil or self._lateUpdateTickers[luaClassIns] ~= nil
end

-- Original source @LuaTickController.lua, lines 82-95.
-- First live path: PRIMARY._G[string:LuaTickController][string:_Tick]
LuaTickController.LuaTickController_Tick = function(self, dt)
  local updateFunc
  for luaClassIns, ticker in pairs(self._updateTickers) do
    updateFunc = ticker[1]
    updateFunc(luaClassIns, dt)
  end
  for luaClassIns, ticker in pairs(self._lateUpdateTickers) do
    updateFunc = ticker[1]
    updateFunc(luaClassIns, dt)
  end
end

-- Original source @LuaTickController.lua, lines 97-116.
-- First live path: PRIMARY._G[string:LuaTickController][string:_SafeTick]
LuaTickController.LuaTickController_SafeTick = function(self, dt)
  local updateFunc
  for luaClassIns, ticker in pairs(self._updateTickers) do
    updateFunc = ticker[1]
    local result = trycall(updateFunc, luaClassIns, dt)
    if not result then
      self:RemoveTick(luaClassIns)
    end
  end
  for luaClassIns, ticker in pairs(self._lateUpdateTickers) do
    updateFunc = ticker[1]
    local result = trycall(updateFunc, luaClassIns, dt)
    if not result then
      self:RemoveTick(luaClassIns)
    end
  end
end

-- Original source @LuaTickController.lua, lines 119-146.
-- First live path: PRIMARY._G[string:LuaTickController][string:Tick]
LuaTickController.LuaTickController_Tick__L119_146 = function(self, dt)
  self._bTicking = true
  self._deltaTime = dt
  if self._bSafeTick then
    self._bSafeTick = false
    self:_SafeTick(dt)
  else
    local res = trycall(self._Tick, self, dt)
    if not res then
      self._bSafeTick = true
      logerror("LuaTickController:Tick tick error, trigger safe tick next frame!!!")
    end
  end
  self._bTicking = false
  if #self._delayRemoveTickObjs > 0 then
    for _, luaClassIns in ipairs(self._delayRemoveTickObjs) do
      self:RemoveTick(luaClassIns)
    end
    table.clear(self._delayRemoveTickObjs)
  end
  self._frameIndex = self._frameIndex + 1
end

-- Original source @LuaTickController.lua, lines 155-191.
-- First live path: PRIMARY._G[string:LuaTickController][string:RegisterTick]
LuaTickController.LuaTickController_RegisterTick = function(self, luaClassIns, interval)
  if self:_CheckInsCanTick(luaClassIns) then
    if not self:_IsRegistered(luaClassIns) then
      local fUpdate = luaClassIns.Update
      if fUpdate then
        local ticker = {fUpdate}
        self._updateTickers[luaClassIns] = ticker
      end
      local fLateUpdate = luaClassIns.LateUpdate
      if fLateUpdate then
        local ticker = {fLateUpdate}
        self._lateUpdateTickers[luaClassIns] = ticker
      end
      if self._tickObjsCount == 0 then
        self:_EnableTick(true)
      end
      self._tickObjsCount = self._tickObjsCount + 1
      return true
    elseif table.contains(self._delayRemoveTickObjs, luaClassIns) then
      logwarning("[LuaTickController] LuaClassIns <", luaClassIns and luaClassIns._cname, "> register (cancel delay remove)!", luaClassIns)
      table.removebyvalue(self._delayRemoveTickObjs, luaClassIns)
      return true
    else
      logwarning("[LuaTickController] LuaClassIns <", luaClassIns and luaClassIns._cname, "> is already registered!", luaClassIns)
    end
  else
    logwarning("[LuaTickController] LuaClassIns <", luaClassIns and luaClassIns._cname, "> cannt tick.", luaClassIns)
  end
  return false
end

-- Original source @LuaTickController.lua, lines 194-208.
-- First live path: PRIMARY._G[string:LuaTickController][string:RemoveTick]
LuaTickController.LuaTickController_RemoveTick = function(self, luaClassIns)
  if self._bTicking then
    table.insert(self._delayRemoveTickObjs, luaClassIns)
  elseif self._updateTickers[luaClassIns] or self._lateUpdateTickers[luaClassIns] then
    self._updateTickers[luaClassIns] = nil
    self._lateUpdateTickers[luaClassIns] = nil
    self._tickObjsCount = self._tickObjsCount - 1
    if self._tickObjsCount == 0 then
      self:_EnableTick(false)
    end
  end
end

-- Original source @LuaTickController.lua, lines 210-212.
-- First live path: PRIMARY._G[string:LuaTickController][string:CheckIsRegisterd]
LuaTickController.LuaTickController_CheckIsRegisterd = function(self, luaClassIns)
  return self:_IsRegistered(luaClassIns)
end

-- Original source @LuaTickController.lua, lines 215-217.
-- First live path: PRIMARY._G[string:LuaTickController][string:GetFrameIndex]
LuaTickController.LuaTickController_GetFrameIndex = function(self)
  return self._frameIndex
end

-- Original source @LuaTickController.lua, lines 220-222.
-- First live path: PRIMARY._G[string:LuaTickController][string:GetDeltaTime]
LuaTickController.LuaTickController_GetDeltaTime = function(self)
  return self._deltaTime
end

-- Original source @LuaTickController.lua, lines 225-227.
-- First live path: PRIMARY._G[string:LuaTickController][string:GetTickObjsCount]
LuaTickController.LuaTickController_GetTickObjsCount = function(self)
  return self._tick
end

-- Original source @LuaTickController.lua, lines 229-231.
-- First live path: PRIMARY._G[string:LuaTickController][string:ToggleSafeTickForOneFrame]
LuaTickController.LuaTickController_ToggleSafeTickForOneFrame = function(self)
  self._bSafeTick = true
end

-- Original source @LuaTickController.lua, lines 233-251.
-- First live path: PRIMARY._G[string:LuaTickController][string:InvalidateAllTickers]
LuaTickController.LuaTickController_InvalidateAllTickers = function(self)
  logframe("LuaTickController:InvalidateAllTickers()")
  local tmp = setmetatable({}, weakmeta_key)
  for luaClassIns, ticker in pairs(self._updateTickers) do
    if not hasdestroy(luaClassIns) then
      tmp[luaClassIns] = ticker
    end
  end
  self._updateTickers = tmp
  tmp = setmetatable({}, weakmeta_key)
  for luaClassIns, ticker in pairs(self._lateUpdateTickers) do
    if not hasdestroy(luaClassIns) then
      tmp[luaClassIns] = ticker
    end
  end
  self._lateUpdateTickers = tmp
end

-- Original source @LuaTickController.lua, lines 253-260.
-- First live path: PRIMARY._G[string:LuaTickController][string:_EnableTick]
LuaTickController.LuaTickController_EnableTick = function(self, bEnable)
  local bIsFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bIsFrontEnd then
    bEnable = true
  end
  slua.enableTick(bEnable)
end

-- Original source @LuaTickController.lua, lines 262-265.
-- First live path: PRIMARY._G[string:LuaTickController][string:CheckEnableTick]
LuaTickController.LuaTickController_CheckEnableTick = function(self)
  local bEnableTick = self._tickObjsCount > 0
  self:_EnableTick(bEnableTick)
end

return LuaTickController
