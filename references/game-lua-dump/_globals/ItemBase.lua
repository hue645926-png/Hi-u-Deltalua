-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ItemBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemBase = {}

-- Original source @ItemBase.lua, lines 137-139.
-- First live path: PRIMARY._G[string:ItemBase][string:SetupArchiveInfo].<upvalue:log>
ItemBase.ItemBase_SetupArchiveInfo = function(...)
  loginfo("[ItemBase]", ...)
end

-- Original source @ItemBase.lua, lines 141-143.
-- First live path: PRIMARY._G[string:ItemBase][string:_LoadItemInfo].<upvalue:logerr>
ItemBase.ItemBase_LoadItemInfo = function(...)
  logerror("[ItemBase]", ...)
end

-- Original source @ItemBase.lua, lines 149-228.
-- First live path: PRIMARY._G[string:ItemBase][string:Ctor]
ItemBase.ItemBase_Ctor = function(self, id, num, gid, bNewAdded, groupID, bForceNotLegit)
  self.id = id or 0
  self:InternalSetGid(gid, bForceNotLegit)
  self.num = num or 1
  self.bindType = 1
  self.bindPlayerId = 0
  self.aginType = 0
  self.aginBeginTime = 0
  self.aginDuration = 0
  self.useCnt = 0
  self.priority = -1
  self.weight = 0
  self.expireTimesTamp = 0
  self.gainedTime = 0
  self._MPHeroItemSkinRawPropInfo = nil
  self.SocketId = 0
  self._itemUsingState = EItemState.ItemState_None
  self._itemUsingPlayerUin = 0
  self._curChosenIdx = 1
  self._typePropList = {}
  self._archiveInfo = {
    CharacterName = "",
    CharacterAvatarID = "",
    Ascription = EArchiveAscription.EArchiveAscription_None,
    BeKilledUin = 0,
    bBornInCurrentRoom = false,
    CustomID = 0,
    EquipmentValue = 0,
    CNKillTimestampUseUTC0 = false
  }
  self._extraRecord = {OwnerName = "", TimeStamp = 0}
  self._ownerPlayerId = 0
  self.coins = 0
  self.remainTimes = 0
  self._feature = nil
  self:_InitFeatureById(id)
  self:_LoadItemInfo()
  self._bModularDescDirty = true
  self.localPickupFrame = 0
  self.modifyTimeStamp = 0
  self.descCount = 0
  self.descAttrCount = 0
  self._itemUsingState = EItemState.ItemState_None
  self._useFinishTime = -1
  self._preUseAnimSeconds = 0
  self._reloadExtraDelay = 0
  self.previousNum = 0
  self.endUsingTime = 0
  self._bSkinDescFromrPropInfo = false
  self.searchDoneStamp = -1
  self.weaponRackInfo = nil
  self.footballSignature = nil
  self.paperPieceInfo = nil
  self.bNeedRefresh = false
end

-- Original source @ItemBase.lua, lines 230-246.
-- First live path: PRIMARY._G[string:ItemBase][string:InternalSetGid]
ItemBase.ItemBase_InternalSetGid = function(self, gid, bForceNotLegit)
  bForceNotLegit = setdefault(bForceNotLegit, false)
  if gid then
    self.instanceId = gid
    if bForceNotLegit then
      self.bLegitGid = false
    else
      self.bLegitGid = true
    end
  else
    self.instanceId = GetGid()
    self.bLegitGid = false
  end
  self.gid = self.instanceId
end

-- Original source @ItemBase.lua, lines 248-282.
-- First live path: PRIMARY._G[string:ItemBase][string:SetupArchiveInfo]
ItemBase.ItemBase_SetupArchiveInfo__L248_282 = function(self, cppArchiveInfo)
  local archiveInfoTable = self._archiveInfo
  archiveInfoTable.CharacterName = cppArchiveInfo.CharacterName
  archiveInfoTable.Ascription = cppArchiveInfo.Ascription
  archiveInfoTable.CharacterAvatarID = cppArchiveInfo.CharacterAvatarID
  archiveInfoTable.CharacterAvatarLevel = cppArchiveInfo.CharacterAvatarLevel
  archiveInfoTable.MajorRankID = cppArchiveInfo.MajorRankID
  archiveInfoTable.BeKilledType = cppArchiveInfo.BeKilledType
  archiveInfoTable.KillerName = cppArchiveInfo.KillerName
  archiveInfoTable.KillerWeaponID = cppArchiveInfo.KillerWeaponID
  archiveInfoTable.KillTimestamp = not (not IsBuildRegionCN() or cppArchiveInfo.CNKillTimestampUseUTC0) and math.max(cppArchiveInfo.KillTimestamp - 28800, 0) or cppArchiveInfo.KillTimestamp
  archiveInfoTable.KillerAmmoId = cppArchiveInfo.KillerAmmoId
  archiveInfoTable.BeKilledUin = cppArchiveInfo.BeKilledUin
  archiveInfoTable.MapID = cppArchiveInfo.MapID
  archiveInfoTable.bBornInCurrentRoom = cppArchiveInfo.bBornInCurrentRoom
  archiveInfoTable.KillerAmmoLevel = cppArchiveInfo.KillerAmmoLevel
  archiveInfoTable.CustomID = cppArchiveInfo.CustomID
  archiveInfoTable.EquipmentValue = cppArchiveInfo.EquipmentValue
  archiveInfoTable.CNKillTimestampUseUTC0 = cppArchiveInfo.CNKillTimestampUseUTC0
  self.name = ItemConfigTool.GetCustomizedDogTagName(cppArchiveInfo.CustomID) or self.name
  log("SetupArchiveInfo", archiveInfoTable.CharacterName, archiveInfoTable.Ascription, archiveInfoTable.CharacterAvatarID, archiveInfoTable.BeKilledUin, archiveInfoTable.CustomID, archiveInfoTable.MajorRankID, archiveInfoTable.EquipmentValue, archiveInfoTable.CNKillTimestampUseUTC0)
end

-- Original source @ItemBase.lua, lines 284-291.
-- First live path: PRIMARY._G[string:ItemBase][string:SetExtraRecord]
ItemBase.ItemBase_SetExtraRecord = function(self, extraRecord)
  self._extraRecord.OwnerName = extraRecord.OwnerName
  if IsBuildRegionCN() then
    self._extraRecord.TimeStamp = math.max(extraRecord.TimeStamp - 28800, 0)
  else
    self._extraRecord.TimeStamp = extraRecord.TimeStamp
  end
end

-- Original source @ItemBase.lua, lines 294-350.
-- First live path: PRIMARY._G[string:ItemBase][string:SetupArchiveInfoByProp]
ItemBase.ItemBase_SetupArchiveInfoByProp = function(self, propInfo)
  local propRecord = propInfo.record
  if propRecord then
    local recordType = propRecord.RecordType
    local ascription
    if recordType == PropRecordType.PropRecordPlayer then
      ascription = EArchiveAscription.EArchiveAscription_Player
    elseif recordType == PropRecordType.PropRecordAI then
      ascription = EArchiveAscription.EArchiveAscription_AI
    else
      ascription = EArchiveAscription.EArchiveAscription_None
    end
    self._archiveInfo = {
      CharacterName = propRecord.Owner,
      CharacterAvatarID = propRecord.AvatarID,
      Ascription = ascription,
      CharacterAvatarLevel = propRecord.OwnerLevel,
      MajorRankID = propRecord.MajorRankID,
      BeKilledType = propRecord.DeathReason,
      KillerName = propRecord.Killer,
      KillerWeaponID = propRecord.KillerWeaponID,
      KillTimestamp = not (not IsBuildRegionCN() or propRecord.CNKillTimestampUseUTC0) and math.max(propRecord.KillTimestamp - 28800, 0) or propRecord.KillTimestamp,
      KillerAmmoId = propRecord.KillerBulletID,
      KillerAmmoLevel = propRecord.KillerBulletLevel,
      BeKilledUin = 0,
      MapID = propRecord.MapID,
      bBornInCurrentRoom = false,
      CustomID = propRecord.CustomID,
      EquipmentValue = propRecord.EquipmentValue,
      CNKillTimestampUseUTC0 = propRecord.CNKillTimestampUseUTC0
    }
    self.name = ItemConfigTool.GetCustomizedDogTagName(propRecord.CustomID) or self.name
  else
    self._archiveInfo = {
      CharacterName = "",
      CharacterAvatarID = 0,
      Ascription = EArchiveAscription.EArchiveAscription_None,
      CharacterAvatarLevel = 0,
      MajorRankID = 0,
      BeKilledType = 0,
      KillerName = "",
      KillerWeaponID = 0,
      KillTimestamp = 0,
      KillerAmmoId = 0,
      KillerAmmoLevel = 0,
      BeKilledUin = 0,
      MapID = 0,
      CustomID = 0,
      EquipmentValue = 0,
      CNKillTimestampUseUTC0 = false
    }
  end
end

-- Original source @ItemBase.lua, lines 352-354.
-- First live path: PRIMARY._G[string:ItemBase][string:GetArchiveInfo]
ItemBase.ItemBase_GetArchiveInfo = function(self)
  return self._archiveInfo
end

-- Original source @ItemBase.lua, lines 356-358.
-- First live path: PRIMARY._G[string:ItemBase][string:GetExtraRecord]
ItemBase.ItemBase_GetExtraRecord = function(self)
  return self._extraRecord
end

-- Original source @ItemBase.lua, lines 360-362.
-- First live path: PRIMARY._G[string:ItemBase][string:GetOwnerPlayerId]
ItemBase.ItemBase_GetOwnerPlayerId = function(self)
  return self._ownerPlayerId
end

-- Original source @ItemBase.lua, lines 365-379.
-- First live path: PRIMARY._G[string:ItemBase][string:_CalItemPriority]
ItemBase.ItemBase_CalItemPriority = function(self)
  local priorityRow
  local firstTwoDigitStr = tostring(self.itemMainType)
  priorityRow = priorityTable[firstTwoDigitStr]
  if not priorityRow then
    local firstFourDigitStr = self.itemMainType * 100 + self.itemSubType
    priorityRow = priorityTable[firstFourDigitStr]
  end
  if not priorityRow then
    return -1
  end
  return priorityRow.Priority
end

