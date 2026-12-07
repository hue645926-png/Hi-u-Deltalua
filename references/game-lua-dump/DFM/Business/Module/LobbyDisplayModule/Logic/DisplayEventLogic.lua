-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic
-- Debug sources: @DisplayEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplayEventLogic = {}

-- Original source @DisplayEventLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:AddLobbyStageListeners]
DisplayEventLogic.AddLobbyStageListeners = function()
  Facade.UIManager.Events.evtStackUIChanged:AddListener(DisplayEventLogic.OnStackViewChanged_Stage)
end

-- Original source @DisplayEventLogic.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:RemoveLobbyStageListeners]
DisplayEventLogic.RemoveLobbyStageListeners = function()
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(DisplayEventLogic.OnStackViewChanged_Stage)
end

-- Original source @DisplayEventLogic.lua, lines 27-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnStackViewChanged_Stage]
DisplayEventLogic.OnStackViewChanged_Stage = function()
end

-- Original source @DisplayEventLogic.lua, lines 33-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:InitAndAddDisplayListeners]
DisplayEventLogic.InitAndAddDisplayListeners = function()
  loginfo("[ ArmedForce MP ]------------------------DisplayEventLogic.InitAndAddDisplayListeners()")
  local displayCtrl = AHallMainDisplayCtrl.Get(GetGameInstance())
  if not displayCtrl then
    return
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", EHallMainDisplayType.None)
  Facade.HallSceneManager:CallSceneCharacterCtrlFunctionBySubstage(ESubStage.HallMain, "SpawnPlayerCharacter")
  DisplayEventLogic.InitPlayerDisplay()
  DisplayEventLogic.InitPreparationCutScene()
  DisplayEventLogic.AddDisplayListeners()
end

-- Original source @DisplayEventLogic.lua, lines 48-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:InitPlayerDisplay]
DisplayEventLogic.InitPlayerDisplay = function()
  logwarning("[ ArmedForce MP ]------------------------DisplayEventLogic.InitPlayerDisplay")
  if LobbyDisplayLogic.IsEnableChangeAvatar() then
    Facade.HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage(ESubStage.HallMain, "ResetAppearance")
  end
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  if curShowHeroId == nil or curShowHeroId == "" then
    LobbyDisplayLogic.ResetToCurGroupHero()
  end
  ViewSwitchLogic.OnSwitchView()
end

-- Original source @DisplayEventLogic.lua, lines 62-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:InitPreparationCutScene]
DisplayEventLogic.InitPreparationCutScene = function()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local preparationCutSceneViewList = {}
  local bEnable = table.contains(preparationCutSceneViewList, curViewId)
  if bEnable then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "StartHallIdleCameraSequence")
  end
end

-- Original source @DisplayEventLogic.lua, lines 76-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:AddDisplayListeners]
DisplayEventLogic.AddDisplayListeners = function()
  local scavSvr = Server.ScavServer
  local gameModeSvr = Server.GameModeServer
  local teamSvr = Server.TeamServer
  Server.InventoryServer.Events.evtItemMove:AddListener(DisplayEventLogic.OnInventoryChanged)
  Server.InventoryServer.Events.evtInventoryFetchFinished:AddListener(DisplayEventLogic.InitPlayerDisplay)
  Server.ArmedForceServer.Events.evtMPPresetFetchInited:AddListener(DisplayEventLogic.InitPlayerDisplay)
  scavSvr.Events.evtScavCharacterUpdated:AddListener(DisplayEventLogic.InitPlayerDisplay)
  Module.Hero.Config.Events.evtSelectHeroIdForShowChanged:AddListener(DisplayEventLogic._OnSelectHeroIdForShowChanged)
  Module.Settlement.Config.Events.evtSettlementDelayShowTeam:AddListener(DisplayEventLogic._OnSettlementDelayShowTeam)
  teamSvr.Events.evtTeammateDisplayChanged:AddListener(DisplayEventLogic.OnTeammateDisplayChanged)
  teamSvr.Events.evtTeammateEquipChange:AddListener(DisplayEventLogic.OnTeammateEquipChange)
  gameModeSvr.Events.evtMatchIDUpdated:AddListener(DisplayEventLogic.OnMatchIDUpdated)
  Module.ArmedForce.Config.evtOutfitSelectionCellClicked:AddListener(DisplayEventLogic.OnOutfitSelectionCellClicked)
  Module.ArmedForce.Config.evtOutfitLayerUpdated:AddListener(DisplayEventLogic.OnOutfitLayerUpdated)
  Module.Settlement.Config.Events.evtSettlementStart:AddListener(DisplayEventLogic.OnSettlementStart)
  Module.Settlement.Config.Events.evtSettlementEnd:AddListener(DisplayEventLogic.OnSettlementEnd)
  Facade.UIManager.Events.evtStackUIChanged:AddListener(DisplayEventLogic.OnStackViewChanged_View)
  Server.InventoryServer.Events.evtMPEquipedItemsChanged:AddListener(DisplayEventLogic.OnMPEquipedItemsChanged)
  Server.ArmedForceServer.Events.evtMPPresetPageItemChanged:AddListener(DisplayEventLogic.OnMPPresetPageChanged)
  Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged:AddListener(DisplayEventLogic.OnCurSlotGroupIdChanged)
  Module.Team.Config.evtIsInTeamChanged:AddListener(DisplayEventLogic.OnTeamInfosUpdated)
  Module.Team.Config.evtSeatInfoChanged:AddListener(DisplayEventLogic.OnTeamInfosUpdated)
  Server.ArmedForceServer.Events.evtSOLHeroTmpChanged:AddListener(DisplayEventLogic.OnSOLHeroTmpChanged)
  Module.ArmedForce.Config.evtPresetFitSampleItemFinished:AddListener(DisplayEventLogic.OnPresetFitSampleItemFinished)
  Module.Range.Config.evtSyncRangeTargetAppearance:AddListener(DisplayEventLogic.OnSyncRangeTargetAppearance)
  Server.SettlementServer.Events.evtInventoryCollectionFetchFinished:AddListener(DisplayEventLogic.OnInventoryCollectionFetchFinished)
