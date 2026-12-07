-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPurchaseProcessor4SOL = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:ProcessSinglePartBuy].<upvalue:logwarning>
GunsmithPurchaseProcessor4SOL.ProcessSinglePartBuy = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return GunsmithPurchaseProcessor4SOL
