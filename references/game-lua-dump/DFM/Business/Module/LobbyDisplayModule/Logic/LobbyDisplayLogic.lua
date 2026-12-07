-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic
-- Debug sources: =?, @LobbyDisplayLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyDisplayLogic = {}

-- Original source @LobbyDisplayLogic.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetSpecialCameraType].<upvalue:log>
LobbyDisplayLogic.SetSpecialCameraType = function(...)
  loginfo("[LobbyDisplayLogic]:", ...)
end

-- Original source @LobbyDisplayLogic.lua, lines 33-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshTeammateEquipment]
LobbyDisplayLogic.RefreshTeammateEquipment = function(memberInfo)
  local equips = memberInfo.Equips
  for slotType, equipType in pairs(ESlotTypeToEEquipmentType) do
    local equipItem = equips[slotType]
    if equipType ~= EEquipmentType.SafeBox then
      if equipItem then
        Facade.HallSceneManager:CallCharacterAvatarFunctionUseSlotBySubstage(ESubStage.HallMain, memberInfo.Slot, "Equip", tostring(equipItem.id))
        log("RefreshTeammateEquipment", tostring(equipItem.id))
      else
        Facade.HallSceneManager:CallCharacterAvatarFunctionUseSlotBySubstage(ESubStage.HallMain, memberInfo.Slot, "UnequipByEquipmentType", equipType)
      end
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 48-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshTeammateWeapon]
LobbyDisplayLogic.RefreshTeammateWeapon = function(memberInfo)
  local equips = memberInfo.Equips
  local weaponStart, weaponEnd = Server.ArmedForceServer:GetCurModeMainWeaponSlotType()
  for slotType = weaponStart, weaponEnd do
    local equipItem = equips[slotType]
    if equipItem then
      local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(equipItem.rawPropInfo)
      Facade.HallSceneManager:CallCharacterAvatarFunctionUseSlotBySubstage(ESubStage.HallMain, memberInfo.Slot, "EquipWeapon", weaponDesc)
      return
    end
  end
  Facade.HallSceneManager:CallCharacterAvatarFunctionUseSlotBySubstage(ESubStage.HallMain, memberInfo.Slot, "UnequipWeapon")
end

-- Original source @LobbyDisplayLogic.lua, lines 63-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:_PlayerCharacterEquipWeapon]
LobbyDisplayLogic.PlayerCharacterEquipWeapon = function(weaponDesc)
  local ViewSwitchLogic = require("DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic")
  if not ViewSwitchLogic.IsIngoreEquipRefresh() then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "EquipWeapon", weaponDesc)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 72-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshCurGroupAllWeapons]
LobbyDisplayLogic.RefreshCurGroupAllWeapons = function()
  local firstMainWeapon = Server.ArmedForceServer:GetCurModeFirstMainWeaponItem()
  if not firstMainWeapon then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "UnequipWeapon")
    return
  end
  local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(firstMainWeapon.rawPropInfo)
  LobbyDisplayLogic._PlayerCharacterEquipWeapon(weaponDesc)
end

-- Original source @LobbyDisplayLogic.lua, lines 82-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshCurGroupAllEquipments]
LobbyDisplayLogic.RefreshCurGroupAllEquipments = function(bFreshHero)
  local curSlotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  for slotType = ESlotType.EquipmentStart + 1, ESlotType.EquipmentEnd - 1 do
    local slot
    if bFreshHero and slotType == ESlotType.Hero then
      LobbyDisplayLogic.ResetToCurGroupHero()
    else
      slot = Server.InventoryServer:GetSlot(slotType, curSlotGroupId)
      local item = slot:GetEquipItem()
      if item then
        LobbyDisplayLogic.RefreshEquipmentByItemMoveInfo({item = item})
      else
        local equipType = ESlotTypeToEEquipmentType[slotType]
        if equipType then
          Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "UnequipByEquipmentType", equipType)
        end
      end
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ResetToCurGroupHero]
LobbyDisplayLogic.ResetToCurGroupHero = function()
  Module.Hero:ResetShowHeroId()
end

-- Original source @LobbyDisplayLogic.lua, lines 111-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshSOLAllEquipments]
LobbyDisplayLogic.RefreshSOLAllEquipments = function(bFreshHero)
  if bFreshHero then
    local heroFashionSuitId = Module.Hero:GetCurShowHeroFashionSuitId()
    LobbyDisplayLogic.SetCharacterAvatar(heroFashionSuitId)
  end
  for slotType = ESlotType.EquipmentStart + 1, ESlotType.EquipmentEnd - 1 do
    if bFreshHero and slotType == ESlotType.Hero then
    else
      local item = LobbyDisplayLogic.GetEquipedItemBySlot(slotType)
      if item then
        LobbyDisplayLogic.RefreshEquipmentByItemMoveInfo({item = item})
      else
        local equipType = ESlotTypeToEEquipmentType[slotType]
        if equipType then
          Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "UnequipByEquipmentType", equipType)
        end
      end
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 140-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshSOLAllWeapons]
LobbyDisplayLogic.RefreshSOLAllWeapons = function()
  local firstMainWeapon = LobbyDisplayLogic.GetMainWeaponItemForShow()
  if not firstMainWeapon then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "UnequipWeapon")
    return
  end
  local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(firstMainWeapon.rawPropInfo)
  LobbyDisplayLogic._PlayerCharacterEquipWeapon(weaponDesc)
end

-- Original source @LobbyDisplayLogic.lua, lines 153-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshHeroDisplay]
LobbyDisplayLogic.RefreshHeroDisplay = function()
  local bHasDefaultDisplayCharacter = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "HasDefaultDisplayCharacter")
  local curViewId = Facade.UIManager:GetCurrentStackUI()
  curViewId = curViewId and getfromweak(curViewId)
  local ViewID = curViewId.UINavID
  local CharacterFashionViewList = {}
  local bDisplayEquipment = Module.LobbyDisplay:GetCharacterDisplayEquipment()
  if not bHasDefaultDisplayCharacter then
    local heroIdStr = Module.Hero:GetCurShowHeroId()
    local heroFashionSuitIdStr = tostring(Server.HeroServer:GetFashionSuitIdByHeroId(heroIdStr))
    local bEnable = table.contains(CharacterFashionViewList, ViewID)
    local bShowFashion = false
    if not bDisplayEquipment and bEnable then
      local avatarIdStr = heroFashionSuitIdStr
      bShowFashion = true
      LobbyDisplayLogic.SetCharacterAvatar(avatarIdStr)
      LobbyDisplayLogic.ClearPlayerAllEquipments()
    else
      local avatarIdStr = heroIdStr
      if Module.LobbyDisplay:IsEnableChatarcterSuitAvatarView() then
        avatarIdStr = heroFashionSuitIdStr
        bShowFashion = true
      end
      LobbyDisplayLogic.SetCharacterAvatar(avatarIdStr)
    end
    local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "GetHallCharacter")
    if character then
      Module.LobbyDisplay:CreateHallMainCharacterSetupDelegate(character)
      Module.LobbyDisplay:CreateHallCharacterDestroyDelegate(character)
      if bShowFashion then
        character:ResetBodyShapeShiftType()
      else
        character:SetBodyShapeShiftTypeByFashionId(heroFashionSuitIdStr)
      end
    end
    loginfo("LobbyDisplayLogic.PlayerCharacterAvatarCall SetAvatar", heroIdStr)
  else
    local displayStage = Module.LobbyDisplay.Field:GetCharacterDisplayStage()
    local resetCharacterID = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "GetPresetCharacterID", displayStage)
    LobbyDisplayLogic.SetCharacterAvatar(resetCharacterID)
    loginfo("LobbyDisplayLogic.PlayerCharacterAvatarCall SetAvatar", tostring(resetCharacterID))
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:OnHallMainCharacterSetup]
LobbyDisplayLogic.OnHallMainCharacterSetup = function()
  Module.LobbyDisplay:RefreshWeaponOfMainHall()
end

