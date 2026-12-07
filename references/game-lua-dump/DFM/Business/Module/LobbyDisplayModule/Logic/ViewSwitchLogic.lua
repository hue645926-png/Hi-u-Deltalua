-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic
-- Debug sources: @ViewSwitchLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ViewSwitchLogic = {}

-- Original source @ViewSwitchLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView].<upvalue:log>
ViewSwitchLogic.OnSwitchView = function(...)
  loginfo("[ViewSwitchLogic]:", ...)
end

-- Original source @ViewSwitchLogic.lua, lines 24-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:GetCurrentViewIDCompatibly]
ViewSwitchLogic.GetCurrentViewIDCompatibly = function()
  local curView = Facade.UIManager:GetCurrentStackUI()
  curView = getfromweak(curView)
  if not curView then
    return
  end
  local ViewID = curView.UINavID
  return ViewID
end

-- Original source @ViewSwitchLogic.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:IsInInteractableView]
ViewSwitchLogic.IsInInteractableView = function()
  return table.contains(Module.LobbyDisplay.Config.ViewInteractableList, ViewSwitchLogic.GetCurrentViewIDCompatibly())
end

-- Original source @ViewSwitchLogic.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:IsEnableChatarcterSuitAvatarView]
ViewSwitchLogic.IsEnableChatarcterSuitAvatarView = function()
  return table.contains(Module.LobbyDisplay.Config.ViewEnableCharacterSuitAvatarList, ViewSwitchLogic.GetCurrentViewIDCompatibly())
end

-- Original source @ViewSwitchLogic.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:IsInCharacterRotatableView]
ViewSwitchLogic.IsInCharacterRotatableView = function()
  return table.contains(Module.LobbyDisplay.Config.ViewCharacterRotatableList, ViewSwitchLogic.GetCurrentViewIDCompatibly())
end

-- Original source @ViewSwitchLogic.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:IsInCharacterScaleableView]
ViewSwitchLogic.IsInCharacterScaleableView = function()
  return table.contains(Module.LobbyDisplay.Config.ViewCharacterScaleableList, ViewSwitchLogic.GetCurrentViewIDCompatibly())
end

-- Original source @ViewSwitchLogic.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:IsInViewGroup]
ViewSwitchLogic.IsInViewGroup = function(viewID, viewGroup)
  return table.contains(viewGroup or {}, viewID)
end

-- Original source @ViewSwitchLogic.lua, lines 54-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:IsIngoreEquipRefresh]
ViewSwitchLogic.IsIngoreEquipRefresh = function()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local ingoreEquipRefreshViewList = {
    UIName2ID.HeroMainPanel
  }
  local bEnable = table.contains(ingoreEquipRefreshViewList, curViewId)
  return bEnable
end

-- Original source @ViewSwitchLogic.lua, lines 66-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView]
ViewSwitchLogic.OnSwitchView__L66_93 = function()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local uiSettings = UITable[curViewId]
  local curViewSubStage = uiSettings and uiSettings.LinkSubStage or nil
  local curHallDisplaySubStage = Facade.HallSceneManager:GetCurSubStageType()
  if not curHallDisplaySubStage or curViewSubStage ~= curHallDisplaySubStage then
    log("[ UI LinkSubStage ] ViewSwitchLogic.OnSwitchView subStage is not match", curHallDisplaySubStage, curViewSubStage)
    return
  end
  ViewSwitchLogic.RefreshInteractivity()
  ViewSwitchLogic.OnSwitchView_HallMainDisplayType()
  ViewSwitchLogic.OnSwitchView_RefreshEquipmentsAndWeapons()
  ViewSwitchLogic.OnSwitchView_ItemVisibility()
  ViewSwitchLogic.OnSwitchView_WeaponVisibility()
  ViewSwitchLogic.OnSwitchView_CharacterVisibility()
end

-- Original source @ViewSwitchLogic.lua, lines 95-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:RefreshInteractivity]
ViewSwitchLogic.RefreshInteractivity = function()
  local bEnabled = ViewSwitchLogic.IsInInteractableView()
  local bCanRotate = ViewSwitchLogic.IsInCharacterRotatableView()
  local bCanScale = ViewSwitchLogic.IsInCharacterScaleableView()
  Facade.HallSceneManager:SetIsInteractEnabledBuSubstage(ESubStage.HallMain, bEnabled)
  Facade.HallSceneManager:SetIsCharacterRotatableBySubstage(ESubStage.HallMain, bCanRotate)
  Facade.HallSceneManager:SetIsCharacterScaleableBySubstage(ESubStage.HallMain, bCanScale)
