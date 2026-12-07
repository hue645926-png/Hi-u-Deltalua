-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentEventLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:OnTournamentInfoUpdated].<upvalue:loginfo>
TournamentEventLogic.OnTournamentInfoUpdated = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:TryOpenRestartWindow].<upvalue:logwarning>
TournamentEventLogic.TryOpenRestartWindow = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentEventLogic][string:TryOpenRestartWindow].<upvalue:logerror>
TournamentEventLogic.TryOpenRestartWindow__L398_402 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return TournamentEventLogic