-- Original source @LobbyDisplayLogic.lua, lines 210-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshEquipmentByItemMoveInfo]
LobbyDisplayLogic.RefreshEquipmentByItemMoveInfo = function(moveItemInfo)
  local bInternalMove = moveItemInfo.bInternalMove
  local item = moveItemInfo.item
  local oldLoc = moveItemInfo.OldLoc
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if not (not bInternalMove and equipmentFeature) or not equipmentFeature:IsPlayerEquipment() then
    return
  end
  local groupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if item.InSlot and item.InSlot:GetSlotGroup() ~= groupId then
    return
  end
  local oldSlot = oldLoc and oldLoc.ItemSlot
  local newSlot = item.InSlot
  local TargetSlot = newSlot and newSlot:IsEquipableSlot() and newSlot or oldSlot
  if not TargetSlot then
    return
  end
  local equipType = ESlotTypeToEEquipmentType[TargetSlot.SlotType]
  if not equipType or equipType == EEquipmentType.SafeBox then
    return
  end
  if newSlot == TargetSlot then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "Equip", tostring(item.id))
  elseif not TargetSlot:GetEquipItem() or TargetSlot:GetEquipItem() and TargetSlot:GetEquipItem().gid == item.gid then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "Unequip", tostring(item.id))
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 246-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshWeaponByItemMoveInfo]
LobbyDisplayLogic.RefreshWeaponByItemMoveInfo = function(moveItemInfo)
  local bInternalMove = moveItemInfo.bInternalMove
  local weaponItem = moveItemInfo.item
  local weaponFeature = weaponItem:GetFeature(EFeatureType.Weapon)
  if not (not bInternalMove and weaponFeature) or not weaponFeature:IsWeapon() then
    return
  end
  local groupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if not weaponItem.InSlot or weaponItem.InSlot:GetSlotGroup() ~= groupId then
    return
  end
  local firstMainWeapon = LobbyDisplayLogic.GetMainWeaponItemForShow()
  if not firstMainWeapon then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "UnequipWeapon")
    return
  end
  if not Module.LobbyDisplay.Field:IsEmptyBody() then
    local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(firstMainWeapon.rawPropInfo)
    LobbyDisplayLogic._PlayerCharacterEquipWeapon(weaponDesc)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshHeroByItemMoveInfo]
LobbyDisplayLogic.RefreshHeroByItemMoveInfo = function(moveItemInfo)
end

-- Original source =?, lines 273-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetLightGroup]
LobbyDisplayLogic.SetLightGroup = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_
  L2_1()
  return L1_1
end

-- Original source @LobbyDisplayLogic.lua, lines 279-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ClearWearingEquipmentsAndWeapons]
LobbyDisplayLogic.ClearWearingEquipmentsAndWeapons = function()
  LobbyDisplayLogic.ClearPlayerAllEquipments()
  LobbyDisplayLogic.ClearPlayerAllWeapons()
end

-- Original source @LobbyDisplayLogic.lua, lines 284-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ClearPlayerAllEquipments]
LobbyDisplayLogic.ClearPlayerAllEquipments = function()
  for _, equipType in pairs(ESlotTypeToEEquipmentType) do
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "UnequipByEquipmentType", equipType)
  end
end

-- Original source =?, lines 285-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SwitchMainFlow2]
LobbyDisplayLogic.SwitchMainFlow2 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = A0_1
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE1_
  L3_1()
  return L2_1
end

-- Original source @LobbyDisplayLogic.lua, lines 290-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ClearPlayerAllWeapons]
LobbyDisplayLogic.ClearPlayerAllWeapons = function()
  Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "UnequipWeapon")
end

-- Original source @LobbyDisplayLogic.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ResetCharacterRotation]
LobbyDisplayLogic.ResetCharacterRotation = function()
  Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "ResetRotation")
end

-- Original source @LobbyDisplayLogic.lua, lines 304-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:FreshSOLWearingEquipmentsAndWeapons]
LobbyDisplayLogic.FreshSOLWearingEquipmentsAndWeapons = function(bFreshHero)
  bFreshHero = setdefault(bFreshHero, false)
  LobbyDisplayLogic.RefreshSOLAllEquipments(bFreshHero)
  LobbyDisplayLogic.RefreshSOLAllWeapons()
  loginfo("RefreshWearing Equipments------------------SOL")
end

-- Original source @LobbyDisplayLogic.lua, lines 315-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:FreshMPWearingEquipmentsAndWeapons]
LobbyDisplayLogic.FreshMPWearingEquipmentsAndWeapons = function(bFreshHero)
  bFreshHero = setdefault(bFreshHero, false)
  loginfo("[ ArmedForce MP ]------------------------LobbyDisplayLogic.FreshMPWearingEquipmentsAndWeapons")
  LobbyDisplayLogic.RefreshCurGroupAllEquipments(bFreshHero)
  LobbyDisplayLogic.RefreshCurGroupAllWeapons()
  loginfo("RefreshWearing Equipments------------------MP")
end

-- Original source @LobbyDisplayLogic.lua, lines 331-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:IsInRangeTargetMode]
LobbyDisplayLogic.IsInRangeTargetMode = function()
  return Server.IrisSafeHouseServer and Server.IrisSafeHouseServer.bIsInRange and Module.Range and Module.Range:IsShowRangeTargetAvatar()
end

-- Original source @LobbyDisplayLogic.lua, lines 345-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:FreshRangeWearingEquipmentsAndWeapons]
LobbyDisplayLogic.FreshRangeWearingEquipmentsAndWeapons = function()
  local ViewSwitchLogic = require("DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic")
  ViewSwitchLogic.OnSwitchView_Range()
  loginfo("RefreshWearing Equipments------------------Range")
end

-- Original source @LobbyDisplayLogic.lua, lines 357-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:TryOnEquipment]
LobbyDisplayLogic.TryOnEquipment = function(equipItem)
  print("LobbyDisplayLogic.TryOnEquipment:", equipItem)
  if not equipItem then
    return
  end
  local bPlayerEquipment = false
  local isWeapon = false
  local itemFeature = equipItem:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    bPlayerEquipment = itemFeature:IsPlayerEquipment()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
  end
  if isWeapon then
    local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(equipItem.rawPropInfo)
    LobbyDisplayLogic._PlayerCharacterEquipWeapon(weaponDesc)
  elseif bPlayerEquipment then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "Equip", tostring(equipItem.id))
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayItem", tostring(equipItem.id))
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 382-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:TryOnMPPresetByPageIdx]
LobbyDisplayLogic.TryOnMPPresetByPageIdx = function(curSelectedPageIdx)
  curSelectedPageIdx = setdefault(curSelectedPageIdx, Server.ArmedForceServer:GetMPDefaultPageIdx())
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    local curArmId = Server.ArmedForceServer:GetMPArmedForceId()
    local heroIdStr = Server.HeroServer:GetCurUsedHeroId()
    if curArmId ~= Server.HeroServer:GetCurUseArmedId() then
      heroIdStr = tostring(Server.HeroServer:GetFirstHeroIdByArmedId(curArmId))
    end
    Module.Hero:ShowHeroById(heroIdStr)
    LobbyDisplayLogic.ClearPlayerAllEquipments()
    logwarning("[ ArmedForce MP ]------------------------LobbyDisplayLogic.RefreshTryOnPageMainWeapon", curSelectedPageIdx)
    for slotType = ESlotType.MP_MainWeapon, ESlotType.MP_SecondaryWeapon do
      local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
      local item = Server.ArmedForceServer:GetMPPresetItemByBagIdAndSlotType(expertBagId, slotType)
      if item then
        return LobbyDisplayLogic.TryOnEquipment(item)
      end
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 407-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:TryOnMPPresetByArmId]
LobbyDisplayLogic.TryOnMPPresetByArmId = function(curSelectedArmId)
  curSelectedArmId = setdefault(curSelectedArmId, Server.HeroServer:GetCurUseArmedId())
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    local curShowHeroId = Module.Hero:GetCurShowHeroId()
    local curSelectedHeroId = Module.Hero:GetCurShowHeroId()
    local curArmId = HeroHelperTool.GetHeroCategoryId(tostring(curShowHeroId))
    if curSelectedArmId ~= curArmId then
      curSelectedHeroId = tostring(Server.HeroServer:GetFirstHeroIdByArmedId(curSelectedArmId))
      Module.Hero:ShowHeroById(curSelectedHeroId)
    end
    LobbyDisplayLogic.ClearPlayerAllEquipments()
    local curSelectedPageIdx = 1
    logwarning("[ ArmedForce MP ]------------------------LobbyDisplayLogic.RefreshTryOnPageMainWeapon", curSelectedHeroId, curSelectedPageIdx)
    for slotType = ESlotType.MP_MainWeapon, ESlotType.MP_SecondaryWeapon do
      local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
      local item = Server.ArmedForceServer:GetMPPresetItemByBagIdAndSlotType(expertBagId, slotType)
      if item then
        return LobbyDisplayLogic.TryOnEquipment(item)
      end
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 434-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetEnableChangeAvatar]
LobbyDisplayLogic.SetEnableChangeAvatar = function(bEnableChange)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetEnableChangeAvatar", bEnableChange)
end

-- Original source @LobbyDisplayLogic.lua, lines 438-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:IsEnableChangeAvatar]
LobbyDisplayLogic.IsEnableChangeAvatar = function()
  return Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "IsEnableChangeAvatar")
end

