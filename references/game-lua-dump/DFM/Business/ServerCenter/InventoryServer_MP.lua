-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_MP
-- Debug sources: @InventoryServer_MP.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_MP = {}

-- Original source @InventoryServer_MP.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_DebugDiff].<upvalue:log>
InventoryServer_MP.DebugDiff = function(...)
  loginfo("InventoryServer", ...)
end

-- Original source @InventoryServer_MP.lua, lines 18-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:Ctor]
InventoryServer_MP.Ctor = function(self)
  self.Tables = {
    MPWeaponLevelParts = Facade.TableManager:GetTable("WeaponSystem/MPWeaponLevelParts"),
    ArmedPropSkinDataTable = Facade.TableManager:GetTable("ArmProp/ArmedPropSkinDataTable")
  }
  self._mapMPId2FitPosList = {}
  self._mapMPId2FitArmIdList = {}
  self._mapMPId2FitExpertIdList = {}
  self._mapGid2RawPropInfo = {}
  self._weapon2UnLockPartsMap = {}
  self._weapon2UnLockPartsIsExistMap = {}
  self._mapCompGid2bLegit = {}
  self._weaponId2SvrUnlockCompList = {}
  self._weaponId2SvrUnlockPartsMap = {}
  self._weapon2ExtraUnlockPartsMap = {}
  self._weapon2SkinUnlockPartsMap = {}
  self._weapon2GlobalUnlockPartsMap = {}
  self._weaponId2UnLockInfoMap = {}
  self._weaponId2UnLockInfoMap_Temp = {}
  self._weaponDefaultSkins = {}
  self._mapWeaponID2OldStarInfo = {}
  self.Events.evtMPEquipedItemsChanged = LuaEvent:NewIns("InventoryServer.evtMPEquipedItemsChanged")
  self.Events.evtArmedPropSkinUpdate = LuaEvent:NewIns("InventoryServer.evtArmedPropSkinUpdate")
end

-- Original source @InventoryServer_MP.lua, lines 64-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:FetchServerData_MP]
InventoryServer_MP.FetchServerData_MP = function(self)
  local function fOnGetPropsRes(res)
    log("fOnGetPropsRes")
    
    if res.result == 0 then
      self:ClearSlotGroup(ESlotGroup.MPApply)
      self.Items[ESlotGroup.MPApply] = {}
      self._mapGid2Items[ESlotGroup.MPApply] = {}
      self._allRecParts[ESlotGroup.MPApply] = {}
      self._allWeaponParts[ESlotGroup.MPApply] = {}
      for _, slotType in pairs(EActualSlotType) do
        local itemSlot = self:GetSlot(slotType, ESlotGroup.MPApply)
        if itemSlot then
          itemSlot:ClearItems()
        end
      end
      self:_InitMPPropLists(res.props)
      self:_InitMPPropRules(res.rules)
      self:_InitMPPropWeaponStore(res.weapon_stores)
      self:_InitMPPropWeaponStoreLocal()
      self:_InitMPWeaponUnlockInfos(res.weapon_unlock_infos)
      self:_InitMPWeaponDefautSkins(res.default_weapon_skins)
      self.Events.evtPostMPDataInit:Invoke(res)
      self:ProcessSkinDependsCSRes(InventoryServerSkinCSQueue.IDs.CSMPDepositGetProps)
    else
    end
  end

  log("FetchServerData_MP")
  self:ProcessSkinDependsCSReq(InventoryServerSkinCSQueue.IDs.CSMPDepositGetProps)
  local req = pb.CSMPDepositGetPropsReq:New()
  req:Request(fOnGetPropsRes)
end

-- Original source @InventoryServer_MP.lua, lines 107-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:DoApplyMPItemsByProps]
InventoryServer_MP.DoApplyMPItemsByProps = function(self, props, modified_props, bUpdateDirty)
  if modified_props and next(modified_props) then
    if not bUpdateDirty then
      self:ResetMPItems()
    end
    for idx, modifyPropInfo in ipairs(modified_props) do
      local mpItem = self:GetItemByGid(modifyPropInfo.gid, ESlotGroup.MPApply)
      if mpItem and mpItem:IsAssemblyItem() and modifyPropInfo.gid == mpItem.gid then
        mpItem:SetRawPropInfo(modifyPropInfo)
      end
    end
  else
    logwarning("[ ArmedForce MP ]------------------------DoApplyMPItemsByProps modified_props 新版本已经去除")
  end
  for k, v in ipairs(props) do
    local mpItem = self:GetItemByGid(v.prop_gid, ESlotGroup.MPApply)
    if mpItem then
      local targetSlot = self:GetSlot(v.pos_id, ESlotGroup.MPApply)
      local slotConfig = targetSlot:GetSelfSlotConfig()
      if not slotConfig:IsSOLWeaponSlot() and targetSlot.SlotType ~= ESlotType.Hero then
        loginfo("[ ArmedForce MP ]------------------------DoApplyMPItemsByProps", v.pos_id, mpItem.name)
        local bSuccess = ItemOperaTool.DoApplyMPItem(mpItem, targetSlot, false)
        local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
        local bFitRule = ItemMatchConditionTool.CheckItemMatchMPCondition(mpItem, targetSlot, 0)
        if not bFitRule then
          logerror("[ ArmedForce MP ]------------------------当前槽位放置的道具没有正确通过Rule检查", v.pos_id, mpItem.name)
        end
      end
    else
      logwarning("[ ArmedForce MP ]------------------------DoApplyMPItemsByProps 配置的item没有在MP仓库中找到 gid:", v.prop_gid, v.pos_id)
    end
  end
  Server.TeamServer:SendChangeEquipNtf()
  self.Events.evtMPEquipedItemsChanged:Invoke()
