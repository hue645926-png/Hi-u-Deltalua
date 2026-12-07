-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic
-- Debug sources: @VehicleUIContextLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleUIContextLogic = {}

-- Original source @VehicleUIContextLogic.lua, lines 16-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:ProcessContextFromUIParam]
VehicleUIContextLogic.ProcessContextFromUIParam = function(uiParam, bProcessContext)
  if uiParam == nil then
    uiParam = VehicleUIParam:NewIns()
  end
  local uiContext = VehicleUIContextLogic.GetUIContext()
  uiContext:SetUIParam(uiParam)
  bProcessContext = setdefault(bProcessContext, true)
  if not bProcessContext then
    return
  end
  VehicleUIContextLogic.ProcessContext()
end

-- Original source @VehicleUIContextLogic.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:ProcessContext]
VehicleUIContextLogic.ProcessContext = function()
  local processor = VehicleUIContextLogic.GetContextProcessor()
  processor:OverrideContext()
end

-- Original source @VehicleUIContextLogic.lua, lines 36-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:ProcessRenderSceneObject]
VehicleUIContextLogic.ProcessRenderSceneObject = function()
  local vehicleContext = VehicleUIContextLogic.GetVehicleFrontendContextFromFrontend()
  local bIsValid = isvalid(vehicleContext)
  if not bIsValid then
    logerror("VehicleUIContextLogic.ProcessRenderSceneObject vehicleContext is nil")
    return
  end
  Module.Vehicle:SetQualityEnv(vehicleContext:GetSkinID())
  local vehicleFrontendSubsystemInst = VehicleUIContextLogic.GetUVehicleFrontendSubsystem()
  local bIsValid = isvalid(vehicleFrontendSubsystemInst)
  if not bIsValid then
    logerror("VehicleUIContextLogic.ProcessRenderSceneObject vehicleFrontendSubsystemInst is nil")
    return
  end
  vehicleFrontendSubsystemInst:SetSpwanRootState(true)
  vehicleFrontendSubsystemInst:LoadVehicle(vehicleContext)
end

-- Original source @VehicleUIContextLogic.lua, lines 54-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:SetParentRootByActorId]
VehicleUIContextLogic.SetParentRootByActorId = function(iActorId)
  iActorId = setdefault(iActorId, 0)
  local vehicleFrontendSubsystemInst = VehicleUIContextLogic.GetUVehicleFrontendSubsystem()
  local bIsValid = isvalid(vehicleFrontendSubsystemInst)
  if not bIsValid then
    logerror("VehicleUIContextLogic.LoadVehicleFromSkinID vehicleFrontendSubsystemInst is nil")
    return
  end
  vehicleFrontendSubsystemInst:SetParentRootByActorId(iActorId)
end

-- Original source @VehicleUIContextLogic.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:AddPartNode]
VehicleUIContextLogic.AddPartNode = function(itemID, itemGUID, bUnlock)
  local processor = VehicleUIContextLogic.GetContextProcessor()
  processor:SyncAddPartNode(itemID, itemGUID, bUnlock)
end

-- Original source @VehicleUIContextLogic.lua, lines 70-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:RemovePartNode]
VehicleUIContextLogic.RemovePartNode = function(itemID, bUnlock)
  local processor = VehicleUIContextLogic.GetContextProcessor()
  processor:SyncRemovePartNode(itemID, itemGUID, bUnlock)
end

-- Original source @VehicleUIContextLogic.lua, lines 75-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:LoadVehicleFromSkinID]
VehicleUIContextLogic.LoadVehicleFromSkinID = function(iItemID, iActorId)
  iActorId = setdefault(iActorId, 0)
  local vehicleFrontendSubsystemInst = VehicleUIContextLogic.GetUVehicleFrontendSubsystem()
  local bIsValid = isvalid(vehicleFrontendSubsystemInst)
  if not bIsValid then
    logerror("VehicleUIContextLogic.LoadVehicleFromSkinID vehicleFrontendSubsystemInst is nil")
    return
  end
  vehicleFrontendSubsystemInst:SetSpwanRootState(true)
  vehicleFrontendSubsystemInst:LoadVehicleFromSkinID(iItemID, iActorId)
end