-- Original source @LobbyDisplayLogic.lua, lines 442-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetCharacterAvatar]
LobbyDisplayLogic.SetCharacterAvatar = function(avatarID)
  if LobbyDisplayLogic.IsEnableChangeAvatar() and avatarID then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetCharacterAvatar", avatarID)
    local curUsedWatchItemId = Server.HeroServer:GetUsedWatchAccessory(avatarID)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetCharacterWatch", curUsedWatchItemId)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetHallBackgroundFromImage]
LobbyDisplayLogic.SetHallBackgroundFromImage = function(newHallImage)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetHallBackgroundFromImage", newHallImage)
end

-- Original source @LobbyDisplayLogic.lua, lines 457-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetEquipedItemBySlot]
LobbyDisplayLogic.GetEquipedItemBySlot = function(slotType)
  local curSlotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  local curSlotType = Module.ArmedForce:GetCurSlotType()
  if curSlotType == slotType then
    local posIdx = Module.ArmedForce:GetCurOperaAssemblySelectionDataIdx()
    local mergeDataInfo = Module.ArmedForce:GetAssemblySelectionDataByIdx(posIdx)
    if mergeDataInfo then
      if curSlotGroupId == ESlotGroup.OutFit then
        local slot = Server.InventoryServer:GetSlot(slotType, curSlotGroupId)
        if slot then
          return slot:GetEquipItem()
        end
      else
        return mergeDataInfo:GetRepresentativeItem()
      end
    end
  else
    local slot = Server.InventoryServer:GetSlot(slotType, curSlotGroupId)
    if slot then
      return slot:GetEquipItem()
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 481-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetMainWeaponItemForShow]
LobbyDisplayLogic.GetMainWeaponItemForShow = function()
  local curSlotType = Module.ArmedForce:GetCurSlotType()
  local weaponStart, weaponEnd = Server.ArmedForceServer:GetCurModeMainWeaponSlotType()
  if curSlotType == weaponStart or curSlotType == weaponEnd or curSlotType == ESlotType.Pistrol then
    return LobbyDisplayLogic.GetEquipedItemBySlot(curSlotType)
  end
  local weaponShowTypeList = {
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.Pistrol
  }
  for _, slotType in ipairs(weaponShowTypeList) do
    local weaponItem = LobbyDisplayLogic.GetEquipedItemBySlot(slotType)
    if weaponItem then
      return weaponItem
    end
  end
  return nil
end

-- Original source @LobbyDisplayLogic.lua, lines 504-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetCharacterLocationInUILocalSpace]
LobbyDisplayLogic.GetCharacterLocationInUILocalSpace = function(slot, parentWidget)
  slot = setdefault(slot, 0)
  return Facade.HallSceneManager:CallSceneCharacterCtrlFunctionBySubstage(ESubStage.HallMain, "GetCharacterLocationInUILocalSpace", slot, parentWidget)
end

-- Original source @LobbyDisplayLogic.lua, lines 511-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetCharacterLocation]
LobbyDisplayLogic.GetCharacterLocation = function(slot)
  slot = setdefault(slot, 0)
  return Facade.HallSceneManager:CallSceneCharacterCtrlFunctionBySubstage(ESubStage.HallMain, "GetSlotCharacterLocation", slot)
end

-- Original source @LobbyDisplayLogic.lua, lines 518-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ProjectWorldToScreen]
LobbyDisplayLogic.ProjectWorldToScreen = function(playerCtrl, worldPos, bViewportRelative)
  local func = HallMainCharacterCtrlComponent.ProjectWorldToScreen
  if func then
    return func(playerCtrl, worldPos, bViewportRelative)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 565-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:HallCharacterCall]
LobbyDisplayLogic.HallCharacterCall = function(Character, FuncName, ...)
  if Character then
    if not ULuautils.IsObjValid(Character) then
      return
    end
    loginfo("LobbyDisplayLogic.HallCharacterCall, FuncName:" .. FuncName, ...)
    local func = Character[FuncName]
    if func then
      return func(Character, ...)
    else
      loginfo("LobbyDisplayLogic HallCharacterCall, FuncName is nil")
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 581-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:OnDisplayCtrlInitWithSubStage]
LobbyDisplayLogic.OnDisplayCtrlInitWithSubStage = function(SubStageType)
  local HallDisplayCtrl
  if SubStageType ~= ESubStage.MainFlowLobby then
    HallDisplayCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(SubStageType)
    LobbyDisplayLogic.CloseHallVedio(true)
  else
    HallDisplayCtrl = HallLobbyHelperTool.GetLobbyCtrl()
  end
  if not HallDisplayCtrl then
    log("LobbyDisplayLogic.OnDisplayCtrlInitWithSubStage HallDisplayCtrl is nil")
    return
  end
  Module.LobbyDisplay.Field:SetHallDisplayCtrl(HallDisplayCtrl)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(SubStageType, "OnDisplayCtrlInit")
  local cameraMovedDoneDelegate = Facade.HallSceneManager:TryGetSceneCameraMovedDone(SubStageType)
  if cameraMovedDoneDelegate ~= nil then
    cameraMovedDoneDelegate:Add(LobbyDisplayLogic.OnCameraMoveDone)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 603-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:OnDisplayCtrlUnInitWithSubStage]
LobbyDisplayLogic.OnDisplayCtrlUnInitWithSubStage = function(SubStageType)
  local cameraMovedDoneDelegate = Facade.HallSceneManager:TryGetSceneCameraMovedDone(SubStageType)
  if cameraMovedDoneDelegate ~= nil then
    cameraMovedDoneDelegate:Remove(LobbyDisplayLogic.OnCameraMoveDone)
  end
  if not LobbyDisplayLogic.UseCharacterCache and SubStageType == ESubStage.MainFlowLobby then
    Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "DestoryCharcter")
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(SubStageType, "OnDisplayCtrlUnInit")
  Module.LobbyDisplay.Field:SetHallDisplayCtrl(nil)
end

-- Original source @LobbyDisplayLogic.lua, lines 619-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:OnCameraMoveDone]
LobbyDisplayLogic.OnCameraMoveDone = function()
end

-- Original source @LobbyDisplayLogic.lua, lines 623-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:CloseHallVedio]
LobbyDisplayLogic.CloseHallVedio = function(allClear)
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "StopSceneVideo")
end

-- Original source @LobbyDisplayLogic.lua, lines 627-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:PlayHallVedio]
LobbyDisplayLogic.PlayHallVedio = function()
  local sceneKey = HallLobbyHelperTool.GetLobbySceneKey()
  local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
  if HallDisplayCtrlManager then
    local videoName = HallDisplayCtrlManager:GetLobbyScreenVedio(sceneKey)
    Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "PlaySceneVideo", videoName)
  end
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetSceneTexture", "BackgroundA")
end

-- Original source @LobbyDisplayLogic.lua, lines 637-644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:IsAutoDownloadRes]
LobbyDisplayLogic.IsAutoDownloadRes = function()
  if REGION_CN and IsMobile() then
    local netState = LiteDownloadManager:GetNetworkState()
    local space = LiteDownloadManager:GetDeviceFreeSpace()
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 711-713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetMainFlowSetting]
LobbyDisplayLogic.GetMainFlowSetting = function(InMainFlowCtrl)
  return LobbyDisplayLogic.MainFlowSetting[InMainFlowCtrl]
end

-- Original source @LobbyDisplayLogic.lua, lines 715-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SwitchMainFlow]
LobbyDisplayLogic.SwitchMainFlow = function(InMainFlowCtrl)
  log("LobbyDisplayLogic.SwitchMainFlow 1" .. tostring(InMainFlowCtrl))
  HallLobbyHelperTool.LoadLobbyScene(LobbyDisplayLogic.SwitchMainFlow2)
end

-- Original source @LobbyDisplayLogic.lua, lines 722-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:_osV2EntryDeferSwitchMainFlow2Orig]
LobbyDisplayLogic.osV2EntryDeferSwitchMainFlow2Orig = function(allOpeateLevelInfoList, allOperateLevelReason)
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubStage ~= ESubStage.MainFlowLobby then
    return
  end
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "OnDisplayCtrlUnInit")
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "OnDisplayCtrlInit")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "ResetSceneTexture")
  if allOperateLevelReason == EOperateStreamLevelReason.Success or allOperateLevelReason == nil then
    HallLobbyHelperTool.UnloadLobbyScene()
    log("LobbyDisplayLogic. 大厅关卡加载完成")
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.SOL then
    InMainFlowCtrl = EMainFlowCtrlType.MainFlowCtrl_SOL
  end
  if armedForceMode == EArmedForceMode.MP then
    InMainFlowCtrl = EMainFlowCtrlType.MainFlowCtrl_MP
  end
  local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
  log("LobbyDisplayLogic.SwitchMainFlow   " .. tostring(InMainFlowCtrl))
  if InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL then
    if Server.ArmedForceServer:CheckIsRentalStatus() then
      Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
    elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
    else
      Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
    end
  else
    Server.ArmedForceServer:SetCurSlotGroupId(setting.CurSlotGroupId)
  end
  if LobbyDisplayLogic.UseCharacterCache then
    if InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL then
      Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "DestoryCharcter")
    end
    if InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_MP then
      Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "DestoryCharcter")
    end
  else
    Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "DestoryCharcter")
  end
  LobbyDisplayLogic.CloseHallVedio(true)
  if InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_MP then
    LobbyDisplayLogic.SetMpSceenMaterial()
  end
  LobbyDisplayLogic.PlayHallVedio()
  LobbyDisplayLogic.SetCameraType(InMainFlowCtrl)
  LobbyDisplayLogic.SetLightGroup(InMainFlowCtrl)
  LobbyDisplayLogic.SetMainFlowSetCharacterInfo(InMainFlowCtrl, false)
  LobbyDisplayLogic.ProcessDifferentModeThings()
