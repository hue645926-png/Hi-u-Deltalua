-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic
-- Debug sources: @CollectionRoom1PLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoom1PLogic = {}

-- Original source @CollectionRoom1PLogic.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic].<metatable>[string:__index]
CollectionRoom1PLogic.index = function(tbl, k)
  local source = require("DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic")
  return source[k]
end

-- Original source @CollectionRoom1PLogic.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_OnStateChange_1P].<upvalue:getField>
CollectionRoom1PLogic.OnStateChange_1P = function()
  return Module.CollectionRoom.Field
end

-- Original source @CollectionRoom1PLogic.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_1PLogicBindEvents]
CollectionRoom1PLogic.recovered_function = function()
  Server.LootingServer.Events.evtLootingItemMove:AddListener(CollectionRoomLogic._OnLootingItemMove)
end

-- Original source @CollectionRoom1PLogic.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_1PLogicUnBindEvents]
CollectionRoom1PLogic.recovered_function__L58_60 = function()
  Server.LootingServer.Events.evtLootingItemMove:RemoveListener(CollectionRoomLogic._OnLootingItemMove)
end

-- Original source @CollectionRoom1PLogic.lua, lines 62-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_OnStateChange_1P]
CollectionRoom1PLogic.OnStateChange_1P__L62_101 = function(stateChanged, stateArray)
  local inSubStageChange, inSceneChange, showMainPanelChange = table.unpack(stateChanged)
  local bInSubStage, bInScene, bShowMainPanel = table.unpack(stateArray)
  if inSceneChange then
    CollectionRoomLogic._SetIsInCollectionRoom(bInScene)
    CollectionRoomLogic._SetController(bInScene)
    CollectionRoomLogic._InitEquipmentAndWeapon(bInScene)
    if bInScene then
      Lobby3DMapTool.MarkEnterCollectionRoom()
      CollectionRoomLogic.ProcessCommercializationAsset(true)
    else
      ItemOperaTool.RemoveUseCharacterBusiness(ItemOperaTool.SafeHouseBusiness.CollectionRoom)
      if CollectionRoomLogic.IsNeedToClearMemory() then
        CollectionRoomLogic.ProcessCommercializationAsset(false)
      end
      getField():SetPlayerCurrentFloor()
    end
  end
  if inSubStageChange or inSceneChange then
    CollectionRoomLogic._SetCharacter(bInSubStage and bInScene)
  end
  if inSceneChange or showMainPanelChange then
    local bEnterSceneNotPanel = bInScene and not bShowMainPanel
    if bEnterSceneNotPanel then
      if not CollectionRoomLogic.IsInWeaponCollectionRoomRangeMode() then
        CollectionRoomLogic.EnterWeaponCollectionRoomRangeMode()
      end
    elseif CollectionRoomLogic.IsInWeaponCollectionRoomRangeMode() then
      CollectionRoomLogic.LeaveWeaponCollectionRoomRangeMode()
    end
  end
  if inSubStageChange or inSceneChange or showMainPanelChange then
    local bEnterSceneNotPanel = bInSubStage and bInScene and not bShowMainPanel
    CollectionRoomLogic._SetHUDState(bEnterSceneNotPanel)
    Module.Looting:BindEvents(bEnterSceneNotPanel)
    CollectionRoomLogic._ReportTGPA(bEnterSceneNotPanel)
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 103-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_SetIsInCollectionRoom]
CollectionRoom1PLogic.SetIsInCollectionRoom = function(bIsInCollectionRoom)
  bIsInCollectionRoom = setdefault(bIsInCollectionRoom, false)
  loginfo("CollectionRoomLogic._SetIsInCollectionRoom", bIsInCollectionRoom)
  ItemOperaTool.SetIsInCollectionRoom(bIsInCollectionRoom)
  local dfmCharacter = Facade.GameFlowManager:GetCharacter()
  if isvalid(dfmCharacter) and isvalid(dfmCharacter.Blackboard) then
    dfmCharacter.Blackboard:SetIsInCollectionRoom(bIsInCollectionRoom)
    dfmCharacter.Blackboard:BroadcastCollectionRoomStateChanged(bIsInCollectionRoom)
  end
  local playerState = Facade.GameFlowManager:GetPlayerState()
  if isvalid(playerState) and isvalid(playerState.MapInfoComp) then
    playerState.MapInfoComp.GetIsWishItemDelegate:Clear()
    if bIsInCollectionRoom then
      playerState.MapInfoComp.GetIsWishItemDelegate:Bind(CollectionRoomLogic.IsWishItem)
    end
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_ReportTGPA]
CollectionRoom1PLogic.ReportTGPA = function(bEnterCollectionRoom)
  local targetState = bEnterCollectionRoom and DFMGameDataKeyForStoryState.CommonGame or DFMGameDataKeyForStoryState.Lobby
  UDFMGameGPM.UpdateGameInfo(targetState)
