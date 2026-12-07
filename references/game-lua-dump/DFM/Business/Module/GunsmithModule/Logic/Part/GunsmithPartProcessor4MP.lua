-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP
-- Debug sources: @GunsmithPartProcessor4MP.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPartProcessor4MP = {}

-- Original source @GunsmithPartProcessor4MP.lua, lines 19-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:Ctor]
GunsmithPartProcessor4MP.Ctor = function(self)
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:GetValidListExceptModeLocks]
GunsmithPartProcessor4MP.GetValidListExceptModeLocks = function(self, validPartItemList, weaponID)
  return GunsmithSceneSocketLogic.GetValidListExceptMPLockParts(validPartItemList, weaponID)
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:ComputePartMainItemUIShowLockedDesc]
GunsmithPartProcessor4MP.ComputePartMainItemUIShowLockedDesc = function(self, itemUIData)
  return true
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:ComputePartMainItemUIShowPrice]
GunsmithPartProcessor4MP.ComputePartMainItemUIShowPrice = function(self, itemUIData)
  return false
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:OnResetInternalData]
GunsmithPartProcessor4MP.OnResetInternalData = function(self)
  GunsmithPartProcessor.OnResetInternalData(self)
  self._skinID = nil
  self._bIsUnlockMPWeapon2Part = false
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:OnPreProcessGetPartMainListUIDatas]
GunsmithPartProcessor4MP.OnPreProcessGetPartMainListUIDatas = function(self, dataContainer, param, missionRecordData)
  GunsmithPartProcessor.OnPreProcessGetPartMainListUIDatas(self, dataContainer, param, missionRecordData)
  self._skinID = GunsmithUIContextLogic.GetSkinIDFromBackupServer()
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 49-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:_InternalGetPartMainListUIDatas4Purchase]
GunsmithPartProcessor4MP.InternalGetPartMainListUIDatas4Purchase = function(self, itemID)
  local weaponID = self._param:GetWeaponID()
  self._bIsUnlockMPWeapon2Part = WeaponAssemblyTool.IsUnlockMPWeapon2PartIncludeSkin(weaponID, itemID, self._skinID)
  local itemBase
  if self._bIsUnlockMPWeapon2Part then
    itemBase = GunsmithUIContextLogic.GetItemFromID(itemID, ESlotGroup.MPApply)
  end
  if itemBase == nil or self._bIsParentSimulate then
    itemBase = ItemBase:NewIns(itemID)
    itemBase:SetFakeIDs(itemID, 0)
  end
  self:_InternalGetPartMainListUIDataBase(itemID, itemBase)
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 66-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:OnProcessesitemUIData4LockedState]
GunsmithPartProcessor4MP.OnProcessesitemUIData4LockedState = function(self, itemID, itemGUID, itemUIData)
  local bUnlock4Inventory = itemGUID and itemGUID ~= 0
  local bLock = not bUnlock4Inventory
  if self._bIsParentSimulate then
    bUnlock4Inventory = false
    bLock = true
  end
  local bIsLoackedBySimulate = self._bIsUnlockMPWeapon2Part and self._bIsParentSimulate
  local flag = bUnlock4Inventory and EGunsmithCommonDataFlag.OneEntity or EGunsmithCommonDataFlag.SecondEntity
  itemUIData:SetLocked(bLock)
  itemUIData:SetUnlock4Inventory(bUnlock4Inventory)
  itemUIData:SetFlag(flag)
  itemUIData:SetIsLoackedBySimulate(bIsLoackedBySimulate)
  self:_InternalOnProcessesitemUIData4LockedState(itemID, itemGUID, itemUIData)
  local weaponID = self._param:GetWeaponID()
  local unLockLvl = Server.WeaponAssemblyServer:GetWeaponPartsUnLockLvl(weaponID, itemID)
  local unlockMethod, jumpID = self:GetMPPartOtherUnlockPath(weaponID, itemID)
  local unLockText = self:GetPartMPUnlockMaskText(unlockMethod, unLockLvl)
  itemUIData:SetUnlockText(unLockText)
  itemUIData:SetMPUnlockMethod(unlockMethod)
  itemUIData:SetMPUnlockJumpID(jumpID)
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 96-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:GetMPPartOtherUnlockPath]
GunsmithPartProcessor4MP.GetMPPartOtherUnlockPath = function(self, weaponID, itemID)
  local itemUnlockRegistryItem = Server.ItemUnlockPathServer:GetPreferredItemUnlockPathRegistryItem(EArmedForceMode.MP, itemID)
  local bIsValid = isvalid(itemUnlockRegistryItem)
  if not bIsValid then
    local bIsInMPWeaponLevelPartsTable = WeaponAssemblyTool.IsInMPWeaponLevelPartsTable(weaponID, itemID)
    if bIsInMPWeaponLevelPartsTable then
      return EGunsmithPartMPUnlockMethod.Level
    end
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