end

-- Original source @DisplayEventLogic.lua, lines 121-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:RemoveDisplayListeners]
DisplayEventLogic.RemoveDisplayListeners = function()
  local scavSvr = Server.ScavServer
  local gameModeSvr = Server.GameModeServer
  local teamSvr = Server.TeamServer
  Server.InventoryServer.Events.evtItemMove:RemoveListener(DisplayEventLogic.OnInventoryChanged)
  Server.InventoryServer.Events.evtInventoryFetchFinished:RemoveListener(DisplayEventLogic.InitPlayerDisplay)
  Server.ArmedForceServer.Events.evtMPPresetFetchInited:RemoveListener(DisplayEventLogic.InitPlayerDisplay)
  scavSvr.Events.evtScavCharacterUpdated:RemoveListener(DisplayEventLogic.InitPlayerDisplay)
  Module.Hero.Config.Events.evtSelectHeroIdForShowChanged:RemoveListener(DisplayEventLogic._OnSelectHeroIdForShowChanged)
  Module.Settlement.Config.Events.evtSettlementDelayShowTeam:RemoveListener(DisplayEventLogic._OnSettlementDelayShowTeam)
  teamSvr.Events.evtTeammateDisplayChanged:RemoveListener(DisplayEventLogic.OnTeammateDisplayChanged)
  teamSvr.Events.evtTeammateEquipChange:RemoveListener(DisplayEventLogic.OnTeammateEquipChange)
  gameModeSvr.Events.evtMatchIDUpdated:RemoveListener(DisplayEventLogic.OnMatchIDUpdated)
  Module.ArmedForce.Config.evtOutfitSelectionCellClicked:RemoveListener(DisplayEventLogic.OnOutfitSelectionCellClicked)
  Module.ArmedForce.Config.evtOutfitLayerUpdated:RemoveListener(DisplayEventLogic.OnOutfitLayerUpdated)
  Module.Settlement.Config.Events.evtSettlementStart:RemoveListener(DisplayEventLogic.OnSettlementStart)
  Module.Settlement.Config.Events.evtSettlementEnd:RemoveListener(DisplayEventLogic.OnSettlementEnd)
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(DisplayEventLogic.OnStackViewChanged_View)
  Server.InventoryServer.Events.evtMPEquipedItemsChanged:RemoveListener(DisplayEventLogic.OnMPEquipedItemsChanged)
  Server.ArmedForceServer.Events.evtMPPresetPageItemChanged:RemoveListener(DisplayEventLogic.OnMPPresetPageChanged)
  Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged:RemoveListener(DisplayEventLogic.OnCurSlotGroupIdChanged)
  Module.Team.Config.evtIsInTeamChanged:RemoveListener(DisplayEventLogic.OnTeamInfosUpdated)
  Module.Team.Config.evtSeatInfoChanged:RemoveListener(DisplayEventLogic.OnTeamInfosUpdated)
  Server.ArmedForceServer.Events.evtSOLHeroTmpChanged:RemoveListener(DisplayEventLogic.OnSOLHeroTmpChanged)
  Module.ArmedForce.Config.evtPresetFitSampleItemFinished:RemoveListener(DisplayEventLogic.OnPresetFitSampleItemFinished)
  Module.Range.Config.evtSyncRangeTargetAppearance:RemoveListener(DisplayEventLogic.OnSyncRangeTargetAppearance)
  Server.SettlementServer.Events.evtInventoryCollectionFetchFinished:RemoveListener(DisplayEventLogic.OnInventoryCollectionFetchFinished)
