-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TournamentModule.Logic.TournamentLoadLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentLoadLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLoadLogic][string:OnLoadingToFrontEndProcess].<upvalue:loginfo>
TournamentLoadLogic.OnLoadingToFrontEndProcess = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return TournamentLoadLogic
