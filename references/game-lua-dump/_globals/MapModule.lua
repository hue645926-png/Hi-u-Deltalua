-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @MapModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MapModule = {}

-- Original source @MapModule.lua, lines 73-123.
-- First live path: PRIMARY.debug.registry[number:2667]
MapModule.MapModule = function(self, success, level, flowResult)
  if not success then
    local pattern = "^(.-)%?PlayerId="
    logerror("[OnLevelLoadingFinished] level:", level)
    local result = string.match(level, pattern)
    logerror("[OnLevelLoadingFinished] result:", result)
    if result and string.find(result, ":") then
      Server.MatchServer:AddBlackIp(result)
    end
    local fOnConfirmCallbackIns = CreateCallBack(function(self)
      local preGameflow = Facade.GameFlowManager:GetPreGameFlow()
      if Facade.GameFlowManager:CheckMainFlowSOL(preGameflow) or preGameflow == EGameFlowStageType.SafeHouseToBattleField or preGameflow == EGameFlowStageType.SafeHouseToGame then
        Module.Map.Config.flowEvtEnterSafeHouse:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
      elseif preGameflow == EGameFlowStageType.Login or preGameflow == EGameFlowStageType.LoginToLobby or preGameflow == EGameFlowStageType.LoginToModeHall or preGameflow == EGameFlowStageType.LoginToBattleField or preGameflow == EGameFlowStageType.LoginToSafeHouse then
        if _WITH_EDITOR == 1 then
          Module.Login:BackToLogin()
        else
          Module.Login:Logout()
        end
      elseif preGameflow == EGameFlowStageType.Lobby or preGameflow == EGameFlowStageType.LobbyToGame or preGameflow == EGameFlowStageType.LobbyToLogin then
        Module.Map.Config.flowEvtReturnToLobby:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
      else
        Module.IrisSafeHouse:RedirectEnterToModeHallFlow()
      end
    end, self)
    local message = string.format(Module.Map.Config.Loc.LevelLoadingResult, level, flowResult)
    if VersionUtil.IsShipping() then
      message = Module.Map.Config.Loc.LevelLoadingResultShipping
    end
    if IsConsole() then
      local function BtnFunc()
        Module.Login:BackToLogin(true)
      end
      
      Module.GCloudSDK:ShowCommonTip(message, Module.Map.Config.Loc.Confirm, nil, true, BtnFunc, nil, true)
    else
      Module.GCloudSDK:ShowCommonTip(message, Module.Map.Config.Loc.Confirm, nil, true, fOnConfirmCallbackIns, nil, true)
    end
  end
end

return MapModule
