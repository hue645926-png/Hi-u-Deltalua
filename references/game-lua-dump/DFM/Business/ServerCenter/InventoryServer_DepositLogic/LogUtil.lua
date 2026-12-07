-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_DepositLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_DepositLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetAvailableExtIdOfContainer].<upvalue:loginfo>
InventoryServer_DepositLogic.GetAvailableExtIdOfContainer = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return InventoryServer_DepositLogic
