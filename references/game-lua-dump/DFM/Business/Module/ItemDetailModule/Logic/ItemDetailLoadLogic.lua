-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLoadLogic
-- Debug sources: @ItemDetailLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailLoadLogic = {}

-- Original source @ItemDetailLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLoadLogic][string:OnLoadingGame2FrontendProcess]
ItemDetailLoadLogic.OnLoadingGame2FrontendProcess = function()
  ItemDetailLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @ItemDetailLoadLogic.lua, lines 23-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLoadLogic][string:OnLoadingToFrontEndProcess]
ItemDetailLoadLogic.OnLoadingToFrontEndProcess = function()
  if DFHD_LUA == 1 then
    local loadingHDUIIdList = {
      UIName2ID.ItemDetailContentWeapon
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingHDUIIdList)
  else
    local loadingUIIdList = {
      UIName2ID.ItemDetailContentWeapon
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
  end
end

return ItemDetailLoadLogic
