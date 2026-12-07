-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.Logic.HeroLoadLogic
-- Debug sources: @HeroLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroLoadLogic = {}

-- Original source @HeroLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLoadLogic][string:OnLoadingGame2FrontendProcess]
HeroLoadLogic.OnLoadingGame2FrontendProcess = function()
  HeroLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @HeroLoadLogic.lua, lines 19-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLoadLogic][string:OnLoadingToFrontEndProcess]
HeroLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.HeroMainPanel,
    UIName2ID.HeroAppearancePanel,
    UIName2ID.HeroSkillDetailView,
    UIName2ID.HeroMainViewHeroItem,
    UIName2ID.HeroMainTabView,
    UIName2ID.HeroSkillInfoPanel,
    UIName2ID.HeroAppearanceFashionItem
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @HeroLoadLogic.lua, lines 35-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.Logic.HeroLoadLogic][string:OnLoadingFrontend2GameProcess]
HeroLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return HeroLoadLogic
