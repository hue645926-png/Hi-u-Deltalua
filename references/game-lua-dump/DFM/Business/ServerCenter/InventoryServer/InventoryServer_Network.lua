-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer
-- Debug sources: @InventoryServer_Network.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer = {}

-- Original source @InventoryServer_Network.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchAllItems_2].<upvalue:log>
InventoryServer.FetchAllItems_2 = function(...)
  loginfo("[InventoryServer]", ...)
end

-- Original source @InventoryServer_Network.lua, lines 35-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:FetchAllItems]
InventoryServer.FetchAllItems = function(self)
  local fetchReason = EGetPropInvokeEvent.Login
  if ItemOperaTool.bInSettlement then
    if Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_SOLChallenge then
      self._hasFetchSOLChallengeItems = true
    else
      self._hasFetchSOLChallengeItems = false
    end
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() and not ItemOperaTool.bInSettlement and not ItemOperaTool.bIsInCollectionRoom then
    return
  end
  self:_FetchAllItems_1(fetchReason)
end

-- Original source @InventoryServer_Network.lua, lines 56-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchAllItems_Start]
InventoryServer.FetchAllItems_Start = function(self)
  log("_FetchAllItems_Start")
  self:ProcessSkinDependsCSReq(InventoryServerSkinCSQueue.IDs.CSDepositGetProps)
  self.fetchCount = 0
  self.fetchTarget = 2
  self.Items[ESlotGroup.Player] = {}
  self._mapGid2Items[ESlotGroup.Player] = {}
  self._allRecParts[ESlotGroup.Player] = {}
  self._allWeaponParts[ESlotGroup.Player] = {}
  self._allDisabledParts = {}
  self.KeyMapping = {}
  local extMappingToClean = ItemOperaTool.CheckRunSolChallengeMode() and self._extMapping or self._extMapping
  for extSlotType, slotType in pairs(extMappingToClean) do
    local itemSlot = self:GetSlot(slotType)
    local extSlot = self:GetSlot(extSlotType)
    if itemSlot then
      itemSlot:ResetSpaceStructure()
      itemSlot:ClearItems()
    end
    if extSlot then
      extSlot:ResetSpaceStructure()
      extSlot:ClearItems()
    end
  end
  if ItemOperaTool.CheckRunSolChallengeMode() then
    self._extMapping = {}
  else
    self._extMapping = {}
  end
  for _, slotType in pairs(EActualSlotType) do
    local itemSlot = self:GetSlot(slotType)
    if itemSlot then
      itemSlot:ResetSpaceStructure()
      itemSlot:ClearItems()
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 103-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchAllItems_Start2]
InventoryServer.FetchAllItems_Start2 = function(self)
  local extMappingToClean = ItemOperaTool.CheckRunSolChallengeMode() and self._extMapping or self._extMapping
  for extSlotType, slotType in pairs(extMappingToClean) do
    local itemSlot = self:GetSlot(slotType)
    local extSlot = self:GetSlot(extSlotType)
    if itemSlot then
      itemSlot:ResetSpaceStructure()
      itemSlot:ClearItems()
    end
    if extSlot then
      extSlot:ResetSpaceStructure()
      extSlot:ClearItems()
    end
  end
  local curGroupId = ItemOperaTool.CheckRunSolChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  local curGroup = self._allItemSlots[curGroupId]
  if curGroup then
    for slotType, _ in pairs(curGroup) do
      if slotType > ESlotType.ExtensionStart and slotType < ESlotType.ExtensionEnd then
        curGroup[slotType] = nil
      end
    end
  end
  if ItemOperaTool.CheckRunSolChallengeMode() then
    self._extMapping = {}
  else
    self._extMapping = {}
  end
end

-- Original source @InventoryServer_Network.lua, lines 141-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchAllItems_1]
InventoryServer.FetchAllItems_1 = function(self, fetchReason)
  log("_FetchAllItems_1", fetchReason)
  self:_FetchAllItems_Start()

  local function fOnCSDepositGetPropsRes(res)
    log("_FetchAllItems_1 Res")
    if res.result ~= 0 then
      local tips = string.format(ServerTipCode.PullInvDataFailedErrCode, res.result)
      LuaGlobalEvents.evtServerShowTip:Invoke(tips)
      return
    end
    self:_FetchAllItems_Start()
    if ItemOperaTool.CheckRunSolChallengeMode() then
      self._rollExtOrder = res.extension_pos_order
    else
      self._extOrder = res.extension_pos_order
    end
    local gridPages = res.grid_pages
    local equippedProps = res.equiped_props
    local meleeWeapons = res.melee_weapons
    local permissions = res.safe_and_card_pack_permission
    self.unLockSepSlots = res.unlock_special_item_slots
    if ItemOperaTool.CheckRunSolChallengeMode() then
      self.maxExtendSlotNum = res.upperlimit_extension_num
      self.usedExtendSlotNum = res.cur_extension_num
      self.curMaxExtSlotNum = res.max_extension_num
      self.availableExtendSlotNum = res.max_extension_num - res.cur_extension_num
      self.lockExtendSlotNum = self.maxExtendSlotNum - self.usedExtendSlotNum - self.availableExtendSlotNum
    else
      self.maxExtendSlotNum = res.upperlimit_extension_num
      self.usedExtendSlotNum = res.cur_extension_num
      self.curMaxExtSlotNum = res.max_extension_num
      self.availableExtendSlotNum = res.max_extension_num - res.cur_extension_num
      self.lockExtendSlotNum = self.maxExtendSlotNum - self.usedExtendSlotNum - self.availableExtendSlotNum
    end
    local newReissueRoomId = res.notify_reissue_latest_roomid
    log("_FetchAllItems_1", newReissueRoomId)
    if 0 < newReissueRoomId then
      local lastReissueRoomId = Facade.ConfigManager:GetUserInt("LAST_REISSUE_ROOM_ID", 0)
      log(string.format("_FetchAllItems_1 Res reissue trigger lastRoomId=%d newRoomId=%d", lastReissueRoomId, newReissueRoomId))
      if newReissueRoomId ~= lastReissueRoomId then
        Facade.ConfigManager:SetUserInt("LAST_REISSUE_ROOM_ID", newReissueRoomId)
        self:SetNotifyReissue()
      end
    else
      self.bNotifyReissue = false
    end
    self:_ProcessUpdateWeaponSkinSetups(res.weapon_skin_setup, true)
    self:_InitSortConfig(res.sort_config)
    self:_LocalSetAutoSort(res.auto_sort)
    self.cachedEquipProps = {}
    self:_FetchServerProcessEquipProps(equippedProps)
    self:_FetchServerProcessGridProps(gridPages)
    self:_FetchServerProcessMeleeWeapons(meleeWeapons)
    self:_FetchServerProcessSafeBoxAndKeyChain(permissions)
    self:_FetchServerProcessCurrencyNum(res.currency, res.currency_limit)
    self.Events.evtRecoveryAmountUpdate:Invoke(res.recovery_amount)
    self:_FetchAllItems_MarkStepFinish()
    self:_FetchAllItems_2(fetchReason)
  end

  local req = ItemOperaTool.CheckRunSolChallengeMode() and pb.CSRollDepositGetPropsReq:New() or pb.CSDepositGetPropsReq:New()
  req.invoke_event = fetchReason
  req:Request(fOnCSDepositGetPropsRes, {bEnableHighFrequency = true})
end

-- Original source @InventoryServer_Network.lua, lines 226-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchAllItems_2]
InventoryServer.FetchAllItems_2__L226_254 = function(self, fetchReason)
  log("_FetchAllItems_2")

  local function fOnCSDepositGetExtensionPropsRes(res)
    log("_FetchAllItems_2 Res")
    if res.result ~= 0 then
      local tips = string.format(ServerTipCode.PullInvDataFailedErrCode, res.result)
      LuaGlobalEvents.evtServerShowTip:Invoke(tips)
      return
    end
    self:_FetchAllItems_Start2()
    self:_FetchFakeVipExtensionProps()
    self:_FetchServerProcessEquipProps(res.extension_slots)
    self:_FetchServerProcessGridProps(res.in_extension_pages)
    self:_FetchAllItems_MarkStepFinish()
    self:FetchRapairTypeInfo()
  end

  local req = ItemOperaTool.CheckRunSolChallengeMode() and pb.CSRollDepositGetExtensionPropsReq:New() or pb.CSDepositGetExtensionPropsReq:New()
  req.invoke_event = fetchReason
  req:Request(fOnCSDepositGetExtensionPropsRes, {bEnableHighFrequency = true})
