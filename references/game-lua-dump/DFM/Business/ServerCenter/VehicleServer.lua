-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.VehicleServer
-- Debug sources: @VehicleServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleServer = {}

-- Original source @VehicleServer.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:Ctor]
VehicleServer.Ctor = function(self)
  self.Events = {
    evtVehicleUpdate = LuaEvent:NewIns("VehicleServer.evtVehicleUpdate"),
    evtVehicleUnlock = LuaEvent:NewIns("VehicleServer.evtVehicleUnlock")
  }
  self._vehicle2UnLockPartsMap = {}
  self._vehicleID2VehicleInfoMap = {}
  self._vehicleTask2VehicleTaskMap = {}
end

-- Original source @VehicleServer.lua, lines 26-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:Destroy]
VehicleServer.Destroy = function(self)
end

-- Original source @VehicleServer.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:OnInitServer]
VehicleServer.OnInitServer = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostMPDataChange, self._OnPostMPDataChange, self)
end

-- Original source @VehicleServer.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:FetchServerData]
VehicleServer.FetchServerData = function(self)
  self:_OnPreFetchServerData()
  self:CSMPGetVehicleDataReq()
end

-- Original source @VehicleServer.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:OnGameFlowChangeEnter]
VehicleServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall or gameFlowType == EGameFlowStageType.Lobby then
    Server.VehicleServer:FetchServerData()
  end
end

-- Original source @VehicleServer.lua, lines 59-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:CSMPGetVehicleDataReq]
VehicleServer.CSMPGetVehicleDataReq = function(self)
  local req = pb.CSMPGetVehicleDataReq:New()

  local function fCSMPGetVehicleDataRes(res)
    if res.result and res.result ~= 0 then
      return
    end
    self:_InternalUnlockVehicles(res.Vehicles)
    self:_InternalUnlockVehiclePart(res.parts)
    self:_InternalUnlockVehicleTask(res.unlock_task)
  end

  req:Request(fCSMPGetVehicleDataRes)
end

-- Original source @VehicleServer.lua, lines 77-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:CSMPChangeVehicleSkinReq]
VehicleServer.CSMPChangeVehicleSkinReq = function(self, vehicleID, skinID)
  local req = pb.CSMPChangeVehicleSkinReq:New()
  req.vehicle_id = vehicleID
  req.skin_id = skinID

  local function fCSMPChangeVehicleSkinRes(res)
    if res.result and res.result ~= 0 then
      logerror("VehicleServer:CSMPChangeVehicleSkinReq --- res.result: ", res.result, ", vehicleID: ", vehicleID, ", skinID: ", skinID)
      return
    end
    self:_InternalUnlockVehicleInfo(res.modify_vehicle)
    self.Events.evtVehicleUpdate:Invoke(false, res)
  end

  req:Request(fCSMPChangeVehicleSkinRes)
end

-- Original source @VehicleServer.lua, lines 96-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:CSMPModifyVehicleReq]
VehicleServer.CSMPModifyVehicleReq = function(self, vehicleID, partID, bIsUnmount)
  local req = pb.CSMPModifyVehicleReq:New()
  req.vehicle_id = vehicleID
  req.part_id = partID
  req.unmount = bIsUnmount

  local function fCSMPModifyVehicleRes(res)
    if res.result and res.result ~= 0 then
      logerror("VehicleServer:CSMPModifyVehicleReq --- res.result: ", res.result, ", vehicleID: ", vehicleID, ", partID: ", partID, ", bIsUnmount: ", bIsUnmount)
      return
    end
    self:_InternalUnlockVehicleInfo(res.modify_vehicle)
    self.Events.evtVehicleUpdate:Invoke(false, res)
  end

  req:Request(fCSMPModifyVehicleRes)
end

-- Original source @VehicleServer.lua, lines 119-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:_OnPostMPDataChange]
VehicleServer.OnPostMPDataChange = function(self, change)
  local bIsDataChange = false
  if change then
    local vehicleChanges = change.vehicle_changes
    local vehiclePartChanges = change.vehicle_part_changes
    local vehicleTasktChanges = change.vehicle_task_changes
    local bIsEmptyFromVehicle = table.isempty(vehicleChanges)
    local bIsEmptyFromVehiclePart = table.isempty(vehiclePartChanges)
    local bIsEmptyFromVehicleTask = table.isempty(vehicleTasktChanges)
    if bIsEmptyFromVehicle and bIsEmptyFromVehiclePart and bIsEmptyFromVehicleTask then
      return
    end
    bIsDataChange = true
    self:_InternalUnlockVehicles(change.vehicle_changes)
    self:_InternalUnlockVehiclePart(change.vehicle_part_changes)
    self:_InternalUnlockVehicleTask(change.vehicle_task_changes)
  end
  self.Events.evtVehicleUpdate:Invoke(bIsDataChange)