end

-- Original source @CollectionRoom1PLogic.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:IsWishItem]
CollectionRoom1PLogic.IsWishItem = function(itemId)
  return Server.InventoryServer:CheckItemMarked(itemId)
end

-- Original source @CollectionRoom1PLogic.lua, lines 130-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_SetHUDState]
CollectionRoom1PLogic.SetHUDState = function(bEnterCollectionRoom)
  bEnterCollectionRoom = setdefault(bEnterCollectionRoom, false)
  if bEnterCollectionRoom then
    Facade.GameFlowManager:RemoveHUDState("GHS_GlobalHideAllHUD", false, true)
    Facade.GameFlowManager:AddHUDState("GHS_CollectionRoom", nil, true)
  else
    Facade.GameFlowManager:AddHUDState("GHS_GlobalHideAllHUD", nil, true)
    Facade.GameFlowManager:RemoveHUDState("GHS_CollectionRoom", false, true)
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 142-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:ProcessCommercializationAsset]
CollectionRoom1PLogic.ProcessCommercializationAsset = function(bLoad)
  loginfo("CollectionRoomLogic.ProcessCommercializationAsset", bLoad)
  local UCommercializationSubsystem = import("CommercializationSubsystem")
  local CommercializationSubsystem = UCommercializationSubsystem.Get(GetWorld())
  if CommercializationSubsystem then
    if bLoad then
      logwarning("CommercializationSubsystem LoadAssets")
      CommercializationSubsystem:LoadAssets()
    else
      logwarning("CommercializationSubsystem UnloadAssets")
      CommercializationSubsystem:UnloadAssets()
    end
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 158-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:GetCollectionRoomDefaultLoc]
CollectionRoom1PLogic.GetCollectionRoomDefaultLoc = function()
  local absLoc = FVector.ZeroVector
  local outActors
  outActors = UGameplayStatics.GetAllActorsWithTag(GetWorld(), "CollectionRoomFocus", outActors)
  if outActors:Num() == 1 then
    local startPoint = outActors:Get(0)
    local loc = startPoint:K2_GetActorLocation()
    absLoc = UGameplayStatics.RebaseLocalOriginOntoZero(GetWorld(), loc)
    local rebasingOriginLoc = UGameplayStatics.GetWorldOriginLocation(GetWorld())
    loginfo("CollectionRoomLogic.GetCollectionRoomDefaultLoc EnableMultiplayerWorldOriginRebasing=", UHardwareParamHelper.GetConsoleVariableRefIntValue("p.EnableMultiplayerWorldOriginRebasing"))
    loginfo("CollectionRoomLogic.GetCollectionRoomDefaultLoc GetWorld()=", GetWorld())
    loginfo("CollectionRoomLogic.GetCollectionRoomDefaultLoc loc=", tostring(loc))
    loginfo("CollectionRoomLogic.GetCollectionRoomDefaultLoc absLoc=", tostring(absLoc))
    loginfo("CollectionRoomLogic.GetCollectionRoomDefaultLoc originLoc=", rebasingOriginLoc.X, rebasingOriginLoc.Y, rebasingOriginLoc.Z)
  end
  return absLoc
