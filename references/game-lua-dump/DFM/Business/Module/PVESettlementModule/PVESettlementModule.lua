-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PVESettlementModule.PVESettlementModule
-- Debug sources: @PVESettlementModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PVESettlementModule = {}

-- Original source @PVESettlementModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PVESettlementModule.PVESettlementModule][string:Ctor]
PVESettlementModule.Ctor = function(self)
end

-- Original source @PVESettlementModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PVESettlementModule.PVESettlementModule][string:OnInitModule]
PVESettlementModule.OnInitModule = function(self)
  self:AddLuaEvent(Server.PVESettlementServer.Events.evtReceivePVESettlementNtf, self.ShowMainPanel, self)
end

-- Original source @PVESettlementModule.lua, lines 20-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PVESettlementModule.PVESettlementModule][string:ShowMainPanel]
PVESettlementModule.ShowMainPanel = function(self, bSuccess)
  bSuccess = setdefault(bSuccess, true)
  if bSuccess then
    Facade.UIManager:AsyncShowUI(UIName2ID.PVESettlementMain)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.PVETeamSettlement)
  end
end

-- Original source @PVESettlementModule.lua, lines 29-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PVESettlementModule.PVESettlementModule][string:OnSubStageChangeEnter]
PVESettlementModule.OnSubStageChangeEnter = function(self, curSubStageType)
  if curSubStageType == ESubStage.PVESettlement then
    Module.PVESettlement.Config.evtRefreshRolePage:Invoke()
  end
end

-- Original source @PVESettlementModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PVESettlementModule.PVESettlementModule][string:OnDestroyModule]
PVESettlementModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

return PVESettlementModule