-- Original source @ItemBase.lua, lines 390-490.
-- First live path: PRIMARY._G[string:ItemBase][string:_LoadItemInfo]
ItemBase.ItemBase_LoadItemInfo__L390_490 = function(self)
  local itemData = ItemConfigTool.GetItemConfigById(self.id)
  if not itemData then
    logerror(">>>> xhz >>>> Item basic info not found, check id: ", self.Id, debug.traceback())
    self.name = "INFO_NOT_FOUND"
    self.subName = "INFO_NOT_FOUND"
    self.shortName = "INFO_NOT_FOUND"
    self.shortNameSec = "INFO_NOT_FOUND"
    self.quality = ItemConfig.MinItemQuality
    self.description = "INFO_NOT_FOUND"
    self.length = 1
    self.width = 1
    self.bIsCheck = false
    self.bitUsage = ""
    self.size = self.length * self.width
    self.itemMainType = ItemHelperTool.GetMainTypeById(self.id) or 0
    self.itemSubType = ItemHelperTool.GetSubTypeById(self.id) or 0
    self.itemThirdType = ItemHelperTool.GetThirdTypeById(self.id) or 0
    self.itemDurableType = ItemHelperTool.GetMedicalDurableTypeById(self.id) or 0
    self.canStack = false
    self.maxStackCount = 1
    self.itemMainTagID = 0
    self.itemMainTagName = ""
    self.itemSubTagID = 0
    self.itemSubTagName = ""
    self.gameItemType = 0
    self.canUse = false
    self.sortWeight = 0
    self.commercializeType = 0
    self.modifyParam = 0
    self.modifyParam2 = 0
    self.modifyParamArena = 0
    self.modifyParam2Arena = 0
  else
    batchReadFunc(itemData, self)
    if self.quality < ItemConfig.MinItemQuality or self.quality > ItemConfig.MaxItemQuality then
      logerr(string.format("Item [%s] has wrong quality value [%d]", self.name, self.quality))
      self.quality = ItemConfig.MinItemQuality
    end
    self.weight = math.abs(itemData.Weight * self.num)
    self.size = self.length * self.width
    self.itemMainType = ItemHelperTool.GetMainTypeById(self.id)
    self.itemSubType = ItemHelperTool.GetSubTypeById(self.id)
    self.itemThirdType = ItemHelperTool.GetThirdTypeById(self.id)
    self.itemDurableType = ItemHelperTool.GetMedicalDurableTypeById(self.id)
    self.itemMainTagName = ItemConfigTool.GetItemTagName(self.itemMainTagID)
    self.itemSubTagName = ItemConfigTool.GetItemTagName(self.itemSubTagID)
    self.prefixName = ItemConfigTool.GetNamePrefix(self.itemMainType, self.itemSubType)
    if self.prefixName then
      self.name = StringUtil.SequentialFormat(Module.CommonWidget.Config.Loc.GameItemNameWithPrefix, self.prefixName, self.name)
    end
    self.canStack = 1 < self.maxStackCount
    if self.maxStackCount == 0 then
      self.maxStackCount = 1
    end
    local gameItemConfig = Server.CollectionServer:GetGameItemConfigById(self.id)
    if gameItemConfig then
      self.name = gameItemConfig.Name
      self.description = gameItemConfig.Description
      self.quality = gameItemConfig.Quality
    end
    if tostring(self.name):find("%[Term#") then
      self.name = LocalizeTool.ConvertTermText(self.name)
    end
  end
  self.itemAsset = self.id ~= UnSearchedItemID and ItemConfigTool.GetItemAssetById(self.id) or nil
  self.itemIconPath = defaultItemIconPath
  self.itemFoldedIconPath = defaultItemIconPath
  self.itemSpriteIcon = ""
  if self.itemAsset then
    self.itemIconPath = self.itemAsset.ItemIconPath
    self.itemFoldedIconPath = self.itemAsset.ItemIconPathAfterFold
  elseif self.id ~= UnSearchedItemID then
    loginfo("ItemBase:_LoadItemInfo unable to find CommonItemAssets for", self.id)
  end
  if self.itemAsset and self.itemAsset.ItemSpriteIcon then
    self.itemSpriteIcon = FLuaHelper.SoftObjectPtrToString(self.itemAsset.ItemSpriteIcon)
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    self.priority = self:_CalItemPriority()
  else
    self.priority = -1
  end
end

-- Original source @ItemBase.lua, lines 493-569.
-- First live path: PRIMARY._G[string:ItemBase][string:SetRawPropInfo]
ItemBase.ItemBase_SetRawPropInfo = function(self, propInfo, bBuildDescFromPropInfo)
  bBuildDescFromPropInfo = setdefault(bBuildDescFromPropInfo, true)
  if propInfo then
    self:SetModularDescDirty(true)
    self:_InitFeatureByProp(propInfo)
    self.rawPropInfo = propInfo
    self.num = propInfo.num
    if ItemOperaTool.CheckRunWarehouseLogic() then
      self.instanceId = propInfo.gid
      self.gid = propInfo.gid
    end
    self.components = self.rawPropInfo.components
    self.bindType = propInfo.bind_type or self.bindType
    self.bindPlayerId = propInfo.bind_player or self.bindPlayerId
    self.aginType = propInfo.aging_type or self.aginType
    self.aginBeginTime = propInfo.aging_begin_time or self.aginBeginTime
    self.aginDuration = propInfo.aging_duration or self.aginDuration
    self.useCnt = propInfo.use_cnt or self.useCnt
    self.bNeedBuy = propInfo.bNeedBuy or false
    self.expireTimesTamp = propInfo.expire_timestamp or self.expireTimesTamp
    self.gainedTime = propInfo.gained_time or self.gainedTime
    local defaultFeature = self:GetFeature(EFeatureType.Default)
    if defaultFeature then
      if defaultFeature:IsPlayerArchiveItem() then
        self:SetupArchiveInfoByProp(propInfo)
      end
      if defaultFeature:IsGoldNest() and propInfo.gold_egg_record then
        self._extraRecord.OwnerName = propInfo.gold_egg_record.owner
        if IsBuildRegionCN() then
          self._extraRecord.TimeStamp = math.max(propInfo.gold_egg_record.time - 28800, 0)
        else
          self._extraRecord.TimeStamp = propInfo.gold_egg_record.time
        end
      end
      if defaultFeature:IsRedEnvelope() then
        local times, coins = 0, 0
        times, coins = URedPackageConfigWrapper.GetRedEnvelopeTotalTimesAndCoins(propInfo.id, times, coins)
        self.remainTimes = times - propInfo.red_envelope.given_num
        self.coins = coins - propInfo.red_envelope.given_price
      end
      if defaultFeature:IsHongBao() then
        self.coins = propInfo.red_envelope.hongbao_price
        self._extraRecord.OwnerName = propInfo.red_envelope.sender_nick
      end
    end
    self._ownerPlayerId = propInfo.owner_player_id
    self:CalculateWeightByRawPropInfo()
    ItemBase.evtItemInfoUpdate:Invoke(self)
  else
    loginfo("[ItemBase:SetRawPropInfo] Pass a nil propinfo, item id:", self.id)
  end
end

-- Original source @ItemBase.lua, lines 571-573.
-- First live path: PRIMARY._G[string:ItemBase][string:SetRawPropInfoCopyed]
ItemBase.ItemBase_SetRawPropInfoCopyed = function(self, propinfo)
  self._rawPropInfo = propinfo
end

-- Original source @ItemBase.lua, lines 575-614.
-- First live path: PRIMARY._G[string:ItemBase][string:CalculateWeightByRawPropInfo]
ItemBase.ItemBase_CalculateWeightByRawPropInfo = function(self)
  local function GetWeightFromPropInfo(propInfo)
    if not propInfo.num then
      loginfo("propInfo num should not be zero,id = ", propInfo.id)
      
      return 0
    end
    local comTotalWeight = 0
    local num = math.max(propInfo.num, 1)
    local componentItem = ItemConfigTool.GetItemConfigById(propInfo.id)
    if componentItem then
      comTotalWeight = (componentItem.Weight or 0) * num
      for _, component in ipairs(propInfo.components) do
        comTotalWeight = comTotalWeight + GetWeightFromPropInfo(component.prop_data)
      end
    end
    return comTotalWeight
  end

  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local bulletWeight = 0
    local bullets = WeaponAssemblyTool.GetWeaponBullets(self:GetRawPropInfo())
    if not table.isempty(bullets) then
      for _, bulletPropInfo in ipairs(bullets) do
        local itemData = ItemConfigTool.GetItemConfigById(bulletPropInfo.id)
        if itemData then
          bulletWeight = bulletWeight + itemData.Weight * bulletPropInfo.num
        end
      end
    end
    self.weight = math.abs(GetWeightFromPropInfo(self.rawPropInfo)) + bulletWeight
  else
    local itemData = ItemConfigTool.GetItemConfigById(self.id)
    if itemData ~= nil then
      self.weight = math.abs(itemData.Weight * self.num)
    end
  end
end

-- Original source @ItemBase.lua, lines 616-618.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRawPropInfo]
ItemBase.ItemBase_GetRawPropInfo = function(self)
  return self.rawPropInfo
end

-- Original source @ItemBase.lua, lines 620-625.
-- First live path: PRIMARY._G[string:ItemBase][string:SetFakeIDs]
ItemBase.ItemBase_SetFakeIDs = function(self, itemID, GUID)
  self.id = itemID
  self.gid = GUID
  self:_InitFeatureById(itemID)
  self:_LoadItemInfo()
end

-- Original source @ItemBase.lua, lines 631-636.
-- First live path: PRIMARY._G[string:ItemBase][string:SetWeaponSkinInfo2PropInfo]
ItemBase.ItemBase_SetWeaponSkinInfo2PropInfo = function(propinfo, skininfo)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.skinInfo = skininfo
end

-- Original source @ItemBase.lua, lines 640-647.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWeaponSkinInfoFromPropInfo]
ItemBase.ItemBase_GetWeaponSkinInfoFromPropInfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return nil
  end
  local skinInfo = propinfo.weapon.skinInfo
  return skinInfo
end

-- Original source @ItemBase.lua, lines 651-656.
-- First live path: PRIMARY._G[string:ItemBase][string:SetWeaponMysticalSkinInfo2PropInfo]
ItemBase.ItemBase_SetWeaponMysticalSkinInfo2PropInfo = function(propinfo, mysticalSkinInfo)
  if propinfo == nil then
    return
  end
  propinfo.mystical_skin_data = mysticalSkinInfo
end

-- Original source @ItemBase.lua, lines 660-667.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWeaponMysticalSkinInfoFromPropInfo]
ItemBase.ItemBase_GetWeaponMysticalSkinInfoFromPropInfo = function(propinfo)
  if propinfo == nil then
    return nil
  end
  local mysticalSkinInfo = propinfo.mystical_skin_data
  return mysticalSkinInfo
end

-- Original source @ItemBase.lua, lines 669-674.
-- First live path: PRIMARY._G[string:ItemBase][string:SetWeaponSkinID2PropInfo]
ItemBase.ItemBase_SetWeaponSkinID2PropInfo = function(propinfo, skinID)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.skin_id = skinID
end

-- Original source @ItemBase.lua, lines 676-682.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWeaponSkinIDFromPropInfo]
ItemBase.ItemBase_GetWeaponSkinIDFromPropInfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  local id = propinfo.weapon.skin_id
  return id
end

-- Original source @ItemBase.lua, lines 684-689.
-- First live path: PRIMARY._G[string:ItemBase][string:SetWeaponSkinGUID2PropInfo]
ItemBase.ItemBase_SetWeaponSkinGUID2PropInfo = function(propinfo, skinGUID)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.skin_gid = skinGUID
end

-- Original source @ItemBase.lua, lines 691-697.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWeaponSkinGUIDFromPropInfo]
ItemBase.ItemBase_GetWeaponSkinGUIDFromPropInfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  local guid = propinfo.weapon.skin_gid
  return guid
end

-- Original source @ItemBase.lua, lines 699-704.
-- First live path: PRIMARY._G[string:ItemBase][string:SetWeaponPendantID2PropInfo]
ItemBase.ItemBase_SetWeaponPendantID2PropInfo = function(propinfo, pendantID)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.pendant_id = pendantID
end

-- Original source @ItemBase.lua, lines 706-716.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWeaponPendantIDFromPropInfo]
ItemBase.ItemBase_GetWeaponPendantIDFromPropInfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  if ItemHelperTool.GetMainTypeById(propinfo.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(propinfo.id) == ItemConfig.EAdapterItemType.Pendant then
    return propinfo.id
  end
  return propinfo.weapon.pendant_id
end

-- Original source @ItemBase.lua, lines 718-723.
-- First live path: PRIMARY._G[string:ItemBase][string:SetWeaponPendantGUID2PropInfo]
ItemBase.ItemBase_SetWeaponPendantGUID2PropInfo = function(propinfo, pendantGUID)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.pendant_gid = pendantGUID
end

-- Original source @ItemBase.lua, lines 725-735.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWeaponPendantGUIDFromPropInfo]
ItemBase.ItemBase_GetWeaponPendantGUIDFromPropInfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  if ItemHelperTool.GetMainTypeById(propinfo.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(propinfo.id) == ItemConfig.EAdapterItemType.Pendant then
    return propinfo.gid
  end
  return propinfo.weapon.pendant_gid
end

-- Original source @ItemBase.lua, lines 739-744.
-- First live path: PRIMARY._G[string:ItemBase][string:SetWeaponMysticalPendantInfo2PropInfo]
ItemBase.ItemBase_SetWeaponMysticalPendantInfo2PropInfo = function(propinfo, mysticalPendantInfo)
  if propinfo == nil then
    return
  end
  propinfo.mystical_pendant_data = mysticalPendantInfo
end

-- Original source @ItemBase.lua, lines 748-753.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWeaponMysticalPendantInfoFromPropInfo]
ItemBase.ItemBase_GetWeaponMysticalPendantInfoFromPropInfo = function(propinfo)
  if propinfo == nil then
    return nil
  end
  return propinfo.mystical_pendant_data
