-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentAdapter_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:OnWeaponCheckedIndexChanged].<upvalue:loginfo>
ItemDetailContentAdapter_truncated.OnWeaponCheckedIndexChanged = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_ShowWeaponPrepare].<upvalue:logerror>
ItemDetailContentAdapter_truncated.ShowWeaponPrepare = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ItemDetailContentAdapter_truncated
