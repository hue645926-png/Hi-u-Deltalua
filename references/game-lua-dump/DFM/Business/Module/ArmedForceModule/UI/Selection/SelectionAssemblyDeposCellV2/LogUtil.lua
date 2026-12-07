-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SelectionAssemblyDeposCellV2 = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV2][string:_UpdatePlayerItemView].<upvalue:logerror>
SelectionAssemblyDeposCellV2.UpdatePlayerItemView = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return SelectionAssemblyDeposCellV2
