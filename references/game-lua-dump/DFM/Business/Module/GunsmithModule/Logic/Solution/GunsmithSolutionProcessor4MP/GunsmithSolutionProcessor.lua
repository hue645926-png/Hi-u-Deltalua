-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP
-- Debug sources: @GunsmithSolutionProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSolutionProcessor4MP = {}

-- Original source @GunsmithSolutionProcessor.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:Reset]
GunsmithSolutionProcessor4MP.Reset = function(self)
  self._cacheForeachIDsParamList = nil
end

-- Original source @GunsmithSolutionProcessor.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ResolveSolutionStorageGroupID]
GunsmithSolutionProcessor4MP.ResolveSolutionStorageGroupID = function(self, slotGroupID)
  return GunsmithUIContextLogic.GetSolutionStorageSlotGroup(slotGroupID)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 68-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:GetShareSourceType]
GunsmithSolutionProcessor4MP.GetShareSourceType = function(self, slotGroupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(slotGroupID)
  return self:_GetShareSourceType(bIsRange)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 88-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:GetSuggestionPresetArray]
GunsmithSolutionProcessor4MP.GetSuggestionPresetArray = function(self, weaponID)
  local suggestionPresetConfig = WeaponHelperTool.GetSuggestionPresetConfigByItemID(weaponID)
  if isinvalid(suggestionPresetConfig) then
    return nil
  end
  return self:_PickSuggestionPresetArrayFromConfig(suggestionPresetConfig)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 103-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ProcessContext4OverrideSolution]
GunsmithSolutionProcessor4MP.ProcessContext4OverrideSolution = function(self, weaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  local bIsVaild = isvalid(weaponDescription)
  if not bIsVaild then
    return
  end
  bOverrideSkinInfo = setdefault(bOverrideSkinInfo, false)
  bOverridePendantInfo = setdefault(bOverridePendantInfo, false)
  local _, lockedSocketGUID2IDs = GunsmithUIContextLogic.ProcessLinkWeaponDescriptionNodeGUID(weaponDescription, false, bOverrideSkinInfo)
  local skinInfoParam
  if not bOverrideSkinInfo then
    skinInfoParam = GunsmithUIContextLogic.GetPbWeaponSkinInfoParamFromBackupServer()
  end
  local pendantInfo
  if bOverrideSkinInfo and not bOverridePendantInfo then
    pendantInfo = GunsmithUIContextLogic.GetPendantInfoFromBackupServer()
  end
  GunsmithUIContextLogic.SetFrontendFromWeaponDescription(weaponDescription)
  if not bOverrideSkinInfo then
    GunsmithUIContextLogic.SetSkin4Frontend(skinInfoParam)
  end
  if bOverrideSkinInfo and not bOverridePendantInfo then
    GunsmithUIContextLogic.SetPendant4Frontend(pendantInfo)
  end
  local bIsLock = GunsmithSolutionMainLogic.GetHadLockedItems(lockedSocketGUID2IDs)
  if not bIsLock then
    GunsmithUIContextLogic.SyncPart2ServerFromFrontendWithoutLockParts()
    return
  end
  GunsmithUIContextLogic.SetUIStateSimulate()
  GunsmithUIContextLogic.OverrideContextBackupFromDescription(weaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  self:OnPostProcessContext4OverrideSolution()
end

-- Original source @GunsmithSolutionProcessor.lua, lines 152-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ProcessSolutionSync]
GunsmithSolutionProcessor4MP.ProcessSolutionSync = function(self, res)
  local bUnSycnRangeSolution = GunsmithUIContextLogic.GetUnSycnRangeSolution()
  if not bUnSycnRangeSolution then
    return
  end
  local bIsSuccessSycnSolution = self:_InternalIsSuccessSycnSolution(res)
  if not bIsSuccessSycnSolution then
    return
  end
  self:OnPreProcessSolutionSync()
  self:OnProcessSolutionSync()
  self:OnPostProcessSolutionSync()
end

-- Original source @GunsmithSolutionProcessor.lua, lines 169-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalIsSuccessSycnSolution]
GunsmithSolutionProcessor4MP.InternalIsSuccessSycnSolution = function(self, res)
  local bIsValid = isvalid(res) and res.result and res.result == 0
  if not bIsValid then
    return false
  end
  local pass_through = res.pass_through
  local simulateString = tostring(EGunsmithUIState.Simulate)
  if pass_through ~= simulateString then
    return true
  end
  local propinfo4Server = GunsmithUIContextLogic._InternalGetInventoryPropInfo()
  local propinfo4Local = res.local_prop
  local bIsEqual = GunsmithUIContextLogic.CompareWeaponDescriptionByPropInfo(propinfo4Local, propinfo4Server)
  local bIsSuccessSycn = bIsEqual and not WeaponAssemblyTool.FastCheckSimulateByPropInfo(propinfo4Local)
  return bIsSuccessSycn