end

-- Original source @InventoryServer_MP.lua, lines 151-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:DoApplyMPItemByGid]
InventoryServer_MP.DoApplyMPItemByGid = function(self, slotType, gid, modifyPropInfo)
  self:ResetMPItemByGid(gid)
  local mpItem = self:GetItemByGid(gid, ESlotGroup.MPApply)
  if modifyPropInfo then
    mpItem:SetRawPropInfo(modifyPropInfo)
  end
  local targetSlot = self:GetSlot(slotType, ESlotGroup.MPApply)
  ItemOperaTool.DoApplyMPItem(mpItem, targetSlot)
  Server.TeamServer:SendChangeEquipNtf()
  self.Events.evtMPEquipedItemsChanged:Invoke()
end

-- Original source @InventoryServer_MP.lua, lines 164-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:ResetMPItems]
InventoryServer_MP.ResetMPItems = function(self)
  for _, item in self:GetItemsIterator(ESlotGroup.MPApply) do
    local resetRawPropInfo = self._mapGid2RawPropInfo[item.gid]
    if resetRawPropInfo ~= nil then
      item:SetRawPropInfo(resetRawPropInfo)
    else
      self:_InternalProcessPropChanges_MPDelete(item.gid)
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 175-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:ResetMPItemByGid]
InventoryServer_MP.ResetMPItemByGid = function(self, gid)
  local item = self:GetItemByGid(gid, ESlotGroup.MPApply)
  local resetRawPropInfo = self._mapGid2RawPropInfo[gid]
  if resetRawPropInfo ~= nil then
    item:SetRawPropInfo(resetRawPropInfo)
  else
    self:_InternalProcessPropChanges_MPDelete(item.gid)
  end
end

-- Original source @InventoryServer_MP.lua, lines 185-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:DoUseMultiMPItems]
InventoryServer_MP.DoUseMultiMPItems = function(self, items, nums, targetIds, targetGids, fCustomCallback)
  ensure(#items == #nums, "InventoryServer:DoUseMultiMPItems 道具和数量不匹配。")

  local function fOnUseMPItemsRes(res)
    if res.result == 0 then
    else
    end
    self.Events.evtMPItemUseRes:Invoke(res)
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  local req = pb.CSMPDepositUsePropReq:New()
  req.cmds = {}
  for i, item in ipairs(items) do
    local cmd = pb.UsePropCmd:New()
    cmd.prop_id = item.id
    cmd.prop_gid = item.gid
    cmd.num = nums[i]
    cmd.target_id = targetIds[i]
    cmd.target_gid = targetGids[i]
    table.insert(req.cmds, cmd)
  end
  req:Request(fOnUseMPItemsRes)
  return true
end

-- Original source @InventoryServer_MP.lua, lines 231-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InitMPPropLists]
InventoryServer_MP.InitMPPropLists = function(self, list)
  local mpDepositSlot = self:GetSlot(ESlotType.MainContainer, ESlotGroup.MPApply)
  for _, propInfo in ipairs(list) do
    self:_InternalCreateNewItem(propInfo, mpDepositSlot)
    self._mapGid2RawPropInfo[propInfo.gid] = propInfo
  end
end

-- Original source @InventoryServer_MP.lua, lines 241-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InitMPPropRules]
InventoryServer_MP.InitMPPropRules = function(self, list)
  for _, propRule in ipairs(list) do
    self._mapMPId2FitPosList[propRule.prop_id] = propRule.pos_ids
    self._mapMPId2FitArmIdList[propRule.prop_id] = propRule.armedforce_ids
    self._mapMPId2FitExpertIdList[propRule.prop_id] = propRule.expert_ids
  end
  if IsInEditor() then
    editordump(self._mapMPId2FitPosList)
    editordump(self._mapMPId2FitArmIdList)
    editordump(self._mapMPId2FitExpertIdList)
  end
end

