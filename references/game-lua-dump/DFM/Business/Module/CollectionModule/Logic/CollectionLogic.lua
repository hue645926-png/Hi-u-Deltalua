-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.Logic.CollectionLogic
-- Debug sources: @CollectionLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionLogic = {}

-- Original source @CollectionLogic.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:DoSomeThingProcess]
CollectionLogic.DoSomeThingProcess = function(...)
end

-- Original source @CollectionLogic.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ShowMainPanelProcess]
CollectionLogic.ShowMainPanelProcess = function(tabIndex)
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemCollection, UIName2ID.CollectionMainPanel, nil, CollectionLogic.OnMainPanelCreateFinished, nil, tabIndex)
end

-- Original source @CollectionLogic.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:OnMainPanelCreateFinished]
CollectionLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Collection.Field:SetMainPanel(uiIns)
end

-- Original source @CollectionLogic.lua, lines 27-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CloseMainPanelProcess]
CollectionLogic.CloseMainPanelProcess = function()
  local mainPanel = Module.Collection.Field:GetMainPanel()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
    Module.Collection.Field:SetMainPanel(nil)
  end
end

-- Original source @CollectionLogic.lua, lines 36-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetCollectionItems]
CollectionLogic.GetCollectionItems = function(mainTabIndex, subTabIndex)
  local tabInfo = Module.Collection.Field:GetTabInfo()
  local mainTabInfo = tabInfo[mainTabIndex]
  if table.isempty(mainTabInfo) then
    return {}
  end
  local mainTypes = {}
  local subTypes = {}
  if subTabIndex and 0 < subTabIndex and not table.isempty(mainTabInfo.subTabList) then
    local subTabInfo = mainTabInfo.subTabList[subTabIndex]
    if not table.isempty(subTabInfo) then
      if 0 < #mainTabInfo.MainTabToMainTypes and 0 < #subTabInfo.SubTabToMainTypes then
        for index, mainType in ipairs(mainTabInfo.MainTabToMainTypes) do
          if table.contains(subTabInfo.SubTabToMainTypes, mainType) then
            table.insert(mainTypes, mainType)
          end
        end
      else
        mainTypes = mainTabInfo.MainTabToMainTypes
      end
      if 0 < #mainTabInfo.MainTabToSubTypes and 0 < #subTabInfo.SubTabToSubTypes then
        for index, subType in ipairs(mainTabInfo.MainTabToSubTypes) do
          if table.contains(subTabInfo.SubTabToSubTypes, subType) then
            table.insert(subTypes, subType)
          end
        end
      else
        subTypes = mainTabInfo.MainTabToSubTypes
      end
    else
      mainTypes = mainTabInfo.MainTabToMainTypes
      subTypes = mainTabInfo.MainTabToSubTypes
    end
  else
    mainTypes = mainTabInfo.MainTabToMainTypes
    subTypes = mainTabInfo.MainTabToSubTypes
  end
  local items = {}
  for index, mainType in ipairs(mainTypes) do
    if 0 < #subTypes then
      for index, subType in ipairs(subTypes) do
        table.append(items, Server.CollectionServer:GetCollectionItemsByMainTypeOrSubType(mainType, subType))
      end
    else
      table.append(items, Server.CollectionServer:GetCollectionItemsByMainTypeOrSubType(mainType))
    end
  end
  local visibleItems = {}
  for index, item in ipairs(items) do
    if Server.CollectionServer:IsVisibleProp(item.id) == true then
      table.insert(visibleItems, item)
    end
  end
  return visibleItems
end

-- Original source @CollectionLogic.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ResetWeaponListWithSkins]
CollectionLogic.ResetWeaponListWithSkins = function()
  Module.Collection.Field:SetWeaponListWithSkins(nil)
end

-- Original source @CollectionLogic.lua, lines 97-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetWeaponSeriesList]
CollectionLogic.GetWeaponSeriesList = function(tabIndex, bIgnoreVisible)
  local weaponListMap = {}
  local weaponSkinsMap = Server.CollectionServer:GetAllWeaponSkins()
  local weaponSkinIds = table.keys(weaponSkinsMap)
  local bShouldInclude, itemSubType
  for index, skinId in ipairs(weaponSkinIds) do
    bShouldInclude = true
    if not bIgnoreVisible and not Server.CollectionServer:IsVisibleProp(skinId) then
      bShouldInclude = false
    end
    if bShouldInclude then
      local skinDataRow = CollectionLogic.GetWeaponSkinDataRow(skinId)
      if skinDataRow and skinDataRow.BaseWeaponId then
        itemSubType = ItemHelperTool.GetSubTypeById(skinId)
        declare_if_nil(weaponListMap, itemSubType, {
          gunTypeId = itemSubType,
          weapons = {}
        })
        declare_if_nil(weaponListMap[itemSubType].weapons, skinDataRow.BaseWeaponId, skinDataRow.BaseWeaponId)
      end
    end
  end
  local weaponList = {}
  for gunTypeId, weaponSeries in pairs(weaponListMap) do
    weaponSeries.weapons = table.values(weaponSeries.weapons)
    table.sort(weaponSeries.weapons, function(a, b)
      return a < b
    end)
    if tabIndex == 1 or tabIndex == nil then
      table.insert(weaponList, weaponSeries)
    elseif tabIndex == gunTypeId + 1 then
      table.insert(weaponList, weaponSeries)
      break
    end
  end
  table.sort(weaponList, function(a, b)
    return a.gunTypeId < b.gunTypeId
  end)
  return weaponList
end

-- Original source @CollectionLogic.lua, lines 136-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetWeaponPreset]
CollectionLogic.GetWeaponPreset = function()
  local weaponpresentListMap = Module.Collection.Field:GetWeaponPresentListMap()
  if weaponpresentListMap == nil then
    local config = Module.Collection.Config.RecFunctionConfig
    weaponpresentListMap = {}
    for k, data in pairs(config) do
      if data.IsBaseWeapon and data.MPUnlockType ~= 0 then
        local subType = ItemHelperTool.GetSubTypeById(data.DefaultPreset)
        declare_if_nil(weaponpresentListMap, subType, {
          gunTypeId = subType,
          weapons = {}
        })
        declare_if_nil(weaponpresentListMap[subType].weapons, data.RecFunctionId, data.RecFunctionId)
      end
    end
    Module.Collection.Field:SetWeaponPresentListMap(weaponpresentListMap)
  end
  local weaponList = {}
  for gunTypeId, weaponSeries in pairs(weaponpresentListMap) do
    weaponSeries.weapons = table.values(weaponSeries.weapons)
    table.sort(weaponSeries.weapons, function(a, b)
      return a < b
    end)
    table.insert(weaponList, weaponSeries)
  end
  table.sort(weaponList, function(a, b)
    return a.gunTypeId < b.gunTypeId
  end)
  return weaponList
end

-- Original source @CollectionLogic.lua, lines 164-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetWeaponSkins]
CollectionLogic.GetWeaponSkins = function(skinGroup, skinType, baseWeaponId, weaponTypes, qualityTypes, seasonId, bIgnoreInstances, bIgnoreVisible)
  skinGroup = skinGroup or Module.Collection.Config.EItemGroup.Any
  skinType = skinType or Module.Collection.Config.EItemType.Any
  baseWeaponId = baseWeaponId or 0
  weaponTypes = weaponTypes or {}
  seasonId = seasonId or 0
  qualityTypes = qualityTypes or {}
  local weaponSkinItems = {}
  local ownedSkins = Server.CollectionServer:GetOwnedWeaponSkins()
  for skinId, group in pairs(Server.CollectionServer:GetAllWeaponSkins()) do
    if Server.CollectionServer:IsOwnedWeaponSkin(skinId) then
      group = ownedSkins[skinId]
    end
    if (not ((skinGroup ~= Module.Collection.Config.EItemGroup.Owned or not Server.CollectionServer:IsOwnedWeaponSkin(skinId)) and (skinGroup ~= Module.Collection.Config.EItemGroup.NotOwned or Server.CollectionServer:IsOwnedWeaponSkin(skinId))) or skinGroup == Module.Collection.Config.EItemGroup.Any) and (not ((skinType ~= Module.Collection.Config.EItemType.Mystical or not ItemHelperTool.IsMysticalSkin(skinId)) and (skinType ~= Module.Collection.Config.EItemType.Normal or ItemHelperTool.IsMysticalSkin(skinId))) or skinType == Module.Collection.Config.EItemType.Any) and (baseWeaponId == 0 or 0 < baseWeaponId and CollectionLogic.GetBaseWeaponIdFromSkinId(skinId) == baseWeaponId) and (table.isempty(weaponTypes) or table.contains(weaponTypes, ItemHelperTool.GetSubTypeById(skinId))) and (seasonId == 0 or 0 < seasonId and CollectionLogic.GetSeasonIdByPropId(skinId) == seasonId) then
      local skinItems = table.values(group)
      if (table.isempty(qualityTypes) or table.contains(qualityTypes, skinItems[1].quality)) and (bIgnoreVisible or not bIgnoreVisible and Server.CollectionServer:IsVisibleProp(skinId)) then
        if ItemHelperTool.IsMysticalSkin(skinId) then
          if bIgnoreInstances then
            local targetSkinItem = CollectionLogic.GetMysticalSkinTopInstanceById(skinId)
            if targetSkinItem then
              table.insert(weaponSkinItems, targetSkinItem)
            else
              table.append(weaponSkinItems, skinItems)
            end
          else
            table.append(weaponSkinItems, skinItems)
          end
        else
          table.append(weaponSkinItems, skinItems)
        end
      end
    end
  end
  return weaponSkinItems
end

-- Original source @CollectionLogic.lua, lines 219-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalSkinTopInstanceById]
CollectionLogic.GetMysticalSkinTopInstanceById = function(skinId)
  local targetSkinItem
  local ownedWeaponSkins = Server.CollectionServer:GetOwnedWeaponSkins()
  local skinGroup = ownedWeaponSkins[skinId]
  if skinGroup then
    for gid, skinItem in pairs(skinGroup) do
      if CollectionLogic.CheckIfSkinAppliedOnWeapon(skinItem.id, skinItem.gid) then
        targetSkinItem = skinItem
        break
      elseif not targetSkinItem then
        targetSkinItem = skinItem
      elseif skinItem.rawPropInfo.mystical_skin_data.rarity > targetSkinItem.rawPropInfo.mystical_skin_data.rarity then
        targetSkinItem = skinItem
      elseif skinItem.rawPropInfo.mystical_skin_data.rarity == targetSkinItem.rawPropInfo.mystical_skin_data.rarity then
        if skinItem.rawPropInfo.mystical_skin_data.wear < targetSkinItem.rawPropInfo.mystical_skin_data.wear then
          targetSkinItem = skinItem
        elseif skinItem.rawPropInfo.mystical_skin_data.wear == targetSkinItem.rawPropInfo.mystical_skin_data.wear and skinItem.id < targetSkinItem.id then
          targetSkinItem = skinItem
        end
      end
    end
  end
  return targetSkinItem
end

-- Original source @CollectionLogic.lua, lines 248-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalSkinInstanceListById]
CollectionLogic.GetMysticalSkinInstanceListById = function(skinId)
  local mysticalWeaponSkinInstances
  if Server.CollectionServer:IsOwnedWeaponSkin(skinId) then
    local ownedSkins = Server.CollectionServer:GetOwnedWeaponSkins()
    mysticalWeaponSkinInstances = Module.Collection.Field:GetMysticalSkinInstanceList(skinId)
    if #mysticalWeaponSkinInstances == 0 and ownedSkins[skinId] then
      mysticalWeaponSkinInstances = table.values(ownedSkins[skinId])
      if 1 < #mysticalWeaponSkinInstances then
        table.sort(mysticalWeaponSkinInstances, CollectionLogic.MysticalSkinInstanceListSort)
      end
      if 0 < #mysticalWeaponSkinInstances then
        Module.Collection.Field:SetMysticalSkinInstanceList(skinId, mysticalWeaponSkinInstances)
      end
    end
  end
  return mysticalWeaponSkinInstances or {}
end

-- Original source @CollectionLogic.lua, lines 266-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendants]
CollectionLogic.GetPendants = function(pendantGroup, pendantType, baseWeaponId, weaponTypes, qualityTypes, seasonId, bIgnoreInstances)
  pendantGroup = pendantGroup or Module.Collection.Config.EItemGroup.Any
  pendantType = pendantType or Module.Collection.Config.EItemType.Any
  baseWeaponId = baseWeaponId or 0
  seasonId = seasonId or 0
  qualityTypes = qualityTypes or {}
  local pendantItems = {}
  local ownedPendants = Server.CollectionServer:GetOwnedHangings()
  for pendantId, group in pairs(Server.CollectionServer:GetAllHangings()) do
    if Server.CollectionServer:IsOwnedHanging(pendantId) then
      group = ownedPendants[pendantId]
    end
    if (not ((pendantGroup ~= Module.Collection.Config.EItemGroup.Owned or not Server.CollectionServer:IsOwnedHanging(pendantId)) and (pendantGroup ~= Module.Collection.Config.EItemGroup.NotOwned or Server.CollectionServer:IsOwnedHanging(pendantId))) or pendantGroup == Module.Collection.Config.EItemGroup.Any) and (not ((pendantType ~= Module.Collection.Config.EItemType.Mystical or not ItemHelperTool.IsMysticalPendant(pendantId)) and (pendantType ~= Module.Collection.Config.EItemType.Normal or ItemHelperTool.IsMysticalPendant(pendantId))) or pendantType == Module.Collection.Config.EItemType.Any) and (seasonId == 0 or 0 < seasonId and CollectionLogic.GetSeasonIdByPropId(pendantId) == seasonId) then
      local items = table.values(group)
      if (table.isempty(qualityTypes) or table.contains(qualityTypes, items[1].quality)) and Server.CollectionServer:IsVisibleProp(pendantId) then
        if ItemHelperTool.IsMysticalPendant(pendantId) then
          if bIgnoreInstances then
            local targetPendantItem = CollectionLogic.GetMysticalPendantTopInstanceById(pendantId)
            if targetPendantItem then
              table.insert(pendantItems, targetPendantItem)
            else
              table.append(pendantItems, items)
            end
          else
            table.append(pendantItems, items)
          end
        else
          table.append(pendantItems, items)
        end
      end
    end
  end
  return pendantItems
end

-- Original source @CollectionLogic.lua, lines 314-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMandelBricks]
CollectionLogic.GetMandelBricks = function()
  local allMandelBricks = Server.CollectionServer:GetAllMandelBricks()
  local mandelBricks = {}
  for mandelBrickId, mandelBrickInstances in pairs(allMandelBricks) do
    if mandelBrickInstances[0] and Server.CollectionServer:IsVisibleProp(mandelBrickId) then
      table.insert(mandelBricks, mandelBrickInstances[0])
    end
  end
  table.sort(mandelBricks, CollectionLogic.MandelBrickDefaultSort)
  return mandelBricks
end

-- Original source @CollectionLogic.lua, lines 328-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetActivityMandelBricks]
CollectionLogic.GetActivityMandelBricks = function()
  local mandelBricks = Server.CollectionServer:GetCollectionItemsByMainTypeOrSubType(EItemType.Gift, ECollectableType.LotteryBox)
  local tResult = {}
  for index, mandelBrickItem in ipairs(mandelBricks) do
    if Module.Store:IsActivityMandelBrick(mandelBrickItem.id) and mandelBrickItem.num > 0 then
      table.insert(tResult, mandelBrickItem)
    end
  end
  return tResult
end

-- Original source @CollectionLogic.lua, lines 342-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetWeaponSkinDataRow]
CollectionLogic.GetWeaponSkinDataRow = function(skinId)
  return Facade.TableManager:GetRowByKey("WeaponSkin/WeaponSkinDataTable", tostring(skinId))
end

-- Original source @CollectionLogic.lua, lines 346-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMeleeSkinDataRow]
CollectionLogic.GetMeleeSkinDataRow = function(skinId)
  return Facade.TableManager:GetRowByKey("WeaponSkin/MeleeWeaponSkinDataTable", tostring(skinId))
end

-- Original source @CollectionLogic.lua, lines 350-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetDeathBoxSkinDataRow]
CollectionLogic.GetDeathBoxSkinDataRow = function(skinId)
  return Facade.TableManager:GetRowByKey("DeathBoxSkinDataTable", tostring(skinId))
end

-- Original source @CollectionLogic.lua, lines 354-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantDataRow]
CollectionLogic.GetPendantDataRow = function(id)
  return Module.Collection.Config.PendantConfig[tonumber(id)]
end

-- Original source @CollectionLogic.lua, lines 358-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalPendantSuitRow]
CollectionLogic.GetMysticalPendantSuitRow = function(seasonID)
  return Module.Collection.Config.MysticalPendantSuitConfig[tonumber(seasonID)]
end

-- Original source @CollectionLogic.lua, lines 362-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetBaseWeaponIdFromSkinId]
CollectionLogic.GetBaseWeaponIdFromSkinId = function(skinId)
  return Server.CollectionServer:GetBaseWeaponIdBySkinId(skinId)
end

-- Original source @CollectionLogic.lua, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetSeasonIdByPropId]
CollectionLogic.GetSeasonIdByPropId = function(propId)
  return Server.CollectionServer:GetSeasonIdByPropId(propId)
end

-- Original source @CollectionLogic.lua, lines 370-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetOwnedBlueprintItems]
CollectionLogic.GetOwnedBlueprintItems = function()
  return Server.CollectionServer:GetOwnedWeaponSkins()
end

-- Original source @CollectionLogic.lua, lines 375-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsCommonPropAvailableInCurrentMode]
CollectionLogic.IsCommonPropAvailableInCurrentMode = function(item)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    return item.inventory == 3
  end
  if item.inventory == 0 then
    return true
  end
  if CollectionLogic.IsInMp() then
    return item.inventory == 2
  else
    return item.inventory == 1
  end
end

-- Original source @CollectionLogic.lua, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsInMp]
CollectionLogic.IsInMp = function()
  return Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby
end

-- Original source @CollectionLogic.lua, lines 395-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:getWeaponPropFromInventory]
CollectionLogic.getWeaponPropFromInventory = function(weaponId)
  local bInMp = CollectionLogic.IsInMp()
  local bagID, groupID = Server.ArmedForceServer:GetBagIDFromUIContext()
  local weaponProp = Server.InventoryServer:GetWeaponPropInfoByWeaponID(weaponId, bInMp and ESlotGroup.MPApply or ESlotGroup.Player, bagID)
  return weaponProp
