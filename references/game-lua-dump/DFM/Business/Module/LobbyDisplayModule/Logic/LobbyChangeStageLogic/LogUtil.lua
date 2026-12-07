-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyDisplayModule.Logic.LobbyChangeStageLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyChangeStageLogic = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyChangeStageLogic][string:OnLobbyUnloadSteamLevelFin].<upvalue:logwarning>
LobbyChangeStageLogic.OnLobbyUnloadSteamLevelFin = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return LobbyChangeStageLogic
