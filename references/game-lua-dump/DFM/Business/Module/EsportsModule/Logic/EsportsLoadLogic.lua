-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.EsportsModule.Logic.EsportsLoadLogic
-- Debug sources: @EsportsLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsLoadLogic = {}

-- Original source @EsportsLoadLogic.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLoadLogic][string:OnLoadingGame2FrontendProcess]
EsportsLoadLogic.OnLoadingGame2FrontendProcess = function()
  EsportsLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @EsportsLoadLogic.lua, lines 19-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLoadLogic][string:OnLoadingToFrontEndProcess]
EsportsLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {}
  Facade.UIManager:PreloadLoadingUIAssetList(loadingUIIdList)
  if DFHD_LUA == 1 then
    local loadingHDUIIdList = {}
    Facade.UIManager:PreloadLoadingUIAssetList(loadingHDUIIdList)
  end
end

-- Original source @EsportsLoadLogic.lua, lines 34-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.Logic.EsportsLoadLogic][string:OnLoadingFrontend2GameProcess]
EsportsLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return EsportsLoadLogic
