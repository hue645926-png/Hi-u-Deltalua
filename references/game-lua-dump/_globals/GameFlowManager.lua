-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GameFlowManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowManager = {}

-- Original source @GameFlowManager.lua, lines 125-155.
-- First live path: PRIMARY._G[string:__DebugOnly_GameFlowName]
GameFlowManager.DebugOnly_GameFlowName = function(gameFlowType)
  if gameFlowType == EGameFlowStageType.None then
    return "EGameFlowStageType.None"
  end
  if gameFlowType == EGameFlowStageType.Hotfix then
    return "EGameFlowStageType.Hotfix"
  end
  if gameFlowType == EGameFlowStageType.LaunchToLogin then
    return "EGameFlowStageType.LaunchToLogin"
  end
  if gameFlowType == EGameFlowStageType.Login then
    return "EGameFlowStageType.Login"
  end
  if gameFlowType == EGameFlowStageType.LoginToLobby then
    return "EGameFlowStageType.LoginToLobby"
  end
  if gameFlowType == EGameFlowStageType.Lobby then
    return "EGameFlowStageType.Lobby"
  end
  if gameFlowType == EGameFlowStageType.LobbyToGame then
    return "EGameFlowStageType.LobbyToGame"
  end
  if gameFlowType == EGameFlowStageType.Game then
    return "EGameFlowStageType.Game"
  end
  if gameFlowType == EGameFlowStageType.GameToLobby then
    return "EGameFlowStageType.GameToLobby"
  end
  if gameFlowType == EGameFlowStageType.Discovery then
    return "EGameFlowStageType.Discovery"
  end
  if gameFlowType == EGameFlowStageType.SafeHouse then
    return "EGameFlowStageType.SafeHouse"
  end
  if gameFlowType == EGameFlowStageType.LoginToModeHall then
    return "EGameFlowStageType.LoginToModeHall"
  end
  if gameFlowType == EGameFlowStageType.ModeHall then
    return "EGameFlowStageType.ModeHall"
  end
  if gameFlowType == EGameFlowStageType.ModeHallToLobby then
    return "EGameFlowStageType.ModeHallToLobby"
  end
  if gameFlowType == EGameFlowStageType.ModeHallToSafeHouse then
    return "EGameFlowStageType.ModeHallToSafeHouse"
  end
  if gameFlowType == EGameFlowStageType.SafeHouseToGame then
    return "EGameFlowStageType.SafeHouseToGame"
  end
  if gameFlowType == EGameFlowStageType.GameToSafeHouse then
    return "EGameFlowStageType.GameToSafeHouse"
  end
  if gameFlowType == EGameFlowStageType.GameToGame then
    return "EGameFlowStageType.GameToGame"
  end
  if gameFlowType == EGameFlowStageType.LobbyToLogin then
    return "EGameFlowStageType.LobbyToLogin"
  end
  if gameFlowType == EGameFlowStageType.LoginToIntro then
    return "EGameFlowStageType.LoginToIntro"
  end
  if gameFlowType == EGameFlowStageType.Intro then
    return "EGameFlowStageType.Intro"
  end
  if gameFlowType == EGameFlowStageType.IntroToSafeHouse then
    return "EGameFlowStageType.IntroToSafeHouse"
  end
  if gameFlowType == EGameFlowStageType.GameSettlement then
    return "EGameFlowStageType.GameSettlement"
  end
  if gameFlowType == EGameFlowStageType.PostLaunch then
    return "EGameFlowStageType.PostLaunch"
  end
  if gameFlowType == EGameFlowStageType.LobbySOLChallenge then
    return "EGameFlowStageType.LobbySOLChallenge"
  end
  if gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
    return "EGameFlowStageType.GameToLobbySOLChallenge"
  end
  if gameFlowType == EGameFlowStageType.ModeHallToLobbySOLChallenge then
    return "EGameFlowStageType.ModeHallToLobbySOLChallenge"
  end
  if gameFlowType == EGameFlowStageType.LobbyBHDToLobbySOLChallenge then
    return "EGameFlowStageType.LobbyBHDToLobbySOLChallenge"
  end
  return tostring(gameFlowType)
end

return GameFlowManager
