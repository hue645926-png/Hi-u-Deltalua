-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BackRootLayerController = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:_OnBackRootUIListChanged].<upvalue:loginfo>
BackRootLayerController.OnBackRootUIListChanged = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackRootLayerController][string:_OnBackRootUIListChanged].<upvalue:logwarning>
BackRootLayerController.OnBackRootUIListChanged__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return BackRootLayerController
