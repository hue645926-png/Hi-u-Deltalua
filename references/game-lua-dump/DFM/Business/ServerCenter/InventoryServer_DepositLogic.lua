-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_DepositLogic
-- Debug sources: @InventoryServer_DepositLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_DepositLogic = {}

-- Original source @InventoryServer_DepositLogic.lua, lines 15-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:Ctor]
InventoryServer_DepositLogic.Ctor = function(self)
  loginfo("InventoryServer:Ctor 2")
  self._extMapping = {}
  self.maxExtendSlotNum = 0
  self.lockExtendSlotNum = 0
  self.availableExtendSlotNum = 0
  self.usedExtendSlotNum = 0
  self.curMaxExtSlotNum = 0
  self._vipExtNum = 0
  self._rollExtMapping = {}
  self.maxRollExtendSlotNum = 0
  self.lockRollExtendSlotNum = 0
  self.availableRollExtendSlotNum = 0
  self.useRolldExtendSlotNum = 0
  self.curMaxRollExtSlotNum = 0
end

-- Original source @InventoryServer_DepositLogic.lua, lines 38-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:SplitDeposit]
InventoryServer_DepositLogic.SplitDeposit = function(self, extId, items2Move)
  local originExtSlot = self:GetSlot(extId)
  local extItem = originExtSlot:GetEquipItem()
  local targetDepositId = self:GetNewDepositId()
  local targetDepositSlot = self:GetSlot(targetDepositId)
  local targetExtId
  local extIdStart = ItemHelperTool.GetStartExtIdByDepositId(targetDepositId)
  local extMapping = self:_GetCurrentExtMapping()
  for id = extIdStart, extIdStart + 1000 - 1 do
    if not extMapping[id] then
      targetExtId = id
      break
    end
  end
  local targetExtSlot = self:GetSlot(targetExtId)
  ItemOperaTool.DoPlaceItem(extItem, targetExtSlot)
  for _, item in ipairs(items2Move) do
    ItemOperaTool.DoPlaceItem(item, targetDepositSlot)
  end

  local function fOnSplitDepositRes(res)
    local tip
    if res.result == 0 then
      tip = ServerTipCode.SplitDepositSuccess
    else
      tip = ServerTipCode.SplitDepositFail
    end
    LuaGlobalEvents.evtServerShowTip:Invoke(tip)
  end

  self:SyncInventoryChanged(fOnSplitDepositRes)
end

-- Original source @InventoryServer_DepositLogic.lua, lines 74-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:SplitAndLabelDeposit_Yield]
InventoryServer_DepositLogic.SplitAndLabelDeposit_Yield = function(self, extId, items2Move, labelId)
  local targetDepositId = self:GetNewDepositId()
  self:SplitDeposit(extId, items2Move)

  local function fOnSplitRes(res)
    if res.result == 0 then
      self:ChangeDepositTag(targetDepositId, labelId)
    end
  end

  local splitRes = self:SyncInventoryChanged(fOnSplitRes)
end

-- Original source @InventoryServer_DepositLogic.lua, lines 87-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:CombineDeposit]
InventoryServer_DepositLogic.CombineDeposit = function(self, extId)
  local originExtSlot = self:GetSlot(extId)
  local originDepositId = ItemHelperTool.GetDepositIdByExtId(extId)
  local originDepositSlot = self:GetSlot(originDepositId)
  local mainDepositSlot = self:GetSlot(ESlotType.MainContainer)
  if originDepositId ~= ESlotType.MainContainer then
    for _, item in ipairs(originDepositSlot:GetItems()) do
      ItemOperaTool.DoPlaceItem(item, mainDepositSlot)
    end
  end
  local extItem = originExtSlot:GetEquipItem()
  local targetExtSlotId = self:GetAvailableExtIdOfContainer(ESlotType.MainContainer, false)
  if not targetExtSlotId then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.NoAvailableEmptyExtSlot)
    return
  end
  local targetExtSlot = self:GetSlot(targetExtSlotId)
  ItemOperaTool.DoPlaceItem(extItem, targetExtSlot)

  local function fOnCombineRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.CombineDepositSuccess)
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.CombineDepositFail)
    end
  end

  self:SyncInventoryChanged(fOnCombineRes)
