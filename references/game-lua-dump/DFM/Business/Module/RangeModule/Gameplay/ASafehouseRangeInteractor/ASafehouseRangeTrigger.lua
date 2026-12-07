-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Gameplay.ASafehouseRangeInteractor
-- Debug sources: @ASafehouseRangeTrigger.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ASafehouseRangeInteractor = {}

-- Original source @ASafehouseRangeTrigger.lua, lines 24-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafehouseRangeInteractor][string:Imp_ReceiveBeginPlay]
ASafehouseRangeInteractor.Imp_ReceiveBeginPlay = function(self)
  log("Imp_ReceiveBeginPlay", self.__cppinst)
  local collistionCmp = self:GetComponentByClass(UE.BoxComponent)
  if collistionCmp then
    self.beginOverlapHandle = collistionCmp.OnComponentBeginOverlap:Add(self.OnComponentBeginOverlap, self)
    self.endOverlapHandle = collistionCmp.OnComponentEndOverlap:Add(self.OnComponentEndOverlap, self)
  end
end

-- Original source @ASafehouseRangeTrigger.lua, lines 37-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafehouseRangeInteractor][string:Imp_ReceiveEndPlay]
ASafehouseRangeInteractor.Imp_ReceiveEndPlay = function(self)
  log("Imp_ReceiveEndPlay", self.__cppinst)
  local collistionCmp = self:GetComponentByClass(UE.BoxComponent)
  if collistionCmp then
    if self.beginOverlapHandle then
      collistionCmp.OnComponentBeginOverlap:Remove(self.beginOverlapHandle)
      self.beginOverlapHandle = nil
    end
    if self.endOverlapHandle then
      collistionCmp.OnComponentEndOverlap:Remove(self.endOverlapHandle)
      self.endOverlapHandle = nil
    end
  end
end

-- Original source @ASafehouseRangeTrigger.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafehouseRangeInteractor][string:TriggerStop]
ASafehouseRangeInteractor.TriggerStop = function(self)
end

-- Original source @ASafehouseRangeTrigger.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Gameplay.ASafehouseRangeInteractor][string:HasTriggered]
ASafehouseRangeInteractor.HasTriggered = function(self)
  return self.bTriggered
end

return ASafehouseRangeInteractor
