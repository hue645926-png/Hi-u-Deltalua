-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeHouseTipsHD = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_IsMapSelected].<upvalue:loginfo>
SafeHouseTipsHD.IsMapSelected = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_UpdateMatchTime].<upvalue:logwarning>
SafeHouseTipsHD.UpdateMatchTime = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_IsMapSelected].<upvalue:logerror>
SafeHouseTipsHD.IsMapSelected__L398_402 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return SafeHouseTipsHD
