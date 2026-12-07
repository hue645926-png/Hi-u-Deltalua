-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic
-- Debug sources: @PreloadCheckLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreloadCheckLogic = {}

-- Original source @PreloadCheckLogic.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:GetMatchGameMode]
PreloadCheckLogic.GetMatchGameMode = function()
  local matchServer = rawget(Server, "MatchServer")
  local modeInfo = matchServer and matchServer:GetMatchModeInfo()
  local gameMode = modeInfo and modeInfo.game_mode
  return gameMode or -1
end

-- Original source @PreloadCheckLogic.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:CheckMatchIsSOL]
PreloadCheckLogic.CheckMatchIsSOL = function()
  return PreloadCheckLogic.GetMatchGameMode() == MatchGameMode.WorldGameMode
end

-- Original source @PreloadCheckLogic.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:CheckMatchIsMP]
PreloadCheckLogic.CheckMatchIsMP = function()
  return PreloadCheckLogic.GetMatchGameMode() == MatchGameMode.TDMGameMode
end

-- Original source @PreloadCheckLogic.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:CheckIsSOLOrIntro]
PreloadCheckLogic.CheckIsSOLOrIntro = function()
  return InGameController:Get():IsSOLMode() or InGameController:Get():IsIntro() or InGameController:Get():IsRaid() or PreloadCheckLogic.CheckMatchIsSOL()
end

-- Original source @PreloadCheckLogic.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:CheckIsSOLSettlement]
PreloadCheckLogic.CheckIsSOLSettlement = function()
  return Server.SettlementServer:IsInSOLSettlement()
end

-- Original source @PreloadCheckLogic.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:CheckIsMPMode]
PreloadCheckLogic.CheckIsMPMode = function()
  return InGameController:Get():IsMPMode() or PreloadCheckLogic.CheckMatchIsMP()
end

-- Original source @PreloadCheckLogic.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:CheckIsBattleField]
PreloadCheckLogic.CheckIsBattleField = function()
  return InGameController:Get():IsBattleField() or Server.GameModeServer:IsBattleField()
end

-- Original source @PreloadCheckLogic.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:CheckIsBreakThrough]
PreloadCheckLogic.CheckIsBreakThrough = function()
  return InGameController:Get():IsBreakThrough() or Server.GameModeServer:IsBreakThrough()
end

-- Original source @PreloadCheckLogic.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreloadCheckLogic][string:CheckIsArenaMode]
PreloadCheckLogic.CheckIsArenaMode = function()
  return InGameController:Get():IsArena() or Server.GameModeServer:IsArena()
end

return PreloadCheckLogic