-- Original source @InventoryServer_MP.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPFitArmIdListByItemId]
InventoryServer_MP.GetMPFitArmIdListByItemId = function(self, itemId)
  return self._mapMPId2FitArmIdList[itemId] or {}
end

-- Original source @InventoryServer_MP.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPFitExpertIdListByItemId]
InventoryServer_MP.GetMPFitExpertIdListByItemId = function(self, itemId)
  return self._mapMPId2FitExpertIdList[itemId] or {}
end

-- Original source @InventoryServer_MP.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPFitPosListByItemId]
InventoryServer_MP.GetMPFitPosListByItemId = function(self, itemId)
  return self._mapMPId2FitPosList[itemId] or {}
end

-- Original source @InventoryServer_MP.lua, lines 266-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_DebugDiff]
InventoryServer_MP.DebugDiff__L266_301 = function(self, weaponId, oldCompInfos, newCompIds)
  local mapId2Fit = {}
  for _, component in ipairs(oldCompInfos) do
    for _, compId in ipairs(newCompIds) do
      if component.id == compId then
        mapId2Fit[compId] = true
        break
      end
    end
  end
  for _, component in ipairs(oldCompInfos) do
    if not mapId2Fit[component.id] then
      log("[ Long2 WeaponUnlock - Diff ] _InitMPPropWeaponStore 武器实际解锁 新的里缺了，旧的里有", weaponId, component.id)
    end
  end
  local mapId2Fit2 = {}
  for _, compId in ipairs(newCompIds) do
    for _, component in ipairs(oldCompInfos) do
      if component.id == compId then
        mapId2Fit2[compId] = true
        break
      end
    end
  end
  for _, compId in ipairs(newCompIds) do
    if not mapId2Fit2[compId] then
      log("[ Long2 WeaponUnlock - Diff ] _InitMPPropWeaponStore 武器实际解锁 旧的里缺了，新的里有", weaponId, compId)
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 313-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InitMPPropWeaponStore]
InventoryServer_MP.InitMPPropWeaponStore = function(self, weapon_stores)
  local existPropMapping = self:_GenExistPropMapping()
  for _, weaponStore in ipairs(weapon_stores) do
    local weaponId = weaponStore.weapon_id
    if self._weapon2UnLockPartsMap[weaponId] == nil then
      self._weapon2UnLockPartsMap[weaponId] = {}
    end
    if self._weaponId2SvrUnlockPartsMap[weaponId] == nil then
      self._weaponId2SvrUnlockPartsMap[weaponId] = {}
    end
    if self._weapon2UnLockPartsIsExistMap[weaponId] == nil then
      self._weapon2UnLockPartsIsExistMap[weaponId] = {}
    end
    if self._weapon2ExtraUnlockPartsMap[weaponId] == nil then
      self._weapon2ExtraUnlockPartsMap[weaponId] = {}
    end
    if weaponStore.unlocked_comps then
      self._weaponId2SvrUnlockCompList[weaponId] = weaponStore.unlocked_comps
      for _, compId in ipairs(weaponStore.unlocked_comps) do
        local component = self:_CreateOrGetCompPropById(compId, existPropMapping)
        if component then
          self._weapon2UnLockPartsMap[weaponId][component.id] = component
          self._weaponId2SvrUnlockPartsMap[weaponId][component.id] = true
          self._weapon2UnLockPartsIsExistMap[weaponId][component.id] = true
          self._weapon2ExtraUnlockPartsMap[weaponId][component.id] = true
        end
      end
    else
      self._weaponId2SvrUnlockCompList[weaponId] = {}
    end
    if self._weapon2SkinUnlockPartsMap[weaponId] == nil then
      self._weapon2SkinUnlockPartsMap[weaponId] = {}
    end
    for _, skinComponent in ipairs(weaponStore.skin_comps) do
      local skinID = skinComponent.skin_id
      if self._weapon2SkinUnlockPartsMap[weaponId][skinID] == nil then
        self._weapon2SkinUnlockPartsMap[weaponId][skinID] = {}
      end
      for _, componentID in ipairs(skinComponent.component_ids) do
        self._weapon2SkinUnlockPartsMap[weaponId][skinID][componentID] = true
      end
    end
    if self._weapon2GlobalUnlockPartsMap[weaponId] == nil then
      self._weapon2GlobalUnlockPartsMap[weaponId] = {}
    end
    for _, partID in ipairs(weaponStore.global_comps) do
      self._weapon2GlobalUnlockPartsMap[weaponId][partID] = true
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 379-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_GenExistPropMapping]
InventoryServer_MP.GenExistPropMapping = function(self)
  local existPropMapping = {}
  for _, item in self:GetItemsIterator(ESlotGroup.MPApply) do
    existPropMapping[item.id] = item.rawPropInfo
  end
  return existPropMapping
end