end

-- Original source @ViewSwitchLogic.lua, lines 104-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView_HallMainDisplayType]
ViewSwitchLogic.OnSwitchView_HallMainDisplayType = function()
  local displayType = EHallMainDisplayType.None
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local slotType = Module.ArmedForce:GetCurSlotType()
  Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.HallMain).CameraCtrlComponent:SetReboundCameraActive(false)
  Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.HallMain).CameraCtrlComponent:ResetHallMainCamera()
  local displayTypeListByView = {
    [UIName2ID.RoleInfoMainPanel] = EHallMainDisplayType.Equip,
    [UIName2ID.RankingListMainPanel] = EHallMainDisplayType.Equip,
    [UIName2ID.HallView] = EHallMainDisplayType.Main,
    [UIName2ID.PreparationView] = EHallMainDisplayType.Main,
    [UIName2ID.TeamSystemMain] = EHallMainDisplayType.Main,
    [UIName2ID.AssemblyMainPanel] = EHallMainDisplayType.Equip,
    [UIName2ID.AssemblyHDMainPanel] = EHallMainDisplayType.Hero,
    [UIName2ID.BattleFieldPresetPanel] = EHallMainDisplayType.Hero,
    [UIName2ID.BattleFieldPresetPanelHD] = EHallMainDisplayType.Hero,
    [UIName2ID.AssemblyQuickOperationMainView] = EHallMainDisplayType.EquipMedicine,
    [UIName2ID.AssemblyHDQuickOperationMainView] = EHallMainDisplayType.EquipMedicine,
    [UIName2ID.HeroMainPanel] = EHallMainDisplayType.Fashion,
    [UIName2ID.AssemblySelectionMPMain] = EHallMainDisplayType.Equip,
    [UIName2ID.AssemblySelectionMain] = EHallMainDisplayType.Equip,
    [UIName2ID.WeaponUpgradePanel] = EHallMainDisplayType.WeaponZoom,
    [UIName2ID.AssemblyHDPresetMainPanel] = EHallMainDisplayType.Depository,
    [UIName2ID.AssemblyPresetMainPanel] = IsHD() and EHallMainDisplayType.Profile or EHallMainDisplayType.Fashion_Overview,
    [UIName2ID.RangeTargetManageView] = IsHD() and EHallMainDisplayType.HeroHallInSeq or EHallMainDisplayType.IrisPreparation,
    [UIName2ID.RangeEquipView] = IsHD() and EHallMainDisplayType.HeroHallInSeq or EHallMainDisplayType.IrisPreparation,
    [UIName2ID.ArmPropSkinSelectionMPMain] = EHallMainDisplayType.WeaponItemToSkin
  }
  local displayTypeListBySlotType = {
    [ESlotType.MP_ArmedForceTDMProp] = EHallMainDisplayType.Weapon_Item1,
    [ESlotType.MP_MeleeWeapon] = EHallMainDisplayType.Weapon_Item1,
    [ESlotType.MP_ArmedForceTDMProp] = EHallMainDisplayType.Weapon_Item1,
    [ESlotType.MeleeWeapon] = EHallMainDisplayType.Weapon_Item1,
    [ESlotType.Helmet] = EHallMainDisplayType.Fashion_Head,
    [ESlotType.BreastPlate] = EHallMainDisplayType.Fashion_Upper,
    [ESlotType.ChestHanging] = EHallMainDisplayType.Fashion_Upper,
    [ESlotType.Bag] = EHallMainDisplayType.Fashion_Bag,
    [ESlotType.Medicine] = EHallMainDisplayType.TakingMedicine,
    [ESlotType.BulletLeft] = EHallMainDisplayType.TakingSupplies,
    [ESlotType.BulletRight] = EHallMainDisplayType.TakingSupplies
  }
  local ActivateLightGroupOnlyListByView = {
    [UIName2ID.PreparationView] = "HeroSceneTeam",
    [UIName2ID.TeamSystemMain] = "HeroSceneTeam",
    [UIName2ID.AssemblyMainPanel] = "MainHero",
    [UIName2ID.AssemblyHDMainPanel] = "MainHero",
    [UIName2ID.BattleFieldPresetPanel] = "MainHero",
    [UIName2ID.BattleFieldPresetPanelHD] = "MainHero",
    [UIName2ID.AssemblyPresetMainPanel] = "MainHero",
    [UIName2ID.AssemblyHDPresetMainPanel] = "MainHero",
    [UIName2ID.RangeTargetManageView] = "MainHero",
    [UIName2ID.RangeEquipView] = "MainHero",
    [UIName2ID.AssemblyQuickOperationMainView] = "MainHero",
    [UIName2ID.AssemblyHDQuickOperationMainView] = "MainHero",
    [UIName2ID.ArmPropSkinSelectionMPMain] = "HeroSceneItem",
    [UIName2ID.AssemblySelectionMain] = "MainHero"
  }
  local ActivateLightGroupOnlyListByView_MediumLevel = {
    [UIName2ID.PreparationView] = "HeroSceneTeam",
    [UIName2ID.TeamSystemMain] = "HeroSceneTeam",
    [UIName2ID.AssemblyMainPanel] = "MainHero_Red",
    [UIName2ID.AssemblyHDMainPanel] = "MainHero_Red",
    [UIName2ID.BattleFieldPresetPanel] = "MainHero_Red",
    [UIName2ID.BattleFieldPresetPanelHD] = "MainHero_Red",
    [UIName2ID.AssemblyPresetMainPanel] = "MainHero_Red",
    [UIName2ID.AssemblyHDPresetMainPanel] = "MainHero_Red",
    [UIName2ID.RangeTargetManageView] = "MainHero",
    [UIName2ID.RangeEquipView] = "MainHero"
  }
  local ActivateLightGroupOnlyListByView_HighLevel = {
    [UIName2ID.PreparationView] = "HeroSceneTeam",
    [UIName2ID.TeamSystemMain] = "HeroSceneTeam",
    [UIName2ID.AssemblyMainPanel] = "MainHero_Red_Effect",
    [UIName2ID.AssemblyHDMainPanel] = "MainHero_Red_Effect",
    [UIName2ID.BattleFieldPresetPanel] = "MainHero_Red_Effect",
    [UIName2ID.BattleFieldPresetPanelHD] = "MainHero_Red_Effect",
    [UIName2ID.AssemblyPresetMainPanel] = "MainHero_Red_Effect",
    [UIName2ID.AssemblyHDPresetMainPanel] = "MainHero_Red_Effect",
    [UIName2ID.RangeTargetManageView] = "MainHero",
    [UIName2ID.RangeEquipView] = "MainHero"
  }
  local ActivateLightGroupOnlyListBySlotType = {
    [UIName2ID.MP_ArmedForceTDMProp] = "HeroSceneWeapon",
    [UIName2ID.MP_MeleeWeapon] = "HeroSceneWeapon",
    [UIName2ID.SecondaryWeapon] = "HeroSceneWeapon",
    [UIName2ID.Bag] = "MainHeroBag",
    [UIName2ID.Medicine] = "HeroSceneItem",
    [UIName2ID.BulletLeft] = "HeroSceneItem",
    [UIName2ID.BulletRight] = "HeroSceneItem"
  }
  displayType = displayTypeListByView[curViewId]
  local lightGroupName = ActivateLightGroupOnlyListByView[curViewId]
  if not Module.BattlefieldEntry:IsInMPLobby() then
    local modedifficulty = Server.GameModeServer:GetSelectedModeDifficulty()
    if modedifficulty == 2 then
      lightGroupName = ActivateLightGroupOnlyListByView_MediumLevel[curViewId]
    elseif modedifficulty == 3 then
      lightGroupName = ActivateLightGroupOnlyListByView_HighLevel[curViewId]
    end
  end
  if curViewId == UIName2ID.AssemblySelectionMPMain or curViewId == UIName2ID.AssemblySelectionMain then
    local bIsMainWeaponSlotType = ItemHelperTool.IsMainWeaponSlotType(slotType) or slotType == ESlotType.Pistrol
    local bIsArmedForceTDMPropType = slotType == ESlotType.MP_ArmedForceTDMProp
    local bIsMeleeWeaponSlotType = slotType == ESlotType.MP_MeleeWeapon or slotType == ESlotType.MeleeWeapon
    local bIsArmedForceUniqueSlotType = ItemHelperTool.IsArmedForceUniqueSlotType(slotType)
    local curDisplayTypeFromSotType = displayTypeListBySlotType[slotType]
    if ActivateLightGroupOnlyListBySlotType[slotType] then
      lightGroupName = ActivateLightGroupOnlyListBySlotType[slotType]
    end
    if bIsMainWeaponSlotType then
      displayType = EHallMainDisplayType.Weapon_Item1
      lightGroupName = "HeroSceneWeapon"
    elseif bIsArmedForceUniqueSlotType or bIsMeleeWeaponSlotType then
      displayType = EHallMainDisplayType.TakingMedicine
      lightGroupName = "HeroSceneItem"
    elseif bIsArmedForceTDMPropType then
      displayType = EHallMainDisplayType.Weapon_Item1
      lightGroupName = "HeroSceneItem"
    elseif curDisplayTypeFromSotType == nil then
      displayType = EHallMainDisplayType.Equip
    else
      displayType = curDisplayTypeFromSotType
    end
  elseif curViewId == UIName2ID.WeaponUpgradePanel then
    displayType = EHallMainDisplayType.WeaponZoom
    lightGroupName = "HeroSceneWeapon"
  end
  if lightGroupName then
    LightUtil.SetMiniWorld(true, lightGroupName)
  end
  if displayType == EHallMainDisplayType.IrisPreparation or displayType == EHallMainDisplayType.Weapon_Item1 or displayType == EHallMainDisplayType.WeaponZoom or displayType == EHallMainDisplayType.WeaponZoom_2 then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleMainCtrlPureMode", false)
  end
  if displayType == EHallMainDisplayType.Equip then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ToggleMainCtrlPureMode", true)
  end
  displayType = displayType or EHallMainDisplayType.None
  loginfo("LobbyDisplayModule:_RefreshDisplayType", displayType, curViewId)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", displayType)
