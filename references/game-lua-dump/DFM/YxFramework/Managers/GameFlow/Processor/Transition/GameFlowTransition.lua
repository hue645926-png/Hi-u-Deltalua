-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition
-- Debug sources: @GameFlowTransition.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowTransition = {}

-- Original source @GameFlowTransition.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition][string:Ctor]
GameFlowTransition.Ctor = function(self)
  self._white_list_gameflowtype = {}
  self:OnInitialize()
end

-- Original source @GameFlowTransition.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition][string:Destroy]
GameFlowTransition.Destroy = function(self)
end

-- Original source @GameFlowTransition.lua, lines 22-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition][string:IsTrigger]
GameFlowTransition.IsTrigger = function(self, context)
  if context == nil then
    return
  end
  local reason = context:GetReason()
  if reason ~= EGameFlowDefine.EGameFlowUpdateReason.Enter then
    return
  end
  local gameFlowType = context:GetGameFlowType()
  local bMatched = self:GetIsMatchedWhitelist(gameFlowType)
  return bMatched
end

-- Original source @GameFlowTransition.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition][string:AddWhiteList]
GameFlowTransition.AddWhiteList = function(self, gameFlowType)
  table.insert(self._white_list_gameflowtype, gameFlowType)
end

-- Original source @GameFlowTransition.lua, lines 44-55.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition][string:GetIsMatchedWhitelist]
GameFlowTransition.GetIsMatchedWhitelist = function(self, gameFlowType)
  if self._white_list_gameflowtype == nil then
    return false
  end
  for index, value in ipairs(self._white_list_gameflowtype) do
    if value == gameFlowType then
      return true
    end
  end
  return false
end

return GameFlowTransition