end

-- Original source @InventoryServer_DepositLogic.lua, lines 123-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:ChangeDepositTag]
InventoryServer_DepositLogic.ChangeDepositTag = function(self, depositId, labelId)
  local req = pb.CSDepositPositionModifyReq:New()
  req.pos_id = depositId
  req.change_tag = labelId
  logtable(req)

  local function fOnCSDepositPositionModifyRes(res)
    if res.result == 0 then
      self:ProcessPbDataChange(res.changes, true)
    end
  end

  req:Request(fOnCSDepositPositionModifyRes)
end

-- Original source @InventoryServer_DepositLogic.lua, lines 139-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:OnChangeDepositTagRes]
InventoryServer_DepositLogic.OnChangeDepositTagRes = function(self, res)
  if res.result == 0 then
    self:ProcessPbDataChange(res.changes, true)
  end
end

-- Original source @InventoryServer_DepositLogic.lua, lines 147-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:ReqServerToCheckExtReplacementValid]
InventoryServer_DepositLogic.ReqServerToCheckExtReplacementValid = function(self, extItem, targetSlot, callback)
  local req = pb.CSDepositTestReplaceExtensionBoxReq:New()
  req.prop_id = extItem.id
  req.prop_gid = extItem.gid
  req.dest_pos = targetSlot.SlotType

  local function fOnReqServerToCheckExtReplacementValid(res)
    if callback then
      callback(res)
    end
  end

  req:Request(fOnReqServerToCheckExtReplacementValid, {bShowLoading = true, bShowErrTip = false})
end

-- Original source @InventoryServer_DepositLogic.lua, lines 163-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:_GetCurrentExtMapping]
InventoryServer_DepositLogic.GetCurrentExtMapping = function(self)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return self._extMapping
  end
  return self._extMapping
end

-- Original source @InventoryServer_DepositLogic.lua, lines 170-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:HasEquipExtItem]
InventoryServer_DepositLogic.HasEquipExtItem = function(self)
  local extMapping = self:_GetCurrentExtMapping()
  return not table.isempty(extMapping)
end

-- Original source @InventoryServer_DepositLogic.lua, lines 177-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetAllExtIds]
InventoryServer_DepositLogic.GetAllExtIds = function(self)
  local extMapping = self:_GetCurrentExtMapping()
  return table.values(extMapping)
end

-- Original source @InventoryServer_DepositLogic.lua, lines 184-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetCurExtIdsOfDeposit]
InventoryServer_DepositLogic.GetCurExtIdsOfDeposit = function(self, depositId)
  local ret = {}
  local extMapping = self:_GetCurrentExtMapping()
  for extId, containerId in pairs(extMapping) do
    if containerId == depositId then
      table.insert(ret, extId)
    end
  end
  return ret
end

-- Original source @InventoryServer_DepositLogic.lua, lines 195-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetAvailableExtIdsNumOfContainer]
InventoryServer_DepositLogic.GetAvailableExtIdsNumOfContainer = function(self, depositId)
  local curExtIds = self:GetCurExtIdsOfDeposit(depositId)
  local allExtIds = self:GetAllExtIds()
  if depositId == ESlotType.MainContainer then
    local maxNum = ItemOperaTool.CheckRunSolChallengeMode() and self.maxExtendSlotNum or self.maxExtendSlotNum
    local lockNum = ItemOperaTool.CheckRunSolChallengeMode() and self.lockExtendSlotNum or self.lockExtendSlotNum
    return maxNum - lockNum - table.nums(allExtIds)
  else
    return 1 - table.nums(curExtIds)
  end
end

