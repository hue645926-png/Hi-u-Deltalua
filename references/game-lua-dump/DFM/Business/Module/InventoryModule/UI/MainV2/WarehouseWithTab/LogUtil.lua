-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseWithTab = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:ShowExtArrangePanel].<upvalue:loginfo>
WarehouseWithTab.ShowExtArrangePanel = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnSellBtnClicked].<upvalue:logerror>
WarehouseWithTab.OnSellBtnClicked = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return WarehouseWithTab
