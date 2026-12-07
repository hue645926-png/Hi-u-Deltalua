-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.EsportsServer
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsServer = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnLoadingFrontend2Game].<upvalue:log>.<upvalue:loginfo>
EsportsServer.OnLoadingFrontend2Game = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetWelcomeRewardList].<upvalue:logerr>.<upvalue:logerror>
EsportsServer.GetWelcomeRewardList = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return EsportsServer
