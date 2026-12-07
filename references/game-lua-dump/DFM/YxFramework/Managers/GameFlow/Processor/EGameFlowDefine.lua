-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.EGameFlowDefine
-- Debug sources: @EGameFlowDefine.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EGameFlowDefine = {}

-- Original source @EGameFlowDefine.lua, lines 25-32.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.EGameFlowDefine][string:ID2EGameFlowState]
EGameFlowDefine.ID2EGameFlowState = function(id)
  for key, value in pairs(EGameFlowDefine.EGameFlowState) do
    if value == id then
      return key
    end
  end
  return nil
end

return EGameFlowDefine