end

-- Original source @GunsmithSolutionProcessor.lua, lines 192-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:OnPreProcessSolutionSync]
GunsmithSolutionProcessor4MP.OnPreProcessSolutionSync = function(self)
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  GunsmithUIContextLogic.SetWeaponGUID4sycnSolution(weaponGUID)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:OnPostProcessSolutionSync]
GunsmithSolutionProcessor4MP.OnPostProcessSolutionSync = function(self)
  GunsmithUIContextLogic.SetUnSycnRangeSolution(false)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 206-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:CacheGunsmithForeachIDsFromDescriptionParam]
GunsmithSolutionProcessor4MP.CacheGunsmithForeachIDsFromDescriptionParam = function(self, param)
  local bIsValid = isvalid(self._cacheForeachIDsParamList) and isvalid(param)
  if not bIsValid then
    return
  end
  param:Reset()
  table.insert(self._cacheForeachIDsParamList, param)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 216-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:GetForeachIDsParam]
GunsmithSolutionProcessor4MP.GetForeachIDsParam = function(self, weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
  local param = self:InternalGetForeachIDsParam(weaponDescription)
  local bIsValid = isvalid(param)
  if not bIsValid then
    return param
  end
  param:OnInitParam(weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
  return param
end

-- Original source @GunsmithSolutionProcessor.lua, lines 226-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:InternalGetForeachIDsParam]
GunsmithSolutionProcessor4MP.InternalGetForeachIDsParam = function(self, weaponDescription)
  local bIsValid = GunsmithForeachIDsFromDescriptionParam.IsValid(weaponDescription)
  if not bIsValid then
    return nil
  end
  local param
  bIsValid = isvalid(self._cacheForeachIDsParamList)
  if not bIsValid then
    self._cacheForeachIDsParamList = {}
  end
  local index = self:_GetForeachIDsParamIndex()
  if index < 1 then
    param = GunsmithForeachIDsFromDescriptionParam.CreateParam()
    return param
  end
  param = self._cacheForeachIDsParamList[index]
  bIsValid = isvalid(param)
  if not bIsValid then
    param = GunsmithForeachIDsFromDescriptionParam.CreateParam()
  end
  table.remove(self._cacheForeachIDsParamList, index)
  return param
end

-- Original source @GunsmithSolutionProcessor.lua, lines 254-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_GetForeachIDsParamIndex]
GunsmithSolutionProcessor4MP.GetForeachIDsParamIndex = function(self)
  local bIsEmpty = table.isempty(self._cacheForeachIDsParamList)
  if bIsEmpty then
    return 0
  end
  return #self._cacheForeachIDsParamList
end

-- Original source @GunsmithSolutionProcessor.lua, lines 262-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ProcessForeachIDsContainedFromDescriptionPartNode]
GunsmithSolutionProcessor4MP.ProcessForeachIDsContainedFromDescriptionPartNode = function(self, weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
  groupID = groupID or GunsmithUIContextLogic.GetGroupID()
  local param = self:GetForeachIDsParam(weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
  local bIsVaild = isvalid(param)
  if not bIsVaild then
    return
  end
  self:OnPreProcessForeachIDsContainedFromDescriptionPartNode(param)
  self:OnProcessForeachIDsContainedFromDescriptionPartNode(param)
  self:OnPostProcessForeachIDsContainedFromDescriptionPartNode(param)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:OnPreProcessForeachIDsContainedFromDescriptionPartNode]
GunsmithSolutionProcessor4MP.OnPreProcessForeachIDsContainedFromDescriptionPartNode = function(self, param)
  param:OnInit()
end

-- Original source @GunsmithSolutionProcessor.lua, lines 281-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:OnProcessForeachIDsContainedFromDescriptionPartNode]
GunsmithSolutionProcessor4MP.OnProcessForeachIDsContainedFromDescriptionPartNode = function(self, param)
  self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromServer(param)
  self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromInventory(param)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 286-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:OnPostProcessForeachIDsContainedFromDescriptionPartNode]
