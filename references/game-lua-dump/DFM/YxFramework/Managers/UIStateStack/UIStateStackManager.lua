-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIStateStack.UIStateStackManager
-- Debug sources: @UIStateStackManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIStateStackManager = {}

-- Original source @UIStateStackManager.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:Ctor]
UIStateStackManager.Ctor = function(self)
  self.stateList = {}
  self.anchorData = false
end

-- Original source @UIStateStackManager.lua, lines 23-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:InitUIStates]
UIStateStackManager.InitUIStates = function(self)
  self.stateRoot.bIsFocusable = false
  self.stateLayer = self.stateRoot:FindWidget("CP_States")
  self.anchorData = import("AnchorData")()
  local Offsets = FMargin()
  local Anchors = import("Anchors")()
  Anchors.Maximum = FVector2D(1, 1)
  local Alignment = FVector2D(0, 0)
  self.anchorData.Offsets = Offsets
  self.anchorData.Anchors = Anchors
  self.anchorData.Alignment = Alignment
end

-- Original source @UIStateStackManager.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetStateLayer]
UIStateStackManager.GetStateLayer = function(self)
  return self.stateLayer
end

-- Original source @UIStateStackManager.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetDefaultAnchorData]
UIStateStackManager.GetDefaultAnchorData = function(self)
  return self.anchorData
end

-- Original source @UIStateStackManager.lua, lines 49-56.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:PushUIStateByIns]
UIStateStackManager.PushUIStateByIns = function(self, uiIns, ...)
  local newState = UIStateBase:NewIns(uiIns)
  if uiIns.InitExtraData then
    trycall(uiIns.InitExtraData, uiIns, ...)
  end
  Facade.UIStateStackManager:_DoPushState(newState)
  return uiIns
end

-- Original source @UIStateStackManager.lua, lines 58-74.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:SilencePushUIByIns]
UIStateStackManager.SilencePushUIByIns = function(self, uiIns, ...)
  local newState = UIStateBase:NewIns(uiIns)
  trycall(uiIns.InitExtraData, uiIns, ...)
  self.curStateDurTime = 0
  self.stateList[#self.stateList + 1] = newState
  self.stateLayer:AddChild(uiIns)
  uiIns.Slot:SetLayout(self.anchorData)
  newState._stackIndex = self:GetTopZOrder()
  uiIns.Slot:SetZOrder(newState._stackIndex)
  newState.bAlive = true
  uiIns:Hide()
  self:StatePushed(newState)
  return uiIns
end

-- Original source @UIStateStackManager.lua, lines 76-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:_DoPushState]
UIStateStackManager.DoPushState = function(self, newState)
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

-- Original source @UIStateStackManager.lua, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:PopUIState]
UIStateStackManager.PopUIState = function(self)
  local state = self:GetCurrentState()
  if state then
    self:PopState()
  end
end

-- Original source @UIStateStackManager.lua, lines 96-120.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:PopUIStateByIndex]
UIStateStackManager.PopUIStateByIndex = function(self, stateIndex)
  local stateForPop = self:GetStateByIndex(stateIndex)
  if stateForPop then
    if self:GetStatesCount() > 0 then
      local bMatch = false
      if stateIndex == #self.stateList then
        self.curStateDurTime = 0
        bMatch = true
      end
      if stateForPop and stateForPop:IsAlive() then
        stateForPop:ExitState(EStackAction.Pop)
      end
      table.remove(self.stateList, #self.stateList)
      if bMatch and self:GetStatesCount() > 0 then
        local topState = self:GetCurrentState()
        topState:EnterState(EStackAction.Pop)
      end
      self:StatePoped(stateForPop)
    end
  else
    logframe("cant find pop ui state!!!!!!!!!!!!")
  end
end

-- Original source @UIStateStackManager.lua, lines 122-127.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:PopStates]
UIStateStackManager.PopStates = function(self, count)
  while 0 < count do
    self:PopState()
    count = count - 1
  end
