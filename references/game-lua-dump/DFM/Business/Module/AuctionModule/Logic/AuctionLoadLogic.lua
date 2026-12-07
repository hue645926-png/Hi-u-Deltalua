-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.AuctionModule.Logic.AuctionLoadLogic
-- Debug sources: @AuctionLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AuctionLoadLogic = {}

-- Original source @AuctionLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLoadLogic][string:OnLoadingGame2FrontendProcess]
AuctionLoadLogic.OnLoadingGame2FrontendProcess = function()
  AuctionLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @AuctionLoadLogic.lua, lines 19-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLoadLogic][string:OnLoadingToFrontEndProcess]
AuctionLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.AuctionMainPanel,
    UIName2ID.AuctionBuyView,
    UIName2ID.AuctionSellView,
    UIName2ID.AuctionRecordView
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @AuctionLoadLogic.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.AuctionModule.Logic.AuctionLoadLogic][string:OnLoadingFrontend2GameProcess]
AuctionLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return AuctionLoadLogic