-- Original source @VehicleUIContextLogic.lua, lines 87-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:LoadStandardVehicleFromVehicleID]
VehicleUIContextLogic.LoadStandardVehicleFromVehicleID = function(iVehicleID, iActorId)
  iActorId = setdefault(iActorId, 0)
  local vehicleFrontendSubsystemInst = VehicleUIContextLogic.GetUVehicleFrontendSubsystem()
  local bIsValid = isvalid(vehicleFrontendSubsystemInst)
  if not bIsValid then
    logerror("VehicleUIContextLogic.LoadStandardVehicleFromVehicleID vehicleFrontendSubsystemInst is nil")
    return
  end
  vehicleFrontendSubsystemInst:SetSpwanRootState(true)
  vehicleFrontendSubsystemInst:LoadStandardVehicle(iVehicleID, iActorId)
end

-- Original source @VehicleUIContextLogic.lua, lines 99-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:ProcessDisposeByActorID]
VehicleUIContextLogic.ProcessDisposeByActorID = function(iActorId)
  iActorId = setdefault(iActorId, 0)
  local vehicleFrontendSubsystemInst = VehicleUIContextLogic.GetUVehicleFrontendSubsystem()
  local bIsValid = isvalid(vehicleFrontendSubsystemInst)
  if not bIsValid then
    return
  end
  vehicleFrontendSubsystemInst:ProcessDisposeByActorID(iActorId)
end

-- Original source @VehicleUIContextLogic.lua, lines 119-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:ResetUIContext]
VehicleUIContextLogic.ResetUIContext = function()
end

-- Original source @VehicleUIContextLogic.lua, lines 122-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:SetItemID]
VehicleUIContextLogic.SetItemID = function(itemID)
  local context = VehicleUIContextLogic.GetUIContext()
  context:SetItemID(itemID)
end

-- Original source @VehicleUIContextLogic.lua, lines 127-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:SetGUID]
VehicleUIContextLogic.SetGUID = function(guid)
  local context = VehicleUIContextLogic.GetUIContext()
  context:SetGUID(guid)
end

-- Original source @VehicleUIContextLogic.lua, lines 132-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:SetVehicleInfo]
VehicleUIContextLogic.SetVehicleInfo = function(vehicleInfo)
  local context = VehicleUIContextLogic.GetUIContext()
  context:SetVehicleInfo(vehicleInfo)
end

-- Original source @VehicleUIContextLogic.lua, lines 137-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:SetFocusSlotID]
VehicleUIContextLogic.SetFocusSlotID = function(focusSlotID)
  local context = VehicleUIContextLogic.GetUIContext()
  context:SetFocusSlotID(focusSlotID)
end

-- Original source @VehicleUIContextLogic.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetUVehicleFrontendSubsystem]
VehicleUIContextLogic.GetUVehicleFrontendSubsystem = function()
  return UVehicleFrontendSubsystem.Get()
end

-- Original source @VehicleUIContextLogic.lua, lines 146-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetAVehicleFrontendActor]
VehicleUIContextLogic.GetAVehicleFrontendActor = function(id)
  local vehicleFrontendSubsystemInst = VehicleUIContextLogic.GetUVehicleFrontendSubsystem()
  local bIsValid = isvalid(vehicleFrontendSubsystemInst)
  if not bIsValid then
    logerror("VehicleUIContextLogic.GetAVehicleFrontendActor vehicleFrontendSubsystemInst is nil")
    return
  end
  id = setdefault(id, 0)
  return vehicleFrontendSubsystemInst:GetActor(id)
end

-- Original source @VehicleUIContextLogic.lua, lines 157-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetVehicleRootID]
VehicleUIContextLogic.GetVehicleRootID = function()
  local vehicleFrontendActor = VehicleUIContextLogic.GetAVehicleFrontendActor()
  local bIsValid = isvalid(vehicleFrontendActor)
  if not bIsValid then
    logerror("VehicleUIContextLogic.GetVehicleRootID vehicleFrontendActor is nil")
    return nil
  end
  return vehicleFrontendActor:GetVehicleRootID()
end

-- Original source @VehicleUIContextLogic.lua, lines 168-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetContextProcessor]
VehicleUIContextLogic.GetContextProcessor = function()
  local processor = Module.Vehicle.Field:GetUIContextProcessor()
  return processor
end

