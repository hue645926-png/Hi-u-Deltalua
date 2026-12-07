-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmedForceServer
-- Debug sources: @ArmedForceServer_ExpertLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceServer = {}

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 36-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetMPExpertId]
ArmedForceServer.SetMPExpertId = function(self, mpExpertId)
  loginfo("[ ArmedForce MP ]------------------------SetMPExpertId(mpExpertId)", mpExpertId)
  if self._curMPUsedExpertId ~= mpExpertId then
    self._curMPUsedExpertId = mpExpertId
    self.Events.evtMPUsedExpertIdChanged:Invoke(mpExpertId)
    self:OnUsedMPExpertIdChanged(mpExpertId)
    loginfo("[ ArmedForce MP ]------------------------SetMPExpertId(mpExpertId)", mpExpertId)
  end
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetMPExpertId]
ArmedForceServer.GetMPExpertId = function(self)
  return self._curMPUsedExpertId
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 53-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetSOLExpertId]
ArmedForceServer.SetSOLExpertId = function(self, solExpertId)
  if self._curSOLUsedExpertId ~= solExpertId then
    self._curSOLUsedExpertId = solExpertId
    self.Events.evtSOLUsedExpertIdChanged:Invoke(solExpertId)
  end
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetSOLArmedForceId]
ArmedForceServer.GetSOLArmedForceId = function(self)
  local armId = self:GenArmIdByExpertId(self._curSOLUsedExpertId)
  return armId
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 68-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetSkillInfoBySkillId]
ArmedForceServer.GetSkillInfoBySkillId = function(self, skillId)
  local armedForceMode = self:GetCurArmedForceMode()
  if self._mapModeSkillId2Info[armedForceMode] == nil then
    for k, skillInfo in pairs(self.skillDataTable) do
      local armedForceMode = skillInfo.GameMode == 1 and EArmedForceMode.SOL or EArmedForceMode.MP
      declare_if_nil(self._mapModeSkillId2Info, armedForceMode, {})
      self._mapModeSkillId2Info[armedForceMode][skillInfo.SkillID] = skillInfo
    end
  end
  if self._mapModeSkillId2Info[armedForceMode][skillId] then
    return self._mapModeSkillId2Info[armedForceMode][skillId]
  else
    logerror("所配置的SkillID", skillId, "尚未在Skill表中配置技能信息")
    return nil
  end
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 89-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:UpdateExpertHeroInfos]
ArmedForceServer.UpdateExpertHeroInfos = function(self, solExpertHeroInfo, mpExpertHeroInfo)
  if solExpertHeroInfo then
    self:_UpdateSOLExpertData(solExpertHeroInfo)
    self.mapMode2ExpertHeroInfo[solExpertHeroInfo.armedForceMode] = solExpertHeroInfo
  end
  if mpExpertHeroInfo then
    self:_UpdateMPExpertData(mpExpertHeroInfo)
    self.mapMode2ExpertHeroInfo[mpExpertHeroInfo.armedForceMode] = mpExpertHeroInfo
  end
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_UpdateSOLExpertData]
ArmedForceServer.UpdateSOLExpertData = function(self, solExpertHeroInfo)
  self:SetSOLExpertId(solExpertHeroInfo.expertId)
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:_UpdateMPExpertData]
ArmedForceServer.UpdateMPExpertData = function(self, mpExpertHeroInfo)
  self:SetMPExpertId(mpExpertHeroInfo.expertId)
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 111-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:IsArmedPropEquiped]
ArmedForceServer.IsArmedPropEquiped = function(self, checkPropId, armedForceSlotType)
  local armedForceMode = self:GetCurArmedForceMode()
  local expertData = self.mapMode2ExpertHeroInfo[armedForceMode].expertData
  local usedArmPropId
  if armedForceMode == EArmedForceMode.MP then
    if armedForceSlotType == ESlotType.MP_ArmedForceProp1 then
      usedArmPropId = expertData.armed_prop1.id
    elseif armedForceSlotType == ESlotType.MP_ArmedForceProp2 then
      usedArmPropId = expertData.armed_prop2.id
    end
  end
  return usedArmPropId and usedArmPropId == checkPropId
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 129-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:BuildItemByArmedForceProp]
ArmedForceServer.BuildItemByArmedForceProp = function(self, armedForceProp)
  local item = ItemBase:NewIns(armedForceProp.prop.id, 1, armedForceProp.prop.gid)
  item:SetRawPropInfo(armedForceProp.prop)
  if not armedForceProp.is_unlock then
    item:ClientSetNum(0)
  end
  return item
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 139-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:TryGetNewItemByArmSlotType]
ArmedForceServer.TryGetNewItemByArmSlotType = function(self, armedForceSlotType)
  if ItemHelperTool.IsArmedForceUniqueSlotType(armedForceSlotType) then
    local equipedArmProp, expertData, armedForcePropPool
    if armedForceSlotType == ESlotType.MP_ArmedForceProp1 then
      if self.mapMode2ExpertHeroInfo[EArmedForceMode.MP] == nil then
        return
      end
      expertData = self.mapMode2ExpertHeroInfo[EArmedForceMode.MP].expertData
      equipedArmProp = expertData and expertData.armed_prop1 or nil
      armedForcePropPool = expertData and expertData.armed_prop_pool1 or nil
    elseif armedForceSlotType == ESlotType.MP_ArmedForceProp2 then
      if self.mapMode2ExpertHeroInfo[EArmedForceMode.MP] == nil then
        return
      end
      expertData = self.mapMode2ExpertHeroInfo[EArmedForceMode.MP].expertData
      equipedArmProp = expertData and expertData.armed_prop2 or nil
      armedForcePropPool = expertData and expertData.armed_prop_pool2 or nil
    end
    if equipedArmProp and armedForcePropPool and next(armedForcePropPool) then
      local findArmProp
      for _, armProp in ipairs(armedForcePropPool) do
        if armProp.prop.id == equipedArmProp.id then
          findArmProp = armProp
        end
      end
      if findArmProp then
        return self:BuildItemByArmedForceProp(findArmProp)
      else
        return
      end
    else
      return
    end
  end
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 182-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckIsFitCurArmRule]
ArmedForceServer.CheckIsFitCurArmRule = function(self, itemId, slotType)
  local armedForceMode = self:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    return self:CheckIsFitCurMPArmRule(itemId, slotType)
  else
    return self:CheckIsFitCurSOLArmRule(itemId, slotType)
  end
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckIsFitCurSOLArmRule]
ArmedForceServer.CheckIsFitCurSOLArmRule = function(self, itemId, slotType)
  return true
