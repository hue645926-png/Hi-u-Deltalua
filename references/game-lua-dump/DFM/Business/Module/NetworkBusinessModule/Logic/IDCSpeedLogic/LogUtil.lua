-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IDCSpeedLogic = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_CreateReportHandle].<upvalue:logwarning>
IDCSpeedLogic.CreateReportHandle = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.Logic.IDCSpeedLogic][string:_UpdateIdcSetting].<upvalue:logerror>
IDCSpeedLogic.UpdateIdcSetting = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return IDCSpeedLogic