-- Original source @InventoryServer_MP.lua, lines 387-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_CreateOrGetCompPropById]
InventoryServer_MP.CreateOrGetCompPropById = function(self, partsId, existPropMapping)
  local partsComponentId = tonumber(partsId)
  if partsComponentId then
    local existProp
    if existPropMapping then
      existProp = existPropMapping[partsComponentId]
    else
      for _, item in self:GetItemsIterator(ESlotGroup.MPApply) do
        if tonumber(item.id) == partsComponentId then
          existProp = item.rawPropInfo
          break
        end
      end
    end
    if existProp then
      local copyRealPropInfo = clone(existProp)
      if copyRealPropInfo then
        self._mapCompGid2bLegit[existProp.gid] = true
        return copyRealPropInfo
      end
    else
      local prop = pb.PropInfo:New()
      prop.id = partsComponentId
      prop.num = 1
      prop.gid = GetGid()
      return prop
    end
  end
  return nil
end

-- Original source @InventoryServer_MP.lua, lines 420-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InitMPPropWeaponStoreLocal]
InventoryServer_MP.InitMPPropWeaponStoreLocal = function(self)
  local existPropMapping = self:_GenExistPropMapping()
  local MPWeaponLevelPartsTable = Facade.TableManager:GetTable("WeaponSystem/MPWeaponLevelParts")
  for _, row in MPWeaponLevelPartsTable:LessGCPairs() do
    if row then
      local weaponId = tonumber(row.RecFunctionId)
      if weaponId then
        local bNew = false
        if self._weapon2UnLockPartsMap[weaponId] == nil then
          bNew = true
          self._weapon2UnLockPartsMap[weaponId] = {}
        else
        end
        if self._weapon2UnLockPartsIsExistMap[weaponId] == nil then
          self._weapon2UnLockPartsIsExistMap[weaponId] = {}
        end
        for _, partsId in ipairs(row.UnlockParts) do
          local partsComponentId = tonumber(partsId)
          if partsComponentId then
            self._weapon2UnLockPartsIsExistMap[weaponId][partsComponentId] = true
          end
        end
      end
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 457-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InitMPWeaponUnlockInfos]
InventoryServer_MP.InitMPWeaponUnlockInfos = function(self, weapon_unlock_infos)
  if weapon_unlock_infos then
    for _, weaponUnlockInfo in ipairs(weapon_unlock_infos) do
      local weaponId = weaponUnlockInfo.weapon_id
      self._weaponId2UnLockInfoMap[weaponId] = weaponUnlockInfo
      self._weaponId2UnLockInfoMap_Temp[weaponId] = nil
      local fitArmIdList = Server.InventoryServer:GetMPFitArmIdListByItemId(weaponId)
      local fitPosList = Server.InventoryServer:GetMPFitPosListByItemId(weaponId)
      if #fitArmIdList == 0 then
        logwarning("CheckIsFitCurMPArmRule id:", weaponId, "没有适配的兵种列表,无法通过过滤")
      end
      if #fitPosList == 0 then
        logwarning("CheckIsFitCurMPArmRule id:", weaponId, "没有适配的Pos列表,无法通过过滤")
      end
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 479-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPWeaponLockedInfoMap]
InventoryServer_MP.GetMPWeaponLockedInfoMap = function(self)
  return self._weaponId2UnLockInfoMap
end

-- Original source @InventoryServer_MP.lua, lines 484-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPWeaponLockedInfoById]
InventoryServer_MP.GetMPWeaponLockedInfoById = function(self, itemId)
  return self._weaponId2UnLockInfoMap and self._weaponId2UnLockInfoMap[itemId] or {}
end

-- Original source @InventoryServer_MP.lua, lines 489-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:UpdateMPWeapoLockedInfoMap]
InventoryServer_MP.UpdateMPWeapoLockedInfoMap = function(self, newItemId, bUnlock)
  if bUnlock then
    if self._weaponId2UnLockInfoMap[newItemId] ~= nil then
      local rawLockedInfo = self._weaponId2UnLockInfoMap[newItemId]
      if rawLockedInfo then
        self._weaponId2UnLockInfoMap_Temp[newItemId] = rawLockedInfo
        self._weaponId2UnLockInfoMap[newItemId] = nil
        logwarning("[ Long2 WeaponUnlock - 通用 ] UpdateMPWeapoLockedInfoMap(newItemId) mp道具已解锁", newItemId)
      end
    end
  elseif self._weaponId2UnLockInfoMap[newItemId] == nil then
    local rawLockedInfo = self._weaponId2UnLockInfoMap_Temp[newItemId]
    if rawLockedInfo then
      self._weaponId2UnLockInfoMap_Temp[newItemId] = nil
      self._weaponId2UnLockInfoMap[newItemId] = rawLockedInfo
      logwarning("[ Long2 WeaponUnlock - 通用 ] UpdateMPWeapoLockedInfoMap(newItemId) mp道具已加锁（可能存在删除和出售道具的情况）", newItemId)
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 512-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPWeaponSvrUnLockPartList]
InventoryServer_MP.GetMPWeaponSvrUnLockPartList = function(self, weaponId)
  local compIdList = clone(self._weaponId2SvrUnlockCompList[weaponId])
  return compIdList