end

-- Original source @ViewSwitchLogic.lua, lines 307-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView_RefreshEquipmentsAndWeapons]
ViewSwitchLogic.OnSwitchView_RefreshEquipmentsAndWeapons = function()
  local bEnable = ViewSwitchLogic.OnSwitchView_RefreshRoleFashion() or ViewSwitchLogic.OnSwitchView_Range()
  if bEnable then
    return
  end
  LobbyDisplayLogic.RefreshHeroDisplay()
  LobbyDisplayLogic.ResetCharacterRotation()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local slotType = Module.ArmedForce:GetCurSlotType()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    if curViewId == UIName2ID.BattleFieldPresetPanel or curViewId == UIName2ID.BattleFieldPresetPanelHD then
      local curArmId = Server.ArmedForceServer:GetMPArmedForceId()
      LobbyDisplayLogic.TryOnMPPresetByArmId(curArmId)
    else
      LobbyDisplayLogic.FreshMPWearingEquipmentsAndWeapons()
    end
  else
    LobbyDisplayLogic.FreshSOLWearingEquipmentsAndWeapons()
  end
end

-- Original source @ViewSwitchLogic.lua, lines 333-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView_RefreshRoleFashion]
ViewSwitchLogic.OnSwitchView_RefreshRoleFashion = function()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local displayWeaponAndEquipmentsViewList = {
    UIName2ID.HeroMainPanel
  }
  local bEnable = table.contains(displayWeaponAndEquipmentsViewList, curViewId)
  Module.LobbyDisplay.Field:SetEmptyBodyFlag(bEnable)
  if bEnable then
    LobbyDisplayLogic.ClearWearingEquipmentsAndWeapons()
  end
  return bEnable
