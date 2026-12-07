-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor
-- Debug sources: @VehicleUIContextProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleUIContextProcessor = {}

-- Original source @VehicleUIContextProcessor.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:Ctor]
VehicleUIContextProcessor.Ctor = function(self)
end

-- Original source @VehicleUIContextProcessor.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:OverrideContext]
VehicleUIContextProcessor.OverrideContext = function(self)
  local vehicleInfo = self:InternalOverridePropinfo()
  self:OnFrontendUpdated(vehicleInfo)
end

-- Original source @VehicleUIContextProcessor.lua, lines 21-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:InternalOverridePropinfo]
VehicleUIContextProcessor.InternalOverridePropinfo = function(self)
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  local vehicleInfo = Server.VehicleServer:GetMPVehicleUnLockedInfoByID(vehicleItemID)
  VehicleUIContextLogic.SetVehicleInfo(vehicleInfo)
  return vehicleInfo
end

-- Original source @VehicleUIContextProcessor.lua, lines 28-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:OnFrontendUpdated]
VehicleUIContextProcessor.OnFrontendUpdated = function(self, inVehicleInfo)
  local frontend = VehicleUIContextLogic.GetFrontend()
  if frontend == nil then
    return
  end
  if isvalid(inVehicleInfo) then
    frontend:SetVehicleFrontendContext(inVehicleInfo)
  end
end

-- Original source @VehicleUIContextProcessor.lua, lines 39-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:SyncAddPartNode]
VehicleUIContextProcessor.SyncAddPartNode = function(self, itemID, itemGUID, bUnlock)
  local focusSlotID = self:ResetVehicleContext(itemID)
  local vehicleContext = VehicleUIContextLogic.GetVehicleFrontendContextFromFrontend()
  self:InternalAddPartNode(itemID, itemGUID, vehicleContext)
  VehicleUIContextLogic.SetFocusSlotID(focusSlotID)
end

-- Original source @VehicleUIContextProcessor.lua, lines 48-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:SyncRemovePartNode]
VehicleUIContextProcessor.SyncRemovePartNode = function(self, itemID, bUnlock)
  local vehicleContext = VehicleUIContextLogic.GetVehicleFrontendContextFromFrontend()
  self:InternalRemovePartNode(itemID, vehicleContext)
  VehicleUIContextLogic.SetFocusSlotID(EVehicleSlot.UnKnown)
end

-- Original source @VehicleUIContextProcessor.lua, lines 55-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:ResetVehicleContext]
VehicleUIContextProcessor.ResetVehicleContext = function(self, itemID)
  local lastFocusSlotID = VehicleUIContextLogic.GetFocusSlotID()
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  local focusSlotID = VehicleHelperTool.GetVehicleSlotIDByIDAndPartID(vehicleItemID, itemID)
  local bIsSameSlotID = focusSlotID == lastFocusSlotID
  if not bIsSameSlotID then
    self:OverrideContext()
  end
  return focusSlotID
end

-- Original source @VehicleUIContextProcessor.lua, lines 68-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:ProcessSetSkinID]
VehicleUIContextProcessor.ProcessSetSkinID = function(self, skinID)
  local vehicleContext = VehicleUIContextLogic.GetVehicleFrontendContextFromFrontend()
  self:InternalSetSkinID(skinID, vehicleContext)
end

-- Original source @VehicleUIContextProcessor.lua, lines 73-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:InternalAddPartNode]
VehicleUIContextProcessor.InternalAddPartNode = function(self, itemID, itemGUID, vehicleContext)
  if isinvalid(vehicleContext) then
    logerror("VehicleUIContextProcessor.InternalAddPartNode, vehicleContext is null.")
    return false
  end
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  local socketGUID = VehicleHelperTool.GetVehicleSocketIDByIDAndPartID(vehicleItemID, itemID)
  vehicleContext:AddNode(itemID, itemGUID, socketGUID)
  return true
end

-- Original source @VehicleUIContextProcessor.lua, lines 85-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:InternalRemovePartNode]
VehicleUIContextProcessor.InternalRemovePartNode = function(self, itemID, vehicleContext)
  if isinvalid(vehicleContext) then
    logerror("VehicleUIContextProcessor.InternalRemovePartNode, vehicleContext is null.")
    return
  end
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  local socketGUID = VehicleHelperTool.GetVehicleSocketIDByIDAndPartID(vehicleItemID, itemID)
  vehicleContext:RemoveNode(socketGUID)
  return true
end

-- Original source @VehicleUIContextProcessor.lua, lines 98-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.UIContext.VehicleUIContextProcessor][string:InternalSetSkinID]
VehicleUIContextProcessor.InternalSetSkinID = function(self, skinID, vehicleContext)
  if isinvalid(vehicleContext) then
    logerror("VehicleUIContextProcessor.InternalSetSkinID, vehicleContext is null.")
    return
  end
  vehicleContext:SetSkin(skinID)
  return true
end

return VehicleUIContextProcessor
