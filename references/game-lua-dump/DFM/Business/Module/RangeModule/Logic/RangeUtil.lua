-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Logic.RangeUtil
-- Debug sources: @RangeUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeUtil = {}

-- Original source @RangeUtil.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeUtil][string:TryCancelAiming]
RangeUtil.TryCancelAiming = function()
  local dfmCharacter = InGameController:Get():GetGPCharacter()
  USafeHouseRangeUtil.CancelCharacterAiming(dfmCharacter)
end

return RangeUtil
