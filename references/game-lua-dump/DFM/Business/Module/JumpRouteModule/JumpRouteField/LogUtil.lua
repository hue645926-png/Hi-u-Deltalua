-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpRouteModule.JumpRouteField
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpRouteField = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteField][string:GetChannelInfosByRewardId].<upvalue:logerror>
JumpRouteField.GetChannelInfosByRewardId = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return JumpRouteField
