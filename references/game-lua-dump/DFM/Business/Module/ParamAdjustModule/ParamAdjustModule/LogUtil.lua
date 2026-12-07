-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ParamAdjustModule.ParamAdjustModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ParamAdjustModule = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:SetupConfigByHardDriveType].<upvalue:logerror>
ParamAdjustModule.SetupConfigByHardDriveType = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ParamAdjustModule
