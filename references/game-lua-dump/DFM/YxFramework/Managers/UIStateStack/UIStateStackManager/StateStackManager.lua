-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIStateStack.UIStateStackManager
-- Debug sources: @StateStackManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIStateStackManager = {}

-- Original source @StateStackManager.lua, lines 24-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:PushState]
UIStateStackManager.PushState = function(self, newState)
  if self:GetStatesCount() > 0 then
    local curState = self:GetCurrentState()
    if curState and curState:IsAlive() then
      curState:ExitState(EStackAction.Push)
    end
  end
  self.curStateDurTime = 0
  self.stateList[#self.stateList + 1] = newState
  newState:EnterState(EStackAction.Push)
  self:StatePushed(newState)
end

-- Original source @StateStackManager.lua, lines 37-52.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:PopState]
UIStateStackManager.PopState = function(self)
  if self:GetStatesCount() > 0 then
    local curState = self:GetCurrentState()
    if curState and curState:IsAlive() then
      curState:ExitState(EStackAction.Pop)
    end
    table.remove(self.stateList, #self.stateList)
    self.curStateDurTime = 0
    if self:GetStatesCount() > 0 then
      local topState = self:GetCurrentState()
      topState:EnterState(EStackAction.Pop)
    end
    self:StatePoped(curState)
  end
end

-- Original source @StateStackManager.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:Update]
UIStateStackManager.Update = function(self, dt)
  self:UpdateState(dt)
end

-- Original source @StateStackManager.lua, lines 71-75.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:EnterState]
UIStateStackManager.EnterState = function(self, stateAction)
  self:ReceiveEnterState(stateAction)
end

-- Original source @StateStackManager.lua, lines 77-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:ExitState]
UIStateStackManager.ExitState = function(self, stateAction)
  self:ReceiveExitState(stateAction)
end

-- Original source @StateStackManager.lua, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:StatePushed]
UIStateStackManager.StatePushed = function(self, newState)
  logframe("Pushed View State", newState:GetCurrentStateRef()._cname)
  self:ReceiveStatePushed(newState)
end

-- Original source @StateStackManager.lua, lines 90-95.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:StatePoped]
UIStateStackManager.StatePoped = function(self, curState)
  logframe("Poped View State", curState:GetCurrentStateRef()._cname)
  self:ReceiveStatePoped(curState)
end

-- Original source @StateStackManager.lua, lines 97-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:UpdateState]
UIStateStackManager.UpdateState = function(self, dt)
  self:ReceiveUpdateState(dt)
  self.curStateDurTime = self.curStateDurTime + dt
  if self:GetStatesCount() > 0 and self:GetCurrentState() and self:GetCurrentState():IsAlive() then
    self:GetCurrentState():UpdateState(dt)
  end
end

-- Original source @StateStackManager.lua, lines 106-109.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetCurrentState]
UIStateStackManager.GetCurrentState = function(self)
  local topIndex = self:GetStatesCount()
  return self.stateList[topIndex]
end

-- Original source @StateStackManager.lua, lines 111-114.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetUnderState]
UIStateStackManager.GetUnderState = function(self)
  local underIndex = self:GetStatesCount() - 1
  return self.stateList[underIndex]
end

-- Original source @StateStackManager.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetStateByIndex]
UIStateStackManager.GetStateByIndex = function(self, index)
  return self.stateList[index]
end

-- Original source @StateStackManager.lua, lines 120-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetStatesCount]
UIStateStackManager.GetStatesCount = function(self)
  return #self.stateList
end

-- Original source @StateStackManager.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetCurrentStateTime]
UIStateStackManager.GetCurrentStateTime = function(self)
  return self.curStateDurTime
end

return UIStateStackManager