-- Original source @VehicleUIContextLogic.lua, lines 173-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetUIContext]
VehicleUIContextLogic.GetUIContext = function()
  local context = Module.Vehicle.Field:GetUIContext()
  return context
end

-- Original source @VehicleUIContextLogic.lua, lines 178-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetModificationTabList]
VehicleUIContextLogic.GetModificationTabList = function()
  local modificationTabList = Module.Vehicle.Field:GetModificationTabList()
  return modificationTabList
end

-- Original source @VehicleUIContextLogic.lua, lines 183-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetModificationSlotIDListByTabID]
VehicleUIContextLogic.GetModificationSlotIDListByTabID = function(inTabID)
  local vehicleSlotIDs = Module.Vehicle.Field:GetModificationSlotIDListByTabID(inTabID)
  return vehicleSlotIDs
end

-- Original source @VehicleUIContextLogic.lua, lines 188-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetItemID]
VehicleUIContextLogic.GetItemID = function()
  local context = VehicleUIContextLogic.GetUIContext()
  return context:GetItemID()
end

-- Original source @VehicleUIContextLogic.lua, lines 193-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetGUID]
VehicleUIContextLogic.GetGUID = function()
  local context = VehicleUIContextLogic.GetUIContext()
  return context:GetGUID()
end

-- Original source @VehicleUIContextLogic.lua, lines 198-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetFrontend]
VehicleUIContextLogic.GetFrontend = function()
  local context = VehicleUIContextLogic.GetUIContext()
  return context:GetFrontend()
end

-- Original source @VehicleUIContextLogic.lua, lines 203-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetVehicleInfo]
VehicleUIContextLogic.GetVehicleInfo = function()
  local context = VehicleUIContextLogic.GetUIContext()
  return context:GetVehicleInfo()
end

-- Original source @VehicleUIContextLogic.lua, lines 208-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetFocusSlotID]
VehicleUIContextLogic.GetFocusSlotID = function()
  local context = VehicleUIContextLogic.GetUIContext()
  return context:GetFocusSlotID()
end

-- Original source @VehicleUIContextLogic.lua, lines 213-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:GetVehicleFrontendContextFromFrontend]
VehicleUIContextLogic.GetVehicleFrontendContextFromFrontend = function()
  local context = VehicleUIContextLogic.GetUIContext()
  return context:GetVehicleFrontendContextFromFrontend()
end

-- Original source @VehicleUIContextLogic.lua, lines 218-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:ProcessSetSkinID]
VehicleUIContextLogic.ProcessSetSkinID = function(skinID)
  local processor = VehicleUIContextLogic.GetContextProcessor()
  processor:ProcessSetSkinID(skinID)
end

-- Original source @VehicleUIContextLogic.lua, lines 231-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:IsCouldChangeVehicle]
VehicleUIContextLogic.IsCouldChangeVehicle = function(uiParam)
  return true
end

-- Original source @VehicleUIContextLogic.lua, lines 237-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:IsCouldChangeVehicleByPak]
VehicleUIContextLogic.IsCouldChangeVehicleByPak = function(bDownloadPak)
  local bIsHD = IsHD()
  if bIsHD then
    return true
  end
  return VehicleUIContextLogic._InternalIsCouldChangeVehicleByMobilePak(bDownloadPak)
end

-- Original source @VehicleUIContextLogic.lua, lines 248-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleUIContextLogic][string:_InternalIsCouldChangeVehicleByMobilePak]
VehicleUIContextLogic.InternalIsCouldChangeVehicleByMobilePak = function(bDownloadPak)
  bDownloadPak = setdefault(bDownloadPak, true)
  local bIsSupportLitePak = LiteDownloadManager:IsSupportLitePackage()
  if not bIsSupportLitePak then
    return true
  end
  local mobilePakName = Module.Vehicle.Config.Const.VehicleMobilePakName
  local bIsDownLoaded = LiteDownloadManager:IsDownloadedByModuleName(mobilePakName)
  if bIsDownLoaded then
    return true
  end
  if bDownloadPak then
    local function fOnConfim()
      LiteDownloadManager:DownloadByModuleName(mobilePakName)
      
      Module.LitePackage:ShowMainPanel()
    end
    
    local function fOnCancel()
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.Vehicle.Config.Loc.VehiclePakDownloadTitle, fOnConfim, fOnCancel)
  end
  return false
end

return VehicleUIContextLogic