-- Original source @GunsmithPartProcessor4MP.lua, lines 120-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:GetPartMPUnlockMaskText]
GunsmithPartProcessor4MP.GetPartMPUnlockMaskText = function(self, unlockMethod, unlockLevel)
  local unlockMaskText
  if unlockMethod == EGunsmithPartMPUnlockMethod.Activity then
    unlockMaskText = string.format(Module.Gunsmith.Config.Loc.GunsmithPartMainUIMPOtherUnlockMaskText, Module.Gunsmith.Config.Loc.GunsmithPartMainUIMPUnlockActivityText)
  elseif unlockMethod == EGunsmithPartMPUnlockMethod.Armory then
    unlockMaskText = string.format(Module.Gunsmith.Config.Loc.GunsmithPartMainUIMPOtherUnlockMaskText, Module.Gunsmith.Config.Loc.GunsmithPartMainUIMPUnlockArmoryText)
  elseif unlockMethod == EGunsmithPartMPUnlockMethod.Level then
    unlockMaskText = string.format(Module.Gunsmith.Config.Loc.WeaponUnlockLevelFormat, unlockLevel)
  end
  return unlockMaskText
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 132-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:GetPartMPButtonUnlockText]
GunsmithPartProcessor4MP.GetPartMPButtonUnlockText = function(self, unlockMethod)
  local buttonUnlockText = Module.Gunsmith.Config.Loc.GunsmithPartMainUILockTitleText
  if unlockMethod == EGunsmithPartMPUnlockMethod.Activity or unlockMethod == EGunsmithPartMPUnlockMethod.Armory then
    buttonUnlockText = Module.Gunsmith.Config.Loc.GunsmithPartMainUIButtonMPOtherUnlockText
  elseif unlockMethod == EGunsmithPartMPUnlockMethod.Level then
    buttonUnlockText = Module.Gunsmith.Config.Loc.GunsmithPartMainUIButtonMPLevelUnlockText
  end
  return buttonUnlockText
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 142-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:GetPartMPUnlockTipsText]
GunsmithPartProcessor4MP.GetPartMPUnlockTipsText = function(self, unlockMethod)
  local unlockTipsText = Module.Gunsmith.Config.Loc.GunsmithPartMainUINotGet
  if unlockMethod == EGunsmithPartMPUnlockMethod.Activity then
    unlockTipsText = string.format(Module.Gunsmith.Config.Loc.GunsmithPartMainUIMPOtherUnlockText, Module.Gunsmith.Config.Loc.GunsmithPartMainUIMPUnlockActivityText)
  elseif unlockMethod == EGunsmithPartMPUnlockMethod.Armory then
    unlockTipsText = string.format(Module.Gunsmith.Config.Loc.GunsmithPartMainUIMPOtherUnlockText, Module.Gunsmith.Config.Loc.GunsmithPartMainUIMPUnlockArmoryText)
  end
  return unlockTipsText
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:_CanSimulateOnDirectEquip]
GunsmithPartProcessor4MP.CanSimulateOnDirectEquip = function(self)
  return not GunsmithUIContextLogic.GetGroupIDIsRange()
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 163-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:_WriteUnlockBranch]
GunsmithPartProcessor4MP.WriteUnlockBranch = function(self, itemUIData)
  local unlockMethod = itemUIData:GetMPUnlockMethod()
  local title = self:GetPartMPButtonUnlockText(unlockMethod)
  itemUIData:SetUnlockMPBtn(true, title)
end

-- Original source @GunsmithPartProcessor4MP.lua, lines 170-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4MP][string:_WriteUnlockTipsByMode]
GunsmithPartProcessor4MP.WriteUnlockTipsByMode = function(self, itemUIData)
  local bLocked = itemUIData:GetStateLocked()
  local unlockMethod = itemUIData:GetMPUnlockMethod()
  local bShow = bLocked and unlockMethod == EGunsmithPartMPUnlockMethod.Activity or unlockMethod == EGunsmithPartMPUnlockMethod.Armory
  if not bShow then
    return
  end
  itemUIData:SetTips(true, 0, self:GetPartMPUnlockTipsText(unlockMethod))
end

return GunsmithPartProcessor4MP