end

-- Original source @CollectionRoom1PLogic.lua, lines 177-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_SetCharacter]
CollectionRoom1PLogic.SetCharacter = function(bEnterCollectionRoom)
  local dfmCharacter = Facade.GameFlowManager:GetCharacter()
  if not isvalid(dfmCharacter) then
    return
  end
  local movementComp = dfmCharacter:GetComponentByClass(UCharacterMovementComponent)
  if movementComp then
    movementComp.Velocity = FVector.ZeroVector
    movementComp:SetDisablePlayerPerformMovement(not bEnterCollectionRoom, "CollectionRoomLogicSetCharacter")
  end
  dfmCharacter:SetActorHiddenInGame(not bEnterCollectionRoom)
  if bEnterCollectionRoom then
    CollectionRoomLogic._InitFashion()
    CollectionRoomLogic._InitCommertialRoulette()
    USafeHouseGameplayUtils.SetCharacterStaminaChangeRate(dfmCharacter, 0.001)
  else
    USafeHouseGameplayUtils.SetCharacterStaminaChangeRate(dfmCharacter, 1)
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 198-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_SetController]
CollectionRoom1PLogic.SetController = function(bEnterCollectionRoom)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(localCtrl) then
    return
  end
  if bEnterCollectionRoom then
    localCtrl:SetProcessInputComp(EProcessInputCompReason.EProcessInputReason_CollectionRoom, true)
    localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.CollectionRoom, false)
    local hud = ABaseHUD.GetHUD(GetWorld(), 0)
    if hud then
      local panel = hud:GetPanel("LocalPlayerInfo")
      if panel and panel[1] and panel[1].Reset then
        panel[1]:Reset()
      end
    end
  else
    localCtrl:PlayerStopRequest()
    localCtrl:SetProcessInputComp(EProcessInputCompReason.EProcessInputReason_CollectionRoom, false)
    localCtrl:SetSafeHouseHUDMode(ESafeHouseHUDMode.None, CollectionRoomLogic.IsNeedToClearMemory())
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 221-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:SetViewTargetToPawn]
CollectionRoom1PLogic.SetViewTargetToPawn = function()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(localCtrl) then
    return
  end
  localCtrl:GPSetViewTargetWithBlend(localCtrl:GetPawn(), false, true, 0, EViewTargetBlendFunction.VTBlend_Linear, 0, false)
end

-- Original source @CollectionRoom1PLogic.lua, lines 230-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitCommertialRoulette]
CollectionRoom1PLogic.InitCommertialRoulette = function()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  local dfmCharacter = localCtrl:GetPawn()
  if not isvalid(dfmCharacter) then
    return false
  end
  local heroIdStr = Server.HeroServer:GetCurUsedHeroId()
  local accessories = Server.HeroServer:GetAccessoriesInRoulette(heroIdStr)
  local commertialComp = dfmCharacter.DFCommercializationComponent
  local items = {}
  for _, accessory in pairs(accessories) do
    local item = accessory.item
    local propId = item.prop_id
    local slot = item.slot
    local commercializationItemInfo = FCommercializationItemInfo()
    commercializationItemInfo.HeroId = heroIdStr
    commercializationItemInfo.ItemId = propId
    commercializationItemInfo.Slot = slot
    table.insert(items, commercializationItemInfo)
  end
  commertialComp.CommercializationItems = items
  commertialComp:OnItemsUpdated()
  return true
end