-- Original source @InventoryServer_DepositLogic.lua, lines 207-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetAvailableExtIdOfContainer]
InventoryServer_DepositLogic.GetAvailableExtIdOfContainer = function(self, depositId, bCheckAvailableNum)
  bCheckAvailableNum = setdefault(bCheckAvailableNum, true)
  local bIsContainerSlotId = depositId > ESlotType.ContainerStart and depositId < ESlotType.ContainerEnd
  ensure(not bIsContainerSlotId, string.format("Should pass a container slot id, check param: %s", depositId))
  local availableNum = self:GetAvailableExtIdsNumOfContainer(depositId)
  if bCheckAvailableNum and availableNum == 0 then
    loginfo("Reach Max Num of Extend Id.")
    return nil
  end
  local bIdUsed = {}
  local extMapping = self:_GetCurrentExtMapping()
  for extId, containerId in pairs(extMapping) do
    if depositId == containerId then
      bIdUsed[extId] = true
    end
  end
  local candidateIdStart = depositId * 1000 + 1
  local candidateIdEnd = depositId * 1000 + 100
  for i = candidateIdStart, candidateIdEnd do
    if not bIdUsed[i] then
      return i
    end
  end
  ensure(false, "Impossible, should has atleast a ext Id.")
  return nil
end

-- Original source @InventoryServer_DepositLogic.lua, lines 242-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetMaxDepositSlotNum]
InventoryServer_DepositLogic.GetMaxDepositSlotNum = function(self)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return self.maxExtendSlotNum + 1
  end
  return self.maxExtendSlotNum + 1
end

-- Original source @InventoryServer_DepositLogic.lua, lines 249-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetLockSlotNum]
InventoryServer_DepositLogic.GetLockSlotNum = function(self)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return self.lockExtendSlotNum
  end
  return self.lockExtendSlotNum
end

-- Original source @InventoryServer_DepositLogic.lua, lines 256-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetCurDepositSlotNum]
InventoryServer_DepositLogic.GetCurDepositSlotNum = function(self)
  local extMapping = self:_GetCurrentExtMapping()
  return table.nums(extMapping) + 1
end

-- Original source @InventoryServer_DepositLogic.lua, lines 261-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetItemAvaiableDepositSlotNum]
InventoryServer_DepositLogic.GetItemAvaiableDepositSlotNum = function(self)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return self.availableExtendSlotNum
  end
  return self.availableExtendSlotNum
end

-- Original source @InventoryServer_DepositLogic.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetDepositIdByExtId]
InventoryServer_DepositLogic.GetDepositIdByExtId = function(self, extId)
  return math.modf(extId / 1000)
end

-- Original source @InventoryServer_DepositLogic.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetExtIdByDepositId]
InventoryServer_DepositLogic.GetExtIdByDepositId = function(self, depositId)
  return depositId * 1000 + 1
end

-- Original source @InventoryServer_DepositLogic.lua, lines 276-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetAvailableExtId]
InventoryServer_DepositLogic.GetAvailableExtId = function(self)
  local targetNewDepositId = self:GetNewDepositId()
  return self:GetExtIdByDepositId(targetNewDepositId)
end

-- Original source @InventoryServer_DepositLogic.lua, lines 281-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetNewDepositId]
InventoryServer_DepositLogic.GetNewDepositId = function(self)
  local allDepositIds = {}
  local extMapping = self:_GetCurrentExtMapping()
  for extId, containerId in pairs(extMapping) do
    allDepositIds[containerId] = true
  end
  for i = ESlotType.MainContainer + 1, ESlotType.DepositoryEnd do
    if not allDepositIds[i] then
      return i
    end
  end
  error("No new split deposit Id, impossible!!!")
end

-- Original source @InventoryServer_DepositLogic.lua, lines 297-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetAllDepositIds]
InventoryServer_DepositLogic.GetAllDepositIds = function(self)
  local ret = {
    ESlotType.MainContainer
  }
  local order = self:GetExtOrder()
  local extMapping = self:_GetCurrentExtMapping()
  for _, extId in ipairs(order) do
    local depositId = extMapping[extId]
    table.insert(ret, depositId)
  end
  return ret
