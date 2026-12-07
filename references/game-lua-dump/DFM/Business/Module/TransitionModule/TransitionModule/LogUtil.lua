-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TransitionModule.TransitionModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TransitionModule = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnInitModule].<upvalue:(*no name)>.<upvalue:(*no name)>
TransitionModule.OnInitModule = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:ShowLoadingDebugPanel].<upvalue:(*no name)>
TransitionModule.ShowLoadingDebugPanel = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.TransitionModule][string:OnCultureChanged].<upvalue:(*no name)>
TransitionModule.OnCultureChanged = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return TransitionModule