-- Original source @CollectionRoom1PLogic.lua, lines 260-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitEquipment]
CollectionRoom1PLogic.InitEquipment = function(bEnterCollectionRoom)
  loginfo("CollectionRoomLogic._InitEquipment", bEnterCollectionRoom)
  local character = InGameController:Get():GetGPCharacter()
  if not isvalid(character) then
    logerror("CollectionRoomLogic._InitEquipment character is not valid")
    return
  end
  local equipCmp = UGameplayBlueprintHelper.FindComponentByClass(character, UCharacterEquipComponent)
  if not isvalid(equipCmp) then
    logerror("CollectionRoomLogic._InitEquipment equipCmp is not valid")
    return
  end
  for slotType, equipmentType in pairs(ESlotTypeToEEquipmentType) do
    equipCmp:DoServerUnequip(equipmentType)
    if not bEnterCollectionRoom then
      local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
      local item = slot and slot:GetEquipItem()
      if item then
        local equipInfo = FEquipmentInfo()
        equipInfo.ItemId = item.id
        equipCmp:DoServerEquip(equipmentType, equipInfo)
      end
    end
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 286-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitFashion]
CollectionRoom1PLogic.InitFashion = function()
  loginfo("CollectionRoomLogic._InitFashion")
  local character = InGameController:Get():GetGPCharacter()
  if not character then
    return
  end
  local CharacterFashionComponent = character.CharacterFashionComponent
  if not CharacterFashionComponent then
    return
  end
  local heroId = tonumber(Server.HeroServer:GetCurUsedHeroId()) or 88000000001
  local fashionAvatarId = Server.HeroServer:GetFashionSuitIdByHeroId(heroId)
  local bDisplayFashion = Server.HeroServer:GetFashionPriorByCategory(FashionPriorCategory.FashionSOLHouse) or false
  CharacterFashionComponent:UpdateUsingHeroFashionData(heroId, fashionAvatarId, bDisplayFashion, bDisplayFashion, bDisplayFashion)
  CharacterFashionComponent:UpdateUsingHeroFashionWatchData(heroId, Server.HeroServer:GetUsedWatchAccessory(fashionAvatarId))
  CharacterFashionComponent.currentCharacterHeroID = heroId
  CharacterFashionComponent:OnRep_CharacterAvatarID()
  local playerState = InGameController:Get():GetPlayerState()
  local playerName = Server.RoleInfoServer.nickName or "Default"
  playerState:SetPlayerName(playerName)
  playerState.HeroID = heroId
  local heroInfo = ItemConfigTool.GetHeroInfoById(heroId)
  if heroInfo then
    local armId = heroInfo.ArmedForceId
    character.Blackboard.CurrentArmdedForce = armId
    loginfo("CollectionRoomLogic._InitFashion", heroId, armId)
  else
    logwarning(string.format("CollectionRoomLogic._InitFashion failed, heroId(%d) not found", heroId))
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 323-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitEquipmentAndWeapon]
CollectionRoom1PLogic.InitEquipmentAndWeapon = function(bEnterCollectionRoom)
  local invMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
  if isvalid(invMgr) then
    invMgr:ClearAllInventory()
  end
  CollectionRoomLogic._InitWeapon(bEnterCollectionRoom)
  if bEnterCollectionRoom then
    Module.IrisSafeHouse:PreloadWeaponBlueprints("CollectionRoom")
    if isvalid(invMgr) then
      UDFMLootingSubSystem.Get(invMgr):SetSelfTickableTickType(1)
      local slot = Server.InventoryServer:GetSlot(ESlotType.MeleeWeapon)
      local meleeWeaponItem = slot and slot:GetEquipItem()
      local meleeWeaponItemId = meleeWeaponItem and meleeWeaponItem.id or 18100000002
      invMgr:OnEnterCollectionRoom(meleeWeaponItemId)
    end
    if not Module.Looting:GetMainPanelHandle() then
      Module.Looting:PreCreateUIs()
    end
  else
    Module.IrisSafeHouse:ReleaseWeaponBlueprints("CollectionRoom")
    if isvalid(invMgr) then
      invMgr:OnLeaveCollectionRoom()
    end
    Server.LootingServer:SetHasFetchedPlayerItems(false)
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 352-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitWeapon].<upvalue:fAddGid>
CollectionRoom1PLogic.InitWeapon = function(components)
  for _, component in ipairs(components) do
    if component.prop_data.gid == 0 then
      component.prop_data.gid = GetGid()
    end
    fAddGid(component.prop_data.components)
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 362-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitWeapon]
CollectionRoom1PLogic.InitWeapon__L362_402 = function(bEnterCollectionRoom)
  loginfo("CollectionRoomLogic._InitWeapon", bEnterCollectionRoom)
  local character = InGameController:Get():GetGPCharacter()
  if not isvalid(character) then
    logerror("CollectionRoomLogic._InitWeapon character is not valid")
    return
  end
  local weaponCmp = UGameplayBlueprintHelper.FindComponentByClass(character, UWeaponManagerComponent)
  if not isvalid(weaponCmp) then
    logerror("CollectionRoomLogic._InitWeapon weaponCmp is not valid")
    return
  end
  weaponCmp:RemoveAllWeapon(true)
  if not bEnterCollectionRoom then
    local switchToWeaponType
    for _, slotType in ipairs(WEAPON_SLOT_TYPES) do
      local targetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
      if targetSlot:IsWeaponSlot() then
        local weapon = targetSlot:GetEquipItem()
        if weapon then
          fAddGid(weapon.components)
          local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(weapon.rawPropInfo)
          if weaponCmp.BP_AddWeaponDesc then
            weaponCmp:BP_AddWeaponDesc(weaponDesc, 0, slotType)
          end
          if switchToWeaponType == nil then
            switchToWeaponType = slotType
          end
        end
      end
    end
    if switchToWeaponType then
      weaponCmp:CancelSwitchCurrentWeapon()
      weaponCmp:SwitchToWeapon(ESwitchWeaponContext.SafeHouse, switchToWeaponType, EWeaponSwitchType.Instant)
    end
  end