end

-- Original source @InventoryServer_DepositLogic.lua, lines 309-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetDepositIdByIndex]
InventoryServer_DepositLogic.GetDepositIdByIndex = function(self, index)
  local allDepositIds = self:GetAllDepositIds()
  if index <= 0 or index > #allDepositIds then
    return ESlotType.None
  end
  return allDepositIds[index]
end

-- Original source @InventoryServer_DepositLogic.lua, lines 318-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetIndexByDepositId]
InventoryServer_DepositLogic.GetIndexByDepositId = function(self, depositId)
  local allDepositIds = self:GetAllDepositIds()
  for index, id in pairs(allDepositIds) do
    if id == depositId then
      return index
    end
  end
  return 0
end

-- Original source @InventoryServer_DepositLogic.lua, lines 329-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetExtSlotByIndex]
InventoryServer_DepositLogic.GetExtSlotByIndex = function(self, index)
  if index == 1 then
    return nil
  else
    local targetDepositId = self:GetDepositIdByIndex(index)
    local extMapping = self:_GetCurrentExtMapping()
    for extId, depositId in pairs(extMapping) do
      if depositId == targetDepositId then
        local targetExtSlot = Server.InventoryServer:GetSlot(extId)
        return targetExtSlot
      end
    end
  end
end

-- Original source @InventoryServer_DepositLogic.lua, lines 344-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetExtItemByIndex]
InventoryServer_DepositLogic.GetExtItemByIndex = function(self, index)
  if index == 1 then
    return nil
  else
    local targetDepositId = self:GetDepositIdByIndex(index)
    local extMapping = self:_GetCurrentExtMapping()
    for extId, depositId in pairs(extMapping) do
      if depositId == targetDepositId then
        local targetExtSlot = Server.InventoryServer:GetSlot(extId)
        return targetExtSlot:GetEquipItem()
      end
    end
  end
end

-- Original source @InventoryServer_DepositLogic.lua, lines 360-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:GetIndexByExtItem]
InventoryServer_DepositLogic.GetIndexByExtItem = function(self, extItem)
  if extItem:IsEquipped() then
    local inSlot = extItem.InSlot
    local refDepositId = self:GetDepositIdByExtId(inSlot.SlotType)
    return self:GetIndexByDepositId(refDepositId)
  else
    return 0
  end
end

-- Original source @InventoryServer_DepositLogic.lua, lines 371-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:UpdateDepositConfigByExtSlot]
InventoryServer_DepositLogic.UpdateDepositConfigByExtSlot = function(self, extSlot)
  local item = extSlot:GetEquipItem()
  if item then
    local depositId = self:GetDepositIdByExtId(extSlot.SlotType)
    local depositSlot = self:GetSlot(depositId)
    local newSlotConfig = SlotConfig:NewIns(ESlotType.MainContainer, item.name)
    local extBoxDescRow = ItemConfigTool.GetExtentionBoxDescRowById(item.id)
    newSlotConfig:InitBatches(extBoxDescRow.StorableItemTypeList, extBoxDescRow.ExcludeTypeList, extBoxDescRow.ExcludeQualityList)
    depositSlot:SetSelfSlotConfig(newSlotConfig)
  end
end

-- Original source @InventoryServer_DepositLogic.lua, lines 387-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:IsHaveVipExt]
InventoryServer_DepositLogic.IsHaveVipExt = function(self)
  return self._vipExtNum > 0
end

-- Original source @InventoryServer_DepositLogic.lua, lines 391-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_DepositLogic][string:IsHaveUsedVipExt]
InventoryServer_DepositLogic.IsHaveUsedVipExt = function(self)
  local extSlot = Server.InventoryServer:GetSlot(ESlotType.ExtensionVIP)
  if extSlot and extSlot:GetEquipItem() then
    return not ItemBaseTool.GetItemExpiredState(extSlot:GetEquipItem())
  end
end

return InventoryServer_DepositLogic
