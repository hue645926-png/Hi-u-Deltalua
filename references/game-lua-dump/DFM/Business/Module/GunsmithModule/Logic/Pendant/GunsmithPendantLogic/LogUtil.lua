-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPendantLogic = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalSetDefaultSkinCmd].<upvalue:logwarning>
GunsmithPendantLogic.InternalSetDefaultSkinCmd = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetPakCategoryByPendantID].<upvalue:logerror>
GunsmithPendantLogic.GetPakCategoryByPendantID = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return GunsmithPendantLogic