end

-- Original source @InventoryServer_Network.lua, lines 256-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchAllItems_MarkStepFinish]
InventoryServer.FetchAllItems_MarkStepFinish = function(self)
  self.fetchCount = self.fetchCount + 1
  if self.fetchCount >= self.fetchTarget then
    self:_FetchAllItems_Finished()
  end
end

-- Original source @InventoryServer_Network.lua, lines 263-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:FetchRapairTypeInfo]
InventoryServer.FetchRapairTypeInfo = function(self)
  local function fOnUnlockRepair(res)
    if res.result == 0 and res.params and 0 < #res.params then
      for index, params in pairs(res.params) do
        if params.unlock_id == SystemUnlockID.SU_DepositRepair then
          self._bUnlockIntermediateRepair = true
        end
      end
    end
  end

  local req = pb.CSSafehouseFuncIsUnlockReq:New()
  req.unlock_id = SystemUnlockID.SU_DepositRepair
  req:Request(fOnUnlockRepair)
end

-- Original source @InventoryServer_Network.lua, lines 281-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchAllItems_Finished]
InventoryServer.FetchAllItems_Finished = function(self)
  log("_FetchAllItems_Finished")
  self.Events.evtInventoryFetchFinished:Invoke()
  self:CalculateAllCarryItemsWeight(ESlotGroup.Player)
  self:ProcessSkinDependsCSRes(InventoryServerSkinCSQueue.IDs.CSDepositGetProps)
end

-- Original source @InventoryServer_Network.lua, lines 291-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchServerProcessEquipProps]
InventoryServer.FetchServerProcessEquipProps = function(self, equipProps, bCacheEquipProps)
  bCacheEquipProps = setdefault(bCacheEquipProps, true)
  table.sort(equipProps, function(a, b)
    return a.position < b.position
  end)
  for i, equipPos in pairs(equipProps) do
    local itemSlot = self:GetSlot(equipPos.position)
    if itemSlot ~= nil then
      if ItemOperaTool.bInSettlement and bCacheEquipProps and itemSlot:GetSlotGroup() == ESlotGroup.Player and table.contains(SOLPlayerSlotTypes, equipPos.position) then
        table.insert(self.cachedEquipProps, equipPos)
      end
      local position = equipPos.position
      local equipmentId = equipPos.src_prop_id
      if equipmentId and 0 < equipmentId then
        if 0 < equipmentId then
          local spaceData = ItemBaseTool.GetSpaceDataByEquipmentId(equipmentId)
          if spaceData then
            itemSlot:InitMultiSpaceStructureByGrids(spaceData)
          else
            itemSlot:InitSpaceStructureByPb(equipPos.grid_space)
          end
        else
          itemSlot:InitSpaceStructureByPb(equipPos.grid_space)
        end
      elseif position == ESlotType.Pocket then
        itemSlot:InitMultiSpaceStructureByGrids(ItemBaseTool.GetPocketSpaceData())
      else
        itemSlot:InitSpaceStructureByPb(equipPos.grid_space)
      end
      for j, prop in pairs(equipPos.load_props) do
        if itemSlot:IsExtendSlot() then
          itemSlot:ClearItems()
        end
        local newItem = self:_InternalCreateNewItem(prop, itemSlot)
        if newItem then
          self:_PreloadItemIcon(newItem)
        else
          logerror("[FetchAllItems] \t Not found prop (id =", prop.id, ", position =", equipPos.position, "), create Item failed !")
        end
      end
      if itemSlot:IsExtendSlot() and itemSlot:GetEquipItem() then
        local depositId = ItemHelperTool.GetDepositIdByExtId(position)
        local extMapping = self:_GetCurrentExtMapping()
        extMapping[position] = depositId
      end
    end
  end
  self:_SortExtensionBox()
end

-- Original source @InventoryServer_Network.lua, lines 350-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_SortExtensionBox]
InventoryServer.SortExtensionBox = function(self)
  local extOrderNum = 0
  local extMappingNum = 0
  local extOrder = self:GetExtOrder()
  for _, _ in pairs(extOrder) do
    extOrderNum = extOrderNum + 1
  end
  local extMapping = self:_GetCurrentExtMapping()
  for _, _ in pairs(extMapping) do
    extMappingNum = extMappingNum + 1
  end
  if extOrderNum ~= extMappingNum and 0 < extMappingNum then
    loginfo("extOrder need rebuild")
    local idx = 1
    for position, value in pairs(extMapping) do
      extOrder[idx] = position
      idx = idx + 1
    end
    Server.InventoryServer:DoChangeSortConfig()
  else
    loginfo("extOrder no need rebuild")
  end
end

-- Original source @InventoryServer_Network.lua, lines 375-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchServerProcessMeleeWeapons]
InventoryServer.FetchServerProcessMeleeWeapons = function(self, meleeWeapons)
  self._meleeWeapons = {}
  for i, meleeWeaponProp in pairs(meleeWeapons) do
    if ItemHelperTool.GetMainTypeById(meleeWeaponProp.id) == EItemType.Receiver then
      local newItem = ItemBase:New(meleeWeaponProp.id, meleeWeaponProp.num, meleeWeaponProp.gid)
      newItem:SetRawPropInfo(meleeWeaponProp)
      declare_if_nil(self._meleeWeapons, meleeWeaponProp.id, {})
      table.insert(self._meleeWeapons[meleeWeaponProp.id], newItem)
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 387-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchServerProcessSafeBoxAndKeyChain]
InventoryServer.FetchServerProcessSafeBoxAndKeyChain = function(self, permissions)
  self._permissionItems = {}
  for i, permissionsProp in pairs(permissions) do
    local newItem = ItemBase:New(permissionsProp.id)
    newItem:SetRawPropInfo(permissionsProp)
    table.insert(self._permissionItems, newItem)
    loginfo("[FetchPermissionItems] PermissionsMember: ", permissionsProp.id, " expiredTime:" .. permissionsProp.expire_timestamp)
  end
end