end

-- Original source @ItemBase.lua, lines 755-759.
-- First live path: PRIMARY._G[string:ItemBase][string:Get_PropInfo_Weapon_SkinID]
ItemBase.ItemBase_Get_PropInfo_Weapon_SkinID = function(self)
  local propinfo = self:GetRawPropInfo()
  local id = ItemBase.GetWeaponSkinIDFromPropInfo(propinfo)
  return id
end

-- Original source @ItemBase.lua, lines 761-765.
-- First live path: PRIMARY._G[string:ItemBase][string:Get_PropInfo_Weapon_SkinGUID]
ItemBase.ItemBase_Get_PropInfo_Weapon_SkinGUID = function(self)
  local propinfo = self:GetRawPropInfo()
  local guid = ItemBase.GetWeaponSkinGUIDFromPropInfo(propinfo)
  return guid
end

-- Original source @ItemBase.lua, lines 767-771.
-- First live path: PRIMARY._G[string:ItemBase][string:Get_PropInfo_Weapon_PendantID]
ItemBase.ItemBase_Get_PropInfo_Weapon_PendantID = function(self)
  local propinfo = self:GetRawPropInfo()
  local id = ItemBase.GetWeaponPendantIDFromPropInfo(propinfo)
  return id
end

-- Original source @ItemBase.lua, lines 773-777.
-- First live path: PRIMARY._G[string:ItemBase][string:Get_PropInfo_Weapon_PendantGUID]
ItemBase.ItemBase_Get_PropInfo_Weapon_PendantGUID = function(self)
  local propinfo = self:GetRawPropInfo()
  local guid = ItemBase.GetWeaponPendantGUIDFromPropInfo(propinfo)
  return guid
end

-- Original source @ItemBase.lua, lines 779-782.
-- First live path: PRIMARY._G[string:ItemBase][string:Get_PropInfo_Weapon_SkinInfo]
ItemBase.ItemBase_Get_PropInfo_Weapon_SkinInfo = function(self)
  local skinInfo = ItemBase.GetWeaponSkinInfoFromPropInfo(self:GetRawPropInfo())
  return skinInfo
end

-- Original source @ItemBase.lua, lines 784-787.
-- First live path: PRIMARY._G[string:ItemBase][string:Get_PropInfo_Weapon_MysticalSkinInfo]
ItemBase.ItemBase_Get_PropInfo_Weapon_MysticalSkinInfo = function(self)
  local mysticalSkinInfo = ItemBase.GetWeaponMysticalSkinInfoFromPropInfo(self:GetRawPropInfo())
  return mysticalSkinInfo
end

-- Original source @ItemBase.lua, lines 789-792.
-- First live path: PRIMARY._G[string:ItemBase][string:Get_PropInfo_Weapon_MysticalPendantInfo]
ItemBase.ItemBase_Get_PropInfo_Weapon_MysticalPendantInfo = function(self)
  local mysticalPendantInfo = ItemBase.GetWeaponMysticalPendantInfoFromPropInfo(self:GetRawPropInfo())
  return mysticalPendantInfo
end

-- Original source @ItemBase.lua, lines 799-926.
-- First live path: PRIMARY._G[string:ItemBase][string:SetRawCppInfo]
ItemBase.ItemBase_SetRawCppInfo = function(self, cppInfo)
  local cppItemId = UItemIDUtil.ToUint64(cppInfo.ItemId)
  local bRefreshItemId = false
  if bContainerUseFakeItemIDForUnSearchedItems then
    bRefreshItemId = self.id ~= cppItemId
    if bRefreshItemId then
      self.id = cppItemId
      self:_InitFeatureById(cppItemId)
      self:_LoadItemInfo()
      loginfo("ItemBase:SetRawCppInfo refresh itemID for", self:ToString())
    end
    if cppItemId == UnSearchedItemID then
      self.length = cppInfo.ItemSpaceLocation.Length
      self.width = cppInfo.ItemSpaceLocation.Height
      self.size = self.length * self.width
    end
    if ItemBase.GetSearchStateByItemInfo(cppInfo) == EViewSearchState.None and self.id == UnSearchedItemID then
      logerror("ItemBase:SetRawCppInfo unexpectedly get unsearched itemID for searched item", self.gid)
    end
  end
  local copyInfo = FInventoryItemInfo()
  copyInfo:InitFromOtherItemInfo(cppInfo)
  self._rawCppInfo = copyInfo
  cppInfo = nil
  if self.id ~= cppItemId then
    logerr("ItemBase:SetRawCppInfo item id not match.")
  end
  self.num = copyInfo.ItemCount or 0
  local featureType = self:GetFeatureType()
  if featureType == EFeatureType.Weapon or featureType == EFeatureType.Adapter then
    local descCount = copyInfo:GetDescCount()
    local attrDescCount = copyInfo:GetAttrDescCount()
    local bDescDirty = self.descCount ~= descCount
    local bAttrDirty = self.descAttrCount ~= attrDescCount
    local bOnlyAttrDirty = not bDescDirty and bAttrDirty
    if bRefreshItemId or bDescDirty or bAttrDirty then
      self.descCount = descCount
      self.descAttrCount = attrDescCount
      if not bRefreshItemId and bOnlyAttrDirty then
        local descObj = self:GetRawDescObj()
        copyInfo:SyncDescAttr(descObj)
        WeaponAssemblyTool.SyncDescAttr2Prop(descObj, self.rawPropInfo)
        self:CalculateWeightByRawDescObj()
      else
        local descObj = copyInfo:GetItemExtraInfoData()
        RefUtil.AddRef(descObj)
        if descObj then
          self:SetRawDescObjOnly(descObj)
          local propInfo = WeaponAssemblyTool.Desc_To_PropInfo(descObj)
          if propInfo then
            self.rawPropInfo = propInfo
            self.components = self.rawPropInfo.components
            self:CalculateWeightByRawDescObj()
          end
        end
      end
      if featureType == EFeatureType.Weapon then
        local weaponFeature = self:GetFeature(EFeatureType.Weapon)
        if weaponFeature then
          weaponFeature:InitFromProp(self.rawPropInfo)
        end
      end
    end
  else
    local itemData = ItemConfigTool.GetItemConfigById(self.id)
    if itemData ~= nil then
      self.weight = math.abs(itemData.Weight * self.num)
    end
  end
  local curDurability = copyInfo.ItemDurability or 0
  local equipmentFeature = self:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and equipmentFeature:IsPlayerEquipment() then
    self.ProtectionPercent = 0
  end
  self.maxStackCount = copyInfo.ItemNumMax
  self.bindType = self:GetBindType()
  self.bindPlayerId = copyInfo.BindPlayerId
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bRunWarehouseLogic then
    self.modifyTimeStamp = 0
  else
    self.modifyTimeStamp = copyInfo.ModifyTimeStamp
  end
  local defaultFeature = self:GetFeature(EFeatureType.Default)
  if defaultFeature and defaultFeature:IsPlayerArchiveItem() then
    self:SetupArchiveInfo(copyInfo.ArchiveInfo)
  end
  self:SetExtraRecord(copyInfo.ExtraRecord)
  self.coins = copyInfo.Coins
  self.remainTimes = copyInfo.RemainTimes
  self:SetItemUsingStateAndPlayerUin(copyInfo.ItemState, copyInfo.UsingPlayerUin)
  self._ownerPlayerId = copyInfo.OwnerPlayerId
  if not ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    self.weaponRackInfo = nil
    self.footballSignature = nil
    self.paperPieceInfo = nil
  end
  if ItemBase.bMirrorPreUseItemInfoToItem then
    self._useFinishTime = copyInfo:GetItemEndUseTimestamp()
    self._preUseAnimSeconds = copyInfo:GetTimeToUse()
    self._reloadExtraDelay = copyInfo:GetNextReloadExtraDelay()
  end
  if copyInfo then
    self:_InitFeatureByCppInfo(copyInfo)
  end
end

-- Original source @ItemBase.lua, lines 928-930.
-- First live path: PRIMARY._G[string:ItemBase][string:GetBindType]
ItemBase.ItemBase_GetBindType = function(self)
  return ItemBase.GetBindTypeByItemInfo(self._rawCppInfo)
end

-- Original source @ItemBase.lua, lines 932-945.
-- First live path: PRIMARY._G[string:ItemBase][string:GetBindTypeByItemInfo]
ItemBase.ItemBase_GetBindTypeByItemInfo = function(copyInfo)
  if Facade.GameFlowManager:IsInOBMode() then
    local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
    if isvalid(obInvMgr) then
      return copyInfo:GetBindTypeByUin(obInvMgr.PlayerUin, obInvMgr.TeammateUinArray)
    end
  else
    local character = Facade.GameFlowManager:GetCharacter()
    if isvalid(character) then
      return copyInfo:GetBindType(character)
    end
  end
  return EItemBindType.BindingNotBind
end

-- Original source @ItemBase.lua, lines 947-949.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRawCppInfo]
ItemBase.ItemBase_GetRawCppInfo = function(self)
  return self._rawCppInfo
end

-- Original source @ItemBase.lua, lines 951-959.
-- First live path: PRIMARY._G[string:ItemBase][string:SetRawDescObj]
ItemBase.ItemBase_SetRawDescObj = function(self, DescObj)
  self.RawDescObj = DescObj
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  if weaponFeature then
    weaponFeature:SetRawDescObj(DescObj)
  end
  self:CalculateWeightByRawDescObj()
end

-- Original source @ItemBase.lua, lines 961-963.
-- First live path: PRIMARY._G[string:ItemBase][string:SetRawDescObjOnly]
ItemBase.ItemBase_SetRawDescObjOnly = function(self, DescObj)
  self.RawDescObj = DescObj
end

-- Original source @ItemBase.lua, lines 965-967.
-- First live path: PRIMARY._G[string:ItemBase][string:SetModularDescDirty]
ItemBase.ItemBase_SetModularDescDirty = function(self, bDirty)
  self._bModularDescDirty = setdefault(bDirty, true)
end

-- Original source @ItemBase.lua, lines 969-975.
-- First live path: PRIMARY._G[string:ItemBase][string:SetSkinDescFromrPropInfo]
ItemBase.ItemBase_SetSkinDescFromrPropInfo = function(self, propInfo, bSkinDescFromrPropInfo)
  if self.itemMainType == EItemType.WeaponSkin then
    ItemBase.SetWeaponSkinID2PropInfo(propInfo, propInfo.id)
    ItemBase.SetWeaponSkinGUID2PropInfo(propInfo, propInfo.gid)
  end
  self._bSkinDescFromrPropInfo = setdefault(bSkinDescFromrPropInfo, false)
end

-- Original source @ItemBase.lua, lines 977-982.
-- First live path: PRIMARY._G[string:ItemBase][string:SetCollectionRawPropInfo]
ItemBase.ItemBase_SetCollectionRawPropInfo = function(self, propInfo)
  self:SetRawPropInfo(propInfo)
  if self.itemMainType == EItemType.WeaponSkin then
    self:SetSkinDescFromrPropInfo(propInfo, true)
  end
end

-- Original source @ItemBase.lua, lines 985-991.
-- First live path: PRIMARY._G[string:ItemBase][string:SetCollectionInfo]
ItemBase.ItemBase_SetCollectionInfo = function(self, itemInfo)
  if itemInfo then
    self:SetSecondaryTab(itemInfo.SecondaryTab)
    self:SetSortWeight(itemInfo.SortWeight)
    self:SetInventory(itemInfo.Inventory)
  end
end

-- Original source @ItemBase.lua, lines 993-995.
-- First live path: PRIMARY._G[string:ItemBase][string:SetSecondaryTab]
ItemBase.ItemBase_SetSecondaryTab = function(self, secondaryTab)
end

