-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CollectionRoomSceneLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomSceneLogic = {}

-- Original source @CollectionRoomSceneLogic.lua, lines 37-39.
-- First live path: PRIMARY.debug.registry[number:23041].<upvalue:getField>
CollectionRoomSceneLogic.getField = function()
  return Module.CollectionRoom.Field
end

-- Original source @CollectionRoomSceneLogic.lua, lines 42-44.
-- First live path: PRIMARY._G[string:EnableCollectionRoomEnableVerboseLog]
CollectionRoomSceneLogic.EnableCollectionRoomEnableVerboseLog = function(bEnable)
  bCollectionRoomEnableVerboseLog = bEnable or false
end

-- Original source @CollectionRoomSceneLogic.lua, lines 131-133.
-- First live path: PRIMARY._G[string:FocusDisplayOrSpecialCabinetGrid]
CollectionRoomSceneLogic.FocusDisplayOrSpecialCabinetGrid = function(cabinetType, gridId)
  return CollectionRoomConfig.Events.evtFocusDisplayOrSpecialCabinetGrid:Invoke(cabinetType, gridId)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 993-1021.
-- First live path: PRIMARY.debug.registry[number:23041]
CollectionRoomSceneLogic.CollectionRoomSceneLogic = function(pickupActor)
  if not isvalid(pickupActor) then
    return
  end
  loginfo("CollectionRoomLogic._OnPickupActorMeshCreated", pickupActor)
  CollectionRoomLogic._TrySetFakeLightMaterialForPickupActor(pickupActor)
  if Facade.GameFlowManager:GetCurrentSubStage() ~= ESubStage.CollectionRoom then
    return
  end
  local addr = getField().targetFocusGridAddr or getField().currFocusGridAddr
  if not addr then
    return
  end
  if pickupActor ~= CollectionRoomLogic.GetPickupActor(addr.cabinetType, addr.cabinetId, addr.gridId) then
    logerror(string.format("CollectionRoomLogic._OnPickupActorMeshCreated pickupActor is not cabinetType=%d gridId=%d", addr.cabinetType, addr.gridId or 0))
    return
  end
  local config = CollectionRoomLogic.GetDisplayOrSpecialGridConfig(addr.cabinetType, addr.gridId)
  if not config then
    logerror(string.format("CollectionRoomLogic._OnPickupActorMeshCreated fail to get config for cabinetType=%d gridId=%d", addr.cabinetType, addr.gridId or 0))
    return
  end
  if not Server.CollectionRoomServer:GetCabinetItemByGrid(addr.cabinetType, addr.cabinetId, addr.gridId) then
    CollectionRoomLogic._SetVirtualMaterialForPickupActor(pickupActor)
  end
  if getField().targetFocusGridAddr then
    CollectionRoomLogic._FocusOnDisplaySpecialCabinetPickupActor(addr.cabinetType, addr.gridId)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1214-1226.
-- First live path: PRIMARY.debug.registry[number:23043]
CollectionRoomSceneLogic.CollectionRoomSceneLogic__L1214_1226 = function(itemGid, oldOwner, newOwner)
  if oldOwner and oldOwner.ShowCabinetType and oldOwner.InventoryGID == itemGid then
    local placeActor = oldOwner:GetAttachParentActor()
    if placeActor then
      CollectionRoomConfig.Events.evtPickupPutBackOrDown:Invoke(false, placeActor.CabinetType, placeActor.CabinetId, placeActor.GridId, itemGid)
      if not getField().takeNumList[placeActor.CabinetType] then
        getField().takeNumList[placeActor.CabinetType] = 1
      else
        getField().takeNumList[placeActor.CabinetType] = getField().takeNumList[placeActor.CabinetType] + 1
      end
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1228-1230.
-- First live path: PRIMARY.debug.registry[number:23046]
CollectionRoomSceneLogic.CollectionRoomSceneLogic__L1228_1230 = function(cabinetType, cabinetId, gridId, itemGid)
  CollectionRoomConfig.Events.evtPickupPutBackOrDown:Invoke(true, cabinetType, cabinetId, gridId, itemGid)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1232-1238.
-- First live path: PRIMARY.debug.registry[number:23048]
CollectionRoomSceneLogic.CollectionRoomSceneLogic__L1232_1238 = function(cabinetType, cabinetId, gridId, itemGid)
  if not getField().putBackNumList[cabinetType] then
    getField().putBackNumList[cabinetType] = 1
  else
    getField().putBackNumList[cabinetType] = getField().putBackNumList[cabinetType] + 1
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1240-1242.
-- First live path: PRIMARY.debug.registry[number:23050]
CollectionRoomSceneLogic.CollectionRoomSceneLogic__L1240_1242 = function()
  getField().rewarehouseNum = getField().rewarehouseNum + 1
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1452-1454.
-- First live path: PRIMARY.debug.registry[number:23052]
CollectionRoomSceneLogic.CollectionRoomSceneLogic__L1452_1454 = function()
  CollectionRoomLogic.SpawnPickupActor(EShowCabinetType.WeaponRack, 1, 1)
end

return CollectionRoomSceneLogic
