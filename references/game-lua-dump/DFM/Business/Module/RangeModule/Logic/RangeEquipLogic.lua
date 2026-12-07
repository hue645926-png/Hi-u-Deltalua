-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Logic.RangeEquipLogic
-- Debug sources: @RangeEquipLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeEquipLogic = {}

-- Original source @RangeEquipLogic.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitWeapon].<upvalue:log>
RangeEquipLogic.InitWeapon = function(...)
  loginfo("[RangeEquipLogic]", ...)
end

-- Original source @RangeEquipLogic.lua, lines 30-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:ResetData]
RangeEquipLogic.ResetData = function()
  RangeEquipLogic.weaponAmmoMapping = {}
  RangeEquipLogic.allAvailableWeapons = {}
  RangeEquipLogic.cacheWeaponAmmoLists = {}
  RangeEquipLogic.bWeaponDirty = false
  RangeEquipLogic.lastSetWeaponSlotType = nil
  Server.InventoryServer:ClearSlotGroup(RangeEquipLogic.GetRangeSlotGroup())
end

-- Original source @RangeEquipLogic.lua, lines 42-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:GetRangeSlotTypes]
RangeEquipLogic.GetRangeSlotTypes = function()
  if Server.IrisSafeHouseServer.bRangeSOLMode then
    return RangeConfig.RangeReferenceSlotTypes
  else
    return RangeConfig.RangeReferenceMPSlotTypes
  end
end

-- Original source @RangeEquipLogic.lua, lines 50-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:GetRangeSlotGroup]
RangeEquipLogic.GetRangeSlotGroup = function()
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return RangeConfig.RangeChallengeReferenceSlotGroup
  end
  if Server.IrisSafeHouseServer.bRangeSOLMode then
    return RangeConfig.RangeReferenceSlotGroup
  else
    return RangeConfig.RangeReferenceMPSlotGroup
  end
end

-- Original source @RangeEquipLogic.lua, lines 61-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitPlayer]
RangeEquipLogic.InitPlayer = function(context)
  local weaponProp = context.weaponProp
  local currentMPBagID = context.currentMPBagID
  local selectHeroId = context.selectHeroId
  RangeEquipLogic.ResetData()
  local switchToWeaponType = RangeEquipLogic.InitFakeItems(weaponProp, currentMPBagID)
  RangeEquipLogic.InitWeapon(switchToWeaponType)
  RangeEquipLogic.InitAmmos(true)
  RangeEquipLogic.InitEquipment()
  RangeEquipLogic.InitCharacter(selectHeroId)
  RangeEquipLogic.InitState()
end

-- Original source @RangeEquipLogic.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:Reset3DSafehousePlayer]
RangeEquipLogic.Reset3DSafehousePlayer = function()
  IrisSafeHouseEquipLogic.InitCharacterEquip(true)
end

-- Original source @RangeEquipLogic.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:MarkWeaponDirty]
RangeEquipLogic.MarkWeaponDirty = function()
  RangeEquipLogic.bWeaponDirty = true
end

-- Original source @RangeEquipLogic.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:OnRangeAddOrUpdateAssembleWeapon]
RangeEquipLogic.OnRangeAddOrUpdateAssembleWeapon = function(weaponGid)
  for _, slotType in ipairs(RangeEquipLogic.GetRangeSlotTypes()) do
    local slot = Server.InventoryServer:GetSlot(slotType, RangeEquipLogic.GetRangeSlotGroup())
    local weaponItem = slot and slot:GetEquipItem()
    if weaponItem and weaponItem.gid == weaponGid then
      RangeEquipLogic.MarkWeaponDirty()
    end
  end
end