end

-- Original source @CollectionLogic.lua, lines 402-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:EquipMeleeWeapon]
CollectionLogic.EquipMeleeWeapon = function(skinId)
  local bInMp = CollectionLogic.IsInMp()
  Module.ArmedForce:TryHandleCIDEquipMeleeItem(skinId, bInMp and ESlotGroup.MPApply or ESlotGroup.Player)
end

-- Original source @CollectionLogic.lua, lines 407-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIfMeleeWeaponEquiped]
CollectionLogic.CheckIfMeleeWeaponEquiped = function(skinId)
  local bInMp = CollectionLogic.IsInMp()
  return Module.ArmedForce:CheckCIDIsMeleeItemEquiped(skinId, bInMp and ESlotGroup.MPApply or ESlotGroup.Player)
end

-- Original source @CollectionLogic.lua, lines 413-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ApplyWeaponSkin]
CollectionLogic.ApplyWeaponSkin = function(weaponId, skinId, skinGid, fCallback)
  local bInMp = CollectionLogic.IsInMp()
  local command = pb.WeaponApplySkinCmd:New()
  if command == nil then
    logerror("CollectionLogic.ApplyWeaponSkin failed, command is nil")
    return
  end
  command.weapon_id = weaponId
  local bagID, groupID = Server.ArmedForceServer:GetBagIDFromUIContext()
  local weaponProp = Server.InventoryServer:GetWeaponPropInfoByWeaponID(weaponId, bInMp and ESlotGroup.MPApply or ESlotGroup.Player, bagID)
  command.weapon_gid = weaponProp ~= nil and weaponProp.gid or nil
  if bInMp then
    command.bag_id = bagID
  else
    command.apply_all = true
  end
  command.pendant_id = WeaponAssemblyTool.GetPendantIDFormPropInfo(weaponProp) or 0
  command.pendant_gid = WeaponAssemblyTool.GetPendantGUIDFormPropInfo(weaponProp) or 0
  if command.pendant_id > 0 then
  end
  command.skin_id = skinId
  command.skin_gid = skinGid
  local datatype = bInMp and 1 or 0
  Server.GunsmithServer:C2SCSWAssemblyApplySkinReq(datatype, command, fCallback)
end

-- Original source @CollectionLogic.lua, lines 440-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:EquipDeathBoxSkin]
CollectionLogic.EquipDeathBoxSkin = function(skinId)
  if skinId == 33020050000 then
    skinId = 0
  end
  Server.CollectionServer:EquipDeathBoxSkin(skinId)
end

-- Original source @CollectionLogic.lua, lines 447-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIsDeathBoxSkinEquipped]
CollectionLogic.CheckIsDeathBoxSkinEquipped = function(skinId)
  if skinId == 33020050000 then
    skinId = 0
  end
  return Server.CollectionServer:CheckIsDeathBoxSkinEquipped(skinId)
end

-- Original source @CollectionLogic.lua, lines 455-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetWeaponSkinsCarring]
CollectionLogic.GetWeaponSkinsCarring = function()
  local slotTypes = {
    ESlotType.Pistrol,
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.MeleeWeapon
  }
  local bInMp = CollectionLogic.IsInMp()
  local skinPropInfoList = {}
  local weaponSlot, weaponItem, appliedSkinId, appliedSkinGid
  for index, slotType in ipairs(slotTypes) do
    weaponSlot = Server.InventoryServer:GetSlot(slotType, bInMp and ESlotGroup.MPApply or ESlotGroup.Player)
    if weaponSlot then
      weaponItem = weaponSlot:GetEquipItem()
      if weaponItem then
        appliedSkinId = nil
        appliedSkinGid = nil
        local weaponProp = weaponItem:GetRawPropInfo()
        if weaponProp then
          appliedSkinId = weaponProp.weapon and weaponProp.weapon.skin_id or 0
          appliedSkinGid = weaponProp.weapon and weaponProp.weapon.skin_gid or 0
        end
        local propInCollection = Server.CollectionServer:GetCollectionPropById(appliedSkinId, appliedSkinGid)
        if propInCollection then
          table.insert(skinPropInfoList, propInCollection)
        end
      end
    end
  end
  return skinPropInfoList
end

-- Original source @CollectionLogic.lua, lines 491-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:getWeaponlist]
CollectionLogic.getWeaponlist = function()
  local _listWeapon = {}
  for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply) do
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    local isWeapon = weaponFeature and weaponFeature:IsWeapon()
    local itemSubType = ItemHelperTool.GetSubTypeById(item.id)
    if isWeapon and itemSubType ~= ItemConfig.EWeaponItemType.Melee and itemSubType ~= ItemConfig.EWeaponItemType.Heavy then
      table.insert(_listWeapon, item)
    end
  end
  local weaponId2UnLockInfoMap = Server.InventoryServer:GetMPWeaponLockedInfoMap()
  for weaponId, unlockInfo in pairs(weaponId2UnLockInfoMap) do
    local itemSubType = ItemHelperTool.GetSubTypeById(weaponId)
    if itemSubType ~= ItemConfig.EWeaponItemType.Melee and itemSubType ~= ItemConfig.EWeaponItemType.Heavy then
      local item = ItemBase:NewIns(weaponId, 0, 0)
      item:ClientSetNum(0)
      table.insert(_listWeapon, item)
    end
  end
  return _listWeapon
end

-- Original source @CollectionLogic.lua, lines 516-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:getWeaponIDlist]
CollectionLogic.getWeaponIDlist = function()
  local weaponIds = Module.Collection.Field:GetWeaponIDList()
  if table.isempty(weaponIds) then
    weaponIds = {}
    for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply) do
      local weaponFeature = item:GetFeature(EFeatureType.Weapon)
      local isWeapon = weaponFeature and weaponFeature:IsWeapon()
      local itemSubType = ItemHelperTool.GetSubTypeById(item.id)
      if isWeapon and itemSubType ~= ItemConfig.EWeaponItemType.Melee and itemSubType ~= ItemConfig.EWeaponItemType.Heavy then
        table.insert(weaponIds, item.id)
      end
    end
    local weaponId2UnLockInfoMap = Server.InventoryServer:GetMPWeaponLockedInfoMap()
    for weaponId, unlockInfo in pairs(weaponId2UnLockInfoMap) do
      local itemSubType = ItemHelperTool.GetSubTypeById(weaponId)
      if itemSubType ~= ItemConfig.EWeaponItemType.Melee and itemSubType ~= ItemConfig.EWeaponItemType.Heavy then
        table.insert(weaponIds, weaponId)
      end
    end
    Module.Collection.Field:SetWeaponIDList(weaponIds)
  end
  return weaponIds
end

-- Original source @CollectionLogic.lua, lines 542-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:getPendantByEquiped]
CollectionLogic.getPendantByEquiped = function(pendantId, pendantGid)
  pendantGid = pendantGid or 0
  local _listWeapon = CollectionLogic.getWeaponlist()
  local bInMp = CollectionLogic.IsInMp()
  local findItem = false
  for k, v in pairs(_listWeapon) do
    local weaponId = v.id
    if bInMp then
      local _defaultWeaponMp = Server.InventoryServer:GetDefaultWeaponSkins()
      if _defaultWeaponMp[weaponId] then
        if _defaultWeaponMp[weaponId].pendant_id == pendantId then
          findItem = true
          break
        end
      else
        local weaponProp = v.rawPropInfo
        if weaponProp == nil then
        elseif pendantGid == 0 then
          if weaponProp.weapon.pendant_id == pendantId then
            findItem = true
            break
          end
        elseif weaponProp.weapon.pendant_id == pendantId and weaponProp.weapon.pendant_gid == pendantGid then
          findItem = true
          break
        end
      end
    else
      local appliedPendantId = Server.InventoryServer:GetWeaponPendantIDFromBaseWeaponID(weaponId)
      if pendantId == 0 then
        if appliedPendantId == pendantId then
          findItem = true
          break
        end
      else
        local appliedPendantGid = Server.InventoryServer:GetWeaponPendantGUIDFromBaseWeaponID(weaponId)
        if appliedPendantId == pendantId and appliedPendantGid == pendantGid then
          findItem = true
          break
        end
      end
    end
  end
  if findItem then
    if ItemHelperTool.IsMysticalPendant(pendantId) then
      if pendantGid == 0 then
        local list = CollectionLogic.GetMysticalPendantInstanceListById(pendantId)
        return list and list[1] or nil
      else
        return Server.CollectionServer:GetHangingIfOwned(pendantId, pendantGid)
      end
    else
      return Server.CollectionServer:GetHangingIfOwned(pendantId, pendantGid)
    end
  end
  return nil
end

-- Original source @CollectionLogic.lua, lines 605-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalPendantInstanceListById]
CollectionLogic.GetMysticalPendantInstanceListById = function(pendantId)
  local mysticalPendantsInstances
  if Server.CollectionServer:IsOwnedHanging(pendantId) then
    local ownedPendants = Server.CollectionServer:GetOwnedHangings()
    mysticalPendantsInstances = table.values(ownedPendants[pendantId])
    if 1 < #mysticalPendantsInstances then
      table.sort(mysticalPendantsInstances, CollectionLogic.MysticalPendantInstanceListSort)
    end
  end
  return mysticalPendantsInstances or {}
end

-- Original source @CollectionLogic.lua, lines 617-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalPendantTopInstanceById]
CollectionLogic.GetMysticalPendantTopInstanceById = function(pendantId)
  local targetPendantItem
  local ownedPendants = Server.CollectionServer:GetOwnedHangings()
  local pendantGroup = ownedPendants[pendantId]
  if pendantGroup then
    for gid, pendantItem in pairs(pendantGroup) do
      if CollectionLogic.CheckIfPendantAppliedOnAnyWeapon(pendantItem.id, pendantItem.gid) then
        targetPendantItem = pendantItem
        break
      elseif not targetPendantItem then
        targetPendantItem = pendantItem
      elseif pendantItem.rawPropInfo.gained_time > targetPendantItem.rawPropInfo.gained_time then
        targetPendantItem = pendantItem
      elseif pendantItem.rawPropInfo.gained_time == targetPendantItem.rawPropInfo.gained_time and pendantItem.id > targetPendantItem.id then
        targetPendantItem = pendantItem
      end
    end
  end
  return targetPendantItem
end

-- Original source @CollectionLogic.lua, lines 642-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:getEquipPendants]
CollectionLogic.getEquipPendants = function()
  local _listWeapon = CollectionLogic.getWeaponlist()
  local _defaultWeaponMp = Server.InventoryServer:GetDefaultWeaponSkins()
  local pendantApplyList = {}
  for k, v in pairs(_listWeapon) do
    local weaponId = v.id
    local bInMp = CollectionLogic.IsInMp()
    if bInMp then
      if _defaultWeaponMp[weaponId] then
        if _defaultWeaponMp[weaponId].pendant_id ~= 0 then
          pendantApplyList[_defaultWeaponMp[weaponId].pendant_id] = _defaultWeaponMp[weaponId].pendant_gid
        end
      else
        local weaponProp = v.rawPropInfo
        if weaponProp == nil then
        elseif weaponProp.weapon.pendant_id ~= 0 then
          pendantApplyList[weaponProp.weapon.pendant_id] = weaponProp.weapon.pendant_gid
        end
      end
    else
      local appliedPendantId = Server.InventoryServer:GetWeaponPendantIDFromBaseWeaponID(weaponId)
      local appliedPendantGid = Server.InventoryServer:GetWeaponPendantGUIDFromBaseWeaponID(weaponId)
      if appliedPendantId ~= 0 then
        pendantApplyList[appliedPendantId] = appliedPendantGid
      end
    end
  end
  return pendantApplyList
end

-- Original source @CollectionLogic.lua, lines 675-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:getWeaponlistByEquipPendant]
CollectionLogic.getWeaponlistByEquipPendant = function(pendantId, pendantGid, aniPendant)
  local _listWeapon = CollectionLogic.getWeaponlist()
  local weaponApplyList = {}
  if CollectionLogic.IsInMp() then
    local _defaultWeaponMp = Server.InventoryServer:GetDefaultWeaponSkins()
    for weaponId, value in pairs(_defaultWeaponMp) do
      if value.pendant_id == pendantId and (value.pendant_gid == pendantGid or aniPendant) then
        for k, weaponItem in pairs(_listWeapon) do
          if weaponId == weaponItem.id and (not weaponItem.rawPropInfo or weaponItem.rawPropInfo.weapon.pendant_id == pendantId and weaponItem.rawPropInfo.weapon.pendant_gid == pendantGid) then
            table.insert(weaponApplyList, weaponItem)
            break
          end
        end
      end
    end
  else
    for k, weaponItem in pairs(_listWeapon) do
      local appliedPendantId = Server.InventoryServer:GetWeaponPendantIDFromBaseWeaponID(weaponItem.id)
      if not pendantGid or aniPendant then
        if appliedPendantId == pendantId then
          table.insert(weaponApplyList, weaponItem)
        end
      else
        local appliedPendantGid = Server.InventoryServer:GetWeaponPendantGUIDFromBaseWeaponID(weaponItem.id)
        if appliedPendantId == pendantId and appliedPendantGid == pendantGid then
          table.insert(weaponApplyList, weaponItem)
        end
      end
    end
  end
  return weaponApplyList
end

-- Original source @CollectionLogic.lua, lines 708-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIfPendantAppliedOnAnyWeapon]
CollectionLogic.CheckIfPendantAppliedOnAnyWeapon = function(pendantId, pendantGid)
  if CollectionLogic.IsInMp() then
    local _defaultWeaponMp = Server.InventoryServer:GetDefaultWeaponSkins()
    for weaponId, value in pairs(_defaultWeaponMp) do
      if value.pendant_id == pendantId and value.pendant_gid == pendantGid then
        return true
      end
    end
  else
    local weaponIds = CollectionLogic.getWeaponIDlist()
    for index, weaponId in ipairs(weaponIds) do
      local appliedPendantId = Server.InventoryServer:GetWeaponPendantIDFromBaseWeaponID(weaponId)
      if not pendantGid then
        if appliedPendantId == pendantId then
          return true
        end
      else
        local appliedPendantGid = Server.InventoryServer:GetWeaponPendantGUIDFromBaseWeaponID(weaponId)
        if appliedPendantId == pendantId and appliedPendantGid == pendantGid then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @CollectionLogic.lua, lines 735-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIfPendantAppliedOnWeapon]
CollectionLogic.CheckIfPendantAppliedOnWeapon = function(weaponId, pendantId, pendantGid)
  if CollectionLogic.IsInMp() then
    local _defaultWeaponMp = Server.InventoryServer:GetDefaultWeaponSkins()
    if _defaultWeaponMp[weaponId] and _defaultWeaponMp[weaponId].pendant_id == pendantId and _defaultWeaponMp[weaponId].pendant_gid == pendantGid then
      return true
    end
  else
    local appliedPendantId = Server.InventoryServer:GetWeaponPendantIDFromBaseWeaponID(weaponId)
    if not pendantGid then
      if appliedPendantId == pendantId then
        return true
      end
    else
      local appliedPendantGid = Server.InventoryServer:GetWeaponPendantGUIDFromBaseWeaponID(weaponId)
      if appliedPendantId == pendantId and appliedPendantGid == pendantGid then
        return true
      end
    end
  end
  return false
end

-- Original source @CollectionLogic.lua, lines 757-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIfSkinAppliedOnWeapon]
CollectionLogic.CheckIfSkinAppliedOnWeapon = function(skinId, skinGid, res)
  skinGid = skinGid or 0
  local weaponId = CollectionLogic.GetBaseWeaponIdFromSkinId(skinId)
  local bInMp = CollectionLogic.IsInMp()
  if res and res.result then
    return res.result == 0
  elseif bInMp then
    local weaponProp = CollectionLogic.getWeaponPropFromInventory(weaponId)
    if weaponProp == nil then
    elseif not skinGid then
      return weaponProp.weapon.skin_id == skinId
    else
      return weaponProp.weapon.skin_id == skinId and weaponProp.weapon.skin_gid == skinGid
    end
  else
    local appliedSkinId = Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(weaponId)
    if not skinGid then
      return appliedSkinId == skinId
    else
      local appliedSkinGid = Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(weaponId)
      return appliedSkinId == skinId and appliedSkinGid == skinGid
    end
  end
  return false
end

-- Original source @CollectionLogic.lua, lines 786-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:EquipPendantAllModeByWeaponList]
CollectionLogic.EquipPendantAllModeByWeaponList = function(weaponItems, pendantId, pendantGid)
  local mpCommands = {}
  local solCommands = {}
  for _, weaponItem in pairs(weaponItems) do
    local mpCommand = pb.WeaponApplySkinCmd:New()
    local solCommand = pb.WeaponApplySkinCmd:New()
    if mpCommand == nil or solCommand == nil then
      return
    end
    mpCommand.weapon_id = weaponItem.id
    mpCommand.weapon_gid = weaponItem.gid
    solCommand.weapon_id = weaponItem.id
    solCommand.weapon_gid = weaponItem.gid
    local bagID, groupID = Server.ArmedForceServer:GetBagIDFromUIContext()
    local weaponProp = Server.InventoryServer:GetWeaponPropInfoByWeaponID(weaponItem.id, ESlotGroup.MPApply, bagID)
    if weaponProp and weaponProp.weapon then
      mpCommand.skin_id = weaponProp.weapon.skin_id
      mpCommand.skin_gid = weaponProp.weapon.skin_gid
    end
    local appliedSkinId = Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(weaponItem.id)
    local appliedSkinGid = Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(weaponItem.id)
    solCommand.skin_id = appliedSkinId
    solCommand.skin_gid = appliedSkinGid
    mpCommand.pendant_id = pendantId
    mpCommand.pendant_gid = pendantGid
    mpCommand.pendant_apply_all = true
    solCommand.pendant_id = pendantId
    solCommand.pendant_gid = pendantGid
    solCommand.pendant_apply_all = true
    table.insert(mpCommands, mpCommand)
    table.insert(solCommands, solCommand)
  end
  Server.GunsmithServer:C2SCSWAssemblyApplySkinReqByCommonds(0, solCommands)
  Server.GunsmithServer:C2SCSWAssemblyApplySkinReqByCommonds(1, mpCommands)
end

