-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GameFlowGlobalConst.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowGlobalConst = {}

-- Original source @GameFlowGlobalConst.lua, lines 49-69.
-- First live path: PRIMARY._G[string:GF_CheckIsLoadingFlowType]
GameFlowGlobalConst.GF_CheckIsLoadingFlowType = function(gameFlowType)
  if gameFlowType == EGameFlowStageType.LoginToLobby or gameFlowType == EGameFlowStageType.LobbyToGame or gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.LoginToModeHall or gameFlowType == EGameFlowStageType.ModeHallToLobby or gameFlowType == EGameFlowStageType.ModeHallToSafeHouse or gameFlowType == EGameFlowStageType.SafeHouseToGame or gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.GameToGame or gameFlowType == EGameFlowStageType.LobbyToLogin or gameFlowType == EGameFlowStageType.BattleFieldToSafeHouse or gameFlowType == EGameFlowStageType.SafeHouseToBattleField or gameFlowType == EGameFlowStageType.LoginToBattleField or gameFlowType == EGameFlowStageType.LoginToSafeHouse or gameFlowType == EGameFlowStageType.LoginToIntro or gameFlowType == EGameFlowStageType.IntroToSafeHouse or gameFlowType == EGameFlowStageType.LoginToLobbyBHD or gameFlowType == EGameFlowStageType.ModeHallToLobbyBHD or gameFlowType == EGameFlowStageType.LobbyBHDToGame or gameFlowType == EGameFlowStageType.GameToLobbyBHD or gameFlowType == EGameFlowStageType.LobbyBHDToSafeHouse or gameFlowType == EGameFlowStageType.SafeHouseToLobbyBHD or gameFlowType == EGameFlowStageType.LobbyToLobbyBHD or gameFlowType == EGameFlowStageType.LobbyBHDToLobby or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge or gameFlowType == EGameFlowStageType.ModeHallToLobbySOLChallenge or gameFlowType == EGameFlowStageType.LobbyBHDToLobbySOLChallenge then
    return true
  else
    return false
  end
end

-- Original source @GameFlowGlobalConst.lua, lines 71-77.
-- First live path: PRIMARY._G[string:GF_CheckIsHallLobbyFlowType]
GameFlowGlobalConst.GF_CheckIsHallLobbyFlowType = function(gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.SafeHouse then
    return true
  else
    return false
  end
end

-- Original source @GameFlowGlobalConst.lua, lines 79-90.
-- First live path: PRIMARY._G[string:GF_CheckIsBHDInGameConnectType]
GameFlowGlobalConst.GF_CheckIsBHDInGameConnectType = function(eDFConnectBHDState)
  if eDFConnectBHDState == EDFConnectBHDState.WaitBHDStart or eDFConnectBHDState == EDFConnectBHDState.BHDStartSuccess or eDFConnectBHDState == EDFConnectBHDState.BHDConnectDSSuccess or eDFConnectBHDState == EDFConnectBHDState.BHDFinishCampaign or eDFConnectBHDState == EDFConnectBHDState.BHDWaitNewDS then
    return true
  else
    return false
  end
end

return GameFlowGlobalConst