end

-- Original source @LobbyDisplayLogic.lua, lines 777-780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetMpSceenMaterial]
LobbyDisplayLogic.SetMpSceenMaterial = function()
  Module.LobbyDisplay:SetMpScreenMaterial(ESubStage.MainFlowLobby, "Mp")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "ResetSceneTexture")
end

-- Original source @LobbyDisplayLogic.lua, lines 781-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ProcessDifferentModeThings]
LobbyDisplayLogic.ProcessDifferentModeThings = function()
  local sceneKey = HallLobbyHelperTool.GetLobbySceneKey()
  local func = LobbyDisplayLogic.ModeThings[sceneKey]
  if func then
    func()
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 790-795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ModeThings][string:arena]
LobbyDisplayLogic.ModeThings_arena = function()
  local num = Server.LobbySOLChallengeServer:GetCurMandelNum()
  local units, tens = LobbyDisplayLogic.get_last_two_digits(num)
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetScoreNum1", tens)
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetScoreNum2", units)
end

-- Original source @LobbyDisplayLogic.lua, lines 797-802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:get_last_two_digits]
LobbyDisplayLogic.get_last_two_digits = function(num)
  num = math.floor(math.abs(num))
  local units = num % 10
  local tens = math.floor(num / 10) % 10
  return units, tens
end

-- Original source @LobbyDisplayLogic.lua, lines 804-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:PlayMainFlowSeq]
LobbyDisplayLogic.PlayMainFlowSeq = function(InMainFlowCtrl)
  local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
  local isSwitchMainFlowEnd = IsHD() or Module.LobbyDisplay:GetSwitchMainFlowEnd()
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "PlayMainFlowSeq", setting.SeqName, isSwitchMainFlowEnd, setting.IsReverse)
end

-- Original source @LobbyDisplayLogic.lua, lines 810-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:PlayMainFlowSeqByName]
LobbyDisplayLogic.PlayMainFlowSeqByName = function(InMainFlowCtrl, SeqName)
  local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
  if setting.SeqName == SeqName then
    local isSwitchMainFlowEnd = IsHD() or Module.LobbyDisplay:GetSwitchMainFlowEnd()
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "PlayMainFlowSeq", setting.SeqName, isSwitchMainFlowEnd, setting.IsReverse)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 818-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:_osV2EntryDeferSetLightGroupOrig]
LobbyDisplayLogic.osV2EntryDeferSetLightGroupOrig = function(InMainFlowCtrl)
  local display = HallLobbyHelperTool.GetLobbySceneDisplay()
  local name = string.format("%s_Main", display)
  local common_name = string.format("%s_Common", display)
  FogUtil.SetMiniWorldFog(true, name)
  LightUtil.SetSafeHouseHeightFog(false)
  UDFMLightCoordinateSubsystem.Get(GetWorld()):ActivateLightGroupOnly(name)
  if not IsHD() then
    UDFMLightCoordinateSubsystem.Get(GetWorld()):ActivateLightGroup(common_name)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 831-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetCameraType]
LobbyDisplayLogic.SetCameraType = function(InMainFlowCtrl)
  local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
  local displayType = ""
  local cameraDisType
  if not IsHD() then
    displayType, cameraDisType = LobbyDisplayLogic.SetDisplayTypeMobile(setting)
  else
    displayType = setting.DefaultEndDisplayType
    cameraDisType = LobbyDisplayLogic.CameraDisType.Far
  end
  if LobbyDisplayLogic.lastCameraDisType == "Lobby_Match" then
    displayType = "Lobby_Match_Return"
    if not IsHD() then
      if LobbyDisplayLogic.IsPad() then
        if LobbyDisplayLogic.IsInCustomTeam() then
          displayType = displayType .. "_Far_Pad"
        else
          displayType = displayType .. "_Pad"
        end
      else
        if LobbyDisplayLogic.IsInCustomTeam() then
          displayType = displayType .. "_Far"
        else
        end
      end
    end
  end
  LobbyDisplayLogic.lastCameraDisType = displayType
  log("LobbyDisplayLogic.SetCameraType " .. displayType)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetDisplayType", displayType)
end

-- Original source @LobbyDisplayLogic.lua, lines 866-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetSpecialCameraType]
LobbyDisplayLogic.SetSpecialCameraType__L866_886 = function(subStage, displayType)
  LobbyDisplayLogic.lastCameraDisType = displayType
  if not IsHD() then
    if LobbyDisplayLogic.IsPad() then
      if LobbyDisplayLogic.IsInCustomTeam() then
        displayType = displayType .. "_Far_Pad"
      else
        displayType = displayType .. "_Pad"
      end
    else
      if LobbyDisplayLogic.IsInCustomTeam() then
        displayType = displayType .. "_Far"
      else
      end
    end
  end
  log("LobbyDisplayLogic.SetCameraType " .. displayType)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(subStage, "CloseHallLobbySeq")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(subStage, "SetDisplayType", displayType)
end

-- Original source @LobbyDisplayLogic.lua, lines 888-891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetMpScreenMaterial]
LobbyDisplayLogic.SetMpScreenMaterial = function(subStage, Key)
  subStage = subStage or ESubStage.MainFlowLobby
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(subStage, "SetScreenMaterial", Key)
end

-- Original source @LobbyDisplayLogic.lua, lines 893-936.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetDisplayTypeMobile]
LobbyDisplayLogic.SetDisplayTypeMobile = function(setting)
  local displayType = ""
  local cameraDisType
  local isSwitchMainFlowEnd = Module.LobbyDisplay:GetSwitchMainFlowEnd()
  if LobbyDisplayLogic.IsPad() then
    if LobbyDisplayLogic.IsInCustomTeam() then
      displayType = setting.DefaultEndDisplayType_Pad
      cameraDisType = LobbyDisplayLogic.CameraDisType.Far
    else
      displayType = setting.SingleEndDisplayType_Pad
      cameraDisType = LobbyDisplayLogic.CameraDisType.Near
    end
  elseif LobbyDisplayLogic.IsInCustomTeam() then
    displayType = setting.DefaultEndDisplayType
    cameraDisType = LobbyDisplayLogic.CameraDisType.Far
  else
    displayType = setting.SingleEndDisplayType
    cameraDisType = LobbyDisplayLogic.CameraDisType.Near
  end
  return displayType, cameraDisType
end

-- Original source @LobbyDisplayLogic.lua, lines 938-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:IsPad]
LobbyDisplayLogic.IsPad = function()
  local vSize = UWidgetLayoutLibrary.GetViewportSize(GetGameInstance())
  local proportion = vSize.X / vSize.Y
  if 1.3333333333333333 <= proportion and proportion < 1.6 then
    return true
  end
  local DFMGameNotch = UDFMGameNotch.Get(GetGameInstance())
  if DFMGameNotch:IsFoldDevice() and DFMGameNotch:GetFoldStatus() ~= 2 then
    return true
  end
  return false
end

-- Original source @LobbyDisplayLogic.lua, lines 956-964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SwitchCharacterExtraPartMeshOptimization]
LobbyDisplayLogic.SwitchCharacterExtraPartMeshOptimization = function(InMainFlowCtrl, isSinglePlayer)
  local ExtraPartForceID = 0
  local ExtraPartCastShadow = true
  if not isSinglePlayer then
    ExtraPartForceID = 3
    ExtraPartCastShadow = false
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SwitchCharacterExtraPartMeshOptimization", ExtraPartForceID, ExtraPartCastShadow)
end

