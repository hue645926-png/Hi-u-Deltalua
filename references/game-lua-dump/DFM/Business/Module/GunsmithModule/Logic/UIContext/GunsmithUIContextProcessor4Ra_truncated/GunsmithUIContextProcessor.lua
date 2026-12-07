-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>
-- Debug sources: @GunsmithUIContextProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextProcessor4Ra_truncated = {}

-- Original source @GunsmithUIContextProcessor.lua, lines 25-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OverrrideFrontend]
GunsmithUIContextProcessor4Ra_truncated.OverrrideFrontend = function(self)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 31-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OverrideContextFromServerSkinUpdated]
GunsmithUIContextProcessor4Ra_truncated.OverrideContextFromServerSkinUpdated = function(self)
  local propinfo = self:InternalOverridePropinfo()
  local skinInfoParam = WeaponAssemblyTool.GetNewPbWeaponSkinInfoParam()
  skinInfoParam = WeaponAssemblyTool.SetPropInfo2PbWeaponSkinInfoParam(propinfo, skinInfoParam)
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription, skinInfoParam)
  self:OnOverrideContextFromServerSkinUpdated(skinInfoParam)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 46-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalOverrideContextBackupFromDescription]
GunsmithUIContextProcessor4Ra_truncated.InternalOverrideContextBackupFromDescription = function(self, syncWeaponDescription, inWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  GunsmithUIContextLogic.OverrideDescSolutionFromDescription(syncWeaponDescription, inWeaponDescription, bOverrideSkinInfo, bOverridePendantInfo)
  GPModularWeaponDescLogic.RefreshSocketNodeFlag(syncWeaponDescription)
  self:OnFrontendUpdated(syncWeaponDescription)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 54-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessAddPartNode]
GunsmithUIContextProcessor4Ra_truncated.ProcessAddPartNode = function(self, itemID, itemGUID, socketGUID)
  local weaponDescription4Backup = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  local weaponDescription4Frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  GPModularWeaponDescLogic.BuildFromModularWeaponDesc(weaponDescription4Frontend, weaponDescription4Backup)
  local bSuccess, result = self:InternalAddPartNode(itemID, itemGUID, socketGUID, weaponDescription4Frontend)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor.ProcessAddPartNode, fail:", result, itemID, itemGUID, socketGUID)
  end
  GunsmithUIContextLogic.SetFastEquipResult(result)
  self:OnFrontendUpdated()
end

-- Original source @GunsmithUIContextProcessor.lua, lines 69-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessSetSkinID]
GunsmithUIContextProcessor4Ra_truncated.ProcessSetSkinID = function(self, skinID, skinGUID)
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  if isinvalid(weaponDescription) then
    return
  end
  skinGUID = setdefault(skinGUID, 0)
  local skinInfoParam = weaponDescription:GetPbWeaponSkinInfoParam()
  skinInfoParam.SkinId = skinID
  skinInfoParam.SkinGid = skinGUID
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription, skinInfoParam)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 84-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessSetSkinInfoParam]
GunsmithUIContextProcessor4Ra_truncated.ProcessSetSkinInfoParam = function(self, skinInfoParam)
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription, skinInfoParam)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 89-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessSetSkinLockAllAppearance]
GunsmithUIContextProcessor4Ra_truncated.ProcessSetSkinLockAllAppearance = function(self, bLockAllAppearance)
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  if isinvalid(weaponDescription) then
    return
  end
  local skinInfoParam = weaponDescription:GetPbWeaponSkinInfoParam()
  skinInfoParam.bLockApperance = bLockAllAppearance
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription, skinInfoParam)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessSetPendantInfo]
GunsmithUIContextProcessor4Ra_truncated.ProcessSetPendantInfo = function(self, pendantInfo)
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  GPModularWeaponDescLogic.SetSkinFromPendantInfo(weaponDescription, pendantInfo)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 105-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessSetDescription]
GunsmithUIContextProcessor4Ra_truncated.ProcessSetDescription = function(self, weaponDescription)
  if isinvalid(weaponDescription) then
    return
  end
  self:OnFrontendUpdated(weaponDescription)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 118-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:SyncPart2Server]