-- Original source @RangeEquipLogic.lua, lines 98-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:OnEnterRangeSubStage]
RangeEquipLogic.OnEnterRangeSubStage = function(bEnter)
  if bEnter then
    RangeEquipLogic.ClearFirstActiveWeapons()
    if RangeEquipLogic.bWeaponDirty then
      RangeEquipLogic.bWeaponDirty = false
      local switchToWeaponType
      if RangeEquipLogic.lastSetWeaponSlotType then
        local slot = Server.InventoryServer:GetSlot(RangeEquipLogic.lastSetWeaponSlotType, RangeEquipLogic.GetRangeSlotGroup())
        switchToWeaponType = slot:GetEquipItem() and RangeEquipLogic.lastSetWeaponSlotType
        RangeEquipLogic.lastSetWeaponSlotType = nil
      end
      if not switchToWeaponType then
        local currentPlayerWeapon = RangeEquipLogic.GetCurrentPlayerWeaponItem(true)
        switchToWeaponType = currentPlayerWeapon and currentPlayerWeapon.InSlot.SlotType
      end
      local character = InGameController:Get():GetGPCharacter()
      USafeHouseRangeUtil.SetWeaponAction(character, true)
      RangeEquipLogic.InitWeapon(switchToWeaponType)
      RangeEquipLogic.InitAmmos(false)
    else
      RangeEquipLogic.CheackAndPlayFirstEquipAnim()
    end
  else
    local character = InGameController:Get():GetGPCharacter()
    if isvalid(character) then
      USafeHouseRangeUtil.SetWeaponAction(character, false)
      USafeHouseRangeUtil.CancelFirstEquipAnim(character)
      local weapon = character:GetRealWeapon()
      if weapon then
        weapon:WeaponCancelReload()
      else
        logerror("RangeEquipLogic.OnEnterRangeSubStage weapon is nil")
        USafeHouseRangeUtil.SetWeaponAction(character, true)
      end
    end
  end
end

-- Original source @RangeEquipLogic.lua, lines 139-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitWeapon].<upvalue:fAddGid>
RangeEquipLogic.InitWeapon__L139_147 = function(components)
  for _, component in ipairs(components) do
    if component.prop_data.gid == 0 then
      component.prop_data.gid = GetGid()
    end
    fAddGid(component.prop_data.components)
  end
end

-- Original source @RangeEquipLogic.lua, lines 149-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:CreateItemByProp]
RangeEquipLogic.CreateItemByProp = function(propInfo)
  local cloneProp = clone(propInfo)
  local gid = propInfo.gid
  if gid == 0 then
    cloneProp.gid = GetGid()
  end
  local newItem = ItemBase:New(cloneProp.id, cloneProp.num, cloneProp.gid)
  newItem:SetRawPropInfo(cloneProp)
  return newItem
end

-- Original source @RangeEquipLogic.lua, lines 163-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitFakeItems]
RangeEquipLogic.InitFakeItems = function(weaponProp, currentMPBagID)
  local switchToWeaponType
  if Server.IrisSafeHouseServer.bRangeSOLMode then
    switchToWeaponType = RangeEquipLogic.InitFakeItems_SOL(weaponProp)
  else
    switchToWeaponType = RangeEquipLogic.InitFakeItems_MP(weaponProp, currentMPBagID)
  end
  return switchToWeaponType
end

-- Original source @RangeEquipLogic.lua, lines 174-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitFakeItems_SOL]
RangeEquipLogic.InitFakeItems_SOL = function(weaponProp)
  local switchToWeaponType
  for _, slotType in ipairs(RangeEquipLogic.GetRangeSlotTypes()) do
    local targetSlot = Server.InventoryServer:GetSlot(slotType, RangeEquipLogic.GetRangeSlotGroup())
    targetSlot:ResetSlot()
    local sourceSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
    local equipItem = sourceSlot:GetEquipItem()
    if equipItem then
      local newItem = RangeEquipLogic.CreateItemByProp(equipItem.rawPropInfo)
      targetSlot:AddItem(newItem)
      Server.InventoryServer:AddItemToList(newItem, targetSlot)
      if newItem.itemMainType == EItemType.Receiver and newItem.itemSubType ~= ItemConfig.EWeaponItemType.Melee then
        RangeEquipLogic.allAvailableWeapons[newItem.gid] = newItem
      end
      if switchToWeaponType == nil then
        switchToWeaponType = slotType
      end
    end
  end
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  local depositSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer, RangeEquipLogic.GetRangeSlotGroup())
  depositSlot:ResetSlot()
  depositSlot:ManualySetSlotSize(10, 999)
  for _, depositId in ipairs(allDepositIds) do
    local slot = Server.InventoryServer:GetSlot(depositId, ESlotGroup.Player)
    if slot then
      local allItems = slot:GetItems()
      for _, item in ipairs(allItems) do
        if item.itemMainType == EItemType.Receiver then
          local newItem = RangeEquipLogic.CreateItemByProp(item.rawPropInfo)
          depositSlot:AddItem(newItem)
          Server.InventoryServer:AddItemToList(newItem, depositSlot)
          if newItem.itemMainType == EItemType.Receiver and newItem.itemSubType ~= ItemConfig.EWeaponItemType.Melee then
            RangeEquipLogic.allAvailableWeapons[newItem.gid] = newItem
          end
        end
      end
    end
  end
  if weaponProp then
    local id = weaponProp.id
    local subType = ItemHelperTool.GetSubTypeById(id)
    local targetSlotType
    if subType == ItemConfig.EWeaponItemType.Pistol then
      targetSlotType = ESlotType.Pistrol
    else
      local depositItem = Server.InventoryServer:GetItemByGid(weaponProp.gid)
      if depositItem and depositItem.InSlot then
        local sourceSlotType = depositItem.InSlot.SlotType
        if sourceSlotType == ESlotType.Pistrol then
          targetSlotType = ESlotType.Pistrol
        elseif sourceSlotType == ESlotType.MainWeaponRight then
          targetSlotType = ESlotType.MainWeaponRight
        else
          targetSlotType = ESlotType.MainWeaponLeft
        end
      else
        targetSlotType = ESlotType.MainWeaponLeft
      end
    end
    switchToWeaponType = targetSlotType
    local slot = Server.InventoryServer:GetSlot(targetSlotType, RangeEquipLogic.GetRangeSlotGroup())
    local equipItem = slot:GetEquipItem()
    if equipItem then
      slot:RemoveItem(equipItem)
      depositSlot:AddItem(equipItem)
      Server.InventoryServer:AddItemToList(equipItem, depositSlot)
    end
    local newWeapon = RangeEquipLogic.CreateItemByProp(weaponProp)
    slot:AddItem(newWeapon)
    Server.InventoryServer:AddItemToList(newWeapon, slot)
    RangeEquipLogic.allAvailableWeapons[newWeapon.gid] = newWeapon
  end
  return switchToWeaponType
