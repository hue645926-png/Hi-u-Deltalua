-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker
-- Debug sources: @GunsmithUIContextLogic_ExternalHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextLogic_Linker = {}

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 17-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsContainRawSolution]
GunsmithUIContextLogic_Linker.IsContainRawSolution = function(rawPropInfo, targetPropInfo)
  local bIsValid = isvalid(rawPropInfo) and isvalid(targetPropInfo)
  if not bIsValid then
    return false
  end
  local rawDescription = WeaponAssemblyTool.PropInfo_To_Desc(rawPropInfo, GPModularWeaponDescLogic.Acquire(true))
  local targetDescription = WeaponAssemblyTool.PropInfo_To_Desc(targetPropInfo, GPModularWeaponDescLogic.Acquire(true))
  bIsValid = isvalid(rawDescription) and isvalid(targetDescription)
  if not bIsValid then
    return false
  end
  local socketGUID2IDs = WeaponAssemblyTool.Desc_To_SocketGUID2IDs(rawDescription)
  if socketGUID2IDs == nil then
    return false
  end
  local bIsContain = true
  local invalid_socket_guid = G_GUNSMITH.SOCKET_GUID_INVALID

  local function fIsContain(socketGUID, itemID)
    if socketGUID == invalid_socket_guid or itemID == 0 then
      return true
    end
    local bVirutal = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if bVirutal then
      return true
    end
    local bIsPendant = WeaponAssemblyTool.IsPendantPart(itemID)
    if bIsPendant then
      return true
    end
    local targetItemID = GPModularWeaponDescLogic.GetWeaponPartNodeIDFromSocketGUID(targetDescription, socketGUID)
    return targetItemID == itemID
  end

  for socketGUID, id in pairs(socketGUID2IDs) do
    bIsContain = fIsContain(socketGUID, id)
    if not bIsContain then
      return false
    end
  end
  return bIsContain
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 67-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ResetWeaponPart]
GunsmithUIContextLogic_Linker.ResetWeaponPart = function(weaponID, weaponGUID, groupID, fCallBack)
  local propinfo4Sync = GunsmithUIContextLogic.GetWeaponPropInfo(weaponID, weaponGUID, groupID)
  local weaponDescription = WeaponAssemblyTool.PropInfo_To_Desc(propinfo4Sync)
  local skinInfoParam = GunsmithUIContextLogic.GetPbWeaponSkinInfoParamFromWeaponDescription(weaponDescription)
  local armedForceMode
  armedForceMode = GunsmithUIContextLogic.GetArmedForceMode(armedForceMode, groupID)
  local newPropinfo4Sync = GunsmithUIContextLogic.GetPresetPropinfo(weaponID, weaponGUID, skinInfoParam, armedForceMode)
  GunsmithUIContextLogic.CSWAssemblyDepositPropUpdateReq4External(newPropinfo4Sync, fCallBack, propinfo4Sync, groupID)
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 78-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CSWAssemblyDepositPropUpdateReq4External]
GunsmithUIContextLogic_Linker.CSWAssemblyDepositPropUpdateReq4External = function(newPropInfo, fCallBack, local_prop, pass_through, groupID)
  local dataType = GunsmithUIContextLogic.GetDepositWAssemblyType(groupID)
  local bIsApplySkin = GunsmithUIContextLogic.IsApplySkinByPropInfo(newPropInfo)
  Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(newPropInfo, fCallBack, nil, nil, nil, nil, local_prop, pass_through, bIsApplySkin, dataType, UpdateWeaponSource.Unkonwn)
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 90-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsCouldChangeGun]
GunsmithUIContextLogic_Linker.IsCouldChangeGun = function(itemBase, groupID)
  groupID = setdefault(groupID, ESlotGroup.Player)
  if groupID ~= ESlotGroup.Player then
    return true
  end
  local itemGID
  local bIsValidItem = isvalid(itemBase) and itemBase.gid
  if not bIsValidItem then
    return true
  end
  itemGID = itemBase.gid
  return GunsmithUIContextLogic.IsCouldChangeGunByItemGID(itemGID, groupID)
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 108-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsCouldChangeGunByUIParam]
GunsmithUIContextLogic_Linker.IsCouldChangeGunByUIParam = function(uiParam)
  local itemGID, groupID
  if isvalid(uiParam) then
    itemGID = uiParam:GetGUID()
    groupID = uiParam:GetGroupID()
  end
  return GunsmithUIContextLogic.IsCouldChangeGunByItemGID(itemGID, groupID)
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 118-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsCouldChangeGunByItemGID]
GunsmithUIContextLogic_Linker.IsCouldChangeGunByItemGID = function(itemGID, groupID)
  groupID = setdefault(groupID, ESlotGroup.Player)
  if groupID ~= ESlotGroup.Player then
    return true
  end
  if itemGID == nil then
    return true
  end
  local bIsReadytoGo = Server.MatchServer:GetIsReadytoGo()
  if not bIsReadytoGo then
    return true
  end
  local allEquippedWeaponItemGIDs = GunsmithUIContextLogic.GetAllEquippedWeaponItemGIDs(groupID)
  if table.isempty(allEquippedWeaponItemGIDs) then
    return true
  end
  if not table.contains(allEquippedWeaponItemGIDs, itemGID) then
    return true
  end
  return false
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 146-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetAllEquippedWeaponItemGIDs]
GunsmithUIContextLogic_Linker.GetAllEquippedWeaponItemGIDs = function(groupID)
  groupID = setdefault(groupID, ESlotGroup.Player)
  local allEquippedWeaponItemGIDs = {}
  local solSlotType = {
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.Pistrol
  }
  for _, slotType in pairs(solSlotType) do
    local itemGID = GunsmithUIContextLogic.InternalEquippedWeaponItemGID(slotType, groupID)
    if itemGID then
      table.insert(allEquippedWeaponItemGIDs, itemGID)
    end
  end
  return allEquippedWeaponItemGIDs
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 168-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:InternalEquippedWeaponItemGID]
GunsmithUIContextLogic_Linker.InternalEquippedWeaponItemGID = function(slotType, groupID)
  groupID = setdefault(groupID, ESlotGroup.Player)
  local itemSlot, equipItem, equipGID
  itemSlot = GunsmithUIContextLogic.GetSlot(slotType, groupID)
  if isvalid(itemSlot) then
    equipItem = itemSlot:GetEquipItem()
    if isinvalid(equipItem) then
      return
    end
    equipGID = equipItem.gid
  end
  return equipGID
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 185-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsCouldModifyGun]
GunsmithUIContextLogic_Linker.IsCouldModifyGun = function(uiID, uiParam)
  local bCanOpenGunsmithUI = GunsmithUIContextLogic.CanOpenGunsmithUI(uiID, uiParam)
  if not bCanOpenGunsmithUI then
    return false
  end
  local bColudChangeGun = GunsmithUIContextLogic.IsCouldChangeGunByUIParam(uiParam)
  if not bColudChangeGun then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithMainUINotEnterTipsText)
    return false
  end
  bColudChangeGun = GunsmithUIContextLogic.IsCouldChangeGunByPak(uiID, uiParam)
  if not bColudChangeGun then
    GunsmithUIContextLogic.ForceToInspectorUI(uiParam)
    return false
  end
  return true
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 208-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CanOpenGunsmithUI]
GunsmithUIContextLogic_Linker.CanOpenGunsmithUI = function(uiID, uiParam)
  local groupID
  if not isvalid(uiParam) then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithInspectorErrorParamTips)
    return false
  end
  groupID = uiParam:GetGroupID()
  if groupID == nil then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithInspectorErrorParamTips)
    return false
  end
  local bIsOpenInspectorMainUI = GunsmithUIContextLogic._IsInspectorMainUI(uiID)
  if bIsOpenInspectorMainUI then
    return GunsmithUIContextLogic.CanOpenInspectorMainUI(uiID, groupID)
  end
  local bCanOpen = GunsmithUIContextLogic.CanOpenGunsmithMainUI(uiParam)
  if not bCanOpen then
    return false
  end
  return true
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 237-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CanOpenInspectorMainUI]
GunsmithUIContextLogic_Linker.CanOpenInspectorMainUI = function(uiID, groupID)
  local bHasInspectorUI = GunsmithUIContextLogic.HasInspectorUI(groupID)
  if not bHasInspectorUI then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithInspectorErrorParamTips)
    return false
  end
  return true
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 247-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CanOpenGunsmithMainUI]
GunsmithUIContextLogic_Linker.CanOpenGunsmithMainUI = function(uiParam)
  if not isvalid(uiParam) then
    return false
  end
  local itemID = uiParam:GetItemID()
  local propinfo = uiParam:GetUserPropInfo()
  local bUser = isvalid(propinfo)
  if bUser then
    itemID = propinfo.id
  end
  if itemID == nil then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithInspectorErrorWeaponParamTips)
    return false
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsReceiver = itemMainType == EItemType.Receiver
  if not bIsReceiver then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithInspectorErrorWeaponParamTips)
    return false
  end
  return true
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 274-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_IsInspectorMainUI]
GunsmithUIContextLogic_Linker.IsInspectorMainUI = function(uiID)
  local bIsInspectorMainUI = uiID == UIName2ID.GunsmithSOLInspectorMainUI or uiID == UIName2ID.GunsmithRangeInspectorMainUI
  return bIsInspectorMainUI
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 280-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsCouldChangeGunByPak]
GunsmithUIContextLogic_Linker.IsCouldChangeGunByPak = function(uiID, uiParam)
  local bNotCheck = GunsmithUIContextLogic._IsInspectorMainUI(uiID)
  if bNotCheck then
    return true
  end
  local bIsDownload = GunsmithUIContextLogic.IsWeaponPakDownload()
  return bIsDownload
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 292-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsWeaponPakDownload]
GunsmithUIContextLogic_Linker.IsWeaponPakDownload = function()
  local bCheckPlatform = IsMobile()
  if not bCheckPlatform then
    return true
  end
  return Module.LitePackage:GetWeaponPartItemResDownloaded()
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetRuntimeWeaponPartModuleKey]
GunsmithUIContextLogic_Linker.GetRuntimeWeaponPartModuleKey = function()
  return Module.LitePackage:GetRuntimeWeaponPartModuleKey()
end

-- Original source @GunsmithUIContextLogic_ExternalHelper.lua, lines 305-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsAlreadyOpenUI]
GunsmithUIContextLogic_Linker.IsAlreadyOpenUI = function(uiID)
  if uiID == nil then
    return false
  end
  local currentUIID = Facade.UIManager:GetCurrentStackUIId()
  return currentUIID == uiID
end

return GunsmithUIContextLogic_Linker
