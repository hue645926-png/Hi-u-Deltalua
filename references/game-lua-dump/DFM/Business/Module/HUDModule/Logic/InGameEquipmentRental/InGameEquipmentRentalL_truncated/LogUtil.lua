-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameEquipmentRentalL_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:PreCreateUIs].<upvalue:loginfo>
InGameEquipmentRentalL_truncated.PreCreateUIs = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GenSlotGroupData].<upvalue:logwarning>
InGameEquipmentRentalL_truncated.GenSlotGroupData = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.InGameEquipmentRental.InGameEquipmentRentalL<truncated>][string:GenSlotGroupData].<upvalue:logerror>
InGameEquipmentRentalL_truncated.GenSlotGroupData__L398_402 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return InGameEquipmentRentalL_truncated
