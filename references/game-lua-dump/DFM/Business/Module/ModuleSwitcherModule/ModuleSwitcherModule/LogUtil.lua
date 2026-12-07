-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleSwitcherModule = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:ReqModuleSwitcher].<upvalue:logwarning>
ModuleSwitcherModule.ReqModuleSwitcher = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return ModuleSwitcherModule