-- Original source @ItemBase.lua, lines 997-999.
-- First live path: PRIMARY._G[string:ItemBase][string:SetSortWeight]
ItemBase.ItemBase_SetSortWeight = function(self, sortWeight)
  self.sortWeight = sortWeight
end

-- Original source @ItemBase.lua, lines 1001-1003.
-- First live path: PRIMARY._G[string:ItemBase][string:SetInventory]
ItemBase.ItemBase_SetInventory = function(self, inventory)
  self.inventory = inventory
end

-- Original source @ItemBase.lua, lines 1005-1018.
-- First live path: PRIMARY._G[string:ItemBase][string:CalculateWeightByRawDescObj]
ItemBase.ItemBase_CalculateWeightByRawDescObj = function(self)
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    if self.RawDescObj then
      self.weight = math.abs(UAssembleWeaponDataLibrary.CalculateWeaponWeight(self.RawDescObj))
    end
  else
    local itemData = ItemConfigTool.GetItemConfigById(self.id)
    if itemData ~= nil then
      self.weight = math.abs(itemData.Weight * self.num)
    end
  end
end

-- Original source @ItemBase.lua, lines 1020-1022.
-- First live path: PRIMARY._G[string:ItemBase][string:IsWeaponFromItemType]
ItemBase.ItemBase_IsWeaponFromItemType = function(self)
  return self.itemMainType == EItemType.Receiver
end

-- Original source @ItemBase.lua, lines 1025-1040.
-- First live path: PRIMARY._G[string:ItemBase][string:GetSingleItemDisplayWeight]
ItemBase.ItemBase_GetSingleItemDisplayWeight = function(self)
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature.IsWeapon and weaponFeature:IsWeapon() then
    return self.weight or 0
  end
  if self.maxStackCount and self.maxStackCount > 1 and self.num and 1 <= self.num then
    return self.weight or 0
  end
  local itemData = ItemConfigTool.GetItemConfigById(self.id)
  if itemData and itemData.Weight then
    return math.abs(itemData.Weight)
  end
  return self.weight or 0
end

-- Original source @ItemBase.lua, lines 1042-1149.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRawDescObj]
ItemBase.ItemBase_GetRawDescObj = function(self)
  if self._bModularDescDirty then
    local adapterFeature = self:GetFeature(EFeatureType.Adapter)
    if self.itemMainType == EItemType.Weapon or itemMainType == EItemType.PoorWeapon then
      local RecId = WeaponHelperTool.GetRecIdByWeaponPresetId(self.id)
      local RecItemInfo = ItemConfigTool.GetItemConfigById(RecId)
      if not RecItemInfo then
        logerr("RecItemInfo == nil RecId self.id = ", RecId, self.id)
      end
      if RecItemInfo then
        self.name = RecItemInfo.Name
        self.length = RecItemInfo.Length
        self.width = RecItemInfo.Width
        self.size = RecItemInfo.Length * RecItemInfo.Width
        local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(self.id)
        local ModularDesc = UAssembleWeaponDataLibrary.GetWeaponDescFromPreset(PresetRow)
        if ModularDesc then
          self:SetRawDescObj(ModularDesc)
        end
      end
    elseif self.itemMainType == EItemType.Receiver then
      if self.rawPropInfo then
        local modularDesc = WeaponAssemblyTool.PropInfo_To_Desc(self.rawPropInfo, self.RawDescObj)
        self:SetRawDescObj(modularDesc)
      elseif self._solPresetID then
        local modularDesc = WeaponAssemblyTool.PresetRow_to_Desc(self._solPresetID)
        if modularDesc then
          Module.Gunsmith:SetWeaponDesPartNodeGUID(modularDesc, 0, 0)
          self:SetRawDescObj(modularDesc)
        else
          local errorStr = string.format("ItemBase:GetRawDescObj -- self._solPresetID: %s modularDesc is nil!!!", self._solPresetID)
          local bIsShipping = VersionUtil.IsShipping()
          if not bIsShipping then
            LuaGlobalEvents.evtServerShowTip:Invoke(errorStr)
          end
          logerr(errorStr)
        end
      end
    elseif adapterFeature and (adapterFeature:IsAdapter() or adapterFeature:IsPendant()) then
      local modularDesc
      if self.rawPropInfo and adapterFeature:IsPendant() then
        local bMysticalPendant = ItemHelperTool.IsMysticalPendant(self.id)
        if bMysticalPendant then
          modularDesc = WeaponAssemblyTool.PendantPropInfo_To_Desc(self.rawPropInfo, self.RawDescObj)
        end
      end
      if not modularDesc then
        modularDesc = WeaponAssemblyTool.ItemId_To_NewDesc(self.id)
        if self.gid then
          modularDesc:SetRootGUID(self.gid)
        end
      end
      self:SetRawDescObj(modularDesc)
    elseif self.itemMainType == EItemType.WeaponSkin then
      local ModularDesc = WeaponHelperTool.GetWeaponDescriptionFromSkinID(self.id)
      if ModularDesc then
        self:SetRawDescObj(ModularDesc)
        if self._bSkinDescFromrPropInfo then
          WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(ModularDesc, self.rawPropInfo)
        end
      end
    elseif self.itemMainType == EItemType.Vehicle then
      local vehicleInfo = self:GetRawVehicleInfo()
      if isinvalid(vehicleInfo) then
        vehicleInfo = pb.CSVehicle:New()
        vehicleInfo.id = self.id
      end
      local vehicleContext = VehicleHelperTool.Vehicle_To_Context(vehicleInfo)
      self:SetRawDescObj(vehicleContext)
    elseif self.itemMainType == EItemType.VehicleAdapter then
      local vehicleInfo = pb.CSVehicle:New()
      vehicleInfo.id = self.id
      local vehicleContext = VehicleHelperTool.Vehicle_To_Context(vehicleInfo)
      self:SetRawDescObj(vehicleContext)
    elseif self.itemMainType == EItemType.VehicleSkin then
      local vehicleInfo = self:GetRawVehicleInfo()
      if isinvalid(vehicleInfo) then
        vehicleInfo = nil
        local vehicleItemID = VehicleHelperTool.GetItemIdBySkinID(self.id)
        if vehicleItemID then
          vehicleInfo = pb.CSVehicle:New()
          vehicleInfo.id = vehicleItemID
          vehicleInfo.skin = self.id
        end
      end
      local vehicleContext = VehicleHelperTool.Vehicle_To_Context(vehicleInfo)
      self:SetRawDescObj(vehicleContext)
    end
    self:SetModularDescDirty(false)
  end
  return self.RawDescObj
end

-- Original source @ItemBase.lua, lines 1152-1161.
-- First live path: PRIMARY._G[string:ItemBase][string:AddToSlot]
ItemBase.ItemBase_AddToSlot = function(self, Slot, bRefreshView, bSendEvt)
  bRefreshView = setdefault(bRefreshView, true)
  bSendEvt = setdefault(bSendEvt, true)
  if not Slot:HasItem(self) then
    return Slot:AddItem(self, bRefreshView, bSendEvt)
  end
  return nil
end

-- Original source @ItemBase.lua, lines 1163-1172.
-- First live path: PRIMARY._G[string:ItemBase][string:RemoveSelf]
ItemBase.ItemBase_RemoveSelf = function(self)
  local OldSlot = self.InSlot
  if OldSlot then
    OldSlot:RemoveItem(self)
  end
  self.InSlot = nil
  ItemBase.EItemRemoved:Invoke(self, OldSlot and OldSlot:GetSlotGroup() or 0)
end

-- Original source @ItemBase.lua, lines 1174-1188.
-- First live path: PRIMARY._G[string:ItemBase][string:GetLength]
ItemBase.ItemBase_GetLength = function(self, slotType)
  if not self.InSlot and not slotType then
    return self.length
  end
  slotType = slotType or self.InSlot.SlotType
  local SlotConfig = SlotConfig.GetSlotConfigByType(slotType)
  if SlotConfig:IsEquipSlot() or SlotConfig:IsExtendSlot() then
    return 1
  else
    return self.length
  end
end

-- Original source @ItemBase.lua, lines 1190-1205.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWidth]
ItemBase.ItemBase_GetWidth = function(self, slotType)
  if not self.InSlot and not slotType then
    return self.width
  end
  slotType = slotType or self.InSlot.SlotType
  local SlotConfig = SlotConfig.GetSlotConfigByType(slotType)
  if SlotConfig:IsEquipSlot() or SlotConfig:IsExtendSlot() then
    return 1
  else
    return self.width
  end
end

-- Original source @ItemBase.lua, lines 1207-1222.
-- First live path: PRIMARY._G[string:ItemBase][string:GetSizeInSlot]
ItemBase.ItemBase_GetSizeInSlot = function(self, slotType)
  if not self.InSlot and not slotType then
    return self.length, self.width
  end
  slotType = slotType or self.InSlot.SlotType
  local SlotConfig = SlotConfig.GetSlotConfigByType(slotType)
  if SlotConfig:IsEquipSlot() or SlotConfig:IsExtendSlot() then
    return 1, 1
  else
    return self.length, self.width
  end
end

-- Original source @ItemBase.lua, lines 1225-1235.
-- First live path: PRIMARY._G[string:ItemBase][string:SetAdapterData]
ItemBase.ItemBase_SetAdapterData = function(self, RootItem, SocketId)
  self.bAdapterInGun = true
  self.SocketId = SocketId
  local adapterFeature = self:GetFeature(EFeatureType.Adapter)
  if adapterFeature then
    adapterFeature:SetAdapterData(RootItem, SocketId)
  end
end

-- Original source @ItemBase.lua, lines 1238-1240.
-- First live path: PRIMARY._G[string:ItemBase][string:IsAdapterInGun]
ItemBase.ItemBase_IsAdapterInGun = function(self)
  return self.bAdapterInGun
end

-- Original source @ItemBase.lua, lines 1244-1250.
-- First live path: PRIMARY._G[string:ItemBase][string:IsInUserContainer]
ItemBase.ItemBase_IsInUserContainer = function(self)
  if not self.InSlot then
    return false
  end
  return self.InSlot:IsContainerSlot()
end

-- Original source @ItemBase.lua, lines 1254-1265.
-- First live path: PRIMARY._G[string:ItemBase][string:IsInDepository]
ItemBase.ItemBase_IsInDepository = function(self)
  if not self.InSlot then
    return false
  end
  local SlotConfig = self.InSlot:GetSelfSlotConfig()
  if SlotConfig then
    return SlotConfig:IsDepositorySlot()
  else
    return false
  end
end

-- Original source @ItemBase.lua, lines 1268-1272.
-- First live path: PRIMARY._G[string:ItemBase][string:CanPutInDIYCabinet]
ItemBase.ItemBase_CanPutInDIYCabinet = function(self)
  if self.itemMainType == 15 and not self:CheckIsBind() and self.itemSubType ~= 9 then
    return true
  end
end

-- Original source @ItemBase.lua, lines 1279-1281.
-- First live path: PRIMARY._G[string:ItemBase][string:GetTotalSellPrice]
ItemBase.ItemBase_GetTotalSellPrice = function(self)
  return Server.ShopServer:GetShopStackDynamicGuidePriceByItem(self)
end

-- Original source @ItemBase.lua, lines 1284-1286.
-- First live path: PRIMARY._G[string:ItemBase][string:GetSingleSellPrice]
ItemBase.ItemBase_GetSingleSellPrice = function(self)
  return Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(self)
end

-- Original source @ItemBase.lua, lines 1292-1294.
-- First live path: PRIMARY._G[string:ItemBase][string:GetTotalMallSellPrice]
ItemBase.ItemBase_GetTotalMallSellPrice = function(self)
  return Server.ShopServer:GetShopStackDynamicGuidePriceByItem(self, nil, true)
end

-- Original source @ItemBase.lua, lines 1297-1299.
-- First live path: PRIMARY._G[string:ItemBase][string:GetSingleMallSellPrice]
ItemBase.ItemBase_GetSingleMallSellPrice = function(self)
  return Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(self, nil, true)
end