end

-- Original source @RangeEquipLogic.lua, lines 272-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitFakeItems_MP]
RangeEquipLogic.InitFakeItems_MP = function(weaponProp, currentMPBagID)
  local switchToWeaponType
  for _, slotType in ipairs(RangeEquipLogic.GetRangeSlotTypes()) do
    local MPPresetItem = Server.ArmedForceServer:GetMPPresetItemByBagIdAndSlotType(currentMPBagID, slotType)
    local targetSlot = Server.InventoryServer:GetSlot(slotType, RangeEquipLogic.GetRangeSlotGroup())
    if MPPresetItem then
      local newItem = RangeEquipLogic.CreateItemByProp(MPPresetItem.rawPropInfo)
      targetSlot:AddItem(newItem)
      Server.InventoryServer:AddItemToList(newItem, targetSlot)
      if newItem.itemMainType == EItemType.Receiver and newItem.itemSubType ~= ItemConfig.EWeaponItemType.Melee then
        RangeEquipLogic.allAvailableWeapons[newItem.gid] = newItem
      end
      if switchToWeaponType == nil then
        switchToWeaponType = slotType
      end
    end
  end
  if weaponProp then
    local id = weaponProp.id
    local subType = ItemHelperTool.GetSubTypeById(id)
    local targetSlotType
    if subType == ItemConfig.EWeaponItemType.Pistol then
      targetSlotType = ESlotType.MP_SecondaryWeapon
    else
      targetSlotType = ESlotType.MP_MainWeapon
    end
    switchToWeaponType = targetSlotType
    local slot = Server.InventoryServer:GetSlot(targetSlotType, RangeEquipLogic.GetRangeSlotGroup())
    local equipItem = slot:GetEquipItem()
    if equipItem then
      slot:RemoveItem(equipItem)
      RangeEquipLogic.allAvailableWeapons[equipItem.gid] = nil
    end
    local newWeapon = RangeEquipLogic.CreateItemByProp(weaponProp)
    slot:AddItem(newWeapon)
    Server.InventoryServer:AddItemToList(newWeapon, slot)
    RangeEquipLogic.allAvailableWeapons[newWeapon.gid] = newWeapon
  end
  return switchToWeaponType
end