end

-- Original source @DisplayEventLogic.lua, lines 165-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnInventoryChanged]
DisplayEventLogic.OnInventoryChanged = function(moveItemInfo)
  LobbyDisplayLogic.RefreshEquipmentByItemMoveInfo(moveItemInfo)
  LobbyDisplayLogic.RefreshWeaponByItemMoveInfo(moveItemInfo)
  LobbyDisplayLogic.RefreshHeroByItemMoveInfo(moveItemInfo)
end

-- Original source @DisplayEventLogic.lua, lines 171-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:_OnSelectHeroIdForShowChanged]
DisplayEventLogic.OnSelectHeroIdForShowChanged = function(heroId, heroFashionSuitId)
  heroId = setdefault(heroId, 0)
  heroFashionSuitId = setdefault(heroFashionSuitId, 0)
  local avatarId = heroId
  if Module.LobbyDisplay:IsEnableChatarcterSuitAvatarView() and heroFashionSuitId ~= 0 then
    avatarId = heroFashionSuitId
  end
  LobbyDisplayLogic.SetCharacterAvatar(tostring(avatarId))
end

-- Original source @DisplayEventLogic.lua, lines 182-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:_OnSettlementDelayShowTeam]
DisplayEventLogic.OnSettlementDelayShowTeam = function(time, hallDisplayType)
  if Module.LobbyDisplay.Field:IsShowTeam() then
    Timer.DelayCall(time, function()
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", hallDisplayType)
    end)
  end
end

-- Original source @DisplayEventLogic.lua, lines 190-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnTeammateDisplayChanged]
DisplayEventLogic.OnTeammateDisplayChanged = function(memberInfo, type)
  if type == EDisplayChangeType.Spawn then
  else
    if type == EDisplayChangeType.Distroy then
    else
    end
  end
end

-- Original source @DisplayEventLogic.lua, lines 197-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnTeammateEquipChange]
DisplayEventLogic.OnTeammateEquipChange = function(memberInfo)
  LobbyDisplayLogic.RefreshTeammateEquipment(memberInfo)
  LobbyDisplayLogic.RefreshTeammateWeapon(memberInfo)
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local teammateEquipChangeViewList = {
    UIName2ID.PreparationView,
    UIName2ID.PreparationSafeHouseView,
    UIName2ID.TeamSystemMain,
    UIName2ID.BattlefieldEntryMainPanel
  }
  local bEnable = not table.contains(teammateEquipChangeViewList, curViewId)
  Facade.HallSceneManager:CallCharacterAvatarFunctionUseSlotBySubstage(ESubStage.HallMain, memberInfo.Slot, "SetActorHiddenInGame", bEnable)
end

-- Original source @DisplayEventLogic.lua, lines 218-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnMatchIDUpdated]
DisplayEventLogic.OnMatchIDUpdated = function(matchID, updatedGameModePart, newPartValue)
  local gameModeSvr = Server.GameModeServer
  local bNeedToUpdate, newSlotGroupId
  local oldSlotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if updatedGameModePart == EGameModeElemType.MainModeType then
    bNeedToUpdate = true
    if gameModeSvr:IsSOL() and gameModeSvr:SubIsSCAV() then
      newSlotGroupId = ESlotGroup.Scav
    else
      newSlotGroupId = ESlotGroup.Player
    end
  end
  if updatedGameModePart == EGameModeElemType.SubModeType then
    if gameModeSvr:IsSOL() then
      bNeedToUpdate = true
      if gameModeSvr:SubIsSCAV() then
        newSlotGroupId = ESlotGroup.Scav
      else
        newSlotGroupId = ESlotGroup.Player
      end
    else
      newSlotGroupId = ESlotGroup.Player
      bNeedToUpdate = false
    end
  end
  loginfo("DisplayEventLogic.OnMatchIDUpdated", newSlotGroupId)
  if bNeedToUpdate and newSlotGroupId and newSlotGroupId ~= oldSlotGroupId then
    DisplayEventLogic.InitPlayerDisplay()
  end