-- Original source @LobbyDisplayLogic.lua, lines 966-975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetMainFlowDefaultDisplayType]
LobbyDisplayLogic.SetMainFlowDefaultDisplayType = function(InMainFlowCtrl)
  Facade.GameFlowManager:EnterSubStage(ESubStage.MainFlowLobby)
  local setting = LobbLobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
  LobbyDisplayLogic.lastCameraDisType = LobbyDisplayLogic.CameraDisType.Far
  if LobbyDisplayLogic.IsPad() then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetDisplayType", setting.DefaultDisplayType_Pad)
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetDisplayType", setting.DefaultDisplayType)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 977-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetMainFlowSetCharacterInfo]
LobbyDisplayLogic.SetMainFlowSetCharacterInfo = function(InMainFlowCtrl, bRefreshDisplayType)
  LobbyDisplayLogic.RefreshSelfPlayer(InMainFlowCtrl)
  LobbyDisplayLogic.RefreshTeammatePlayer(InMainFlowCtrl)
  LobbyDisplayLogic.RefreshGMPlayer(InMainFlowCtrl)
  if bRefreshDisplayType and not IsHD() and LobbyDisplayLogic.lastCameraDisType ~= "Lobby_Match" then
    local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
    local displayType = ""
    local cameraDisType
    if LobbyDisplayLogic.lastCameraDisType == LobbyDisplayLogic.CameraDisType.Far then
      if not LobbyDisplayLogic.IsInCustomTeam() then
        if LobbyDisplayLogic.IsPad() then
          displayType = setting.FarToNearDisplayType_Pad
        else
          displayType = setting.FarToNearDisplayType
        end
        cameraDisType = LobbyDisplayLogic.CameraDisType.Near
      end
    elseif LobbyDisplayLogic.IsInCustomTeam() then
      if LobbyDisplayLogic.IsPad() then
        displayType = setting.NearToFarDisplayType_Pad
      else
        displayType = setting.NearToFarDisplayType
      end
      cameraDisType = LobbyDisplayLogic.CameraDisType.Far
    end
    if displayType ~= "" then
      LobbyDisplayLogic.lastCameraDisType = cameraDisType
      Module.LobbyDisplay.Config.Events.evtStartCameraMove:Invoke()
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetDisplayType", displayType)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SwitchCurrentLightGroupVolumn", setting.LightGroupName, LobbyDisplayLogic.IsInCustomTeam())
      LobbyDisplayLogic.SwitchCharacterExtraPartMeshOptimization(InMainFlowCtrl, not LobbyDisplayLogic.IsInCustomTeam())
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1020-1023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:IsInCustomTeam]
LobbyDisplayLogic.IsInCustomTeam = function()
  return not Server.TeamServer:IsInTeam() or Server.TeamServer:HasOtherMembers() or Module.Recruit:IsRecruiting()
end

-- Original source @LobbyDisplayLogic.lua, lines 1025-1029.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshSelfPlayer]
LobbyDisplayLogic.RefreshSelfPlayer = function(InMainFlowCtrl)
  local selfInfo = {}
  selfInfo.PlayerID = Server.AccountServer:GetPlayerId()
  LobbyDisplayLogic.RefreshPlayerModelByInfo(InMainFlowCtrl, selfInfo)
end

-- Original source @LobbyDisplayLogic.lua, lines 1031-1075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshGMPlayer]
LobbyDisplayLogic.RefreshGMPlayer = function(InMainFlowCtrl)
  if Module.LobbyDisplay:GetMainFlowFullfillSelfCharacter() then
    local bIsSOLMainFlow = InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL
    local bDisplayEquipment = bIsSOLMainFlow and Module.LobbyDisplay:GetCharacterDisplayEquipment()
    local avatarIDString = 0
    if bDisplayEquipment then
      avatarIDString = Server.HeroServer:GetCurUsedHeroId()
    else
      avatarIDString = tostring(Server.HeroServer:GetCurUsedHeroFashionId())
    end
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", avatarIDString, 2)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", avatarIDString, 3)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", avatarIDString, 4)
    local slot = 0
    local selfInfo = {}
    selfInfo.PlayerID = Server.AccountServer:GetPlayerId()
    for i = 2, 4 do
      slot = i
      local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", slot)
      if character then
        Module.LobbyDisplay:CreateHallCharacterDestroyDelegate(character)
        Module.LobbyDisplay:CreateHallCharacterSetupDelegate(character, InMainFlowCtrl, slot)
        Module.LobbyDisplay:CreateHallCharacterAnimSetChangedDelegate(character, InMainFlowCtrl, slot)
        LobbyDisplayLogic.HallCharacterCall(character, "SetCharacterAnimStateMechine", "MainFlowHall")
      end
    end
    local weapon = LobbyDisplayLogic.GetPlayerWeapon(InMainFlowCtrl, selfInfo)
    for slot = 2, 4 do
      if weapon then
        local weapDesc = WeaponAssemblyTool.PropInfo_To_Desc(weapon.rawPropInfo)
        Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterEquipWeapon", weapDesc, slot)
      end
    end
    local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
    local displayType = setting.DefaultEndDisplayType
    LobbyDisplayLogic.lastCameraDisType = LobbyDisplayLogic.CameraDisType.Far
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetDisplayType", displayType)
    if not IsHD() then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SwitchCurrentLightGroupVolumn", setting.LightGroupName, true)
      LobbyDisplayLogic.SwitchCharacterExtraPartMeshOptimization(InMainFlowCtrl, false)
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1077-1085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshTeammatePlayer]
LobbyDisplayLogic.RefreshTeammatePlayer = function(InMainFlowCtrl)
  if Server.TeamServer:GetTeamNum() > 1 then
    local otherMembers = Server.TeamServer:GetOtherMembers()
    for k, v in pairs(otherMembers) do
      LobbyDisplayLogic.RefreshPlayerModelByInfo(InMainFlowCtrl, v)
    end
  end
  LobbyDisplayLogic.ClearPlayerModel(InMainFlowCtrl)
end