-- Original source @InventoryServer_Network.lua, lines 397-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_RefreshRedPackPlayerNickName]
InventoryServer.RefreshRedPackPlayerNickName = function(self, propInfos)
  for i, propInfo in pairs(propInfos) do
    local item = self:GetItemByGid(propInfo.gid)
    if item then
      item:SetRawPropInfo(propInfo)
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 407-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_ProcessMeleeWeaponItemChange]
InventoryServer.ProcessMeleeWeaponItemChange = function(self, propChange)
  local propInfo = propChange.prop
  local item = ItemBase:New(propInfo.id, propInfo.num, propInfo.gid)
  item:SetRawPropInfo(propInfo)
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsMeleeWeapon() then
    if propChange.change_type == PropChangeType.Add then
      logerror("InventoryServer:_ProcessMeleeWeaponItemChange 近战武器 【添加】", item.name)
      if not self._meleeWeapons then
        self._meleeWeapons = {}
      end
      if not self._meleeWeapons[item.id] then
        declare_if_nil(self._meleeWeapons, item.id, {})
        table.insert(self._meleeWeapons[item.id], item)
      end
    elseif propChange.change_type == PropChangeType.Del then
      logerror("InventoryServer:_ProcessMeleeWeaponItemChange 近战武器 【移除】", item.name)
      if self._meleeWeapons[item.id] then
        self._meleeWeapons[item.id] = nil
      end
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 431-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSOLMeleeWeaponItemsIterator]
InventoryServer.GetSOLMeleeWeaponItemsIterator = function(self)
  local meleeWeapons = self._meleeWeapons or {}
  local totalIndex = 0
  local keys = {}
  for id, itemsOfId in pairs(meleeWeapons) do
    table.insert(keys, id)
  end
  local length = #keys
  local mainIndex = 0
  local subIndex = 0
  local subLength = 0
  return function()
    subIndex = subIndex + 1
    if subIndex > subLength then
      subIndex = 1
      subLength = 0
      mainIndex = mainIndex + 1
    end
    if mainIndex <= length then
      local itemsOfId = meleeWeapons[keys[mainIndex]]
      subLength = #itemsOfId
      if subIndex <= subLength then
        totalIndex = totalIndex + 1
        return totalIndex, itemsOfId[subIndex]
      end
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 466-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchServerProcessGridProps]
InventoryServer.FetchServerProcessGridProps = function(self, gridProps)
  for i, propGrid in ipairs(gridProps) do
    local position = propGrid.grid_page_id
    local itemSlot = self:GetSlot(position)
    itemSlot:InitSingleSpaceStructure(propGrid.grid_length, propGrid.grid_width)
    itemSlot:SetLabel(propGrid.tag)
    if itemSlot.SlotType > ESlotType.MainContainer and itemSlot.SlotType < ESlotType.ContainerEnd then
      local refExtId = self:GetExtIdByDepositId(itemSlot.SlotType)
      local refExtSlot = self:GetSlot(refExtId)
      self:UpdateDepositConfigByExtSlot(refExtSlot)
    end
    local i = 0
    for j, prop in pairs(propGrid.props) do
      local targetSlot = self:GetSlot(position)
      local newItem = self:_InternalCreateNewItem(prop, targetSlot)
      if newItem then
        self:_PreloadItemIcon(newItem)
      else
        logerror("[FetchAllItems] \t Not found prop (id =", prop.id, ", pageid =", propGrid.grid_page_id, "), create Item failed !")
      end
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 497-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_FetchFakeVipExtensionProps]
InventoryServer.FetchFakeVipExtensionProps = function(self)
  local vipExtID = 20090050001
  local vipExtItem = ItemBase:New(vipExtID)
  local position = ESlotType.ExtensionVIP
  local targetSlot = self:GetSlot(position)
  vipExtItem:AddToSlot(targetSlot, false)
  self:UpdateDepositConfigByExtSlot(targetSlot)
  local vipContainerSlot = self:GetSlot(ESlotType.VipDepositContainer)
  local ExtensionDesc = ItemConfigTool.GetExtentionBoxDescRowById(vipExtID)
  if ExtensionDesc then
    vipContainerSlot:InitSingleSpaceStructure(ExtensionDesc.GainPosLength, ExtensionDesc.GainPosWidth)
  else
    vipContainerSlot:InitSingleSpaceStructure(9, 12)
  end
end

-- Original source @InventoryServer_Network.lua, lines 517-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CSDepositBuySafeAndCardPackPermReq]
InventoryServer.CSDepositBuySafeAndCardPackPermReq = function(self, item)
  local req = pb.CSDepositBuySafeAndCardPackPermReq:New()
  req.perm_propID = item.id

  local function fOnCSDepositBuySafeAndCardPackPermRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RenewalSuccess)
      Timer.DelayCall(0.1, function()
        self.Events.evtRenewalSuccess:Invoke()
      end)
    end
  end

  req:Request(fOnCSDepositBuySafeAndCardPackPermRes)
end

-- Original source @InventoryServer_Network.lua, lines 535-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ApplyCachedEquipProps]
InventoryServer.ApplyCachedEquipProps = function(self)
  loginfo("InventoryServer:ApplyCachedEquipProps", #self.cachedEquipProps)
  for _, slotType in ipairs(SOLPlayerSlotTypes) do
    local itemSlot = Server.InventoryServer:GetSlot(slotType)
    if itemSlot then
      itemSlot:ResetSlot()
    end
  end
  self:_FetchServerProcessEquipProps(self.cachedEquipProps, false)
end

-- Original source @InventoryServer_Network.lua, lines 551-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessExtItemMoveCmd]
InventoryServer.ProcessExtItemMoveCmd = function(self, moveCmd)
  local req = pb.CSDepositOperateExtensionBoxReq:New()
  req.prop_id = moveCmd.item.id
  req.prop_gid = moveCmd.item.gid
  req.src_pos = moveCmd.originLoc.ItemSlot.SlotType
  local targetSlot = moveCmd.targetLoc.ItemSlot
  req.dest_pos = targetSlot.SlotType
  if targetSlot:IsExtendSlot() then
    req.operation = ExtensionOpType.OpreateEquip
  else
    req.operation = ExtensionOpType.OpreateUninstall
  end

  local function fCallBack(res)
    if res.result == 0 then
      for _, change in ipairs(res.changes.prop_changes) do
        local target = change.dest.pos
        if target > ESlotType.ExtensionStart and target < ESlotType.ExtensionEnd then
          local id = change.prop.id
          local config = ItemConfigTool.GetItemConfigById(id)
          local tip = string.format(ServerTipCode.EquipExtItemSuccess, config.name)
          LuaGlobalEvents.evtServerShowTip:Invoke(tip)
        end
      end
      if ItemOperaTool.CheckRunSolChallengeMode() then
        self._rollExtOrder = res.extension_pos_order
      else
        self._extOrder = res.extension_pos_order
      end
    end
    self.Events.evtExtensionBoxRes:Invoke(res)
  end

  req:Request(fCallBack, {bShowErrTip = false})
  return true
end

-- Original source @InventoryServer_Network.lua, lines 603-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessClearCarryOutTempProps]
InventoryServer.ProcessClearCarryOutTempProps = function(self)
  local req = pb.CSDepositClearCarryOutTempPropsReq:New()

  local function fCallBack(res)
    if res.result == 0 then
      loginfo("ProcessClearCarryOutTempPropsRes：", res.changes)
    end
  end

  req:Request(fCallBack)
end

-- Original source @InventoryServer_Network.lua, lines 616-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessItemMoveCmd]
InventoryServer.ProcessItemMoveCmd = function(self, moveCmd)
  local cmd = {}
  cmd.sourceCmd = moveCmd
  cmd.prop_id = moveCmd.item.id
  cmd.prop_gid = moveCmd.item.instanceId
  if moveCmd.item.rawPropInfo and moveCmd.item.rawPropInfo.loc and moveCmd.item.rawPropInfo.loc.pos == eEquipPosition.CarryOutPropsPos then
    cmd.src_pos = eEquipPosition.CarryOutPropsPos
  else
    cmd.src_pos = moveCmd.originLoc.ItemSlot.SlotType
  end
  cmd.target_pos = moveCmd.targetLoc.ItemSlot.SlotType
  if not moveCmd.targetLoc:IsAnywhere() then
    cmd.spec_loc = moveCmd.targetLoc:ToPbLocation()
  end
  cmd.num = moveCmd.moveNum
  if moveCmd.moveParams.bAutoMerge ~= nil then
    cmd.disable_auto_merge = not moveCmd.moveParams.bAutoMerge
  else
    cmd.disable_auto_merge = true
  end
  if moveCmd.moveParams.bSendDrugToChesthang ~= nil then
    cmd.send_drug_to_chesthang = moveCmd.moveParams.bSendDrugToChesthang
  else
    cmd.send_drug_to_chesthang = false
  end
  if Server.InventoryServer:GetAutoSort() and cmd.spec_loc then
    cmd.spec_loc.space_id = 0
    if cmd.src_pos == cmd.target_pos then
      return false
    end
  end
  local targetItemsNum = #moveCmd.targetItems
  if 0 < targetItemsNum and not moveCmd.moveParams.ignoreLocationUsed then
    if targetItemsNum == 1 then
      local targetItem = moveCmd.targetItems[1]
      cmd.target_prop_id = targetItem.id
      cmd.target_prop_gid = targetItem.instanceId
    else
      local ids = {}
      local gids = {}
      for _, targetItem in ipairs(moveCmd.targetItems) do
        table.insert(ids, targetItem.id)
        table.insert(gids, targetItem.gid)
      end
      cmd.multi_target_prop_ids = ids
      cmd.multi_target_prop_gids = gids
    end
  end
  Server.InventoryServer:AddItemMoveCmd(cmd)
  if moveCmd:ProcessLocally(true) then
    local function fPrebehaveCallback(res)
      if res.result ~= 0 then
        log("Prebehave result different from server, revert!")
        
        if UE_BUILD_DEVELOPMENT == 1 then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MovePreBehaveFailed)
        end
        moveCmd:RevertLocalProcess(true, true)
      end
    end
    
    Server.InventoryServer:SyncInventoryChanged(fPrebehaveCallback)
  end
  return true
