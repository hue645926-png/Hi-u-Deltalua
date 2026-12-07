-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @VehicleInspectorLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleInspectorLogic = {}

-- Original source @VehicleInspectorLogic.lua, lines 16-18.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:OpenMainUI]
VehicleInspectorLogic.VehicleInspectorLogic_OpenMainUI = function(uiParam)
  Module.Vehicle:OpenStackUIWithParam(UIName2ID.VehicleInspectorMainView, uiParam)
end

-- Original source @VehicleInspectorLogic.lua, lines 20-29.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:GetAllVehicleData]
VehicleInspectorLogic.VehicleInspectorLogic_GetAllVehicleData = function(dataContainer)
  if dataContainer == nil then
    return
  end
  dataContainer:Reset()
  VehicleInspectorLogic._InternalGetVehicleUIDatas(dataContainer)
  dataContainer:SortFromSortID()
end

-- Original source @VehicleInspectorLogic.lua, lines 31-40.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:_InternalGetVehicleUIDatas]
VehicleInspectorLogic.VehicleInspectorLogic_InternalGetVehicleUIDatas = function(dataContainer)
  local vehicleUnlockDataTable = Facade.TableManager:GetTable("Vehicle/VehicleUnlock")
  if isinvalid(vehicleUnlockDataTable) then
    logerror("Vehicle/VehicleUnlock is nil")
    return
  end
  for _, vehicleUnlockInfo in pairs(vehicleUnlockDataTable) do
    VehicleInspectorLogic._InternalGetVehicleListUIDatas(dataContainer, vehicleUnlockInfo)
  end
end

-- Original source @VehicleInspectorLogic.lua, lines 42-109.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:_InternalGetVehicleListUIDatas]
VehicleInspectorLogic.VehicleInspectorLogic_InternalGetVehicleListUIDatas = function(dataContainer, vehicleUnlockTableInfo)
  local id = tonumber(vehicleUnlockTableInfo.ID)
  local guid = id
  local itemBase = ItemBase:NewIns(id)
  itemBase:SetFakeIDs(id, 0)
  local name = vehicleUnlockTableInfo.VehicleName
  local bIsLock = not Server.VehicleServer:IsUnlockMPVehicleByID(id)
  local unlockMethod = EVehicleUnlockMethod.Unknown
  local jumpID = 0
  local unLockText
  if bIsLock then
    unlockMethod = tonumber(vehicleUnlockTableInfo.UnlockMethod)
    local unlockPara = tonumber(vehicleUnlockTableInfo.UnlockPara)
    if unlockMethod == EVehicleUnlockMethod.Level then
      local level = Server.RoleInfoServer.accountLevel
      if unlockPara <= level then
        logwarning("VehicleInspectorLogic._InternalGetPartMainListUIDatas ---Error  level: ", level, " >= unlockPara: ", unlockPara)
      end
      unLockText = string.format(Module.Vehicle.Config.Loc.VehicleInspectorMainLevelUnlockText, unlockPara)
    else
      unlockMethod, jumpID = VehicleInspectorLogic.VehicleOtherUnlock(id)
      if unlockMethod == EVehicleUnlockMethod.Unknown then
        unLockText = vehicleUnlockTableInfo.UnlockDescription
        local unLockTextStr = tostring(vehicleUnlockTableInfo.UnlockDescription)
        local bIsNotValid = unLockTextStr == nil or unLockTextStr == "" or unLockTextStr == ""
        if bIsNotValid then
          unLockText = Module.Vehicle.Config.Loc.VehicleInspectorMainLockText
        end
      else
        unLockText = VehicleInspectorLogic.GetUnlockTextByUnlockMethod(unlockMethod)
      end
    end
  else
    local vehicleInfo = Server.VehicleServer:GetMPVehicleUnLockedInfoByID(id)
    itemBase:SetRawVehicleInfo(vehicleInfo)
    local bCanModification = VehiclePartLogic.CouldModificationPart(id)
    local bShowSkin = VehicleSkinLogic.GetIsShowVehicleSkin()
    if not bCanModification and not bShowSkin then
      bIsLock = true
      unLockText = Module.Vehicle.Config.Loc.VehicleInspectorMainLockText
    end
  end
  local sortID = tonumber(vehicleUnlockTableInfo.SortID)
  if sortID == nil or sortID == 0 then
    sortID = id
  end
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(id)
  itemUIData:SetGUID(guid)
  itemUIData:SetName(name)
  itemUIData:SetLocked(bIsLock)
  itemUIData:SetUnlockMethod(unlockMethod)
  itemUIData:SetUnlockText(unLockText)
  itemUIData:SetVehicleSortID(sortID)
  itemUIData:SetItemBase(itemBase)
  itemUIData:SetMPUnlockJumpID(jumpID)