-- Original source @ItemBase.lua, lines 1301-1307.
-- First live path: PRIMARY._G[string:ItemBase][string:TryGetComponents]
ItemBase.ItemBase_TryGetComponents = function(self)
  if self:IsAssemblyItem() then
    return self.components
  else
    return {}
  end
end

-- Original source @ItemBase.lua, lines 1309-1319.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRefContainerSlotType]
ItemBase.ItemBase_GetRefContainerSlotType = function(self)
  if self.itemSubType == EEquipmentType.Bag then
    return ESlotType.BagContainer
  elseif self.itemSubType == EEquipmentType.ChestHanging then
    return ESlotType.ChestHangingContainer
  elseif self.itemSubType == EEquipmentType.SafeBox then
    return ESlotType.SafeBoxContainer
  elseif self.itemSubType == EEquipmentType.KeyChain then
    return ESlotType.KeyChainContainer
  end
end

-- Original source @ItemBase.lua, lines 1321-1328.
-- First live path: PRIMARY._G[string:ItemBase][string:IsRotated]
ItemBase.ItemBase_IsRotated = function(self)
  if not self.InSlot then
    return false
  end
  local refLoc = self.InSlot:GetItemLocation(self)
  return refLoc and refLoc.bRotated or false
end

-- Original source @ItemBase.lua, lines 1330-1332.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckCanRotate]
ItemBase.ItemBase_CheckCanRotate = function(self)
  return self.length ~= self.width
end

-- Original source @ItemBase.lua, lines 1334-1336.
-- First live path: PRIMARY._G[string:ItemBase][string:IsInvisibleItem]
ItemBase.ItemBase_IsInvisibleItem = function(self)
  return self.length == 0 and self.width == 0
end

-- Original source @ItemBase.lua, lines 1338-1340.
-- First live path: PRIMARY._G[string:ItemBase][string:ForceSetBindType]
ItemBase.ItemBase_ForceSetBindType = function(self, forceBindType)
  self.bindType = forceBindType
end

-- Original source @ItemBase.lua, lines 1342-1344.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckIsBind]
ItemBase.ItemBase_CheckIsBind = function(self)
  return self.bindType ~= PropBindingType.BindingNotBind
end

-- Original source @ItemBase.lua, lines 1346-1352.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckIsTeammateBind]
ItemBase.ItemBase_CheckIsTeammateBind = function(self)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return self.bindPlayerId ~= 0 and self.bindPlayerId ~= Server.AccountServer:GetPlayerId() or self.bindType >= PropBindingType.BindingTeammate
  else
    return self.bindType >= PropBindingType.BindingTeammate
  end
end

-- Original source @ItemBase.lua, lines 1354-1357.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckItemLocked]
ItemBase.ItemBase_CheckItemLocked = function(self)
  return self.InSlot and self.InSlot:GetSlotGroup() == ESlotGroup.Player and Module.Inventory.Config.SlotsNotAllowOperate[self.InSlot.SlotType]
end

-- Original source @ItemBase.lua, lines 1359-1375.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckShowBulletHint]
ItemBase.ItemBase_CheckShowBulletHint = function(self)
  if self:IsBullet() then
    local bShowIcon = false
    local slotGroup = Server.ArmedForceServer:CheckIsRentalStatus() and ESlotGroup.MainRental or ESlotGroup.Player
    local weaponSlot2Check = {
      ESlotType.MainWeaponLeft,
      ESlotType.MainWeaponRight,
      ESlotType.Pistrol
    }
    for _, slotType in ipairs(weaponSlot2Check) do
      local slot = Server.InventoryServer:GetSlot(slotType, slotGroup)
      local weapon = slot:GetEquipItem()
      if weapon and ItemOperaTool.CheckLoadingAmmoAvailable(self, weapon) == ELoadAmmoResult.Success then
        bShowIcon = true
        break
      end
    end
    return bShowIcon
  end
  return false
end

-- Original source @ItemBase.lua, lines 1377-1380.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckIsPoorWeapon]
ItemBase.ItemBase_CheckIsPoorWeapon = function(self)
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  return weaponFeature and weaponFeature:IsPoorWeapon()
end

-- Original source @ItemBase.lua, lines 1383-1385.
-- First live path: PRIMARY._G[string:ItemBase][string:IsTimeLimitItem]
ItemBase.ItemBase_IsTimeLimitItem = function(self)
  return self.aginType ~= 0
end

-- Original source @ItemBase.lua, lines 1390-1414.
-- First live path: PRIMARY._G[string:ItemBase][string:IsTimeLimitItemValid]
ItemBase.ItemBase_IsTimeLimitItemValid = function(self, curTime)
  if self.aginType ~= 0 then
    if self.aginType == 3 then
      if 0 < self.useCnt then
        return ETimeLimitState.CanBeUsed, self.useCnt, 0
      else
        return ETimeLimitState.OutOfDate, 0, 0
      end
    else
      curTime = setdefault(curTime, TimeUtil.GetCurrentTime())
      local endTime = self.aginBeginTime + self.aginDuration
      local dayLeft, _, _, _ = TimeUtil.GetSecondsFormatDDHHMMSS(endTime - curTime)
      local timeLimitState = ETimeLimitState.UpToDate
      if curTime < self.aginBeginTime then
        timeLimitState = ETimeLimitState.AheadOfDate
      elseif dayLeft < 0 then
        timeLimitState = ETimeLimitState.OutOfDate
      end
      return timeLimitState, dayLeft, endTime
    end
  end
  return ETimeLimitState.UpToDate, 1, 0
end

-- Original source @ItemBase.lua, lines 1416-1422.
-- First live path: PRIMARY._G[string:ItemBase][string:FreshRawPropInfoByLoc]
ItemBase.ItemBase_FreshRawPropInfoByLoc = function(self, Loc)
  if self.rawPropInfo then
    local pbLocation = Loc:ToPbLocation()
    self.rawPropInfo.loc = pbLocation
    self.rawPropInfo.position = pbLocation.pos
  end
end

-- Original source @ItemBase.lua, lines 1425-1445.
-- First live path: PRIMARY._G[string:ItemBase][string:IsEquipableItem]
ItemBase.ItemBase_IsEquipableItem = function(self)
  local isMedicine = false
  local isPlayerEquipment = false
  local isWeapon = false
  local isHero = false
  if self._feature then
    local featureType = self._feature:GetFeatureType()
    if featureType == EFeatureType.Health then
      isMedicine = self._feature:IsMedicine()
    elseif featureType == EFeatureType.Equipment then
      isPlayerEquipment = self._feature:IsPlayerEquipment()
    elseif featureType == EFeatureType.Hero then
      isHero = self._feature:IsHeroItem()
    elseif featureType == EFeatureType.Weapon then
      isWeapon = self._feature:IsWeapon()
    end
  end
  return isPlayerEquipment or isWeapon or isHero
end

-- Original source @ItemBase.lua, lines 1449-1460.
-- First live path: PRIMARY._G[string:ItemBase][string:IsEquipped]
ItemBase.ItemBase_IsEquipped = function(self)
  if not self.InSlot then
    return false
  end
  local SlotConfig = self.InSlot:GetSelfSlotConfig()
  if SlotConfig then
    return SlotConfig:IsEquipableSlot()
  else
    return false
  end
end

-- Original source @ItemBase.lua, lines 1462-1468.
-- First live path: PRIMARY._G[string:ItemBase][string:IsEquippedByPlayer]
ItemBase.ItemBase_IsEquippedByPlayer = function(self)
  if not self.InSlot then
    return false
  end
  return self.InSlot:IsEquipableSlot() and self.InSlot:GetSlotGroup() == ESlotGroup.Player
end

-- Original source @ItemBase.lua, lines 1472-1479.
-- First live path: PRIMARY._G[string:ItemBase][string:IsNewlyItem]
ItemBase.ItemBase_IsNewlyItem = function(self)
  if not self.InSlot then
    return false
  end
  local refLoc = self.InSlot:GetItemLocation(self)
  return refLoc and refLoc.bNewlyGet
end

-- Original source @ItemBase.lua, lines 1484-1487.
-- First live path: PRIMARY._G[string:ItemBase][string:IsAssemblyItem]
ItemBase.ItemBase_IsAssemblyItem = function(self)
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  return weaponFeature and weaponFeature:IsWeapon() and WeaponAssemblyTool.IsAssembledWeapon(self.id)
end

-- Original source @ItemBase.lua, lines 1490-1493.
-- First live path: PRIMARY._G[string:ItemBase][string:GetAdapter]
ItemBase.ItemBase_GetAdapter = function(self)
  local adapterFeature = self:GetFeature(EFeatureType.Adapter)
  return adapterFeature
end

-- Original source @ItemBase.lua, lines 1495-1503.
-- First live path: PRIMARY._G[string:ItemBase][string:TryGetRootGunItem]
ItemBase.ItemBase_TryGetRootGunItem = function(self)
  local adapterFeature = self:GetFeature(EFeatureType.Adapter)
  if adapterFeature and adapterFeature:IsAdapterInGun() then
    return Server.LootingServer:GetItemDataByGid(adapterFeature:GetRootGid())
  end
  return nil
end

-- Original source @ItemBase.lua, lines 1505-1512.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRootGid]
ItemBase.ItemBase_GetRootGid = function(self)
  local adapterFeature = self:GetFeature(EFeatureType.Adapter)
  if adapterFeature then
    return adapterFeature:GetRootGid()
  end
  return 0
end

-- Original source @ItemBase.lua, lines 1514-1517.
-- First live path: PRIMARY._G[string:ItemBase][string:IsUsableItem]
ItemBase.ItemBase_IsUsableItem = function(self)
  return self.canUse
end

-- Original source @ItemBase.lua, lines 1519-1521.
-- First live path: PRIMARY._G[string:ItemBase][string:IsWeapon]
ItemBase.ItemBase_IsWeapon = function(self)
  return self.itemMainType == EItemType.Weapon or self.itemMainType == EItemType.Receiver
end

-- Original source @ItemBase.lua, lines 1523-1525.
-- First live path: PRIMARY._G[string:ItemBase][string:IsAdapter]
ItemBase.ItemBase_IsAdapter = function(self)
  return self.itemMainType == EItemType.Adapter and self.itemSubType ~= ItemConfig.EAdapterItemType.Ammo and self.itemSubType ~= ItemConfig.EAdapterItemType.Pendant
end

-- Original source @ItemBase.lua, lines 1527-1529.
-- First live path: PRIMARY._G[string:ItemBase][string:IsWeaponModule]
ItemBase.ItemBase_IsWeaponModule = function(self)
  return self.itemMainType == EItemType.Adapter or self.itemMainType == EItemType.Receiver or self.itemMainType == EItemState.PoorWeapon
end

-- Original source @ItemBase.lua, lines 1531-1533.
-- First live path: PRIMARY._G[string:ItemBase][string:IsBullet]
ItemBase.ItemBase_IsBullet = function(self)
  return self.itemMainType == EItemType.Bullet
end

-- Original source @ItemBase.lua, lines 1537-1545.
-- First live path: PRIMARY._G[string:ItemBase][string:IsPoker]
ItemBase.ItemBase_IsPoker = function(self)
  if not self.id then
    return false
  end
  if self.id == 15209500055 then
    return false
  end
  return string.find(tostring(self.id), "152095") ~= nil
end

-- Original source @ItemBase.lua, lines 1548-1550.
-- First live path: PRIMARY._G[string:ItemBase][string:IsPokerBox]
ItemBase.ItemBase_IsPokerBox = function(self)
  return self.id == 15209500055
end

-- Original source @ItemBase.lua, lines 1554-1568.
-- First live path: PRIMARY._G[string:ItemBase][string:GetPokerCountInPokerBox]
ItemBase.ItemBase_GetPokerCountInPokerBox = function(self)
  local capacity = 54
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return self._rawCppInfo and self._rawCppInfo.CardNum or 0, capacity
  end
  local propInfo = self.rawPropInfo
  if not propInfo or not propInfo.poker_list then
    return 0, capacity
  end
  local totalCount = 0
  for _, pokerProp in ipairs(propInfo.poker_list) do
    totalCount = totalCount + 1
  end
  return totalCount, capacity