-- Original source @RangeEquipLogic.lua, lines 324-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitWeapon]
RangeEquipLogic.InitWeapon__L324_370 = function(switchToWeaponType)
  log("InitWeapon", switchToWeaponType)
  local character = InGameController:Get():GetGPCharacter()
  local weaponCmp = UE.GameplayBlueprintHelper.FindComponentByClass(character, UE.WeaponManagerComponent)
  weaponCmp:RemoveAllWeapon(true)
  for _, slotType in ipairs(RangeEquipLogic.GetRangeSlotTypes()) do
    local targetSlot = Server.InventoryServer:GetSlot(slotType, RangeEquipLogic.GetRangeSlotGroup())
    if targetSlot:IsWeaponSlot() then
      local weapon = targetSlot:GetEquipItem()
      if weapon then
        fAddGid(weapon.components)
        local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(weapon.rawPropInfo)
        if weaponCmp:BP_AddWeaponDesc(weaponDesc, weapon.gid, slotType) then
          local newWeapon = weaponCmp:GetWeaponByPosition(slotType)
          if newWeapon then
            if Server.IrisSafeHouseServer.bUnlimitedAmmo then
              newWeapon:SetAmmoConumeType(EWeaponConsumeAmmoType.RloadFreeAmmo)
            else
              newWeapon:SetAmmoConumeType(EWeaponConsumeAmmoType.Normal)
            end
            USafeHouseRangeUtil.SetupRangeWeapon(newWeapon)
          end
        end
        if switchToWeaponType == nil then
          switchToWeaponType = slotType
        end
      end
    end
  end
  if switchToWeaponType then
    Timer.DelayCall(0.2, function()
      USafeHouseRangeUtil.SwitchToWeapon(character, switchToWeaponType)
    end)
  end
end

-- Original source @RangeEquipLogic.lua, lines 372-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitEquipment]
RangeEquipLogic.InitEquipment = function()
  local character = InGameController:Get():GetGPCharacter()
  local equipCmp = UE.GameplayBlueprintHelper.FindComponentByClass(character, UE.CharacterEquipComponent)
  equipCmp:DoClearAllEquipments()
  for _, slotType in ipairs(RangeEquipLogic.GetRangeSlotTypes()) do
    local targetSlot = Server.InventoryServer:GetSlot(slotType, RangeEquipLogic.GetRangeSlotGroup())
    if targetSlot:IsEquipmentSlot() or targetSlot:IsEquipContainerSlot() then
      local equipmentType = ESlotTypeToEEquipmentType[slotType]
      local equipment = targetSlot:GetEquipItem()
      if equipment then
        local equipInfo = FEquipmentInfo()
        equipInfo.ItemId = equipment.id
        equipCmp:DoServerEquip(equipmentType, equipInfo)
      else
        equipCmp:DoServerUnequip(equipmentType)
      end
    end
  end
end

-- Original source @RangeEquipLogic.lua, lines 394-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitCharacter]
RangeEquipLogic.InitCharacter = function(selectHeroId)
  local character = InGameController:Get():GetGPCharacter()
  local heroId = tonumber(Server.HeroServer:GetCurUsedHeroId())
  if selectHeroId then
    heroId = selectHeroId
  end
  local fashionAvatarId = Server.HeroServer:GetFashionSuitIdByHeroId(heroId)
  local bDisplayFashion = Server.HeroServer:GetFashionPriorByCategory(FashionPriorCategory.FashionSOLHouse)
  character.CharacterFashionComponent:UpdateUsingHeroFashionData(heroId, fashionAvatarId, bDisplayFashion, bDisplayFashion, bDisplayFashion)
  character.CharacterFashionComponent:UpdateUsingHeroFashionWatchData(heroId, Server.HeroServer:GetUsedWatchAccessory(fashionAvatarId))
  character.CharacterFashionComponent.currentCharacterHeroID = heroId
  character.CharacterFashionComponent:OnRep_CharacterAvatarID()
  local playerState = InGameController:Get():GetPlayerState()
  local playerName = Server.RoleInfoServer.nickName or "Default"
  playerState:SetPlayerName(playerName)
  playerState.HeroID = heroId
  local heroInfo = ItemConfigTool.GetHeroInfoById(heroId)
  if heroInfo then
    local armId = heroInfo.ArmedForceId
    character.Blackboard.CurrentArmdedForce = armId
    log("InitCharacter", heroId, armId)
  else
    logwarning(string.format("[RangeEquipLogic]InitCharacter failed, heroId(%d) not found", heroId))
  end
end

-- Original source @RangeEquipLogic.lua, lines 426-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitState]
RangeEquipLogic.InitState = function()
  local character = InGameController:Get():GetGPCharacter()
  character:PlayerWantStand()
end