end

-- Original source @ViewSwitchLogic.lua, lines 349-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView_Range]
ViewSwitchLogic.OnSwitchView_Range = function()
  local bEnable = Server.IrisSafeHouseServer.bIsInRange
  if bEnable then
    local bShowRangeTarget = Module.Range:IsShowRangeTargetAvatar()
    local targetAvatarId = 0
    local targetSlotGroup = ESlotGroup.Player
    local weaponShowTypeList = {}
    if bShowRangeTarget then
      targetAvatarId = Module.Range.Config.RangeTargetAvatarId
      targetSlotGroup = Module.Range.Config.RangeReferenceRTSlotGroup
      weaponShowTypeList = {}
    else
      targetAvatarId = tostring(Module.Hero:GetCurShowHeroFashionSuitId())
      if Server.IrisSafeHouseServer.bRangeSOLMode then
        targetSlotGroup = Module.Range:GetRangeSlotGroup()
        weaponShowTypeList = {
          ESlotType.MainWeaponLeft,
          ESlotType.MainWeaponRight,
          ESlotType.Pistrol
        }
      else
        targetSlotGroup = Module.Range.Config.RangeReferenceMPSlotGroup
        weaponShowTypeList = {
          ESlotType.MP_MainWeapon,
          ESlotType.MP_SecondaryWeapon
        }
      end
    end
    LobbyDisplayLogic.SetCharacterAvatar(targetAvatarId)
    LobbyDisplayLogic.ClearPlayerAllEquipments()
    LobbyDisplayLogic.ClearPlayerAllWeapons()
    local helmetSlot = Server.InventoryServer:GetSlot(ESlotType.Helmet, targetSlotGroup)
    local helmetItem = helmetSlot:GetEquipItem()
    local breastPlateSlot = Server.InventoryServer:GetSlot(ESlotType.BreastPlate, targetSlotGroup)
    local breastPlateItem = breastPlateSlot:GetEquipItem()
    if helmetItem then
      LobbyDisplayLogic.TryOnEquipment(helmetItem)
    end
    if breastPlateItem then
      LobbyDisplayLogic.TryOnEquipment(breastPlateItem)
    end
    local firstMainWeapon
    for _, slotType in ipairs(weaponShowTypeList) do
      local slot = Server.InventoryServer:GetSlot(slotType, targetSlotGroup)
      local weaponItem = slot:GetEquipItem()
      if weaponItem then
        firstMainWeapon = weaponItem
        break
      end
    end
    Facade.HallSceneManager:GetSceneCharacterAvatarBySubstage(ESubStage.HallMain, "UnequipWeapon")
    if firstMainWeapon then
      local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(firstMainWeapon.rawPropInfo)
      LobbyDisplayLogic._PlayerCharacterEquipWeapon(weaponDesc)
    else
    end
    local character = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "GetHallCharacter")
    Module.LobbyDisplay:CreateViewSwitchCharacterSetupDelegate(character, firstMainWeapon)
    Module.LobbyDisplay:CreateHallCharacterDestroyDelegate(character)
  end
  return bEnable
