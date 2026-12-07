-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LobbyDisplayModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyDisplayModule = {}

-- Original source @LobbyDisplayModule.lua, lines 420-441.
-- First live path: PRIMARY.debug.registry[number:2893]
LobbyDisplayModule.LobbyDisplayModule = function(self)
  if IsHD() then
    return
  end
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return
  end
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.None then
    return
  end
  local targetFPS = self:CalculateTargetFPS()
  local currentFPS = UKismetSystemLibrary.GetConsoleVariableFloatValue("t.maxFPS")
  if math.abs(targetFPS - currentFPS) > 0.1 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.maxFPS " .. targetFPS, nil)
    logerror(string.format("############### LobbyDisplayModule:UpdateTargetFPS old=%d, new=%d", currentFPS, targetFPS))
  end
end

return LobbyDisplayModule
