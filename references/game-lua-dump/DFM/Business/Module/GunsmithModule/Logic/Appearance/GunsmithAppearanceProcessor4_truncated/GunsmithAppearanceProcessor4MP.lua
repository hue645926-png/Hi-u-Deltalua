-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>
-- Debug sources: @GunsmithAppearanceProcessor4MP.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithAppearanceProcessor4_truncated = {}

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:Ctor]
GunsmithAppearanceProcessor4_truncated.Ctor = function(self)
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputeApplyAllForBulkEquip]
GunsmithAppearanceProcessor4_truncated.ComputeApplyAllForBulkEquip = function(self)
  return false
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:IsSkinSingleEquipButtonVisible]
GunsmithAppearanceProcessor4_truncated.IsSkinSingleEquipButtonVisible = function(self, bLocked, bIsSimulate, bIsMissionSkin)
  return false
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetSkinRandomRowEquipAllText]
GunsmithAppearanceProcessor4_truncated.GetSkinRandomRowEquipAllText = function(self, bIsRandomPoolEnabled)
  if bIsRandomPoolEnabled then
    return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenRandomEquippedText
  end
  return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenOnlyEquipText
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetSkinEquipAllUnlockedText]
GunsmithAppearanceProcessor4_truncated.GetSkinEquipAllUnlockedText = function(self, bEquippedAllDisabled)
  if bEquippedAllDisabled then
    return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenOnlyEquippedText
  end
  return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenOnlyEquipText
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ShouldCancelRandomPoolAfterSkinApply]
GunsmithAppearanceProcessor4_truncated.ShouldCancelRandomPoolAfterSkinApply = function(self, bApplyAll)
  return true
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 55-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputeSkinEquippedState]
GunsmithAppearanceProcessor4_truncated.ComputeSkinEquippedState = function(self, focusItemUIData, bPrereq)
  local bEquipped = bPrereq and focusItemUIData:GetStateEquipped()
  return bEquipped, bEquipped
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetSkinGamepadEquipAllAction]
GunsmithAppearanceProcessor4_truncated.GetSkinGamepadEquipAllAction = function(self, bShowSingleEquipButton)
  return "Gunsmith_EquipAll_Gamepad"
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:IsSkinSOLGlobalBadgeOnRandomRowAllowed]
GunsmithAppearanceProcessor4_truncated.IsSkinSOLGlobalBadgeOnRandomRowAllowed = function(self, bIsRandomEnabled)
  return false
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:IsPendantSingleEquipButtonVisible]
GunsmithAppearanceProcessor4_truncated.IsPendantSingleEquipButtonVisible = function(self, bLocked, bIsSimulate)
  return false
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetPendantBulkEquipUnlockedTexts]
GunsmithAppearanceProcessor4_truncated.GetPendantBulkEquipUnlockedTexts = function(self)
  return Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIButtenOnlyEquipText, Module.Gunsmith.Config.Loc.GunsmithSkinUnEquippedButtonText
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:IsPendantAllEquipped]
GunsmithAppearanceProcessor4_truncated.IsPendantAllEquipped = function(self, focusItemUIData)
  return true
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:ComputePendantEquippedState]
GunsmithAppearanceProcessor4_truncated.ComputePendantEquippedState = function(self, focusItemUIData)
  local bEquipped = focusItemUIData:GetStateEquipped()
  return bEquipped, bEquipped
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:GetPendantGamepadSingleEquipAction]
GunsmithAppearanceProcessor4_truncated.GetPendantGamepadSingleEquipAction = function(self)
  return "Common_ButtonBottom_Gamepad"
end

-- Original source @GunsmithAppearanceProcessor4MP.lua, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Appearance.GunsmithAppearanceProcessor4<truncated>][string:FillPendantSearchParamSolGlobals]
GunsmithAppearanceProcessor4_truncated.FillPendantSearchParamSolGlobals = function(self, param, weaponID)
  param:SetSolGlobalEquippedID(-1)
  param:SetSolGlobalEquippedGUID(-1)
end

return GunsmithAppearanceProcessor4_truncated