end

-- Original source @CollectionRoom1PLogic.lua, lines 424-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_OnLootingItemMove].<upvalue:_AddSingleWeaponToFireMode>.<upvalue:_BuildAllWeaponAmmoMapping>.<upvalue:_FindDefaultAmmoForWeapon>
CollectionRoom1PLogic.OnLootingItemMove = function(weaponItemId, weaponGid, rawPropInfo)
  local function _TryGetTopBulletAmmoId(propInfo)
    if not propInfo then
      return nil
    end
    local curShowBullet = WeaponAssemblyTool.GetCurShowWeaponBullet(propInfo)
    if curShowBullet and curShowBullet.id and curShowBullet.id > 0 then
      return curShowBullet.id
    end
    return nil
  end

  local topBulletAmmoId = _TryGetTopBulletAmmoId(rawPropInfo)
  if topBulletAmmoId then
    loginfo("_FindDefaultAmmoForWeapon: use top bullet from rawPropInfo, weaponId=", weaponItemId, "weaponGid=", weaponGid, "ammoId=", topBulletAmmoId)
    return topBulletAmmoId
  end
  if weaponGid and 0 < weaponGid and Server and Server.CollectionRoomServer and Server.CollectionRoomServer.GetPropInfoByItemGid then
    local serverPropInfo = Server.CollectionRoomServer:GetPropInfoByItemGid(weaponGid)
    topBulletAmmoId = _TryGetTopBulletAmmoId(serverPropInfo)
    if topBulletAmmoId then
      loginfo("_FindDefaultAmmoForWeapon: use top bullet from server cache, weaponId=", weaponItemId, "weaponGid=", weaponGid, "ammoId=", topBulletAmmoId)
      return topBulletAmmoId
    end
  end
  local ammoMgr = UAmmoDataManager.Get()
  if not ammoMgr then
    return -1
  end
  local ammoDataTable = Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
  if not ammoDataTable then
    return -1
  end
  local matchedAmmoList = {}
  for _, row in pairs(ammoDataTable) do
    local itemId = row.ItemId
    local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
    if itemSubType and 9 < itemSubType and ammoMgr:IsMatchWeapon(weaponItemId, itemId) and ItemConfigTool.GetItemConfigById(itemId) then
      table.insert(matchedAmmoList, itemId)
    end
  end
  table.sort(matchedAmmoList, function(lhs, rhs)
    local lConfig = ItemConfigTool.GetItemConfigById(lhs)
    local rConfig = ItemConfigTool.GetItemConfigById(rhs)
    if lConfig.Quality ~= rConfig.Quality then
      return lConfig.Quality < rConfig.Quality
    end
    return lhs < rhs
  end)
  if 0 < #matchedAmmoList then
    return matchedAmmoList[1]
  end
  return -1