-- Original source @CollectionLogic.lua, lines 823-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:EquipPendant]
CollectionLogic.EquipPendant = function(weaponId, weaponSkinId, weaponSkinGid, pendantId, pendantGid)
  local bInMp = CollectionLogic.IsInMp()
  local command = pb.WeaponApplySkinCmd:New()
  if command == nil then
    return
  end
  command.weapon_id = weaponId
  local bagID, groupID = Server.ArmedForceServer:GetBagIDFromUIContext()
  local weaponProp = Server.InventoryServer:GetWeaponPropInfoByWeaponID(weaponId, bInMp and ESlotGroup.MPApply or ESlotGroup.Player, bagID)
  command.weapon_gid = weaponProp ~= nil and weaponProp.gid or nil
  if bInMp then
    command.bag_id = bagID
  else
    command.apply_all = true
  end
  command.skin_id = weaponSkinId
  command.skin_gid = weaponSkinGid
  command.pendant_id = pendantId
  command.pendant_gid = pendantGid
  local datatype = bInMp and 1 or 0
  Server.GunsmithServer:C2SCSWAssemblyApplySkinReq(datatype, command)
end

-- Original source @CollectionLogic.lua, lines 846-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:FilterCommonPropBySortMode]
CollectionLogic.FilterCommonPropBySortMode = function(props, sortMode)
  local filteredProps = {}
  local subTypes = ESortMode2ItemSubType[sortMode]
  if not table.isempty(subTypes) then
    local collectionItemsSub = {}
    if 0 < #subTypes then
      for _, subType in ipairs(subTypes) do
        for index, prop in ipairs(props) do
          if 0 <= subType then
            if prop.itemSubType == subType then
              table.insert(filteredProps, prop)
            end
          elseif prop.itemSubType ~= subType * -1 then
            table.insert(filteredProps, prop)
          end
        end
      end
    else
      filteredProps = props
    end
  end
  return filteredProps
end

-- Original source @CollectionLogic.lua, lines 873-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IDSort]
CollectionLogic.IDSort = function(a, b)
  return a.id < b.id
end

-- Original source @CollectionLogic.lua, lines 877-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MandelBrickDefaultSort]
CollectionLogic.MandelBrickDefaultSort = function(a, b)
  local seasonIdA = CollectionLogic.GetSeasonIdByPropId(a.id)
  local seasonIdB = CollectionLogic.GetSeasonIdByPropId(b.id)
  if seasonIdA ~= seasonIdB then
    local bAIsInCurrentSeason = seasonIdA >= Server.BattlePassServer:GetSeasonID()
    local bBIsInCurrentSeason = seasonIdB >= Server.BattlePassServer:GetSeasonID()
    if bAIsInCurrentSeason ~= bBIsInCurrentSeason then
      return seasonIdA >= seasonIdB
    end
  end
  local bOwnedA = Server.CollectionServer:IsOwnedMandelBrick(a.id)
  local bOwnedB = Server.CollectionServer:IsOwnedMandelBrick(b.id)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.sortWeight ~= b.sortWeight then
    return a.sortWeight > b.sortWeight
  end
  return a.id > b.id
end

-- Original source @CollectionLogic.lua, lines 901-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:DeathBoxSkinDefaultSort]
CollectionLogic.DeathBoxSkinDefaultSort = function(a, b)
  local bOwnedA = Server.CollectionServer:IsOwnedDeathBoxSkin(a.id)
  local bOwnedB = Server.CollectionServer:IsOwnedDeathBoxSkin(b.id)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  local seasonIdA = CollectionLogic.GetSeasonIdByPropId(a.id)
  local seasonIdB = CollectionLogic.GetSeasonIdByPropId(b.id)
  if seasonIdA ~= seasonIdB then
    return seasonIdA > seasonIdB
  end
  local gainedTimeA = a.rawPropInfo.gained_time
  local gainedTimeB = b.rawPropInfo.gained_time
  if gainedTimeA ~= gainedTimeB then
    return gainedTimeA > gainedTimeB
  end
  return a.id < b.id
end

-- Original source @CollectionLogic.lua, lines 923-938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:DefaultSort]
CollectionLogic.DefaultSort = function(a, b)
  local bHasReddotA = Server.CollectionServer:IsPropWithRedDot(a.id)
  local bHasReddotB = Server.CollectionServer:IsPropWithRedDot(b.id)
  if bHasReddotA ~= bHasReddotB then
    return bHasReddotA
  end
  local bAvailableA = CollectionLogic.IsCommonPropAvailableInCurrentMode(a)
  local bAvailableB = CollectionLogic.IsCommonPropAvailableInCurrentMode(b)
  if bAvailableA ~= bAvailableB then
    return bAvailableA
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  return a.id < b.id
end

-- Original source @CollectionLogic.lua, lines 944-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MeleeWeaponSkinReleaseTimeSortDecend]
CollectionLogic.MeleeWeaponSkinReleaseTimeSortDecend = function(a, b)
  return a.id > b.id
end

-- Original source @CollectionLogic.lua, lines 948-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinGainTimeSortAscend]
CollectionLogic.WeaponSkinGainTimeSortAscend = function(a, b)
  local bOwnedA = Server.CollectionServer:IsOwnedWeaponSkin(a.id, a.gid) or Server.CollectionServer:IsOwnedMeleeSkin(a.id)
  local bOwnedB = Server.CollectionServer:IsOwnedWeaponSkin(b.id, b.gid) or Server.CollectionServer:IsOwnedMeleeSkin(b.id)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  if bOwnedA then
    local gainedTimeA = a.rawPropInfo.gained_time
    local gainedTimeB = b.rawPropInfo.gained_time
    if gainedTimeA ~= gainedTimeB then
      return gainedTimeA < gainedTimeB
    end
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  return a.gid < b.gid
end

-- Original source @CollectionLogic.lua, lines 970-990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinGainTimeSortDecend]
CollectionLogic.WeaponSkinGainTimeSortDecend = function(a, b)
  local bOwnedA = Server.CollectionServer:IsOwnedWeaponSkin(a.id, a.gid) or Server.CollectionServer:IsOwnedMeleeSkin(a.id)
  local bOwnedB = Server.CollectionServer:IsOwnedWeaponSkin(b.id, b.gid) or Server.CollectionServer:IsOwnedMeleeSkin(b.id)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  if bOwnedA then
    local gainedTimeA = a.rawPropInfo.gained_time
    local gainedTimeB = b.rawPropInfo.gained_time
    if gainedTimeA ~= gainedTimeB then
      return gainedTimeA > gainedTimeB
    end
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  return a.gid < b.gid
end

-- Original source @CollectionLogic.lua, lines 992-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinQualitySortAscend]
CollectionLogic.WeaponSkinQualitySortAscend = function(a, b)
  local bOwnedA = Server.CollectionServer:IsOwnedWeaponSkin(a.id, a.gid) or Server.CollectionServer:IsOwnedMeleeSkin(a.id)
  local bOwnedB = Server.CollectionServer:IsOwnedWeaponSkin(b.id, b.gid) or Server.CollectionServer:IsOwnedMeleeSkin(b.id)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  if a.quality ~= b.quality then
    return a.quality < b.quality
  end
  if bOwnedA then
    local gainedTimeA = a.rawPropInfo.gained_time
    local gainedTimeB = b.rawPropInfo.gained_time
    if gainedTimeA ~= gainedTimeB then
      return gainedTimeA < gainedTimeB
    end
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  return a.gid < b.gid
end

-- Original source @CollectionLogic.lua, lines 1014-1034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinQualitySortDecend]
CollectionLogic.WeaponSkinQualitySortDecend = function(a, b)
  local bOwnedA = Server.CollectionServer:IsOwnedWeaponSkin(a.id, a.gid) or Server.CollectionServer:IsOwnedMeleeSkin(a.id)
  local bOwnedB = Server.CollectionServer:IsOwnedWeaponSkin(b.id, b.gid) or Server.CollectionServer:IsOwnedMeleeSkin(b.id)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if bOwnedA then
    local gainedTimeA = a.rawPropInfo.gained_time
    local gainedTimeB = b.rawPropInfo.gained_time
    if gainedTimeA ~= gainedTimeB then
      return gainedTimeA > gainedTimeB
    end
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  return a.gid < b.gid
end

-- Original source @CollectionLogic.lua, lines 1036-1068.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinFirearmSortDecend]
CollectionLogic.WeaponSkinFirearmSortDecend = function(a, b)
  local bHasReddotA = Server.CollectionServer:IsPropWithRedDot(a.id)
  local bHasReddotB = Server.CollectionServer:IsPropWithRedDot(b.id)
  if bHasReddotA ~= bHasReddotB then
    return bHasReddotA
  end
  local baseWeaponIdA = CollectionLogic.GetBaseWeaponIdFromSkinId(a.id)
  local baseWeaponIdB = CollectionLogic.GetBaseWeaponIdFromSkinId(b.id)
  if baseWeaponIdA ~= baseWeaponIdB then
    return baseWeaponIdA < baseWeaponIdB
  end
  local bOwnedA = Server.CollectionServer:IsOwnedWeaponSkin(a.id, a.gid)
  local bOwnedB = Server.CollectionServer:IsOwnedWeaponSkin(b.id, b.gid)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  local bIsMysticalA = ItemHelperTool.IsMysticalSkin(a.id)
  local bIsMysticalB = ItemHelperTool.IsMysticalSkin(b.id)
  if bIsMysticalA ~= bIsMysticalB then
    return bIsMysticalA
  end
  if bOwnedA then
    local gainedTimeA = a.rawPropInfo.gained_time
    local gainedTimeB = b.rawPropInfo.gained_time
    if gainedTimeA ~= gainedTimeB then
      return gainedTimeA > gainedTimeB
    end
  end
  return a.id > b.id
end

-- Original source @CollectionLogic.lua, lines 1070-1102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinFirearmSortAscend]
CollectionLogic.WeaponSkinFirearmSortAscend = function(a, b)
  local bHasReddotA = Server.CollectionServer:IsPropWithRedDot(a.id)
  local bHasReddotB = Server.CollectionServer:IsPropWithRedDot(b.id)
  if bHasReddotA ~= bHasReddotB then
    return bHasReddotA
  end
  local baseWeaponIdA = CollectionLogic.GetBaseWeaponIdFromSkinId(a.id)
  local baseWeaponIdB = CollectionLogic.GetBaseWeaponIdFromSkinId(b.id)
  if baseWeaponIdA ~= baseWeaponIdB then
    return baseWeaponIdA > baseWeaponIdB
  end
  local bOwnedA = Server.CollectionServer:IsOwnedWeaponSkin(a.id, a.gid)
  local bOwnedB = Server.CollectionServer:IsOwnedWeaponSkin(b.id, b.gid)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  local bIsMysticalA = ItemHelperTool.IsMysticalSkin(a.id)
  local bIsMysticalB = ItemHelperTool.IsMysticalSkin(b.id)
  if bIsMysticalA ~= bIsMysticalB then
    return bIsMysticalA
  end
  if bOwnedA then
    local gainedTimeA = a.rawPropInfo.gained_time
    local gainedTimeB = b.rawPropInfo.gained_time
    if gainedTimeA ~= gainedTimeB then
      return gainedTimeA > gainedTimeB
    end
  end
  return a.id > b.id
end

-- Original source @CollectionLogic.lua, lines 1104-1159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinInCamouflageSort]
CollectionLogic.WeaponSkinInCamouflageSort = function(a, b)
  local bHasReddotA = Server.CollectionServer:IsTaskSkinWithRedDot(a.id)
  local bHasReddotB = Server.CollectionServer:IsTaskSkinWithRedDot(b.id)
  if bHasReddotA ~= bHasReddotB then
    return bHasReddotA
  end
  local weaponTypeA = a.itemSubType
  local weaponTypeB = b.itemSubType
  if weaponTypeA ~= weaponTypeB then
    return weaponTypeA < weaponTypeB
  end
  local bOwnedA = Server.CollectionServer:IsOwnedWeaponSkin(a.id)
  local bOwnedB = Server.CollectionServer:IsOwnedWeaponSkin(b.id)
  if bOwnedA ~= bOwnedB then
    return not bOwnedA
  end
  local skinTaskInfoA = Server.CollectionServer:GetSkinTaskInfoBySkinId(a.id)
  local skinTaskInfoB = Server.CollectionServer:GetSkinTaskInfoBySkinId(b.id)
  local progressA = 0
  local progressB = 0
  if CollectionLogic.IsInMp() then
    for index, taskInfo in ipairs(skinTaskInfoA.MP_TaskInfo.pre_Tasks) do
      progressA = progressA + taskInfo.curValue / taskInfo.maxValue
    end
    for index, taskInfo in ipairs(skinTaskInfoA.MP_TaskInfo.tasks) do
      progressA = progressA + taskInfo.curValue / taskInfo.maxValue
    end
    for index, taskInfo in ipairs(skinTaskInfoB.MP_TaskInfo.pre_Tasks) do
      progressB = progressB + taskInfo.curValue / taskInfo.maxValue
    end
    for index, taskInfo in ipairs(skinTaskInfoB.MP_TaskInfo.tasks) do
      progressB = progressB + taskInfo.curValue / taskInfo.maxValue
    end
  else
    for index, taskInfo in ipairs(skinTaskInfoA.SOL_TaskInfo.pre_Tasks) do
      progressA = progressA + taskInfo.curValue / taskInfo.maxValue
    end
    for index, taskInfo in ipairs(skinTaskInfoA.SOL_TaskInfo.tasks) do
      progressA = progressA + taskInfo.curValue / taskInfo.maxValue
    end
    for index, taskInfo in ipairs(skinTaskInfoB.SOL_TaskInfo.pre_Tasks) do
      progressB = progressB + taskInfo.curValue / taskInfo.maxValue
    end
    for index, taskInfo in ipairs(skinTaskInfoB.SOL_TaskInfo.tasks) do
      progressB = progressB + taskInfo.curValue / taskInfo.maxValue
    end
  end
  if progressA ~= progressB then
    return progressA > progressB
  end
  local baseWeaponIdA = CollectionLogic.GetBaseWeaponIdFromSkinId(a.id)
  local baseWeaponIdB = CollectionLogic.GetBaseWeaponIdFromSkinId(b.id)
  if baseWeaponIdA ~= baseWeaponIdB then
    return baseWeaponIdA < baseWeaponIdB
  end
end

-- Original source @CollectionLogic.lua, lines 1161-1182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinInMasterSort]
CollectionLogic.WeaponSkinInMasterSort = function(a, b)
  local bHasReddotA = Server.CollectionServer:IsTaskSkinWithRedDot(a.id)
  local bHasReddotB = Server.CollectionServer:IsTaskSkinWithRedDot(b.id)
  if bHasReddotA ~= bHasReddotB then
    return bHasReddotA
  end
  local bOwnedA = Server.CollectionServer:IsOwnedWeaponSkin(a.id)
  local bOwnedB = Server.CollectionServer:IsOwnedWeaponSkin(b.id)
  if bOwnedA ~= bOwnedB then
    return not bOwnedA
  end
  local weaponTypeA = a.itemSubType
  local weaponTypeB = b.itemSubType
  if weaponTypeA ~= weaponTypeB then
    return weaponTypeA < weaponTypeB
  end
  local baseWeaponIdA = CollectionLogic.GetBaseWeaponIdFromSkinId(a.id)
  local baseWeaponIdB = CollectionLogic.GetBaseWeaponIdFromSkinId(b.id)
  if baseWeaponIdA ~= baseWeaponIdB then
    return baseWeaponIdA < baseWeaponIdB
  end
end

-- Original source @CollectionLogic.lua, lines 1184-1196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:WeaponSkinTaskSort]
CollectionLogic.WeaponSkinTaskSort = function(a, b)
  local bDoneA = a.curValue == a.maxValue
  local bDoneB = b.curValue == b.maxValue
  if bDoneA ~= bDoneB then
    return not bDoneA
  end
  local taskProgressA = a.curValue / a.maxValue
  local taskProgressB = b.curValue / b.maxValue
  if taskProgressA ~= taskProgressB then
    return taskProgressA > taskProgressB
  end
  return a.goalId < b.goalId
end

-- Original source @CollectionLogic.lua, lines 1198-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CamouflageSort]
CollectionLogic.CamouflageSort = function(a, b)
  if a.seasonId ~= b.seasonId then
    return a.seasonId > b.seasonId
  end
  local bIsActivatedA = Server.CollectionServer:CheckIsActivatedCamouflageById(a.patternId)
  local bIsActivatedB = Server.CollectionServer:CheckIsActivatedCamouflageById(b.patternId)
  if bIsActivatedA ~= bIsActivatedB then
    return bIsActivatedA
  end
  return a.patternId > b.patternId
end

-- Original source @CollectionLogic.lua, lines 1210-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:HangingsDefaultSort]
CollectionLogic.HangingsDefaultSort = function(a, b)
  local bHasReddotA = Server.CollectionServer:IsPropWithRedDot(a.id)
  local bHasReddotB = Server.CollectionServer:IsPropWithRedDot(b.id)
  if bHasReddotA ~= bHasReddotB then
    return bHasReddotA
  end
  local bOwnedA = Server.CollectionServer:IsOwnedHanging(a.id, a.gid)
  local bOwnedB = Server.CollectionServer:IsOwnedHanging(b.id, b.gid)
  if bOwnedA ~= bOwnedB then
    return bOwnedA
  end
  local bRedA = a.quality == ItemConfig.EWeaponSkinQualityType.Red
  local bRedB = b.quality == ItemConfig.EWeaponSkinQualityType.Red
  if bRedA ~= bRedB then
    return bRedA
  end
  local bPlusA = ItemHelperTool.GetQualityTypeById(a.id) == Module.ItemDetail.Config.MysticalPendantPlusId
  local bPlusB = ItemHelperTool.GetQualityTypeById(b.id) == Module.ItemDetail.Config.MysticalPendantPlusId
  if bPlusA ~= bPlusB then
    return bPlusA
  end
  if a.quality == b.quality then
    local bIsMysticalA = ItemHelperTool.IsMysticalPendant(a.id)
    local bIsMysticalB = ItemHelperTool.IsMysticalPendant(b.id)
    if bIsMysticalA == bIsMysticalB then
      local pendantConfig = Module.Collection.Config.PendantConfig
      local seasonIDA = pendantConfig:GetRowField(a.id, "SeasonID")
      local seasonIDB = pendantConfig:GetRowField(b.id, "SeasonID")
      if seasonIDA == seasonIDB then
        return a.id > b.id
      else
        return seasonIDA > seasonIDB
      end
    else
      return bIsMysticalA
    end
  else
    return a.quality > b.quality
  end