end

-- Original source @InventoryServer_MP.lua, lines 518-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:IsMPWeaponUnLockPartInInventory]
InventoryServer_MP.IsMPWeaponUnLockPartInInventory = function(self, weaponId, partId)
  if not self:IsMPWeaponSvrUnLockPart(weaponId, partId) then
    return false
  end
  local bExistProp = self:IsExistMPWeaponUnLockPartsInfo(weaponId, partId)
  if not bExistProp then
    return false
  end
  local compPropInfo = self:GetMPWeaponUnLockPartsInfo(weaponId, partId)
  if compPropInfo == nil then
    return false
  end
  if self._mapCompGid2bLegit then
    return self._mapCompGid2bLegit[compPropInfo.gid]
  else
    return false
  end
end

-- Original source @InventoryServer_MP.lua, lines 538-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:IsMPWeaponSvrUnLockPart]
InventoryServer_MP.IsMPWeaponSvrUnLockPart = function(self, weaponId, partId)
  if self._weaponId2SvrUnlockPartsMap[weaponId] then
    return self._weaponId2SvrUnlockPartsMap[weaponId][partId]
  end
  return false
end

-- Original source @InventoryServer_MP.lua, lines 545-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:IsExistMPWeaponUnLockPartsInfo]
InventoryServer_MP.IsExistMPWeaponUnLockPartsInfo = function(self, weaponId, partId)
  if self._weapon2UnLockPartsIsExistMap[weaponId] then
    return self._weapon2UnLockPartsIsExistMap[weaponId][partId]
  end
  return false
end

-- Original source @InventoryServer_MP.lua, lines 553-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPWeaponUnLockPartsInfo]
InventoryServer_MP.GetMPWeaponUnLockPartsInfo = function(self, weaponId, partId)
  local findOrCreateProp
  if self._weapon2UnLockPartsMap[weaponId] then
    findOrCreateProp = self._weapon2UnLockPartsMap[weaponId][partId]
  end
  if findOrCreateProp == nil and self:IsExistMPWeaponUnLockPartsInfo(weaponId, partId) then
    local existPropMapping = self:_GenExistPropMapping()
    findOrCreateProp = self:_CreateOrGetCompPropById(partId, existPropMapping)
    if findOrCreateProp then
      local partsComponentId = tonumber(partId)
      self._weapon2UnLockPartsMap[weaponId][partsComponentId] = findOrCreateProp
    end
  end
  return findOrCreateProp
end

-- Original source @InventoryServer_MP.lua, lines 570-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:IsMPWeaponExtraUnLockPart]
InventoryServer_MP.IsMPWeaponExtraUnLockPart = function(self, weaponId, partId)
  if self._weapon2ExtraUnlockPartsMap[weaponId] then
    return self._weapon2ExtraUnlockPartsMap[weaponId][partId]
  end
  return false
end

-- Original source @InventoryServer_MP.lua, lines 587-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPWeaponSkinIsUnLockPartsInfo]
InventoryServer_MP.GetMPWeaponSkinIsUnLockPartsInfo = function(self, weaponId, skinID, partId)
  if self._weapon2SkinUnlockPartsMap[weaponId] and self._weapon2SkinUnlockPartsMap[weaponId][skinID] then
    return self._weapon2SkinUnlockPartsMap[weaponId][skinID][partId] or false
  end
  return false
end

-- Original source @InventoryServer_MP.lua, lines 595-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPWeaponGlobalUnLockPartsInfo]
InventoryServer_MP.GetMPWeaponGlobalUnLockPartsInfo = function(self, weaponId, partId)
  local bIsUnlock = self:GetIsUnLockMPWeaponGlobalParts(weaponId, partId)
  if not bIsUnlock then
    return nil
  end
  local bExistProp = self:IsExistMPWeaponUnLockPartsInfo(weaponId, partId)
  if not bExistProp then
    return nil
  end
  return self:GetMPWeaponUnLockPartsInfo(weaponId, partId)
end

-- Original source @InventoryServer_MP.lua, lines 608-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetIsUnLockMPWeaponGlobalParts]
InventoryServer_MP.GetIsUnLockMPWeaponGlobalParts = function(self, weaponId, partId)
  if self._weapon2GlobalUnlockPartsMap[weaponId] then
    return self._weapon2GlobalUnlockPartsMap[weaponId][partId]
  end
  return false
end

-- Original source @InventoryServer_MP.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetDefaultWeaponSkins]
InventoryServer_MP.GetDefaultWeaponSkins = function(self)
  return self._weaponDefaultSkins