-- Original source @RangeEquipLogic.lua, lines 431-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:GetAmmoListForWeapon]
RangeEquipLogic.GetAmmoListForWeapon = function(weaponId)
  local list = RangeEquipLogic.cacheWeaponAmmoLists[weaponId]
  if list then
    return list
  end
  list = {}
  RangeEquipLogic.cacheWeaponAmmoLists[weaponId] = list
  local ammoMgr = UAmmoDataManager.Get()
  local ammoDataTable = Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
  for _, row in pairs(ammoDataTable) do
    local itemId = row.ItemId
    local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
    if 9 < itemSubType and ammoMgr:IsMatchWeapon(weaponId, itemId) and ItemConfigTool.GetItemConfigById(itemId) then
      table.insert(list, itemId)
    end
  end
  table.sort(list, function(lhs, rhs)
    local lConfig = ItemConfigTool.GetItemConfigById(lhs)
    local rConfig = ItemConfigTool.GetItemConfigById(rhs)
    if lConfig.Quality ~= rConfig.Quality then
      return lConfig.Quality < rConfig.Quality
    end
    return lhs < rhs
  end)
  return list
end

-- Original source @RangeEquipLogic.lua, lines 467-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:GetDefaultAmmoForWeapon]
RangeEquipLogic.GetDefaultAmmoForWeapon = function(weaponId)
  local loadAmmoId = RangeSaveLoadLogic.LoadWeaponAmmo(weaponId)
  if loadAmmoId then
    return loadAmmoId
  end
  local ammoList = RangeEquipLogic.GetAmmoListForWeapon(weaponId)
  if 0 < #ammoList then
    return ammoList[1]
  end
  return -1
end

-- Original source @RangeEquipLogic.lua, lines 481-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitAmmos]
RangeEquipLogic.InitAmmos = function(bReset)
  if Server.IrisSafeHouseServer.bRangeSOLMode then
    RangeEquipLogic.InitAmmos_SOL(bReset)
  else
    RangeEquipLogic.InitAmmos_MP(bReset)
  end
end

-- Original source @RangeEquipLogic.lua, lines 489-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitAmmos_SOL]
RangeEquipLogic.InitAmmos_SOL = function(bReset)
  local allAmmoId = {}
  if bReset then
    RangeEquipLogic.weaponAmmoMapping = {}
  end
  for _, slotType in ipairs(RangeEquipLogic.GetRangeSlotTypes()) do
    local targetSlot = Server.InventoryServer:GetSlot(slotType, RangeEquipLogic.GetRangeSlotGroup())
    if targetSlot:IsWeaponSlot() then
      local weapon = targetSlot:GetEquipItem()
      if weapon then
        local ammoId = RangeEquipLogic.weaponAmmoMapping[weapon.gid]
        if ammoId then
          table.insert(allAmmoId, ammoId)
        else
          ammoId = RangeEquipLogic.GetDefaultAmmoForWeapon(weapon.id)
          if 0 < ammoId then
            RangeEquipLogic.weaponAmmoMapping[weapon.gid] = ammoId
            table.insert(allAmmoId, ammoId)
          end
        end
      end
    end
  end
  local character = InGameController:Get():GetGPCharacter()
  local invMgr = InGameController:Get():GetGPCharacterInventoryMgr()
  local weaponCmp = UE.GameplayBlueprintHelper.FindComponentByClass(character, UE.WeaponManagerComponent)
  USafeHouseRangeUtil.InitPlayerAmmo_SOL(invMgr, weaponCmp, RangeEquipLogic.weaponAmmoMapping, Server.IrisSafeHouseServer.bUnlimitedAmmo)
end

-- Original source @RangeEquipLogic.lua, lines 522-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:InitAmmos_MP]
RangeEquipLogic.InitAmmos_MP = function(bReset)
  local character = InGameController:Get():GetGPCharacter()
  local weaponCmp = UE.GameplayBlueprintHelper.FindComponentByClass(character, UE.WeaponManagerComponent)
  USafeHouseRangeUtil.InitPlayerAmmo_MP(weaponCmp, Server.IrisSafeHouseServer.bUnlimitedAmmo)
end

-- Original source @RangeEquipLogic.lua, lines 528-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:OnPlayerReload]
RangeEquipLogic.OnPlayerReload = function(bEnter)
  if bEnter then
    return
  end
  if Server.IrisSafeHouseServer.bRangeSOLMode then
    local function fRecoverPlayerAmmo_SOL()
      local invMgr = InGameController:Get():GetGPCharacterInventoryMgr()
      
      USafeHouseRangeUtil.RecoverPlayerAmmo_SOL(invMgr)
    end
    
    Timer.DelayCall(0, fRecoverPlayerAmmo_SOL)
  else
  end
end