-- Original source @LobbyDisplayLogic.lua, lines 1087-1094.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ClearPlayerModel]
LobbyDisplayLogic.ClearPlayerModel = function(InMainFlowCtrl)
  for i = 2, 4 do
    local playerId = Server.TeamServer:GetPlayerIdBySeat(i)
    if not playerId or playerId == 0 then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "RemoveCharacterAvatar", i)
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1096-1189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshPlayerModelByInfo]
LobbyDisplayLogic.RefreshPlayerModelByInfo = function(InMainFlowCtrl, playerInfo)
  if playerInfo then
    local bIsSOLMainFlow = InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL
    local bDisplayEquipment = bIsSOLMainFlow and Module.LobbyDisplay:GetCharacterDisplayEquipment()
    local slot = playerInfo.PlayerID == Server.AccountServer:GetPlayerId() and 1 or Server.TeamServer:FindSeat(playerInfo.PlayerID)
    local avatarIDString = 0
    local fashionId = 0
    local avatarEquipCommand = ""
    if bDisplayEquipment then
      avatarEquipCommand = "Equip"
      avatarIDString = tostring(LobbyDisplayLogic.GetPlayerHeroID(playerInfo))
      fashionId = LobbyDisplayLogic.GetPlayerFashionID(playerInfo)
    else
      avatarEquipCommand = "UnEquip"
      avatarIDString = tostring(LobbyDisplayLogic.GetPlayerFashionID(playerInfo))
    end
    local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", slot)
    if LobbyDisplayLogic.MainRoleAutoDownLoadRes and playerInfo.PlayerID == Server.AccountServer:GetPlayerId() then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetAutoDownloadModuleCategory", slot, true)
    end
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", avatarIDString, slot)
    if character then
      character:SetBodyShapeShiftTypeByFashionId(tostring(fashionId))
    end
    local CurUsedWatchItemId = tostring(LobbyDisplayLogic.GetPlayWatchItemId(avatarIDString, playerInfo))
    LobbyDisplayLogic.HallCharacterCall(character, "EquipWatch", CurUsedWatchItemId)
    if playerInfo.PlayerID == Server.AccountServer:GetPlayerId() and LobbyDisplayLogic.UseCharacterCache then
      local curSlotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
      for slotType = ESlotType.EquipmentStart + 1, ESlotType.EquipmentEnd - 1 do
        if LobbyDisplayLogic.IsEquipMent(slotType) then
          if InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL and Server.ArmedForceServer:CheckIsRentalStatus() then
            curSlotGroupId = ESlotGroup.MainRental
          end
          local equipSlot = Server.InventoryServer:GetSlot(slotType, curSlotGroupId)
          local item = equipSlot:GetEquipItem()
          if item then
            Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, avatarEquipCommand, slot, item.id)
          else
            Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "UnequipByEquipmentType", slot, ESlotTypeToEEquipmentType[slotType])
          end
        end
      end
    else
      for _, equipment in ipairs(LobbyDisplayLogic.GetPlayerEquipment(InMainFlowCtrl, playerInfo)) do
        Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, avatarEquipCommand, slot, equipment.id)
      end
    end
    local weapon = LobbyDisplayLogic.GetPlayerWeapon(InMainFlowCtrl, playerInfo)
    if weapon then
      loginfo("LobbyDisplayLogic.SetCharacterEquipWeapon itemId:", tostring(weapon.id), " slot:", tostring(slot))
      local weapDesc = WeaponAssemblyTool.PropInfo_To_Desc(weapon.rawPropInfo)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterEquipWeapon", weapDesc, slot)
    elseif character then
      loginfo("LobbyDisplayLogic.脱下武器 " .. tostring(slot))
      character:UnequipWeapon()
    end
    if slot ~= 1 and not LobbyDisplayLogic.TeammateAnimState[playerInfo.PlayerID] then
      LobbyDisplayLogic.TeammateAnimState[playerInfo.PlayerID] = LobbyDisplayLogic.AnimState.UnPlay
    end
    if character then
      local isSetUp = LobbyDisplayLogic.HallCharacterCall(character, "GetIsSetUp")
      if isSetUp then
        LobbyDisplayLogic.OnHallCharacterSetup(InMainFlowCtrl, slot)
      else
        local isHaveCallBack = LobbyDisplayLogic.HallCharacterCall(character, "GetIsHaveSetUpCallBack")
        if not isHaveCallBack then
          Module.LobbyDisplay:CreateHallCharacterDestroyDelegate(character)
          Module.LobbyDisplay:CreateHallCharacterSetupDelegate(character, InMainFlowCtrl, slot)
          Module.LobbyDisplay:CreateHallCharacterAnimSetChangedDelegate(character, InMainFlowCtrl, slot)
        end
      end
      LobbyDisplayLogic.HallCharacterCall(character, "SetCharacterAnimStateMechine", "MainFlowHall")
    end
  end
  if not IsHD() then
    local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SwitchCurrentLightGroupVolumn", setting.LightGroupName, LobbyDisplayLogic.IsInCustomTeam())
    LobbyDisplayLogic.SwitchCharacterExtraPartMeshOptimization(InMainFlowCtrl, not LobbyDisplayLogic.IsInCustomTeam())
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1191-1220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:OnHallCharacterSetup]
LobbyDisplayLogic.OnHallCharacterSetup = function(inMainFlowCtrl, slot)
  local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", slot)
  LobbyDisplayLogic.HallCharacterCall(character, "SetCharacterAnimStateMechine", "MainFlowHall")
  local playerInfo
  if slot then
    if slot == 1 or Module.LobbyDisplay:GetMainFlowFullfillSelfCharacter() then
      local selfInfo = {}
      selfInfo.PlayerID = Server.AccountServer:GetPlayerId()
      playerInfo = selfInfo
    else
      local playerId = Server.TeamServer:GetPlayerIdBySeat(slot)
      playerInfo = Server.TeamServer:FindMember(playerId)
    end
  end
  if playerInfo then
    local weapon = LobbyDisplayLogic.GetPlayerWeapon(inMainFlowCtrl, playerInfo)
    if Module.LobbyDisplay:GetMainFlowFullfillSelfCharacter() then
      local selfInfo = {}
      selfInfo.PlayerID = Server.AccountServer:GetPlayerId()
      weapon = LobbyDisplayLogic.GetPlayerWeapon(inMainFlowCtrl, selfInfo)
    end
    if weapon then
      local weapDesc = WeaponAssemblyTool.PropInfo_To_Desc(weapon.rawPropInfo)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterEquipWeapon", weapDesc, slot)
    end
    LobbyDisplayLogic.PlayAnim(inMainFlowCtrl, slot, playerInfo)
  else
    LobbyDisplayLogic.HallCharacterCall(character, "SetMainFlowHallPosId", slot, false)
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1222-1259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:OnHallCharacterAnimPlayEnd]
LobbyDisplayLogic.OnHallCharacterAnimPlayEnd = function(inMainFlowCtrl, slot, playerID)
  local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", slot)
  loginfo("LobbyDisplayLogic.OnHallCharacterAnimPlayEnd " .. tostring(character) .. "  slot  : " .. tostring(slot))
  Module.LobbyDisplay.Config.Events.evtEndCharacterAnimPlayEnd:Invoke(slot)
  if slot == 1 then
    local setting = LobbyDisplayLogic.GetMainFlowSetting(inMainFlowCtrl)
    setting.AnimState = LobbyDisplayLogic.AnimState.PlayEnd
  else
    if LobbyDisplayLogic.TeammateAnimState then
      loginfo("LobbyDisplayLogic.OnHallCharacterAnimPlayEnd TeammateAnimState" .. tostring(LobbyDisplayLogic.TeammateAnimState[playerID]))
      if LobbyDisplayLogic.TeammateAnimState[playerID] == LobbyDisplayLogic.AnimState.Playing then
        LobbyDisplayLogic.TeammateAnimState[playerID] = LobbyDisplayLogic.AnimState.PlayEnd
      end
    else
      LobbyDisplayLogic.TeammateAnimState = {}
      if LobbyDisplayLogic.TeammateAnimState[playerID] == LobbyDisplayLogic.AnimState.Playing then
        LobbyDisplayLogic.TeammateAnimState[playerID] = LobbyDisplayLogic.AnimState.PlayEnd
      end
    end
    local info = LobbyDisplayLogic.TeammateChangeAvatarMessage[playerID]
    if info and playerID == info.playerInfo.PlayerID then
      local bIsSOLMainFlow = inMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL
      local bDisplayEquipment = bIsSOLMainFlow and Module.LobbyDisplay:GetCharacterDisplayEquipment()
      local avatarIDString = 0
      if bDisplayEquipment then
        avatarIDString = tostring(LobbyDisplayLogic.GetPlayerHeroID(info.playerInfo))
      else
        avatarIDString = tostring(LobbyDisplayLogic.GetPlayerFashionID(info.playerInfo))
      end
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", avatarIDString, slot)
      LobbyDisplayLogic.TeammateChangeAvatarMessage[playerID] = nil
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1261-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetSelfAnimState]
LobbyDisplayLogic.SetSelfAnimState = function(inMainFlowCtrl, state)
  local setting = LobbyDisplayLogic.GetMainFlowSetting(inMainFlowCtrl)
  setting.AnimState = state
end

-- Original source @LobbyDisplayLogic.lua, lines 1266-1369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:PlayAnim]
LobbyDisplayLogic.PlayAnim = function(inMainFlowCtrl, slot, playerInfo)
  local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", slot)
  local showAnim = true
  local isPlaying = false
  local isBoss, bossType = Server.GameModeServer:CheckMatchModeIsBossMode(matchMode)
  if playerInfo then
    local playerID = playerInfo.PlayerID
    if IsHD() and not isBoss then
      if Module.LobbyDisplay:GetMainFlowAlwaysPlayAnim() then
        showAnim = true
        if slot == 1 then
          Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "PlayHallLobbySeq")
        end
      elseif Module.LobbyDisplay:GetCharacterPlayAnimOnece() then
        showAnim = false
      elseif not Module.LobbyDisplay:GetMainFlowFullfillSelfCharacter() then
        if slot == 1 then
          local setting = LobbyDisplayLogic.GetMainFlowSetting(inMainFlowCtrl)
          if Server.TeamServer:IsInTeam() and not Server.TeamServer:IsCaptial(playerID) then
            setting.AnimState = LobbyDisplayLogic.AnimState.PlayEnd
          end
          if Server.TeamServer:HasOtherMembers() then
            setting.AnimState = LobbyDisplayLogic.AnimState.PlayEnd
          end
          if setting.AnimState ~= LobbyDisplayLogic.AnimState.UnPlay then
            showAnim = false
            isPlaying = setting.AnimState == LobbyDisplayLogic.AnimState.Playing
          else
            setting.AnimState = LobbyDisplayLogic.AnimState.Playing
          end
          local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
          if gameflow == EGameFlowStageType.SafeHouse then
            local setting = LobbyDisplayLogic.GetMainFlowSetting(inMainFlowCtrl)
            if not Module.Guide:IsIntroFinished() then
              showAnim = false
              setting.AnimState = LobbyDisplayLogic.AnimState.UnPlay
            end
            if Module.Guide:IsNewPlayerMatchGuiding() then
              showAnim = false
              setting.AnimState = LobbyDisplayLogic.AnimState.UnPlay
            end
          end
          local matchMode = Server.GameModeServer:GetMatchMode()
          if showAnim then
            Module.LobbyDisplay:CreateHallModeSeqDelegate()
            Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "PlayHallLobbySeq")
          end
        else
          local teamId = Server.TeamServer:GetTeamID()
          if LobbyDisplayLogic.TeammateAnimState then
            if LobbyDisplayLogic.TeammateAnimState[playerID] and LobbyDisplayLogic.TeammateAnimState[playerID] ~= LobbyDisplayLogic.AnimState.UnPlay then
              showAnim = false
              isPlaying = LobbyDisplayLogic.TeammateAnimState[playerID] == LobbyDisplayLogic.AnimState.Playing
            else
              LobbyDisplayLogic.TeammateAnimState[playerID] = LobbyDisplayLogic.AnimState.Playing
            end
          else
            LobbyDisplayLogic.TeammateAnimState = {}
            LobbyDisplayLogic.TeammateAnimState[playerID] = LobbyDisplayLogic.AnimState.Playing
          end
        end
      end
      if showAnim then
        local bIsSOLMainFlow = inMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL
        local bDisplayEquipment = bIsSOLMainFlow and Module.LobbyDisplay:GetCharacterDisplayEquipment()
        local avatarIDString = 0
        if bDisplayEquipment then
          avatarIDString = tostring(LobbyDisplayLogic.GetPlayerHeroID(playerInfo))
        else
          avatarIDString = tostring(LobbyDisplayLogic.GetPlayerFashionID(playerInfo))
        end
        logwarning("[PlayerReturn] _suppressHallCharacterVoice = ", Module.PlayerReturn._suppressHallCharacterVoice)
        if not Module.PlayerReturn._suppressHallCharacterVoice and not Module.BattlefieldEntry:IsPlayingIntro() then
          Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "PlayHeroVoice", avatarIDString, "", slot)
        end
        Module.LobbyDisplay:CreateHallCharacterAnimDelegate(character, inMainFlowCtrl, slot, playerID)
      end
    else
      showAnim = false
      if slot == 1 then
        local setting = LobbyDisplayLogic.GetMainFlowSetting(inMainFlowCtrl)
        setting.AnimState = LobbyDisplayLogic.AnimState.PlayEnd
      else
        if not LobbyDisplayLogic.TeammateAnimState then
          LobbyDisplayLogic.TeammateAnimState = {}
        end
        LobbyDisplayLogic.TeammateAnimState[playerID] = LobbyDisplayLogic.AnimState.PlayEnd
      end
    end
  end
  if not showAnim then
    Module.LobbyDisplay.Config.Events.evtEndCharacterAnimPlayEnd:Invoke(slot)
  end
  LobbyDisplayLogic.HallCharacterCall(character, "SetMainFlowHallPosId", slot, showAnim or isPlaying)
