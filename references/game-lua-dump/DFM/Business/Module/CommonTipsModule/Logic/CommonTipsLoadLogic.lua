-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.Logic.CommonTipsLoadLogic
-- Debug sources: @CommonTipsLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsLoadLogic = {}

-- Original source @CommonTipsLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.Logic.CommonTipsLoadLogic][string:OnLoadingGame2FrontendProcess]
CommonTipsLoadLogic.OnLoadingGame2FrontendProcess = function()
  CommonTipsLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @CommonTipsLoadLogic.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.Logic.CommonTipsLoadLogic][string:OnLoadingToFrontEndProcess]
CommonTipsLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.NetworkLoadingPanel
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @CommonTipsLoadLogic.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.Logic.CommonTipsLoadLogic][string:OnLoadingFrontend2GameProcess]
CommonTipsLoadLogic.OnLoadingFrontend2GameProcess = function()
  local loadingUIIdList = {
    UIName2ID.CommonHudTips
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

return CommonTipsLoadLogic