GunsmithUIContextProcessor4Ra_truncated.SyncPart2Server = function(self, fastEquipResult, operationItemID, operationSocketGUID)
  local propinfo4Sync, propinfo4Local = self:InteralFormatParam4SyncContext()
  local pass = tostring(GunsmithUIContextLogic.GetUIState())

  local function fcallback(result)
    if not result then
      return
    end
    self:OnPostSyncPart2Server(result, fastEquipResult, operationItemID, operationSocketGUID)
    self:InternalProcessFastEquipResult(fastEquipResult, operationItemID, operationSocketGUID)
  end

  self:CSWAssemblyDepositPropUpdateReq(propinfo4Sync, fcallback, propinfo4Local)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 133-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OnPostSyncPart2Server]
GunsmithUIContextProcessor4Ra_truncated.OnPostSyncPart2Server = function(self, result, fastEquipResult, operationItemID, operationSocketGUID)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 163-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OnFrontendUpdated]
GunsmithUIContextProcessor4Ra_truncated.OnFrontendUpdated = function(self, inWeaponDescription)
  local frontend = GunsmithUIContextLogic.GetFrontend()
  if frontend == nil then
    return
  end
  local frontendWeaponDescription = frontend:GetWeaponDescription()
  if isvalid(inWeaponDescription) then
    GPModularWeaponDescLogic.BuildFromModularWeaponDesc(frontendWeaponDescription, inWeaponDescription)
  end
  local focusSocketGUID = GunsmithUIContextLogic.GetFocusSocketGUID()
  frontend:SetWeaponSocketSnapshot()
  local socketsSnapshot = GunsmithUIContextLogic.GetWeaponSocketSnapshot4FrontEnd()
  local focusSocket = socketsSnapshot:GetSocketFromGUID(focusSocketGUID)
  GunsmithUIContextLogic.SetFocusSocket(focusSocket)
  self:OnPostFrontendUpdated()
end

-- Original source @GunsmithUIContextProcessor.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OnPostFrontendUpdated]
GunsmithUIContextProcessor4Ra_truncated.OnPostFrontendUpdated = function(self)
  GunsmithUIContextLogic.UpdateMissionEquippedAndUnequippedPartList()
end

-- Original source @GunsmithUIContextProcessor.lua, lines 208-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessUIStateUpdated]
GunsmithUIContextProcessor4Ra_truncated.ProcessUIStateUpdated = function(self, state, bFromDataUpdated)
  self:OnUIStateUpdatedTLog(state, bFromDataUpdated)
  self:OnUIStateUpdated()
end

-- Original source @GunsmithUIContextProcessor.lua, lines 213-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:OnUIStateUpdatedTLog]
GunsmithUIContextProcessor4Ra_truncated.OnUIStateUpdatedTLog = function(self, state, bFromDataUpdated)
  local bIsSimulate = EGunsmithUIState.IsSimulateState(state)
  if bIsSimulate then
    GunsmithTLogLogic.TLogEnterSimulate()
    return
  end
  if not bFromDataUpdated then
    return
  end
  GunsmithTLogLogic.TLogExitSimulate()
end

-- Original source @GunsmithUIContextProcessor.lua, lines 236-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:SetTuneNodeValue]
GunsmithUIContextProcessor4Ra_truncated.SetTuneNodeValue = function(self, socketGUID, inTuneID, inValue)
  local frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  if isinvalid(frontend) then
    return
  end
  frontend:SeteTuneNodeValue(socketGUID, inTuneID, inValue)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 248-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalRelinkWeaponDescriptionRootNodeGUID]
GunsmithUIContextProcessor4Ra_truncated.InternalRelinkWeaponDescriptionRootNodeGUID = function(self, weaponDescription)
  local bIsFromUserPropInfo = GunsmithUIContextLogic.GetIsFromUserPropInfo()
  if not bIsFromUserPropInfo then
    return
  end
  local weaponGUID = GunsmithUIContextLogic.GetWeaponItemGUIDFormUser()
  local itemBase = GunsmithUIContextLogic.GetItemByGid(weaponGUID)
  if isinvalid(itemBase) then
    return
  end
  GPModularWeaponDescLogic.SetPartNodeGUID(weaponDescription, 0, weaponGUID)
  self:_InternalSetSyncSkinInfoParam(weaponDescription, itemBase)
  self:_InternalSetSyncPendantInfo(weaponDescription, itemBase)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 270-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalSetSyncSkinInfoParam]
GunsmithUIContextProcessor4Ra_truncated.InternalSetSyncSkinInfoParam = function(self, weaponDescription, itemBase)
  if isinvalid(itemBase) then
    return
  end
  local skinID = itemBase:Get_PropInfo_Weapon_SkinID()
  local bIsValid = skinID and skinID ~= 0
  if not bIsValid then
    return
  end
  local weaponDescription4Server = itemBase:GetRawDescObj()
  local skinInfoParam = GunsmithUIContextLogic.GetPbWeaponSkinInfoParamFromWeaponDescription(weaponDescription4Server)
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription, skinInfoParam)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 285-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalSetSyncPendantInfo]
GunsmithUIContextProcessor4Ra_truncated.InternalSetSyncPendantInfo = function(self, weaponDescription, itemBase)
  if isinvalid(itemBase) then
    return
  end
  local propinfo = itemBase:GetRawPropInfo()
  local pendantInfo = WeaponAssemblyTool.GetNewPendantInfo()
  pendantInfo = WeaponAssemblyTool.SetPropInfo2FPendantInfo(propinfo, pendantInfo)
  GPModularWeaponDescLogic.SetSkinFromPendantInfo(weaponDescription, pendantInfo)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 296-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalRelinkWeaponDescriptionNodeGUID]
GunsmithUIContextProcessor4Ra_truncated.InternalRelinkWeaponDescriptionNodeGUID = function(self, weaponDescription, bContainsFromInventory, bOverrideSkinInfo)
  bOverrideSkinInfo = setdefault(bOverrideSkinInfo, false)
  local unlockedSocketGUID2GUIDs, locked, unlocked4Inventory = GunsmithUIContextLogic.GetIDsContainedInventoryFromWeaponDescription(weaponDescription, bOverrideSkinInfo)
  bContainsFromInventory = setdefault(bContainsFromInventory, true)
  local unLockedCount = table.getkeynum(unlockedSocketGUID2GUIDs)
  local lockedCount = table.getkeynum(locked)
  local unLlocked4InventoryCount = table.getkeynum(unlocked4Inventory)
  local bFilterInventory = not bContainsFromInventory and 0 < lockedCount and 0 < unLlocked4InventoryCount
  for key, value in pairs(unlockedSocketGUID2GUIDs) do
    local bCanSet = not bFilterInventory or not unlocked4Inventory[key] or unlocked4Inventory[key] ~= value
    if bCanSet then
      GPModularWeaponDescLogic.SetPartNodeGUID(weaponDescription, key, value)
    end
  end
  for key, value in pairs(locked) do
    logerror("locked:", key, value)
  end
  return unlockedSocketGUID2GUIDs, locked
end

-- Original source @GunsmithUIContextProcessor.lua, lines 326-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalAddPartNode]
GunsmithUIContextProcessor4Ra_truncated.InternalAddPartNode = function(self, itemID, itemGUID, socketGUID, weaponDescription, itemInfoContext)
  if isinvalid(weaponDescription) then
    logerror("GunsmithUIContextProcessor.InternalAddPartNode, weaponDescription is null.")
    return
  end
  if isinvalid(itemInfoContext) then
    itemInfoContext = GPModularWeaponDescLogic.GetPartsDefaultItemInfoFromDesc(itemID, itemGUID, socketGUID, weaponDescription)
  end
  local result = UAssembleWeaponDataLibrary.AddNodeToDescFromSocketGUID(weaponDescription, itemID, itemGUID, itemInfoContext, socketGUID, false)
  weaponDescription:RelinkSocketGUID()
  local bSuccess = self:InternalCheckyFastEquipResult(result)
  return bSuccess, result
end

-- Original source @GunsmithUIContextProcessor.lua, lines 344-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalRemovePartNode]
GunsmithUIContextProcessor4Ra_truncated.InternalRemovePartNode = function(self, socketGUID, weaponDescription)
  if isinvalid(weaponDescription) then
    logerror("GunsmithUIContextProcessor.InternalRemovePartNode, weaponDescription is null.")
    return
  end
  local result = UAssembleWeaponDataLibrary.AutoRemoveNodeFromDescWithSocketGUID(weaponDescription, socketGUID, false)
  weaponDescription:RelinkSocketGUID()
  local bSuccess = self:InternalCheckyFastEquipResult(result)
  return bSuccess, result
end

-- Original source @GunsmithUIContextProcessor.lua, lines 358-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalCheckyFastEquipResult]
GunsmithUIContextProcessor4Ra_truncated.InternalCheckyFastEquipResult = function(self, result)
  if isinvalid(result) then
    return false
  end
  local bSuccess = result.bSuccess
  return bSuccess
end