end

-- Original source @LobbyDisplayLogic.lua, lines 1371-1375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:OnPlaySeqFished]
LobbyDisplayLogic.OnPlaySeqFished = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local InMainFlowCtrl = armedForceMode - 1
  LobbyDisplayLogic.SetCameraType(InMainFlowCtrl)
end

-- Original source @LobbyDisplayLogic.lua, lines 1377-1386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetPlayerHeroID]
LobbyDisplayLogic.GetPlayerHeroID = function(memberInfo)
  if memberInfo then
    if memberInfo.PlayerID == Server.AccountServer:GetPlayerId() then
      return Server.HeroServer:GetCurUsedHeroId()
    else
      return memberInfo.HeroID
    end
  end
  return 0
end

-- Original source @LobbyDisplayLogic.lua, lines 1388-1405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetPlayWatchItemId]
LobbyDisplayLogic.GetPlayWatchItemId = function(avatarIDString, memberInfo)
  if memberInfo then
    if memberInfo.PlayerID == Server.AccountServer:GetPlayerId() then
      return Server.HeroServer:GetUsedWatchAccessory(avatarIDString)
    elseif memberInfo.accessories then
      for _, v in ipairs(memberInfo.accessories) do
        if v.is_selected and Server.HeroServer:IsWatchAccessory(v.item.prop_id) then
          return v.item.prop_id
        end
      end
    end
  end
  return 0
end

-- Original source @LobbyDisplayLogic.lua, lines 1407-1422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetPlayerFashionID]
LobbyDisplayLogic.GetPlayerFashionID = function(memberInfo)
  if memberInfo then
    if memberInfo.PlayerID == Server.AccountServer:GetPlayerId() then
      return Server.HeroServer:GetCurUsedHeroFashionId()
    else
      for k, v in pairs(memberInfo.fashion) do
        if v.slot == eHeroFashionPosition.FashionSuit then
          return v.id
        end
      end
    end
  end
  return 0
end

-- Original source @LobbyDisplayLogic.lua, lines 1424-1451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetPlayerEquipment]
LobbyDisplayLogic.GetPlayerEquipment = function(InMainFlowCtrl, memberInfo)
  local equips = {}
  if memberInfo.PlayerID == Server.AccountServer:GetPlayerId() then
    local curSlotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
    for slotType = ESlotType.EquipmentStart + 1, ESlotType.EquipmentEnd - 1 do
      if LobbyDisplayLogic.IsEquipMent(slotType) then
        if InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL and Server.ArmedForceServer:CheckIsRentalStatus() then
          curSlotGroupId = ESlotGroup.MainRental
        end
        local slot = Server.InventoryServer:GetSlot(slotType, curSlotGroupId)
        local item = slot:GetEquipItem()
        if item then
          table.insert(equips, item)
        end
      end
    end
  else
    for k, v in pairs(memberInfo.Equips) do
      local rawPropInfo = v.rawPropInfo
      if LobbyDisplayLogic.IsEquipMent(rawPropInfo.position) then
        table.insert(equips, v)
      end
    end
  end
  return equips
end

