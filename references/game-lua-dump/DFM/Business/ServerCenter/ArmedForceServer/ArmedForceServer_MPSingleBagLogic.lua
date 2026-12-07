-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmedForceServer
-- Debug sources: @ArmedForceServer_MPSingleBagLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceServer = {}

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 30-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:UpdateMPPresetDatas]
ArmedForceServer.UpdateMPPresetDatas = function(self, mpPresetList)
  if next(mpPresetList) then
    for i, mpPreset in ipairs(mpPresetList) do
      local bagId = mpPreset.bag_id
      self._mapMPBagId2Props[bagId] = mpPreset.mp_props
      local armId, pageIdx, expertId = self:DecMPBagId(bagId)
      self._mapMPArmdId2DefaultPageIdx[armId] = 1
      if DefaultEBagIdType == EBagIdType.ExpertId and expertId then
        self._mapMPExpertId2DefaultPageIdx[expertId] = 1
      end
      loginfo("[ ArmedForce MP ]--------------------------------------------------已解锁背包：", mpPreset.bag_id)
      for idx, prop in pairs(mpPreset.mp_props) do
        loginfo("[ ArmedForce MP ]-------------------------------------------------------------背包内装备更新 pos：", prop.pos_id, "prop id：", prop.prop_id, "prop gid：", prop.prop_gid)
      end
    end
  end
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 51-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_FetchMPArmedForcePresetSingleBag]
ArmedForceServer.FetchMPArmedForcePresetSingleBag = function(self)
  local req = pb.CSMPDepositGetPresetsReq:New()
  local fCSMPDepositGetPresetsRes = CreateCallBack(function(self, res)
    if res.result == 0 then
      if res.presets then
        self:UpdateMPPresetDatas(res.presets)
        self.Events.evtMPPresetFetchInited:Invoke()
        self._cachedMpBagId = nil
        self:SetMPCurTempPageIdx(self:GetMPDefaultPageIdx())
      end
    else
      loginfo("[ ArmedForce MP ]------------------------Can not _FetchMPArmedForcePresetSingleBag")
    end
  end, self)
  req:Request(fCSMPDepositGetPresetsRes)
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 73-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GenMPBagId]
ArmedForceServer.GenMPBagId = function(self, armId, pageIdx, expertId)
  armId = setdefault(armId, self:GetMPArmedForceId())
  pageIdx = setdefault(pageIdx, 1)
  expertId = setdefault(expertId, self._curMPTempExpertId)
  if DefaultEBagIdType == EBagIdType.ExpertId then
    return expertId * 1000 + pageIdx
  elseif DefaultEBagIdType == EBagIdType.ArmId then
    return armId * 1000 + pageIdx
  end
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 85-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:DecMPBagId]
ArmedForceServer.DecMPBagId = function(self, mpBagId)
  if DefaultEBagIdType == EBagIdType.ExpertId then
    local expertId = math.modf(mpBagId / 1000)
    local pageIdx = 1
    local armId = math.modf(expertId / 10000)
    return armId, pageIdx, expertId
  elseif DefaultEBagIdType == EBagIdType.ArmId then
    local armId = math.modf(mpBagId / 1000)
    local pageIdx = 1
    return armId, pageIdx
  end
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 98-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMPDefaultPageIdx]
ArmedForceServer.GetMPDefaultPageIdx = function(self, armId, expertId)
  armId = setdefault(armId, self:GetMPArmedForceId())
  expertId = setdefault(expertId, self._curMPTempExpertId)
  if DefaultEBagIdType == EBagIdType.ExpertId and expertId and self._mapMPExpertId2DefaultPageIdx[expertId] then
    return self._mapMPExpertId2DefaultPageIdx[expertId]
  end
  return self._mapMPArmdId2DefaultPageIdx[armId]
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 110-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMPCurTempBagId]
ArmedForceServer.GetMPCurTempBagId = function(self)
  local pageIdx = self._curMPTempPageIdx or self:GetMPDefaultPageIdx()
  local armId = self:GetMPArmedForceId()
  local expertId = self._curMPTempExpertId
  local mpBagId = self:GenMPBagId(armId, pageIdx, expertId)
  return mpBagId
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 122-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMPPresetProps]
ArmedForceServer.GetMPPresetProps = function(self, armId, pageIdx, expertId)
  local mpBagId = self:GenMPBagId(armId, pageIdx, expertId)
  return self._mapMPBagId2Props[mpBagId]
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 133-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_InternalSavePagePresetItemReq]
ArmedForceServer.InternalSavePagePresetItemReq = function(self, mpBagId, slotType, item, fOnUpdatePresetCallback)
  local armId, pageIdx, expertId = self:DecMPBagId(mpBagId)
  local req = pb.CSMPDepositUpdatePresetReq:New()
  req.armedforce_id = armId
  req.bag_id = mpBagId
  req.target_pos = slotType
  if item.bLegitGid then
    req.prop_gid = item.gid
  else
    req.prop_gid = 0
  end
  req.prop_id = item.id

  local function fOnUpdatePresetRes(res)
    if res.result == 0 then
      loginfo("[ ArmedForce MP ]------------------------_InternalSavePagePresetItemReq")
      local targetPreset = res.target_preset
      local mpBagId = targetPreset.bag_id
      self._mapMPBagId2Props[mpBagId] = targetPreset.mp_props
      self.Events.evtMPPresetPageItemChanged:Invoke(mpBagId, armId)
      self:_CheckIsCurUsedBagChanged(mpBagId)
    else
      loginfo("[ ArmedForce MP ]------------------------Can not DoSavePagePresetItemReq")
    end
    if fOnUpdatePresetCallback then
      fOnUpdatePresetCallback(res)
    end
  end

  logwarning("[ ArmedForce MP ]------------------------_InternalSavePagePresetItemReq 请求保存 mpBagId:", mpBagId, "slotType:", slotType, "item id:", item.id)
  req:Request(fOnUpdatePresetRes, {bEnableHighFrequency = true})
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 172-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_InternalSaveAllPagePresetItemReq]
ArmedForceServer.InternalSaveAllPagePresetItemReq = function(self, mpBagId, slotType, item)
  local req = pb.CSMPDepositUpdateAllPresetReq:New()
  req.target_pos = slotType
  if item.bLegitGid then
    req.prop_gid = item.gid
  else
    req.prop_gid = 0
  end
  req.prop_id = item.id

  local function fOnUpdateAllPresetRes(res)
    if res.result == 0 then
      loginfo("[ ArmedForce MP ]------------------------_InternalSaveAllPagePresetItemReq")
      local target_presets = res.target_presets
      for idx, targetPreset in pairs(target_presets) do
        local mpBagId = targetPreset.bag_id
        local armId, pageIdx, expertId = self:DecMPBagId(mpBagId)
        self._mapMPBagId2Props[mpBagId] = targetPreset.mp_props
        self.Events.evtMPPresetPageItemChanged:Invoke(mpBagId, armId)
        self:_CheckIsCurUsedBagChanged(mpBagId)
      end
    else
      loginfo("[ ArmedForce MP ]------------------------Can not DoSaveAllPagePresetItemReq")
    end
  end

  req:Request(fOnUpdateAllPresetRes)
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 207-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_InternalGetMPPresetItemByPageAndPos]
ArmedForceServer.InternalGetMPPresetItemByPageAndPos = function(self, mpBagId, pos)
  local armId, pageIdx, expertId = self:DecMPBagId(mpBagId)
  local props = self._mapMPBagId2Props[mpBagId]
  if props then
    for k, v in ipairs(props) do
      if v.pos_id == pos then
        local mpItem = Server.InventoryServer:GetItemByGid(v.prop_gid, ESlotGroup.MPApply)
        if mpItem then
          local mpPresetItem = simpleclone(mpItem, true)
          return mpPresetItem
        else
          loginfo("[ ArmedForce MP ]------------------------_InternalGetMPPresetItemByPageAndPos 配置的item没有在MP仓库中找到 gid:", v.prop_gid, v.pos_id)
          return mpItem
        end
      end
    end
  end
  return nil
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_InternalGetModifyPropInfoByExpertBagIdAndGid]
ArmedForceServer.InternalGetModifyPropInfoByExpertBagIdAndGid = function(self, mpBagId, gid)
  return nil
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 236-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetMPCurTempPageIdx]
ArmedForceServer.SetMPCurTempPageIdx = function(self, curMPTempPageIdx)
  self._curMPTempPageIdx = curMPTempPageIdx
  local curMPArmId = self:GetMPArmedForceId()
  local mpBagId = self:GenMPBagId(curMPArmId, curMPTempPageIdx, self._curMPTempExpertId)
  self:_ApplyCurrentPresetToInv(mpBagId)
  self.Events.evtMPTempPageIdxChanged:Invoke(curMPTempPageIdx)
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 244-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetMPCurTempExpertId]
ArmedForceServer.SetMPCurTempExpertId = function(self, curMPTempExpertId)
  if curMPTempExpertId ~= nil then
    self._curMPTempExpertId = curMPTempExpertId
    local curMPArmId = self:GetMPArmedForceId()
    local expertId = self._curMPTempExpertId
    local mpBagId = self:GenMPBagId(curMPArmId, self._curMPTempPageIdx, expertId)
    self:_ApplyCurrentPresetToInv(mpBagId)
    self.Events.evtMPTempExpertIdChanged:Invoke(curMPTempExpertId)
  else
    logerror("ArmedForceServer:SetMPCurTempExpertId curMPTempExpertId is nil, 干员和专家数据可能混乱,配装将使用旧数据")
  end
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 258-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ApplyCurrentPresetToInvOnDataUpdated]
ArmedForceServer.ApplyCurrentPresetToInvOnDataUpdated = function(self)
  local curMPArmId = self:GetMPArmedForceId()
  local expertId = self._curMPTempExpertId
  local mpBagId = self:GenMPBagId(curMPArmId, self._curMPTempPageIdx, expertId)
  self:_ApplyCurrentPresetToInv(mpBagId)
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 266-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_ApplyCurrentPresetToInv]
ArmedForceServer.ApplyCurrentPresetToInv = function(self, mpBagId)
  if self._cachedMpBagId ~= mpBagId then
    local props = self._mapMPBagId2Props[mpBagId]
    if props then
      Server.InventoryServer:DoApplyMPItemsByProps(props)
      self._cachedMpBagId = mpBagId
    else
      logwarning("[ ArmedForce MP ]------------------------当前MP props is nil", mpBagId)
    end
  end
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 279-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_CheckIsCurUsedBagChanged]
ArmedForceServer.CheckIsCurUsedBagChanged = function(self, mpBagId)
  local armId, pageIdx, expertId = self:DecMPBagId(mpBagId)
  local curMPTempPageIdx = self:GetMPCurTempPageIdx()
  local curMPArmId = self:GetMPArmedForceId()
  if DefaultEBagIdType == EBagIdType.ExpertId then
    if curMPArmId == armId and curMPTempPageIdx == pageIdx and self._curMPTempExpertId == expertId then
      self._cachedMpBagId = nil
      self:SetMPCurTempPageIdx(curMPTempPageIdx)
    end
  elseif DefaultEBagIdType == EBagIdType.ArmId and curMPArmId == armId and curMPTempPageIdx == pageIdx then
    self._cachedMpBagId = nil
    self:SetMPCurTempPageIdx(curMPTempPageIdx)
  end
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 298-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_InternalUpdateUsedMPExpertIdChanged]
ArmedForceServer.InternalUpdateUsedMPExpertIdChanged = function(self, mpExpertId)
  if mpExpertId ~= nil then
    local armId = self:GenArmIdByExpertId(mpExpertId)
    local curDefaultPageIdx
    if DefaultEBagIdType == EBagIdType.ExpertId and mpExpertId and self._mapMPExpertId2DefaultPageIdx[mpExpertId] then
      curDefaultPageIdx = self._mapMPExpertId2DefaultPageIdx[mpExpertId]
    end
    if curDefaultPageIdx == nil then
      curDefaultPageIdx = self._mapMPArmdId2DefaultPageIdx[armId]
    end
    local curMPArmId = self:GetMPArmedForceId()
    if curMPArmId ~= armId then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum["MPOperatorId" .. curMPArmId])
    end
    local mpBagId = self:GenMPBagId(armId, curDefaultPageIdx, mpExpertId)
    self:_ApplyCurrentPresetToInv(mpBagId)
    if self._curMPTempExpertId ~= mpExpertId then
      self._curMPTempExpertId = mpExpertId
      self.Events.evtMPTempExpertIdChanged:Invoke(mpExpertId)
      self.Events.evtMPTempPageIdxChanged:Invoke(curDefaultPageIdx)
    else
      self._curMPTempPageIdx = curDefaultPageIdx
      self.Events.evtMPTempPageIdxChanged:Invoke(curDefaultPageIdx)
    end
  else
    logerror("ArmedForceServer:_InternalUpdateUsedMPExpertIdChanged curMPTempExpertId is nil, 干员和专家数据可能混乱,配装将使用旧数据")
  end
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 347-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_OnPostMPDataChange]
ArmedForceServer.OnPostMPDataChange = function(self, change)
  self:ProcessCSMPPresetDataChange(change, true)
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 352-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:ProcessCSMPPresetDataChange]
ArmedForceServer.ProcessCSMPPresetDataChange = function(self, change, bInvokeEvent)
  if change == nil then
    return
  end
  self:_InternalProcessCSMPPresetChanges(change.preset_changes, bInvokeEvent)
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 359-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_InternalProcessCSMPPresetChanges]
ArmedForceServer.InternalProcessCSMPPresetChanges = function(self, preset_changes, bInvokeEvent)
  if preset_changes and next(preset_changes) then
    for _, mpPresetChange in ipairs(preset_changes) do
      if mpPresetChange == nil then
        return
      end
      local mpBagId = mpPresetChange.bag_id
      local oldPropPosList = simpleclone(self._mapMPBagId2Props[mpBagId])
      for _, propPos in ipairs(mpPresetChange.mp_props) do
        local bFound = false
        for idx, oldPropPos in ipairs(oldPropPosList) do
          if propPos.pos_id == oldPropPos.pos_id and not bFound then
            declare_if_nil(self._mapMPBagId2Props, mpBagId, {})
            self._mapMPBagId2Props[mpBagId][idx] = propPos
            if propPos.pos_id == ESlotType.MP_MeleeWeapon then
              loginfo("[ ArmedForce MP AddDeleteTest ]------------------------_InternalProcessCSMPPresetChanges", propPos.pos_id, propPos.prop_gid, " pos_id 145, propPos:", propPos, "oldPropPos:", oldPropPos.pos_id, "bFound:", bFound, "mpBagId:", mpBagId)
            end
            bFound = true
          end
        end
        if not bFound then
          declare_if_nil(self._mapMPBagId2Props, mpBagId, {})
          table.insert(self._mapMPBagId2Props[mpBagId], propPos)
        end
      end
      if not bInvokeEvent then
        return
      end
      local armId, pageIdx, expertId = self:DecMPBagId(mpBagId)
      self.Events.evtMPPresetPageItemChanged:Invoke(mpBagId, armId)
      self:_CheckIsCurUsedBagChanged(mpBagId)
    end
  else
    if not bInvokeEvent then
      return
    end
    local curMPArmId = self:GetMPArmedForceId()
    local expertId = self._curMPTempExpertId
    local mpBagId = self:GenMPBagId(curMPArmId, self._curMPTempPageIdx, expertId)
    local armId, pageIdx, expertId = self:DecMPBagId(mpBagId)
    self.Events.evtMPPresetPageItemChanged:Invoke(mpBagId, armId)
    self:_CheckIsCurUsedBagChanged(mpBagId)
  end
end

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 416-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_InternalGetModifyPropInfoByExpertBagIdAndWeaponId]
ArmedForceServer.InternalGetModifyPropInfoByExpertBagIdAndWeaponId = function(self, expertBagId, weaponId)
  return nil
end

return ArmedForceServer
