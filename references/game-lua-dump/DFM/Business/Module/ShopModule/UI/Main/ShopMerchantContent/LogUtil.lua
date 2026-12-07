-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMerchantContent = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:RefreshScrollGridBox].<upvalue:loginfo>
ShopMerchantContent.RefreshScrollGridBox = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:JumpToTargetItemViewByExchangeId].<upvalue:logwarning>
ShopMerchantContent.JumpToTargetItemViewByExchangeId = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_FreshShopInfoShow].<upvalue:logerror>
ShopMerchantContent.FreshShopInfoShow = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ShopMerchantContent
