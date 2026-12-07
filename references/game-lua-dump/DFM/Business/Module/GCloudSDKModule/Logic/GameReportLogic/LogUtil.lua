-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameReportLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic][string:ReportRevenue].<upvalue:loginfo>
GameReportLogic.ReportRevenue = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GameReportLogic][string:ReportRevenue].<upvalue:logerror>
GameReportLogic.ReportRevenue__L398_402 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return GameReportLogic
