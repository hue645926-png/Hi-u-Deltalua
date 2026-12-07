-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SafeModule.SafeModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeModule = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowAccountProtectionWindow].<upvalue:loginfo>
SafeModule.ShowAccountProtectionWindow = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowSecondPwdVerifyPanel].<upvalue:logerror>
SafeModule.ShowSecondPwdVerifyPanel = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return SafeModule