end

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 196-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:CheckIsFitCurMPArmRule]
ArmedForceServer.CheckIsFitCurMPArmRule = function(self, itemId, slotType)
  if slotType == ESlotType.Hero then
    return true
  end
  if ItemHelperTool.IsMPArmedForceSlotType(slotType) then
    return true
  end
  if slotType == ESlotType.MP_MeleeWeapon then
    return true
  end
  local curMPArmId = self:GetMPArmedForceId()
  local curExpertId = self:GetMPCurTempExpertId()
  local fitArmIdList = Server.InventoryServer:GetMPFitArmIdListByItemId(itemId)
  local fitExpertIdList = Server.InventoryServer:GetMPFitExpertIdListByItemId(itemId)
  local fitPosList = Server.InventoryServer:GetMPFitPosListByItemId(itemId)
  if table.contains(fitPosList, slotType) and table.contains(fitArmIdList, curMPArmId) and table.contains(fitExpertIdList, curExpertId) then
    return true
  else
    declare_if_nil(logHasPrint, curExpertId, {})
    if logHasPrint[curExpertId][itemId] == nil then
      logwarning("[ MP Weapon Debug ] 当前道具不适用于当前所选兵种、干员和槽位规则，被过滤不再显示: curMPArmId curExpertId", curMPArmId, curExpertId, itemId, slotType)
      logHasPrint[curExpertId][itemId] = true
    end
    return false
  end
end

return ArmedForceServer
