-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentMedicineAndFood = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood][string:_SetDeployVehicleDetail].<upvalue:logwarning>
ItemDetailContentMedicineAndFood.SetDeployVehicleDetail = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return ItemDetailContentMedicineAndFood