-- Original source @GunsmithUIContextProcessor.lua, lines 367-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalProcessFastEquipResult]
GunsmithUIContextProcessor4Ra_truncated.InternalProcessFastEquipResult = function(self, result, opreationItemID, opreationSocketGUID)
  local bSuccess = self:InternalCheckyFastEquipResult(result)
  if not bSuccess then
    return
  end
  local socektIDS = {}
  for key, value in pairs(result.RecyclePartSocketIds) do
    socektIDS[key] = value
  end
  local opreationSocketID = GPModularWeaponDescLogic.DecodeSocketIDFromSocketGUID(opreationSocketGUID)
  local nameList = {}

  local function fcollect(index, itemID)
    if itemID == opreationItemID then
      return
    end
    local socketID = socektIDS[index]
    if socketID == opreationSocketID then
      return
    end
    local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if bIsVirtualPart then
      return
    end
    local name = ItemConfigTool.GetItemName(itemID)
    table.insert(nameList, tostring(name))
  end

  for index, itemID in pairs(result.RecyclePartItemIds) do
    fcollect(index, itemID)
  end
  if 0 < #nameList then
    local names = table.concat(nameList, tostring(Module.FastEquip.Config.Loc.PartItemRemoveSplit))
    Module.CommonTips:ShowSimpleTip(string.format(tostring(Module.FastEquip.Config.Loc.PartItemRemove), names))
  end
end

-- Original source @GunsmithUIContextProcessor.lua, lines 439-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:InternalRemoveAllPart]
GunsmithUIContextProcessor4Ra_truncated.InternalRemoveAllPart = function(self)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  local skinInfoParam = GunsmithUIContextLogic.GetPbWeaponSkinInfoParamFromWeaponDescription(sync)
  local propInfo = GunsmithUIContextLogic.GetPresetPropinfo(weaponID, weaponGUID, skinInfoParam)
  self:SyncPropInfo2Server(propInfo)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 460-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:CSWAssemblyDepositPropUpdateReq]
GunsmithUIContextProcessor4Ra_truncated.CSWAssemblyDepositPropUpdateReq = function(self, newPropInfo, fCallBack, local_prop)
  local curUIState = GunsmithUIContextLogic.GetUIState()
  local bCanSendReq = self:_InternalCanSendCSWAssemblyDepositPropUpdateReq()
  if not bCanSendReq then
    local bIsShipping = VersionUtil.IsShipping()
    if not bIsShipping then
      logerror("GunsmithUIContextProcessor:CSWAssemblyDepositPropUpdateReq -- UIState: ", curUIState, " can not CSWAssemblyDepositPropUpdateReq!!!")
      logerror("GunsmithUIContextProcessor:CSWAssemblyDepositPropUpdateReq -- ", debug.traceback())
      logerror("GunsmithUIContextProcessor:CSWAssemblyDepositPropUpdateReq -- newPropInfo: ", newPropInfo, ", local_prop: ", local_prop)
      LuaGlobalEvents.evtServerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithErrorOperationTips)
    end
    return
  end
  local bIsSimulate = curUIState == EGunsmithUIState.Simulate
  local bIsValid = isvalid(local_prop)
  if bIsSimulate and not bIsValid then
    local_prop = newPropInfo
  end
  local pass = tostring(curUIState)
  GunsmithUIContextLogic.CSWAssemblyDepositPropUpdateReq(newPropInfo, fCallBack, local_prop, pass)
end

-- Original source @GunsmithUIContextProcessor.lua, lines 482-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:_InternalCanSendCSWAssemblyDepositPropUpdateReq]
GunsmithUIContextProcessor4Ra_truncated.InternalCanSendCSWAssemblyDepositPropUpdateReq = function(self, curUIState)
  if curUIState == nil then
    curUIState = GunsmithUIContextLogic.GetUIState()
  end
  return curUIState ~= EGunsmithUIState.Range
end

-- Original source @GunsmithUIContextProcessor.lua, lines 489-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.UIContext.GunsmithUIContextProcessor4Ra<truncated>][string:ProcessRemovePartNodeFromweaponDescription]
GunsmithUIContextProcessor4Ra_truncated.ProcessRemovePartNodeFromweaponDescription = function(self, socketGUID, weaponDescription)
  local bSuccess, result = self:InternalRemovePartNode(socketGUID, weaponDescription)
  if not bSuccess then
    logerror("GunsmithUIContextProcessor:ProcessRemovePartNodeFromweaponDescription, fail:", socketGUID)
    return
  end
end

return GunsmithUIContextProcessor4Ra_truncated