end

-- Original source @ViewSwitchLogic.lua, lines 421-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView_ItemVisibility]
ViewSwitchLogic.OnSwitchView_ItemVisibility = function()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local itemVisibilityViewList = {
    UIName2ID.AssemblyMainPanel,
    UIName2ID.AssemblyHDMainPanel,
    UIName2ID.AssemblyPresetMainPanel,
    UIName2ID.AssemblyHDPresetMainPanel,
    UIName2ID.BattleFieldPresetPanel,
    UIName2ID.BattleFieldPresetPanelHD,
    UIName2ID.BattlefieldEntryMainPanel,
    UIName2ID.HeroMainPanel
  }
  local bEnable = table.contains(itemVisibilityViewList, curViewId)
  if bEnable then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ResetDisplayItem")
  end
end

-- Original source @ViewSwitchLogic.lua, lines 440-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView_WeaponVisibility]
ViewSwitchLogic.OnSwitchView_WeaponVisibility = function()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local weaponVisibilityViewList = {
    UIName2ID.AssemblyMainPanel,
    UIName2ID.AssemblyHDMainPanel,
    UIName2ID.AssemblyPresetMainPanel,
    UIName2ID.AssemblyHDPresetMainPanel,
    UIName2ID.BattleFieldPresetPanel,
    UIName2ID.BattleFieldPresetPanelHD,
    UIName2ID.BattlefieldEntryMainPanel,
    UIName2ID.HeroMainPanel
  }
  local bEnable = table.contains(weaponVisibilityViewList, curViewId)
  if bEnable then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "ResetDisplayWeapon")
  end
end

-- Original source @ViewSwitchLogic.lua, lines 459-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.ViewSwitchLogic][string:OnSwitchView_CharacterVisibility]
ViewSwitchLogic.OnSwitchView_CharacterVisibility = function()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local characterVisibilityViewList = {
    UIName2ID.AssemblyPresetMainPanel
  }
  local bEnable = table.contains(characterVisibilityViewList, curViewId)
  local HallCharacter = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "GetHallCharacter")
  if HallCharacter then
    HallCharacter:SetActorHiddenInGame(bEnable)
  end
end

return ViewSwitchLogic