end

-- Original source @UIStateStackManager.lua, lines 129-144.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:PopAllStates]
UIStateStackManager.PopAllStates = function(self)
  local count = self:GetStatesCount()
  if 0 < count then
    for i = 1, count do
      self:PopStateAndClose()
    end
  end
  if self.stateRoot then
    self.stateRoot.Blur_stateBG:SetRenderOpacity(0)
  end
end

-- Original source @UIStateStackManager.lua, lines 146-162.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:PopStateAndClose]
UIStateStackManager.PopStateAndClose = function(self)
  if self:GetStatesCount() > 0 then
    local curState = self:GetCurrentState()
    if curState then
      curState:ExitState(EStackAction.Pop)
      Facade.UIManager:CloseUI(curState:GetCurrentStateRef())
    end
    table.remove(self.stateList, curState:GetStackIndex())
    self.curStateDurTime = 0
    self:StatePoped(curState)
    curState:Destroy()
  end
end

-- Original source @UIStateStackManager.lua, lines 164-188.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetTopZOrder]
UIStateStackManager.GetTopZOrder = function(self)
  return self:GetStatesCount()
end

-- Original source @UIStateStackManager.lua, lines 190-197.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:GetUIStateByName]
UIStateStackManager.GetUIStateByName = function(self, name)
  for index, ui in pairs(self.stateList) do
    if ui._cname == name then
      return ui
    end
  end
  return nil
end

-- Original source @UIStateStackManager.lua, lines 209-211.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:OnGameFlowChangeLeave]
UIStateStackManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:Reset()
end

-- Original source @UIStateStackManager.lua, lines 214-215.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:OnGameFlowChangeEnter]
UIStateStackManager.OnGameFlowChangeEnter = function(self, gameFlowType)
end

-- Original source @UIStateStackManager.lua, lines 218-225.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:Reset]
UIStateStackManager.Reset = function(self)
  if self.stateRoot and self.stateRoot.IsValid and self.stateRoot:IsValid() then
    self:PopAllStates()
    self.stateRoot:RemoveFromViewport()
  end
  self.stateRoot = nil
  self.stateLayer = nil
end

-- Original source @UIStateStackManager.lua, lines 228-235.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:ReceiveStatePushed]
UIStateStackManager.ReceiveStatePushed = function(self, viewState)
  if self.stateRoot and (not self.stateRoot.Blur_stateBG:IsVisible() or self.stateRoot.Blur_stateBG:GetRenderOpacity() == 0) then
    self.stateRoot:PlayAnimation(self.stateRoot.showout, 0, 1, 1, 1, false)
    self.stateRoot.Blur_stateBG.Slot:SetZOrder(viewState:GetStackIndex() - 1)
  end
end

-- Original source @UIStateStackManager.lua, lines 237-252.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:ReceiveStatePoped]
UIStateStackManager.ReceiveStatePoped = function(self, viewState)
  if self.stateRoot then
    local count = self:GetStatesCount()
    if 0 < count then
      for i = -count, -1 do
        local ui = self:GetStateByIndex(-i)
        if ui then
          self.stateRoot.Blur_stateBG.Slot:SetZOrder(ui:GetStackIndex() - 1)
          return
        end
      end
    end
    self.stateRoot:PlayAnimation(self.stateRoot.showout, 0, 1, 0, 1, false)
    return
  end
end

-- Original source @UIStateStackManager.lua, lines 257-258.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:ReceiveExitState]
UIStateStackManager.ReceiveExitState = function(self, stateAction)
end

-- Original source @UIStateStackManager.lua, lines 260-261.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:ReceiveUpdateState]
UIStateStackManager.ReceiveUpdateState = function(self, dt)
end

-- Original source @UIStateStackManager.lua, lines 267-268.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIStateStack.UIStateStackManager][string:OnStateExit]
UIStateStackManager.OnStateExit = function(self)
end

return UIStateStackManager