-- Original source @LobbyDisplayLogic.lua, lines 1453-1496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetPlayerWeapon]
LobbyDisplayLogic.GetPlayerWeapon = function(InMainFlowCtrl, memberInfo)
  if memberInfo then
    if memberInfo.PlayerID == Server.AccountServer:GetPlayerId() then
      if InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL then
        if Server.ArmedForceServer:CheckIsRentalStatus() then
          local slotType1, slotType2 = Server.ArmedForceServer:GetCurModeMainWeaponSlotType()
          for slotType = slotType1, slotType2 do
            local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.MainRental)
            local weaponItem = slot and slot:GetEquipItem()
            if weaponItem then
              return weaponItem
            end
          end
        else
          return Server.ArmedForceServer:GetCurModeFirstMainWeaponItem() or {}
        end
      else
        return Server.ArmedForceServer:GetCurModeFirstMainWeaponItem() or {}
      end
    elseif InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL then
      local weaponmap = {}
      for k, v in pairs(memberInfo.Equips) do
        local rawPropInfo = v.rawPropInfo
        if rawPropInfo.position == ESlotType.MainWeaponLeft or rawPropInfo.position == ESlotType.MainWeaponRight then
          weaponmap[rawPropInfo.position] = v
        end
      end
      if weaponmap[ESlotType.MainWeaponLeft] then
        return weaponmap[ESlotType.MainWeaponLeft]
      elseif weaponmap[ESlotType.MainWeaponRight] then
        return weaponmap[ESlotType.MainWeaponRight]
      end
    else
      for k, v in pairs(memberInfo.Equips) do
        local rawPropInfo = v.rawPropInfo
        if rawPropInfo.position == ESlotType.MP_MainWeapon then
          return v
        end
      end
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1498-1504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:IsEquipMent]
LobbyDisplayLogic.IsEquipMent = function(position)
  if position == ESlotType.Helmet or position == ESlotType.BreastPlate or position == ESlotType.ChestHanging or position == ESlotType.Bag then
    return true
  else
    return false
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1506-1579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshTeammateByEquipChange]
LobbyDisplayLogic.RefreshTeammateByEquipChange = function(InMainFlowCtrl, playerInfo, addEquips, removeEquips, reModel)
  local slot = 0
  local playerId = playerInfo.PlayerID
  if playerId == Server.AccountServer:GetPlayerId() then
    slot = 1
  else
    slot = Server.TeamServer:FindSeat(playerId)
  end
  if not slot then
    return
  end
  local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", slot)
  if reModel and LobbyDisplayLogic.TeammateAnimState and LobbyDisplayLogic.TeammateAnimState[playerId] == LobbyDisplayLogic.AnimState.Playing then
    local info = {}
    info.InMainFlowCtrl = InMainFlowCtrl
    info.playerInfo = playerInfo
    info.addEquips = {}
    info.removeEquips = {}
    LobbyDisplayLogic.TeammateChangeAvatarMessage[playerId] = info
  end
  if slot and slot ~= 1 and not LobbyDisplayLogic.TeammateAnimState[playerId] then
    LobbyDisplayLogic.TeammateAnimState[playerId] = LobbyDisplayLogic.AnimState.UnPlay
  end
  local bIsSOLMainFlow = InMainFlowCtrl == EMainFlowCtrlType.MainFlowCtrl_SOL
  local bDisplayEquipment = bIsSOLMainFlow and Module.LobbyDisplay:GetCharacterDisplayEquipment()
  local avatarIDString = 0
  if bDisplayEquipment then
    avatarIDString = tostring(LobbyDisplayLogic.GetPlayerHeroID(playerInfo))
  else
    avatarIDString = tostring(LobbyDisplayLogic.GetPlayerFashionID(playerInfo))
  end
  if not LobbyDisplayLogic.TeammateChangeAvatarMessage[playerId] then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", avatarIDString, slot)
    if character then
      local isSetUp = LobbyDisplayLogic.HallCharacterCall(character, "GetIsSetUp")
      if isSetUp then
        LobbyDisplayLogic.OnHallCharacterSetup(InMainFlowCtrl, slot)
      else
        local isHaveCallBack = LobbyDisplayLogic.HallCharacterCall(character, "GetIsHaveSetUpCallBack")
        if not isHaveCallBack then
          Module.LobbyDisplay:CreateHallCharacterDestroyDelegate(character)
          Module.LobbyDisplay:CreateHallCharacterSetupDelegate(character, InMainFlowCtrl, slot)
          Module.LobbyDisplay:CreateHallCharacterAnimSetChangedDelegate(character, InMainFlowCtrl, slot)
        end
      end
      LobbyDisplayLogic.HallCharacterCall(character, "SetCharacterAnimStateMechine", "MainFlowHall")
    end
  end
  for _, equipment in ipairs(addEquips) do
    local rawPropInfo = equipment.rawPropInfo
    if LobbyDisplayLogic.IsEquipMent(rawPropInfo.position) then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "Equip", slot, equipment.id)
    end
  end
  for _, equipment in ipairs(removeEquips) do
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "UnEquip", slot, equipment.id)
  end
  local weapon = LobbyDisplayLogic.GetPlayerWeapon(InMainFlowCtrl, playerInfo)
  if weapon then
    local weapDesc = WeaponAssemblyTool.PropInfo_To_Desc(weapon.rawPropInfo)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterEquipWeapon", weapDesc, slot)
  elseif character then
    character:UnequipWeapon()
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1581-1602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:OnAnimSetChange]
LobbyDisplayLogic.OnAnimSetChange = function(inMainFlowCtrl, slot)
  local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", slot)
  if character then
    local state = LobbyDisplayLogic.AnimState.PlayEnd
    if slot == 1 then
      local setting = LobbyDisplayLogic.GetMainFlowSetting(inMainFlowCtrl)
      state = setting.AnimState
    else
      local playerId = Server.TeamServer:GetPlayerIdBySeat(slot)
      state = LobbyDisplayLogic.TeammateAnimState[playerId]
    end
    if state == LobbyDisplayLogic.AnimState.PlayEnd then
      LobbyDisplayLogic.HallCharacterCall(character, "SetMainFlowHallPosId", slot, false)
    end
    if state == LobbyDisplayLogic.AnimState.Playing then
      LobbyDisplayLogic.HallCharacterCall(character, "SetMainFlowHallPosId", slot, true)
    end
    if state == nil then
      LobbyDisplayLogic.HallCharacterCall(character, "SetMainFlowHallPosId", slot, false)
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1605-1614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:RefreshMySelfPlayerByUnEquip]
LobbyDisplayLogic.RefreshMySelfPlayerByUnEquip = function(InMainFlowCtrl)
  local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterBySlotId", 1)
  if character then
    for k, v in pairs(EEquipmentType) do
      character:UnequipByEquipmentType(v)
    end
    character:UnequipWeapon()
  end
  LobbyDisplayLogic.RefreshSelfPlayer(InMainFlowCtrl)
end

-- Original source @LobbyDisplayLogic.lua, lines 1616-1621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetTeammateAnimState]
LobbyDisplayLogic.SetTeammateAnimState = function(playerId, state)
  if not LobbyDisplayLogic.TeammateAnimState then
    LobbyDisplayLogic.TeammateAnimState = {}
  end
  LobbyDisplayLogic.TeammateAnimState[playerId] = state
end

-- Original source @LobbyDisplayLogic.lua, lines 1623-1626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ClearTeammateAnimState]
LobbyDisplayLogic.ClearTeammateAnimState = function()
  LobbyDisplayLogic.TeammateAnimState = {}
  LobbyDisplayLogic.TeammateChangeAvatarMessage = {}
end

-- Original source @LobbyDisplayLogic.lua, lines 1628-1632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:ClearAllRoleAnimState]
LobbyDisplayLogic.ClearAllRoleAnimState = function(InMainFlowCtrl)
  LobbyDisplayLogic.ClearTeammateAnimState()
  local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
  setting.AnimState = LobbyDisplayLogic.AnimState.UnPlay
end

-- Original source @LobbyDisplayLogic.lua, lines 1634-1636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetTeammateAnimState]
LobbyDisplayLogic.GetTeammateAnimState = function()
  return LobbyDisplayLogic.TeammateAnimState
end

-- Original source @LobbyDisplayLogic.lua, lines 1638-1641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:GetMainRoleAnimState]
LobbyDisplayLogic.GetMainRoleAnimState = function(InMainFlowCtrl)
  local setting = LobbyDisplayLogic.GetMainFlowSetting(InMainFlowCtrl)
  return setting.AnimState
end

-- Original source @LobbyDisplayLogic.lua, lines 1643-1648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:IsAnimStatePlayEnd]
LobbyDisplayLogic.IsAnimStatePlayEnd = function(state)
  if state then
    return state == LobbyDisplayLogic.AnimState.PlayEnd
  end
  return false
end

-- Original source @LobbyDisplayLogic.lua, lines 1650-1655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:IsAnimStatePlaying]
LobbyDisplayLogic.IsAnimStatePlaying = function(state)
  if state then
    return state == LobbyDisplayLogic.AnimState.Playing
  end
  return false
end

-- Original source @LobbyDisplayLogic.lua, lines 1657-1661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetTeammateAnimEnd]
LobbyDisplayLogic.SetTeammateAnimEnd = function()
  for key, value in pairs(LobbyDisplayLogic.TeammateAnimState) do
    LobbyDisplayLogic.TeammateAnimState[key] = LobbyDisplayLogic.AnimState.PlayEnd
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1663-1670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetAllAnimEnd]
LobbyDisplayLogic.SetAllAnimEnd = function()
  LobbyDisplayLogic.SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "CloseHallLobbySeq")
  LobbyDisplayLogic.SetCameraType(EMainFlowCtrlType.MainFlowCtrl_SOL)
  local setting = LobbyDisplayLogic.GetMainFlowSetting(EMainFlowCtrlType.MainFlowCtrl_SOL)
  setting.AnimState = LobbyDisplayLogic.AnimState.PlayEnd
  LobbyDisplayLogic.SetTeammateAnimEnd()
end

-- Original source @LobbyDisplayLogic.lua, lines 1672-1705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SetHallCharacterEquip]
LobbyDisplayLogic.SetHallCharacterEquip = function(InMainFlowCtrl, ItemId, Slot)
  local isGm = Module.LobbyDisplay:GetMainFlowFullfillSelfCharacter()
  if ItemHelperTool.GetMainTypeById(ItemId) == EItemType.Weapon then
    local presetRow = UGunPresetTableManager.Get():GetGunByItemId(ItemId)
    if isvalid(presetRow) then
      local desc = UAssembleWeaponDataLibrary.GetWeaponDescFromPreset(presetRow)
      if Slot == nil then
        if isGm then
          for i = 1, 4 do
            Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterEquipWeapon", desc, i)
          end
        else
          Slot = 1
          Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterEquipWeapon", desc, Slot)
        end
      else
        Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterEquipWeapon", desc, Slot)
      end
    end
  elseif ItemHelperTool.GetMainTypeById(ItemId) == EItemType.Equipment then
    if Slot == nil then
      if isGm then
        for i = 1, 4 do
          Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "Equip", i, tostring(ItemId))
        end
      else
        Slot = 1
        Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "Equip", Slot, tostring(ItemId))
      end
    else
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "Equip", Slot, tostring(ItemId))
    end
  end
end

-- Original source @LobbyDisplayLogic.lua, lines 1707-1721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic][string:SeHallCharacterAvatar]
LobbyDisplayLogic.SeHallCharacterAvatar = function(InMainFlowCtrl, AvatarIDString, Slot)
  local isGm = Module.LobbyDisplay:GetMainFlowFullfillSelfCharacter()
  if Slot == nil then
    if isGm then
      for i = 1, 4 do
        Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", AvatarIDString, i)
      end
    else
      Slot = 1
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", AvatarIDString, Slot)
    end
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetCharacterAvatar", AvatarIDString, Slot)
  end
end

return LobbyDisplayLogic
