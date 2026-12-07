-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessorContext
-- Debug sources: @GameFlowProcessorContext.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowProcessorContext = {}

-- Original source @GameFlowProcessorContext.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessorContext][string:Ctor]
GameFlowProcessorContext.Ctor = function(self)
  self._reason = EGameFlowDefine.EGameFlowUpdateReason.Unknown
  self._gameflowType = EGameFlowStageType.None
end

-- Original source @GameFlowProcessorContext.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessorContext][string:Destroy]
GameFlowProcessorContext.Destroy = function(self)
  self._reason = nil
  self._gameflowType = nil
end

-- Original source @GameFlowProcessorContext.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessorContext][string:SetReason]
GameFlowProcessorContext.SetReason = function(self, reason)
  self._reason = reason
end

-- Original source @GameFlowProcessorContext.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessorContext][string:SetGameFlowType]
GameFlowProcessorContext.SetGameFlowType = function(self, type)
  self._gameflowType = type
end

-- Original source @GameFlowProcessorContext.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessorContext][string:GetReason]
GameFlowProcessorContext.GetReason = function(self)
  return self._reason
end

-- Original source @GameFlowProcessorContext.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.GameFlowProcessorContext][string:GetGameFlowType]
GameFlowProcessorContext.GetGameFlowType = function(self)
  return self._gameflowType
end

return GameFlowProcessorContext