end

-- Original source @InventoryServer_MP.lua, lines 634-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_OnCSMPDepositChangeNtf]
InventoryServer_MP.OnCSMPDepositChangeNtf = function(self, ntf)
  local change = ntf.mpdeposit_change
  self:ProcessPbMPDataChange(change, EMPChangeReason.MPNtf)
end

-- Original source @InventoryServer_MP.lua, lines 646-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:ProcessPbMPDataChange]
InventoryServer_MP.ProcessPbMPDataChange = function(self, change, eMPChangeReason)
  eMPChangeReason = setdefault(eMPChangeReason, EMPChangeReason.MPNtf)
  self:_InternalProcessPropChanges(change.prop_changes)
  self:_InternalProcessWeaponChanges(change.weapon_changes)
  self:_InternalProcessWeaponUnlockCompChanges(change.weapon_unlocked_comp_changes)
  self:_AddMPWeaponDefautSkins(change.skin_setup_changes)
  self.Events.evtPostMPDataChange:Invoke(change)
  if eMPChangeReason == EMPChangeReason.Assembly then
    self.Events.evtMPDataChangedFromWeaponModify:Invoke()
  end
end

-- Original source @InventoryServer_MP.lua, lines 663-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InternalProcessPropChanges]
InventoryServer_MP.InternalProcessPropChanges = function(self, prop_changes)
  local mpDepositSlot = self:GetSlot(ESlotType.MainContainer, ESlotGroup.MPApply)
  if prop_changes then
    for _, mpPropChange in ipairs(prop_changes) do
      local prop = mpPropChange.prop
      local gid = prop.gid
      if mpPropChange.type == MPPropChangeType.MPPropChangeAdd then
        if bNewSingleBagLogic then
          Server.InventoryServer:OverridePropInfoSkinInfosChecked(prop)
        end
        local item = self:_InternalCreateNewItem(prop, mpDepositSlot)
        local itemId = item and item.id or 0
        logwarning("[ ArmedForce MP AddDeleteTest ]------------------------_InternalProcessPropChanges_MPAdd itemGid:", item.gid, "item:", item, itemId)
        self._mapGid2RawPropInfo[prop.gid] = prop
        self:UpdateMPWeapoLockedInfoMap(prop.id, true)
      elseif mpPropChange.type == MPPropChangeType.MPPropChangeDel then
        self:_InternalProcessPropChanges_MPDelete(gid)
        self._mapGid2RawPropInfo[prop.gid] = nil
        self:UpdateMPWeapoLockedInfoMap(prop.id, false)
      elseif mpPropChange.type == MPPropChangeType.MPPropChangeModify then
        if bNewSingleBagLogic then
          Server.InventoryServer:OverridePropInfoSkinInfosChecked(prop)
        end
        self._mapGid2RawPropInfo[prop.gid] = prop
        local item = self:GetItemByGid(gid, ESlotGroup.MPApply)
        if item then
          item:SetRawPropInfo(prop)
        else
          logwarning(string.format("_OnCSMPDepositChangeNtf item not found, gid = %d", gid))
        end
        self:UpdateMPWeapoLockedInfoMap(prop.id, true)
      end
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 703-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InternalProcessPropChanges_MPDelete]
InventoryServer_MP.InternalProcessPropChanges_MPDelete = function(self, gid)
  local itemGid = gid
  local item = self:GetItemByGid(itemGid, ESlotGroup.MPApply)
  local itemId = item and item.id or 0
  logwarning("[ ArmedForce MP AddDeleteTest ]------------------------_InternalProcessPropChanges_MPDelete itemGid:", itemGid, "item:", item, itemId)
  if item then
    local oldItemSlot = item.InSlot
    local oldLoc = oldItemSlot:GetItemLocation(item)
    if oldItemSlot then
      oldItemSlot:RemoveItemByGID(itemGid, false)
    else
      local mpDepositSlot = self:GetSlot(ESlotType.MainContainer, ESlotGroup.MPApply)
      mpDepositSlot:RemoveItemByGID(gid, false)
    end
    if oldItemSlot:GetSlotGroup() == ESlotGroup.MPApply and WeaponAssemblyTool.IsAssembledWeapon(item.id) then
      if item.itemMainType == EItemType.Receiver then
        self._allRecParts[ESlotGroup.Player][gid] = nil
      elseif item.itemMainType == EItemType.Adapter then
        self._allWeaponParts[ESlotGroup.Player][gid] = nil
      end
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 733-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InternalProcessWeaponChanges]
InventoryServer_MP.InternalProcessWeaponChanges = function(self, weapon_changes)
  if weapon_changes then
    for _, weaponChange in ipairs(weapon_changes) do
      local weaponId = weaponChange.ID
      if self._weapon2SkinUnlockPartsMap[weaponId] == nil then
        self._weapon2SkinUnlockPartsMap[weaponId] = {}
      end
      for _, skinComponent in ipairs(weaponChange.skip_comps) do
        local skinID = skinComponent.skin_id
        if self._weapon2SkinUnlockPartsMap[weaponId][skinID] == nil then
          self._weapon2SkinUnlockPartsMap[weaponId][skinID] = {}
        end
        for _, componentID in ipairs(skinComponent.component_ids) do
          self._weapon2SkinUnlockPartsMap[weaponId][skinID][componentID] = true
        end
      end
      if self._weapon2GlobalUnlockPartsMap[weaponId] == nil then
        self._weapon2GlobalUnlockPartsMap[weaponId] = {}
      end
      for _, partID in ipairs(weaponChange.global_comps) do
        self._weapon2GlobalUnlockPartsMap[weaponId][partID] = true
      end
      local bMPDepositUpdate = false
      if weaponChange.cur_kill_count ~= 0 or weaponChange.star_num ~= 0 then
        for _, item in self:GetItemsIterator(ESlotGroup.MPApply) do
          if tonumber(item.id) == weaponId then
            local weaponFeature = item:GetFeature(EFeatureType.Weapon)
            if weaponFeature then
              weaponFeature:UpdateWeaponStarInfo(weaponChange.star_num, weaponChange.cur_kill_count)
              bMPDepositUpdate = true
            end
          end
        end
      end
      if weaponChange.old_star_num ~= 0 or weaponChange.old_kill_count ~= 0 then
        self._mapWeaponID2OldStarInfo[weaponId] = {
          oldStarNum = weaponChange.old_star_num,
          oldKillCount = weaponChange.old_kill_count
        }
      end
      local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
      logwarning("[Star Killer Debug] UpdateWeaponStarInfo weaponItemID:", weaponId, "star_num:", weaponChange.old_star_num, "->", weaponChange.star_num, "kill_count:", weaponChange.old_kill_count, "->", weaponChange.cur_kill_count, "UpdateWeaponStarInfo curGameFlow:", curGameFlow, "bMPDepositUpdate:", bMPDepositUpdate)
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 788-795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetOldStarNum]
InventoryServer_MP.GetOldStarNum = function(self, weaponId)
  if weaponId == nil then
    logerror("[Star Killer Debug] GetOldStarNum weaponId is nil")
    return 0
  end
  local oldStarInfo = self._mapWeaponID2OldStarInfo[weaponId]
  return oldStarInfo and oldStarInfo.oldStarNum or 0
