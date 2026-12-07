-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPurchaseProcessor4Chal_truncated = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>][string:ProcessPartBuy].<upvalue:logerror>
GunsmithPurchaseProcessor4Chal_truncated.ProcessPartBuy = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return GunsmithPurchaseProcessor4Chal_truncated
