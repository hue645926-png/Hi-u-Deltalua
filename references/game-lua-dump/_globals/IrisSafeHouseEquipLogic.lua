-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @IrisSafeHouseEquipLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseEquipLogic = {}

-- Original source @IrisSafeHouseEquipLogic.lua, lines 36-62.
-- First live path: PRIMARY.debug.registry[number:20423]
IrisSafeHouseEquipLogic.IrisSafeHouseEquipLogic = function(bForceRefreshAllEquip)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(localCtrl) then
    return false
  end
  local dfmCharacter = localCtrl:GetPawn()
  if not isvalid(dfmCharacter) then
    return false
  end
  if not dfmCharacter:HasAuthority() then
    return true
  end
  IrisSafeHouseEquipLogic._OnSOLUsedHeroIdChanged()
  if IrisSafeHouseEquipLogic.bShouldRefreshAllEquip or bForceRefreshAllEquip then
    if Server.IrisSafeHouseServer and (Server.IrisSafeHouseServer.bIsInRange or Server.IrisSafeHouseServer.bIsInPreviewRoom) then
      IrisSafeHouseEquipLogic.bShouldRefreshAllEquip = true
    else
      IrisSafeHouseEquipLogic.bShouldRefreshAllEquip = false
      IrisSafeHouseEquipLogic.RefreshAllEquip()
    end
  end
  return true
end

return IrisSafeHouseEquipLogic
