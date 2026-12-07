-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker
-- Debug sources: @GunsmithUIContextLogic_Helper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextLogic_Linker = {}

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 36-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessContextFromUIParam]
GunsmithUIContextLogic_Linker.ProcessContextFromUIParam = function(uiParam, bProcessContext)
  if uiParam == nil then
    uiParam = GunsmithUIParam:NewIns()
  end
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  uiContext:SetUIParam(uiParam)
  GunsmithUIContextLogic._InternalSetRangeState(uiParam)
  bProcessContext = setdefault(bProcessContext, true)
  if not bProcessContext then
    return
  end
  GunsmithUIContextLogic.ProcessContext()
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 54-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessRenderSceneObject]
GunsmithUIContextLogic_Linker.ProcessRenderSceneObject = function()
  GunsmithUIContextLogic.DebugContext("render")
  local param = UISceneObjectParamForWeapon:NewIns()
  local sceneData = WeaponUISceneData:NewIns()
  local cameraDefaultPoint = GunsmithUIContextLogic.GetCameraDefaultPoint()
  sceneData:SetCameraDefaultPoint(cameraDefaultPoint)
  local weaponActor = GunsmithUIContextLogic.GetWeaponAcator()
  sceneData:SetWeaponActor(weaponActor)
  local cameraActor = GunsmithUIContextLogic.GetCameraActor()
  sceneData:SetCameraActor(cameraActor)
  local cameraType = GunsmithUIContextLogic.GetCameraType()
  sceneData:SetCameraType(cameraType)
  local focusCenterConfig = GunsmithUIContextLogic.GetCameraFocusCenterPointConfig()
  sceneData:SetFocusCenterOffset(focusCenterConfig.FocusCenterOffset)
  sceneData:SetFocusCenterDistanceRatio(focusCenterConfig.FocusCenterDistanceRatio)
  param:SetSceneData(sceneData)
  local focusSocket = GunsmithUIContextLogic.GetFocusSocket()
  if focusSocket ~= nil then
    local focusNode = UISceneObjectParamForWeaponFocusNode:NewIns()
    focusNode:SetCameraPoint(focusSocket:GetCameraPoint())
    focusNode:SetAttachPartIndex(focusSocket:GetAttachPartIndex())
    param:SetFocusNode(focusNode)
  end
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local bIsValid = isvalid(weaponDescription)
  if bIsValid then
    weaponDescription:SetApplyTune(true)
    param:SetWeaponDesc(weaponDescription)
    GunsmithUIContextLogic._InternalSetDownloadState(param)
  else
    logerror("GunsmithUIContextLogic.ProcessRenderSceneObject --- weaponDescription is not Valid!!!")
  end
  Module.UISceneObject:Process(EUISceneObjectSocket.Weapon, param)
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 99-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalSetDownloadState]
GunsmithUIContextLogic_Linker.InternalSetDownloadState = function(param)
  local bIsValid = isvalid(param)
  if not bIsValid then
    logerror("[Catcherzhu] GunsmithUIContextLogic._InternalSetDownloadState param is not valid")
    return
  end
  local weaponItemID = GunsmithUIContextLogic.GetItemID()
  local functionID = WeaponAssemblyTool.GetFunctionIdByPresetID(weaponItemID)
  local moduleName = Module.ExpansionPackCoordinator:GetDownloadCategary(functionID)
  local bIsDownloaded4Weapon = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName)
  param:SetDownload4Weapon(bIsDownloaded4Weapon)
  local pakCategory = GunsmithUIContextLogic.GetRuntimeWeaponPartModuleKey()
  local bIsDownloaded4AllWeapon = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(pakCategory) == 1
  param:SetDownload4AllWeapon(bIsDownloaded4AllWeapon)
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 121-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetLockedSocketGUID2IDsFromWeaponDescription]
GunsmithUIContextLogic_Linker.GetLockedSocketGUID2IDsFromWeaponDescription = function(weaponDescription)
  local result = {}

  local function fCallback(socketGUID, itemID, itemGUID)
    result[socketGUID] = itemID
  end

  GunsmithUIContextLogic._ForeachIDsContainedFromDescriptionPartNode(weaponDescription, nil, fCallback)
  return result
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 133-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSimulateSocketGUID2IDsFromWeaponDescription]
GunsmithUIContextLogic_Linker.GetSimulateSocketGUID2IDsFromWeaponDescription = function(weaponDescription)
  local socketGUID2IDs = GunsmithUIContextLogic.GetLockSocketGUID2IDsFromMPWeaponDescription(weaponDescription, true)
  return socketGUID2IDs
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 140-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIDsContainedFromWeaponDescription]
GunsmithUIContextLogic_Linker.GetIDsContainedFromWeaponDescription = function(weaponDescription, bContainsFromInventory)
  local unlockedSocketGUID2GUIDs = {}
  local lockedSocketGUID2ItemIDs = {}
  local unlockedSocketGUID2ItemIDs = {}

  local function fOnSuccessCallback(socketGUID, itemID, itemGUID)
    unlockedSocketGUID2GUIDs[socketGUID] = itemGUID
    unlockedSocketGUID2ItemIDs[socketGUID] = itemID
  end

  local function fOnFailedCallback(socketGUID, itemID, itemGUID)
    lockedSocketGUID2ItemIDs[socketGUID] = itemID
  end

  GunsmithUIContextLogic._ForeachIDsContainedFromDescriptionPartNode(weaponDescription, fOnSuccessCallback, fOnFailedCallback, nil, bContainsFromInventory)
  return unlockedSocketGUID2GUIDs, lockedSocketGUID2ItemIDs, unlockedSocketGUID2ItemIDs
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 161-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIDsContainedInventoryFromWeaponDescription]
GunsmithUIContextLogic_Linker.GetIDsContainedInventoryFromWeaponDescription = function(weaponDescription, bOverrideSkinInfo)
  bOverrideSkinInfo = setdefault(bOverrideSkinInfo, false)
  local locked = {}
  local unlocked = {}
  local unlocked4Inventory = {}

  local function fOnSuccessCallback(socketGUID, itemID, itemGUID, bFromInventory)
    bFromInventory = setdefault(bFromInventory, false)
    unlocked[socketGUID] = itemGUID
    if bFromInventory then
      unlocked4Inventory[socketGUID] = itemGUID
    end
  end

  local function fOnFailedCallback(socketGUID, itemID, itemGUID)
    locked[socketGUID] = itemID
  end

  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local skinID
  if not bOverrideSkinInfo then
    skinID = GPModularWeaponDescLogic.GetSkinID(weaponDescription4Server)
  end
  GunsmithUIContextLogic.ProcessForeachIDsContainedFromDescriptionPartNode(weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, nil, skinID)
  return unlocked, locked, unlocked4Inventory
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 192-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetLockedIDsFromWeaponDescription]
GunsmithUIContextLogic_Linker.GetLockedIDsFromWeaponDescription = function(weaponDescription)
  local socketGUID2IDs = GunsmithUIContextLogic.GetLockedSocketGUID2IDsFromWeaponDescription(weaponDescription)
  local ids = {}
  for _, value in pairs(socketGUID2IDs) do
    table.insert(ids, value)
  end
  return ids, socketGUID2IDs
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 201-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSimulateIDsFromWeaponDescription]
GunsmithUIContextLogic_Linker.GetSimulateIDsFromWeaponDescription = function(weaponDescription)
  local socketGUID2IDs = GunsmithUIContextLogic.GetSimulateSocketGUID2IDsFromWeaponDescription(weaponDescription)
  local ids = {}
  for _, value in pairs(socketGUID2IDs) do
    table.insert(ids, value)
  end
  return ids, socketGUID2IDs
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 210-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetLocksPartsFromPropInfos]
GunsmithUIContextLogic_Linker.GetLocksPartsFromPropInfos = function(curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo)
  local bSuccess, newPropInfos, unlockPartsInfos, lockPartsInfos = GunsmithUIContextLogic.OverrideDescSolutionFormPropInfos(curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo)
  return bSuccess, newPropInfos, lockPartsInfos
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:LinkWeaponDescriptionNodeGUIDFormPropInfos]
GunsmithUIContextLogic_Linker.LinkWeaponDescriptionNodeGUIDFormPropInfos = function(curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo)
  return GunsmithUIContextLogic.OverrideDescSolutionFormPropInfos(curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo, true, true)
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 219-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideDescSolutionFormPropInfos]
GunsmithUIContextLogic_Linker.OverrideDescSolutionFormPropInfos = function(curPropInfos, targetPropInfos, groupID, bOverrideSkinInfo, bOverridePendantInfo, bLinkUnlockPartNodeGUID, bRemoveLockPartNode)
  local newPropInfos = {}
  local unlockPartsInfos = {}
  local lockPartsInfos = {}

  local function fReturnFunc(bSuccess)
    return bSuccess, newPropInfos, unlockPartsInfos, lockPartsInfos
  end

  local curPropInfosNum = #curPropInfos
  local targetPropInfosNum = #targetPropInfos
  if curPropInfosNum ~= targetPropInfosNum then
    return fReturnFunc(false)
  end
  local cache = {}
  for i = 1, curPropInfosNum do
    local curPropInfo = curPropInfos[i]
    local targetPropInfo = targetPropInfos[i]
    local bOverrideSucces, newPropInfo, unlockPartsInfo, lockPartsInfo = GunsmithUIContextLogic.OverrideDescSolutionAndLinkPartGUIDFromPropInfoWithCache(curPropInfo, targetPropInfo, groupID, cache, bOverrideSkinInfo, bOverridePendantInfo, bLinkUnlockPartNodeGUID, bRemoveLockPartNode)
    if not bOverrideSucces then
      return fReturnFunc(false)
    end
    newPropInfos[i] = newPropInfo
    unlockPartsInfos[i] = unlockPartsInfo
    lockPartsInfos[i] = lockPartsInfo
  end
  return fReturnFunc(true)
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideDescSolutionAndLinkPartGUIDFromPropInfo]
GunsmithUIContextLogic_Linker.OverrideDescSolutionAndLinkPartGUIDFromPropInfo = function(curPropInfo, targetPropInfo, groupID, bOverrideSkinInfo, bOverridePendantInfo, bLinkUnlockPartNodeGUID, bRemoveLockPartNode)
  return GunsmithUIContextLogic.OverrideDescSolutionAndLinkPartGUIDFromPropInfoWithCache(curPropInfo, targetPropInfo, groupID, nil, bOverrideSkinInfo, bOverridePendantInfo, bLinkUnlockPartNodeGUID, bRemoveLockPartNode)
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 252-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideDescSolutionAndLinkPartGUIDFromPropInfoWithCache]
GunsmithUIContextLogic_Linker.OverrideDescSolutionAndLinkPartGUIDFromPropInfoWithCache = function(curPropInfo, targetPropInfo, groupID, cache, bOverrideSkinInfo, bOverridePendantInfo, bLinkUnlockPartNodeGUID, bRemoveLockPartNode)
  local bIsValid = GunsmithUIContextLogic._InternalIsValidPropInfo(curPropInfo, targetPropInfo)
  if not bIsValid then
    return false
  end
  bLinkUnlockPartNodeGUID = setdefault(bLinkUnlockPartNodeGUID, false)
  bRemoveLockPartNode = setdefault(bRemoveLockPartNode, false)
  local weaponDescription4Server = WeaponAssemblyTool.PropInfo_To_Desc(curPropInfo, GPModularWeaponDescLogic.Acquire(true))
  local weaponDescription4Frontend = WeaponAssemblyTool.PropInfo_To_Desc(curPropInfo, GPModularWeaponDescLogic.Acquire(true))
  local targetWeaponDescription = WeaponAssemblyTool.PropInfo_To_Desc(targetPropInfo, GPModularWeaponDescLogic.Acquire(true))
  GunsmithUIContextLogic.OverrideDescSolutionFromDescription(weaponDescription4Frontend, targetWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  local unlockPartsInfo, lockPartsInfo = GunsmithUIContextLogic.GetLocksPartsFromPropInfo(weaponDescription4Frontend, weaponDescription4Server, groupID, cache)
  if bLinkUnlockPartNodeGUID then
    GunsmithUIContextLogic._InternalLinkPartNodeGUIDBySocketGUIDTable(weaponDescription4Frontend, unlockPartsInfo)
  end
  if bRemoveLockPartNode then
    GunsmithUIContextLogic._InternalRemovePartNodeBySocketGUIDTable(weaponDescription4Frontend, lockPartsInfo)
  end
  local newPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription4Frontend)
  return true, newPropInfo, unlockPartsInfo, lockPartsInfo
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 279-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalIsValidPropInfo]
GunsmithUIContextLogic_Linker.InternalIsValidPropInfo = function(curPropInfo, targetPropInfo)
  local bIsValid = isvalid(curPropInfo) and isvalid(targetPropInfo)
  bIsValid = bIsValid and curPropInfo.id and curPropInfo.id ~= 0
  bIsValid = bIsValid and targetPropInfo.id and targetPropInfo.id ~= 0 and targetPropInfo.id == curPropInfo.id
  return bIsValid
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 286-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalLinkPartNodeGUIDBySocketGUIDTable]
GunsmithUIContextLogic_Linker.InternalLinkPartNodeGUIDBySocketGUIDTable = function(weaponDescription, socketGUID2GUIDs)
  if isinvalid(weaponDescription) or table.isempty(socketGUID2GUIDs) then
    return
  end
  for socketGUID, itemGUID in pairs(socketGUID2GUIDs) do
    GPModularWeaponDescLogic.SetPartNodeGUID(weaponDescription, socketGUID, itemGUID)
  end
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 296-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalRemovePartNodeBySocketGUIDTable]
GunsmithUIContextLogic_Linker.InternalRemovePartNodeBySocketGUIDTable = function(weaponDescription, socketGUIDs)
  if isinvalid(weaponDescription) or table.isempty(socketGUIDs) then
    return
  end
  for socketGUID, value in pairs(socketGUIDs) do
    GunsmithUIContextLogic.RemovePartNodeFromweaponDescription(socketGUID, weaponDescription)
  end
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 306-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetLocksPartsFromPropInfo]
GunsmithUIContextLogic_Linker.GetLocksPartsFromPropInfo = function(curWeaponDescription, weaponDescription4Server, groupID, cache, bContainedPendant, bContainsFromInventory)
  local unlocks = {}
  local locks = {}

  local function fUnlockCallback(socketGUID, itemID, itemGUID)
    unlocks[socketGUID] = itemGUID
  end

  local function fLockCallback(socketGUID, itemID, itemGUID)
    locks[socketGUID] = itemID
  end

  GunsmithUIContextLogic.ProcessForeachIDsContainedFromDescriptionPartNode(curWeaponDescription, weaponDescription4Server, fUnlockCallback, fLockCallback, groupID, nil, cache, bContainedPendant, bContainsFromInventory)
  return unlocks, locks
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 323-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideDescSolutionFromPropInfo]
GunsmithUIContextLogic_Linker.OverrideDescSolutionFromPropInfo = function(curPropInfo, targetPropInfo, bOverrideSkinInfo, bOverridePendantInfo)
  local bIsValid = GunsmithUIContextLogic._InternalIsValidPropInfo(curPropInfo, targetPropInfo)
  if not bIsValid then
    return false
  end
  local weaponDescription4Frontend = WeaponAssemblyTool.PropInfo_To_Desc(curPropInfo, GPModularWeaponDescLogic.Acquire(true))
  local targetWeaponDescription = WeaponAssemblyTool.PropInfo_To_Desc(targetPropInfo, GPModularWeaponDescLogic.Acquire(true))
  GunsmithUIContextLogic.OverrideDescSolutionFromDescription(weaponDescription4Frontend, targetWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  local newPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription4Frontend)
  return true, newPropInfo
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 339-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideDescSolutionFromDescription]
GunsmithUIContextLogic_Linker.OverrideDescSolutionFromDescription = function(curWeaponDescription, targetWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  bOverrideSkinInfo = setdefault(bOverrideSkinInfo, false)
  bOverridePendantInfo = setdefault(bOverridePendantInfo, false)
  local skinInfoParam
  if not bOverrideSkinInfo then
    skinInfoParam = GunsmithUIContextLogic.GetPbWeaponSkinInfoParamFromWeaponDescription(curWeaponDescription)
  end
  local pendantInfo
  if bOverrideSkinInfo and not bOverridePendantInfo then
    pendantInfo = GunsmithUIContextLogic.GetPendantInfoFromWeaponDescription(curWeaponDescription)
  end
  GPModularWeaponDescLogic.BuildFromModularWeaponDesc(curWeaponDescription, targetWeaponDescription)
  if not bOverrideSkinInfo then
    GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(curWeaponDescription, skinInfoParam)
  end
  if bOverrideSkinInfo and not bOverridePendantInfo then
    GPModularWeaponDescLogic.SetSkinFromPendantInfo(curWeaponDescription, pendantInfo)
  end
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 365-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_ForeachIDsContainedFromDescriptionPartNode]
GunsmithUIContextLogic_Linker.ForeachIDsContainedFromDescriptionPartNode = function(weaponDescription, fOnSuccessCallback, fOnFailedCallback, bContainedPendant, bContainsFromInventory)
  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  GunsmithUIContextLogic.ProcessForeachIDsContainedFromDescriptionPartNode(weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, nil, nil, nil, bContainedPendant, bContainsFromInventory)
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 372-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_ForeachIDsContainedFromDescriptionPartNodeOnlyCheckBackupServer]
GunsmithUIContextLogic_Linker.ForeachIDsContainedFromDescriptionPartNodeOnlyCheckBackupServer = function(weaponDescription, fOnSuccessCallback, fOnFailedCallback, bContainedPendant)
  local weaponDescription4Server = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  GunsmithUIContextLogic.ProcessForeachIDsContainedFromDescriptionPartNode(weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, nil, nil, nil, bContainedPendant, false)
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 377-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPresetPropinfo]
GunsmithUIContextLogic_Linker.GetPresetPropinfo = function(weaponID, guid, skinInfoParam, armedForceMode, bClear)
  armedForceMode = GunsmithUIContextLogic.GetArmedForceMode(armedForceMode)
  bClear = setdefault(bClear, true)
  local presetId = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(weaponID, armedForceMode, bClear)
  local weaponDescription = WeaponAssemblyTool.PresetRow_to_Desc(presetId)
  guid = setdefault(guid, 0)
  GPModularWeaponDescLogic.SetPartNodeGUID(weaponDescription, 0, guid)
  local bIsValid = isvalid(skinInfoParam)
  if bIsValid then
    GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription, skinInfoParam)
  end
  local propInfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription)
  return propInfo
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 399-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetInventoryItemIDAndItemGUIDBySocketGUID]
GunsmithUIContextLogic_Linker.GetInventoryItemIDAndItemGUIDBySocketGUID = function(socketGUID)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local guid = GunsmithUIContextLogic.GetGUID()
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local propinfo = GunsmithUIContextLogic.GetWeaponPropInfo(weaponID, guid, groupID)
  local weaponDesc4Server = WeaponAssemblyTool.PropInfo_To_Desc(propinfo)
  local itemID, itemGUID = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDesc4Server, socketGUID)
  return itemID, itemGUID
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 409-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:OverrideContextFromLocal4Simulate]
GunsmithUIContextLogic_Linker.OverrideContextFromLocal4Simulate = function(itemID, itemGUID, socketGUID)
  local weaponDescription4BackupLocal = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  GunsmithUIContextLogic.ImmediatelyAddPartNode(itemID, itemGUID, socketGUID, weaponDescription4BackupLocal)
  local propinfo4Local = WeaponAssemblyTool.Desc_To_PropInfo(weaponDescription4BackupLocal)
  local processor = GunsmithUIContextLogic._GetContextProcessor(EGunsmithUIState.Simulate)
  processor:OverrideContextFromServerPartUpdated(propinfo4Local)
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 418-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ImmediatelyAddPartNode]
GunsmithUIContextLogic_Linker.ImmediatelyAddPartNode = function(itemID, itemGUID, socketGUID, weaponDescription, itemInfoContext)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  local bSuccess, result = processor:InternalAddPartNode(itemID, itemGUID, socketGUID, weaponDescription, itemInfoContext)
  if not bSuccess then
    logerror("GunsmithUIContextLogic.ImmediatelyAddPartNode, fail:", result, itemID, itemGUID, socketGUID)
  end
  return bSuccess, result
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 427-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsEqualServerPropinfo]
GunsmithUIContextLogic_Linker.IsEqualServerPropinfo = function(inPropinfo, groupID)
  local bIsValid = isvalid(inPropinfo) and inPropinfo.id and inPropinfo.id ~= 0
  if not bIsValid then
    return true
  end
  local weaponID = inPropinfo.id
  local guid = inPropinfo.gid
  local propinfo
  bIsValid = guid and guid ~= 0
  local bIsEqual = false
  if bIsValid then
    propinfo = GunsmithUIContextLogic.GetWeaponPropInfo(weaponID, guid, groupID)
  end
  bIsValid = isvalid(propinfo)
  if not bIsValid then
    propinfo = GunsmithUIContextLogic.GetPresetPropinfo(weaponID)
    bIsValid = isvalid(propinfo)
    if not bIsValid then
      propinfo = inPropinfo
      logerror("GunsmithUIContextLogic.IsEqualServerPropinfo, weaponID: ", weaponID, ", groupID: ", groupID, ", Can not Get PresetPropinfo!!!")
    end
    bIsEqual = GunsmithUIContextLogic.CompareWeaponDescriptionByPropInfo(propinfo, inPropinfo)
  else
    bIsEqual = GunsmithUIContextLogic.CompareWeaponDescriptionByPropInfo(propinfo, inPropinfo)
  end
  return bIsEqual, propinfo
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 457-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CompareWeaponDescriptionByPropInfo]
GunsmithUIContextLogic_Linker.CompareWeaponDescriptionByPropInfo = function(lPropInfo, rPropInfo)
  local lWeaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(lPropInfo, GPModularWeaponDescLogic.Acquire(true))
  local rWeaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(rPropInfo, GPModularWeaponDescLogic.Acquire(true))
  local bIsEqual = WeaponHelperTool.CompareWeaponDescription(lWeaponDesc, rWeaponDesc)
  return bIsEqual
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 464-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetLockSocketGUID2IDsFromMPWeaponDescription]
GunsmithUIContextLogic_Linker.GetLockSocketGUID2IDsFromMPWeaponDescription = function(weaponDescription, bContainedReceiver)
  local socketGUID2IDs = {}
  if isinvalid(weaponDescription) then
    return socketGUID2IDs
  end
  local parts = weaponDescription:GetAllParts()
  local totalCount = parts:Num()
  if totalCount < 1 then
    return socketGUID2IDs
  end
  bContainedReceiver = setdefault(bContainedReceiver, false)

  local function fIsValid(itemID)
    return itemID ~= nil and itemID ~= 0
  end

  local invalidSocketGUID = G_GUNSMITH.SOCKET_GUID_INVALID

  local function fIsValidSocketGUID(socketGUID, itemID)
    if socketGUID == nil then
      return false
    end
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsReceiver = itemMainType == EItemType.Receiver
    if bContainedReceiver and bIsReceiver and socketGUID == 0 then
      return true
    end
    if socketGUID == 0 then
      return false
    end
    return socketGUID ~= invalidSocketGUID
  end

  for i = 1, totalCount do
    local index = i - 1
    local node = parts:Get(index)
    local itemID = node.ItemId
    local socketGUID = node.SocketGUID
    local itemGUID = node.GUID
    local bIsValidPart = GunsmithUIContextLogic._InternalIsValidPart(itemID, bContainedReceiver)
    local bIsValidSocketGUID = fIsValidSocketGUID(socketGUID, itemID)
    local bIsLocked = not fIsValid(itemGUID)
    if bIsValidPart and bIsValidSocketGUID and bIsLocked then
      socketGUID2IDs[socketGUID] = itemID
    end
  end
  return socketGUID2IDs
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 516-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalIsValidPart]
GunsmithUIContextLogic_Linker.InternalIsValidPart = function(itemID, bContainedReceiver)
  if itemID == nil or itemID == 0 then
    return false
  end
  local bVirutal = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
  if bVirutal then
    return false
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsReceiver = itemMainType == EItemType.Receiver
  if bIsReceiver then
    return bContainedReceiver
  end
  local bIsAdapter = itemMainType == EItemType.Adapter
  if not bIsAdapter then
    return false
  end
  local bIsPendant = WeaponAssemblyTool.IsPendantPart(itemID)
  if bIsPendant then
    return false
  end
  return true
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 545-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCurSlotType]
GunsmithUIContextLogic_Linker.GetCurSlotType = function()
  local itemSlotType = GunsmithUIContextLogic.GetSlotTypeByItemGUID()
  local bIsWeaponSlotType = GunsmithUIContextLogic.IsSupportedWeaponSlotType(itemSlotType)
  if bIsWeaponSlotType then
    return itemSlotType
  end
  local slotType = GunsmithUIContextLogic.GetSlotType()
  local bIsValid = slotType and slotType ~= ESlotType.None
  if bIsValid then
    return slotType
  end
  return itemSlotType
end

-- Original source @GunsmithUIContextLogic_Helper.lua, lines 560-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSlotTypeByItemGUID]
GunsmithUIContextLogic_Linker.GetSlotTypeByItemGUID = function()
  local bIsFromUserPropInfo = GunsmithUIContextLogic.GetIsFromUserPropInfo()
  if bIsFromUserPropInfo then
    return ESlotType.None
  end
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  local itemBase = GunsmithUIContextLogic.GetItemByGid(weaponGUID)
  local bIsValid = isvalid(itemBase) and itemBase.GetSlotType
  if not bIsValid then
    return ESlotType.None
  end
  return itemBase:GetSlotType()
end

return GunsmithUIContextLogic_Linker
