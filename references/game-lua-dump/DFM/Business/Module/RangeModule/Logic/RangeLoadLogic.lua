-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Logic.RangeLoadLogic
-- Debug sources: @RangeLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeLoadLogic = {}

-- Original source @RangeLoadLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLoadLogic][string:OnLoadingGame2FrontendProcess]
RangeLoadLogic.OnLoadingGame2FrontendProcess = function()
  RangeLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @RangeLoadLogic.lua, lines 17-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLoadLogic][string:OnLoadingFrontend2GameProcess]
RangeLoadLogic.OnLoadingFrontend2GameProcess = function()
end

-- Original source @RangeLoadLogic.lua, lines 20-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLoadLogic][string:OnLoadingToFrontEndProcess]
RangeLoadLogic.OnLoadingToFrontEndProcess = function()
  if IsHD() then
    local loadingHDUIIdList = {
      UIName2ID.RangeEquipView
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingHDUIIdList)
  end
end

return RangeLoadLogic
