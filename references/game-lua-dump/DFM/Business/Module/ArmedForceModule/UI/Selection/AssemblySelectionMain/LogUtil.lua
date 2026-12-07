-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblySelectionMain = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_InternalCheckWeaponPartDownload].<upvalue:(*no name)>
AssemblySelectionMain.InternalCheckWeaponPartDownload = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnAssemblyBtnClicked].<upvalue:(*no name)>
AssemblySelectionMain.OnAssemblyBtnClicked = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_SetLimitGroupDataMap].<upvalue:(*no name)>
AssemblySelectionMain.SetLimitGroupDataMap = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return AssemblySelectionMain
