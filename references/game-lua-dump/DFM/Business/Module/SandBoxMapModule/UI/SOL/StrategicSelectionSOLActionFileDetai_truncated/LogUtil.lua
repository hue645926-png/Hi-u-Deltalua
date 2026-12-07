-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StrategicSelectionSOLActionFileDetai_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:OnMapBoardInfoUpdated].<upvalue:loginfo>
StrategicSelectionSOLActionFileDetai_truncated.OnMapBoardInfoUpdated = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:OnConfirmBtnClicked].<upvalue:logwarning>
StrategicSelectionSOLActionFileDetai_truncated.OnConfirmBtnClicked = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return StrategicSelectionSOLActionFileDetai_truncated