end

-- Original source @VehicleInspectorLogic.lua, lines 111-136.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:GetPakCategoryByVehicleID]
VehicleInspectorLogic.VehicleInspectorLogic_GetPakCategoryByVehicleID = function(vehicleItemID)
  local bIsValid = ItemHelperTool.GetMainTypeById(vehicleItemID) == EItemType.Vehicle
  if not bIsValid then
    logerror("vehicleItemID: ", vehicleItemID, " is not VehicleItemID")
    return
  end
  local bIsSupportTable = VehicleInspectorLogic.IsSupportTable()
  if not bIsSupportTable then
    return Module.Vehicle.Config.Const.VehicleMobilePakName
  end
  local vehicleID = VehicleHelperTool.GetVehicleIDByVehicleItemID(vehicleItemID)
  local vehiclePakPolicyDataTable = Facade.TableManager:GetTable("Vehicle/VehiclePakPolicy")
  if isinvalid(vehiclePakPolicyDataTable) then
    logerror("Vehicle/VehiclePakPolicy is nil")
    return
  end
  for _, vehiclePakPolicyInfo in pairs(vehiclePakPolicyDataTable) do
    local id = tonumber(vehiclePakPolicyInfo.Id)
    if id == vehicleID then
      return vehiclePakPolicyInfo.Category
    end
  end
end

-- Original source @VehicleInspectorLogic.lua, lines 138-140.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:IsSupportTable]
VehicleInspectorLogic.VehicleInspectorLogic_IsSupportTable = function()
  return Module.Vehicle.Config.Const.VehicleMobileSupportTable
end

-- Original source @VehicleInspectorLogic.lua, lines 142-158.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:VehicleOtherUnlock]
VehicleInspectorLogic.VehicleInspectorLogic_VehicleOtherUnlock = function(vehicleItemID)
  local itemUnlockRegistryItem = Server.ItemUnlockPathServer:GetPreferredItemUnlockPathRegistryItem(EArmedForceMode.MP, vehicleItemID)
  local bIsValid = isvalid(itemUnlockRegistryItem)
  if not bIsValid then
    return EGunsmithPartMPUnlockMethod.Unknown
  end
  local source = itemUnlockRegistryItem.source or -1
  local jumpID = itemUnlockRegistryItem.jumpID
  if source == EItemUnlockSources.Activity then
    return EGunsmithPartMPUnlockMethod.Activity, jumpID
  elseif source == EItemUnlockSources.Armory then
    return EGunsmithPartMPUnlockMethod.Armory, jumpID
  end
  return EGunsmithPartMPUnlockMethod.Unknown
end

-- Original source @VehicleInspectorLogic.lua, lines 160-170.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:GetUnlockTextByUnlockMethod]
VehicleInspectorLogic.VehicleInspectorLogic_GetUnlockTextByUnlockMethod = function(unlockMethod)
  local unlockText = Module.Vehicle.Config.Loc.VehicleInspectorMainOtherUnlockMaskText
  if unlockMethod == EVehicleUnlockMethod.Activity then
    unlockText = string.format(unlockText, Module.Vehicle.Config.Loc.VehicleInspectorMainUnlockActivityText)
  elseif unlockMethod == EVehicleUnlockMethod.Armory then
    unlockText = string.format(unlockText, Module.Vehicle.Config.Loc.VehicleInspectorMainUnlockArmoryText)
  else
    unlockText = Module.Vehicle.Config.Loc.VehicleInspectorMainLockText
  end
  return unlockText
end

-- Original source @VehicleInspectorLogic.lua, lines 172-179.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:CanUnlockByUnlockMethod]
VehicleInspectorLogic.VehicleInspectorLogic_CanUnlockByUnlockMethod = function(unlockMethod)
  if unlockMethod and (unlockMethod == EVehicleUnlockMethod.Activity or unlockMethod == EVehicleUnlockMethod.Armory) then
    return true
  end
  return false
end

-- Original source @VehicleInspectorLogic.lua, lines 181-183.
-- First live path: PRIMARY._G[string:VehicleInspectorLogic][string:MPUnlockJump]
VehicleInspectorLogic.VehicleInspectorLogic_MPUnlockJump = function(jumpID)
  Module.Jump:JumpByID(tonumber(jumpID))
end

return VehicleInspectorLogic