end

-- Original source @CollectionRoom1PLogic.lua, lines 487-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_OnLootingItemMove].<upvalue:_AddSingleWeaponToFireMode>.<upvalue:_BuildAllWeaponAmmoMapping>
CollectionRoom1PLogic.OnLootingItemMove__L487_502 = function()
  local mapping = {}
  for _, slotType in ipairs(FIRE_MODE_WEAPON_SLOTS) do
    local targetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.CollectionRoom)
    if targetSlot and targetSlot:IsWeaponSlot() then
      local weapon = targetSlot:GetEquipItem()
      if weapon then
        local ammoId = _FindDefaultAmmoForWeapon(weapon.id, weapon.gid, weapon.rawPropInfo)
        if ammoId and 0 < ammoId then
          mapping[weapon.gid] = ammoId
        end
      end
    end
  end
  return mapping
end

-- Original source @CollectionRoom1PLogic.lua, lines 508-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_OnLootingItemMove].<upvalue:_AddSingleWeaponToFireMode>
CollectionRoom1PLogic.OnLootingItemMove__L508_557 = function(weapon, slotType, bSwitchTo)
  local character = InGameController:Get():GetGPCharacter()
  if not isvalid(character) then
    logerror("_AddSingleWeaponToFireMode character is not valid")
    return
  end
  local weaponCmp = UGameplayBlueprintHelper.FindComponentByClass(character, UWeaponManagerComponent)
  if not isvalid(weaponCmp) then
    logerror("_AddSingleWeaponToFireMode weaponCmp is not valid")
    return
  end
  USafeHouseRangeUtil.SetWeaponAction(character, true)
  local existingWeapon = weaponCmp:GetWeaponByPosition(slotType)
  if existingWeapon then
    weaponCmp:BP_RemoveWeapon(slotType)
  end
  fAddGid(weapon.components)
  local rawPropInfo = weapon.rawPropInfo
  local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(rawPropInfo)
  local gid = weapon.gid
  if gid == 0 then
    gid = GetGid()
  end
  if weaponCmp:BP_AddWeaponDesc(weaponDesc, gid, slotType) then
    local newWeapon = weaponCmp:GetWeaponByPosition(slotType)
    if newWeapon then
      newWeapon:SetAmmoConumeType(EWeaponConsumeAmmoType.RloadFreeAmmo)
      USafeHouseRangeUtil.SetupRangeWeapon(newWeapon)
    end
  end
  local weaponAmmoMapping = _BuildAllWeaponAmmoMapping()
  if next(weaponAmmoMapping) then
    local invMgr = InGameController:Get():GetGPCharacterInventoryMgr()
    USafeHouseRangeUtil.InitPlayerAmmo_SOL(invMgr, weaponCmp, weaponAmmoMapping, true)
  end
  if bSwitchTo then
    Timer.DelayCall(0.2, function()
      USafeHouseRangeUtil.SwitchToWeapon(character, slotType)
    end)
  end
  loginfo("_AddSingleWeaponToFireMode success, weaponId=", weapon.id, "gid=", gid, "slotType=", slotType, "bSwitchTo=", bSwitchTo)
end