end

-- Original source @DisplayEventLogic.lua, lines 252-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnOutfitSelectionCellClicked]
DisplayEventLogic.OnOutfitSelectionCellClicked = function(item, inSlotType)
  if item then
    local itemMainType = item.itemMainType
    local itemFormItemMainTypeList = {
      EItemType.Medicine,
      EItemType.ThrowWeapon,
      EItemType.GadgetItem,
      EItemType.SkillItem,
      EItemType.Bullet
    }
    local weaponFormItemMainTypeList = {
      EItemType.Receiver,
      EItemType.WeaponSkin,
      EItemType.Weapon
    }
    local bEnableBeItem = table.contains(itemFormItemMainTypeList, itemMainType)
    local bEnableBeWeapon = table.contains(weaponFormItemMainTypeList, itemMainType)
    local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.HallMain)
    if isvalid(ctrl) and ctrl.WeaponDisplayComponent and ctrl.WeaponDisplayComponent then
      ctrl.WeaponDisplayComponent:SetCurWeaponDisplayType("")
    end
    loginfo("DisplayEventLogic.OnOutfitSelectionCellClicked SetDisplayWeapon name=" .. item.name)
    if inSlotType == ESlotType.MP_ArmedForceTDMProp then
      local bIsBasePos = false
      local WeaponFeature = item:GetFeature(EFeatureType.Weapon)
      if WeaponFeature and WeaponFeature:IsMeleeWeapon() then
        bIsBasePos = true
      end
      local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(item.rawPropInfo)
      if not weaponDesc then
        logerror("DisplayEventLogic.OnOutfitSelectionCellClicked  weaponDesc is nil! item id=" .. item.id)
        return
      end
      local bUseBowSpawnPoint = table.contains(Module.LobbyDisplay.Config.BowWeaponSet, item.id)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetUseBowWeapon", bUseBowSpawnPoint)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayWeapon", weaponDesc, bIsBasePos)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "RefreshDisplayTargetActor")
      return
    end
    if bEnableBeItem then
      loginfo("DisplayEventLogic.OnOutfitSelectionCellClicked SetDisplayItem name=" .. item.name)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayItem", tostring(item.id))
    elseif bEnableBeWeapon then
      loginfo("DisplayEventLogic.OnOutfitSelectionCellClicked SetDisplayWeapon name=" .. item.name)
      local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(item.rawPropInfo)
      if not weaponDesc then
        logerror("DisplayEventLogic.OnOutfitSelectionCellClicked  weaponDesc is nil! item id=" .. item.id)
        return
      end
      local bIsBasePos = false
      local WeaponFeature = item:GetFeature(EFeatureType.Weapon)
      if WeaponFeature and WeaponFeature:IsMeleeWeapon() then
        bIsBasePos = true
      end
      local AbilityItemTableCfg = Facade.TableManager:GetTable("AbilityItem")
      if AbilityItemTableCfg[item.id] then
        bIsBasePos = false
      end
      local bUseBowSpawnPoint = table.contains(Module.LobbyDisplay.Config.BowWeaponSet, item.id)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetUseBowWeapon", bUseBowSpawnPoint)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayWeapon", weaponDesc, bIsBasePos)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "RefreshDisplayTargetActor")
    else
      loginfo("DisplayEventLogic.OnOutfitSelectionCellClicked TryOnEquipment name=" .. item.name)
      LobbyDisplayLogic.TryOnEquipment(item)
    end
  else
    logerror("DisplayEventLogic.OnOutfitSelectionCellClicked item is nil!")
  end
end

-- Original source @DisplayEventLogic.lua, lines 340-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnSyncRangeTargetAppearance]
DisplayEventLogic.OnSyncRangeTargetAppearance = function()
  LobbyDisplayLogic.SetCharacterAvatar(Module.Range.Config.RangeTargetAvatarId)
  LobbyDisplayLogic.ClearPlayerAllEquipments()
  LobbyDisplayLogic.ClearPlayerAllWeapons()
  local helmetSlot = Server.InventoryServer:GetSlot(ESlotType.Helmet, Module.Range.Config.RangeReferenceRTSlotGroup)
  local helmetItem = helmetSlot:GetEquipItem()
  local breastPlateSlot = Server.InventoryServer:GetSlot(ESlotType.BreastPlate, Module.Range.Config.RangeReferenceRTSlotGroup)
  local breastPlateItem = breastPlateSlot:GetEquipItem()
  if helmetItem then
    LobbyDisplayLogic.TryOnEquipment(helmetItem)
  end
  if breastPlateItem then
    LobbyDisplayLogic.TryOnEquipment(breastPlateItem)
  end
