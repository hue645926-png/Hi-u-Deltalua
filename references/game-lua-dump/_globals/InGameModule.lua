-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @InGameModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameModule = {}

-- Original source @InGameModule.lua, lines 37-55.
-- First live path: PRIMARY.debug.registry[number:2991]
InGameModule.InGameModule = function(self)
  logwarning("InGameModule:OnClientQuitBroadcast()")
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local pendingDestination = EGPLoadingDestination.EGPLD_MainHall
  if curGameFlow == EGameFlowStageType.GameSettlement then
    pendingDestination = self:GetLoadingDestination()
    if self:CheckNeedBackToNormalSOL() then
      pendingDestination = EGPLoadingDestination.EGPLD_SOLHall
      logerror("InGameModule:OnClientQuitBroadcast() CheckNeedBackToNormalSOL ==> true, back to normal SOL")
      Module.InGame.Config.flowEvtOnClientQuit2NormalSOL:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", pendingDestination)
      return
    end
  end
  Module.InGame.Config.flowEvtOnClientQuit:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", pendingDestination)
end

return InGameModule