end

-- Original source @InventoryServer_Network.lua, lines 693-721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessItemMoveCmdByFrontendIgnoresChecks]
InventoryServer.ProcessItemMoveCmdByFrontendIgnoresChecks = function(self, moveCmd)
  local cmd = {}
  cmd.prop_id = moveCmd.item.id
  cmd.prop_gid = moveCmd.item.instanceId
  cmd.src_pos = moveCmd.originLoc.ItemSlot.SlotType
  cmd.target_pos = moveCmd.targetLoc.ItemSlot.SlotType
  cmd.spec_loc = moveCmd.targetLoc:ToPbLocation()
  cmd.num = moveCmd.moveNum
  if moveCmd.moveParams.bAutoMerge ~= nil then
    cmd.disable_auto_merge = not moveCmd.moveParams.bAutoMerge
  else
    cmd.disable_auto_merge = true
  end
  if Server.InventoryServer:GetAutoSort() then
    cmd.spec_loc.space_id = 0
    if cmd.src_pos == cmd.target_pos then
      return false
    end
  end
  Server.InventoryServer:AddItemMoveCmd(cmd)
  return true
end

-- Original source @InventoryServer_Network.lua, lines 737-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessMeleeWeaponItemMoveCmd]
InventoryServer.ProcessMeleeWeaponItemMoveCmd = function(self, moveCmd)
  Server.InventoryServer:AddItemMoveCmd(moveCmd)
  return true
end

-- Original source @InventoryServer_Network.lua, lines 743-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:AddItemMoveCmd]
InventoryServer.AddItemMoveCmd = function(self, cmd)
  local duplicateCmds = {}
  for _, bufferCmd in ipairs(self._itemMoveCmdBuffer) do
    if bufferCmd.prop_gid == cmd.prop_gid and bufferCmd.target_pos == cmd.target_pos then
      duplicateCmds[bufferCmd] = true
    end
  end
  table.removeByFunc(self._itemMoveCmdBuffer, function(cmd)
    return duplicateCmds[cmd] == true
  end)
  table.insert(self._itemMoveCmdBuffer, cmd)
end

-- Original source @InventoryServer_Network.lua, lines 760-762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:AddItemMoveCmdByLocally]
InventoryServer.AddItemMoveCmdByLocally = function(self, cmd)
  table.insert(self._itemMoveCmdBuffer, cmd)
end

-- Original source @InventoryServer_Network.lua, lines 764-766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ClearSyncCmd]
InventoryServer.ClearSyncCmd = function(self)
  self._itemMoveCmdBuffer = {}
end

-- Original source @InventoryServer_Network.lua, lines 768-785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSyncReq]
InventoryServer.GetSyncReq = function(self)
  local req
  if ItemOperaTool.CheckRunSolChallengeMode() then
    req = pb.CSRollDepositEquipPropReq:New()
  else
    req = pb.CSDepositEquipPropReq:New()
  end
  req.allow_partly = false
  req.using_scav = self.bScav
  req.cmds = {}
  for _, cmd in ipairs(self._itemMoveCmdBuffer) do
    table.insert(req.cmds, cmd)
  end
  return req
end

-- Original source @InventoryServer_Network.lua, lines 787-789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:TickSyncItemMove]
InventoryServer.TickSyncItemMove = function(self, delta)
  self:SyncInventoryChanged()
end

-- Original source @InventoryServer_Network.lua, lines 795-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:SyncInventoryChanged]
InventoryServer.SyncInventoryChanged = function(self, fRequestCallBack, extraParams)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return
  end
  if table.isempty(self._itemMoveCmdBuffer) then
    return
  end
  extraParams = setdefault(extraParams, {})
  local req = self:GetSyncReq()
  req.allow_partly = setdefault(extraParams.allow_partly, false)
  req.is_transfer_all = setdefault(extraParams.is_transfer_all, false)
  req.outfit_ammo_to_bag = setdefault(extraParams.outfit_ammo_to_bag, false)
  self:ClearSyncCmd()

  local function fCallBack(res)
    self:_PreprocessCSDepositEquipRes(res)
    self:_ProcessInvErrorCode(res)
    self:_OnCSDepositEquipPropRes(res, req)
    if fRequestCallBack then
      fRequestCallBack(res, req)
    end
  end

  req:Request(fCallBack, {bShowErrTip = false, bEnableHighFrequency = true})
  return true
end

-- Original source @InventoryServer_Network.lua, lines 836-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_ProcessInvErrorCode]
InventoryServer.ProcessInvErrorCode = function(self, res)
  if res.result ~= 0 then
    if res.result == Err.DepositGuidePropInvalidMove then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.DepositGuidePropInvalidMove)
    elseif res.result == Err.DepositSpaceNotEnough then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TransferFailedInsufficientSpace)
    elseif res.result == Err.DepositSwapPropFialed and res and res.cmds and (res.cmds[1].target_pos == ESlotType.SafeBox or res.cmds[1].target_pos == ESlotType.Bag) then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ReplacePermissionItemFailed)
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 849-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_PreprocessCSDepositEquipRes]
InventoryServer.PreprocessCSDepositEquipRes = function(self, res)
  local header = res._header
  if res.result ~= 0 and res.cmds then
    local firstItemGid = res.cmds[1].prop_gid
    local firstItem = self:GetItemByGid(firstItemGid)
    if firstItem then
      self.Events.evtItemMoveFail:Invoke(firstItem)
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 864-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_OnCSDepositEquipPropRes]
InventoryServer.OnCSDepositEquipPropRes = function(self, res, req)
  if res.result == 0 then
    if ItemOperaTool.CheckRunSolChallengeMode() then
      self._rollExtOrder = res.extension_pos_order
    else
      self._extOrder = res.extension_pos_order
    end
    local bHasPrebehaved = false
    for _, cmd in ipairs(req.cmds) do
      if cmd.sourceCmd and cmd.sourceCmd.bPrebehave then
        bHasPrebehaved = true
        break
      end
    end
    self:ProcessPbDataChange(res.deposit_change, true, bHasPrebehaved)
  end
end

-- Original source @InventoryServer_Network.lua, lines 886-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_OnCSDepositChangeNtf]
InventoryServer.OnCSDepositChangeNtf = function(self, ntf)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return
  end
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return
  end
  self._extOrder = ntf.extension_pos_order
  if #ntf.safe_and_card_pack > 0 then
    self:_FetchServerProcessSafeBoxAndKeyChain(ntf.safe_and_card_pack)
  end
  if 0 < #ntf.fix_dirty_nick_items then
    self:_RefreshRedPackPlayerNickName(ntf.fix_dirty_nick_items)
  end
  self:ProcessPbDataChange(ntf.deposit_change, true)
  local POKER_ID_MIN = 15209500001
  local POKER_ID_MAX = 15209500054
  local bPokerChanged = false
  if ntf.deposit_change and ntf.deposit_change.prop_changes then
    for _, propChange in ipairs(ntf.deposit_change.prop_changes) do
      if propChange and propChange.id and POKER_ID_MIN <= propChange.id and POKER_ID_MAX >= propChange.id then
        bPokerChanged = true
        break
      end
    end
  end
  if bPokerChanged then
    loginfo("[AhsarahCard Poker] CSDepositChangeNtf 检测到扑克牌变更, 触发 evtPokerListChanged")
    self.Events.evtPokerListChanged:Invoke()
  end
  Server.CollectionRoomServer:UpdateWeaponRackSkinsAndPendant(ntf.weapon_rack_slots)
