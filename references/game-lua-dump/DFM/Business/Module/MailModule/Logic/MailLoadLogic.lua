-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MailModule.Logic.MailLoadLogic
-- Debug sources: @MailLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MailLoadLogic = {}

-- Original source @MailLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailLoadLogic][string:OnLoadingGame2FrontendProcess]
MailLoadLogic.OnLoadingGame2FrontendProcess = function()
  MailLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @MailLoadLogic.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailLoadLogic][string:OnLoadingToFrontEndProcess]
MailLoadLogic.OnLoadingToFrontEndProcess = function()
  local loadingUIIdList = {
    UIName2ID.SocialMainPanel
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @MailLoadLogic.lua, lines 27-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailLoadLogic][string:OnLoadingFrontend2GameProcess]
MailLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return MailLoadLogic
