-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentAdapter = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:_InternaUpdateFinetuneBuffs].<upvalue:logwarning>
ItemDetailContentAdapter.InternaUpdateFinetuneBuffs = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter][string:_InternaBuffProcess].<upvalue:logerror>
ItemDetailContentAdapter.InternaBuffProcess = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ItemDetailContentAdapter