end

-- Original source @ItemBase.lua, lines 1570-1582.
-- First live path: PRIMARY._G[string:ItemBase][string:IsPokerBoxFull]
ItemBase.ItemBase_IsPokerBoxFull = function(self)
  if not VersionUtil.IsShipping() then
    local character = Facade.GameFlowManager:GetCharacter()
    if character and not character:IsCheckPokerBoxFullEnabled() then
      return true
    end
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return self:GetPokerCountInPokerBox() == 54
  else
    return self._rawCppInfo and self._rawCppInfo.bIsFullPokerBox or false
  end
end

-- Original source @ItemBase.lua, lines 1584-1586.
-- First live path: PRIMARY._G[string:ItemBase][string:IsMedicine]
ItemBase.ItemBase_IsMedicine = function(self)
  return self.itemMainType == EItemType.Medicine
end

-- Original source @ItemBase.lua, lines 1588-1590.
-- First live path: PRIMARY._G[string:ItemBase][string:IsWeaponSkin]
ItemBase.ItemBase_IsWeaponSkin = function(self)
  return self.itemMainType == EItemType.WeaponSkin
end

-- Original source @ItemBase.lua, lines 1593-1595.
-- First live path: PRIMARY._G[string:ItemBase][string:IsViewable]
ItemBase.ItemBase_IsViewable = function(self)
  return self.bIsCheck
end

-- Original source @ItemBase.lua, lines 1597-1602.
-- First live path: PRIMARY._G[string:ItemBase][string:ClientSetNum]
ItemBase.ItemBase_ClientSetNum = function(self, num)
  self.num = num
  if self.rawPropInfo then
    self.rawPropInfo.num = num
  end
end

-- Original source @ItemBase.lua, lines 1604-1607.
-- First live path: PRIMARY._G[string:ItemBase][string:IsPVEWeapon]
ItemBase.ItemBase_IsPVEWeapon = function(self)
  local WeaponFeature = self:GetFeature(EFeatureType.Weapon)
  return WeaponFeature and WeaponFeature:IsPVEWeapon()
end

-- Original source @ItemBase.lua, lines 1610-1619.
-- First live path: PRIMARY._G[string:ItemBase][string:IsComplexItem]
ItemBase.ItemBase_IsComplexItem = function(self)
  if self.itemMainType == EItemType.Weapon or self.itemMainType == EItemType.Receiver or self.itemMainType == EItemType.PoorWeapon or self.itemMainType == EItemType.Adapter or self.itemMainType == EItemType.Equipment and (self.itemSubType == EEquipmentType.Helmet or self.itemSubType == EEquipmentType.BreastPlate) or self.itemMainType == EItemType.Medicine or self.itemMainType == EItemType.Gift then
    return true
  end
  return false
end

-- Original source @ItemBase.lua, lines 1621-1624.
-- First live path: PRIMARY._G[string:ItemBase][string:ToString]
ItemBase.ItemBase_ToString = function(self)
  return string.format("name = %s, id = %s, gid = %s", self.name or "NameNotFound", self.id or "IDNotFound", ULuautils.GetUInt64String(self.gid or 0) or "GIDNotFound")
end

-- Original source @ItemBase.lua, lines 1626-1628.
-- First live path: PRIMARY._G[string:ItemBase][string:SetLocalPickupFrame]
ItemBase.ItemBase_SetLocalPickupFrame = function(self, localPickupFrame)
  self.localPickupFrame = localPickupFrame
end

-- Original source @ItemBase.lua, lines 1630-1632.
-- First live path: PRIMARY._G[string:ItemBase][string:ReachMaxStack]
ItemBase.ItemBase_ReachMaxStack = function(self)
  return self.num == self.maxStackCount
end

-- Original source @ItemBase.lua, lines 1634-1637.
-- First live path: PRIMARY._G[string:ItemBase][string:IsInUsing]
ItemBase.ItemBase_IsInUsing = function(self)
  local usingState = self:GetItemUsingState()
  return usingState ~= EItemState.ItemState_None and usingState ~= EItemState.ItemState_Active
end

-- Original source @ItemBase.lua, lines 1639-1644.
-- First live path: PRIMARY._G[string:ItemBase][string:IsSearchingByPlayer]
ItemBase.ItemBase_IsSearchingByPlayer = function(self, player)
  if self._rawCppInfo then
    return self._rawCppInfo:IsSearchingBySelf(player)
  end
  return false
end

-- Original source @ItemBase.lua, lines 1646-1648.
-- First live path: PRIMARY._G[string:ItemBase][string:GetSearchState]
ItemBase.ItemBase_GetSearchState = function(self)
  return ItemBase.GetSearchStateByItemInfo(self._rawCppInfo)
end

-- Original source @ItemBase.lua, lines 1650-1652.
-- First live path: PRIMARY._G[string:ItemBase][string:IsInNeedSearchSlot]
ItemBase.ItemBase_IsInNeedSearchSlot = function(self)
  return table.contains(ItemBase.SlotsNeedSearch or {}, self.InSlot and self.InSlot.SlotType)
end

-- Original source @ItemBase.lua, lines 1654-1681.
-- First live path: PRIMARY._G[string:ItemBase][string:GetSearchStateByItemInfo]
ItemBase.ItemBase_GetSearchStateByItemInfo = function(ItemInfo)
  if ItemInfo then
    if not table.contains(ItemBase.SlotsNeedSearch or {}, ItemInfo.AttachPosition) then
      return EViewSearchState.None
    end
    if ItemInfo.AttachPosition == ESlotType.NearbyPickups then
      return EViewSearchState.None
    end
    local playerUin = 0
    if Facade.GameFlowManager:IsInOBMode() then
      playerUin = Facade.GameFlowManager:GetOBPlayerUin()
    else
      playerUin = Facade.GameFlowManager:GetPlayerUin()
    end
    if playerUin ~= 0 then
      if ItemInfo:HasSearchedByPlayer(playerUin) then
        return EViewSearchState.None
      end
      if ItemInfo:IsSearchingBySelf(playerUin) then
        return EViewSearchState.Searching
      elseif 0 <= ItemBase.GetTeamSearchingIndexByItemInfo(ItemInfo) then
        return EViewSearchState.SearchingByTeammate
      end
      return EViewSearchState.Waiting
    end
  end
  return EViewSearchState.None
end

-- Original source @ItemBase.lua, lines 1683-1685.
-- First live path: PRIMARY._G[string:ItemBase][string:IsSearched]
ItemBase.ItemBase_IsSearched = function(self)
  return self:GetSearchState() == EViewSearchState.None
end

-- Original source @ItemBase.lua, lines 1688-1690.
-- First live path: PRIMARY._G[string:ItemBase][string:GetTeamSearchingIndex]
ItemBase.ItemBase_GetTeamSearchingIndex = function(self)
  return ItemBase.GetTeamSearchingIndexByItemInfo(self._rawCppInfo)
end

-- Original source @ItemBase.lua, lines 1693-1747.
-- First live path: PRIMARY._G[string:ItemBase][string:GetTeamSearchingIndexByItemInfo]
ItemBase.ItemBase_GetTeamSearchingIndexByItemInfo = function(ItemInfo)
  if not ItemInfo then
    return -1
  end
  local playerUin = 0
  local teammateUinArray = slua.Array(EPropertyClass.UInt64)
  local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
  if Facade.GameFlowManager:IsInOBMode() then
    local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
    if isvalid(obInvMgr) then
      playerUin = obInvMgr.PlayerUin
      teammateUinArray = obInvMgr.TeammateUinArray
    end
  elseif isvalid(playerState) then
    playerUin = playerState.Uin
    local memberInfoList = playerState.MemberInfoList
    local num = memberInfoList:Num()
    for index = 0, num - 1 do
      local memberInfo = memberInfoList:Get(index)
      if isvalid(memberInfo) and memberInfo.PlayerUin ~= playerUin then
        teammateUinArray:Add(memberInfo.PlayerUin)
      end
    end
  end
  local searchingPlayerUin = ItemInfo:GetTeamSearchingPlayer(playerUin, teammateUinArray)
  if searchingPlayerUin == 0 then
    return -1
  end
  if searchingPlayerUin == playerUin then
    return -1
  end
  if Facade.GameFlowManager:IsInOBMode() then
    local index = 0
    for _, teammateUin in ipairs(teammateUinArray) do
      if teammateUin == searchingPlayerUin then
        return index
      end
      index = index + 1
    end
  else
    local memberInfoList = playerState.MemberInfoList
    for _, memberInfo in ipairs(memberInfoList) do
      if memberInfo.PlayerUin == searchingPlayerUin then
        return memberInfo.InnerTeamIndex
      end
    end
  end
  return -1
end

-- Original source @ItemBase.lua, lines 1749-1751.
-- First live path: PRIMARY._G[string:ItemBase][string:NeedSearchByLocalPlayer]
ItemBase.ItemBase_NeedSearchByLocalPlayer = function(self)
  return self:GetSearchState() ~= EViewSearchState.None
end

-- Original source @ItemBase.lua, lines 1753-1755.
-- First live path: PRIMARY._G[string:ItemBase][string:GetLastModifyReason]
ItemBase.ItemBase_GetLastModifyReason = function(self)
  return self._rawCppInfo and self._rawCppInfo.LastUpdateReason or EItemInfoUpdatedReason.None
end

-- Original source @ItemBase.lua, lines 1757-1768.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckShouldTriggerHoverLogic]
ItemBase.ItemBase_CheckShouldTriggerHoverLogic = function(self)
  if not self then
    return false
  end
  local inSlot = self.InSlot
  if not inSlot then
    return false
  end
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bRunWarehouseLogic then
    return true
  else
    return not self:NeedSearchByLocalPlayer()
  end
end

-- Original source @ItemBase.lua, lines 1770-1800.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckHasNotMatchSlotPart]
ItemBase.ItemBase_CheckHasNotMatchSlotPart = function(self, slotType)
  if not UInventoryUtil.IsWeaponPos(slotType) then
    return false
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
    local propinfo = self.rawPropInfo
    local bIsValid = isvalid(propinfo)
    if not bIsValid then
      local weaponDesc = self:GetRawDescObj()
      propinfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDesc)
    end
    bIsValid = isvalid(propinfo)
    if not bIsValid then
      return false
    end
    local bIsSOL = true
    local bIsMP = ItemHelperTool.IsMpWeaponSlotType(slotType)
    if bIsMP then
      bIsSOL = false
    end
    local bCanFold, notFitPartIDs = ItemMatchConditionTool.CheckWeaponCanFoldByPropInfo(propinfo, slotType, bIsSOL)
    return not bCanFold, notFitPartIDs
  else
    if self._rawCppInfo then
      return self._rawCppInfo:HasNotMatchSlotPart(slotType, true)
    end
    return false
  end
end

-- Original source @ItemBase.lua, lines 1805-1811.
-- First live path: PRIMARY._G[string:ItemBase][string:SetItemUseInfo]
ItemBase.ItemBase_SetItemUseInfo = function(self, preUseItemInfo)
  if not ItemBase.bMirrorPreUseItemInfoToItem then
    self._useFinishTime = preUseItemInfo.ItemEndUseTimestamp
    self._preUseAnimSeconds = preUseItemInfo.TimeToUse
    self._reloadExtraDelay = preUseItemInfo.NextReloadExtraDelay
  end
end

-- Original source @ItemBase.lua, lines 1813-1819.
-- First live path: PRIMARY._G[string:ItemBase][string:GetPreUseAnimSeconds]
ItemBase.ItemBase_GetPreUseAnimSeconds = function(self)
  if not self._preUseAnimSeconds then
    self._preUseAnimSeconds = 0
  end
  return self._preUseAnimSeconds
end

-- Original source @ItemBase.lua, lines 1821-1827.
-- First live path: PRIMARY._G[string:ItemBase][string:GetUseFinishTime]
ItemBase.ItemBase_GetUseFinishTime = function(self)
  if not self._useFinishTime then
    self._useFinishTime = -1
  end
  return self._useFinishTime