end

-- Original source @DisplayEventLogic.lua, lines 358-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnOutfitLayerUpdated]
DisplayEventLogic.OnOutfitLayerUpdated = function()
  local curViewId = ViewSwitchLogic.GetCurrentViewIDCompatibly()
  local outfitLayerUpdatedViewList = {
    UIName2ID.AssemblyMainPanel,
    UIName2ID.AssemblyHDMainPanel,
    UIName2ID.AssemblyPresetMainPanel,
    UIName2ID.AssemblyHDPresetMainPanel
  }
  local bEnable = table.contains(outfitLayerUpdatedViewList, curViewId)
  if bEnable then
    LobbyDisplayLogic.FreshSOLWearingEquipmentsAndWeapons()
    LobbyDisplayLogic.ResetCharacterRotation()
  end
end

-- Original source @DisplayEventLogic.lua, lines 374-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnSettlementStart]
DisplayEventLogic.OnSettlementStart = function()
  Module.LobbyDisplay.Field:SetOperateState(false)
end

-- Original source @DisplayEventLogic.lua, lines 379-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnSettlementEnd]
DisplayEventLogic.OnSettlementEnd = function()
  Module.LobbyDisplay.Field:SetOperateState(true)
end

-- Original source @DisplayEventLogic.lua, lines 388-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnMPEquipedItemsChanged]
DisplayEventLogic.OnMPEquipedItemsChanged = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    LobbyDisplayLogic.FreshMPWearingEquipmentsAndWeapons()
    LobbyDisplayLogic.ResetCharacterRotation()
  end
end

-- Original source @DisplayEventLogic.lua, lines 396-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:_OnMPCurTempPageIdxChanged]
DisplayEventLogic.OnMPCurTempPageIdxChanged = function(curSelectedPageIdx)
end

-- Original source @DisplayEventLogic.lua, lines 401-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnMPPresetPageChanged]
DisplayEventLogic.OnMPPresetPageChanged = function(curChangedExpertBagId, armId)
  local armId, curChangedPageIdx, expertId = Server.ArmedForceServer:DecMPBagId(curChangedExpertBagId)
  local curSelectedPageIdx = Server.ArmedForceServer:GetMPCurTempPageIdx()
  local curArmId = Server.ArmedForceServer:GetMPArmedForceId()
  if curSelectedPageIdx == curChangedPageIdx and armId == curArmId then
    LobbyDisplayLogic.TryOnMPPresetByArmId(curArmId)
    LobbyDisplayLogic.ResetCharacterRotation()
  end
end

-- Original source @DisplayEventLogic.lua, lines 411-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnCurSlotGroupIdChanged]
DisplayEventLogic.OnCurSlotGroupIdChanged = function(slotGroupId)
  if slotGroupId == ESlotGroup.MPApply then
    LobbyDisplayLogic.FreshMPWearingEquipmentsAndWeapons(true)
  else
    local bDisplayEquipment = Module.LobbyDisplay:GetCharacterDisplayEquipment()
    if bDisplayEquipment then
      LobbyDisplayLogic.FreshSOLWearingEquipmentsAndWeapons()
    end
  end
  LobbyDisplayLogic.ResetCharacterRotation()
end

-- Original source @DisplayEventLogic.lua, lines 444-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnSOLHeroTmpChanged]
DisplayEventLogic.OnSOLHeroTmpChanged = function(avatarId)
  LobbyDisplayLogic.SetCharacterAvatar(avatarId)
end

-- Original source @DisplayEventLogic.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnPresetFitSampleItemFinished]
DisplayEventLogic.OnPresetFitSampleItemFinished = function()
  ViewSwitchLogic.OnSwitchView()
end

-- Original source @DisplayEventLogic.lua, lines 452-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.Logic.DisplayEventLogic][string:OnInventoryCollectionFetchFinished]
DisplayEventLogic.OnInventoryCollectionFetchFinished = function()
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  if gameFlowType == EGameFlowStageType.Lobby then
    LobbyDisplayLogic.SetMainFlowSetCharacterInfo(EMainFlowCtrlType.MainFlowCtrl_MP)
  end
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    LobbyDisplayLogic.SetMainFlowSetCharacterInfo(EMainFlowCtrlType.MainFlowCtrl_SOL)
  end
end

return DisplayEventLogic
