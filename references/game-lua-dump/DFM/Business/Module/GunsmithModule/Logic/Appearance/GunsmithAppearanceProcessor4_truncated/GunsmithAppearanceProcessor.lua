-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>
-- Debug sources: @GunsmithAppearanceProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithAppearanceProcessor4_truncated = {}

-- Original source @GunsmithAppearanceProcessor.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:Reset]
GunsmithAppearanceProcessor4_truncated.Reset = function(self)
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputeApplyAllForBulkEquip]
GunsmithAppearanceProcessor4_truncated.ComputeApplyAllForBulkEquip = function(self)
  return true
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputeSimulateFromContext]
GunsmithAppearanceProcessor4_truncated.ComputeSimulateFromContext = function(self)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  return not bIsRange and GunsmithUIContextLogic.GetIsFromUserPropInfo()
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:IsSkinSingleEquipButtonVisible]
GunsmithAppearanceProcessor4_truncated.IsSkinSingleEquipButtonVisible = function(self, bLocked, bIsSimulate, bIsMissionSkin)
  return not bLocked and not bIsSimulate and (not bIsMissionSkin or not bLocked)
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 61-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetSkinRandomRowEquipAllText]
GunsmithAppearanceProcessor4_truncated.GetSkinRandomRowEquipAllText = function(self, bIsRandomPoolEnabled)
  if bIsRandomPoolEnabled then
    return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenRandomAllEquippedText
  end
  return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenAllEquipText
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 71-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetSkinEquipAllUnlockedText]
GunsmithAppearanceProcessor4_truncated.GetSkinEquipAllUnlockedText = function(self, bEquippedAllDisabled)
  if bEquippedAllDisabled then
    return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenAllEquippedText
  end
  return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenAllEquipText
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 79-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ApplySkinSync]
GunsmithAppearanceProcessor4_truncated.ApplySkinSync = function(self, skinID, skinGUID, bApplyAll, fCancelCallback)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    GunsmithUIContextLogic.RangeSetSkinID(skinID, skinGUID, bApplyAll)
    return
  end
  local commond, dataType = GunsmithSkinLogic.GetPBWeaponApplySkinCmdFromContext(skinID, skinGUID, bApplyAll)
  if commond == nil then
    return
  end
  Server.GunsmithServer:C2SCSWAssemblyApplySkinReq(dataType, commond, fCancelCallback)
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ShouldCancelRandomPoolAfterSkinApply]
GunsmithAppearanceProcessor4_truncated.ShouldCancelRandomPoolAfterSkinApply = function(self, bApplyAll)
  return bApplyAll
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 101-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputeSkinNonRandomPoolPrereq]
GunsmithAppearanceProcessor4_truncated.ComputeSkinNonRandomPoolPrereq = function(self, weaponID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    return true
  end
  local bIsWeaponEnabledRandom = GunsmithSkinLogic.CheckIsRandomPoolEnabled(weaponID)
  return not bIsWeaponEnabledRandom
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 115-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputeSkinEquippedState]
GunsmithAppearanceProcessor4_truncated.ComputeSkinEquippedState = function(self, focusItemUIData, bPrereq)
  local bEquipped = focusItemUIData:GetStateEquipped()
  local bEquippedAllDisabled = bPrereq and focusItemUIData:GetIsSOLGlobalEquipped()
  return bEquipped, bEquippedAllDisabled
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetSkinGamepadEquipAllAction]
GunsmithAppearanceProcessor4_truncated.GetSkinGamepadEquipAllAction = function(self, bShowSingleEquipButton)
  return bShowSingleEquipButton and "Gunsmith_EquipAll_Gamepad" or "Gunsmith_Equip_Gamepad"
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:IsSkinSOLGlobalBadgeOnRandomRowAllowed]
GunsmithAppearanceProcessor4_truncated.IsSkinSOLGlobalBadgeOnRandomRowAllowed = function(self, bIsRandomEnabled)
  return bIsRandomEnabled
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 143-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:FillSkinSearchParamSolGlobals]
GunsmithAppearanceProcessor4_truncated.FillSkinSearchParamSolGlobals = function(self, param, weaponID)
  local solGlobalEquippedID = GunsmithUIContextLogic.GetSOLGlobalSkinEquippedIDByWeaponID(weaponID)
  local solGlobalEquippedGUID = GunsmithUIContextLogic.GetSOLGlobalSkinEquippedGUIDByWeaponID(weaponID)
  param:SetSolGlobalEquippedID(solGlobalEquippedID)
  param:SetSolGlobalEquippedGUID(solGlobalEquippedGUID)
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 151-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ShouldBuildSkinRandomRow]
GunsmithAppearanceProcessor4_truncated.ShouldBuildSkinRandomRow = function(self)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  return not bIsRange
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 158-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ApplyBaseWeaponSkinRandomPoolFlag]
GunsmithAppearanceProcessor4_truncated.ApplyBaseWeaponSkinRandomPoolFlag = function(self, itemUIData, weaponID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    return
  end
  local bIsWeaponEnabledRandom = GunsmithSkinLogic.CheckIsRandomPoolEnabled(weaponID)
  itemUIData:SetIsWeaponEnabledRandom(bIsWeaponEnabledRandom)
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 169-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ApplySkinItemRandomPoolFlags]
GunsmithAppearanceProcessor4_truncated.ApplySkinItemRandomPoolFlags = function(self, itemUIData, weaponID, skinID, skinGUID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    return
  end
  local bRandom = GunsmithSkinLogic.CheckIsSkinInRandomPool(weaponID, skinID, skinGUID)
  itemUIData:SetIsEnabledRandom(bRandom)
  local bIsWeaponEnabledRandom = GunsmithSkinLogic.CheckIsRandomPoolEnabled(weaponID)
  itemUIData:SetIsWeaponEnabledRandom(bIsWeaponEnabledRandom)
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:IsPendantSingleEquipButtonVisible]
GunsmithAppearanceProcessor4_truncated.IsPendantSingleEquipButtonVisible = function(self, bLocked, bIsSimulate)
  return not bLocked and not bIsSimulate
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 194-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetPendantBulkEquipUnlockedTexts]
GunsmithAppearanceProcessor4_truncated.GetPendantBulkEquipUnlockedTexts = function(self)
  return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenAllEquipText, Module.Gunsmith.Config.Loc.GunsmithSkinGlobalUnEquippedButtonText
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 200-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ApplyPendantSync]
GunsmithAppearanceProcessor4_truncated.ApplyPendantSync = function(self, pendantID, pendantGUID, bApplyAll)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    GunsmithUIContextLogic.RangeSetPendantID(pendantID, pendantGUID, bApplyAll)
    return
  end
  local commond, dataType = GunsmithPendantLogic.GetPBWeaponApplyPendantCmdFromContext(pendantID, pendantGUID, bApplyAll)
  if commond == nil then
    logerror("GunsmithAppearanceProcessor:ApplyPendantSync -- commond == nil --- bApplyAll: ", bApplyAll, ", pendantID: ", pendantID, ", pendantGUID: ", pendantGUID)
    return
  end
  Server.GunsmithServer:C2SCSWAssemblyApplySkinReq(dataType, commond)
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 217-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:IsPendantAllEquipped]
GunsmithAppearanceProcessor4_truncated.IsPendantAllEquipped = function(self, focusItemUIData)
  return focusItemUIData:GetIsSOLGlobalEquipped()
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 226-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputePendantEquippedState]
GunsmithAppearanceProcessor4_truncated.ComputePendantEquippedState = function(self, focusItemUIData)
  local bEquipped = focusItemUIData:GetStateEquipped()
  local bEquippedAllDisabled = focusItemUIData:GetIsSOLGlobalEquipped()
  return bEquipped, bEquippedAllDisabled
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetPendantGamepadSingleEquipAction]
GunsmithAppearanceProcessor4_truncated.GetPendantGamepadSingleEquipAction = function(self)
  return "Common_ButtonLeft_Gamepad"
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 240-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:FillPendantSearchParamSolGlobals]
GunsmithAppearanceProcessor4_truncated.FillPendantSearchParamSolGlobals = function(self, param, weaponID)
  local solGlobalEquippedID = GunsmithUIContextLogic.GetSOLGlobalPendantEquippedIDByWeaponID(weaponID)
  local solGlobalEquippedGUID = GunsmithUIContextLogic.GetSOLGlobalPendantEquippedGUIDByWeaponID(weaponID)
  param:SetSolGlobalEquippedID(solGlobalEquippedID)
  param:SetSolGlobalEquippedGUID(solGlobalEquippedGUID)
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 256-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputeSkinAppearance]
GunsmithAppearanceProcessor4_truncated.ComputeSkinAppearance = function(self, focusItemUIData, missionSkinID, bCanRetrieve, weaponID, groupID)
  if focusItemUIData == nil then
    return
  end
  local skinID = focusItemUIData:GetID()
  local bIsRandomItem = focusItemUIData:IsRandomItem() or false
  if bIsRandomItem then
    local bAnySkinsInRandomPool = Module.Collection:CheckAreAnySkinsInRandomPool(weaponID) or false
    local bIsRandomPoolEnabled = Module.Collection:CheckIsRandomPoolEnabled(weaponID) or false
    focusItemUIData:SetAppearanceButtonsCache(false, false, "", "Gunsmith_Equip_Gamepad", true, bAnySkinsInRandomPool and not bIsRandomPoolEnabled, self:GetSkinRandomRowEquipAllText(bIsRandomPoolEnabled), self:GetSkinGamepadEquipAllAction(false))
    focusItemUIData:SetAppearanceObtainCache(false, "", false)
    focusItemUIData:ClearAppearanceCacheDirty()
    return
  end
  local bLocked = focusItemUIData:GetStateLocked()
  local bIsSimulate = self:ComputeSimulateFromContext()
  local bIsMissionSkin = missionSkinID ~= nil and missionSkinID == skinID
  local bShowMission = bIsMissionSkin and not bCanRetrieve
  local bIsValidNormalJumpID = focusItemUIData:GetIsValidNormalJumpID()
  local bIsValidNormalObtainDesc = focusItemUIData:GetIsValidNormalObtainDesc()
  local bIsValidNormalLockDesc = focusItemUIData:GetIsValidNormalLockDesc()
  local bIsValidNormalBuyPriceRichText = focusItemUIData:GetIsValidNormalBuyPriceRichText()
  local bPrereq = self:ComputeSkinNonRandomPoolPrereq(weaponID)
  local bEquipped, bEquippedAllDisabled = false, false
  if not bLocked then
    bEquipped, bEquippedAllDisabled = self:ComputeSkinEquippedState(focusItemUIData, bPrereq)
  end
  local bShowEquip = self:IsSkinSingleEquipButtonVisible(bLocked, bIsSimulate, bIsMissionSkin)
  local equipText = bEquipped and Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenOnlyEquippedText or Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenOnlyEquipText
  local bMysticalSkin = ItemHelperTool.IsMysticalSkin(skinID)
  local bShowEquipAll = (not bIsMissionSkin or not bLocked) and (not bMysticalSkin or not bLocked)
  local bIsEnabledEquipAll, equipAllText = false, ""
  if bShowEquipAll then
    bIsEnabledEquipAll = bLocked and (bIsValidNormalJumpID or bIsValidNormalBuyPriceRichText) or not bLocked and not bEquippedAllDisabled
    if bLocked then
      if bIsValidNormalJumpID then
        equipAllText = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenNormalObtain
      elseif bIsValidNormalBuyPriceRichText then
        equipAllText = focusItemUIData:GetNormalBuyPriceRichText() or ""
      else
        equipAllText = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultLockTitleText
      end
    else
      equipAllText = self:GetSkinEquipAllUnlockedText(bEquippedAllDisabled) or ""
    end
  end
  local bShowObtainHint = bLocked and (bIsValidNormalJumpID and bIsValidNormalObtainDesc or not bIsValidNormalJumpID and bIsValidNormalLockDesc) or bShowMission
  local obtainHintText = ""
  if bShowObtainHint then
    if bShowMission then
      obtainHintText = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMissionObtainText or ""
    elseif bIsValidNormalJumpID then
      obtainHintText = focusItemUIData:GetNormalObtainDesc() or ""
    else
      obtainHintText = focusItemUIData:GetNormalLockDesc() or ""
    end
    
    local function fIsValidString(inStr)
      local str = inStr and tostring(inStr)
      return str and str ~= "" and string.len(str) > 0
    end
    
    local bIsValid = fIsValidString(obtainHintText)
    if not bIsValid then
      bShowObtainHint = false
    end
  end
  local bShowMystical = bMysticalSkin and bLocked
  focusItemUIData:SetAppearanceButtonsCache(bShowEquip, not bEquipped, equipText, "Gunsmith_Equip_Gamepad", bShowEquipAll, bIsEnabledEquipAll, equipAllText, self:GetSkinGamepadEquipAllAction(bShowEquip))
  focusItemUIData:SetAppearanceObtainCache(bShowObtainHint, obtainHintText, bShowMystical)
  focusItemUIData:ClearAppearanceCacheDirty()