end

-- Original source @InventoryServer_Network.lua, lines 930-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_OnCSRollDepositChangeNtf]
InventoryServer.OnCSRollDepositChangeNtf = function(self, ntf)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return
  end
  if not ItemOperaTool.CheckRunSolChallengeMode() then
    return
  end
  self._rollExtOrder = ntf.extension_pos_order
  if #ntf.safe_and_card_pack > 0 then
    self:_FetchServerProcessSafeBoxAndKeyChain(ntf.safe_and_card_pack)
  end
  self:ProcessPbDataChange(ntf.deposit_change, true)
end

-- Original source @InventoryServer_Network.lua, lines 948-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_OnCSMeleeUnlockChangeNtf]
InventoryServer.OnCSMeleeUnlockChangeNtf = function(self, ntf)
  local dataChange = ntf.deposit_change
  for i, propChange in ipairs(dataChange.prop_changes) do
    self:_ProcessMeleeWeaponItemChange(propChange)
  end
  self.Events.evtPostSOLMeleeDataChange:Invoke()
end

-- Original source @InventoryServer_Network.lua, lines 957-971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPbDataChangeByRes]
InventoryServer.ProcessPbDataChangeByRes = function(self, res, bUpdateData)
  if res.result == 0 then
    self:ProcessPbDataChange(res.changes, true, nil, bUpdateData)
  elseif res.result ~= 0 and res.result ~= Err.WassNoChange then
    local text = ServerTipCode.AssemblyFailed
    if res.errmsg then
      text = text .. res.errmsg
    end
    LuaGlobalEvents.evtServerShowTip:Invoke(text)
  end
end

-- Original source @InventoryServer_Network.lua, lines 974-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:AdapterStyleUpdateFromAssemble]
InventoryServer.AdapterStyleUpdateFromAssemble = function(self, res)
  if res.result == 0 then
    self:ProcessPbDataChange(res.changes, true)
  end
end

-- Original source @InventoryServer_Network.lua, lines 1001-1229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPbDataChange]
InventoryServer.ProcessPbDataChange = function(self, dataChange, bRefreshView, bHasPrebehaved, bUpdateData)
  bRefreshView = setdefault(bRefreshView, true)
  bHasPrebehaved = setdefault(bHasPrebehaved, false)
  bUpdateData = setdefault(bUpdateData, true)
  local cacheItemsInfo = {}
  local cacheCapacity = {}
  local cacheTotalCapacity = {}
  for _, slotType in ipairs(AllContainerSlots) do
    local slot = self:GetSlot(slotType)
    cacheCapacity[slotType] = slot:GetUsedCapacity()
    cacheTotalCapacity[slotType] = slot:GetTotalCapacity()
  end
  if bUpdateData then
    if ItemOperaTool.CheckRunSolChallengeMode() then
      self.maxExtendSlotNum = dataChange.upperlimit_extension_num >= 0 and dataChange.upperlimit_extension_num or self.maxExtendSlotNum
      self.usedExtendSlotNum = 0 <= dataChange.cur_extension_num and dataChange.cur_extension_num or self.usedExtendSlotNum
      self.curMaxExtSlotNum = 0 <= dataChange.max_extension_num and dataChange.max_extension_num or self.curMaxExtSlotNum
      self.availableExtendSlotNum = self.curMaxExtSlotNum - self.usedExtendSlotNum
      self.lockExtendSlotNum = self.maxExtendSlotNum - self.usedExtendSlotNum - self.availableExtendSlotNum
    else
      self.maxExtendSlotNum = dataChange.upperlimit_extension_num >= 0 and dataChange.upperlimit_extension_num or self.maxExtendSlotNum
      self.usedExtendSlotNum = 0 <= dataChange.cur_extension_num and dataChange.cur_extension_num or self.usedExtendSlotNum
      self.curMaxExtSlotNum = 0 <= dataChange.max_extension_num and dataChange.max_extension_num or self.curMaxExtSlotNum
      self.availableExtendSlotNum = self.curMaxExtSlotNum - self.usedExtendSlotNum
      self.lockExtendSlotNum = self.maxExtendSlotNum - self.usedExtendSlotNum - self.availableExtendSlotNum
    end
  end
  self:_ProcessUpdateWeaponSkinSetups(dataChange.weapon_skin_setup, false)
  for _, posChange in ipairs(dataChange.pos_changes) do
    self:ProcessPbPosChange(posChange)
  end
  local tmp = {}
  local indexToMove = {}
  for i, propChange in ipairs(dataChange.prop_changes) do
    local gid = propChange.prop.gid
    local duplicateChange = tmp[gid]
    if not duplicateChange then
      tmp[gid] = propChange
    elseif propChange.change_type == PropChangeType.Move then
      duplicateChange.dest = propChange.dest
      indexToMove[i] = true
      if duplicateChange.change_type == PropChangeType.Modify then
        duplicateChange.change_type = PropChangeType.ModifyWithMove
      end
    elseif propChange.change_type == PropChangeType.Modify then
      duplicateChange.prop = propChange.prop
      indexToMove[i] = true
      if duplicateChange.change_type == PropChangeType.Move then
        duplicateChange.change_type = PropChangeType.ModifyWithMove
      end
    elseif propChange.change_type == PropChangeType.Del then
      duplicateChange.change_type = PropChangeType.Del
      indexToMove[i] = true
    end
  end
  for i = #dataChange.prop_changes, 1, -1 do
    if indexToMove[i] then
      table.remove(dataChange.prop_changes, i)
    end
  end
  if bHasPrebehaved then
    for i, propChange in ipairs(dataChange.prop_changes) do
      local item = self:GetItemByGid(propChange.prop.gid)
      local slot = item and item.InSlot
      if not slot then
        log("item or slot is no exit")
        break
      end
      local loc = slot:GetItemLocation(item)
      local serverLoc = ItemLocation:NewIns()
      local serverSlot = Server.InventoryServer:GetSlot(propChange.dest.pos)
      serverLoc:InitFromPb(serverSlot, propChange.dest)
      if not loc:Equal(serverLoc) then
        log(string.format("ProcessPbDataChange Trigger Prebahave Inconsistent, item=%s", item.name))
        if UE_BUILD_DEVELOPMENT == 1 then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MovePreBehaveFailed)
        end
        bHasPrebehaved = false
        break
      end
    end
  end
  for i, propChange in ipairs(dataChange.prop_changes) do
    loginfo("Processing PbDataChange: " .. i)
    if InventoryServer.PRINT_DEBUG_INFO then
      logtable(propChange)
    end
    if propChange.change_type == PropChangeType.Add then
    elseif propChange.change_type == PropChangeType.Del then
      self:ProcessPbPropChange_Delete(propChange, cacheItemsInfo)
    elseif propChange.change_type == PropChangeType.Modify then
      self:ProcessPbPropChange_Modify(propChange, cacheItemsInfo)
    elseif propChange.change_type == PropChangeType.Move then
      self:ProcessPbPropChange_Move_Src(propChange, cacheItemsInfo)
    elseif propChange.change_type == PropChangeType.ModifyWithMove then
      self:ProcessPbPropChange_Modify(propChange, cacheItemsInfo)
      self:ProcessPbPropChange_Move_Src(propChange, cacheItemsInfo)
    end
  end
  for i, propChange in ipairs(dataChange.prop_changes) do
    if propChange.change_type == PropChangeType.Add then
      self:ProcessPbPropChange_Add(propChange, cacheItemsInfo)
    elseif propChange.change_type == PropChangeType.Move or propChange.change_type == PropChangeType.ModifyWithMove then
      self:ProcessPbPropChange_Move_Dest(propChange, cacheItemsInfo)
    end
    local item = self:GetItemByGid(propChange.prop.gid)
    self:OverrideItemBaseSkinInfosChecked(item)
  end
  local bIsHongbaoChange = dataChange.reason == ePropChangeReason.DepositOpenHongbao2026
  if bIsHongbaoChange then
    self:_InternalShowHongbaoTips(dataChange.currency_changes)
  end
  if 0 < #dataChange.currency_changes then
    self:ProcessPbCurrencyChange_Delta(dataChange.currency_changes)
  end
  local items = {}
  for itemGID, itemMoveInfo in pairs(cacheItemsInfo) do
    itemMoveInfo.ChangeReason = dataChange.reason
    local item = itemMoveInfo.item
    table.insert(items, item)
    local newLoc = itemMoveInfo.NewLoc
    local newSlot = newLoc and newLoc.ItemSlot or nil
    if newSlot and newSlot:IsExtendSlot() then
      self:UpdateDepositConfigByExtSlot(newSlot)
    end
  end
  self:CalculateAllCarryItemsWeight(ESlotGroup.Player)
  if bRefreshView then
    self.Events.evtItemMoveBatch:Invoke(cacheItemsInfo)
  end
  local num = 0
  local itemGidsNeedScrollTo = ItemOperaTool.GetItemGidsNeedScrollTo(table.values(cacheItemsInfo))
  for itemGID, moveItemInfo in pairs(cacheItemsInfo) do
    moveItemInfo.bNeedScrollTo = moveItemInfo.item and itemGidsNeedScrollTo[moveItemInfo.item.gid] or false
    num = num + 1
    if bRefreshView and not bHasPrebehaved then
      self.Events.evtItemMove:Invoke(moveItemInfo, num)
    end
  end
  for _, slotType in ipairs(AllContainerSlots) do
    local slot = self:GetSlot(slotType)
    local tmpCapacity = slot:GetUsedCapacity()
    local tmpTotalCapacity = slot:GetTotalCapacity()
    if tmpCapacity ~= cacheCapacity[slotType] or tmpTotalCapacity ~= cacheTotalCapacity[slotType] then
      self.Events.evtUpdateItemCapacity:Invoke(slot, tmpCapacity > cacheCapacity[slotType])
      self.Events.evtUpdateItemCapacity:Invoke(slot, tmpCapacity > cacheCapacity[slotType])
    end
  end
  self.Events.evtPostUpdateDeposData:Invoke(dataChange)
  Server.TeamServer:CheckedDepositData(dataChange)
  for i, propChange in ipairs(dataChange.prop_changes) do
    self:_ProcessPbPropChange_AddOrDel_Collection(propChange)
  end