end

-- Original source @CollectionLogic.lua, lines 1252-1288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalPendantRaritySortDecend]
CollectionLogic.MysticalPendantRaritySortDecend = function(a, b)
  local propA = a.rawPropInfo
  local propB = b.rawPropInfo
  if propA and propB then
    if propA.mystical_pendant_data and propB.mystical_pendant_data then
      local rarityA = propA.mystical_pendant_data.show[1].rarity
      local rarityB = propB.mystical_pendant_data.show[1].rarity
      if rarityA and rarityB then
        if rarityA ~= rarityB then
          return rarityA > rarityB
        end
      elseif not rarityA then
        return false
      elseif not rarityB then
        return true
      end
      local wearA = propA.mystical_pendant_data.wear
      local wearB = propB.mystical_pendant_data.wear
      if wearA and wearB then
        return wearA < wearB
      elseif not wearA then
        return true
      elseif not wearB then
        return false
      end
    elseif not propA.mystical_pendant_data then
      return false
    elseif not propB.mystical_pendant_data then
      return true
    end
  elseif not propA then
    return false
  elseif not propB then
    return true
  end
  return a.id < b.id
end

-- Original source @CollectionLogic.lua, lines 1291-1303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalPendantInstanceListSort]
CollectionLogic.MysticalPendantInstanceListSort = function(a, b)
  local bEquipedA = CollectionLogic.CheckIfPendantAppliedOnAnyWeapon(a.id, a.gid)
  local bEquipedB = CollectionLogic.CheckIfPendantAppliedOnAnyWeapon(b.id, b.gid)
  if bEquipedA ~= bEquipedB then
    return bEquipedA
  end
  local gainedTimeA = a.rawPropInfo.gained_time
  local gainedTimeB = b.rawPropInfo.gained_time
  if gainedTimeA ~= gainedTimeB then
    return gainedTimeA > gainedTimeB
  end
  return a.id > b.id
end

-- Original source @CollectionLogic.lua, lines 1306-1347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalSkinInstanceListSort]
CollectionLogic.MysticalSkinInstanceListSort = function(a, b)
  local appliedA = CollectionLogic.CheckIfSkinAppliedOnWeapon(a.id, a.gid)
  if appliedA then
    return true
  else
    local appliedB = CollectionLogic.CheckIfSkinAppliedOnWeapon(a.id, b.gid)
    if appliedB then
      return false
    end
  end
  local propA = a.rawPropInfo
  local propB = b.rawPropInfo
  if propA and propB then
    if propA.mystical_skin_data and propB.mystical_skin_data then
      if propA.mystical_skin_data.rarity and propB.mystical_skin_data.rarity then
        if propA.mystical_skin_data.rarity ~= propB.mystical_skin_data.rarity then
          return propA.mystical_skin_data.rarity > propB.mystical_skin_data.rarity
        end
      elseif not propA.mystical_skin_data.rarity then
        return false
      elseif not propB.mystical_skin_data.rarity then
        return true
      end
      if propA.mystical_skin_data.wear and propB.mystical_skin_data.wear then
        return propA.mystical_skin_data.wear < propB.mystical_skin_data.wear
      elseif not propA.mystical_skin_data.wear then
        return true
      elseif not propB.mystical_skin_data.wear then
        return false
      end
    elseif not propA.mystical_skin_data then
      return false
    elseif not propB.mystical_skin_data then
      return true
    end
  elseif not propA then
    return false
  elseif not propB then
    return true
  end
  return a.id < b.id
end

-- Original source @CollectionLogic.lua, lines 1350-1365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalSkinQualitySortAscend]
CollectionLogic.MysticalSkinQualitySortAscend = function(a, b)
  if a.quality ~= b.quality then
    return a.quality < b.quality
  end
  local wearA = a.rawPropInfo.mystical_skin_data.wear
  local wearB = b.rawPropInfo.mystical_skin_data.wear
  if wearA ~= wearB then
    return wearA > wearB
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1368-1383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalSkinQualitySortDecend]
CollectionLogic.MysticalSkinQualitySortDecend = function(a, b)
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  local wearA = a.rawPropInfo.mystical_skin_data.wear
  local wearB = b.rawPropInfo.mystical_skin_data.wear
  if wearA ~= wearB then
    return wearA > wearB
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1386-1401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalSkinWearSortAscend]
CollectionLogic.MysticalSkinWearSortAscend = function(a, b)
  local wearA = a.rawPropInfo.mystical_skin_data.wear
  local wearB = b.rawPropInfo.mystical_skin_data.wear
  if wearA ~= wearB then
    return wearA < wearB
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1404-1419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalSkinWearSortDecend]
CollectionLogic.MysticalSkinWearSortDecend = function(a, b)
  local wearA = a.rawPropInfo.mystical_skin_data.wear
  local wearB = b.rawPropInfo.mystical_skin_data.wear
  if wearA ~= wearB then
    return wearA > wearB
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1421-1436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalSkinGainTimeSortAscend]
CollectionLogic.MysticalSkinGainTimeSortAscend = function(a, b)
  local gainedTimeA = a.rawPropInfo.gained_time
  local gainedTimeB = b.rawPropInfo.gained_time
  if gainedTimeA ~= gainedTimeB then
    return gainedTimeA < gainedTimeB
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1438-1453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalSkinGainTimeSortDecend]
CollectionLogic.MysticalSkinGainTimeSortDecend = function(a, b)
  local gainedTimeA = a.rawPropInfo.gained_time
  local gainedTimeB = b.rawPropInfo.gained_time
  if gainedTimeA ~= gainedTimeB then
    return gainedTimeA > gainedTimeB
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1455-1482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalPendantQualitySortAscend]
CollectionLogic.MysticalPendantQualitySortAscend = function(a, b)
  if a.quality ~= b.quality then
    return a.quality < b.quality
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  local propA = a.rawPropInfo
  local propB = b.rawPropInfo
  if propA and propB then
    if propA.gained_time and propB.gained_time then
      if propA.gained_time ~= propB.gained_time then
        return propA.gained_time < propB.gained_time
      end
    elseif not propA.gained_time then
      return false
    elseif not propB.gained_time then
      return true
    end
  elseif not propA then
    return false
  elseif not propB then
    return true
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1485-1512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalPendantQualitySortDecend]
CollectionLogic.MysticalPendantQualitySortDecend = function(a, b)
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  local propA = a.rawPropInfo
  local propB = b.rawPropInfo
  if propA and propB then
    if propA.gained_time and propB.gained_time then
      if propA.gained_time ~= propB.gained_time then
        return propA.gained_time < propB.gained_time
      end
    elseif not propA.gained_time then
      return false
    elseif not propB.gained_time then
      return true
    end
  elseif not propA then
    return false
  elseif not propB then
    return true
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1514-1541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalPendantGainTimeSortAscend]
CollectionLogic.MysticalPendantGainTimeSortAscend = function(a, b)
  local propA = a.rawPropInfo
  local propB = b.rawPropInfo
  if propA and propB then
    if propA.gained_time and propB.gained_time then
      if propA.gained_time ~= propB.gained_time then
        return propA.gained_time < propB.gained_time
      end
    elseif not propA.gained_time then
      return false
    elseif not propB.gained_time then
      return true
    end
  elseif not propA then
    return false
  elseif not propB then
    return true
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1543-1570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:MysticalPendantGainTimeSortDecend]
CollectionLogic.MysticalPendantGainTimeSortDecend = function(a, b)
  local propA = a.rawPropInfo
  local propB = b.rawPropInfo
  if propA and propB then
    if propA.gained_time and propB.gained_time then
      if propA.gained_time ~= propB.gained_time then
        return propA.gained_time > propB.gained_time
      end
    elseif not propA.gained_time then
      return true
    elseif not propB.gained_time then
      return false
    end
  elseif not propA then
    return true
  elseif not propB then
    return false
  end
  if a.id ~= b.id then
    return a.id < b.id
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.gid ~= b.gid then
    return a.gid < b.gid
  end
end

-- Original source @CollectionLogic.lua, lines 1572-1649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UseCollectionProp]
CollectionLogic.UseCollectionProp = function(item, prizes, bEquipWhenUnboxing, equipItemGroups)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return
  end
  local rawExpireInfo = Server.CollectionServer:GetPropExpireInfo(item.id)
  if rawExpireInfo and 0 < #rawExpireInfo then
    local currentTimestamp = Facade.ClockManager:GetServerTimestamp()
    local bPropExpired = true
    for index, info in ipairs(rawExpireInfo) do
      if currentTimestamp < info.expireTime then
        bPropExpired = false
        break
      end
    end
    if bPropExpired == true then
      Server.CollectionServer:RemoveExpiredPropLocally(item, true)
      Module.CommonTips:ShowSimpleTip(Module.Collection.Config.Loc.UseExpiredPropTip)
      return
    end
  end
  if item.itemSubType == ECollectableType.RenameCard then
    Facade.UIManager:AsyncShowUI(UIName2ID.CollectionChangeNameView, nil, self, item)
  elseif item.itemSubType == ECollectableType.ActCardSafeBox or item.itemSubType == ECollectableType.ActCardPack then
    local activatingTable = Facade.TableManager:GetTable("SafeAndCardPackActivatingConfig")
    local activatingDataRow
    if activatingTable then
      for key, activatingData in pairs(activatingTable) do
        if tonumber(activatingData.TheActivating) == item.id then
          activatingDataRow = activatingData
          break
        end
      end
    end
    local activeTime = 0
    if activatingDataRow ~= nil then
      activeTime = activatingDataRow.ActiveTime
      if activeTime == 0 and 0 < activatingDataRow.EndTime then
        activeTime = activatingDataRow.EndTime > Facade.ClockManager:GetServerTimestamp() and activatingDataRow.EndTime or 0
      end
    end
    if 0 < activeTime or activeTime == -1 then
      Facade.UIManager:AsyncShowUI(UIName2ID.CollectionActivationCard, nil, self, item, true)
    else
      Module.CommonTips:ShowSimpleTip(Module.Collection.Config.Loc.ActCardInvalidTip)
    end
  elseif item.itemSubType == ECollectableType.SelectivePackage then
    Facade.UIManager:AsyncShowUI(UIName2ID.CollectionSelectivePackagePop, nil, self, item, prizes)
  elseif item.itemSubType == ECollectableType.FullArmedPackage then
    if bEquipWhenUnboxing == true then
      Facade.UIManager:AsyncShowUI(UIName2ID.CollectionEquipItems, nil, self, item, equipItemGroups)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.CollectionPackagePop, nil, self, item, prizes)
    end
  elseif item.itemSubType == ECollectableType.SuitPackage or item.itemSubType == ECollectableType.RandomPackage then
    Facade.UIManager:AsyncShowUI(UIName2ID.CollectionPackagePop, nil, self, item, prizes)
  elseif item.itemSubType == ECollectableType.RandomLottery then
    local items = {item}
    local nums = {1}
    local group_ids = {}
    local prop_ids = {}
    CollectionLogic.RequestOpenBox(items, nums, group_ids, prop_ids, false)
  elseif item.itemSubType == ECollectableType.RightsCard then
    local items = {item}
    local nums = {1}
    CollectionLogic.RequestUseProp(items, nums)
  elseif item.itemSubType == ECollectableType.MissionFileExpCard or item.itemSubType == ECollectableType.BattleDoubleLevelExpCard or item.itemSubType == ECollectableType.BattleDoubleWeaponExpCard or item.itemSubType == ECollectableType.BattleDoubleTournamentExpCard or item.itemSubType == ECollectableType.BattlePointProtectiveCard then
    Facade.UIManager:AsyncShowUI(UIName2ID.CollectionActivationCard, nil, self, item)
  elseif item.itemSubType == ECollectableType.MissionFileActivateCard then
    Server.CollectionServer:DoUseMissionFileActivateCard(item)
  elseif item.itemSubType == ECollectableType.LuckyChest then
    Module.Collection:OpenLuckyChestMainPanel(item.id, Server.CollectionServer:GetLuckChestRemainSpinsByChestId(item.id))
  end
end

-- Original source @CollectionLogic.lua, lines 1652-1654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:RequestUseProp]
CollectionLogic.RequestUseProp = function(items, nums, fCallbackIns)
  Server.CollectionServer:DoUseMultiItems(items, nums, {}, {}, fCallbackIns)
end

-- Original source @CollectionLogic.lua, lines 1657-1659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:RequestOpenBox]
CollectionLogic.RequestOpenBox = function(items, nums, group_ids, prop_ids, bAssemble, fCallbackIns)
  Server.CollectionServer:OpenBoxs(items, nums, group_ids, prop_ids, bAssemble, fCallbackIns)
end

-- Original source @CollectionLogic.lua, lines 1662-1724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:RenamePendant]
CollectionLogic.RenamePendant = function(item, newName, currencyItemId, secondaryCurrencyItemId, price, fCustomCallback)
  if not (item and newName and newName ~= "" and ItemHelperTool.IsMysticalPendant(item.id) and item:GetRawPropInfo().mystical_pendant_data) or not price then
    return
  end
  local oldName = item:GetRawPropInfo().mystical_pendant_data.custom_name
  local bFree = oldName == ""
  local bEnoughMoney = bFree or Module.Currency:HasEnoughMoneyByItemId(currencyItemId, price)
  local extraCurrencyItemNumRequired = 0
  local tip
  if secondaryCurrencyItemId and not bEnoughMoney then
    extraCurrencyItemNumRequired = price - Module.Currency:GetNumByItemId(currencyItemId)
    bEnoughMoney = extraCurrencyItemNumRequired <= Module.Currency:GetNumByItemId(secondaryCurrencyItemId)
  end
  if bEnoughMoney then
    if bFree then
      tip = StringUtil.Key2StrFormat(Module.Collection.Config.Loc.PendantFreeRenameConfirmationTip, {NewName = newName})
    else
      local cashString
      if 0 < extraCurrencyItemNumRequired then
        cashString = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(secondaryCurrencyItemId), MathUtil.GetNumberFormatStr(extraCurrencyItemNumRequired))
        if price > extraCurrencyItemNumRequired then
          cashString = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(currencyItemId), MathUtil.GetNumberFormatStr(Module.Currency:GetNumByItemId(currencyItemId))) .. " " .. cashString
        end
      else
        cashString = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(currencyItemId), MathUtil.GetNumberFormatStr(price))
      end
      tip = StringUtil.Key2StrFormat(Module.Collection.Config.Loc.PendantRenameConfirmationTip, {Cash = cashString, NewName = newName})
    end
    Module.CommonTips:ShowConfirmWindow(tip, function()
      Server.CollectionServer:RenamePendant(item.id, item.gid, newName, currencyItemId, price - extraCurrencyItemNumRequired, secondaryCurrencyItemId, extraCurrencyItemNumRequired, fCustomCallback)
    end, function()
    end, Module.Collection.Config.Loc.Cancel, Module.Collection.Config.Loc.Confirm, nil, nil, nil, nil, nil)
  else
    local function _rechargeCancelHandle()
    end
    
    local function _rechargeConfirmHandle()
      Module.Store:ShowStoreRechargeMainPanle()
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.Store.Config.Loc.RechargeTipsWindowGoToChargeView, _rechargeConfirmHandle, _rechargeCancelHandle, nil, Module.Store.Config.Loc.StoreMainTabRecharge, nil, nil, nil, nil, nil, true)
  end
end

-- Original source @CollectionLogic.lua, lines 1726-1788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:RenameMysticalSkin]
CollectionLogic.RenameMysticalSkin = function(item, newName, currencyItemId, secondaryCurrencyItemId, price, fCustomCallback)
  if not (item and newName and newName ~= "" and ItemHelperTool.IsMysticalSkin(item.id) and item:GetRawPropInfo().mystical_skin_data) or not price then
    return
  end
  local oldName = item:GetRawPropInfo().mystical_skin_data.custom_name
  local bFree = oldName == ""
  local bEnoughMoney = bFree or Module.Currency:HasEnoughMoneyByItemId(currencyItemId, price)
  local extraCurrencyItemNumRequired = 0
  local tip
  if secondaryCurrencyItemId and not bEnoughMoney then
    extraCurrencyItemNumRequired = price - Module.Currency:GetNumByItemId(currencyItemId)
    bEnoughMoney = extraCurrencyItemNumRequired <= Module.Currency:GetNumByItemId(secondaryCurrencyItemId)
  end
  if bEnoughMoney then
    if bFree then
      tip = StringUtil.Key2StrFormat(Module.Collection.Config.Loc.SkinFreeRenameConfirmationTip, {NewName = newName})
    else
      local cashString
      if 0 < extraCurrencyItemNumRequired then
        cashString = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(secondaryCurrencyItemId), MathUtil.GetNumberFormatStr(extraCurrencyItemNumRequired))
        if price > extraCurrencyItemNumRequired then
          cashString = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(currencyItemId), MathUtil.GetNumberFormatStr(Module.Currency:GetNumByItemId(currencyItemId))) .. " " .. cashString
        end
      else
        cashString = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(currencyItemId), MathUtil.GetNumberFormatStr(price))
      end
      tip = StringUtil.Key2StrFormat(Module.Collection.Config.Loc.SkinRenameConfirmationTip, {Cash = cashString, NewName = newName})
    end
    Module.CommonTips:ShowConfirmWindow(tip, function()
      Server.CollectionServer:RenameMysticalSkin(item.id, item.gid, newName, currencyItemId, price - extraCurrencyItemNumRequired, secondaryCurrencyItemId, extraCurrencyItemNumRequired, fCustomCallback)
    end, function()
    end, Module.Collection.Config.Loc.Cancel, Module.Collection.Config.Loc.Confirm, nil, nil, nil, nil, nil)
  else
    local function _rechargeCancelHandle()
    end
    
    local function _rechargeConfirmHandle()
      Module.Store:ShowStoreRechargeMainPanle()
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.Store.Config.Loc.RechargeTipsWindowGoToChargeView, _rechargeConfirmHandle, _rechargeCancelHandle, nil, Module.Store.Config.Loc.StoreMainTabRecharge, nil, nil, nil, nil, nil, true)
  end
end

-- Original source @CollectionLogic.lua, lines 1790-1792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:RecombineMysticalSkins]
CollectionLogic.RecombineMysticalSkins = function(items, bIsBatchProcess, fCustomCallback)
  Server.CollectionServer:RecombineMysticalSkins(items, bIsBatchProcess, fCustomCallback)