end

-- Original source @InventoryServer_MP.lua, lines 797-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetOldKillCount]
InventoryServer_MP.GetOldKillCount = function(self, weaponId)
  if weaponId == nil then
    logerror("[Star Killer Debug] GetOldKillCount weaponId is nil")
    return 0
  end
  local oldStarInfo = self._mapWeaponID2OldStarInfo[weaponId]
  return oldStarInfo and oldStarInfo.oldKillCount or 0
end

-- Original source @InventoryServer_MP.lua, lines 806-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:ClearOldWeaponChangeDatas]
InventoryServer_MP.ClearOldWeaponChangeDatas = function(self)
  self._mapWeaponID2OldStarInfo = {}
  logwarning("[Star Killer Debug] InventoryServer:ClearOldWeaponChangeDatas()")
end

-- Original source @InventoryServer_MP.lua, lines 815-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InternalProcessWeaponUnlockCompChanges]
InventoryServer_MP.InternalProcessWeaponUnlockCompChanges = function(self, weaponUnlockedComps)
  if weaponUnlockedComps then
    local existPropMapping = self:_GenExistPropMapping()
    for _, weaponUnlockedComp in ipairs(weaponUnlockedComps) do
      local weaponId = weaponUnlockedComp.weapon_id
      if weaponUnlockedComp.unlocked_comp_ids then
        self._weaponId2SvrUnlockCompList[weaponId] = weaponUnlockedComp.unlocked_comp_ids
        for _, compId in ipairs(weaponUnlockedComp.unlocked_comp_ids) do
          local component = self:_CreateOrGetCompPropById(compId, existPropMapping)
          if component then
            if self._weapon2UnLockPartsMap[weaponId] == nil then
              self._weapon2UnLockPartsMap[weaponId] = {}
            end
            if self._weaponId2SvrUnlockPartsMap[weaponId] == nil then
              self._weaponId2SvrUnlockPartsMap[weaponId] = {}
            end
            if self._weapon2UnLockPartsIsExistMap[weaponId] == nil then
              self._weapon2UnLockPartsIsExistMap[weaponId] = {}
            end
            if self._weapon2ExtraUnlockPartsMap[weaponId] == nil then
              self._weapon2ExtraUnlockPartsMap[weaponId] = {}
            end
            self._weapon2UnLockPartsMap[weaponId][component.id] = component
            self._weapon2UnLockPartsIsExistMap[weaponId][component.id] = true
            self._weaponId2SvrUnlockPartsMap[weaponId][component.id] = true
            self._weapon2ExtraUnlockPartsMap[weaponId][component.id] = true
          end
        end
      else
        self._weaponId2SvrUnlockCompList[weaponId] = {}
      end
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 857-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_InitMPWeaponDefautSkins]
InventoryServer_MP.InitMPWeaponDefautSkins = function(self, defaultSkins)
  self._weaponDefaultSkins = {}
  if defaultSkins then
    for k, v in pairs(defaultSkins) do
      self._weaponDefaultSkins[v.weapon_id] = v
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 867-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:_AddMPWeaponDefautSkins]
InventoryServer_MP.AddMPWeaponDefautSkins = function(self, defaultSkins)
  if defaultSkins then
    for k, v in pairs(defaultSkins) do
      self._weaponDefaultSkins[v.weapon_id] = v
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 880-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:GetMPItemByID]
InventoryServer_MP.GetMPItemByID = function(self, itemID)
  for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply) do
    if item.id == itemID then
      return item
    end
  end