end

-- Original source @VehicleServer.lua, lines 148-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:_InternalUnlockVehicles]
VehicleServer.InternalUnlockVehicles = function(self, vehicles)
  local bIsValid = isvalid(vehicles)
  if not bIsValid then
    return
  end
  local vehicles_unlock = {}
  for _, vehicleInfo in ipairs(vehicles) do
    if vehicleInfo and self._vehicleID2VehicleInfoMap[vehicleInfo.id] and self._vehicleID2VehicleInfoMap[vehicleInfo.id].unlock == false and vehicleInfo.unlock == true then
      local itemInfo = ItemConfigTool.GetItemConfigById(vehicleInfo.id)
      if itemInfo then
        local item = ItemBase:NewIns(vehicleInfo.id, 1, 0)
        table.insert(vehicles_unlock, item)
      end
    end
    self:_InternalUnlockVehicleInfo(vehicleInfo)
  end
  if vehicles_unlock and next(vehicles_unlock) then
    self.Events.evtVehicleUnlock:Invoke(vehicles_unlock)
  end
end

-- Original source @VehicleServer.lua, lines 171-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:_InternalUnlockVehicleInfo]
VehicleServer.InternalUnlockVehicleInfo = function(self, vehicleInfo)
  local bIsValid = isvalid(vehicleInfo)
  if not bIsValid then
    return
  end
  local vehicleID = vehicleInfo.id
  self._vehicleID2VehicleInfoMap[vehicleID] = vehicleInfo
end

-- Original source @VehicleServer.lua, lines 180-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:_InternalUnlockVehiclePart]
VehicleServer.InternalUnlockVehiclePart = function(self, vehicleParts)
  local bIsValid = isvalid(vehicleParts)
  if not bIsValid then
    return
  end
  for _, vehiclePartInfo in ipairs(vehicleParts) do
    local vehiclePartID = vehiclePartInfo.id
    self._vehicle2UnLockPartsMap[vehiclePartID] = true
  end
end

-- Original source @VehicleServer.lua, lines 191-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:_InternalUnlockVehicleTask]
VehicleServer.InternalUnlockVehicleTask = function(self, vehicleTasks)
  local bIsValid = isvalid(vehicleTasks)
  if not bIsValid then
    return
  end
  for _, vehicleTaskInfo in ipairs(vehicleTasks) do
    local vehicleTaskID = vehicleTaskInfo.task_id
    self._vehicleTask2VehicleTaskMap[vehicleTaskID] = vehicleTaskInfo
  end
end

-- Original source @VehicleServer.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:GetMPVehicleUnLockedInfoMap]
VehicleServer.GetMPVehicleUnLockedInfoMap = function(self)
  return self._vehicleID2VehicleInfoMap
end

-- Original source @VehicleServer.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:GetMPVehicleUnLockedInfoByID]
VehicleServer.GetMPVehicleUnLockedInfoByID = function(self, itemId)
  return self._vehicleID2VehicleInfoMap and self._vehicleID2VehicleInfoMap[itemId] or nil
end

-- Original source @VehicleServer.lua, lines 213-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:IsUnlockMPVehicleByID]
VehicleServer.IsUnlockMPVehicleByID = function(self, itemId)
  local vehicleInfo = self:GetMPVehicleUnLockedInfoByID(itemId)
  local bIsValid = isvalid(vehicleInfo)
  if not bIsValid then
    return false
  end
  return vehicleInfo.unlock
end

-- Original source @VehicleServer.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:IsUnlockMPVehicleUnLockPartByID]
VehicleServer.IsUnlockMPVehicleUnLockPartByID = function(self, partID)
  return self._vehicle2UnLockPartsMap[partID]
end

-- Original source @VehicleServer.lua, lines 228-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VehicleServer][string:GetVehicleUnlockTaskInfo]
VehicleServer.GetVehicleUnlockTaskInfo = function(self, vehicleID, partID)
  if table.isempty(self._vehicleTask2VehicleTaskMap) then
    return nil
  end
  for _, vehicleTaskInfo in pairs(self._vehicleTask2VehicleTaskMap) do
    local vehicleTaskVehicleID = vehicleTaskInfo.vehicle_id or 0
    local vehicleTaskPartID = vehicleTaskInfo.part_id or 0
    local bIsSame = vehicleTaskVehicleID == vehicleID and vehicleTaskPartID == partID
    if bIsSame then
      return vehicleTaskInfo
    end
  end
  return nil
end

return VehicleServer