end

-- Original source @InventoryServer_Network.lua, lines 1231-1266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_InternalShowHongbaoTips]
InventoryServer.InternalShowHongbaoTips = function(self, currencyChange)
  local bIsValidChange = 0 < #currencyChange
  if not bIsValidChange then
    return
  end
  local changeList = {}

  local function fGetChangeList(change)
    local bIsValid = isvalid(change)
    if not bIsValid then
      return
    end
    local currencyClientType = MapCurrencyId2ClientType[change.currency_id]
    if currencyClientType == nil then
      return
    end
    local currencyDelta = changeList[currencyClientType] or 0
    changeList[currencyClientType] = currencyDelta + change.delta
  end

  for _, change in pairs(currencyChange) do
    fGetChangeList(change)
  end
  local bIsEmpty = table.isempty(changeList)
  if bIsEmpty then
    return
  end
  local currencyRtStr = ""
  for currencyClientType, currencyDelta in pairs(changeList) do
    local iconRtStr = ECurrencyClientType2RichIconTxt[currencyClientType]
    currencyRtStr = string.format("%s %s%d", currencyRtStr, iconRtStr, currencyDelta)
  end
  LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.OpenHongbaoSuccess, currencyRtStr))
end

-- Original source @InventoryServer_Network.lua, lines 1268-1281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckAndFreshApplication]
InventoryServer.CheckAndFreshApplication = function(self, items)
  local bNeedRefresh = false
  for i, item in ipairs(items) do
    local healthFeature = item:GetFeature(EFeatureType.Health)
    if healthFeature and healthFeature.IsMedicine and healthFeature:IsMedicine() then
      bNeedRefresh = true
      break
    end
  end
  if bNeedRefresh then
    self.Events.evtSupplyDataUpdate:Invoke()
  end
  return bNeedRefresh
end

-- Original source @InventoryServer_Network.lua, lines 1284-1321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPbPropChange_Move_Src]
InventoryServer.ProcessPbPropChange_Move_Src = function(self, propChange, cacheItemsInfo)
  ensure(type(cacheItemsInfo) == "table")
  local propInfo = propChange.prop
  local oldPbLoc = propChange.src
  local itemGid = propInfo.gid
  local item = self:GetItemByGid(itemGid)
  if item == nil then
    item = self:GetItemByGid(itemGid, ESlotGroup.Scav)
  end
  if item then
    item:SetRawPropInfo(propChange.prop)
    local oldItemSlot
    if oldPbLoc.pos ~= 0 then
      oldItemSlot = self:GetSlot(oldPbLoc.pos)
    else
      oldItemSlot = item.InSlot
    end
    local oldLoc = oldItemSlot:GetItemLocation(item)
    oldItemSlot:RemoveItemByGID(itemGid, false)
    local itemMoveInfo = {
      item = item,
      OldLoc = oldLoc,
      bInternalMove = propChange.src.pos == propChange.dest.pos,
      Reason = PropChangeType.Move
    }
    cacheItemsInfo[itemGid] = itemMoveInfo
    if oldItemSlot:IsExtendSlot() then
      local extMapping = self:_GetCurrentExtMapping()
      extMapping[oldPbLoc.pos] = nil
    end
  else
    logwarning(string.format("Error gid %d while ProcessPbPropChange_Move_Src.", itemGid))
  end
end

-- Original source @InventoryServer_Network.lua, lines 1324-1360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPbPropChange_Move_Dest]
InventoryServer.ProcessPbPropChange_Move_Dest = function(self, propChange, cacheItemsInfo)
  ensure(type(cacheItemsInfo) == "table")
  local propInfo = propChange.prop
  local newPbLoc = propChange.dest
  local itemGid = propInfo.gid
  local newItemSlot = self:GetSlot(newPbLoc.pos)
  local itemMoveInfo = cacheItemsInfo[itemGid]
  if itemMoveInfo then
    local item = itemMoveInfo.item
    local oldLoc = itemMoveInfo.OldLoc
    local newLoc
    if item then
      item.num = propInfo.num
      newItemSlot:AddItem(item, false)
      newLoc = newItemSlot:SetItemPosFromPb(item, newPbLoc)
      itemMoveInfo.NewLoc = newLoc
      self:AddItemToList(item, newItemSlot)
      if newItemSlot:IsExtendSlot() then
        local extMapping = self:_GetCurrentExtMapping()
        extMapping[newPbLoc.pos] = ItemHelperTool.GetDepositIdByExtId(newPbLoc.pos)
      end
    end
  else
    logwarning(string.format("Error gid %d while ProcessPbPropChange_Move_Dest.", itemGid))
  end
end

-- Original source @InventoryServer_Network.lua, lines 1363-1395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPbPropChange_Add]
InventoryServer.ProcessPbPropChange_Add = function(self, propChange, cacheItemsInfo)
  ensure(propChange.dest.pos ~= ESlotType.None)
  local propInfo = propChange.prop
  local newPbLoc = propChange.dest
  local itemGid = propInfo.gid
  local targetSlot = self:GetSlot(newPbLoc.pos)
  if targetSlot:IsExtendSlot() then
    targetSlot:ClearItems()
  end
  local item = self:_InternalCreateNewItem(propInfo, targetSlot)
  local newItemSlot = self:GetSlot(newPbLoc.pos)
  local newLoc = newItemSlot:SetItemPosFromPb(item, newPbLoc)
  local itemMoveInfo = {
    item = item,
    OldLoc = nil,
    NewLoc = newLoc,
    bInternalMove = false,
    Reason = PropChangeType.Add
  }
  cacheItemsInfo[itemGid] = itemMoveInfo
  if newItemSlot:IsExtendSlot() then
    local extMapping = self:_GetCurrentExtMapping()
    extMapping[newPbLoc.pos] = ItemHelperTool.GetDepositIdByExtId(newPbLoc.pos)
  end
  table.insert(self.newItemGids, itemGid)