GunsmithSolutionProcessor4MP.OnPostProcessForeachIDsContainedFromDescriptionPartNode = function(self, param)
  self:CacheGunsmithForeachIDsFromDescriptionParam(param)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 290-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromServer]
GunsmithSolutionProcessor4MP.InternalForeachIDsContainedFromDescriptionPartNode_FindIDsFromServer = function(self, param)
  local socketGUID2IDs = param:GetSocketGUID2IDs()
  local bIsEmpty = table.isempty(socketGUID2IDs)
  if bIsEmpty then
    return
  end
  for socketGUID, itemID in pairs(socketGUID2IDs) do
    self:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromServer(param, socketGUID, itemID)
  end
  local lastSocketGUID2IDs = param:GetLastSocketGUID2IDs()
  param:SetSocketGUID2IDs(lastSocketGUID2IDs)
  param:SetLastSocketGUID2IDs({})
end

-- Original source @GunsmithSolutionProcessor.lua, lines 310-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromServer]
GunsmithSolutionProcessor4MP.InternalForeachIDsContainedFromDescriptionPartNode_FindIDFromServer = function(self, param, socketGUID, itemID)
  local bIsNotValid = socketGUID == invalid_socket_guid or itemID == 0
  if bIsNotValid then
    return
  end
  local bVirutal = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
  if bVirutal then
    return
  end
  if self:InvokePendantPart(param, socketGUID, itemID) then
    return
  end
  local weaponDescription4Server = param:GetWeaponDescription4Server()
  local serverItemID, itemGUID = GPModularWeaponDescLogic.GetWeaponPartNodeIDFromSocketGUID(weaponDescription4Server, socketGUID)
  local bIsValid = serverItemID == itemID and itemGUID and itemGUID ~= 0
  if bIsValid then
    param:InvokeSuccessCallback(socketGUID, itemID, itemGUID)
    param:AddItemID4UsedSocketGUID2IDsServer(socketGUID, itemID)
    return
  end
  if self:InvokeReceiverPart(param, socketGUID, itemID) then
    return
  end
  param:AddItemID4LastSocketGUID2IDs(socketGUID, itemID)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 345-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:InvokePendantPart]
GunsmithSolutionProcessor4MP.InvokePendantPart = function(self, param, socketGUID, itemID)
  local bIsPendant = WeaponAssemblyTool.IsPendantPart(itemID)
  if not bIsPendant then
    return false
  end
  local bContainedPendant = param:GetBContainedPendant()
  if not bContainedPendant then
    return true
  end
  local itemBase = Server.CollectionServer:GetCollectionItemById(itemID, 0)
  local bIsValid = isvalid(itemBase)
  if bIsValid then
    local itemGUID = itemBase.gid or 0
    param:InvokeSuccessCallback(socketGUID, itemID, itemGUID)
  else
    param:InvokeFailedCallback(socketGUID, itemID, 0)
  end
  return true
end

-- Original source @GunsmithSolutionProcessor.lua, lines 368-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:InvokeReceiverPart]
GunsmithSolutionProcessor4MP.InvokeReceiverPart = function(self, param, socketGUID, itemID)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  if itemMainType ~= EItemType.Receiver then
    return false
  end
  return self:InternalInvokeReceiverPart(param, socketGUID, itemID)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 388-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:_GetItemFromInventory]
GunsmithSolutionProcessor4MP.GetItemFromInventory = function(self, itemID, groupID, index)
  local itemBase = GunsmithUIContextLogic.GetItemFromID(itemID, groupID, index)
  return itemBase ~= nil, itemBase
