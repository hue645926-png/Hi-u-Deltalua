-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_SOLChallenge
-- Debug sources: @InventoryServer_SOLChallenge.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_SOLChallenge = {}

-- Original source @InventoryServer_SOLChallenge.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchChallengeItems_Start].<upvalue:log>
InventoryServer_SOLChallenge.FetchChallengeItems_Start = function(...)
  loginfo("InventoryServer", ...)
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 21-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:FetchServerData_Challenge]
InventoryServer_SOLChallenge.FetchServerData_Challenge = function(self)
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 40-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchChallengeItems_Start]
InventoryServer_SOLChallenge.FetchChallengeItems_Start__L40_76 = function(self)
  log("_FetchChallengeItems_Start")
  self:ProcessSkinDependsCSReq(InventoryServerSkinCSQueue.IDs.CSDepositGetProps)
  self.Items[ESlotGroup.SOLChallenge] = {}
  self._mapGid2Items[ESlotGroup.SOLChallenge] = {}
  self._allRecParts[ESlotGroup.SOLChallenge] = {}
  self._allWeaponParts[ESlotGroup.SOLChallenge] = {}
  self.KeyMapping = {}
  for extSlotType, slotType in pairs(self._rollExtMapping) do
    local itemSlot = self:GetSlot(slotType, ESlotGroup.SOLChallenge)
    local extSlot = self:GetSlot(extSlotType, ESlotGroup.SOLChallenge)
    if itemSlot then
      itemSlot:ResetSpaceStructure()
      itemSlot:ClearItems()
    end
    if extSlot then
      extSlot:ResetSpaceStructure()
      extSlot:ClearItems()
    end
  end
  self._rollExtMapping = {}
  for _, slotType in pairs(EActualSlotType) do
    local itemSlot = self:GetSlot(slotType, ESlotGroup.SOLChallenge)
    if itemSlot then
      itemSlot:ResetSpaceStructure()
      itemSlot:ClearItems()
    end
  end
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 78-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchChallengeItems_1]
InventoryServer_SOLChallenge.FetchChallengeItems_1 = function(self, fetchReason)
  log("_FetchChallengeItems_1", fetchReason)
  self:_FetchChallengeItems_Start()

  local function fOnCSRollDepositGetPropsRes(res)
    log("_FetchChallengeItems_1 Res")
    if res.result ~= 0 then
      local tips = string.format(ServerTipCode.PullInvDataFailedErrCode, res.result)
      LuaGlobalEvents.evtServerShowTip:Invoke(tips)
      return
    end
    self:_FetchChallengeItems_Start()
    self._rollExtOrder = res.extension_pos_order
    local gridPages = res.grid_pages
    local equippedProps = res.equiped_props
    local meleeWeapons = res.melee_weapons
    local permissions = res.safe_and_card_pack_permission
    self.maxRollExtendSlotNum = res.upperlimit_extension_num
    self.useRolldExtendSlotNum = res.cur_extension_num
    self.curMaxRollExtSlotNum = res.max_extension_num
    self.availableRollExtendSlotNum = res.max_extension_num - res.cur_extension_num
    self.lockRollExtendSlotNum = self.maxRollExtendSlotNum - self.useRolldExtendSlotNum - self.availableRollExtendSlotNum
    local newReissueRoomId = res.notify_reissue_latest_roomid
    log("_FetchChallengeItems_1", newReissueRoomId)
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
    self:_FetchRollServerProcessEquipProps(equippedProps)
    self:_FetchRollServerProcessGridProps(gridPages)
    self:_FetchServerProcessMeleeWeapons(meleeWeapons)
    self:_FetchServerProcessCurrencyNum(res.currency, res.currency_limit)
    self:_FetchRollAllItems_MarkStepFinish()
    self:_FetchChallengeItems_2(fetchReason)
  end

  local req = pb.CSRollDepositGetPropsReq:New()
  req.invoke_event = fetchReason
  req:Request(fOnCSRollDepositGetPropsRes, {bEnableHighFrequency = true})
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 161-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchChallengeItems_Start2]
InventoryServer_SOLChallenge.FetchChallengeItems_Start2 = function(self)
  for extSlotType, slotType in pairs(self._rollExtMapping) do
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
  self._rollExtMapping = {}
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 179-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchChallengeItems_2]
InventoryServer_SOLChallenge.FetchChallengeItems_2 = function(self, fetchReason)
  log("_FetchChallengeItems_2")

  local function fOnCSDepositGetExtensionPropsRes(res)
    log("_FetchChallengeItems_2 Res")
    if res.result ~= 0 then
      local tips = string.format(ServerTipCode.PullInvDataFailedErrCode, res.result)
      LuaGlobalEvents.evtServerShowTip:Invoke(tips)
      return
    end
    self:_FetchChallengeItems_Start2()
    self:_FetchFakeVipExtensionProps()
    self:_FetchRollServerProcessEquipProps(res.extension_slots)
    self:_FetchRollServerProcessGridProps(res.in_extension_pages)
    self:_FetchRollAllItems_MarkStepFinish()
  end

  local req = pb.CSRollDepositGetExtensionPropsReq:New()
  req.invoke_event = fetchReason
  req:Request(fOnCSDepositGetExtensionPropsRes, {bEnableHighFrequency = true})
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 210-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchRollServerProcessEquipProps]
InventoryServer_SOLChallenge.FetchRollServerProcessEquipProps = function(self, equipProps)
  table.sort(equipProps, function(a, b)
    return a.position < b.position
  end)
  for i, equipPos in pairs(equipProps) do
    local itemSlot = self:GetSlot(equipPos.position, ESlotGroup.SOLChallenge)
    if itemSlot ~= nil then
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
        self._rollExtMapping[position] = depositId
      end
    end
  end
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 262-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchRollServerProcessGridProps]
InventoryServer_SOLChallenge.FetchRollServerProcessGridProps = function(self, gridProps)
  for i, propGrid in ipairs(gridProps) do
    local position = propGrid.grid_page_id
    local itemSlot = self:GetSlot(position, ESlotGroup.SOLChallenge)
    itemSlot:InitSingleSpaceStructure(propGrid.grid_length, propGrid.grid_width)
    itemSlot:SetLabel(propGrid.tag)
    if itemSlot.SlotType > ESlotType.MainContainer and itemSlot.SlotType < ESlotType.ContainerEnd then
      local refExtId = self:GetExtIdByDepositId(itemSlot.SlotType)
      local refExtSlot = self:GetSlot(refExtId, ESlotGroup.SOLChallenge)
      self:UpdateDepositConfigByExtSlot(refExtSlot)
    end
    local i = 0
    for j, prop in pairs(propGrid.props) do
      local targetSlot = self:GetSlot(position, ESlotGroup.SOLChallenge)
      local newItem = self:_InternalCreateNewItem(prop, targetSlot)
      if newItem then
        self:_PreloadItemIcon(newItem)
      else
        logerror("[FetchAllItems] \t Not found prop (id =", prop.id, ", pageid =", propGrid.grid_page_id, "), create Item failed !")
      end
    end
  end
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 293-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchRollAllItems_MarkStepFinish]
InventoryServer_SOLChallenge.FetchRollAllItems_MarkStepFinish = function(self)
  self.fetchCount = self.fetchCount + 1
  if self.fetchCount >= self.fetchTarget then
    self:_FetchRollAllItems_Finished()
  end
end

-- Original source @InventoryServer_SOLChallenge.lua, lines 300-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchRollAllItems_Finished]
InventoryServer_SOLChallenge.FetchRollAllItems_Finished = function(self)
  log("_FetchAllItems_Finished")
  self.Events.evtInventoryFetchFinished:Invoke()
  self:CalculateAllCarryItemsWeight(ESlotGroup.SOLChallenge)
  self:ProcessSkinDependsCSRes(InventoryServerSkinCSQueue.IDs.CSDepositGetProps)
end

return InventoryServer_SOLChallenge
