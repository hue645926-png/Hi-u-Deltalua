-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLoadLogic
-- Debug sources: @RoleInfoLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoleInfoLoadLogic = {}

-- Original source @RoleInfoLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLoadLogic][string:OnLoadingGame2FrontendProcess]
RoleInfoLoadLogic.OnLoadingGame2FrontendProcess = function()
  RoleInfoLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @RoleInfoLoadLogic.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLoadLogic][string:OnLoadingToFrontEndProcess]
RoleInfoLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.RoleInfoMainPanel
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @RoleInfoLoadLogic.lua, lines 27-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLoadLogic][string:OnLoadingFrontend2GameProcess]
RoleInfoLoadLogic.OnLoadingFrontend2GameProcess = function(gameFlowType)
end

return RoleInfoLoadLogic
