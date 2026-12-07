-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.Logic.LootingLoadLogic
-- Debug sources: @LootingLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingLoadLogic = {}

-- Original source @LootingLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingLoadLogic][string:OnLoadingGame2FrontendProcess]
LootingLoadLogic.OnLoadingGame2FrontendProcess = function()
  LootingLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @LootingLoadLogic.lua, lines 19-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingLoadLogic][string:OnLoadingToFrontEndProcess]
LootingLoadLogic.OnLoadingToFrontEndProcess = function()
end

-- Original source @LootingLoadLogic.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingLoadLogic][string:OnLoadingFrontend2GameProcess]
LootingLoadLogic.OnLoadingFrontend2GameProcess = function()
  local loadingUIIdList = {
    UIName2ID.InvSlotView,
    UIName2ID.ItemSimpleView
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

return LootingLoadLogic
