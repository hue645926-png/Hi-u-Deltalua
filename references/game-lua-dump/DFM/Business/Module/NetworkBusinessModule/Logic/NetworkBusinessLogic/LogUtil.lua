-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.Logic.NetworkBusinessLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkBusinessLogic = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.NetworkBusinessLogic][string:ReportXunYouTLog].<upvalue:logerror>
NetworkBusinessLogic.ReportXunYouTLog = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return NetworkBusinessLogic