end

-- Original source @CollectionLogic.lua, lines 1794-1796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ExchangeMysticalPendants]
CollectionLogic.ExchangeMysticalPendants = function(items, bIsBatchProcess, fCustomCallback)
  Server.CollectionServer:ExchangeMysticalPendants(items, bIsBatchProcess, fCustomCallback)
end

-- Original source @CollectionLogic.lua, lines 1798-1800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPropRedDots]
CollectionLogic.GetPropRedDots = function()
  return Server.CollectionServer:GetPropRedDots()
end

-- Original source @CollectionLogic.lua, lines 1802-1811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:RemoveRedDots]
CollectionLogic.RemoveRedDots = function(items, patternIds, pendantThemeIDs)
  local propInfoList = {}
  if items then
    for index, item in ipairs(items) do
      table.insert(propInfoList, {
        id = item.id,
        gid = item.gid
      })
    end
  end
  Server.CollectionServer:UpdateRedDot(propInfoList, patternIds)
  Server.CollectionServer:UpdateCabinetThemeRedDot(pendantThemeIDs)
end

-- Original source @CollectionLogic.lua, lines 1813-1825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsItemInStore]
CollectionLogic.IsItemInStore = function(itemId)
  local skinGiftList = Server.StoreServer:GetMallGiftWeaponSkins()
  for index, skinGift in ipairs(skinGiftList) do
    if skinGift.BundleItems then
      for index, itemInfo in ipairs(skinGift.BundleItems) do
        if itemInfo.id == itemId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @CollectionLogic.lua, lines 1827-1888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:PurchaseItem]
CollectionLogic.PurchaseItem = function(itemId)
  local storeItem
  local skinGiftList = Server.StoreServer:GetMallGiftWeaponSkins()
  for index, skinGift in ipairs(skinGiftList) do
    if skinGift.BundleItems then
      for index, itemInfo in ipairs(skinGift.BundleItems) do
        if itemInfo.id == itemId then
          storeItem = skinGift
          break
        end
      end
    end
  end
  if storeItem ~= nil then
    local goods_id = storeItem.GoodsId
    local price = storeItem.Price
    local currency_type = storeItem.CurrencyType
    local currecny = Module.Currency:GetNumByItemId(currency_type)
    local consumerCouponNum = 0
    if currency_type == ECurrencyItemId.BindDiamond then
      consumerCouponNum = CollectionLogic.GetConsumerCouponNum()
    end
    local currency_type_sub = 17888808888
    local currecny_sub = Module.Currency:GetNumByItemId(currency_type_sub)
    local fee = 0
    local fee_sub = 0
    local bMoneyEnough = false
    if price <= currecny + consumerCouponNum then
      bMoneyEnough = true
      if price <= currecny then
        fee = price
      else
        fee = currecny
        fee_sub = price - currecny
      end
    elseif currency_type ~= currency_type_sub and price <= currecny + currecny_sub + consumerCouponNum then
      bMoneyEnough = true
      fee = currecny
      fee_sub = price - currecny
    end
    if bMoneyEnough then
      Server.StoreServer:SendShopBuyBuyMallGiftReq(goods_id, currency_type, fee, currency_type_sub, fee_sub, 1)
    else
      loginfo("[ProductPreview] DoBuyMallGifts NotEnoughMoney currecny:" .. currecny)
      local showStr = Module.Store.Config.Loc.RechargeTipsWindowGoToChargeView
      local confirmStr = Module.Store.Config.Loc.StoreMainTabRecharge
      
      local function _rechargeCancelHandle()
      end
      
      local function _rechargeConfirmHandle()
        Module.Store:ShowStoreRechargeMainPanle()
      end
      
      Module.CommonTips:ShowConfirmWindow(showStr, _rechargeConfirmHandle, _rechargeCancelHandle, nil, confirmStr)
    end
  end
end

-- Original source @CollectionLogic.lua, lines 1890-1897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetConsumerCouponNum]
CollectionLogic.GetConsumerCouponNum = function()
  local consumerCouponNum = 0
  local item = Server.CollectionServer:GetCollectionItemById(Server.StoreServer:GetTimeLimitComsumeCouponId(), nil, true)
  if item and item.num then
    consumerCouponNum = item.num
  end
  return consumerCouponNum
end

-- Original source @CollectionLogic.lua, lines 1900-1930.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GePriceStrByItemId]
CollectionLogic.GePriceStrByItemId = function(itemId)
  local shopData = Server.StoreServer:GetMallGiftWeaponSkinDataByItemID(itemId)
  if shopData ~= nil then
    local buyLimted = false
    if shopData == nil or shopData.GoodsId == nil then
    else
      local buyRecord = Server.StoreServer:GetGetMallGiftRecordByGoodsId(shopData.GoodsId)
      if buyRecord ~= nil then
        if shopData.LimitType ~= nil and shopData.LimitType > 0 and 0 < shopData.LimitAmount then
          local timeStamp = Server.StoreServer:GetBuyLimitResetTimeByLimitType(shopData.LimitType)
          if timeStamp ~= 0 and buyRecord.num >= shopData.LimitAmount and timeStamp < buyRecord.buy_time then
            buyLimted = true
          end
        else
          buyLimted = true
        end
      end
    end
    if buyLimted then
    else
      local priceStr = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(shopData.CurrencyType), MathUtil.GetNumberFormatStr(shopData.Price))
      return priceStr
    end
  end
  return "0"
end

-- Original source @CollectionLogic.lua, lines 1932-1949.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GeSkinRenamePriceStrByItemId]
CollectionLogic.GeSkinRenamePriceStrByItemId = function(itemId)
  local storeItem = Server.StoreServer:GetStoreItemByItemId(itemId)
  if storeItem then
    local payment = storeItem:GetDefaultPayment()
    local time = TimeUtil.GetCurrentTime()
    local enable_discount = payment.enable_discount and time >= payment.discount_begin_time and time < payment.discount_end_time
    local price = 0
    local bEnoughMoney = Module.Currency:HasEnoughMoneyByItemId(payment.item, price)
    local priceStr = ""
    if bEnoughMoney then
      priceStr = string.format(Module.Store.Config.Loc.ItemPriceNormal, Module.Currency:GetRichTxtImgByItemId(payment.item), MathUtil.GetNumberFormatStr(price))
    else
      priceStr = string.format(Module.Store.Config.Loc.ItemPriceNotEnough, Module.Currency:GetRichTxtImgByItemId(payment.item), MathUtil.GetNumberFormatStr(price))
    end
    return priceStr, price
  end
  return "", 0
end

-- Original source @CollectionLogic.lua, lines 1951-1958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMandelBrickIdBySkinId]
CollectionLogic.GetMandelBrickIdBySkinId = function(skinId)
  local skinDataRow = CollectionLogic.GetWeaponSkinDataRow(skinId)
  if skinDataRow then
    return skinDataRow.MandelBrickID or 0
  else
    return 16110000014
  end
end

-- Original source @CollectionLogic.lua, lines 1960-1962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ShowMandelBrickPage]
CollectionLogic.ShowMandelBrickPage = function(mandelBrickId, type, source)
  Module.Store:ShowStoreMandelOnlyPanle(mandelBrickId, type, source)
end

-- Original source @CollectionLogic.lua, lines 1964-1966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ShowMarketPage]
CollectionLogic.ShowMarketPage = function(subPageType)
  Module.Market:ShowMainPanel(subPageType)
end

-- Original source @CollectionLogic.lua, lines 1968-1982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetGlobalPosAndSizeByWidget]
CollectionLogic.GetGlobalPosAndSizeByWidget = function(widget)
  if widget == nil then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  if not widget.GetCachedGeometry then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  local alignWidgetGeometry = widget:GetCachedGeometry()
  local itemScreenPosLT = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local itemScreenPosRB = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 1))
  return itemScreenPosLT, FVector2D(itemScreenPosRB.X - itemScreenPosLT.X, itemScreenPosRB.Y - itemScreenPosLT.Y)
end

-- Original source @CollectionLogic.lua, lines 1984-1993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetBackgroundImgByPropId]
CollectionLogic.SetBackgroundImgByPropId = function(imageWidgets, bShow, eCdnTagEnum, CDNPathPrefix, propId, transformBoxWidget, imageTransforms)
  logerror("[jackalshen] CollectionLogic.SetBackgroundImgByPropId propId=" .. tostring(propId))
  local gameItemRow = ItemConfigTool.GetItemConfigById(propId)
  local CDNImagePaths
  if gameItemRow then
    CDNImagePaths = gameItemRow.Pictures
    imageTransforms = imageTransforms or gameItemRow.PictureTransforms
  end
  CollectionLogic.SetBackgroundImg(imageWidgets, bShow, eCdnTagEnum, CDNPathPrefix, CDNImagePaths, transformBoxWidget, imageTransforms)
end

-- Original source @CollectionLogic.lua, lines 1995-2044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetBackgroundImg]
CollectionLogic.SetBackgroundImg = function(imageWidgets, bShow, eCdnTagEnum, CDNPathPrefix, CDNImagePaths, transformBoxWidget, imageTransforms)
  logerror("[jackalshen] CollectionLogic.SetBackgroundImg")
  CDNImagePaths = CDNImagePaths or {""}
  if bShow then
    eCdnTagEnum = eCdnTagEnum or Module.CDNIcon.Config.ECdnTagEnum.Collection
    CDNPathPrefix = CDNPathPrefix or "Resource/Texture/Collection/MS24/"
    if imageWidgets ~= nil then
      for index, imageWidget in ipairs(imageWidgets) do
        if imageWidget then
          if CDNImagePaths[index] ~= nil and CDNImagePaths[index] ~= "" then
            local imgKeyName = string.gsub(CDNImagePaths[index], "%.%w+$", "")
            logerror("[jackalshen] CollectionLogic.SetBackgroundImg default filename=" .. CDNImagePaths[index])
            logerror("[jackalshen] CollectionLogic.SetBackgroundImg processed filename=" .. imgKeyName)
            imageWidget:SetCDNImage(CDNPathPrefix .. imgKeyName, false, eCdnTagEnum)
          elseif index == 1 then
            imageWidget:SetCDNImage("", false, eCdnTagEnum)
          else
            imageWidget:Collapsed()
          end
        end
      end
    end
    if transformBoxWidget ~= nil then
      if imageTransforms ~= nil and 0 < #imageTransforms then
        if imageTransforms[1] ~= nil then
          if imageTransforms[1].Translation then
            transformBoxWidget:SetRenderTranslation(imageTransforms[1].Translation)
          end
          if imageTransforms[1].Angle then
            transformBoxWidget:SetRenderTransformAngle(imageTransforms[1].Angle)
          end
        end
      else
        transformBoxWidget:SetRenderTranslation(FVector2D(0, 0))
        transformBoxWidget:SetRenderTransformAngle(0)
      end
    end
  elseif imageWidgets ~= nil then
    for index, imageWidget in ipairs(imageWidgets) do
      imageWidget:Collapsed()
    end
  end
end

-- Original source @CollectionLogic.lua, lines 2047-2049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetMysticalSkinFilterData]
CollectionLogic.SetMysticalSkinFilterData = function(data)
  Module.Collection.Field:SetFilterData("MysticalSkin", data)
end

-- Original source @CollectionLogic.lua, lines 2051-2056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ResetMysticalSkinFilterData]
CollectionLogic.ResetMysticalSkinFilterData = function()
  local mysticalSkinFilterData = {}
  local lastMysticalSkinFilterData = CollectionLogic.GetLastMysticalSkinFilterData()
  deepcopy(mysticalSkinFilterData, lastMysticalSkinFilterData)
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
end

-- Original source @CollectionLogic.lua, lines 2058-2068.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalSkinFilterData]
CollectionLogic.GetMysticalSkinFilterData = function()
  local mysticalSkinFilterData = Module.Collection.Field:GetFilterData("MysticalSkin")
  mysticalSkinFilterData = setdefault(mysticalSkinFilterData, {})
  mysticalSkinFilterData.selectedQualityIDs = setdefault(mysticalSkinFilterData.selectedQualityIDs, {})
  mysticalSkinFilterData.selectedGunTypeIDs = setdefault(mysticalSkinFilterData.selectedGunTypeIDs, {})
  mysticalSkinFilterData.seasonChoice = setdefault(mysticalSkinFilterData.seasonChoice, 0)
  mysticalSkinFilterData.weaponChoice = setdefault(mysticalSkinFilterData.weaponChoice, 0)
  mysticalSkinFilterData.wearRange = setdefault(mysticalSkinFilterData.wearRange, {min = 0, max = 5})
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
  return mysticalSkinFilterData
end

-- Original source @CollectionLogic.lua, lines 2071-2073.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetLastMysticalSkinFilterData]
CollectionLogic.SetLastMysticalSkinFilterData = function(data)
  Module.Collection.Field:SetLastFilterData("MysticalSkin", data)
end

-- Original source @CollectionLogic.lua, lines 2075-2085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetLastMysticalSkinFilterData]
CollectionLogic.GetLastMysticalSkinFilterData = function()
  local mysticalSkinFilterData = Module.Collection.Field:GetLastFilterData("MysticalSkin")
  mysticalSkinFilterData = setdefault(mysticalSkinFilterData, {})
  mysticalSkinFilterData.selectedQualityIDs = setdefault(mysticalSkinFilterData.selectedQualityIDs, {})
  mysticalSkinFilterData.selectedGunTypeIDs = setdefault(mysticalSkinFilterData.selectedGunTypeIDs, {})
  mysticalSkinFilterData.seasonChoice = setdefault(mysticalSkinFilterData.seasonChoice, 0)
  mysticalSkinFilterData.weaponChoice = setdefault(mysticalSkinFilterData.weaponChoice, 0)
  mysticalSkinFilterData.wearRange = setdefault(mysticalSkinFilterData.wearRange, {min = 0, max = 5})
  CollectionLogic.SetLastMysticalSkinFilterData(mysticalSkinFilterData)
  return mysticalSkinFilterData
end

-- Original source @CollectionLogic.lua, lines 2087-2093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UpdateLastMysticalSkinFilterData]
CollectionLogic.UpdateLastMysticalSkinFilterData = function()
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  local lastMysticalSkinFilterData = {}
  deepcopy(lastMysticalSkinFilterData, mysticalSkinFilterData)
  CollectionLogic.SetLastMysticalSkinFilterData(lastMysticalSkinFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterUpdated:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2096-2099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearAllMysticalSkinFilterData]
CollectionLogic.ClearAllMysticalSkinFilterData = function()
  CollectionLogic.SetMysticalSkinFilterData(nil)
  CollectionLogic.SetLastMysticalSkinFilterData(nil)
end

-- Original source @CollectionLogic.lua, lines 2102-2111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleMysticalSkinFilterQuality]
CollectionLogic.ToggleMysticalSkinFilterQuality = function(qualityId)
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  if mysticalSkinFilterData.selectedQualityIDs[qualityId] ~= nil then
    mysticalSkinFilterData.selectedQualityIDs[qualityId] = nil
  else
    mysticalSkinFilterData.selectedQualityIDs[qualityId] = true
  end
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterQualityChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2113-2116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsMysticalSkinFilterQualitySelected]
CollectionLogic.IsMysticalSkinFilterQualitySelected = function(qualityId)
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  return mysticalSkinFilterData.selectedQualityIDs[qualityId] == true
end

-- Original source @CollectionLogic.lua, lines 2118-2121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalSkinFilterQuality]
CollectionLogic.GetMysticalSkinFilterQuality = function()
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  return mysticalSkinFilterData.selectedQualityIDs
end

-- Original source @CollectionLogic.lua, lines 2123-2128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearMysticalSkinFilterQuality]
CollectionLogic.ClearMysticalSkinFilterQuality = function()
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  mysticalSkinFilterData.selectedQualityIDs = {}
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterQualityChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2131-2140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleMysticalSkinFilterGunType]
CollectionLogic.ToggleMysticalSkinFilterGunType = function(gunTypeId)
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  if mysticalSkinFilterData.selectedGunTypeIDs[gunTypeId] ~= nil then
    mysticalSkinFilterData.selectedGunTypeIDs[gunTypeId] = nil
  else
    mysticalSkinFilterData.selectedGunTypeIDs[gunTypeId] = true
  end
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterGunTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2142-2145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsMysticalSkinFilterGunTypeSelected]
CollectionLogic.IsMysticalSkinFilterGunTypeSelected = function(gunTypeId)
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  return mysticalSkinFilterData.selectedGunTypeIDs[gunTypeId] == true
end

-- Original source @CollectionLogic.lua, lines 2147-2150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalSkinFilterGunType]
CollectionLogic.GetMysticalSkinFilterGunType = function()
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  return mysticalSkinFilterData.selectedGunTypeIDs
end

-- Original source @CollectionLogic.lua, lines 2152-2157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearMysticalSkinFilterGunType]
CollectionLogic.ClearMysticalSkinFilterGunType = function()
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  mysticalSkinFilterData.selectedGunTypeIDs = {}
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterGunTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2160-2163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalSkinFilterSeasonChoice]
CollectionLogic.GetMysticalSkinFilterSeasonChoice = function()
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  return mysticalSkinFilterData.seasonChoice
end

-- Original source @CollectionLogic.lua, lines 2165-2170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetMysticalSkinFilterSeasonChoice]
CollectionLogic.SetMysticalSkinFilterSeasonChoice = function(choice)
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  mysticalSkinFilterData.seasonChoice = setdefault(choice, 0)
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterSeasonChoiceChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2173-2176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalSkinFilterWeaponChoice]
CollectionLogic.GetMysticalSkinFilterWeaponChoice = function()
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  return mysticalSkinFilterData.weaponChoice
end

-- Original source @CollectionLogic.lua, lines 2178-2183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetMysticalSkinFilterWeaponChoice]
CollectionLogic.SetMysticalSkinFilterWeaponChoice = function(choice)
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  mysticalSkinFilterData.weaponChoice = setdefault(choice, 0)
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterWeaponChoiceChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2185-2188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalSkinFilterWearRange]
CollectionLogic.GetMysticalSkinFilterWearRange = function()
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  return mysticalSkinFilterData.wearRange
end

-- Original source @CollectionLogic.lua, lines 2190-2195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetMysticalSkinFilterWearRange]
CollectionLogic.SetMysticalSkinFilterWearRange = function(range)
  local mysticalSkinFilterData = CollectionLogic.GetMysticalSkinFilterData()
  mysticalSkinFilterData.wearRange = setdefault(range, {min = 0, max = 1})
  CollectionLogic.SetMysticalSkinFilterData(mysticalSkinFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterWearRangeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2201-2203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetGunSkinFilterData]
