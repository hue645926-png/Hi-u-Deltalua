-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLoadLogic
-- Debug sources: @SystemSettingLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingLoadLogic = {}

-- Original source @SystemSettingLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLoadLogic][string:OnLoadingGame2FrontendProcess]
SystemSettingLoadLogic.OnLoadingGame2FrontendProcess = function()
  SystemSettingLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @SystemSettingLoadLogic.lua, lines 19-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLoadLogic][string:OnLoadingToFrontEndProcess]
SystemSettingLoadLogic.OnLoadingToFrontEndProcess = function()
  if DFHD_LUA == 1 then
    local loadingHDUIIdList = {
      UIName2ID.SystemSettingHDEntrance,
      UIName2ID.SystemSettingHDMainView,
      UIName2ID.LobbyBHDSystemSettingMainView
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingHDUIIdList)
  else
    local loadingUIIdList = {
      UIName2ID.SystemSettingMainView
    }
    if not Facade.UIManager:GetIsLowMemoryState() then
      Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
    end
  end
end

-- Original source @SystemSettingLoadLogic.lua, lines 41-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLoadLogic][string:OnLoadingFrontend2GameProcess]
SystemSettingLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return SystemSettingLoadLogic