end

-- Original source @GunsmithSolutionProcessor.lua, lines 395-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:GetGunsmithUIParam4ImportSolution]
GunsmithSolutionProcessor4MP.GetGunsmithUIParam4ImportSolution = function(self, propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if bIsRange then
    return self:InternalGetGunsmithUIParamForRange(propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  end
  return self:InternalGetGunsmithUIParam(propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 407-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:InternalGetGunsmithUIParamForRange]
GunsmithSolutionProcessor4MP.InternalGetGunsmithUIParamForRange = function(self, propinfoFromImport, bIsSameWeapon, weaponGUID, groupID)
  local bIsValidWeaponGUID = weaponGUID and weaponGUID ~= 0
  if bIsSameWeapon and bIsValidWeaponGUID then
    local itembase = GunsmithUIContextLogic.GetItemByGid(weaponGUID, groupID)
    local bIsValid = isvalid(itembase)
    if bIsValid then
      return self:SetUIParamByItembase(propinfoFromImport, itembase, weaponGUID, groupID)
    end
  end
  local propInfo = WeaponAssemblyTool.GetGunPresetPropInfoByPropInfo(propinfoFromImport, groupID)
  propInfo = GunsmithSolutionMainLogic.ClearPropInfoGUIDsForSolution(propInfo)
  local uiParam = GunsmithUIParam.SetFromUserPropInfo(propInfo)
  uiParam:SetGroupID(groupID)
  local propInfoFromImport = GunsmithSolutionMainLogic.ClearPropInfoGUIDsForSolution(propinfoFromImport)
  uiParam:SetPropinfoFromImport(propInfoFromImport)
  return true, uiParam
end

-- Original source @GunsmithSolutionProcessor.lua, lines 426-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:SetUIParamByItembase]
GunsmithSolutionProcessor4MP.SetUIParamByItembase = function(self, propinfoFromImport, itembase, weaponGUID, groupID)
  if isinvalid(itembase) then
    return false
  end
  local propInfo = GunsmithSolutionMainLogic.ClearPropInfoGUIDsForSolution(propinfoFromImport)
  WeaponAssemblyTool.SetPropInfoWeaponGID(propInfo, weaponGUID)
  local serverPropInfo = itembase:GetRawPropInfo()
  WeaponAssemblyTool.OverrideAppearanceInfoByPropInfo(propInfo, serverPropInfo)
  local uiParam = GunsmithUIParam:NewIns()
  uiParam:SetItemBase(itembase)
  uiParam:SetGroupID(groupID)
  uiParam:SetPropinfoFromImport(propInfo)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if not bIsRange then
    uiParam:SetForceSycn(true)
  end
  return true, uiParam
end

-- Original source @GunsmithSolutionProcessor.lua, lines 453-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:ProcessSavePropinfoFromRange]
GunsmithSolutionProcessor4MP.ProcessSavePropinfoFromRange = function(self, propInfoEnterRange, handheldPropInfo, inRangeGroupID)
  local groupID = self:GetSlotGroupIDByRangeSlotGroupID(inRangeGroupID)
  local propInfo = self:GetValidWeaponPropInfo(propInfoEnterRange, handheldPropInfo, groupID)
  local bIsValid = WeaponAssemblyTool.IsValidWeaponPropInfo(propInfo)
  if not bIsValid then
    return
  end
  local bIsSameWeapon = WeaponAssemblyTool.IsSameWeapon(propInfoEnterRange, handheldPropInfo)
  GunsmithUIContextLogic.SetPropinfoFromRange(propInfo)
  GunsmithUIContextLogic.SetGroupIDFromRange(groupID)
  GunsmithUIContextLogic.SetIsSameWeaponWithEnterRange(bIsSameWeapon)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 473-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4MP][string:GetSlotGroupIDByRangeSlotGroupID]
GunsmithSolutionProcessor4MP.GetSlotGroupIDByRangeSlotGroupID = function(self, inRangeGroupID)
  return GunsmithUIContextLogic.GetInventorySlotGroup(inRangeGroupID)
end

return GunsmithSolutionProcessor4MP
