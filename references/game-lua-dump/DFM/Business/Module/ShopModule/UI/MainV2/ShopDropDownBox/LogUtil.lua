-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopDropDownBox = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_CommonInitSubTabListByParams].<upvalue:logwarning>
ShopDropDownBox.CommonInitSubTabListByParams = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:SendLogAnalysis].<upvalue:logerror>
ShopDropDownBox.SendLogAnalysis = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ShopDropDownBox
