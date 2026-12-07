-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState
-- Debug sources: @ExtendHUDState.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExtendHUDState = {}

-- Original source @ExtendHUDState.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:Ctor]
ExtendHUDState.Ctor = function(self)
  self.states = {}
end

-- Original source @ExtendHUDState.lua, lines 15-29.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:AddState]
ExtendHUDState.AddState = function(self, state)
  if not state then
    logerror("state is nil!")
    return false
  end
  if self:HasState(state) then
    return false
  end
  local page, shortState = self:_CalculateBitInfo(state)
  if self.states[page] == nil then
    self.states[page] = 0
  end
  self.states[page] = self.states[page] + (1 << shortState)
  return true
end

-- Original source @ExtendHUDState.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:AddStates]
ExtendHUDState.AddStates = function(self, states)
  for _, state in pairs(states) do
    self:AddState(state)
  end
end

-- Original source @ExtendHUDState.lua, lines 37-51.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:RemoveState]
ExtendHUDState.RemoveState = function(self, state)
  if not state then
    logerror("state is nil!")
    return false
  end
  if self:HasState(state) then
    local page, shortState = self:_CalculateBitInfo(state)
    self.states[page] = self.states[page] - (1 << shortState)
    if self.states[page] == 0 then
      self.states[page] = nil
    end
    return true
  end
  return false
end

-- Original source @ExtendHUDState.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:RemoveStates]
ExtendHUDState.RemoveStates = function(self, states)
  for _, state in pairs(states) do
    self:RemoveState(state)
  end
end

-- Original source @ExtendHUDState.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:HasState]
ExtendHUDState.HasState = function(self, state)
  local page, shortState = self:_CalculateBitInfo(state)
  local shortStateNum = 1 << shortState
  return self.states[page] and self.states[page] & shortStateNum == shortStateNum
end

-- Original source @ExtendHUDState.lua, lines 65-72.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:HasSomeState]
ExtendHUDState.HasSomeState = function(self, states)
  for _, state in pairs(states) do
    if self:HasState(state) then
      return true
    end
  end
  return false
end

-- Original source @ExtendHUDState.lua, lines 74-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:HasAllState]
ExtendHUDState.HasAllState = function(self, states)
  for _, state in pairs(states) do
    if not self:HasState(state) then
      return false
    end
  end
  return true
end

-- Original source @ExtendHUDState.lua, lines 87-97.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:HasSomeStateExtend]
ExtendHUDState.HasSomeStateExtend = function(self, extendHUDState)
  if self:IsEmpty() and not extendHUDState:IsEmpty() then
    return false
  end
  for page, num in pairs(extendHUDState.states) do
    if self.states[page] and self.states[page] & num > 0 then
      return true
    end
  end
  return extendHUDState:IsEmpty()
end

-- Original source @ExtendHUDState.lua, lines 99-109.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:HasAllStateExtend]
ExtendHUDState.HasAllStateExtend = function(self, extendHUDState)
  if self:IsEmpty() and not extendHUDState:IsEmpty() then
    return false
  end
  for page, num in pairs(extendHUDState.states) do
    if self.states[page] == nil or self.states[page] & num ~= num then
      return false
    end
  end
  return extendHUDState:IsEmpty()
end

-- Original source @ExtendHUDState.lua, lines 111-117.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:IsEmpty]
ExtendHUDState.IsEmpty = function(self)
  if next(self.states) then
    return false
  else
    return true
  end
end

-- Original source @ExtendHUDState.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.ExtendHUDState][string:_CalculateBitInfo]
ExtendHUDState.CalculateBitInfo = function(self, state)
  local page, shortState
  page = state // PageSize
  shortState = state - page * PageSize
  return page, shortState
end

return ExtendHUDState
