-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.EsportsModule.EsportsModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsModule = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnInitModule].<upvalue:(*no name)>.<upvalue:(*no name)>
EsportsModule.OnInitModule = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.EsportsModule][string:OnGameFlowChangeLeave].<upvalue:(*no name)>.<upvalue:(*no name)>
EsportsModule.OnGameFlowChangeLeave = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return EsportsModule
