-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend
-- Debug sources: @FSMState.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowState4Game2Frontend = {}

-- Original source @FSMState.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:Enter]
GameFlowState4Game2Frontend.Enter = function(self, ...)
  self:OnEnter(...)
end

-- Original source @FSMState.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:Exit]
GameFlowState4Game2Frontend.Exit = function(self, ...)
  self:OnExit(...)
end

-- Original source @FSMState.lua, lines 27-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:GetTriggered]
GameFlowState4Game2Frontend.GetTriggered = function(self, ...)
  if self._transitions == nil then
    return false
  end
  for _, value in ipairs(self._transitions) do
    if value == nil then
    end
    local bTriggered = value:IsTrigger(...)
    if bTriggered then
      return value
    end
  end
  return nil
end

-- Original source @FSMState.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:GetToken]
GameFlowState4Game2Frontend.GetToken = function(self)
  return self._token
end

-- Original source @FSMState.lua, lines 45-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:AddTransition]
GameFlowState4Game2Frontend.AddTransition = function(self, inTransition)
  if inTransition == nil then
    return
  end
  local token = inTransition:GetToken()
  if token == nil then
    return
  end
  local bContained = self:GetContainedTransition(token)
  if bContained then
    return
  end
  table.insert(self._transitions, inTransition)
end

-- Original source @FSMState.lua, lines 63-79.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:RemoveTransition]
GameFlowState4Game2Frontend.RemoveTransition = function(self, inTransition)
  if inTransition == nil then
    return
  end
  local token = inTransition:GetToken()
  if token == nil then
    return
  end
  local bContained, _, index = self:GetContainedTransition(token)
  if not bContained then
    return
  end
  table.remove(self._transitions, index)
end

-- Original source @FSMState.lua, lines 81-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:GetContainedTransition]
GameFlowState4Game2Frontend.GetContainedTransition = function(self, inToken)
  if self._transitions == nil then
    return false, nil, 0
  end
  for index, value in ipairs(self._transitions) do
    local token = value:GetToken()
    if token == inToken then
      return true, value, index
    end
  end
  return false, nil, 0
end

return GameFlowState4Game2Frontend
