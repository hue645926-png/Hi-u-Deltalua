-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic
-- Debug sources: @IrisSafeHouseEquipLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseEquipLogic = {}

-- Original source @IrisSafeHouseEquipLogic.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:_OnSOLUsedHeroIdChanged].<upvalue:log>
IrisSafeHouseEquipLogic.OnSOLUsedHeroIdChanged = function(...)
  loginfo("[IrisSafeHouseEquipLogic]", ...)
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:Reset]
IrisSafeHouseEquipLogic.Reset = function()
  IrisSafeHouseEquipLogic.bShouldRefreshAllEquip = true
  IrisSafeHouseEquipLogic.lastShowWeaponGID = 0
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 64-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:InitCommertialRoulette]
IrisSafeHouseEquipLogic.InitCommertialRoulette = function()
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

-- Original source @IrisSafeHouseEquipLogic.lua, lines 94-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:AddListener]
IrisSafeHouseEquipLogic.AddListener = function()
  Server.InventoryServer.Events.evtItemMove:AddListener(IrisSafeHouseEquipLogic._OnItemMove)
  Server.InventoryServer.Events.evtInventoryFetchFinished:AddListener(IrisSafeHouseEquipLogic._evtInventoryFetchFinished)
  Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged:AddListener(IrisSafeHouseEquipLogic._OnArmedForceRentalStatusChanged)
  Server.ArmedForceServer.Events.evtRentalApplySuccess:AddListener(IrisSafeHouseEquipLogic._OnRentalApplySuccess)
  Server.HeroServer.Events.evtHeroFashionPriorChange:AddListener(IrisSafeHouseEquipLogic._OnHeroFashionPriorChange)
  ULuaSubsystem.Get().OnLuaClientSeamlessTravelEnd:Add(IrisSafeHouseEquipLogic.InitCharacterEquip)
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 106-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:RemoveListener]
IrisSafeHouseEquipLogic.RemoveListener = function()
  Server.InventoryServer.Events.evtItemMove:RemoveListener(IrisSafeHouseEquipLogic._OnItemMove)
  Server.InventoryServer.Events.evtInventoryFetchFinished:RemoveListener(IrisSafeHouseEquipLogic._evtInventoryFetchFinished)
  Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged:RemoveListener(IrisSafeHouseEquipLogic._OnArmedForceRentalStatusChanged)
  Server.ArmedForceServer.Events.evtRentalApplySuccess:RemoveListener(IrisSafeHouseEquipLogic._OnRentalApplySuccess)
  Server.HeroServer.Events.evtHeroFashionPriorChange:RemoveListener(IrisSafeHouseEquipLogic._OnHeroFashionPriorChange)
  ULuaSubsystem.Get().OnLuaClientSeamlessTravelEnd:Remove(IrisSafeHouseEquipLogic.InitCharacterEquip)
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 118-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:RefreshAllEquip]
IrisSafeHouseEquipLogic.RefreshAllEquip = function()
  log("RefreshAllEquip")
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  local dfmCharacter = localCtrl:GetPawn()
  if not isvalid(dfmCharacter) then
    return
  end
  if not dfmCharacter:HasAuthority() then
    return
  end
  local inventoryMgr = UE.GameplayBlueprintHelper.FindComponentByClass(dfmCharacter, UE.InventoryManager)
  if inventoryMgr then
    inventoryMgr:ClearAllInventory()
  end
  local weaponCmp = UE.GameplayBlueprintHelper.FindComponentByClass(dfmCharacter, UE.WeaponManagerComponent)
  if not isvalid(weaponCmp) then
    return
  end
  weaponCmp:RemoveAllWeapon(true)
  local switchToWeaponType
  IrisSafeHouseEquipLogic.lastShowWeaponGID = 0
  local weaponItem = IrisSafeHouseEquipLogic.GetCurrentShouldShowWeaponItem()
  if weaponItem then
    IrisSafeHouseEquipLogic.lastShowWeaponGID = weaponItem.gid
    switchToWeaponType = weaponItem.InSlot.SlotType
    local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(weaponItem.rawPropInfo)
    local newWeapon
    weaponCmp:BP_AddWeaponDesc(weaponDesc, 0, switchToWeaponType, newWeapon)
  end
  if switchToWeaponType then
    weaponCmp:CancelSwitchCurrentWeapon()
    weaponCmp:SwitchToWeapon(ESwitchWeaponContext.SafeHouse, switchToWeaponType, UE.EWeaponSwitchType.Instant)
  end
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 163-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:GetCurrentShouldShowWeaponItem]
IrisSafeHouseEquipLogic.GetCurrentShouldShowWeaponItem = function()
  local inventorySvr = Server.InventoryServer
  local switchToWeaponType
  local targetSlotGroup = ESlotGroup.Player
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    targetSlotGroup = ESlotGroup.MainRental
  end
  for _, slotType in ipairs(IrisSafeHouseEquipLogic.WEAPON_SLOT_TYPES) do
    local slot = inventorySvr:GetSlot(slotType, targetSlotGroup)
    if slot then
      local item = slot:GetEquipItem()
      if item then
        return item
      end
    end
  end
  return nil
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:PreloadCharacterMesh]
IrisSafeHouseEquipLogic.PreloadCharacterMesh = function()
  return IrisSafeHouseEquipLogic._OnSOLUsedHeroIdChanged()
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 189-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:_OnSOLUsedHeroIdChanged].<upvalue:getCurrentClientWatchID>
IrisSafeHouseEquipLogic.OnSOLUsedHeroIdChanged__L189_198 = function(dfmCharacter, heroId)
  local currentUsingHeroFashionData = dfmCharacter.CharacterFashionComponent.currentUsingHeroFashionData
  for _, data in currentUsingHeroFashionData:PairsLessGC() do
    if data.heroId == heroId then
      return data.watchItemId
    end
  end
  return 0
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 201-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:_OnSOLUsedHeroIdChanged]
IrisSafeHouseEquipLogic.OnSOLUsedHeroIdChanged__L201_271 = function()
  local heroId = tonumber(Server.HeroServer:GetCurUsedHeroId())
  local fashionAvatarId = Server.HeroServer:GetCurUsedHeroFashionId()
  heroId = heroId or 0
  if heroId == 0 then
    heroId = IrisSafeHouseEquipLogic.lastHeroId
  end
  fashionAvatarId = fashionAvatarId or 0
  if fashionAvatarId == 0 then
    fashionAvatarId = IrisSafeHouseEquipLogic.lastFashionId
  end
  local watchId = Server.HeroServer:GetUsedWatchAccessory(fashionAvatarId)
  if IsHD() then
    local UDFHDKeySettingManager = import("DFHDKeySettingManager")
    local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
    if isvalid(DFHDKeySettingMgr) then
      DFHDKeySettingMgr:OnCurUsingHeroChanged(heroId)
    end
  else
    Module.SystemSetting.Field:SetCurrentHero(tostring(heroId))
  end
  local dfmCharacter = Facade.GameFlowManager:GetCharacter()
  if dfmCharacter then
    local currentHeroId = dfmCharacter.CharacterFashionComponent.currentCharacterHeroID
    local currentFashionId = dfmCharacter:GetCurrentClientCharacterAvatarID()
    local currentWatchId = getCurrentClientWatchID(dfmCharacter, heroId)
    currentFashionId = tonumber(currentFashionId)
    if heroId == currentHeroId and fashionAvatarId == currentFashionId and watchId == currentWatchId then
      log("_OnSOLUsedHeroIdChanged don't change")
      return false
    end
    local ps = Facade.GameFlowManager:GetPlayerState()
    if ps then
      ps.HeroID = heroId or 0
      ps:OnRep_HeroIDChanged()
      UGPCharacterAudioProxy.RegisterCharacterVOService(dfmCharacter)
    end
    dfmCharacter.CharacterFashionComponent:UpdateUsingHeroFashionData(heroId, fashionAvatarId, true, true, true)
    dfmCharacter.CharacterFashionComponent:UpdateUsingHeroFashionWatchData(heroId, watchId)
    dfmCharacter.CharacterFashionComponent.currentCharacterHeroID = heroId
    dfmCharacter.CharacterFashionComponent:OnRep_CharacterAvatarID()
    IrisSafeHouseEquipLogic.lastHeroId = heroId
    IrisSafeHouseEquipLogic.lastFashionId = fashionAvatarId
    IrisSafeHouseEquipLogic.lastWatchId = watchId
    log("_OnSOLUsedHeroIdChanged", heroId, fashionAvatarId)
    return true
  end
  return false
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 273-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:_OnHeroFashionPriorChange]
IrisSafeHouseEquipLogic.OnHeroFashionPriorChange = function(iCategory)
  if FashionPriorCategory.FashionSOLHouse == iCategory then
    local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
    local dfmCharacter = localCtrl:GetPawn()
    local heroId = tonumber(Server.HeroServer:GetCurUsedHeroId())
    local fashionAvatarId = Server.HeroServer:GetCurUsedHeroFashionId()
    dfmCharacter.CharacterFashionComponent:UpdateUsingHeroFashionData(heroId, fashionAvatarId, true, true, true)
    dfmCharacter.CharacterFashionComponent:UpdateUsingHeroFashionWatchData(heroId, Server.HeroServer:GetUsedWatchAccessory(fashionAvatarId))
    loginfo("IrisSafeHouseEquipLogic._OnHeroFashionPriorChange ", heroId, fashionAvatarId)
    dfmCharacter.CharacterFashionComponent.currentCharacterHeroID = heroId
    dfmCharacter.CharacterFashionComponent:OnRep_CharacterAvatarID()
  end
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 295-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:_OnItemMove]
IrisSafeHouseEquipLogic.OnItemMove = function(moveItemInfo)
  local bInternalMove = moveItemInfo.bInternalMove
  local item = moveItemInfo.item
  local oldSlot = moveItemInfo.OldLoc and moveItemInfo.OldLoc.ItemSlot
  local newSlot = moveItemInfo.NewLoc and moveItemInfo.NewLoc.ItemSlot
  if item.gid == IrisSafeHouseEquipLogic.lastShowWeaponGID then
    log("_OnItemMove weapon update")
    IrisSafeHouseEquipLogic.bShouldRefreshAllEquip = true
  else
    local weaponItem = IrisSafeHouseEquipLogic.GetCurrentShouldShowWeaponItem()
    if weaponItem and weaponItem.gid ~= IrisSafeHouseEquipLogic.lastShowWeaponGID then
      log("_OnItemMove weapon change")
      IrisSafeHouseEquipLogic.bShouldRefreshAllEquip = true
    end
  end
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 313-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:_evtInventoryFetchFinished]
IrisSafeHouseEquipLogic.evtInventoryFetchFinished = function()
  log("_evtInventoryFetchFinished")
  local currentStage = Facade.GameFlowManager:GetCurrentSubStage()
  if currentStage == ESubStage.SafeHouse3D then
    IrisSafeHouseEquipLogic.InitCharacterEquip(true)
  end
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 321-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:_OnArmedForceRentalStatusChanged]
IrisSafeHouseEquipLogic.OnArmedForceRentalStatusChanged = function(bRentalStatus)
  log("_OnArmedForceRentalStatusChanged", bRentalStatus)
  IrisSafeHouseEquipLogic.bShouldRefreshAllEquip = true
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 326-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:_OnRentalApplySuccess]
IrisSafeHouseEquipLogic.OnRentalApplySuccess = function(rentalData)
  log("_OnRentalApplySuccess")
  if rentalData then
    IrisSafeHouseEquipLogic.bShouldRefreshAllEquip = true
  end
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:SetEquipTotalValue]
IrisSafeHouseEquipLogic.SetEquipTotalValue = function(totalValue)
  Module.IrisSafeHouse.Field:SetEquipTotalValue(totalValue)
end

-- Original source @IrisSafeHouseEquipLogic.lua, lines 338-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseEquipLogic][string:GetEquipTotalValue]
IrisSafeHouseEquipLogic.GetEquipTotalValue = function()
  return Module.IrisSafeHouse.Field:GetEquipTotalValue()
end

return IrisSafeHouseEquipLogic
