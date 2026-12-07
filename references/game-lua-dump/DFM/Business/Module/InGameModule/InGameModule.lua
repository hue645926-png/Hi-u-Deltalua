-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InGameModule.InGameModule
-- Debug sources: @InGameModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameModule = {}

-- Original source @InGameModule.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:Ctor]
InGameModule.Ctor = function(self)
  self._onClientQuitHandle = nil
end

-- Original source @InGameModule.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:OnInitModule]
InGameModule.OnInitModule = function(self)
  logwarning("InGameModule:OnInitModule()")
  if not self._onClientQuitHandle then
    logerror("InGameModule Add UDFMGameplayGlobalDelegates.OnClientQuit Listener!")
    self._onClientQuitHandle = UDFMGameplayGlobalDelegates.OnClientQuit:Add(self.OnClientQuitBroadcast, self)
  end
end

-- Original source @InGameModule.lua, lines 29-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:OnDestroyModule]
InGameModule.OnDestroyModule = function(self)
  logwarning("InGameModule:OnDestroyModule()")
  if self._onClientQuitHandle then
    logerror("InGameModule Remove UDFMGameplayGlobalDelegates.OnClientQuit Listener!")
    UDFMGameplayGlobalDelegates.OnClientQuit:Remove(self._onClientQuitHandle)
  end
end

-- Original source @InGameModule.lua, lines 57-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:GetLoadingDestination]
InGameModule.GetLoadingDestination = function(self)
  local settlementDestination = EGPLoadingDestination.EGPLD_MainHall
  local gamePlayerMode = InGameController:Get():GetGamePlayerMode()
  if EDFMGamePlayMode.GamePlayMode_Conquest == gamePlayerMode or EDFMGamePlayMode.GamePlayMode_Breakthrough == gamePlayerMode then
    settlementDestination = EGPLoadingDestination.EGPLD_BattlefieldHall
  elseif EDFMGamePlayMode.GamePlayMode_SOL == gamePlayerMode or EDFMGamePlayMode.GamePlayMode_Raid == gamePlayerMode then
    settlementDestination = EGPLoadingDestination.EGPLD_SOLHall
  end
  return settlementDestination
end

-- Original source @InGameModule.lua, lines 74-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:CheckNeedBackToNormalSOL]
InGameModule.CheckNeedBackToNormalSOL = function(self)
  if Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_SOLChallenge then
    local _data = Server.SettlementServer:GetSOLChallengeData()
    local _lifelamp = _data and _data:LifelampCount()
    if (_lifelamp or 0) <= 0 then
      logerror("InGameModule:CheckNeedBackToNormalSOL() Roll Lifelamp Count <= 0, back to normal SOL")
      return true
    end
  end
  return false
end

-- Original source @InGameModule.lua, lines 90-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:OnGameFlowChangeLeave]
InGameModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    InGameGameFlowLogic.LeaveGameFlow()
  end
end

-- Original source @InGameModule.lua, lines 97-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:OnGameFlowChangeEnter]
InGameModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    InGameGameFlowLogic.EnterGameFlow()
  end
end

-- Original source @InGameModule.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:OnSubStageChangeEnter]
InGameModule.OnSubStageChangeEnter = function(self, enterSubStageType)
  if enterSubStageType == ESubStage.InGame then
  end
end

-- Original source @InGameModule.lua, lines 109-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.InGameModule][string:OnSubStageChangeLeave]
InGameModule.OnSubStageChangeLeave = function(self, leaveSubStageType)
  if leaveSubStageType == ESubStage.InGame then
  end
end

return InGameModule
