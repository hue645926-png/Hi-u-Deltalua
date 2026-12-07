-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.Logic.InventoryLoadLogic
-- Debug sources: @InventoryLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryLoadLogic = {}

-- Original source @InventoryLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryLoadLogic][string:OnLoadingGame2FrontendProcess]
InventoryLoadLogic.OnLoadingGame2FrontendProcess = function()
  InventoryLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @InventoryLoadLogic.lua, lines 19-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryLoadLogic][string:OnLoadingToFrontEndProcess]
InventoryLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.WarehouseMain
  }
  if IsHD() then
    table.insert(loadingUIIdList, UIName2ID.IVCommonBlankItemTemplate)
  end
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @InventoryLoadLogic.lua, lines 30-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryLoadLogic][string:OnLoadingFrontend2GameProcess]
InventoryLoadLogic.OnLoadingFrontend2GameProcess = function()
  if DFHD_LUA == 1 then
    local loadingHDUIIdList = {
      UIName2ID.IVCommonBlankItemTemplate
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingHDUIIdList)
  end
end

return InventoryLoadLogic
