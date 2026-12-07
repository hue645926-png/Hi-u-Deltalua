-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoreModule.Logic.StoreLoadLogic
-- Debug sources: @StoreLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreLoadLogic = {}

-- Original source @StoreLoadLogic.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLoadLogic][string:OnLoadingGame2FrontendProcess]
StoreLoadLogic.OnLoadingGame2FrontendProcess = function()
  StoreLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @StoreLoadLogic.lua, lines 20-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLoadLogic][string:OnLoadingToFrontEndProcess]
StoreLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.StoreMainPanel
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @StoreLoadLogic.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StoreLoadLogic][string:OnLoadingFrontend2GameProcess]
StoreLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return StoreLoadLogic
