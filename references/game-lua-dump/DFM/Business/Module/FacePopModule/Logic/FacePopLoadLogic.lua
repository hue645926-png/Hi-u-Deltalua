-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FacePopModule.Logic.FacePopLoadLogic
-- Debug sources: @FacePopLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FacePopLoadLogic = {}

-- Original source @FacePopLoadLogic.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLoadLogic][string:OnLoadingGame2FrontendProcess]
FacePopLoadLogic.OnLoadingGame2FrontendProcess = function(gameflow)
  FacePopLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @FacePopLoadLogic.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLoadLogic][string:OnLoadingToFrontEndProcess]
FacePopLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIList = {
    UIName2ID.PosterMain,
    UIName2ID.PosterPanel
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIList)
end

-- Original source @FacePopLoadLogic.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLoadLogic][string:OnLoadingFrontend2GameProcess]
FacePopLoadLogic.OnLoadingFrontend2GameProcess = function(gameflow)
end

return FacePopLoadLogic
