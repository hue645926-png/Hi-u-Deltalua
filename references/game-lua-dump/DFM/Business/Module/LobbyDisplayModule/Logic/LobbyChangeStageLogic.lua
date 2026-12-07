-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyDisplayModule.Logic.LobbyChangeStageLogic
-- Debug sources: @LobbyChangeStageLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyChangeStageLogic = {}

-- Original source @LobbyChangeStageLogic.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyChangeStageLogic][string:CloseLobbyStage]
LobbyChangeStageLogic.CloseLobbyStage = function()
  logwarning("LobbyChangeStageLogic.CloseLobbyStage")
  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallMain, false, LobbyChangeStageLogic.OnLobbyUnloadSteamLevelFin, nil)
  Module.LobbyDisplay.Field:ClearLobbyLevel()
end

-- Original source @LobbyChangeStageLogic.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyChangeStageLogic][string:OnLobbyUnloadSteamLevelFin]
LobbyChangeStageLogic.OnLobbyUnloadSteamLevelFin = function(preLevelName)
  logwarning("LobbyChangeStageLogic.OnLobbyUnloadSteamLevelFin:", preLevelName)
end

return LobbyChangeStageLogic
