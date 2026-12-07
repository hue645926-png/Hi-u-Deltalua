-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopPrestigeUnlockMerchantView = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:OnProcessItemWidget].<upvalue:loginfo>
ShopPrestigeUnlockMerchantView.OnProcessItemWidget = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:OnProcessItemWidget].<upvalue:logerror>
ShopPrestigeUnlockMerchantView.OnProcessItemWidget__L398_402 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ShopPrestigeUnlockMerchantView