-- Original source @RangeEquipLogic.lua, lines 544-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:GetCurrentPlayerWeaponItem]
RangeEquipLogic.GetCurrentPlayerWeaponItem = function(bIgnoreMeleeWeapon)
  local character = InGameController:Get():GetGPCharacter()
  local weaponCmp = character and UE.GameplayBlueprintHelper.FindComponentByClass(character, UE.WeaponManagerComponent)
  if not weaponCmp then
    return nil
  end
  local curWeapon = weaponCmp:BP_GetCurrentWeapon()
  if not curWeapon then
    return nil
  end
  local weaponGid = curWeapon:BP_GetWeaponGuid()
  local weaponItem = Server.InventoryServer:GetItemByGid(weaponGid, RangeEquipLogic.GetRangeSlotGroup())
  if weaponItem and bIgnoreMeleeWeapon and weaponItem.itemSubType == ItemConfig.EWeaponItemType.Melee then
    return nil
  end
  return weaponItem
end

-- Original source @RangeEquipLogic.lua, lines 571-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:GetCurrentWeaponAmmo]
RangeEquipLogic.GetCurrentWeaponAmmo = function(weapon)
  return RangeEquipLogic.weaponAmmoMapping[weapon.gid] or 0
end

-- Original source @RangeEquipLogic.lua, lines 575-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:SetAmmoForWeapon]
RangeEquipLogic.SetAmmoForWeapon = function(ammoId, weaponSlotType)
  if Server.IrisSafeHouseServer.bRangeSOLMode then
    local weaponSlot = Server.InventoryServer:GetSlot(weaponSlotType, RangeEquipLogic.GetRangeSlotGroup())
    local weapon = weaponSlot:GetEquipItem()
    if not weapon then
      logwarning("RangeEquipLogic.SetAmmoForWeapon not equip weapon at slot", weaponSlot:GetSlotName())
    end
    local ammoMgr = UAmmoDataManager.Get()
    if not ammoMgr:IsMatchWeapon(weapon.id, ammoId) then
      logwarning(string.format("RangeEquipLogic.SetAmmoForWeapon weapon(%d) ammo(%d) not match.", weapon.id, ammoId))
    end
    RangeEquipLogic.weaponAmmoMapping[weapon.gid] = ammoId
    RangeSaveLoadLogic.SaveWeaponAmmo(weapon.id, ammoId)
    RangeEquipLogic.InitAmmos(false)
  else
    logwarning("RangeEquipLogic.SetAmmoForWeapon not allowed in mp mode.")
  end
end

-- Original source @RangeEquipLogic.lua, lines 596-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:SetWeapon]
RangeEquipLogic.SetWeapon = function(weapon, weaponSlotType)
  local weaponSlot = Server.InventoryServer:GetSlot(weaponSlotType, RangeEquipLogic.GetRangeSlotGroup())
  local equipWeapon = weaponSlot:GetEquipItem()
  if equipWeapon then
    weaponSlot:RemoveItem(equipWeapon)
    local depositSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer, RangeEquipLogic.GetRangeSlotGroup())
    depositSlot:AddItem(equipWeapon)
    RangeEquipLogic.weaponAmmoMapping[equipWeapon.gid] = nil
  end
  if weapon then
    RangeEquipLogic.allAvailableWeapons[weapon.gid] = weapon
    weaponSlot:AddItem(weapon)
    Server.InventoryServer:AddItemToList(weapon, weaponSlot)
    RangeEquipLogic.lastSetWeaponSlotType = weaponSlotType
  end
  RangeEquipLogic.InitAmmos(false)
  RangeEquipLogic.MarkWeaponDirty()
  Module.LobbyDisplay:ForceUpdateRangeDisplay()
end

