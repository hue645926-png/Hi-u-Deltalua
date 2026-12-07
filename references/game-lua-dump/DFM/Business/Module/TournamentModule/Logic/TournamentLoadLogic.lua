-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TournamentModule.Logic.TournamentLoadLogic
-- Debug sources: @TournamentLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentLoadLogic = {}

-- Original source @TournamentLoadLogic.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLoadLogic][string:OnLoadingLogin2FrontendProcess]
TournamentLoadLogic.OnLoadingLogin2FrontendProcess = function()
  loginfo("TournamentLoadLogic.OnLoadingLogin2FrontendProcess ")
  TournamentLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @TournamentLoadLogic.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLoadLogic][string:OnLoadingGame2FrontendProcess]
TournamentLoadLogic.OnLoadingGame2FrontendProcess = function()
  loginfo("TournamentLoadLogic.OnLoadingGame2FrontendProcess ")
  TournamentLoadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @TournamentLoadLogic.lua, lines 23-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLoadLogic][string:OnLoadingToFrontEndProcess]
TournamentLoadLogic.OnLoadingToFrontEndProcess = function()
  loginfo("TournamentLoadLogic.OnLoadingToFrontEndProcess ")
  if DFHD_LUA == 1 then
  else
    local loadingMobileUIIdList = {
      UIName2ID.TournamentMainPanel
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingMobileUIIdList)
  end
end

-- Original source @TournamentLoadLogic.lua, lines 39-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLoadLogic][string:OnLoadingFrontend2GameProcess]
TournamentLoadLogic.OnLoadingFrontend2GameProcess = function()
end

return TournamentLoadLogic