CollectionLogic.SetGunSkinFilterData = function(data)
  Module.Collection.Field:SetFilterData("WeaponSkin", data)
end

-- Original source @CollectionLogic.lua, lines 2205-2210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ResetGunSkinFilterData]
CollectionLogic.ResetGunSkinFilterData = function()
  local gunSkinFilterData = {}
  local lastGunSkinFilterData = CollectionLogic.GetLastGunSkinFilterData()
  deepcopy(gunSkinFilterData, lastGunSkinFilterData)
  CollectionLogic.SetGunSkinFilterData(gunSkinFilterData)
end

-- Original source @CollectionLogic.lua, lines 2212-2223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetGunSkinFilterData]
CollectionLogic.GetGunSkinFilterData = function()
  local gunSkinFilterData = Module.Collection.Field:GetFilterData("WeaponSkin")
  gunSkinFilterData = setdefault(gunSkinFilterData, {})
  gunSkinFilterData.sortMode = setdefault(gunSkinFilterData.sortMode, 0)
  gunSkinFilterData.selectedSkinGroups = setdefault(gunSkinFilterData.selectedSkinGroups, {})
  gunSkinFilterData.selectedSkinTypes = setdefault(gunSkinFilterData.selectedSkinTypes, {})
  gunSkinFilterData.selectedQualityIDs = setdefault(gunSkinFilterData.selectedQualityIDs, {})
  gunSkinFilterData.selectedGunTypeIDs = setdefault(gunSkinFilterData.selectedGunTypeIDs, {})
  gunSkinFilterData.weaponChoice = setdefault(gunSkinFilterData.weaponChoice, 0)
  CollectionLogic.SetGunSkinFilterData(gunSkinFilterData)
  return gunSkinFilterData
end

-- Original source @CollectionLogic.lua, lines 2226-2228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetLastGunSkinFilterData]
CollectionLogic.SetLastGunSkinFilterData = function(data)
  Module.Collection.Field:SetLastFilterData("WeaponSkin", data)
end

-- Original source @CollectionLogic.lua, lines 2230-2241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetLastGunSkinFilterData]
CollectionLogic.GetLastGunSkinFilterData = function()
  local gunSkinFilterData = Module.Collection.Field:GetLastFilterData("WeaponSkin")
  gunSkinFilterData = setdefault(gunSkinFilterData, {})
  gunSkinFilterData.sortMode = setdefault(gunSkinFilterData.sortMode, 0)
  gunSkinFilterData.selectedSkinGroups = setdefault(gunSkinFilterData.selectedSkinGroups, {})
  gunSkinFilterData.selectedSkinTypes = setdefault(gunSkinFilterData.selectedSkinTypes, {})
  gunSkinFilterData.selectedQualityIDs = setdefault(gunSkinFilterData.selectedQualityIDs, {})
  gunSkinFilterData.selectedGunTypeIDs = setdefault(gunSkinFilterData.selectedGunTypeIDs, {})
  gunSkinFilterData.weaponChoice = setdefault(gunSkinFilterData.weaponChoice, 0)
  CollectionLogic.SetLastGunSkinFilterData(gunSkinFilterData)
  return gunSkinFilterData
end

-- Original source @CollectionLogic.lua, lines 2243-2249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UpdateLastGunSkinFilterData]
CollectionLogic.UpdateLastGunSkinFilterData = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  local lastGunSkinFilterData = {}
  deepcopy(lastGunSkinFilterData, gunSkinFilterData)
  CollectionLogic.SetLastGunSkinFilterData(lastGunSkinFilterData)
  Module.Collection.Config.Events.evtOnGunSkinFilterUpdated:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2252-2255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearAllGunSkinFilterData]
CollectionLogic.ClearAllGunSkinFilterData = function()
  CollectionLogic.SetGunSkinFilterData(nil)
  CollectionLogic.SetLastGunSkinFilterData(nil)
end

-- Original source @CollectionLogic.lua, lines 2257-2265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleGunSkinFilterSkinGroup]
CollectionLogic.ToggleGunSkinFilterSkinGroup = function(skinGroup)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  if gunSkinFilterData.selectedSkinGroups[skinGroup] ~= nil then
    gunSkinFilterData.selectedSkinGroups[skinGroup] = nil
  else
    gunSkinFilterData.selectedSkinGroups[skinGroup] = true
  end
  Module.Collection.Config.Events.evtOnGunSkinFilterSkinGroupChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2267-2270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsGunSkinFilterSkinGroupSelected]
CollectionLogic.IsGunSkinFilterSkinGroupSelected = function(skinGroup)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.selectedSkinGroups[skinGroup] == true
end

-- Original source @CollectionLogic.lua, lines 2272-2275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetGunSkinFilterSkinGroup]
CollectionLogic.GetGunSkinFilterSkinGroup = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.selectedSkinGroups
end

-- Original source @CollectionLogic.lua, lines 2277-2281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearGunSkinFilterSkinGroup]
CollectionLogic.ClearGunSkinFilterSkinGroup = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  gunSkinFilterData.selectedSkinGroups = {}
  Module.Collection.Config.Events.evtOnGunSkinFilterSkinGroupChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2284-2292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleGunSkinFilterSkinType]
CollectionLogic.ToggleGunSkinFilterSkinType = function(skinType)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  if gunSkinFilterData.selectedSkinTypes[skinType] ~= nil then
    gunSkinFilterData.selectedSkinTypes[skinType] = nil
  else
    gunSkinFilterData.selectedSkinTypes[skinType] = true
  end
  Module.Collection.Config.Events.evtOnGunSkinFilterSkinTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2294-2297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsGunSkinFilterSkinTypeSelected]
CollectionLogic.IsGunSkinFilterSkinTypeSelected = function(skinType)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.selectedSkinTypes[skinType] == true
end

-- Original source @CollectionLogic.lua, lines 2299-2302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetGunSkinFilterSkinType]
CollectionLogic.GetGunSkinFilterSkinType = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.selectedSkinTypes
end

-- Original source @CollectionLogic.lua, lines 2304-2308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearGunSkinFilterSkinType]
CollectionLogic.ClearGunSkinFilterSkinType = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  gunSkinFilterData.selectedSkinTypes = {}
  Module.Collection.Config.Events.evtOnGunSkinFilterSkinTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2311-2319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleGunSkinFilterQuality]
CollectionLogic.ToggleGunSkinFilterQuality = function(qualityId)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  if gunSkinFilterData.selectedQualityIDs[qualityId] ~= nil then
    gunSkinFilterData.selectedQualityIDs[qualityId] = nil
  else
    gunSkinFilterData.selectedQualityIDs[qualityId] = true
  end
  Module.Collection.Config.Events.evtOnGunSkinFilterQualityChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2321-2324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsGunSkinFilterQualitySelected]
CollectionLogic.IsGunSkinFilterQualitySelected = function(qualityId)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.selectedQualityIDs[qualityId] == true
end

-- Original source @CollectionLogic.lua, lines 2326-2329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetGunSkinFilterQuality]
CollectionLogic.GetGunSkinFilterQuality = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.selectedQualityIDs
end

-- Original source @CollectionLogic.lua, lines 2331-2335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearGunSkinFilterQuality]
CollectionLogic.ClearGunSkinFilterQuality = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  gunSkinFilterData.selectedQualityIDs = {}
  Module.Collection.Config.Events.evtOnGunSkinFilterQualityChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2338-2346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleGunSkinFilterGunType]
CollectionLogic.ToggleGunSkinFilterGunType = function(gunTypeId)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  if gunSkinFilterData.selectedGunTypeIDs[gunTypeId] ~= nil then
    gunSkinFilterData.selectedGunTypeIDs[gunTypeId] = nil
  else
    gunSkinFilterData.selectedGunTypeIDs[gunTypeId] = true
  end
  Module.Collection.Config.Events.evtOnGunSkinFilterGunTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2348-2351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsGunSkinFilterGunTypeSelected]
CollectionLogic.IsGunSkinFilterGunTypeSelected = function(gunTypeId)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.selectedGunTypeIDs[gunTypeId] == true
end

-- Original source @CollectionLogic.lua, lines 2353-2356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetGunSkinFilterGunType]
CollectionLogic.GetGunSkinFilterGunType = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.selectedGunTypeIDs
end

-- Original source @CollectionLogic.lua, lines 2358-2363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetGunSkinFilterGunType]
CollectionLogic.SetGunSkinFilterGunType = function(gunTypeId)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  gunSkinFilterData.selectedGunTypeIDs = {}
  gunSkinFilterData.selectedGunTypeIDs[gunTypeId] = true
  Module.Collection.Config.Events.evtOnGunSkinFilterGunTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2365-2369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearGunSkinFilterGunType]
CollectionLogic.ClearGunSkinFilterGunType = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  gunSkinFilterData.selectedGunTypeIDs = {}
  Module.Collection.Config.Events.evtOnGunSkinFilterGunTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2371-2374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetGunSkinFilterWeaponChoice]
CollectionLogic.GetGunSkinFilterWeaponChoice = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.weaponChoice
end

-- Original source @CollectionLogic.lua, lines 2376-2380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetGunSkinFilterWeaponChoice]
CollectionLogic.SetGunSkinFilterWeaponChoice = function(choice)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  gunSkinFilterData.weaponChoice = setdefault(choice, 0)
  Module.Collection.Config.Events.evtOnGunSkinFilterWeaponChoiceChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2382-2385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetGunSkinFilterSortMode]
CollectionLogic.GetGunSkinFilterSortMode = function()
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  return gunSkinFilterData.sortMode
end

-- Original source @CollectionLogic.lua, lines 2387-2391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetGunSkinFilterSortMode]
CollectionLogic.SetGunSkinFilterSortMode = function(mode)
  local gunSkinFilterData = CollectionLogic.GetGunSkinFilterData()
  gunSkinFilterData.sortMode = setdefault(mode, 0)
  Module.Collection.Config.Events.evtOnGunSkinFilterSortModeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2393-2407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalPendantSeasonList]
CollectionLogic.GetMysticalPendantSeasonList = function()
  local seasonIdList = Module.Collection.Field:GetMysticalPendantSeasonList()
  if not seasonIdList then
    local mandelBrickDataTable = Facade.TableManager:GetTable("FreeMandelBrick")
    seasonIdList = {}
    for key, mandelBrickDataRow in pairs(mandelBrickDataTable) do
      table.insert(seasonIdList, mandelBrickDataRow.SeasonID)
    end
    table.sort(seasonIdList, function(a, b)
      return a < b
    end)
    Module.Collection.Field:SetMysticalPendantSeasonList(seasonIdList)
  end
  return seasonIdList
end

-- Original source @CollectionLogic.lua, lines 2409-2431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantSeasonList]
CollectionLogic.GetPendantSeasonList = function()
  local seasonIdList = Module.Collection.Field:GetPendantSeasonList()
  if not seasonIdList then
    local pendantConfig = Module.Collection.Config.PendantConfig
    local seasonIdMap = {}
    for key, pendantConfigRow in pairs(pendantConfig) do
      if not seasonIdMap[pendantConfigRow.SeasonID] then
        seasonIdMap[pendantConfigRow.SeasonID] = pendantConfigRow
      end
    end
    seasonIdList = table.keys(seasonIdMap)
    table.sort(seasonIdList, function(a, b)
      return a < b
    end)
    local map = {}
    for k, v in ipairs(seasonIdList) do
      map[v] = k
    end
    Module.Collection.Field:SetPendantSeasonMap(map)
    Module.Collection.Field:SetPendantSeasonList(seasonIdList)
  end
  return seasonIdList
end

-- Original source @CollectionLogic.lua, lines 2433-2452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetWeaponSkinSeasonIDList]
CollectionLogic.GetWeaponSkinSeasonIDList = function()
  local seasonIdList = Module.Collection.Field:GetWeaponSkinSeasonIDList()
  if not seasonIdList then
    local weaponSkinDataTable = Module.Collection.Config.WeaponSkinConfig
    local seasonIdMap = {}
    if isvalid(weaponSkinDataTable) then
      for key, skinDataRow in weaponSkinDataTable:LessGCPairs() do
        if skinDataRow.SeasonID > 0 then
          declare_if_nil(seasonIdMap, skinDataRow.SeasonID, true)
        end
      end
    end
    seasonIdList = table.keys(seasonIdMap)
    table.sort(seasonIdList, function(a, b)
      return a < b
    end)
    Module.Collection.Field:SetWeaponSkinSeasonIDList(seasonIdList)
  end
  return seasonIdList
end

-- Original source @CollectionLogic.lua, lines 2455-2457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetHangingFilterData]
CollectionLogic.SetHangingFilterData = function(data)
  Module.Collection.Field:SetFilterData("Hanging", data)
end

-- Original source @CollectionLogic.lua, lines 2459-2464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ResetHangingFilterData]
CollectionLogic.ResetHangingFilterData = function()
  local hangingFilterData = {}
  local lastHangingFilterData = CollectionLogic.GetLastHangingFilterData()
  deepcopy(hangingFilterData, lastHangingFilterData)
  CollectionLogic.SetHangingFilterData(hangingFilterData)
end

-- Original source @CollectionLogic.lua, lines 2466-2475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetHangingFilterData]
CollectionLogic.GetHangingFilterData = function()
  local hangingFilterData = Module.Collection.Field:GetFilterData("Hanging")
  hangingFilterData = setdefault(hangingFilterData, {})
  hangingFilterData.selectedSeason = setdefault(hangingFilterData.selectedSeason, 0)
  hangingFilterData.selectedSkinGroups = setdefault(hangingFilterData.selectedSkinGroups, {})
  hangingFilterData.selectedSkinTypes = setdefault(hangingFilterData.selectedSkinTypes, {})
  hangingFilterData.selectedQualityIDs = setdefault(hangingFilterData.selectedQualityIDs, {})
  CollectionLogic.SetHangingFilterData(hangingFilterData)
  return hangingFilterData
end

-- Original source @CollectionLogic.lua, lines 2478-2480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetLastHangingFilterData]
CollectionLogic.SetLastHangingFilterData = function(data)
  Module.Collection.Field:SetLastFilterData("Hanging", data)
end

-- Original source @CollectionLogic.lua, lines 2482-2491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetLastHangingFilterData]
CollectionLogic.GetLastHangingFilterData = function()
  local hangingFilterData = Module.Collection.Field:GetLastFilterData("Hanging")
  hangingFilterData = setdefault(hangingFilterData, {})
  hangingFilterData.selectedSeason = setdefault(hangingFilterData.selectedSeason, 0)
  hangingFilterData.selectedSkinGroups = setdefault(hangingFilterData.selectedSkinGroups, {})
  hangingFilterData.selectedSkinTypes = setdefault(hangingFilterData.selectedSkinTypes, {})
  hangingFilterData.selectedQualityIDs = setdefault(hangingFilterData.selectedQualityIDs, {})
  CollectionLogic.SetLastHangingFilterData(hangingFilterData)
  return hangingFilterData
end

-- Original source @CollectionLogic.lua, lines 2493-2500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UpdateLastHangingFilterData]
CollectionLogic.UpdateLastHangingFilterData = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  local lastHangingFilterData = {}
  deepcopy(lastHangingFilterData, hangingFilterData)
  CollectionLogic.SetLastHangingFilterData(lastHangingFilterData)
  Module.Collection.Field:SetSelectedPos(-1)
  Module.Collection.Config.Events.evtOnHangingFilterUpdated:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2503-2506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearAllHangingFilterData]
CollectionLogic.ClearAllHangingFilterData = function()
  CollectionLogic.SetHangingFilterData(nil)
  CollectionLogic.SetLastHangingFilterData(nil)
end

-- Original source @CollectionLogic.lua, lines 2508-2512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetHangingFilterSeason]
CollectionLogic.SetHangingFilterSeason = function(season)
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  hangingFilterData.selectedSeason = season
  Module.Collection.Config.Events.evtOnHangingFilterSeasonChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2514-2517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsHangingFilterSeasonSelected]
CollectionLogic.IsHangingFilterSeasonSelected = function(season)
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  return hangingFilterData.selectedSeason == season
end

-- Original source @CollectionLogic.lua, lines 2519-2522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetHangingFilterSeason]
CollectionLogic.GetHangingFilterSeason = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  return hangingFilterData.selectedSeason
end

-- Original source @CollectionLogic.lua, lines 2524-2528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearHangingFilterSeason]
CollectionLogic.ClearHangingFilterSeason = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  hangingFilterData.selectedSeasons = {}
  Module.Collection.Config.Events.evtOnHangingFilterSeasonChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2530-2538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleHangingFilterSkinGroup]
CollectionLogic.ToggleHangingFilterSkinGroup = function(skinGroup)
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  if hangingFilterData.selectedSkinGroups[skinGroup] ~= nil then
    hangingFilterData.selectedSkinGroups[skinGroup] = nil
  else
    hangingFilterData.selectedSkinGroups[skinGroup] = true
  end
  Module.Collection.Config.Events.evtOnHangingFilterSkinGroupChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2540-2543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsHangingFilterSkinGroupSelected]
CollectionLogic.IsHangingFilterSkinGroupSelected = function(skinGroup)
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  return hangingFilterData.selectedSkinGroups[skinGroup] == true
end

-- Original source @CollectionLogic.lua, lines 2545-2548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetHangingFilterSkinGroup]
CollectionLogic.GetHangingFilterSkinGroup = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  return hangingFilterData.selectedSkinGroups
end

-- Original source @CollectionLogic.lua, lines 2550-2554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearHangingFilterSkinGroup]
CollectionLogic.ClearHangingFilterSkinGroup = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  hangingFilterData.selectedSkinGroups = {}
  Module.Collection.Config.Events.evtOnHangingFilterSkinGroupChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2557-2565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleHangingFilterSkinType]
CollectionLogic.ToggleHangingFilterSkinType = function(skinType)
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  if hangingFilterData.selectedSkinTypes[skinType] ~= nil then
    hangingFilterData.selectedSkinTypes[skinType] = nil
  else
    hangingFilterData.selectedSkinTypes[skinType] = true
  end
  Module.Collection.Config.Events.evtOnHangingFilterSkinTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2567-2570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsHangingFilterSkinTypeSelected]
CollectionLogic.IsHangingFilterSkinTypeSelected = function(skinType)
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  return hangingFilterData.selectedSkinTypes[skinType] == true
end

-- Original source @CollectionLogic.lua, lines 2572-2575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetHangingFilterSkinType]
CollectionLogic.GetHangingFilterSkinType = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  return hangingFilterData.selectedSkinTypes
end

-- Original source @CollectionLogic.lua, lines 2577-2581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearHangingFilterSkinType]
CollectionLogic.ClearHangingFilterSkinType = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  hangingFilterData.selectedSkinTypes = {}
  Module.Collection.Config.Events.evtOnHangingFilterSkinTypeChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2584-2592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleHangingFilterQuality]
CollectionLogic.ToggleHangingFilterQuality = function(qualityId)
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  if hangingFilterData.selectedQualityIDs[qualityId] ~= nil then
    hangingFilterData.selectedQualityIDs[qualityId] = nil
  else
    hangingFilterData.selectedQualityIDs[qualityId] = true
  end
  Module.Collection.Config.Events.evtOnHangingFilterQualityChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2594-2597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsHangingFilterQualitySelected]
CollectionLogic.IsHangingFilterQualitySelected = function(qualityId)
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  return hangingFilterData.selectedQualityIDs[qualityId] == true
end

-- Original source @CollectionLogic.lua, lines 2599-2602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetHangingFilterQuality]
CollectionLogic.GetHangingFilterQuality = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  return hangingFilterData.selectedQualityIDs
end

-- Original source @CollectionLogic.lua, lines 2604-2608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearHangingFilterQuality]
CollectionLogic.ClearHangingFilterQuality = function()
  local hangingFilterData = CollectionLogic.GetHangingFilterData()
  hangingFilterData.selectedQualityIDs = {}
  Module.Collection.Config.Events.evtOnHangingFilterQualityChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2613-2615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetMysticalPendantFilterData]
CollectionLogic.SetMysticalPendantFilterData = function(data)
  Module.Collection.Field:SetFilterData("MysticalPendant", data)
end

-- Original source @CollectionLogic.lua, lines 2617-2622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ResetMysticalPendantFilterData]
CollectionLogic.ResetMysticalPendantFilterData = function()
  local mysticalPendantFilterData = {}
  local lastMysticalPendantFilterData = CollectionLogic.GetLastMysticalPendantFilterData()
  deepcopy(mysticalPendantFilterData, lastMysticalPendantFilterData)
  CollectionLogic.SetMysticalPendantFilterData(mysticalPendantFilterData)
end

-- Original source @CollectionLogic.lua, lines 2624-2631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalPendantFilterData]
CollectionLogic.GetMysticalPendantFilterData = function()
  local mysticalPendantFilterData = Module.Collection.Field:GetFilterData("MysticalPendant")
  mysticalPendantFilterData = setdefault(mysticalPendantFilterData, {})
  mysticalPendantFilterData.seasonChoice = setdefault(mysticalPendantFilterData.seasonChoice, 0)
  mysticalPendantFilterData.selectedQualityIDs = setdefault(mysticalPendantFilterData.selectedQualityIDs, {})
  CollectionLogic.SetMysticalPendantFilterData(mysticalPendantFilterData)
  return mysticalPendantFilterData
end

-- Original source @CollectionLogic.lua, lines 2634-2636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetLastMysticalPendantFilterData]
CollectionLogic.SetLastMysticalPendantFilterData = function(data)
  Module.Collection.Field:SetLastFilterData("MysticalPendant", data)
end

-- Original source @CollectionLogic.lua, lines 2638-2645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetLastMysticalPendantFilterData]
CollectionLogic.GetLastMysticalPendantFilterData = function()
  local mysticalPendantFilterData = Module.Collection.Field:GetLastFilterData("MysticalPendant")
  mysticalPendantFilterData = setdefault(mysticalPendantFilterData, {})
  mysticalPendantFilterData.seasonChoice = setdefault(mysticalPendantFilterData.seasonChoice, 0)
  mysticalPendantFilterData.selectedQualityIDs = setdefault(mysticalPendantFilterData.selectedQualityIDs, {})
  CollectionLogic.SetLastMysticalPendantFilterData(mysticalPendantFilterData)
  return mysticalPendantFilterData
end

-- Original source @CollectionLogic.lua, lines 2647-2653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UpdateLastMysticalPendantFilterData]
CollectionLogic.UpdateLastMysticalPendantFilterData = function()
  local mysticalPendantFilterData = CollectionLogic.GetMysticalPendantFilterData()
  local lastMysticalPendantFilterData = {}
  deepcopy(lastMysticalPendantFilterData, mysticalPendantFilterData)
  CollectionLogic.SetLastMysticalPendantFilterData(lastMysticalPendantFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterUpdated:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2656-2659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearAllMysticalPendantFilterData]
CollectionLogic.ClearAllMysticalPendantFilterData = function()
  CollectionLogic.SetMysticalPendantFilterData(nil)
  CollectionLogic.SetLastMysticalPendantFilterData(nil)
end

-- Original source @CollectionLogic.lua, lines 2661-2664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalPendantFilterSeasonChoice]
CollectionLogic.GetMysticalPendantFilterSeasonChoice = function()
  local mysticalPendantFilterData = CollectionLogic.GetMysticalPendantFilterData()
  return mysticalPendantFilterData.seasonChoice
end

-- Original source @CollectionLogic.lua, lines 2666-2671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetMysticalPendantFilterSeasonChoice]
CollectionLogic.SetMysticalPendantFilterSeasonChoice = function(choice)
  local mysticalPendantFilterData = CollectionLogic.GetMysticalPendantFilterData()
  mysticalPendantFilterData.seasonChoice = setdefault(choice, 0)
  CollectionLogic.SetMysticalPendantFilterData(mysticalPendantFilterData)
  Module.Collection.Config.Events.evtOnWorkshopFilterSeasonChoiceChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2673-2681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ToggleMysticalPendantFilterQuality]
CollectionLogic.ToggleMysticalPendantFilterQuality = function(qualityId)
  local mysticalPendantFilterData = CollectionLogic.GetMysticalPendantFilterData()
  if mysticalPendantFilterData.selectedQualityIDs[qualityId] ~= nil then
    mysticalPendantFilterData.selectedQualityIDs[qualityId] = nil
  else
    mysticalPendantFilterData.selectedQualityIDs[qualityId] = true
  end
  Module.Collection.Config.Events.evtOnWorkshopFilterQualityChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2683-2686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:IsMysticalPendantFilterQualitySelected]
CollectionLogic.IsMysticalPendantFilterQualitySelected = function(qualityId)
  local mysticalPendantFilterData = CollectionLogic.GetMysticalPendantFilterData()
  return mysticalPendantFilterData.selectedQualityIDs[qualityId] == true
end

-- Original source @CollectionLogic.lua, lines 2688-2691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMysticalPendantFilterQuality]
CollectionLogic.GetMysticalPendantFilterQuality = function()
  local mysticalPendantFilterData = CollectionLogic.GetMysticalPendantFilterData()
  return mysticalPendantFilterData.selectedQualityIDs
end

-- Original source @CollectionLogic.lua, lines 2693-2697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:ClearMysticalPendantFilterQuality]
CollectionLogic.ClearMysticalPendantFilterQuality = function()
  local mysticalPendantFilterData = CollectionLogic.GetMysticalPendantFilterData()
  mysticalPendantFilterData.selectedQualityIDs = {}
  Module.Collection.Config.Events.evtOnWorkshopFilterQualityChanged:Invoke()
end

-- Original source @CollectionLogic.lua, lines 2699-2706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantIsOpenCollection]
CollectionLogic.GetPendantIsOpenCollection = function(pendantId)
  local config = CollectionLogic.GetPendantDataRow(pendantId)
  if config then
    return config.OpenCollection
  else
    return false
  end
end

-- Original source @CollectionLogic.lua, lines 2708-2715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantIsDisplayResources]
CollectionLogic.GetPendantIsDisplayResources = function(pendantId)
  local config = CollectionLogic.GetPendantDataRow(pendantId)
  if config then
    return config.DisplayResources
  else
    return false, false
  end
end

-- Original source @CollectionLogic.lua, lines 2717-2724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantIsOpenCollectionAndDisplayResources]
CollectionLogic.GetPendantIsOpenCollectionAndDisplayResources = function(pendantId)
  local config = CollectionLogic.GetPendantDataRow(pendantId)
  if config then
    return config.OpenCollection, config.DisplayResources
  else
    return false
  end
end

-- Original source @CollectionLogic.lua, lines 2726-2733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMandelBrickIdByPendantId]
CollectionLogic.GetMandelBrickIdByPendantId = function(pendantId)
  local config = CollectionLogic.GetPendantDataRow(pendantId)
  if config then
    return config.MandelBrickID or 0
  else
    return 16110001001
  end
end

-- Original source @CollectionLogic.lua, lines 2735-2741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetDownloadModuleKeyByItemId]
CollectionLogic.GetDownloadModuleKeyByItemId = function(itemId)
  local moduleKey = "WeaponSkin"
  moduleKey = itemId and Module.ExpansionPackCoordinator:GetDownloadCategary(itemId) or moduleKey
  return moduleKey
end

-- Original source @CollectionLogic.lua, lines 2743-2750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckDownloadedByItemId]
CollectionLogic.CheckDownloadedByItemId = function(itemId)
  local moduleKey = CollectionLogic.GetDownloadModuleKeyByItemId(itemId)
  if IsMobile() then
    return LiteDownloadManager:GetModuleStateByModuleName(moduleKey) == 1
  else
    return Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleKey)
  end
end

-- Original source @CollectionLogic.lua, lines 2752-2754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:OpenRandomSkinUI]
CollectionLogic.OpenRandomSkinUI = function(weaponID)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionRandomSkinOverviewPanel, nil, nil, weaponID)
end

-- Original source @CollectionLogic.lua, lines 2756-2758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIsSkinInRandomPool]
CollectionLogic.CheckIsSkinInRandomPool = function(skinId, skinGid)
  return Server.CollectionServer:CheckIsSkinInRandomPool(CollectionLogic.GetBaseWeaponIdFromSkinId(skinId), skinId, skinGid)
end

-- Original source @CollectionLogic.lua, lines 2760-2762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckAreAnySkinsInRandomPool]
CollectionLogic.CheckAreAnySkinsInRandomPool = function(weaponId)
  return Server.CollectionServer:CheckAreAnySkinsInRandomPool(weaponId)
end

-- Original source @CollectionLogic.lua, lines 2764-2766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIsRandomPoolEnabled]
CollectionLogic.CheckIsRandomPoolEnabled = function(baseWeaponId)
  return Server.CollectionServer:CheckIsRandomPoolEnabled(baseWeaponId)
end

-- Original source @CollectionLogic.lua, lines 2768-2770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UpdateRandomSkin]
CollectionLogic.UpdateRandomSkin = function(skinId, skinGid, bAppend, fCustomCallback)
  Server.CollectionServer:UpdateRandomSkinPool(CollectionLogic.GetBaseWeaponIdFromSkinId(skinId), {skinId}, {skinGid}, bAppend, false, fCustomCallback)
end

-- Original source @CollectionLogic.lua, lines 2772-2774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:EnableRandomSkin]
CollectionLogic.EnableRandomSkin = function(weaponId, bEnable, fCustomCallback)
  Server.CollectionServer:EnableRandomSkin(weaponId, bEnable, fCustomCallback)
end

-- Original source @CollectionLogic.lua, lines 2776-2778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UpdateAllRandomSkin]
CollectionLogic.UpdateAllRandomSkin = function(weaponId, skinIds, skinGids, fCustomCallback)
  Server.CollectionServer:UpdateRandomSkinPool(weaponId, skinIds, skinGids, false, true, fCustomCallback)
end

-- Original source @CollectionLogic.lua, lines 2780-2782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:OpenRandomMeleeSkinUI]
CollectionLogic.OpenRandomMeleeSkinUI = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionRandomMeleeSkinOverviewPanel, nil, nil)
end

-- Original source @CollectionLogic.lua, lines 2784-2786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIsMeleeSkinInRandomPool]
CollectionLogic.CheckIsMeleeSkinInRandomPool = function(skinId)
  return Server.CollectionServer:CheckIsMeleeSkinInRandomPool(skinId)
end

-- Original source @CollectionLogic.lua, lines 2788-2790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckAreAnyMeleeSkinsInRandomPool]
CollectionLogic.CheckAreAnyMeleeSkinsInRandomPool = function()
  return Server.CollectionServer:CheckAreAnyMeleeSkinsInRandomPool()
end

-- Original source @CollectionLogic.lua, lines 2792-2794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIsMeleeRandomPoolEnabled]
CollectionLogic.CheckIsMeleeRandomPoolEnabled = function()
  return Server.CollectionServer:CheckIsMeleeRandomPoolEnabled()
end

-- Original source @CollectionLogic.lua, lines 2796-2798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIsLastRandomMeleeSkin]
CollectionLogic.CheckIsLastRandomMeleeSkin = function(skinId)
  return Server.CollectionServer:CheckIsLastRandomMeleeSkin(skinId)
end

-- Original source @CollectionLogic.lua, lines 2800-2813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UpdateRandomMeleeSkin]
CollectionLogic.UpdateRandomMeleeSkin = function(skinId, bAppend, fCustomCallback)
  local skinItems = Server.CollectionServer:GetOwnedMeleeSkins()
  local skinIds = {}
  for id, skinGroup in pairs(skinItems) do
    if id == skinId then
      if bAppend then
        table.insert(skinIds, id)
      end
    elseif Server.CollectionServer:CheckIsMeleeSkinInRandomPool(id) then
      table.insert(skinIds, id)
    end
  end
  Server.CollectionServer:UpdateRandomMeleeSkinPool(skinIds, fCustomCallback)
end

-- Original source @CollectionLogic.lua, lines 2815-2817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:EnableRandomMeleeSkin]
CollectionLogic.EnableRandomMeleeSkin = function(bEnable, fCustomCallback)
  Server.CollectionServer:EnableRandomMeleeSkin(bEnable, fCustomCallback)
end

-- Original source @CollectionLogic.lua, lines 2819-2821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:UpdateAllRandomMeleeSkin]
CollectionLogic.UpdateAllRandomMeleeSkin = function(skinIds, fCustomCallback)
  Server.CollectionServer:UpdateRandomMeleeSkinPool(skinIds, fCustomCallback)
end

-- Original source @CollectionLogic.lua, lines 2823-2899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetProcessedPropExpireInfo]
CollectionLogic.GetProcessedPropExpireInfo = function(propId, bIgnoreExpired)
  local rawExpireInfo = Server.CollectionServer:GetPropExpireInfo(propId)
  if not rawExpireInfo or #rawExpireInfo == 0 then
    return nil
  end
  local currentTimestamp = Facade.ClockManager:GetServerTimestamp()
  local expireGroupMap = {}
  for index, info in ipairs(rawExpireInfo) do
    local secondsLeft = info.expireTime - currentTimestamp
    if 0 < secondsLeft then
      if 60 < secondsLeft then
        if 3600 < secondsLeft then
          if 86400 < secondsLeft then
            local day = math.floor(secondsLeft / 60 / 60 / 24)
            declare_if_nil(expireGroupMap, Module.Collection.Config.EExpireType.Days, {})
            declare_if_nil(expireGroupMap[Module.Collection.Config.EExpireType.Days], day, {
              expireTime = info.expireTime,
              num = 0
            })
            expireGroupMap[Module.Collection.Config.EExpireType.Days][day].num = expireGroupMap[Module.Collection.Config.EExpireType.Days][day].num + info.num
            expireGroupMap[Module.Collection.Config.EExpireType.Days][day].expireTime = math.min(info.expireTime, expireGroupMap[Module.Collection.Config.EExpireType.Days][day].expireTime)
          else
            local hour = math.floor(secondsLeft / 60 / 60)
            declare_if_nil(expireGroupMap, Module.Collection.Config.EExpireType.Hours, {})
            declare_if_nil(expireGroupMap[Module.Collection.Config.EExpireType.Hours], hour, {
              expireTime = info.expireTime,
              num = 0
            })
            expireGroupMap[Module.Collection.Config.EExpireType.Hours][hour].num = expireGroupMap[Module.Collection.Config.EExpireType.Hours][hour].num + info.num
            expireGroupMap[Module.Collection.Config.EExpireType.Hours][hour].expireTime = math.min(info.expireTime, expireGroupMap[Module.Collection.Config.EExpireType.Hours][hour].expireTime)
          end
        else
          local minute = math.floor(secondsLeft / 60)
          declare_if_nil(expireGroupMap, Module.Collection.Config.EExpireType.Minutes, {})
          declare_if_nil(expireGroupMap[Module.Collection.Config.EExpireType.Minutes], minute, {
            expireTime = info.expireTime,
            num = 0
          })
          expireGroupMap[Module.Collection.Config.EExpireType.Minutes][minute].num = expireGroupMap[Module.Collection.Config.EExpireType.Minutes][minute].num + info.num
          expireGroupMap[Module.Collection.Config.EExpireType.Minutes][minute].expireTime = math.min(info.expireTime, expireGroupMap[Module.Collection.Config.EExpireType.Minutes][minute].expireTime)
        end
      else
        declare_if_nil(expireGroupMap, Module.Collection.Config.EExpireType.Seconds, {})
        declare_if_nil(expireGroupMap[Module.Collection.Config.EExpireType.Seconds], 0, {
          expireTime = info.expireTime,
          num = 0
        })
        expireGroupMap[Module.Collection.Config.EExpireType.Seconds][0].num = expireGroupMap[Module.Collection.Config.EExpireType.Seconds][0].num + info.num
        expireGroupMap[Module.Collection.Config.EExpireType.Seconds][0].expireTime = math.min(info.expireTime, expireGroupMap[Module.Collection.Config.EExpireType.Seconds][0].expireTime)
      end
    elseif not bIgnoreExpired then
      declare_if_nil(expireGroupMap, Module.Collection.Config.EExpireType.Expired, {})
      declare_if_nil(expireGroupMap[Module.Collection.Config.EExpireType.Expired], 0, {expireTime = 0, num = 0})
      expireGroupMap[Module.Collection.Config.EExpireType.Expired][0].num = expireGroupMap[Module.Collection.Config.EExpireType.Expired][0].num + info.num
    end
  end
  local expireGroupList = {}
  for type, groupInfo in pairs(expireGroupMap) do
    for groupId, timeInfo in pairs(groupInfo) do
      local simpleExpireText = CollectionLogic.GetExpireTimeTextByTimestamp(timeInfo.expireTime)
      timeInfo.timeLeftText = StringUtil.Key2StrFormat(Module.Collection.Config.Loc.PropExpirationInTimeSimpleTip, {
        TimeText = simpleExpireText,
        Amount = timeInfo.num or 1
      })
      if type == Module.Collection.Config.EExpireType.Expired then
        timeInfo.timeLeftText_1 = Module.Collection.Config.Loc.Expired
        timeInfo.timeLeftText_2 = Module.Collection.Config.Loc.Expired
      elseif type == Module.Collection.Config.EExpireType.Seconds then
        timeInfo.timeLeftText_1 = StringUtil.Key2StrFormat(Module.Collection.Config.Loc.PropExpirationInSecondsTip, {
          Amount = timeInfo.num or 1
        })
        timeInfo.timeLeftText_2 = StringUtil.PluralTextFormat(Module.Collection.Config.Loc.PropExpirationInSecondsHint, {
          Amount = timeInfo.num or 1
        })
      elseif type == Module.Collection.Config.EExpireType.Minutes or type == Module.Collection.Config.EExpireType.Hours or type == Module.Collection.Config.EExpireType.Days then
        timeInfo.timeLeftText_1 = StringUtil.Key2StrFormat(Module.Collection.Config.Loc.PropExpirationInTimeTip, {
          TimeText = simpleExpireText,
          Amount = timeInfo.num or 1
        })
        timeInfo.timeLeftText_2 = StringUtil.PluralTextFormat(Module.Collection.Config.Loc.PropExpirationInTimeHint, {
          TimeText = simpleExpireText,
          Amount = timeInfo.num or 1
        })
      end
      table.insert(expireGroupList, timeInfo)
    end
  end
  table.sort(expireGroupList, function(timeInfoA, timeInfoB)
    return timeInfoA.expireTime < timeInfoB.expireTime
  end)
  return expireGroupList