end

-- Original source @InventoryServer_Network.lua, lines 1398-1445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPbPropChange_Delete]
InventoryServer.ProcessPbPropChange_Delete = function(self, propChange, cacheItemsInfo)
  local propInfo = propChange.prop
  local itemGid = propInfo.gid
  local item = self:GetItemByGid(itemGid)
  if item then
    local oldItemSlot = item.InSlot
    local oldLoc = oldItemSlot:GetItemLocation(item)
    oldItemSlot:RemoveItemByGID(itemGid, false)
    local itemMoveInfo = {
      item = item,
      OldLoc = oldLoc,
      NewLoc = nil,
      bInternalMove = false,
      Reason = PropChangeType.Del
    }
    cacheItemsInfo[itemGid] = itemMoveInfo
    if oldItemSlot:IsExtendSlot() then
      local extMapping = self:_GetCurrentExtMapping()
      extMapping[oldItemSlot.SlotType] = nil
    end
    if oldItemSlot:GetSlotGroup() == ESlotGroup.Player and WeaponAssemblyTool.IsAssembledWeapon(item.id) then
      if item.itemMainType == EItemType.Receiver then
        self._allRecParts[ESlotGroup.Player][propInfo.gid] = nil
      elseif item.itemMainType == EItemType.Adapter then
        self._allWeaponParts[ESlotGroup.Player][propInfo.gid] = nil
      end
    end
  end
  table.removebyvalue(self.newItemGids, itemGid)
  self:RemoveAllItemGid(itemGid)
end

-- Original source @InventoryServer_Network.lua, lines 1448-1499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPbPropChange_Modify]
InventoryServer.ProcessPbPropChange_Modify = function(self, propChange, cacheItemsInfo)
  local propInfo = propChange.prop
  local newPbLoc = propChange.dest
  local itemGid = propInfo.gid
  local item = self:GetItemByGid(itemGid)
  if item then
    local oldSlot = item.InSlot
    local oldLoc = oldSlot:GetItemLocation(item)
    local srcNum = item.num
    item:SetRawPropInfo(propInfo)
    Server.WeaponAssemblyServer:UpdateWeaponSkinInfoFromRawPropInfoUpdate(propInfo)
    local newItemSlot = self:GetSlot(newPbLoc.pos)
    local newLoc = newItemSlot:GetItemLocation(item)
    local itemMoveInfo = {
      item = item,
      OldLoc = oldLoc,
      NewLoc = newLoc,
      bInternalMove = false,
      bIncreaseOrDecrease = srcNum < item.num,
      Reason = PropChangeType.Modify
    }
    if srcNum == item.num then
      itemMoveInfo.bIncreaseOrDecrease = nil
    end
    cacheItemsInfo[itemGid] = itemMoveInfo
    if oldSlot:GetSlotGroup() == ESlotGroup.Player and WeaponAssemblyTool.IsAssembledWeapon(item.id) then
      if item.itemMainType == EItemType.Receiver then
        self._allRecParts[ESlotGroup.Player][propInfo.gid] = item
      elseif item.itemMainType == EItemType.Adapter then
        self._allWeaponParts[ESlotGroup.Player][propInfo.gid] = item
      end
    end
  else
    local cacheItemInfo = cacheItemsInfo[itemGid]
    if cacheItemInfo and cacheItemInfo.item then
      item = cacheItemInfo.item
      item:SetRawPropInfo(propInfo)
    else
      logwarning("cant find item by gid:", itemGid)
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 1501-1549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_ProcessPbPropChange_AddOrDel_Collection]
InventoryServer.ProcessPbPropChange_AddOrDel_Collection = function(self, propChange)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return
  end
  local bRefreshCollectionRoomRedDot = false
  local itemID = propChange.prop.id
  local propInfo = propChange.prop
  if propChange.change_type == PropChangeType.Add then
    local targetSlot = self:GetSlot(propChange.dest.pos)
    if targetSlot and targetSlot:IsExtContainerSlot() then
      bRefreshCollectionRoomRedDot = true
    end
  elseif propChange.change_type == PropChangeType.Del then
    local itemGid = propInfo.gid
    local item = self:GetItemByGid(itemGid)
    if item then
      local oldItemSlot = item.InSlot
      if oldItemSlot and oldItemSlot:IsExtContainerSlot() then
        bRefreshCollectionRoomRedDot = true
      end
    else
      bRefreshCollectionRoomRedDot = true
    end
  end
  if bRefreshCollectionRoomRedDot then
    local collectionItems = Server.CollectionRoomServer:GetCollectionItemInfo()
    if not collectionItems then
      return
    end
    for _, itemInfo in ipairs(collectionItems) do
      if tonumber(itemInfo.ItemID) == propChange.prop.id then
        if not self._lastReddotInvokeTime or os.time() - self._lastReddotInvokeTime > 0.5 then
          self._lastReddotInvokeTime = os.time()
          Timer.DelayCall(0.1, function()
            Server.CollectionRoomServer.Events.evtIsClickedReddot:Invoke()
          end)
        end
        return
      end
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 1552-1595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPbPosChange]
InventoryServer.ProcessPbPosChange = function(self, posChange)
  if InventoryServer.PRINT_DEBUG_INFO then
    logtable(posChange)
  end
  local changeType = posChange.change_type
  if changeType == PositionChangeType.Add or changeType == PositionChangeType.PosChangeModify then
  elseif changeType == PositionChangeType.PosChangeDel then
  end
  local position = posChange.pos_id
  local changeSlot = self:GetSlot(position)
  local equipmentId = posChange.src_prop_id
  if equipmentId and 0 < equipmentId then
    if 0 < equipmentId then
      local spaceData = ItemBaseTool.GetSpaceDataByEquipmentId(equipmentId)
      if spaceData then
        changeSlot:InitMultiSpaceStructureByGrids(spaceData)
      else
        loginfo(string.format("InventoryServer:_FetchServerProcessEquipProps not space config found for item(id=%d)", equipmentId))
        changeSlot:InitSpaceStructureByPb(posChange.space)
      end
    else
      changeSlot:InitSpaceStructureByPb(posChange.space)
    end
  elseif position == ESlotType.Pocket then
    changeSlot:InitMultiSpaceStructureByGrids(ItemBaseTool.GetPocketSpaceData())
  else
    changeSlot:InitSpaceStructureByPb(posChange.space)
  end
  if changeSlot:GetLabel() ~= posChange.tag then
    changeSlot:SetLabel(posChange.tag)
    self.Events.evtSlotTagChange:Invoke(changeSlot)
  end
  if table.contains(SpecialPropsSlots, changeSlot.SlotType) then
    self.unLockSepSlots = true
  end
  self.Events.evtSlotSpaceChange:Invoke(changeSlot)
end

-- Original source @InventoryServer_Network.lua, lines 1597-1634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_ProcessAudioPlayByMoveInfo]
InventoryServer.ProcessAudioPlayByMoveInfo = function(self, moveInfo)
  local item = moveInfo.item
  local oldLoc = moveInfo.OldLoc
  local newLoc = moveInfo.NewLoc
  loginfo("InventoryServer:_ProcessAudioPlayByMoveInfo")
  if oldLoc and newLoc then
    loginfo("valid")
    local targetSlot = newLoc.ItemSlot
    local oldSlot = oldLoc.ItemSlot
    loginfo("targetSlot", targetSlot, "oldSlot", oldSlot)
    if targetSlot:IsExtendSlot() then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILobbyWHSafeboxExp)
    elseif targetSlot:IsEquipableSlot() then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILobbyWHEquip)
    elseif targetSlot.SlotType == ESlotType.SafeBoxContainer then
      loginfo("InvSound SafeBox")
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveSafetyBox)
    elseif oldSlot.SlotType == targetSlot.SlotType and oldSlot:GetSlotGroup() == targetSlot:GetSlotGroup() then
      loginfo("InvSound InContainer")
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveGrid)
    else
      loginfo("InvSound AcrossContainer")
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveContainer)
    end
  elseif newLoc then
    loginfo("oldLoc is nil")
  else
    loginfo("newloc is nil")
  end
