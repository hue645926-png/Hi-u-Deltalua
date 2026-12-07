-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic
-- Debug sources: @VehicleSkinLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleSkinLogic = {}

-- Original source @VehicleSkinLogic.lua, lines 18-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:GetAllVehicleSkinDatas]
VehicleSkinLogic.GetAllVehicleSkinDatas = function(dataContainer)
  if dataContainer == nil then
    return
  end
  dataContainer:Reset()
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  local equippedSkinID = VehicleSkinLogic.GetEquippedSkinIDByVehicleItemID(vehicleItemID)
  local vehicleFrontendContext = VehicleUIContextLogic.GetVehicleFrontendContextFromFrontend()
  VehicleSkinLogic._InternalGetDefaultSkinUIData(dataContainer, vehicleItemID, equippedSkinID, vehicleFrontendContext)
  VehicleSkinLogic._InternalGetSkinUIDatas(dataContainer, vehicleItemID, equippedSkinID, vehicleFrontendContext)
  dataContainer:SortFromSortID()
end

-- Original source @VehicleSkinLogic.lua, lines 35-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:_InternalGetDefaultSkinUIData]
VehicleSkinLogic.InternalGetDefaultSkinUIData = function(dataContainer, vehicleItemID, equippedSkinID, vehicleFrontendContext)
  local id = 0
  local guid = 0
  local itemBase = ItemBase:NewIns(id)
  itemBase:SetFakeIDs(id, 0)
  local name = VehicleHelperTool.GetVehicleNameByID(vehicleItemID)
  name = string.format(Module.Vehicle.Config.Loc.VehicleSkinMainDefaultSkinFormat, name)
  local bIsLock = false
  local bIsEquipped = id == equippedSkinID
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(id)
  itemUIData:SetGUID(guid)
  itemUIData:SetName(name)
  itemUIData:SetLocked(bIsLock)
  itemUIData:SetEquipped(bIsEquipped)
  itemUIData:SetObtainSource(EVehicleSkinObtainSource.Obtained)
  itemUIData:SetItemBase(itemBase)
  itemUIData:SetVehicleItemID(vehicleItemID)
end

-- Original source @VehicleSkinLogic.lua, lines 61-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:_InternalGetSkinUIDatas]
VehicleSkinLogic.InternalGetSkinUIDatas = function(dataContainer, vehicleItemID, equippedSkinID, vehicleFrontendContext)
  local vehicleSkinDataTable = Facade.TableManager:GetTable("Vehicle/VehicleSkin")
  if isinvalid(vehicleSkinDataTable) then
    logerror("Vehicle/VehicleSkin is nil")
    return
  end
  for _, vehicleSkinInfo in pairs(vehicleSkinDataTable) do
    local vehicleID = tonumber(vehicleSkinInfo.VehicleItemID)
    local bIsSame = vehicleItemID == vehicleID
    if bIsSame then
      VehicleSkinLogic._InternalGetVehicleSkinListUIDatas(dataContainer, vehicleSkinInfo, equippedSkinID, vehicleItemID, vehicleFrontendContext)
    end
  end
end

-- Original source @VehicleSkinLogic.lua, lines 76-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:_InternalGetVehicleSkinListUIDatas]
VehicleSkinLogic.InternalGetVehicleSkinListUIDatas = function(dataContainer, vehicleSkinInfo, equippedSkinID, vehicleItemID, vehicleFrontendContext)
  local id = tonumber(vehicleSkinInfo.SkinID)
  local itemBase = Server.CollectionServer:GetCollectionItemById(id, 0)
  local bIsOwned = isvalid(itemBase)
  local bShow = vehicleSkinInfo.OpenCollection or bIsOwned
  if not bShow then
    return
  end
  local guid = id
  if not bIsOwned then
    itemBase = ItemBase:NewIns(id)
    itemBase:SetFakeIDs(id, 0)
  end
  local name = vehicleSkinInfo.SkinName
  local bIsLock = not bIsOwned
  local bIsEquipped = id == equippedSkinID
  local unlockText = vehicleSkinInfo.Unlock
  local obtainSource = EVehicleSkinObtainSource.Unknown
  if unlockText == nil or unlockText == "" then
    unlockText = nil
    obtainSource = EVehicleSkinObtainSource.UnableObtain
  end
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(id)
  itemUIData:SetGUID(guid)
  itemUIData:SetName(name)
  itemUIData:SetLocked(bIsLock)
  itemUIData:SetEquipped(bIsEquipped)
  itemUIData:SetUnlockText(unlockText)
  itemUIData:SetObtainSource(obtainSource)
  itemUIData:SetItemBase(itemBase)
  itemUIData:SetVehicleItemID(vehicleItemID)