end

-- Original source @ItemBase.lua, lines 1829-1835.
-- First live path: PRIMARY._G[string:ItemBase][string:GetReloadExtraDelay]
ItemBase.ItemBase_GetReloadExtraDelay = function(self)
  if not self._reloadExtraDelay then
    self._reloadExtraDelay = 0
  end
  return self._reloadExtraDelay
end

-- Original source @ItemBase.lua, lines 1837-1856.
-- First live path: PRIMARY._G[string:ItemBase][string:SetItemUsingStateAndPlayerUin]
ItemBase.ItemBase_SetItemUsingStateAndPlayerUin = function(self, itemState, itemUsingPlayerUin)
  if self._itemUsingState ~= itemState then
    local localPlayerUin = Facade.GameFlowManager:GetPlayerUin()
    if itemUsingPlayerUin == localPlayerUin and not self:CheckItemBeingUsed() and self:CheckItemStateIsUsingState(itemState) then
      self.previousNum = self.num
    elseif self._itemUsingPlayerUin == localPlayerUin and self:CheckItemBeingUsed() and not self:CheckItemStateIsUsingState(itemState) then
    else
      self.previousNum = 0
    end
    self._itemUsingState = itemState
    if self._itemUsingState == EItemState.ItemState_Using then
    else
      self._useFinishTime = -1
      self._preUseAnimSeconds = 0
    end
  end
  self._itemUsingPlayerUin = itemUsingPlayerUin
end

-- Original source @ItemBase.lua, lines 1858-1860.
-- First live path: PRIMARY._G[string:ItemBase][string:GetItemUsingState]
ItemBase.ItemBase_GetItemUsingState = function(self)
  return self._itemUsingState
end

-- Original source @ItemBase.lua, lines 1862-1864.
-- First live path: PRIMARY._G[string:ItemBase][string:GetItemUsingPlayerUin]
ItemBase.ItemBase_GetItemUsingPlayerUin = function(self)
  return self._itemUsingPlayerUin
end

-- Original source @ItemBase.lua, lines 1866-1868.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckItemBeingUsed]
ItemBase.ItemBase_CheckItemBeingUsed = function(self)
  return self._itemUsingState ~= EItemState.ItemState_Active and self._itemUsingState ~= EItemState.ItemState_None
end

-- Original source @ItemBase.lua, lines 1870-1872.
-- First live path: PRIMARY._G[string:ItemBase][string:CheckItemStateIsUsingState]
ItemBase.ItemBase_CheckItemStateIsUsingState = function(self, state)
  return state ~= EItemState.ItemState_Active and state ~= EItemState.ItemState_None
end

-- Original source @ItemBase.lua, lines 1881-1886.
-- First live path: PRIMARY._G[string:ItemBase][string:SetRawVehicleInfo]
ItemBase.ItemBase_SetRawVehicleInfo = function(self, vehicleInfo)
  local vehicleFeature = self:GetFeature(EFeatureType.Vehicle)
  if vehicleFeature then
    vehicleFeature:SetVehicleInfo(vehicleInfo)
  end
end

-- Original source @ItemBase.lua, lines 1888-1894.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRawVehicleInfo]
ItemBase.ItemBase_GetRawVehicleInfo = function(self)
  local vehicleFeature = self:GetFeature(EFeatureType.Vehicle)
  if vehicleFeature then
    return vehicleFeature:GetVehicleInfo()
  end
  return nil
end

-- Original source @ItemBase.lua, lines 1896-1902.
-- First live path: PRIMARY._G[string:ItemBase][string:IsVehicleFeatureType]
ItemBase.ItemBase_IsVehicleFeatureType = function(self)
  local vehicleFeature = self:GetFeature(EFeatureType.Vehicle)
  if vehicleFeature then
    return true
  end
  return false
end

-- Original source @ItemBase.lua, lines 1908-1911.
-- First live path: PRIMARY._G[string:ItemBase][string:SetWeaponPresetID]
ItemBase.ItemBase_SetWeaponPresetID = function(self, presetID)
  self._solPresetID = presetID
  self:SetModularDescDirty(true)
end

-- Original source @ItemBase.lua, lines 1918-1922.
-- First live path: PRIMARY._G[string:ItemBase][string:InitCollectionIVInfo]
ItemBase.ItemBase_InitCollectionIVInfo = function(self, cabinetId, gridId, cabinetInfo)
  self.cabinetId = cabinetId
  self.gridId = gridId
  self._cabinetInfo = cabinetInfo
end

-- Original source @ItemBase.lua, lines 1924-1926.
-- First live path: PRIMARY._G[string:ItemBase][string:IsCollectionCabinetItem]
ItemBase.ItemBase_IsCollectionCabinetItem = function(self)
  return self._cabinetInfo and true or false
end

-- Original source @ItemBase.lua, lines 1934-1943.
-- First live path: PRIMARY._G[string:ItemBase][string:IsFoldedWeaponIcon]
ItemBase.ItemBase_IsFoldedWeaponIcon = function(self)
  local bIsWeapon = self:IsWeapon()
  local bIsWeaponSkin = self:IsWeaponSkin()
  if not bIsWeapon and not bIsWeaponSkin then
    return false
  end
  local weaponID = self.id
  local slotType = self:GetSlotType()
  return WeaponAssemblyTool.IsUseFoldedIcon(weaponID, slotType)
end

-- Original source @ItemBase.lua, lines 1945-1962.
-- First live path: PRIMARY._G[string:ItemBase][string:GetSlotType]
ItemBase.ItemBase_GetSlotType = function(self)
  local bIsValid = isvalid(self.InSlot) and self.InSlot.SlotType and self.InSlot.SlotType ~= ESlotType.None
  if bIsValid then
    return self.InSlot.SlotType
  end
  local propInfo = self:GetRawPropInfo()
  bIsValid = isvalid(propInfo)
  if not bIsValid then
    return ESlotType.None
  end
  bIsValid = propInfo.position and propInfo.position ~= ESlotType.None
  if bIsValid then
    return propInfo.position
  end
  return ESlotType.None
end

-- Original source @ItemBase.lua, lines 1969-1977.
-- First live path: PRIMARY._G[string:ItemBase][string:IsMPHeroItemSkin]
ItemBase.ItemBase_IsMPHeroItemSkin = function(self)
  local skinId = self.GetWeaponSkinIDFromPropInfo(self:GetRawPropInfo())
  if not skinId or skinId == 0 then
    skinId = self.id
  end
  return ItemHelperTool.IsMPHeroItemSkinId(skinId)
end

-- Original source @ItemBase.lua, lines 1980-1994.
-- First live path: PRIMARY._G[string:ItemBase][string:IsMPHeroItem]
ItemBase.ItemBase_IsMPHeroItem = function(self)
  local skinId = self.GetWeaponSkinIDFromPropInfo(self:GetRawPropInfo())
  if not skinId or skinId == 0 then
    skinId = self.id
  end
  if ItemHelperTool.IsMPHeroItemSkinId(skinId) then
    return true
  end
  local row = Facade.TableManager:GetRowByKey("PresetArmedProps", tostring(skinId))
  if row then
    return true
  end
  return false
end

-- Original source @ItemBase.lua, lines 1996-2014.
-- First live path: PRIMARY._G[string:ItemBase][string:GetMPHeroItemSkinRawPropInfo]
ItemBase.ItemBase_GetMPHeroItemSkinRawPropInfo = function(self)
  local skinId = self.GetWeaponSkinIDFromPropInfo(self:GetRawPropInfo())
  if ItemHelperTool.IsMPHeroItemSkinId(skinId) then
    self._MPHeroItemSkinRawPropInfo = self.rawPropInfo
  elseif not self._MPHeroItemSkinRawPropInfo then
    self:CreateMPHeroItemSkinRawPropInfo()
  else
    local PropSkinId = self.GetWeaponSkinIDFromPropInfo(self._MPHeroItemSkinRawPropInfo)
    local isSkin = ItemHelperTool.IsMPHeroItemSkinId(PropSkinId)
    if isSkin then
      self:CreateMPHeroItemSkinRawPropInfo()
    end
  end
  return self._MPHeroItemSkinRawPropInfo
end

-- Original source @ItemBase.lua, lines 2026-2028.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRedEnvelopeLeftTimes]
ItemBase.ItemBase_GetRedEnvelopeLeftTimes = function(self)
  return self.remainTimes
end

-- Original source @ItemBase.lua, lines 2030-2032.
-- First live path: PRIMARY._G[string:ItemBase][string:GetHongbaoPrice]
ItemBase.ItemBase_GetHongbaoPrice = function(self)
  return self.coins
end

-- Original source @ItemBase.lua, lines 2034-2036.
-- First live path: PRIMARY._G[string:ItemBase][string:GetHongbaoSenderNick]
ItemBase.ItemBase_GetHongbaoSenderNick = function(self)
  return self._extraRecord.OwnerName
end

-- Original source @ItemBase.lua, lines 2038-2044.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRedEnvelopeCostTimes]
ItemBase.ItemBase_GetRedEnvelopeCostTimes = function(self)
  local redEnvelopeRow = self:GetRedEnvelopeRow()
  if not redEnvelopeRow then
    return nil
  end
  return tonumber(redEnvelopeRow.CostTimes) or 0
end

-- Original source @ItemBase.lua, lines 2046-2052.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRedEnvelopeCointainCoins]
ItemBase.ItemBase_GetRedEnvelopeCointainCoins = function(self)
  local redEnvelopeRow = self:GetRedEnvelopeRow()
  if not redEnvelopeRow then
    return nil
  end
  return tonumber(redEnvelopeRow.CointainCoins) or 0
end

-- Original source @ItemBase.lua, lines 2054-2067.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRedEnvelopeRow]
ItemBase.ItemBase_GetRedEnvelopeRow = function(self, itemID)
  itemID = setdefault(itemID, self.id)
  local bIsRedEnvelope = self:IsRedEnvelope()
  if not bIsRedEnvelope then
    return nil
  end
  local redEnvelopeTable = Facade.TableManager:GetTable("RedEnvelope")
  if redEnvelopeTable == nil then
    logerror("ItemBase:GetRedEnvelopeRow -- RedEnvelope is nil!!!")
    return nil
  end
  local redEnvelopeRow = redEnvelopeTable[itemID]
  return redEnvelopeRow
end

-- Original source @ItemBase.lua, lines 2069-2082.
-- First live path: PRIMARY._G[string:ItemBase][string:GetHongbaoRow]
ItemBase.ItemBase_GetHongbaoRow = function(self, itemID)
  itemID = setdefault(itemID, self.id)
  local bIsHongbao = self:IsHongbao()
  if not bIsHongbao then
    return nil
  end
  local hongbaoTable = Facade.TableManager:GetTable("Hongbao")
  if redEnvelopeTable == nil then
    logerror("ItemBase:GetHongbaoRow -- Hongbao is nil!!!")
    return nil
  end
  local hongbaoRow = hongbaoTable[itemID]
  return hongbaoRow
end

-- Original source @ItemBase.lua, lines 2084-2091.
-- First live path: PRIMARY._G[string:ItemBase][string:IsPlayerSource]
ItemBase.ItemBase_IsPlayerSource = function(self)
  local hongbaoRow = self:GetHongbaoRow()
  if not hongbaoRow then
    return nil
  end
  local generation = tonumber(hongbaoRow.Generation) or 0
  return generation == 2
end

-- Original source @ItemBase.lua, lines 2094-2097.
-- First live path: PRIMARY._G[string:ItemBase][string:IsHongbao]
ItemBase.ItemBase_IsHongbao = function(self)
  local defaultFeature = self:GetFeature(EFeatureType.Default)
  return defaultFeature and defaultFeature:IsHongBao() or false
end

