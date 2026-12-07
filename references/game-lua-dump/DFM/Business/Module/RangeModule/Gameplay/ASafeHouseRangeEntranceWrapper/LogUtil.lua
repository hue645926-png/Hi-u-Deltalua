-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Gameplay.ASafeHouseRangeEntranceWrapper
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ASafeHouseRangeEntranceWrapper = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafeHouseRangeEntranceWrapper][string:Ctor].<upvalue:log>.<upvalue:loginfo>
ASafeHouseRangeEntranceWrapper.Ctor = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return ASafeHouseRangeEntranceWrapper
