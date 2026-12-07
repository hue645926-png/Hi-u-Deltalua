-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmedForceServer
-- Debug sources: @ArmedForceServer_MPLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceServer = {}

-- Original source @ArmedForceServer_MPLogic.lua, lines 17-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:TryCompareLocalMeleeWeaponVer]
ArmedForceServer.TryCompareLocalMeleeWeaponVer = function(self)
  local bNeedUpdate = false
  local ownedMeleeSkinItems = Server.CollectionServer:GetOwnedMeleeSkins()
  local mapId2NeedAdd = {}
  for meleeSkinId, item in pairs(ownedMeleeSkinItems) do
    local skinWeaponRow = self.Tables.meleeWeaponSkinTable and self.Tables.meleeWeaponSkinTable[meleeSkinId] or nil
    if skinWeaponRow then
      local weaponId = skinWeaponRow.MeleeWeaponID
      mapId2NeedAdd[weaponId] = {
        gid = item.gid,
        id = item.id,
        position = item.position
      }
    end
  end
  local iterator
  if self._curSlotGroupId == ESlotGroup.MPApply then
    iterator = Server.InventoryServer:GetItemsIterator(self._curSlotGroupId)
  else
    iterator = Server.InventoryServer:GetSOLMeleeWeaponItemsIterator()
  end
  for _, item in iterator, nil, nil do
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    local meleeSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(item:GetRawPropInfo())
    if weaponFeature and weaponFeature:IsMeleeWeapon() and meleeSkinId ~= 0 then
      mapId2NeedAdd[item.id] = nil
    end
  end
  if next(mapId2NeedAdd) then
    for _, meleeSkinData in pairs(mapId2NeedAdd) do
      if meleeSkinData.gid and meleeSkinData.id and meleeSkinData.position then
        loginfo("[ MeleeWeapon Debug ] ------------------------TryCompareLocalMeleeWeaponVer 仓库中没有，需要重新拉取 道具 gid:", meleeSkinData.gid, "itemid:", meleeSkinData.id, "currentPos:", meleeSkinData.position)
      end
    end
    bNeedUpdate = true
  end
  if not bNeedUpdate then
    local iterator2
    if self._curSlotGroupId == ESlotGroup.MPApply then
      iterator2 = Server.InventoryServer:GetItemsIterator(self._curSlotGroupId)
    else
      iterator2 = Server.InventoryServer:GetSOLMeleeWeaponItemsIterator()
    end
    for _, meleeSkinItem in iterator2, nil, nil do
      local weaponFeature = meleeSkinItem:GetFeature(EFeatureType.Weapon)
      if weaponFeature and weaponFeature:IsMeleeWeapon() then
        local meleeSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(meleeSkinItem:GetRawPropInfo())
        if meleeSkinId ~= 0 and not Server.CollectionServer:IsOwnedMeleeSkin(meleeSkinId) then
          loginfo("[ MeleeWeapon Debug ] ------------------------TryCompareLocalMeleeWeaponVer 仓库中有但藏品没解锁，需要重新拉取 道具 gid:", meleeSkinItem.gid, "itemid:", meleeSkinItem.id, "currentPos:", meleeSkinItem.position)
          bNeedUpdate = true
        end
      end
    end
  end
  if bNeedUpdate then
    loginfo("[ MeleeWeapon Debug ] CSCollectionTrySyncMeleeSkinReq")
    local req = pb.CSCollectionTrySyncMeleeSkinReq:New()
    
    local function fCollectionTrySyncMeleeSkinRes(res)
    end
    
    req:Request(fCollectionTrySyncMeleeSkinRes, {bShowErrTip = false})
  end
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 83-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:TryGetMPMeleeWeaponItemBySkinId]
ArmedForceServer.TryGetMPMeleeWeaponItemBySkinId = function(self, meleeSkinId)
  local skinWeaponRow = self.Tables.meleeWeaponSkinTable and self.Tables.meleeWeaponSkinTable[meleeSkinId] or nil
  if skinWeaponRow then
    local weaponId = skinWeaponRow.MeleeWeaponID
    local iterator = Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply)
    for _, findItem in iterator, nil, nil do
      local weaponFeature = findItem:GetFeature(EFeatureType.Weapon)
      if weaponFeature and weaponFeature:IsMeleeWeapon() then
        local findMeleeSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(findItem:GetRawPropInfo())
        local findMeleeWeaponId = findItem.id
        if findMeleeSkinId ~= 0 and findMeleeSkinId == meleeSkinId and weaponId == findMeleeWeaponId then
          logwarning("[ MeleeWeapon Debug ] 从【MP仓库】通过皮肤反查到近战武器id meleeSkinId|meleeWeaponId :", meleeSkinId, findMeleeWeaponId)
          return findItem
        end
      end
    end
  end
  logerror("[ MeleeWeapon Debug ]该近战皮肤在【MP仓库】没有查找到对应近战武器id meleeSkinId|meleeWeaponId :", meleeSkinId)
  return nil
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 108-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:FetchMPArmedForcePreset]
ArmedForceServer.FetchMPArmedForcePreset = function(self)
  if bNewSingleBagLogic then
    self:_FetchMPArmedForcePresetSingleBag()
  else
    self:_FetchMPArmedForcePresetMultiBag()
  end
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMPCurTempPageIdx]
ArmedForceServer.GetMPCurTempPageIdx = function(self)
  return self._curMPTempPageIdx
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMPCurTempExpertId]
ArmedForceServer.GetMPCurTempExpertId = function(self)
  return self._curMPTempExpertId
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 127-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMPArmedForceId]
ArmedForceServer.GetMPArmedForceId = function(self)
  local armId = self:GenArmIdByExpertId(self._curMPTempExpertId)
  return armId
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 132-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GenArmIdByExpertId]
ArmedForceServer.GenArmIdByExpertId = function(self, expertId)
  if expertId ~= nil then
    expertId = tonumber(expertId)
    local armId = math.modf(expertId / 10000)
    return armId
  else
    logerror("ArmedForceServer:GenArmIdByExpertId expertId is nil, 干员和专家数据可能混乱,配装将使用旧数据")
    return 0
  end
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 145-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetBagIDFromUIContext]
ArmedForceServer.GetBagIDFromUIContext = function(self)
  local slotGroupID = ESlotGroup.Player
  local armedForceMode = self:GetCurArmedForceMode()
  if EArmedForceMode.MP == armedForceMode then
    slotGroupID = ESlotGroup.MPApply
  end
  if slotGroupID ~= ESlotGroup.MPApply then
    return 0, slotGroupID
  end
  local bagID = self:GetMPCurTempBagId()
  return bagID, slotGroupID
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 160-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetGroupIDFromUIContext]
ArmedForceServer.GetGroupIDFromUIContext = function(self)
  local slotGroupID = ESlotGroup.Player
  local armedForceMode = self:GetCurArmedForceMode()
  local subArmedForceMode = self:GetCurSubArmedForceMode()
  if EArmedForceMode.MP == armedForceMode then
    slotGroupID = ESlotGroup.MPApply
  elseif EArmedForceMode.SOLChallenge == armedForceMode or EArmedForceMode.SOL == armedForceMode and subArmedForceMode == ESubArmedForceMode.SOLChallenge then
    slotGroupID = ESlotGroup.SOLChallenge
  end
  return slotGroupID
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:DoSaveMPPresetItemByBagIdAndSlotTypeReq]
ArmedForceServer.DoSaveMPPresetItemByBagIdAndSlotTypeReq = function(self, expertBagId, slotType, item, fOnUpdatePresetCallback)
  self:_InternalSavePagePresetItemReq(expertBagId, slotType, item, fOnUpdatePresetCallback)
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 181-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:DoSaveMPAllPresetItemByBagIdAndSlotTypeReq]
ArmedForceServer.DoSaveMPAllPresetItemByBagIdAndSlotTypeReq = function(self, expertBagId, slotType, item)
  if self._InternalSaveAllPagePresetItemReq then
    self:_InternalSaveAllPagePresetItemReq(expertBagId, slotType, item)
  else
    logerror("self. _InternalSaveAllPagePresetItemReq is nil")
  end
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMPPresetItemByBagIdAndSlotType]
ArmedForceServer.GetMPPresetItemByBagIdAndSlotType = function(self, expertBagId, slotType)
  return self:_InternalGetMPPresetItemByPageAndPos(expertBagId, slotType)
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetModifyPropInfoByExpertBagIdAndGid]
ArmedForceServer.GetModifyPropInfoByExpertBagIdAndGid = function(self, expertBagId, gid)
  return self:_InternalGetModifyPropInfoByExpertBagIdAndGid(expertBagId, gid)
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetModifyPropInfoByExpertBagIdAndWeaponId]
ArmedForceServer.GetModifyPropInfoByExpertBagIdAndWeaponId = function(self, expertBagId, weaponId)
  return self:_InternalGetModifyPropInfoByExpertBagIdAndWeaponId(expertBagId, weaponId)
end

-- Original source @ArmedForceServer_MPLogic.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:OnUsedMPExpertIdChanged]
ArmedForceServer.OnUsedMPExpertIdChanged = function(self, mpExpertId)
  self:_InternalUpdateUsedMPExpertIdChanged(mpExpertId)
end

return ArmedForceServer