end

-- Original source @GunsmithAppearanceProcessor.lua, lines 359-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputePendantAppearance]
GunsmithAppearanceProcessor4_truncated.ComputePendantAppearance = function(self, focusItemUIData, groupID)
  if focusItemUIData == nil then
    return
  end
  local pendantID = focusItemUIData:GetID()
  local bLocked = focusItemUIData:GetStateLocked()
  local bIsSimulate = self:ComputeSimulateFromContext()
  local bIsValidNormalJumpID = focusItemUIData:GetIsValidNormalJumpID()
  local bIsValidNormalObtainDesc = focusItemUIData:GetIsValidNormalObtainDesc()
  local bIsValidNormalLockDesc = focusItemUIData:GetIsValidNormalLockDesc()
  local bIsValidNormalBuyPriceRichText = focusItemUIData:GetIsValidNormalBuyPriceRichText()
  local bEquipped, bEquippedAllDisabled = false, false
  if not bLocked then
    bEquipped, bEquippedAllDisabled = self:ComputePendantEquippedState(focusItemUIData)
  end
  local bShowEquip = self:IsPendantSingleEquipButtonVisible(bLocked, bIsSimulate)
  local equipText = bEquipped and Module.Gunsmith.Config.Loc.GunsmithSkinUnEquippedButtonText or Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenOnlyEquipText
  local bMysticalPendant = ItemHelperTool.IsMysticalPendant(pendantID)
  local bAnyBulkVisible = not bMysticalPendant or not bLocked
  local bShowEquipAll, bShowUnequipAll = false, false
  local bIsEnabledEquipAll, equipAllText, unequipAllText = false, "", ""
  if bAnyBulkVisible then
    bShowEquipAll = bLocked or not bEquippedAllDisabled
    bShowUnequipAll = bEquippedAllDisabled
    bIsEnabledEquipAll = bLocked and (bIsValidNormalJumpID or bIsValidNormalBuyPriceRichText) or not bLocked and not bEquippedAllDisabled
    local equip, unequip = self:GetPendantBulkEquipUnlockedTexts()
    equipAllText, unequipAllText = equip or "", unequip or ""
    if bLocked then
      if bIsValidNormalJumpID then
        equipAllText = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenNormalObtain
      elseif bIsValidNormalBuyPriceRichText then
        equipAllText = focusItemUIData:GetNormalBuyPriceRichText() or ""
      else
        equipAllText = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultLockTitleText
      end
    end
  end
  local bShowObtainHint = bLocked and (bIsValidNormalJumpID and bIsValidNormalObtainDesc or not bIsValidNormalJumpID and bIsValidNormalLockDesc)
  local obtainHintText = ""
  if bShowObtainHint then
    if bIsValidNormalJumpID then
      obtainHintText = focusItemUIData:GetNormalObtainDesc() or ""
    else
      obtainHintText = focusItemUIData:GetNormalLockDesc() or ""
    end
    
    local function fIsValidString(inStr)
      local str = inStr and tostring(inStr)
      return str and str ~= "" and string.len(str) > 0
    end
    
    local bIsValid = fIsValidString(obtainHintText)
    if not bIsValid then
      bShowObtainHint = false
    end
  end
  local bShowMystical = bMysticalPendant and bLocked
  focusItemUIData:SetAppearanceButtonsCache(bShowEquip, not bEquipped, equipText, self:GetPendantGamepadSingleEquipAction(), bShowEquipAll, bIsEnabledEquipAll, equipAllText, "Common_ButtonBottom_Gamepad", bShowUnequipAll, unequipAllText)
  focusItemUIData:SetAppearanceObtainCache(bShowObtainHint, obtainHintText, bShowMystical)
  focusItemUIData:ClearAppearanceCacheDirty()
end

return GunsmithAppearanceProcessor4_truncated