end

-- Original source @CollectionLogic.lua, lines 2902-2924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetExpireTimeTextByTimestamp]
CollectionLogic.GetExpireTimeTextByTimestamp = function(expireTimestamp)
  local secondsLeft = expireTimestamp - Facade.ClockManager:GetServerTimestamp()
  if 0 < secondsLeft then
    if 60 < secondsLeft then
      if 3600 < secondsLeft then
        if 86400 < secondsLeft then
          local day = math.floor(secondsLeft / 60 / 60 / 24)
          return StringUtil.PluralTextFormat(Module.Collection.Config.Loc.NumOfDay, {Day = day})
        else
          local hour = math.floor(secondsLeft / 60 / 60)
          return StringUtil.PluralTextFormat(Module.Collection.Config.Loc.NumOfHour, {Hour = hour})
        end
      else
        local minute = math.floor(secondsLeft / 60)
        return StringUtil.PluralTextFormat(Module.Collection.Config.Loc.NumOfMinute, {Minute = minute})
      end
    else
      return Module.Collection.Config.Loc.InOneMinute
    end
  else
    return Module.Collection.Config.Loc.Expired
  end
end

-- Original source @CollectionLogic.lua, lines 2927-2961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetMandelBrickTopPrizeItemId]
CollectionLogic.GetMandelBrickTopPrizeItemId = function(mandelBrickId)
  local topPropId, itemMainType, itemSubType
  if isvalid(mandelBrickId) then
    local topQuality = -1
    local itemConfig = ItemConfigTool.GetItemConfigById(mandelBrickId)
    if itemConfig then
      local lotteryBoxGroupConfigRows = Server.StoreServer:GetLotteryBoxGroupConfigByID(itemConfig.ConnectedPool)
      for index, lotteryBoxGroupConfigRow in ipairs(lotteryBoxGroupConfigRows) do
        if lotteryBoxGroupConfigRow.CoreFlag == 1 then
          local lotteryBoxConfigRow = Server.StoreServer:GetLotteryBoxConfigByID(lotteryBoxGroupConfigRow.BoxID)
          local lotteryBoxPropConfigRows = {}
          Server.StoreServer:GetLotteryBoxPropConfigByID(lotteryBoxGroupConfigRow.GroupID, lotteryBoxPropConfigRows)
          for index, lotteryBoxPropConfigRow in ipairs(lotteryBoxPropConfigRows) do
            itemMainType = ItemHelperTool.GetMainTypeById(lotteryBoxPropConfigRow.PropID)
            itemSubType = ItemHelperTool.GetSubTypeById(lotteryBoxPropConfigRow.PropID)
            if itemMainType == EItemType.WeaponSkin or itemMainType == EItemType.Adapter and itemSubType == ItemConfig.EAdapterItemType.Pendant then
              itemConfig = ItemConfigTool.GetItemConfigById(lotteryBoxPropConfigRow.PropID)
              if itemConfig then
                if topQuality < itemConfig.Quality then
                  topQuality = itemConfig.Quality
                  topPropId = lotteryBoxPropConfigRow.PropID
                elseif itemConfig.Quality == topQuality and lotteryBoxConfigRow and lotteryBoxConfigRow.ShowID1 == lotteryBoxPropConfigRow.PropID then
                  topPropId = lotteryBoxPropConfigRow.PropID
                end
              end
            end
          end
        end
      end
    end
  end
  return topPropId, itemMainType, itemSubType
end

-- Original source @CollectionLogic.lua, lines 2963-2967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:RegStackUIInputSummary]
CollectionLogic.RegStackUIInputSummary = function(summary, bReplace)
  if IsHD() then
    Module.CommonBar:SetBottomBarTempInputSummaryList(summary or {}, bReplace, bReplace)
  end
end

-- Original source @CollectionLogic.lua, lines 2969-2971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:SetTempCabinetData]
CollectionLogic.SetTempCabinetData = function(cabinetData)
  Module.Collection.Field:SetTempCabinetData(cabinetData)
end

-- Original source @CollectionLogic.lua, lines 2973-2975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetTempCabinetData]
CollectionLogic.GetTempCabinetData = function()
  return Module.Collection.Field:GetTempCabinetData()
end

-- Original source @CollectionLogic.lua, lines 2977-3007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckNeedSaveCabinetData]
CollectionLogic.CheckNeedSaveCabinetData = function(tempCabinetData)
  if not tempCabinetData then
    return false
  end
  local oldData = Server.CollectionServer:GetCabinetData()
  if #tempCabinetData ~= #oldData then
    return true
  end
  for index, tempShelfData in ipairs(tempCabinetData) do
    if oldData[index] then
      if tempShelfData.themeID ~= oldData[index].themeID or tempShelfData.lightColor ~= oldData[index].lightColor or tempShelfData.cabinetColor ~= oldData[index].cabinetColor or table.nums(tempShelfData.hangerIndexToFigureData) ~= table.nums(oldData[index].hangerIndexToFigureData) then
        return true
      end
      for hangerIndex, figureData in pairs(tempShelfData.hangerIndexToFigureData) do
        if oldData[index].hangerIndexToFigureData[hangerIndex] then
          if figureData.id ~= oldData[index].hangerIndexToFigureData[hangerIndex].id or figureData.gid ~= oldData[index].hangerIndexToFigureData[hangerIndex].gid then
            return true
          end
        else
          return true
        end
      end
    end
  end
  return false
end

-- Original source @CollectionLogic.lua, lines 3009-3044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantThemeInfoList]
CollectionLogic.GetPendantThemeInfoList = function()
  local themeInfoList
  if not themeInfoList then
    local cabinetShelfDataTable = Facade.TableManager:GetTable("CabinetShelfDataTable")
    themeInfoList = {}
    if isvalid(cabinetShelfDataTable) then
      local newThemeInfo
      for key, tableRow in cabinetShelfDataTable:LessGCPairs() do
        newThemeInfo = {
          themeID = tableRow.ThemeID,
          themeTitle = tableRow.ThemeTitle,
          themeIcon = tableRow.ThemeIcon,
          figureSlotNum = tableRow.FigureSlotNum,
          hangerIndexToFigureID = {}
        }
        for hangerPos, figureID in pairs(tableRow.SpecificFigureIDsMap) do
          declare_if_nil(newThemeInfo.hangerIndexToFigureID, hangerPos + 1, figureID)
        end
        table.insert(themeInfoList, newThemeInfo)
      end
      table.sort(themeInfoList, function(themeInfoA, themeInfoB)
        if themeInfoA.themeID == 0 then
          return true
        elseif themeInfoB.themeID == 0 then
          return false
        else
          return themeInfoA.themeID > themeInfoB.themeID
        end
      end)
    end
  end
  Module.Collection.Field:SetPendantThemeInfoList(themeInfoList)
  return themeInfoList
end

-- Original source @CollectionLogic.lua, lines 3046-3053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantThemeHangerNum]
CollectionLogic.GetPendantThemeHangerNum = function(themeID)
  local hangerNum
  local cabinetShelfDataTable = Facade.TableManager:GetTable("CabinetShelfDataTable")
  if isvalid(cabinetShelfDataTable) then
    hangerNum = cabinetShelfDataTable:GetRowField(tostring(themeID), "FigureSlotNum")
  end
  return hangerNum or 0
end

-- Original source @CollectionLogic.lua, lines 3055-3069.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantThemeTotalNum]
CollectionLogic.GetPendantThemeTotalNum = function(themeID)
  local totalNum = -1
  local cabinetShelfDataTable = Facade.TableManager:GetTable("CabinetShelfDataTable")
  if isvalid(cabinetShelfDataTable) then
    local hangerIndexToFigureIDMap = cabinetShelfDataTable:GetRowField(tostring(themeID), "SpecificFigureIDsMap")
    for hangerIndex, pendantID in pairs(hangerIndexToFigureIDMap) do
      if totalNum == -1 then
        totalNum = Server.CollectionServer:GetHangingInstanceNum(pendantID)
      else
        totalNum = math.min(totalNum, Server.CollectionServer:GetHangingInstanceNum(pendantID))
      end
    end
  end
  return math.max(0, totalNum)
end

-- Original source @CollectionLogic.lua, lines 3071-3075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantThemeAvailableNum]
CollectionLogic.GetPendantThemeAvailableNum = function(themeID)
  local totalNum = CollectionLogic.GetPendantThemeTotalNum(themeID)
  local appliedNum = CollectionLogic.GetPendantThemeAppliedNum(themeID)
  return math.max(0, totalNum - appliedNum)
end

-- Original source @CollectionLogic.lua, lines 3077-3088.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantThemeAppliedNum]
CollectionLogic.GetPendantThemeAppliedNum = function(themeID)
  local cabinetData = CollectionLogic.GetTempCabinetData()
  local count = 0
  if cabinetData then
    for index, shelfInfo in ipairs(cabinetData) do
      if shelfInfo.themeID == themeID then
        count = count + 1
      end
    end
  end
  return count
end

-- Original source @CollectionLogic.lua, lines 3090-3099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckPendantIsAvailableForTheme]
CollectionLogic.CheckPendantIsAvailableForTheme = function(pendantID)
  local pendantThemeID = CollectionLogic.GetSeasonIdByPropId(pendantID)
  local themeAvailableNum = CollectionLogic.GetPendantThemeAvailableNum(pendantThemeID)
  if 0 < themeAvailableNum then
    return true
  end
  local themeTotalNum = CollectionLogic.GetPendantThemeTotalNum(pendantThemeID)
  local pendantInsNum = Server.CollectionServer:GetHangingInstanceNum(pendantID)
  return themeTotalNum < pendantInsNum
end

-- Original source @CollectionLogic.lua, lines 3101-3115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantThemeUnlockProgress]
CollectionLogic.GetPendantThemeUnlockProgress = function(themeID)
  local curValue, maxValue = 0
  local themeTotalNum = CollectionLogic.GetPendantThemeTotalNum(themeID)
  local cabinetShelfDataTable = Facade.TableManager:GetTable("CabinetShelfDataTable")
  if isvalid(cabinetShelfDataTable) then
    local hangerIndexToFigureIDMap = cabinetShelfDataTable:GetRowField(tostring(themeID), "SpecificFigureIDsMap")
    maxValue = table.nums(hangerIndexToFigureIDMap)
    for hangerIndex, pendantID in pairs(hangerIndexToFigureIDMap) do
      if themeTotalNum < Server.CollectionServer:GetHangingInstanceNum(pendantID) then
        curValue = curValue + 1
      end
    end
  end
  return curValue, maxValue
end

-- Original source @CollectionLogic.lua, lines 3117-3153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckNeedTransferPendantInCabinet]
CollectionLogic.CheckNeedTransferPendantInCabinet = function(themeID, targetShelfIndex)
  local cabinetData = CollectionLogic.GetTempCabinetData()
  local sourceInfoMap = {}
  local themePendantIDToNumInCabinet = {}
  local pendantIDsOfTheme = {}
  local cabinetShelfDataTable = Facade.TableManager:GetTable("CabinetShelfDataTable")
  if isvalid(cabinetShelfDataTable) then
    local hangerIndexToFigureIDMap = cabinetShelfDataTable:GetRowField(tostring(themeID), "SpecificFigureIDsMap")
    if isvalid(hangerIndexToFigureIDMap) then
      pendantIDsOfTheme = table.values(hangerIndexToFigureIDMap)
    end
  end
  for shelfIndex, shelfData in ipairs(cabinetData) do
    if shelfIndex ~= targetShelfIndex then
      for hangerIndex, pendantInfo in pairs(shelfData.hangerIndexToFigureData) do
        if table.contains(pendantIDsOfTheme, pendantInfo.id) then
          declare_if_nil(themePendantIDToNumInCabinet, pendantInfo.id, 0)
          themePendantIDToNumInCabinet[pendantInfo.id] = themePendantIDToNumInCabinet[pendantInfo.id] + 1
          if shelfData.themeID == 0 then
            declare_if_nil(sourceInfoMap, shelfIndex, {})
            declare_if_nil(sourceInfoMap[shelfIndex], pendantInfo.id, true)
          end
        end
      end
    end
  end
  local transferInfoMap = {}
  for shelfIndex, pendantInfo in pairs(sourceInfoMap) do
    for pendantID, value in pairs(pendantInfo) do
      if themePendantIDToNumInCabinet[pendantID] >= Server.CollectionServer:GetHangingInstanceNum(pendantID) then
        declare_if_nil(transferInfoMap, shelfIndex, {})
        declare_if_nil(transferInfoMap[shelfIndex], pendantID, true)
      end
    end
  end
  return 0 < table.nums(transferInfoMap), transferInfoMap
end

-- Original source @CollectionLogic.lua, lines 3155-3173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIsPendantInCabinet]
CollectionLogic.CheckIsPendantInCabinet = function(pendantItem, bCheckInstance)
  local tempCabinetData = CollectionLogic.GetTempCabinetData()
  if pendantItem and tempCabinetData then
    for index, shelfData in ipairs(tempCabinetData) do
      for hangerIndex, figureData in pairs(shelfData.hangerIndexToFigureData) do
        if figureData.id == pendantItem.id then
          if bCheckInstance then
            if figureData.gid == pendantItem.gid then
              return true
            end
          else
            return true
          end
        end
      end
    end
  end
  return false
end

-- Original source @CollectionLogic.lua, lines 3175-3191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckAreAllPendantInstInCabinetThemeShelf]
CollectionLogic.CheckAreAllPendantInstInCabinetThemeShelf = function(pendantID)
  local tempCabinetData = CollectionLogic.GetTempCabinetData()
  local pendantInstCout = 0
  if tempCabinetData then
    for index, shelfData in ipairs(tempCabinetData) do
      if 0 < shelfData.themeID then
        for hangerIndex, figureData in pairs(shelfData.hangerIndexToFigureData) do
          if figureData.id == pendantID then
            pendantInstCout = pendantInstCout + 1
            break
          end
        end
      end
    end
  end
  return Server.CollectionServer:GetHangingInstanceNum(pendantID) == pendantInstCout
end

-- Original source @CollectionLogic.lua, lines 3194-3212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckIsPendantInCabinetThemeShelf]
CollectionLogic.CheckIsPendantInCabinetThemeShelf = function(pendantItem, bCheckInstance)
  local tempCabinetData = CollectionLogic.GetTempCabinetData()
  if pendantItem and tempCabinetData then
    for index, shelfData in ipairs(tempCabinetData) do
      for hangerIndex, figureData in pairs(shelfData.hangerIndexToFigureData) do
        if figureData.id == pendantItem.id then
          if bCheckInstance then
            if figureData.gid == pendantItem.gid then
              return shelfData.themeID > 0
            end
          else
            return shelfData.themeID > 0
          end
        end
      end
    end
  end
  return false
end

-- Original source @CollectionLogic.lua, lines 3215-3227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetPendantAtIndexInCabinet]
CollectionLogic.GetPendantAtIndexInCabinet = function(targetShelfIndex, targetHangerIndex)
  local tempCabinetData = CollectionLogic.GetTempCabinetData()
  if tempCabinetData then
    for shelfIndex, shelfData in ipairs(tempCabinetData) do
      for hangerIndex, figureData in pairs(shelfData.hangerIndexToFigureData) do
        if shelfIndex == targetShelfIndex and hangerIndex == targetHangerIndex then
          return Server.CollectionServer:GetHangingIfOwned(figureData.id, figureData.gid)
        end
      end
    end
  end
  return nil
end

-- Original source @CollectionLogic.lua, lines 3229-3241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:GetIndexOfPendantInCabinet]
CollectionLogic.GetIndexOfPendantInCabinet = function(pendantItem)
  local tempCabinetData = CollectionLogic.GetTempCabinetData()
  if tempCabinetData then
    for shelfIndex, shelfData in ipairs(tempCabinetData) do
      for hangerIndex, figureData in pairs(shelfData.hangerIndexToFigureData) do
        if figureData.id == pendantItem.id and figureData.gid == pendantItem.gid then
          return shelfIndex, hangerIndex
        end
      end
    end
  end
  return 0, 0
end

-- Original source @CollectionLogic.lua, lines 3244-3254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionLogic][string:CheckPendantThemeApplied]
CollectionLogic.CheckPendantThemeApplied = function(themeID)
  local tempCabinetData = CollectionLogic.GetTempCabinetData()
  if tempCabinetData then
    for shelfIndex, shelfData in ipairs(tempCabinetData) do
      if shelfData.themeID == themeID then
        return true
      end
    end
  end
  return false
end

return CollectionLogic
