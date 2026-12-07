-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BottomBarHD2 = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnHide].<upvalue:romzhang_>.<upvalue:loginfo>
BottomBarHD2.OnHide = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_OnStackBack].<upvalue:logwarning>
BottomBarHD2.OnStackBack = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return BottomBarHD2
