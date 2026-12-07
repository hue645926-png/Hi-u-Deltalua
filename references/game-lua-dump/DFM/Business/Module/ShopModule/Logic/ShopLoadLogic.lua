-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ShopLoadLogic
-- Debug sources: @ShopLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopLoadLogic = {}

-- Original source @ShopLoadLogic.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLoadLogic][string:OnLoadingGame2FrontendProcess]
ShopLoadLogic.OnLoadingGame2FrontendProcess = function()
  ShopLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @ShopLoadLogic.lua, lines 20-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLoadLogic][string:OnLoadingToFrontEndProcess]
ShopLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.ShopMainPanel,
    UIName2ID.ShopChooseMerchantView
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @ShopLoadLogic.lua, lines 29-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLoadLogic][string:OnLoadingFrontend2GameProcess]
ShopLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return ShopLoadLogic
