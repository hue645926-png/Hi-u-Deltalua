-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorExit
-- Debug sources: @ACollectionRoomInteractorExit.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ACollectionRoomInteractorExit = {}

-- Original source @ACollectionRoomInteractorExit.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorExit][string:Ctor]
ACollectionRoomInteractorExit.Ctor = function(self)
  self:log("ACollectionRoomInteractorExit:Ctor")
  self.interactorType = Module.IrisSafeHouse.Config.EInteractorType.CollectionRoomExit
end

-- Original source @ACollectionRoomInteractorExit.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorExit][string:StartInteract]
ACollectionRoomInteractorExit.StartInteract = function(self)
  CollectionRoomLogic.LeaveCollectionRoom(ECollectionRoomLeaveFrom.Interactor)
end

return ACollectionRoomInteractorExit