-- Original source @CollectionRoom1PLogic.lua, lines 559-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:EnterWeaponCollectionRoomRangeMode]
CollectionRoom1PLogic.EnterWeaponCollectionRoomRangeMode = function()
  if CollectionRoomLogic._bInWeaponCollectionRoomRangeMode then
    logwarning("CollectionRoomLogic.EnterWeaponCollectionRoomRangeMode already in fire mode, leave first.")
    return
  end
  loginfo("CollectionRoomLogic.EnterWeaponCollectionRoomRangeMode")
  local character = InGameController:Get():GetGPCharacter()
  if not isvalid(character) then
    logerror("CollectionRoomLogic.EnterWeaponCollectionRoomRangeMode character is not valid")
    return
  end
  local gameState = InGameController:Get():GetGameState()
  gameState.DFMGamePlayerMode = EDFMGamePlayMode.GamePlayMode_SOL
  gameState:UpdateClientGameModeConfig(EDFMGamePlayMode.GamePlayMode_SOL, "CollectionRoomWeaponRack")
  local gameMode = UGameplayStatics.GetGameMode(GetWorld())
  gameMode.WeaponAmmoLogic = EWeaponAmmoLogicType.ItemAmmo
  USafeHouseRangeUtil.SetRangeDamageMode(GetWorld(), true)
  Server.IrisSafeHouseServer.bUnlimitedAmmo = true
  USafeHouseRangeUtil.SetWeaponAction(character, true)
  USafeHouseRangeUtil.SetAllowAimOn(character, true)
  local bb = character.Blackboard
  if bb then
    bb:SetIsInRange(true)
  end
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(localCtrl) then
    localCtrl:ChangeTouchControlMode(true)
    localCtrl:GPSetViewTargetWithBlend(localCtrl:GetPawn(), false, true, 0, EViewTargetBlendFunction.VTBlend_Linear, 0, false)
    localCtrl:SetProcessInputComp(EProcessInputCompReason.EProcessInputReason_Range, true)
  end
  USafeHouseRangeUtil.NotifyEnterRange(GetWorld(), true)
  character:SafeHouseEnterRange(true)
  CollectionRoomLogic._bInWeaponCollectionRoomRangeMode = true
  CollectionRoomLogic._currentFireModeSlotType = nil
  CollectionRoomLogic._createdWeaponSlotMap = {}
  loginfo("CollectionRoomLogic.EnterWeaponCollectionRoomRangeMode success")
end

-- Original source @CollectionRoom1PLogic.lua, lines 615-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:SwitchWeaponInFireMode]
CollectionRoom1PLogic.SwitchWeaponInFireMode = function(slotType)
  slotType = slotType or CollectionRoomLogic._currentFireModeSlotType or ESlotType.MainWeaponLeft
  loginfo("CollectionRoomLogic.SwitchWeaponInFireMode slotType=", slotType)
  local character = InGameController:Get():GetGPCharacter()
  if not isvalid(character) then
    logerror("CollectionRoomLogic.SwitchWeaponInFireMode character is not valid")
    return
  end
  USafeHouseRangeUtil.CancelWeaponZoom(character, true)
  Timer.DelayCall(0.2, function()
    USafeHouseRangeUtil.SwitchToWeapon(character, slotType)
  end)
  CollectionRoomLogic._currentFireModeSlotType = slotType
  loginfo("CollectionRoomLogic.SwitchWeaponInFireMode success, slotType=", slotType)
end

-- Original source @CollectionRoom1PLogic.lua, lines 637-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:LeaveWeaponCollectionRoomRangeMode]
CollectionRoom1PLogic.LeaveWeaponCollectionRoomRangeMode = function()
  if not CollectionRoomLogic._bInWeaponCollectionRoomRangeMode then
    logwarning("CollectionRoomLogic.LeaveWeaponCollectionRoomRangeMode not in fire mode")
    return
  end
  loginfo("CollectionRoomLogic.LeaveWeaponCollectionRoomRangeMode")
  local character = InGameController:Get():GetGPCharacter()
  local gameState = InGameController:Get():GetGameState()
  gameState.DFMGamePlayerMode = EDFMGamePlayMode.GamePlayMode_SafeHouse
  gameState:UpdateClientGameModeConfig(EDFMGamePlayMode.GamePlayMode_SafeHouse, "CollectionRoomWeaponRack")
  USafeHouseRangeUtil.SetRangeDamageMode(GetWorld(), false)
  if isvalid(character) then
    USafeHouseRangeUtil.CancelWeaponZoom(character, true)
    character:SafeHouseEnterRange(false)
    USafeHouseRangeUtil.SetAllowAimOn(character, false)
    local bb = character.Blackboard
    if bb then
      bb:SetIsInRange(false)
    end
  end
  USafeHouseRangeUtil.SetWeaponAction(character, false)
  USafeHouseRangeUtil.NotifyEnterRange(GetWorld(), false)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(localCtrl) then
    localCtrl:ChangeTouchControlMode(false)
    localCtrl:PlayerStopRequest()
    localCtrl:SetProcessInputComp(EProcessInputCompReason.EProcessInputReason_Range, false)
  end
  CollectionRoomLogic._bInWeaponCollectionRoomRangeMode = false
  CollectionRoomLogic._currentFireModeSlotType = nil
  CollectionRoomLogic._createdWeaponSlotMap = {}
  loginfo("CollectionRoomLogic.LeaveWeaponCollectionRoomRangeMode success")
