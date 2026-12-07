-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Logic.RangeLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:CheckRangePakDownload].<upvalue:(*no name)>.<upvalue:(*no name)>
RangeLogic.CheckRangePakDownload = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ProcessCommercializationAsset].<upvalue:(*no name)>
RangeLogic.ProcessCommercializationAsset = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_DebugPrintDisplayInput].<upvalue:(*no name)>
RangeLogic.DebugPrintDisplayInput = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return RangeLogic
