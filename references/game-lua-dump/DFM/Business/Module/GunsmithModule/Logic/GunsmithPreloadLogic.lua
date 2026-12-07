-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithPreloadLogic
-- Debug sources: @GunsmithPreloadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPreloadLogic = {}

-- Original source @GunsmithPreloadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithPreloadLogic][string:OnLoadingGame2FrontendProcess]
GunsmithPreloadLogic.OnLoadingGame2FrontendProcess = function()
  GunsmithPreloadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @GunsmithPreloadLogic.lua, lines 19-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithPreloadLogic][string:OnLoadingToFrontEndProcess]
GunsmithPreloadLogic.OnLoadingToFrontEndProcess = function()
  local list = {
    UIName2ID.GunsmithSOLInspectorMainUI,
    UIName2ID.GunsmithMainUI,
    UIName2ID.GunsmithMainPreviewUI,
    UIName2ID.GunsmithPartMainUI
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(list)
end

-- Original source @GunsmithPreloadLogic.lua, lines 29-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithPreloadLogic][string:OnLoadingFrontend2GameProcess]
GunsmithPreloadLogic.OnLoadingFrontend2GameProcess = function()
end

return GunsmithPreloadLogic