end

-- Original source @CollectionRoom1PLogic.lua, lines 680-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:IsInWeaponCollectionRoomRangeMode]
CollectionRoom1PLogic.IsInWeaponCollectionRoomRangeMode = function()
  return CollectionRoomLogic._bInWeaponCollectionRoomRangeMode == true
end

-- Original source @CollectionRoom1PLogic.lua, lines 686-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_OnLootingItemMove]
CollectionRoom1PLogic.OnLootingItemMove__L686_757 = function(itemMoveInfo)
  if not ItemOperaTool.bIsInCollectionRoom then
    return
  end
  local item = itemMoveInfo.item
  if not item then
    return
  end
  local reason = itemMoveInfo.Reason
  if reason ~= PropChangeType.Add and reason ~= PropChangeType.Move and reason ~= PropChangeType.Del then
    return
  end
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if not weaponFeature or not weaponFeature:IsWeapon() then
    return
  end
  local gid = item.gid
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  local oldSlot = oldLoc and oldLoc.ItemSlot
  local newSlot = newLoc and newLoc.ItemSlot or item.InSlot
  if oldSlot and oldSlot:GetSlotGroup() == ESlotGroup.CollectionRoom and oldSlot:IsWeaponSlot() then
    local oldSlotType = oldSlot.SlotType
    local cachedGid = CollectionRoomLogic._createdWeaponSlotMap[oldSlotType]
    local bMovedOutFromOldSlot = not newSlot or newSlot:GetSlotGroup() ~= ESlotGroup.CollectionRoom or not newSlot:IsWeaponSlot() or newSlot.SlotType ~= oldSlotType
    if cachedGid == gid and (reason == PropChangeType.Del or bMovedOutFromOldSlot) then
      CollectionRoomLogic._createdWeaponSlotMap[oldSlotType] = nil
      loginfo("CollectionRoomLogic._OnLootingItemMove clear created map, gid=", gid, "oldSlotType=", oldSlotType, "reason=", reason)
    end
  end
  if reason == PropChangeType.Del then
    return
  end
  if not newSlot or newSlot:GetSlotGroup() ~= ESlotGroup.CollectionRoom then
    return
  end
  if not newSlot:IsWeaponSlot() then
    return
  end
  local slotType = newSlot.SlotType
  loginfo("CollectionRoomLogic._OnLootingItemMove weapon picked up to CollectionRoom, weaponId=", item.id, "gid=", gid, "slotType=", slotType, "reason=", reason)
  if CollectionRoomLogic._createdWeaponSlotMap[slotType] == gid then
    loginfo("CollectionRoomLogic._OnLootingItemMove skipping duplicate, gid=", gid, "already at slotType=", slotType)
    return
  end
  if CollectionRoomLogic._bInWeaponCollectionRoomRangeMode then
    loginfo("CollectionRoomLogic._OnLootingItemMove in fire mode, adding weapon to slot and switching")
    _AddSingleWeaponToFireMode(item, slotType, true)
    CollectionRoomLogic._createdWeaponSlotMap[slotType] = gid
    CollectionRoomLogic._currentFireModeSlotType = slotType
  end
end

return CollectionRoom1PLogic