end

-- Original source @InventoryServer_MP.lua, lines 888-934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:DoUseMPTDMArmPropSkinID]
InventoryServer_MP.DoUseMPTDMArmPropSkinID = function(self, armPropItemID, skinID, fCustomCallback)
  local req = pb.CSMPChangeArmedPropSkinReq:New()
  req.armed_prop_id = armPropItemID
  req.skin_id = skinID

  local function fCSMPChangeArmedPropSkinRes(res)
    if res.result == 0 then
      local armed_prop_info = res.armed_prop
      if armed_prop_info then
        local armedPropItem = self:GetMPItemByID(armPropItemID)
        if armedPropItem then
          armedPropItem:SetRawPropInfo(armed_prop_info)
          self._mapGid2RawPropInfo[armed_prop_info.gid] = armed_prop_info
          logwarning("[ArmedPropSkin Debug] ------------------------DoUseMPTDMArmPropSkinID success", armPropItemID, ", skinID: ", skinID)
        else
          logwarning("[ArmedPropSkin Debug] ------------------------DoUseMPTDMArmPropSkinID armedPropItem not found in MPApply", armPropItemID, ", skinID: ", skinID)
        end
      else
        logwarning("[ArmedPropSkin Debug] ------------------------DoUseMPTDMArmPropSkinID armedPropItem or skinID is nil", armPropItemID, skinID)
      end
    else
      logwarning("[ArmedPropSkin Debug] ------------------------DoUseMPTDMArmPropSkinID failed", res.result, ", armPropItemID: ", armPropItemID, ", skinID: ", skinID)
    end
    self.Events.evtArmedPropSkinUpdate:Invoke(armPropItemID)
    local armedPropItem = self:GetMPItemByID(armPropItemID)
    if armedPropItem and armedPropItem.InSlot then
      local targetSlotType = armedPropItem.InSlot.SlotType
      if targetSlotType then
        local slot = Server.InventoryServer:GetSlot(targetSlotType, ESlotGroup.MPApply)
        local equipedItem = slot:GetEquipItem()
        local bHasEquipped = equipedItem and equipedItem.id == armPropItemID
        if bHasEquipped then
          Server.TeamServer:SendChangeEquipNtf()
          self.Events.evtMPEquipedItemsChanged:Invoke()
          logwarning("[ArmedPropSkin Debug] ------------------------DoUseMPTDMArmPropSkinID success", armPropItemID, ", skinID: ", skinID)
        end
      end
    end
    if fCustomCallback then
      fCustomCallback(res)
    end
  end

  req:Request(fCSMPChangeArmedPropSkinRes)
end

-- Original source @InventoryServer_MP.lua, lines 939-973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_MP][string:ResetServerData_MP]
InventoryServer_MP.ResetServerData_MP = function(self)
  local groupId = ESlotGroup.MPApply
  self.Items[groupId] = {}
  self._mapGid2Items[groupId] = {}
  self._allItemSlots[groupId] = {}
  self._allRecParts[groupId] = {}
  self._allWeaponParts[groupId] = {}
  self._mapMPId2FitPosList = {}
  self._mapMPId2FitArmIdList = {}
  self._mapMPId2FitExpertIdList = {}
  self._mapGid2RawPropInfo = {}
  self._weapon2UnLockPartsMap = {}
  self._weapon2UnLockPartsIsExistMap = {}
  self._mapCompGid2bLegit = {}
  self._weaponId2SvrUnlockPartsMap = {}
  self._weapon2ExtraUnlockPartsMap = {}
  self._weaponId2UnLockInfoMap = {}
end

return InventoryServer_MP