-- Original source @RangeEquipLogic.lua, lines 623-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:SwitchWeapons]
RangeEquipLogic.SwitchWeapons = function(leftSlotType, rightSlotType)
  leftSlotType = setdefault(leftSlotType, ESlotType.MainWeaponLeft)
  rightSlotType = setdefault(rightSlotType, ESlotType.MainWeaponRight)
  local bIsSameRangeSlotType = RangeEquipLogic.IsSameRangeSlotType(leftSlotType, rightSlotType)
  if not bIsSameRangeSlotType then
    return false
  end
  local slotGroupID = RangeEquipLogic.GetRangeSlotGroup()
  local leftWeaponSlot = Server.InventoryServer:GetSlot(leftSlotType, slotGroupID)
  local rightWeaponSlot = Server.InventoryServer:GetSlot(rightSlotType, slotGroupID)
  local leftWeapon = leftWeaponSlot:GetEquipItem()
  local rightWeapon = rightWeaponSlot:GetEquipItem()
  local bSuccess = false
  local bIsMatchLeftToRight = RangeEquipLogic.CheckItemMatchConditionByType(leftWeapon, rightSlotType)
  if bIsMatchLeftToRight then
    leftWeaponSlot:RemoveItem(leftWeapon)
    rightWeaponSlot:AddItem(leftWeapon)
    bSuccess = true
  end
  local bIsMatchRightToLeft = RangeEquipLogic.CheckItemMatchConditionByType(rightWeapon, leftSlotType)
  if bIsMatchRightToLeft then
    rightWeaponSlot:RemoveItem(rightWeapon)
    leftWeaponSlot:AddItem(rightWeapon)
    bSuccess = true
  end
  if bSuccess then
    RangeEquipLogic.MarkWeaponDirty()
  end
  return bSuccess
end

-- Original source @RangeEquipLogic.lua, lines 659-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:IsSameRangeSlotType]
RangeEquipLogic.IsSameRangeSlotType = function(leftSlotType, rightSlotType)
  local SOLRangeSlotTypeList = RangeConfig.SOLRangeSwitchWeaponSlotTypes
  local MPRangeSlotTypeList = RangeConfig.MPRangeSwitchWeaponSlotTypes
  local bIsSOLLeft = table.contains(SOLRangeSlotTypeList, leftSlotType)
  local bIsSOLRight = table.contains(SOLRangeSlotTypeList, rightSlotType)
  local bIsMPLeft = table.contains(MPRangeSlotTypeList, leftSlotType)
  local bIsMPRight = table.contains(MPRangeSlotTypeList, rightSlotType)
  return bIsSOLLeft == bIsSOLRight and bIsMPLeft == bIsMPRight
end

-- Original source @RangeEquipLogic.lua, lines 673-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:CheckItemMatchConditionByType]
RangeEquipLogic.CheckItemMatchConditionByType = function(itemBase, slotType)
  if isinvalid(itemBase) then
    return false
  end
  local subType = itemBase.itemSubType
  local bMatch = false
  if Server.IrisSafeHouseServer.bRangeSOLMode then
    bMatch = ItemMatchConditionTool.CheckItemMatchSOLConditionByType(itemBase, slotType, subType, false)
  else
    bMatch = ItemMatchConditionTool.CheckItemMatchMPConditionByType(itemBase, slotType, subType, true)
  end
  return bMatch
end

-- Original source @RangeEquipLogic.lua, lines 687-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:SwitchMainWeapons]
RangeEquipLogic.SwitchMainWeapons = function()
  local leftWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, RangeEquipLogic.GetRangeSlotGroup())
  local rightWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight, RangeEquipLogic.GetRangeSlotGroup())
  local leftWeapon = leftWeaponSlot:GetEquipItem()
  local rightWeapon = rightWeaponSlot:GetEquipItem()
  local bSuccess = false
  if leftWeapon then
    leftWeaponSlot:RemoveItem(leftWeapon)
    rightWeaponSlot:AddItem(leftWeapon)
    bSuccess = true
  end
  if rightWeapon then
    rightWeaponSlot:RemoveItem(rightWeapon)
    leftWeaponSlot:AddItem(rightWeapon)
    bSuccess = true
  end
  if bSuccess then
    RangeEquipLogic.MarkWeaponDirty()
  end
  return bSuccess
end

-- Original source @RangeEquipLogic.lua, lines 711-713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:GetAllAvailableWeapons]
RangeEquipLogic.GetAllAvailableWeapons = function()
  return RangeEquipLogic.allAvailableWeapons
end

-- Original source @RangeEquipLogic.lua, lines 715-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:AddAssembleWeapon]
RangeEquipLogic.AddAssembleWeapon = function(gid, propInfo)
  Server.InventoryServer:OverridePropInfoSkinInfosChecked(propInfo)
  local weaponItem = RangeEquipLogic.allAvailableWeapons[gid]
  if weaponItem then
    weaponItem:SetRawPropInfo(propInfo)
  else
    weaponItem = RangeEquipLogic.CreateItemByProp(propInfo)
  end
  RangeEquipLogic.allAvailableWeapons[weaponItem.gid] = weaponItem
  return weaponItem
end

