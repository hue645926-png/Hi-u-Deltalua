-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarLoadLogic
-- Debug sources: @CommonBarLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarLoadLogic = {}

-- Original source @CommonBarLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarLoadLogic][string:OnLoadingGame2FrontendProcess]
CommonBarLoadLogic.OnLoadingGame2FrontendProcess = function()
  CommonBarLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @CommonBarLoadLogic.lua, lines 19-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarLoadLogic][string:OnLoadingToFrontEndProcess]
CommonBarLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.CurrencyIconNum
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
  if DFHD_LUA == 1 then
    local loadingHDUIIdList = {
      UIName2ID.TopBarHD,
      UIName2ID.BottomBarHD
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingHDUIIdList)
  end
end

-- Original source @CommonBarLoadLogic.lua, lines 35-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarLoadLogic][string:OnLoadingFrontend2GameProcess]
CommonBarLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return CommonBarLoadLogic
