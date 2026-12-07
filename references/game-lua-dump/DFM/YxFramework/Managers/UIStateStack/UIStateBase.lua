-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIStateStack.UIStateBase
-- Debug sources: @UIStateBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIStateBase = {}

-- Original source @UIStateBase.lua, lines 9-15.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:Ctor]
UIStateBase.Ctor = function(self, ui)
  self.stateUI = ui
  self.bAlive = true
  self.stateLayer = Facade.UIStateStackManager:GetStateLayer()
  self.anchorData = Facade.UIStateStackManager:GetDefaultAnchorData()
  self._stackIndex = false
end

-- Original source @UIStateBase.lua, lines 21-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:EnterState]
UIStateBase.EnterState = function(self, stateAction)
  if stateAction == EStackAction.Push then
    self.stateLayer:AddChild(self.stateUI)
    self.stateUI.Slot:SetLayout(self.anchorData)
    self._stackIndex = Facade.UIStateStackManager:GetTopZOrder()
    self.stateUI.Slot:SetZOrder(self._stackIndex)
    self.bAlive = true
  elseif stateAction == EStackAction.Pop then
    if not self.stateUI:IsVisible() then
      self.stateUI:Show()
    else
      logframe("栈顶UI已经Visible")
    end
  end
  self:ReceiveEnterState(stateAction)
end

-- Original source @UIStateBase.lua, lines 44-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:ExitState]
UIStateBase.ExitState = function(self, stateAction)
  if stateAction == EStackAction.Push then
    self.stateUI:Hide()
  elseif stateAction == EStackAction.Pop then
    self.bAlive = false
    Facade.UIManager:CloseUI(self.stateUI)
  end
  self:ReceiveExitState(stateAction)
end

-- Original source @UIStateBase.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:UpdateState]
UIStateBase.UpdateState = function(self, dt)
  self:ReceiveUpdateState(dt)
end

-- Original source @UIStateBase.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:IsAlive]
UIStateBase.IsAlive = function(self)
  return self.bAlive
end

-- Original source @UIStateBase.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:GetStackIndex]
UIStateBase.GetStackIndex = function(self)
  return self._stackIndex
end

-- Original source @UIStateBase.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:GetCurrentStateRef]
UIStateBase.GetCurrentStateRef = function(self)
  return self.stateUI
end

-- Original source @UIStateBase.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:ReceiveEnterState]
UIStateBase.ReceiveEnterState = function(self, stateAction)
  self.stateUI:OnStateUIEnter(stateAction)
end

-- Original source @UIStateBase.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:ReceiveExitState]
UIStateBase.ReceiveExitState = function(self, stateAction)
  self.stateUI:OnStateUIExit(stateAction)
end

-- Original source @UIStateBase.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:ReceiveUpdateState]
UIStateBase.ReceiveUpdateState = function(self, dt)
  self.stateUI:OnStateUIUpdate(dt)
end

-- Original source @UIStateBase.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateBase][string:Destroy]
UIStateBase.Destroy = function(self)
  self.stateUI = nil
end

return UIStateBase
