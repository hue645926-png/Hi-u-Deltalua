-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase
-- Debug sources: @ACollectionRoomInteractorBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ACollectionRoomInteractorBase = {}

-- Original source @ACollectionRoomInteractorBase.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:log]
ACollectionRoomInteractorBase.log = function(self, ...)
  loginfo(self.__cppinst, self._cname, ...)
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:Ctor]
ACollectionRoomInteractorBase.Ctor = function(self)
  self.bTriggered = false
  self.interactorType = nil
  rawset(self, "_bIgnoreWorldForceGc", true)
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 25-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:Imp_ReceiveBeginPlay]
ACollectionRoomInteractorBase.Imp_ReceiveBeginPlay = function(self)
  local collistionCmp = self:GetComponentByClass(UE.BoxComponent)
  if collistionCmp then
    self.beginOverlapHandle = collistionCmp.OnComponentBeginOverlap:Add(self.OnComponentBeginOverlap, self)
    self.endOverlapHandle = collistionCmp.OnComponentEndOverlap:Add(self.OnComponentEndOverlap, self)
  end
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 33-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:Imp_ReceiveEndPlay]
ACollectionRoomInteractorBase.Imp_ReceiveEndPlay = function(self)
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
  Timer.DelayCall(0, function()
    if iscppvalid(self) then
      ULuautils.ClearLuaInject(self)
    end
  end)
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:OnComponentEndOverlap].<upvalue:fIsLocalPlayerActor>
ACollectionRoomInteractorBase.OnComponentEndOverlap = function(actor)
  return isvalid(actor) and ULAI.IsSubClassOf(actor, ADFMCharacter) and UGameplayBlueprintHelper.IsLocalPlayer(actor)
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 65-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:OnComponentBeginOverlap]
ACollectionRoomInteractorBase.OnComponentBeginOverlap = function(self, myActor, otherActor)
  self:log("ACollectionRoomInteractorBase:OnComponentBeginOverlap", otherActor)
  if fIsLocalPlayerActor(otherActor) then
    self.bTriggered = true
    self:TriggerStart()
  end
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 74-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:OnComponentEndOverlap]
ACollectionRoomInteractorBase.OnComponentEndOverlap__L74_81 = function(self, myActor, otherActor)
  self:log("ACollectionRoomInteractorBase:OnComponentEndOverlap", otherActor)
  if fIsLocalPlayerActor(otherActor) then
    self.bTriggered = false
    self:TriggerStop()
  end
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 83-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:TriggerStart]
ACollectionRoomInteractorBase.TriggerStart = function(self)
  if self.interactorType ~= nil then
    Module.IrisSafeHouse.Field:AddOperator(self, self.interactorType, 100, 100)
  end
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:TriggerStop]
ACollectionRoomInteractorBase.TriggerStop = function(self)
  Module.IrisSafeHouse.Field:RemoveOperator(self)
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:HasTriggered]
ACollectionRoomInteractorBase.HasTriggered = function(self)
  return self.bTriggered
end

-- Original source @ACollectionRoomInteractorBase.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorBase][string:StartInteract]
ACollectionRoomInteractorBase.StartInteract = function(self)
end

return ACollectionRoomInteractorBase
