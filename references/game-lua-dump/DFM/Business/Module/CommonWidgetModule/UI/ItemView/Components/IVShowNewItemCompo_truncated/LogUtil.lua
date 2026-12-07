-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVShowNewItemCompo<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVShowNewItemCompo_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVShowNewItemCompo<truncated>][string:Ctor].<upvalue:loginfo>
IVShowNewItemCompo_truncated.Ctor = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return IVShowNewItemCompo_truncated
