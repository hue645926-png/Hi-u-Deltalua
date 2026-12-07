-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ExchangeLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExchangeLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:DoExchangePropProcess].<upvalue:xxww_>.<upvalue:loginfo>
ExchangeLogic.DoExchangePropProcess = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:TryCompleteExchangeCostItemList].<upvalue:logwarning>
ExchangeLogic.TryCompleteExchangeCostItemList = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:CheckEnoughExchangeMultiProp].<upvalue:logerror>
ExchangeLogic.CheckEnoughExchangeMultiProp = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ExchangeLogic
