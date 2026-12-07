-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.Logic.CollectionLoadLogic
-- Debug sources: @CollectionLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionLoadLogic = {}

-- Original source @CollectionLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLoadLogic][string:OnLoadingGame2FrontendProcess]
CollectionLoadLogic.OnLoadingGame2FrontendProcess = function()
  CollectionLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @CollectionLoadLogic.lua, lines 19-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLoadLogic][string:OnLoadingToFrontEndProcess]
CollectionLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.CollectionMainPanel,
    UIName2ID.CollectionsPagePanel,
    UIName2ID.CollectionsWeaponSkinPagePanel,
    UIName2ID.CollectionsMeleeSkinPagePanel,
    UIName2ID.CollectionWeaponSkinDetailPage,
    UIName2ID.CollectionMysticalSkinWorkshopPagePanel,
    UIName2ID.CollectionMysticalHallPagePanel
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @CollectionLoadLogic.lua, lines 33-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLoadLogic][string:OnLoadingFrontend2GameProcess]
CollectionLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return CollectionLoadLogic
