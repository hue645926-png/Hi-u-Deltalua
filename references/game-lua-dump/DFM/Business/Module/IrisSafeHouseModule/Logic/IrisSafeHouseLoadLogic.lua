-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseLoadLogic
-- Debug sources: @IrisSafeHouseLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseLoadLogic = {}

-- Original source @IrisSafeHouseLoadLogic.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseLoadLogic][string:OnLoadingGame2FrontendProcess]
IrisSafeHouseLoadLogic.OnLoadingGame2FrontendProcess = function()
  IrisSafeHouseLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @IrisSafeHouseLoadLogic.lua, lines 18-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseLoadLogic][string:OnLoadingToFrontEndProcess]
IrisSafeHouseLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.StarLinkView
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
  if DFHD_LUA == 1 then
    HDIrisSafeHouseUINavLogic.PreloadUIAssets()
  end
end

-- Original source @IrisSafeHouseLoadLogic.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseLoadLogic][string:OnLoadingFrontend2GameProcess]
IrisSafeHouseLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return IrisSafeHouseLoadLogic
