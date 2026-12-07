-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MatchGameFlowLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:RemoveListeners].<upvalue:loginfo>
MatchGameFlowLogic.RemoveListeners = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:EnterGameFlow].<upvalue:logwarning>
MatchGameFlowLogic.EnterGameFlow = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:UpdatePlayerStateInfo].<upvalue:logerror>
MatchGameFlowLogic.UpdatePlayerStateInfo = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return MatchGameFlowLogic