-- Original source @ItemBase.lua, lines 2100-2103.
-- First live path: PRIMARY._G[string:ItemBase][string:IsRedEnvelope]
ItemBase.ItemBase_IsRedEnvelope = function(self)
  local defaultFeature = self:GetFeature(EFeatureType.Default)
  return defaultFeature and defaultFeature:IsRedEnvelope() or false
end

-- Original source @ItemBase.lua, lines 2105-2107.
-- First live path: PRIMARY._G[string:ItemBase][string:GetSourcePlayerId]
ItemBase.ItemBase_GetSourcePlayerId = function(self)
  return self._rawCppInfo and self._rawCppInfo.SourcePlayerId or 0
end

-- Original source @ItemBase.lua, lines 2110-2113.
-- First live path: PRIMARY._G[string:ItemBase][string:IsUnreceivedRedEnvelope]
ItemBase.ItemBase_IsUnreceivedRedEnvelope = function(self)
  local bUnreceived = self:IsUnreceived()
  return bUnreceived
end

-- Original source @ItemBase.lua, lines 2116-2129.
-- First live path: PRIMARY._G[string:ItemBase][string:IsUnreceived]
ItemBase.ItemBase_IsUnreceived = function(self)
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if not bRunWarehouseLogic then
    return self._rawCppInfo == nil
  end
  local bUnreceived = self.rawPropInfo == nil or self.rawPropInfo.gid == nil or self.rawPropInfo.gid == 0 or self.gid == nil or self.gid == 0
  return bUnreceived
end

-- Original source @ItemBase.lua, lines 2135-2158.
-- First live path: PRIMARY._G[string:ItemBase][string:IsExpiredItem]
ItemBase.ItemBase_IsExpiredItem = function(self)
  local row = ItemHelperTool.GetStashExpireConfigRaw(self.id)
  if not row then
    return false, 0
  end
  local expireType = row.ExpireType
  if expireType == 1 then
    local bUnreceived = self:IsUnreceived()
    if bUnreceived then
      return false, 0
    end
    local expireTime = self.gainedTime + tonumber(row.Duration)
    return true, expireTime
  elseif expireType == 2 then
    local expireTime = Time.ParseTime(row.TheDateTime)
    if expireTime then
      return true, expireTime
    end
  end
  return false, 0
end

-- Original source @ItemBase.lua, lines 2163-2215.
-- First live path: PRIMARY._G[string:ItemBase][string:GetWeaponRackData]
ItemBase.ItemBase_GetWeaponRackData = function(self)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if not self.weaponRackInfo then
      local propInfo = self:GetRawPropInfo()
      local bIsValid = isvalid(propInfo) and isvalid(propInfo.weapon_rack)
      if bIsValid then
        self.weaponRackInfo = {
          KillNumArray = {
            propInfo.weapon_rack.kill_num,
            propInfo.weapon_rack.kill_num_secret,
            propInfo.weapon_rack.kill_num_topsecret
          },
          EvacuateNum = propInfo.weapon_rack.evacuate_num
        }
      end
    end
    if self.weaponRackInfo then
      return Server.RoleInfoServer.nickName, self.weaponRackInfo.KillNumArray, self.weaponRackInfo.EvacuateNum
    end
  elseif ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    if not self.weaponRackInfo and self._rawCppInfo then
      self.weaponRackInfo = {
        KillNumArray = self._rawCppInfo.WeaponRackInfo.OriginalKillNum:AsTable(),
        EvacuateNum = self._rawCppInfo.WeaponRackInfo.EvacuateNum
      }
    end
    if self.weaponRackInfo then
      return Server.RoleInfoServer.nickName, self.weaponRackInfo.KillNumArray, self.weaponRackInfo.EvacuateNum
    end
  else
    if not self.weaponRackInfo and self._rawCppInfo then
      local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
      if isvalid(playerState) then
        local OwnerName = ""
        local KillNumArray = {
          0,
          0,
          0
        }
        local EvacuateNum = 0
        if playerState then
          OwnerName, KillNumArray, EvacuateNum = self._rawCppInfo:GetWeaponRackData(playerState, OwnerName, KillNumArray, EvacuateNum)
          KillNumArray = KillNumArray:AsTable()
        end
        self.weaponRackInfo = {
          OwnerName = OwnerName,
          KillNumArray = KillNumArray,
          EvacuateNum = EvacuateNum
        }
      end
    end
    if self.weaponRackInfo then
      return self.weaponRackInfo.OwnerName, self.weaponRackInfo.KillNumArray, self.weaponRackInfo.EvacuateNum
    end
  end
  return "", {
    0,
    0,
    0
  }, 0
end

-- Original source @ItemBase.lua, lines 2217-2238.
-- First live path: PRIMARY._G[string:ItemBase][string:GetFootballSignature]
ItemBase.ItemBase_GetFootballSignature = function(self)
  if self.footballSignature then
    return self.footballSignature
  end
  self.footballSignature = {}
  if ItemOperaTool.CheckRunWarehouseLogic() then
    local propInfo = self:GetRawPropInfo()
    local bIsValid = isvalid(propInfo) and not table.isempty(propInfo.football_signature)
    if bIsValid then
      for _, signature in ipairs(propInfo.football_signature) do
        if signature.signature ~= "" then
          table.insert(self.footballSignature, signature.signature)
        end
      end
    end
  elseif self._rawCppInfo then
    self.footballSignature = self._rawCppInfo:GetAllFootballSignature(true):AsTable()
  end
  return self.footballSignature
end

-- Original source @ItemBase.lua, lines 2241-2255.
-- First live path: PRIMARY._G[string:ItemBase][string:HasFootballSignature]
ItemBase.ItemBase_HasFootballSignature = function(self)
  local defaultFeature = self:GetFeature(EFeatureType.Default)
  local bCanSignature4Football = defaultFeature and defaultFeature.CanSignature4Football and defaultFeature:CanSignature4Football()
  if not bCanSignature4Football then
    return false
  end
  local footballSignature = self:GetFootballSignature()
  local bIsEmpty = table.isempty(footballSignature)
  if bIsEmpty then
    return false
  end
  return true
end

-- Original source @ItemBase.lua, lines 2257-2302.
-- First live path: PRIMARY._G[string:ItemBase][string:GetPaperPieceInfo]
ItemBase.ItemBase_GetPaperPieceInfo = function(self)
  if self.paperPieceInfo then
    return self.paperPieceInfo.TimeStamp, self.paperPieceInfo.NickName, self.paperPieceInfo.Message, self.paperPieceInfo.GiftItemId
  end
  local timeStamp, nickName, message, giftItemId = 0, "", "", 0
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if self.rawPropInfo then
      local record = self.rawPropInfo.treasure_digging_record
      timeStamp = record.timestamp
      if record.is_preset_nickname then
        nickName = LocalizeTool.GetTransStr(record.giver_nickname)
      else
        nickName = record.giver_nickname
      end
      if record.is_preset_msg then
        message = LocalizeTool.GetTransStr(record.message)
      else
        message = record.message
      end
      giftItemId = record.most_valuable_prop_id
    end
  elseif self._rawCppInfo then
    local paperPieceInfo = self._rawCppInfo.PaperPieceInfo
    timeStamp = paperPieceInfo.TimeStamp
    if paperPieceInfo.bIsNickNamePreset then
      nickName = LocalizeTool.GetTransStr(paperPieceInfo.GiverNickName)
    else
      nickName = paperPieceInfo.GiverNickName
    end
    if paperPieceInfo.bIsMessagePreset then
      message = LocalizeTool.GetTransStr(paperPieceInfo.Message)
    else
      message = paperPieceInfo.Message
    end
    giftItemId = paperPieceInfo.GiftItemId
  end
  self.paperPieceInfo = {
    TimeStamp = timeStamp,
    NickName = nickName,
    Message = message,
    GiftItemId = giftItemId
  }
  return self.paperPieceInfo.TimeStamp, self.paperPieceInfo.NickName, self.paperPieceInfo.Message, self.paperPieceInfo.GiftItemId
end

-- Original source @ItemBase.lua, lines 2304-2313.
-- First live path: PRIMARY._G[string:ItemBase][string:IsInGameUnCarryableToSafeBoxItem]
ItemBase.ItemBase_IsInGameUnCarryableToSafeBoxItem = function(self)
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    return false
  end
  local rawCppInfo = self:GetRawCppInfo()
  if rawCppInfo and rawCppInfo:IsItemUnCarryable(ESlotType.SafeBoxContainer) then
    return true
  end
  return false
end

-- Original source @ItemBase.lua, lines 2315-2325.
-- First live path: PRIMARY._G[string:ItemBase][string:GetFalloutType]
ItemBase.ItemBase_GetFalloutType = function(self)
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    return 0
  end
  local rawCppInfo = self:GetRawCppInfo()
  if rawCppInfo then
    return rawCppInfo:GetFalloutType()
  end
  return 0
end

-- Original source @ItemBase.lua, lines 2328-2344.
-- First live path: PRIMARY._G[string:ItemBase][string:GetTeammateToBulletNums]
ItemBase.ItemBase_GetTeammateToBulletNums = function(self)
  local teammateToNum = {}
  if self._rawCppInfo then
    local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
    if isvalid(playerState) then
      local teammateSet = playerState:GetTeammateSet()
      for playerUin, _ in pairs(teammateSet) do
        local index = table.indexof(self._rawCppInfo.ContainPlayerIds, playerUin)
        local num = self._rawCppInfo.ContainNums[index]
        if num ~= nil and 0 < num then
          teammateToNum[playerUin] = num
        end
      end
    end
  end
  return teammateToNum
end

-- Original source @ItemBase.lua, lines 2347-2356.
-- First live path: PRIMARY._G[string:ItemBase][string:IsExposureItem]
ItemBase.ItemBase_IsExposureItem = function(self)
  if self._rawCppInfo and self._rawCppInfo.bIsWantedItem then
    if self.id == 15080050196 and self.bindPlayerId ~= 0 then
      return false
    end
    return true
  end
  return false
end

-- Original source @ItemBase.lua, lines 2358-2360.
-- First live path: PRIMARY._G[string:ItemBase][string:IsRainbowSixCar]
ItemBase.ItemBase_IsRainbowSixCar = function(self)
  return self.id == 15200000201
end

-- Original source @ItemBase.lua, lines 2362-2371.
-- First live path: PRIMARY._G[string:ItemBase][string:GetRemainingCooldown]
ItemBase.ItemBase_GetRemainingCooldown = function(self)
  if self._rawCppInfo then
    local gameState = InGameController:Get():GetGameState()
    if gameState then
      local serverTime = gameState:GetServerWorldTimeSeconds()
      return self._rawCppInfo:GetRemainingCooldown(serverTime)
    end
  end
  return 0
end

-- Original source @ItemBase.lua, lines 2373-2375.
-- First live path: PRIMARY._G[string:ItemBase][string:GetCooldownEndTimestamp]
ItemBase.ItemBase_GetCooldownEndTimestamp = function(self)
  return self._rawCppInfo and self._rawCppInfo:GetCooldownEndTimestamp() or 0
end

-- Original source @ItemBase.lua, lines 2377-2379.
-- First live path: PRIMARY._G[string:ItemBase][string:GetUseCount]
ItemBase.ItemBase_GetUseCount = function(self)
  return self._rawCppInfo and self._rawCppInfo.UseCount or 0
end

-- Original source @ItemBase.lua, lines 2381-2383.
-- First live path: PRIMARY._G[string:ItemBase][string:GetMaxUseCount]
ItemBase.ItemBase_GetMaxUseCount = function(self)
  return self._rawCppInfo and self._rawCppInfo.MaxUseCount or 0
end

-- Original source @ItemBase.lua, lines 2385-2395.
-- First live path: PRIMARY._G[string:ItemBase][string:IsPokerBoxStrictlyFull]
ItemBase.ItemBase_IsPokerBoxStrictlyFull = function(self)
  if self.rawPropInfo then
    local itemIds = {}
    for _, propInfo in ipairs(self.rawPropInfo.poker_list) do
      table.insert(itemIds, propInfo.id)
    end
    itemIds = table.unique(itemIds, true)
    return #itemIds == 54
  end
  return false
end

return ItemBase