-- Original source @RangeEquipLogic.lua, lines 729-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:OpenArmedForceView]
RangeEquipLogic.OpenArmedForceView = function(slotType, slotGroupId)
  Module.ArmedForce.Config.evtSlotViewClicked:Invoke(slotType, slotGroupId)
end

-- Original source @RangeEquipLogic.lua, lines 736-743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:GetAllEquip]
RangeEquipLogic.GetAllEquip = function()
  local equipments = {}
  for _, slotType in ipairs(RangeEquipLogic.GetRangeSlotTypes()) do
    local slot = Server.InventoryServer:GetSlot(slotType, RangeEquipLogic.GetRangeSlotGroup())
    equipments[slotType] = slot:GetEquipItem()
  end
  return equipments
end

-- Original source @RangeEquipLogic.lua, lines 745-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:ShowRangeEquipProcess]
RangeEquipLogic.ShowRangeEquipProcess = function()
  RangeUtil.TryCancelAiming()
  local equipPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.RangeEquipView)
  Module.Range.Field:SetEquipPanelHandle(equipPanelHandle)
end

-- Original source @RangeEquipLogic.lua, lines 754-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:SetUnlimitedAmmo]
RangeEquipLogic.SetUnlimitedAmmo = function(bUnlimitedAmmo)
  if Server.IrisSafeHouseServer.bUnlimitedAmmo ~= bUnlimitedAmmo then
    Server.IrisSafeHouseServer.bUnlimitedAmmo = bUnlimitedAmmo
    local switchToWeaponType
    if RangeEquipLogic.lastSetWeaponSlotType then
      local slot = Server.InventoryServer:GetSlot(RangeEquipLogic.lastSetWeaponSlotType, RangeEquipLogic.GetRangeSlotGroup())
      switchToWeaponType = slot:GetEquipItem() and RangeEquipLogic.lastSetWeaponSlotType
      RangeEquipLogic.lastSetWeaponSlotType = nil
    end
    if not switchToWeaponType then
      local currentPlayerWeapon = RangeEquipLogic.GetCurrentPlayerWeaponItem(true)
      switchToWeaponType = currentPlayerWeapon and currentPlayerWeapon.InSlot.SlotType
    end
    RangeEquipLogic.SetWeaponConumeType()
    RangeEquipLogic.InitAmmos(false)
  end
end

-- Original source @RangeEquipLogic.lua, lines 775-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:SetWeaponConumeType]
RangeEquipLogic.SetWeaponConumeType = function()
  local character = InGameController:Get():GetGPCharacter()
  local weaponCmp = UE.GameplayBlueprintHelper.FindComponentByClass(character, UE.WeaponManagerComponent)
  for _, slotType in ipairs(RangeEquipLogic.GetRangeSlotTypes()) do
    local targetSlot = Server.InventoryServer:GetSlot(slotType, RangeEquipLogic.GetRangeSlotGroup())
    if targetSlot:IsWeaponSlot() then
      local newWeapon = weaponCmp:GetWeaponByPosition(slotType)
      if newWeapon then
        if Server.IrisSafeHouseServer.bUnlimitedAmmo then
          newWeapon:SetAmmoConumeType(EWeaponConsumeAmmoType.RloadFreeAmmo)
        else
          newWeapon:SetAmmoConumeType(EWeaponConsumeAmmoType.Normal)
        end
      end
    end
  end
end

-- Original source @RangeEquipLogic.lua, lines 795-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:CheackAndPlayFirstEquipAnim]
RangeEquipLogic.CheackAndPlayFirstEquipAnim = function()
  logwarning("RangeEquipLogic.CheackAndPlayFirstEquipAnim")
  Timer.DelayCall(0.2, function()
    local character = InGameController:Get():GetGPCharacter()
    if isvalid(character) then
      USafeHouseRangeUtil.SetWeaponAction(character, true)
      RangeUtil.TryCancelAiming()
      USafeHouseRangeUtil.PlayFirstEquipAnim(character)
    else
      logerror("RangeEquipLogic.CheackAndPlayFirstEquipAnim character is nil！！！")
    end
  end)
end

-- Original source @RangeEquipLogic.lua, lines 809-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeEquipLogic][string:ClearFirstActiveWeapons]
RangeEquipLogic.ClearFirstActiveWeapons = function()
  local character = InGameController:Get():GetGPCharacter()
  if isvalid(character) then
    USafeHouseRangeUtil.ClearFirstActiveWeapons(character)
  end
end

return RangeEquipLogic
