-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpRouteModule.JumpRouteConfig
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpRouteConfig = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2IsValidJumpFunc].<metatable>[string:__index].<upvalue:logwarning>
JumpRouteConfig.ModuleName2IsValidJumpFunc_index = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteConfig][string:ModuleName2GetRewardDisplayTypeFunc][string:Hero].<upvalue:logerror>
JumpRouteConfig.ModuleName2GetRewardDisplayTypeFunc_Hero = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return JumpRouteConfig
