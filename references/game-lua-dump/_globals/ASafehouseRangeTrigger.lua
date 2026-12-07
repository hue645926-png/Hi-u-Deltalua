-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ASafehouseRangeTrigger.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ASafehouseRangeTrigger = {}

-- Original source @ASafehouseRangeTrigger.lua, lines 13-15.
-- First live path: PRIMARY.debug.registry[number:3109].<upvalue:log>
ASafehouseRangeTrigger.log = function(...)
  loginfo("ASafehouseRangeTrigger", ...)
end

-- Original source @ASafehouseRangeTrigger.lua, lines 62-64.
-- First live path: PRIMARY.debug.registry[number:3109].<upvalue:fIsLocalPlayerActor>
ASafehouseRangeTrigger.fIsLocalPlayerActor = function(actor)
  return isvalid(actor) and ULAI.IsSubClassOf(actor, ADFMCharacter) and UGameplayBlueprintHelper.IsLocalPlayer(actor)
end

-- Original source @ASafehouseRangeTrigger.lua, lines 66-73.
-- First live path: PRIMARY.debug.registry[number:3109]
ASafehouseRangeTrigger.ASafehouseRangeTrigger = function(self, myActor, otherActor)
  log("OnComponentBeginOverlap", myActor, otherActor)
  if fIsLocalPlayerActor(otherActor) then
    self.bTriggered = true
    self:TriggerStart()
  end
end

-- Original source @ASafehouseRangeTrigger.lua, lines 75-82.
-- First live path: PRIMARY.debug.registry[number:3533]
ASafehouseRangeTrigger.ASafehouseRangeTrigger__L75_82 = function(self, myActor, otherActor)
  log("OnComponentEndOverlap", myActor, otherActor)
  if fIsLocalPlayerActor(otherActor) then
    self.bTriggered = false
    self:TriggerStop()
  end
end

return ASafehouseRangeTrigger
