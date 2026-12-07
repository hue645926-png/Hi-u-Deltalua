-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSkinLogic = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:SetGunsmithSkinDefaultMainItemUIData4SkinInfo].<upvalue:logerror>
GunsmithSkinLogic.SetGunsmithSkinDefaultMainItemUIData4SkinInfo = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return GunsmithSkinLogic