end

-- Original source @InventoryServer_Network.lua, lines 1646-1674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessPutPokerToBoxReq]
InventoryServer.ProcessPutPokerToBoxReq = function(self, pokerItem, pokerBoxItem, fCallBack)
  if not pokerItem or not pokerBoxItem then
    logwarning("ProcessPutPokerToBoxReq invalid params")
    return false
  end
  local req = pb.CSDepositPutPokerToBoxReq:New()
  req.poker_gid = pokerItem.gid
  req.poker_box_gid = pokerBoxItem.gid

  local function fDepositPutPokerToBoxRes(res)
    if res.result == 0 then
      self:ProcessPbDataChange(res.deposit_change, true, nil, false)
    else
      self:_ProcessInvErrorCode(res)
    end
    if fCallBack then
      fCallBack(res)
    end
  end

  req:Request(fDepositPutPokerToBoxRes)
  return true
end

-- Original source @InventoryServer_Network.lua, lines 1682-1712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessGetPokerFromBoxReq]
InventoryServer.ProcessGetPokerFromBoxReq = function(self, pokerBoxItem, pokerIdx, destPosId, targetLoc, fCallBack)
  if not pokerBoxItem then
    logwarning("ProcessGetPokerFromBoxReq invalid params")
    return false
  end
  local req = pb.CSDepositGetPokerFromBoxReq:New()
  req.poker_box_gid = pokerBoxItem.gid
  req.poker_idx = pokerIdx
  req.dest_pos_id = destPosId
  if targetLoc and not targetLoc:IsAnywhere() then
    req.location = targetLoc:ToPbLocation()
  end

  local function fDepositGetPokerFromBoxRes(res)
    if res.result == 0 then
      self:ProcessPbDataChange(res.deposit_change, true, nil, false)
    else
      self:_ProcessInvErrorCode(res)
    end
    if fCallBack then
      fCallBack(res)
    end
  end

  req:Request(fDepositGetPokerFromBoxRes)
  return true
end

-- Original source @InventoryServer_Network.lua, lines 1720-1736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckItemIsWaitingServer]
InventoryServer.CheckItemIsWaitingServer = function(self, item)
  for _, cmd in ipairs(self._itemMoveCmdBuffer) do
    if cmd.prop_gid == item.gid then
      return true
    end
  end
  for seqId, req in pairs(self._waitingRequests) do
    for _, cmd in ipairs(req.cmds) do
      if cmd.prop_gid == item.gid then
        return true
      end
    end
  end
  return false
end

-- Original source @InventoryServer_Network.lua, lines 1738-1740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckItemMoveCmdBuffer]
InventoryServer.CheckItemMoveCmdBuffer = function(self)
  return not table.isempty(self._itemMoveCmdBuffer)
end

-- Original source @InventoryServer_Network.lua, lines 1747-1762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_ProcessUpdateWeaponSkinSetups]
InventoryServer.ProcessUpdateWeaponSkinSetups = function(self, setups, bReset)
  bReset = setdefault(bReset, true)
  if bReset then
    self._weaponSkinSetups = {}
  end
  if setups == nil then
    return
  end
  for index, value in ipairs(setups) do
    if value ~= nil then
      self._weaponSkinSetups[value.weapon_id] = value
    end
  end
end

-- Original source @InventoryServer_Network.lua, lines 1764-1767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:SetNotifyReissue]
InventoryServer.SetNotifyReissue = function(self)
  log("SetNotifyReissue")
  self.bNotifyReissue = true
end

-- Original source @InventoryServer_Network.lua, lines 1769-1778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ConsumeNotifyReissue]
InventoryServer.ConsumeNotifyReissue = function(self)
  if self.bNotifyReissue then
    log("ConsumeNotifyReissue")
    self.bNotifyReissue = false
    return true
  end
  return false
end

-- Original source @InventoryServer_Network.lua, lines 1780-1782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWeaponSkinSetUp]
InventoryServer.GetWeaponSkinSetUp = function(self)
  return _weaponSkinSetups
end

-- Original source @InventoryServer_Network.lua, lines 1794-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ReqGetPokerFromBox]
InventoryServer.ReqGetPokerFromBox = function(self, pokerBoxGid, pokerIdx, destPosId, location, onComplete)
  if not pokerBoxGid or not pokerIdx then
    logerror("[AhsarahCard Poker] ReqGetPokerFromBox 参数无效, pokerBoxGid:", pokerBoxGid, "pokerIdx:", pokerIdx)
    if onComplete ~= nil then
      onComplete(false, -1)
    end
    return
  end
  loginfo("[AhsarahCard Poker] ReqGetPokerFromBox, pokerBoxGid:", pokerBoxGid, "pokerIdx:", pokerIdx, "destPosId:", destPosId)
  local req = pb.CSDepositGetPokerFromBoxReq:New()
  req.poker_box_gid = pokerBoxGid
  req.poker_idx = pokerIdx - 1
  req.dest_pos_id = destPosId
  if location ~= nil then
    req.location = location
  end

  local function fOnRes(res)
    if res.result == 0 then
      loginfo("[AhsarahCard Poker] ReqGetPokerFromBox 成功, pokerIdx:", pokerIdx)
      if res.deposit_change ~= nil then
        self:ProcessPbDataChange(res.deposit_change, true, nil, false)
      end
    else
      logerror("[AhsarahCard Poker] ReqGetPokerFromBox 失败, result:", res.result, "pokerIdx:", pokerIdx)
    end
    self.Events.evtPokerListChanged:Invoke()
    if onComplete ~= nil then
      onComplete(res.result == 0, res.result, res.deposit_change)
    end
  end

  req:Request(fOnRes, {bShowLoading = true, bEnableHighFrequency = true})
end

-- Original source @InventoryServer_Network.lua, lines 1836-1872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ReqPutPokerToBox]
InventoryServer.ReqPutPokerToBox = function(self, pokerGid, pokerBoxGid)
  if not pokerGid or not pokerBoxGid then
    logerror("[AhsarahCard Poker] ReqPutPokerToBox 参数无效, pokerGid:", pokerGid, "pokerBoxGid:", pokerBoxGid)
    return
  end
  loginfo("[AhsarahCard Poker] ReqPutPokerToBox, pokerGid:", pokerGid, "pokerBoxGid:", pokerBoxGid)
  local req = pb.CSDepositPutPokerToBoxReq:New()
  req.poker_gid = pokerGid
  req.poker_box_gid = pokerBoxGid

  local function fOnRes(res)
    if res.result == 0 then
      loginfo("[AhsarahCard Poker] ReqPutPokerToBox 成功, pokerGid:", pokerGid)
      if res.deposit_change ~= nil then
        self:ProcessPbDataChange(res.deposit_change, true)
      end
      if Module.AhsarahCard ~= nil then
        local AhsarahCardLogic = require("DFM.Business.Module.AhsarahCardModule.Logic.AhsarahCardLogic")
        AhsarahCardLogic.OnPutPokerSuccess()
      end
    else
      logerror("[AhsarahCard Poker] ReqPutPokerToBox 失败, result:", res.result, "pokerGid:", pokerGid)
      if Module.AhsarahCard ~= nil then
        local AhsarahCardLogic = require("DFM.Business.Module.AhsarahCardModule.Logic.AhsarahCardLogic")
        AhsarahCardLogic.RollbackPut()
      end
    end
    self.Events.evtPokerListChanged:Invoke()
  end

  req:Request(fOnRes, {bShowLoading = true, bEnableHighFrequency = true})
end

return InventoryServer
