-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseEquipPanel = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:SetScrollEnable].<upvalue:loginfo>
WarehouseEquipPanel.SetScrollEnable = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return WarehouseEquipPanel