end

-- Original source @VehicleSkinLogic.lua, lines 115-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:GetObtainString]
VehicleSkinLogic.GetObtainString = function(obtainSource, unlockText)
  if obtainSource == EVehicleSkinObtainSource.UnableObtain then
    return Module.Vehicle.Config.Loc.VehicleSkinMainUnableObtainSource
  elseif obtainSource == EVehicleSkinObtainSource.Obtained then
    return Module.Vehicle.Config.Loc.VehicleSkinMainAlreadyObtainSource
  else
    return unlockText
  end
end

-- Original source @VehicleSkinLogic.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:IsUnableObtain]
VehicleSkinLogic.IsUnableObtain = function(obtainSource)
  return obtainSource == EVehicleSkinObtainSource.UnableObtain
end

-- Original source @VehicleSkinLogic.lua, lines 130-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:GetEquippedSkinIDByVehicleItemID]
VehicleSkinLogic.GetEquippedSkinIDByVehicleItemID = function(vehicleItemID)
  local skinID = 0
  local vehicleInfo = Server.VehicleServer:GetMPVehicleUnLockedInfoByID(vehicleItemID)
  local bIsValid = isvalid(vehicleInfo)
  if not bIsValid then
    return skinID
  end
  skinID = vehicleInfo.skin
  return skinID
end

-- Original source @VehicleSkinLogic.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:CSMPChangeVehicleSkinReq]
VehicleSkinLogic.CSMPChangeVehicleSkinReq = function(SkinID)
  local vehicleItemID = VehicleUIContextLogic.GetItemID()
  Server.VehicleServer:CSMPChangeVehicleSkinReq(vehicleItemID, SkinID)
end

-- Original source @VehicleSkinLogic.lua, lines 146-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:GetPakCategoryByVehicleID]
VehicleSkinLogic.GetPakCategoryByVehicleID = function(vehicleSkinID)
  local bIsValid = ItemHelperTool.GetMainTypeById(vehicleSkinID) == EItemType.VehicleSkin
  if not bIsValid then
    logerror("vehicleSkinID: ", vehicleSkinID, " is not vehicleSkinID")
    return
  end
  local vehicleDefaultSkinAppearanceID = VehicleHelperTool.GetVehicleDefaultSkinAppearanceIDByID(vehicleSkinID)
  if vehicleDefaultSkinAppearanceID == nil or vehicleDefaultSkinAppearanceID == 0 then
    return
  end
  local vehicleSkinPakPolicyDataTable = Facade.TableManager:GetTable("Vehicle/VehicleSkinPakPolicy")
  if isinvalid(vehicleSkinPakPolicyDataTable) then
    logerror("Vehicle/VehicleSkinPakPolicy is nil")
    return
  end
  for _, vehicleSkinPakPolicyInfo in pairs(vehicleSkinPakPolicyDataTable) do
    local id = tonumber(vehicleSkinPakPolicyInfo.Id)
    if id == vehicleDefaultSkinAppearanceID then
      return vehicleSkinPakPolicyInfo.Category
    end
  end
end

-- Original source @VehicleSkinLogic.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.Skin.VehicleSkinLogic][string:GetIsShowVehicleSkin]
VehicleSkinLogic.GetIsShowVehicleSkin = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(Module.Vehicle.Config.Const.VehicleMainViewSkinTab) ~= EFirstLockResult.Disappear
end

return VehicleSkinLogic
