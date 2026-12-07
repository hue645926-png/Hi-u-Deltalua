-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PayModule.Logic.PayLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PayLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:Recharge].<upvalue:loginfo>
PayLogic.Recharge = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:OnRecvBalanceData].<upvalue:logwarning>
PayLogic.OnRecvBalanceData = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.PayLogic][string:GetCachedProductId].<upvalue:logerror>
PayLogic.GetCachedProductId = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return PayLogic
