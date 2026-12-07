-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Gameplay.ASafeHouseRangeEntranceWrapper
-- Debug sources: @ASafeHouseRangeEntranceWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ASafeHouseRangeEntranceWrapper = {}

-- Original source @ASafeHouseRangeEntranceWrapper.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafeHouseRangeEntranceWrapper][string:Ctor].<upvalue:log>
ASafeHouseRangeEntranceWrapper.Ctor = function(...)
  loginfo("ASafeHouseRangeEntranceWrapper", ...)
end

-- Original source @ASafeHouseRangeEntranceWrapper.lua, lines 16-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafeHouseRangeEntranceWrapper][string:Ctor]
ASafeHouseRangeEntranceWrapper.Ctor__L16_29 = function(self)
  log("Ctor")
end

-- Original source @ASafeHouseRangeEntranceWrapper.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafeHouseRangeEntranceWrapper][string:TriggerStart]
ASafeHouseRangeEntranceWrapper.TriggerStart = function(self)
  Module.IrisSafeHouse.Field:AddOperator(self, Module.IrisSafeHouse.Config.EInteractorType.RangeEntrance, 100, 100)
end

-- Original source @ASafeHouseRangeEntranceWrapper.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafeHouseRangeEntranceWrapper][string:TriggerStop]
ASafeHouseRangeEntranceWrapper.TriggerStop = function(self)
  Module.IrisSafeHouse.Field:RemoveOperator(self)
end

-- Original source @ASafeHouseRangeEntranceWrapper.lua, lines 39-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafeHouseRangeEntranceWrapper][string:StartInteract]
ASafeHouseRangeEntranceWrapper.StartInteract = function(self)
  if self.IsEnterVolumn then
    Module.Range:EnterRange()
  else
    Module.Range:LeaveRange()
  end
  LogAnalysisTool.AddBlackSiteDeviceInteraction(100001)
end

return ASafeHouseRangeEntranceWrapper
