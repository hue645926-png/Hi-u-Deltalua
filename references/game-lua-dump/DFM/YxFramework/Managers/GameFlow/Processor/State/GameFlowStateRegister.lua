-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowStateRegister
-- Debug sources: @GameFlowStateRegister.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowStateRegister = {}

-- Original source @GameFlowStateRegister.lua, lines 65-73.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowStateRegister][string:Initialize]
GameFlowStateRegister.Initialize = function(stateMachine)
  if stateMachine == nil then
    return
  end
  local states = GameFlowStateRegister._BuildStateMachine()
  local active = states[State.Idle]
  stateMachine:Initialize(active)
end

-- Original source @GameFlowStateRegister.lua, lines 75-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowStateRegister][string:_BuildStateMachine]
GameFlowStateRegister.BuildStateMachine = function()
  local states = GameFlowStateRegister._BuildStates()

  local function fbind(src, dest, transition)
    if transition == nil then
      return
    end
    local srcIntance = states[src]
    local desttIntance = states[dest]
    if srcIntance == nil or desttIntance == nil then
      return
    end
    local transitionToken = src << 32 | dest
    local transitionInstance = transition:NewIns(transitionToken)
    transitionInstance:SetTarget(desttIntance)
    srcIntance:AddTransition(transitionInstance)
  end

  for key, value in pairs(from_to) do
    fbind(value[1], value[2], value[3])
  end
  return states
end

-- Original source @GameFlowStateRegister.lua, lines 102-109.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowStateRegister][string:_BuildStates]
GameFlowStateRegister.BuildStates = function()
  local states = {}
  for key, value in pairs(state_lut) do
    local instance = value:NewIns(key)
    states[key] = instance
  end
  return states
end

return GameFlowStateRegister
