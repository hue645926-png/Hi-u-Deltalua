-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage
-- Debug sources: @SubUIOwnerPackage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubUIOwnerPackage = {}

-- Original source @SubUIOwnerPackage.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:DoPoolReduction].<upvalue:logw>
SubUIOwnerPackage.DoPoolReduction = function(...)
  logwarning("[ SubUI 父子UI树分析 ] ", ...)
end

-- Original source @SubUIOwnerPackage.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:GetSubUI].<upvalue:loge>
SubUIOwnerPackage.GetSubUI = function(...)
  logerror("[ SubUI 父子UI树分析 ] ", ...)
end

-- Original source @SubUIOwnerPackage.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:DoPoolReduction].<upvalue:log>
SubUIOwnerPackage.DoPoolReduction__L25_29 = function(...)
  if not VersionUtil.IsShipping() then
    loginfo("[ SubUI 父子UI树分析 ] ", ...)
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 42-93.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:Ctor]
SubUIOwnerPackage.Ctor = function(self, ownerUIIns)
  self.weakOwnerUIIns = makeweak(ownerUIIns)
  self.ownerCName = ownerUIIns and ownerUIIns._cname or nil
  if ownerUIIns.UITokenID then
    self.UITokenID = ownerUIIns.UITokenID
  end
  self._wtCanvasStation = UDFCanvasPanel()
  self._wtCanvasStation:SetVisibility(ESlateVisibility.Hidden)
  RefUtil.AddRef(self._wtCanvasStation)
  self._exclusiveUINavIDList = {}
  self._preExclusiveIdx = 0
  self._mapUINavID2bHistory = {}
  self._mapTokenId2SubUIIns = setmetatable({}, weakmeta_value)
  self._mapTokenId2TokenInfo = {}
  self.mapUIId2PoolInstanceIdList = {}
  self._mapWeakParent2TokenIdExistMap = setmetatable({}, weakmeta_key)
end

-- Original source @SubUIOwnerPackage.lua, lines 98-153.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:IsAnyInsNeedResRef]
SubUIOwnerPackage.IsAnyInsNeedResRef = function(self, uiNavID)
  local bOwnerValid = self:IsOwnerValid()
  if not bOwnerValid then
    return false
  end
  local uiTokenID = self.UITokenID
  if uiTokenID and Facade.UIManager:IsLuaPendingKill(uiTokenID) then
    return false
  end
  local instanceIdList = self.mapUIId2PoolInstanceIdList and self.mapUIId2PoolInstanceIdList[uiNavID] or nil
  local bDeactiveExist = instanceIdList and 0 < #instanceIdList
  if bDeactiveExist then
    if bLogPrint and not VersionUtil.IsShipping() and ALIVE_COUNT_CLEAR_SUBUI_LOG then
      local uiSettings = UITable[uiNavID]
      if uiSettings then
        logwarning("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef instanceIdList Exist SubUI subUIPackIns > 0 ", uiSettings.FullPath, self.ownerCName)
      end
    end
    return bDeactiveExist
  end
  if self._mapTokenId2SubUIIns and next(self._mapTokenId2SubUIIns) and self.mapUINavID2GidBase then
    local curGid = self.mapUINavID2GidBase[uiNavID]
    if curGid and type(curGid) == "number" then
      for i = 1, curGid do
        local tokenId = SubUIHelper.Encode2TokenId(uiNavID, curGid)
        local uiIns = self._mapTokenId2SubUIIns[tokenId]
        if not is_ui_invalid(uiIns) then
          if bLogPrint and not VersionUtil.IsShipping() and ALIVE_COUNT_CLEAR_SUBUI_LOG then
            local uiSettings = UITable[uiNavID]
            if uiSettings then
              logwarning("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef self._mapTokenId2SubUIIns Exist SubUI subUIPackIns > 0 ", uiSettings.FullPath, self.ownerCName)
            end
          end
          return true
        end
      end
    end
  end
  if self._mapUINavID2bHistory and self._mapUINavID2bHistory[uiNavID] then
    if bLogPrint and not VersionUtil.IsShipping() and ALIVE_COUNT_CLEAR_SUBUI_LOG then
      local uiSettings = UITable[uiNavID]
      if uiSettings then
        logwarning("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef self._mapUINavID2bHistory Exist SubUI subUIPackIns > 0 ", uiSettings.FullPath, self.ownerCName)
      end
    end
    return true
  end
  return false
end

-- Original source @SubUIOwnerPackage.lua, lines 155-162.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:IsOwnerValid]
SubUIOwnerPackage.IsOwnerValid = function(self)
  local ownerUIIns = getfromweak(self.weakOwnerUIIns)
  local bValid = ownerUIIns and not hasdestroy(ownerUIIns) and isvalid(ownerUIIns)
  if not bValid then
    logw("IsOwnerValid() Owner已经失效 ownerUIIns:", ownerUIIns, "subUIOwnerPackIns", bValid)
  end
  return bValid
end

-- Original source @SubUIOwnerPackage.lua, lines 164-174.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:SetNewOwner]
SubUIOwnerPackage.SetNewOwner = function(self, newOwnerUIIns)
  local bValid = newOwnerUIIns and not hasdestroy(newOwnerUIIns) and isvalid(newOwnerUIIns)
  if not bValid then
    logw("SetNewOwner() Owner已经失效 newOwnerUIIns:", newOwnerUIIns, "subUIOwnerPackIns", bValid)
  else
    self.weakOwnerUIIns = makeweak(newOwnerUIIns)
    self.ownerCName = newOwnerUIIns and newOwnerUIIns._cname or nil
    logw("SetNewOwner(newOwnerUIIns) newOwnerUIIns:", newOwnerUIIns, self.ownerCName)
  end
  return bValid
end

-- Original source @SubUIOwnerPackage.lua, lines 177-223.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:Reset]
SubUIOwnerPackage.Reset = function(self)
  self:UnRegSwitchSubUI()
  SubUIHelper.ClearGid(self)
  self._mapTokenId2TokenInfo = {}
  self.mapUIId2PoolInstanceIdList = {}
  self._mapWeakParent2TokenIdExistMap = setmetatable({}, weakmeta_key)
  local needReleaseSubUIInsList = {}
  for tokenId, subUIIns in pairs(self._mapTokenId2SubUIIns) do
    if not hasdestroy(subUIIns) and isvalid(subUIIns) then
      if subUIIns.RemoveOpenCallBack then
        subUIIns:RemoveOpenCallBack(self._OnPackSubUIOpened, self)
      end
      if subUIIns.RemoveCloseCallBack then
        subUIIns:RemoveCloseCallBack(self._OnPackSubUIMuted, self)
      end
      table.insert(needReleaseSubUIInsList, subUIIns)
    end
  end
  for _, subUIIns in ipairs(needReleaseSubUIInsList) do
    local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
    local aliveTokenID = subUIIns.UITokenID and subUIIns.UITokenID or InvalidTokenID
    local uiNavID = subUIIns.UINavID and subUIIns.UINavID or InvalidUINavID
    log("[ UIResRef ] SubOwnerPackRefEnd 父Owner UITokenID: ", ownerInfoStr, "SubUIOwnerPack:Destroy()", subUIIns, "Detach Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
    Facade.UIManager:CloseUI(subUIIns)
  end
  self._mapTokenId2SubUIIns = setmetatable({}, weakmeta_value)
  if not self:IsOwnerValid() then
    logw("Reset() but ownerUIIns is not valid")
  end
  if self._wtCanvasStation then
    UILightWidget.PureClearChildren(self._wtCanvasStation)
  end
  self._mapUINavID2bHistory = {}
end

-- Original source @SubUIOwnerPackage.lua, lines 225-231.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:Destroy]
SubUIOwnerPackage.Destroy = function(self)
  self:Reset()
  if isvalid(self._wtCanvasStation) and self._wtCanvasStation.Release then
    self._wtCanvasStation:Release()
  end
  self._wtCanvasStation = nil
end

-- Original source @SubUIOwnerPackage.lua, lines 237-247.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:RegSwitchSubUI]
SubUIOwnerPackage.RegSwitchSubUI = function(self, uiNavIDList)
  self._exclusiveUINavIDList = setdefault(uiNavIDList, {})
  log("当前栈UI实例", self._cname, self.UINavID, " 注册 *互斥* 子UI列表为 --------------------")
  for idx, uiNavID in ipairs(self._exclusiveUINavIDList) do
    log("-------互斥 SubUI", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "--------------------")
    local uiSettings = UITable[uiNavID]
    if uiSettings == nil or uiSettings.UILayer ~= EUILayer.Sub then
      loge("RegSwitchSubUI failed, 注册了无效的UINavID" .. tostring(uiNavID))
    end
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 253-260.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:UnRegSwitchSubUI]
SubUIOwnerPackage.UnRegSwitchSubUI = function(self)
  log("当前栈UI实例 UnRegSwitchSubUI", self._cname, self.UINavID, " 反注册 *互斥* 子UI列表 --------------------")
  for idx, uiNavID in ipairs(self._exclusiveUINavIDList) do
    local uiIns = self:RemoveSubUI(uiNavID, 1)
  end
  self._preExclusiveIdx = 0
  self._exclusiveUINavIDList = {}
end

-- Original source @SubUIOwnerPackage.lua, lines 269-290.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:SwitchSubUIByIndex]
SubUIOwnerPackage.SwitchSubUIByIndex = function(self, index, parent, ...)
  if self._preExclusiveIdx ~= 0 and self._preExclusiveIdx ~= index then
    local uiNavID = self._exclusiveUINavIDList[self._preExclusiveIdx]
    self:RemoveSubUI(uiNavID, 1)
    log("SwitchSubUIByIndex 当前[隐藏] *互斥* 子UI idx 为 ", self._preExclusiveIdx, "对应Group中UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID))
  end
  local uiIns
  if next(self._exclusiveUINavIDList) then
    local uiNavID = self._exclusiveUINavIDList[index]
    if uiNavID and UITable[uiNavID] then
      local targetIdx
      uiIns = self:_GetOrCreateSubUI(uiNavID, targetIdx, parent, EChildrenType.Exclusive, 1, ...)
      if uiIns then
        self._preExclusiveIdx = index
        log("SwitchSubUIByIndex 结束 当前[显示] *互斥* 子UI idx 为 ", index, "对应Group中UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID))
      end
    end
  end
  UIUtil.SetWidgetToParent_Full(uiIns, parent)
  return SubUIHelper.GetWeakObjTableByUIIns(self, uiIns), 0
end

-- Original source @SubUIOwnerPackage.lua, lines 298-302.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:AddSubUI]
SubUIOwnerPackage.AddSubUI = function(self, uiNavID, parent, instanceID, ...)
  local targetIdx
  local uiIns, instanceID = self:_GetOrCreateSubUI(uiNavID, targetIdx, parent, EChildrenType.Coexist, instanceID, ...)
  return SubUIHelper.GetWeakObjTableByUIIns(self, uiIns), instanceID
end

-- Original source @SubUIOwnerPackage.lua, lines 310-379.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:RemoveSubUI]
SubUIOwnerPackage.RemoveSubUI = function(self, uiNavID, instanceID, bForceHideWhenRemove)
  local uiIns, bReused, tokenId = self:_InternalGetChild(uiNavID, instanceID, false)
  local aliveTokenID = uiIns and uiIns.UITokenID and uiIns.UITokenID or InvalidTokenID
  local eChildrenType = EChildrenType.Coexist
  if table.contains(self._exclusiveUINavIDList, uiNavID) then
    eChildrenType = EChildrenType.Exclusive
  end
  local typeStr = eChildrenType == EChildrenType.Exclusive and ExclusiveStr or CoexistStr
  if is_ui_invalid(uiIns) then
    logw("复用 [隐藏]", typeStr, "RemoveSubUI 子UI 已经失活 或 从未创建 instanceID: Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
    return nil
  end
  if uiIns.Deactivate and rawget(uiIns, "_is_enable_") then
    trycall(uiIns.Deactivate, uiIns, true)
  end
  local oldParent = uiIns:GetParent()
  local targetIdx
  if isvalid(oldParent) and ULAI.IsSubClassOf(oldParent, UPanelWidget) then
    bForceHideWhenRemove = setdefault(bForceHideWhenRemove, true)
    if bForceHideWhenRemove and SubUIHelper.IsNoArrangeContainer(oldParent) and oldParent.CanHaveMultipleChildren and oldParent:CanHaveMultipleChildren() then
      log("复用 [隐藏]", typeStr, "RemoveSubUI 子UI bCanHaveMultipleChildren = true ## 隐藏 ## 逻辑开始 Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
    else
      log("复用 [隐藏]", typeStr, "RemoveSubUI 子UI bCanHaveMultipleChildren = false ## 中转 ## 逻辑开始 Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
      self:_InteralAddChild(uiIns, targetIdx, self._wtCanvasStation, tokenId, instanceID, eChildrenType)
    end
  else
    log("复用 [隐藏]", typeStr, "RemoveSubUI 子UI oldParent 无效,默认 ## 中转 ## 逻辑开始 Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
    self:_InteralAddChild(uiIns, targetIdx, self._wtCanvasStation, tokenId, instanceID, eChildrenType)
  end
  if eChildrenType == EChildrenType.Exclusive and self._exclusiveUINavIDList[self._preExclusiveIdx] == uiNavID then
    self._preExclusiveIdx = 0
  end
  if bReused then
    log("复用 [隐藏]", typeStr, "RemoveSubUI Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
  else
    log("新建 [隐藏]", typeStr, "RemoveSubUI Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
  end
  declare_if_nil(self.mapUIId2PoolInstanceIdList, uiNavID, {})
  if not table.contains(self.mapUIId2PoolInstanceIdList[uiNavID], instanceID) then
    table.insert(self.mapUIId2PoolInstanceIdList[uiNavID], instanceID)
    local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
    log("RemoveSubUI [ InstanceId Calc ] 父Owner UITokenID: ", ownerInfoStr, "放回Pool", instanceID, UIName2ID.GetBPKeyByID(uiNavID))
  end
  local weakUIIns = SubUIHelper.GetWeakObjTableByUIIns(self, uiIns)
  return weakUIIns, instanceID
end

-- Original source @SubUIOwnerPackage.lua, lines 388-391.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:AddSubUIAtIndex]
SubUIOwnerPackage.AddSubUIAtIndex = function(self, uiNavID, targetIdx, parent, instanceID, ...)
  local uiIns, instanceID = self:_GetOrCreateSubUI(uiNavID, targetIdx, parent, EChildrenType.Coexist, instanceID, ...)
  return SubUIHelper.GetWeakObjTableByUIIns(self, uiIns), instanceID
end

-- Original source @SubUIOwnerPackage.lua, lines 396-446.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:ReturnToStation]
SubUIOwnerPackage.ReturnToStation = function(self, uiNavID, instanceID)
  local uiIns, bReused, tokenId = self:_InternalGetChild(uiNavID, instanceID, false)
  local aliveTokenID = uiIns and uiIns.UITokenID and uiIns.UITokenID or InvalidTokenID
  local eChildrenType = EChildrenType.Coexist
  if table.contains(self._exclusiveUINavIDList, uiNavID) then
    eChildrenType = EChildrenType.Exclusive
  end
  local typeStr = eChildrenType == EChildrenType.Exclusive and ExclusiveStr or CoexistStr
  if is_ui_invalid(uiIns) then
    logw("复用 [隐藏]", typeStr, "ReturnToStation 子UI 已经失活 或 从未创建 Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
    return nil
  end
  if uiIns.Deactivate and rawget(uiIns, "_is_enable_") then
    trycall(uiIns.Deactivate, uiIns, true)
  end
  local targetIdx
  log("复用 [隐藏]", typeStr, "ReturnToStation 子UI 主动回到中转站 ## 中转 ## 逻辑开始 Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
  self:_InteralAddChild(uiIns, targetIdx, self._wtCanvasStation, tokenId, instanceID, eChildrenType)
  if eChildrenType == EChildrenType.Exclusive and self._exclusiveUINavIDList[self._preExclusiveIdx] == uiNavID then
    self._preExclusiveIdx = 0
  end
  if bReused then
    log("复用 [隐藏]", typeStr, "ReturnToStation Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
  else
    log("新建 [隐藏]", typeStr, "ReturnToStation Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
  end
  declare_if_nil(self.mapUIId2PoolInstanceIdList, uiNavID, {})
  if not table.contains(self.mapUIId2PoolInstanceIdList[uiNavID], instanceID) then
    table.insert(self.mapUIId2PoolInstanceIdList[uiNavID], instanceID)
    local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
    log("ReturnToStation [ InstanceId Calc ] 父Owner UITokenID: ", ownerInfoStr, "放回Pool", instanceID, UIName2ID.GetBPKeyByID(uiNavID))
  end
  return SubUIHelper.GetWeakObjTableByUIIns(self, uiIns), instanceID
end

-- Original source @SubUIOwnerPackage.lua, lines 451-489.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:RemoveSubUIByParent]
SubUIOwnerPackage.RemoveSubUIByParent = function(self, parent)
  if parent and isvalid(parent) then
    local tokenExistFlagMap = self._mapWeakParent2TokenIdExistMap[parent]
    if tokenExistFlagMap == nil then
      local count = UILightWidget.PureClearChildren(parent)
      log("RemoveSubUIByParent 清空容器下子UI列表 [UILightWidget.PureClearChildren] count: ", count)
      return
    end
    local needClearTokenIdList = {}
    for tokenId, bExist in pairs(tokenExistFlagMap) do
      if bExist then
        table.insert(needClearTokenIdList, tokenId)
      end
    end
    local count = 0
    local fOperationForSubUIIns = CreateCallBack(function(self, subUIIns, tokenId)
      local tokenInfo = self._mapTokenId2TokenInfo[tokenId]
      if tokenInfo then
        if subUIIns and not hasdestroy(subUIIns) then
          count = count + 1
          self:RemoveSubUI(tokenInfo.uiNavID, tokenInfo.instanceID)
          log("RemoveSubUIByParent 隐藏容器下子UI列表", " 当前uiIns: ", subUIIns, "uiNavID:", subUIIns.UINavID, " instanceID:", tokenInfo.instanceID, " parent:", parent)
        else
          log("RemoveSubUIByParent 隐藏容器下子UI列表 但UI失效")
        end
      else
        log("RemoveSubUIByParent 隐藏容器下子UI列表 但tokenInfo失效")
      end
    end, self)
    for _, needClearTokenId in ipairs(needClearTokenIdList) do
      self:_OnPackSubUIBeforeRemove_Step1(needClearTokenId, fOperationForSubUIIns)
    end
    log("RemoveSubUIByParent 隐藏容器下子UI列表 [tokenInfoList] count: ", count)
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 494-547.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:ClearSubUIByParent]
SubUIOwnerPackage.ClearSubUIByParent = function(self, parent)
  if parent and isvalid(parent) then
    local tokenExistFlagMap = self._mapWeakParent2TokenIdExistMap[parent]
    if tokenExistFlagMap == nil then
      local count = UILightWidget.PureClearChildren(parent)
      log("ClearSubUIByParent 清空容器下子UI列表 [UILightWidget.PureClearChildren] count: ", count)
      return
    end
    local needClearTokenIdList = {}
    for tokenId, bExist in pairs(tokenExistFlagMap) do
      if bExist then
        table.insert(needClearTokenIdList, tokenId)
      end
    end
    local count = 0
    local fOperationForSubUIIns = CreateCallBack(function(self, subUIIns, tokenId)
      local tokenInfo = self._mapTokenId2TokenInfo[tokenId]
      if tokenInfo then
        if subUIIns and not hasdestroy(subUIIns) then
          count = count + 1
          if subUIIns.RemoveOpenCallBack then
            subUIIns:RemoveOpenCallBack(self._OnPackSubUIOpened, self)
          end
          if subUIIns.RemoveCloseCallBack then
            subUIIns:RemoveCloseCallBack(self._OnPackSubUIMuted, self)
          end
          local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
          local aliveTokenID = subUIIns and subUIIns.UITokenID and subUIIns.UITokenID or InvalidTokenID
          local uiNavID = subUIIns.UINavID and subUIIns.UINavID or InvalidUINavID
          log("[ UIResRef ] SubOwnerPackRefEnd 父Owner UITokenID: ", ownerInfoStr, "ClearSubUIByParent", parent, " 当前uiIns: ", subUIIns, "Detach Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", tokenInfo.instanceID)
          Facade.UIManager:CloseUI(subUIIns)
        else
          log("ClearSubUIByParent 清空容器下子UI列表 但UI失效")
        end
      else
        log("ClearSubUIByParent 清空容器下子UI列表 但tokenInfo失效")
      end
    end, self)
    for _, needClearTokenId in ipairs(needClearTokenIdList) do
      self:OnPackSubUIClearedByTokenId(needClearTokenId, fOperationForSubUIIns)
    end
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 553-559.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:RemoveAllSubUI]
SubUIOwnerPackage.RemoveAllSubUI = function(self)
  log("RemoveAllSubUI() start 隐藏 所有Owner下的子UI, 此接口谨慎使用")
  for parent, tokenExistFlagMap in pairs(self._mapWeakParent2TokenIdExistMap) do
    self:RemoveSubUIByParent(parent)
  end
  log("RemoveAllSubUI() end 隐藏 所有Owner下的子UI, 此接口谨慎使用")
end

-- Original source @SubUIOwnerPackage.lua, lines 565-588.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:ClearAllSubUI]
SubUIOwnerPackage.ClearAllSubUI = function(self)
  log("ClearAllSubUI() start 真关闭 所有Owner下的子UI, 此接口谨慎使用", self.ownerCName)
  for parent, tokenExistFlagMap in pairs(self._mapWeakParent2TokenIdExistMap) do
    self:ClearSubUIByParent(parent)
  end
  self._mapTokenId2TokenInfo = {}
  self.mapUIId2PoolInstanceIdList = {}
  self._mapWeakParent2TokenIdExistMap = setmetatable({}, weakmeta_key)
  self._mapTokenId2SubUIIns = setmetatable({}, weakmeta_value)
  if not self:IsOwnerValid() then
    logw("ClearAllSubUI() but ownerUIIns is not valid")
  end
  if self._wtCanvasStation then
    UILightWidget.PureClearChildren(self._wtCanvasStation)
  end
  log("ClearAllSubUI() end 真关闭 所有Owner下的子UI, 此接口谨慎使用", self.ownerCName)
end

-- Original source @SubUIOwnerPackage.lua, lines 591-605.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:PreReleaseSubUIPack]
SubUIOwnerPackage.PreReleaseSubUIPack = function(self)
  log("PreReleaseSubUIPack() start 预释放 所有Owner下的[游离]子UI并清理OwnerPack关联, 父子关系去重, 此接口谨慎使用", self.ownerCName)
  self:TryFastReleaseResidueChildren()
  self._mapTokenId2TokenInfo = {}
  self.mapUIId2PoolInstanceIdList = {}
  self._mapWeakParent2TokenIdExistMap = setmetatable({}, weakmeta_key)
  self._mapTokenId2SubUIIns = setmetatable({}, weakmeta_value)
  self:Release()
  log("PreReleaseSubUIPack() end 预释放 所有Owner下的[游离]子UI并清理OwnerPack关联, 父子关系去重, 此接口谨慎使用", self.ownerCName)
end

-- Original source @SubUIOwnerPackage.lua, lines 608-626.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:GetResidueSubUIList]
SubUIOwnerPackage.GetResidueSubUIList = function(self)
  local residueSubUIInsList = {}
  if self._mapTokenId2SubUIIns and self.mapUIId2PoolInstanceIdList then
    for uiNavID, poolInstanceIdList in pairs(self.mapUIId2PoolInstanceIdList) do
      for idx, instanceID in pairs(poolInstanceIdList) do
        if instanceID then
          local tokenId = SubUIHelper.Encode2TokenId(uiNavID, instanceID)
          if tokenId then
            local subUIIns = self._mapTokenId2SubUIIns[tokenId]
            if subUIIns then
              table.insert(residueSubUIInsList, subUIIns)
            end
          end
        end
      end
    end
  end
  return residueSubUIInsList
end

-- Original source @SubUIOwnerPackage.lua, lines 628-637.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:TryFastReleaseResidueChildren]
SubUIOwnerPackage.TryFastReleaseResidueChildren = function(self)
  local residueSubUIInsList = self:GetResidueSubUIList()
  for _, subUIIns in ipairs(residueSubUIInsList) do
    if isvalid(subUIIns) and not hasdestroy(subUIIns) then
      releaseobject(subUIIns)
      logw("PreReleaseOnUnBindLuaRefs 释放 [游离] 子UI", subUIIns, " UINavID为 ", subUIIns.UINavID, UIName2ID.GetBPKeyByID(subUIIns.UINavID), "instanceID ", subUIIns.instanceID)
    end
  end
  return residueSubUIInsList
end

-- Original source @SubUIOwnerPackage.lua, lines 646-667.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:GetSubUI]
SubUIOwnerPackage.GetSubUI__L646_667 = function(self, uiNavID, instanceID)
  local uiIns, bReused, tokenId = self:_InternalGetChild(uiNavID, instanceID, false)
  local aliveTokenID = uiIns and uiIns.UITokenID and uiIns.UITokenID or InvalidTokenID
  local eChildrenType = EChildrenType.Coexist
  if table.contains(self._exclusiveUINavIDList, uiNavID) then
    eChildrenType = EChildrenType.Exclusive
  end
  local typeStr = eChildrenType == EChildrenType.Exclusive and ExclusiveStr or CoexistStr
  if is_ui_invalid(uiIns) then
    loge("复用 [查询]", typeStr, uiIns, "子UI 已经失活 Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
    return nil
  end
  if bReused then
    log("复用 [查询]", typeStr, uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
  else
    log("新建 [查询]", typeStr, uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
  end
  return SubUIHelper.GetWeakObjTableByUIIns(self, uiIns), instanceID
end

-- Original source @SubUIOwnerPackage.lua, lines 669-671.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:GetSubUINavIDByIndex]
SubUIOwnerPackage.GetSubUINavIDByIndex = function(self, index)
  return self._exclusiveUINavIDList[index]
end

-- Original source @SubUIOwnerPackage.lua, lines 673-684.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:TryFastReleaseChildren]
SubUIOwnerPackage.TryFastReleaseChildren = function(self)
  if self._mapTokenId2SubUIIns == nil then
    return
  end
  for key, value in pairs(self._mapTokenId2SubUIIns) do
    if isvalid(value) and not hasdestroy(value) then
      releaseobject(value)
    end
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 693-714.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_GetOrCreateSubUI]
SubUIOwnerPackage.GetOrCreateSubUI = function(self, uiNavID, targetIdx, parent, eChildrenType, instanceID, ...)
  eChildrenType = setdefault(eChildrenType, EChildrenType.Coexist)
  local typeStr = eChildrenType == EChildrenType.Exclusive and ExclusiveStr or CoexistStr
  local instanceID = eChildrenType == EChildrenType.Exclusive and 1 or setdefault(instanceID, SubUIHelper.GenInsGid(self, uiNavID))
  local uiIns, bReused, tokenId = self:_InternalGetChild(uiNavID, instanceID, true, ...)
  local aliveTokenID = uiIns and uiIns.UITokenID and uiIns.UITokenID or InvalidTokenID
  if is_ui_invalid(uiIns) then
    local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
    loge("父Owner UITokenID: ", ownerInfoStr, "新建和复用 [显示]", typeStr, "子UI 失败 Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
    return nil, 0
  else
    if bReused then
      if uiIns.lifeTimes == nil then
        uiIns.lifeTimes = 0
      end
      uiIns.lifeTimes = uiIns.lifeTimes + 1
    end
    self:_CallLifeCircle(uiNavID, targetIdx, parent, eChildrenType, instanceID, uiIns, bReused, tokenId, ...)
    return uiIns, instanceID
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 722-760.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_InternalGetChild]
SubUIOwnerPackage.InternalGetChild = function(self, uiNavID, instanceID, bInstanceIfNotCached, ...)
  local tokenId = SubUIHelper.Encode2TokenId(uiNavID, instanceID)
  local uiIns = self._mapTokenId2SubUIIns[tokenId]
  local mark4DeleteTimer = self.mapWeakSubUI2TimerHandle and self.mapWeakSubUI2TimerHandle[uiIns] or nil
  local bMarkDelete = false
  if bInstanceIfNotCached then
    bMarkDelete = mark4DeleteTimer ~= nil
  end
  if not is_ui_invalid(uiIns) and not bMarkDelete then
    return uiIns, true, tokenId
  elseif bMarkDelete and not VersionUtil.IsShipping() then
    local aliveTokenID = uiIns and uiIns.UITokenID and uiIns.UITokenID or InvalidTokenID
    loge("注意 此子UI正在被标记删除，不可复用", uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
  end
  if not bInstanceIfNotCached then
    log("子UI UINavID为 ", uiNavID, " 无缓存时是否需要新建: ", bInstanceIfNotCached)
    return nil, false, tokenId
  end
  uiIns = Facade.UIManager:CreateSubUI(uiNavID, ...)
  local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
  local aliveTokenID = uiIns and uiIns.UITokenID and uiIns.UITokenID or InvalidTokenID
  logw("[ UIResRef ] SubOwnerPackRefStart 父Owner UITokenID: ", ownerInfoStr, "新建子UI成功 Attach Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), " 关联 UITokenID <-> instanceID ", instanceID)
  self._mapUINavID2bHistory[uiNavID] = true
  if uiIns then
    uiIns.__subTokenId = tokenId
    uiIns:AddOpenCallBack(self._OnPackSubUIOpened, self)
    uiIns:AddCloseCallBack(self._OnPackSubUIMuted, self)
    self:_OnPackSubUICreated(tokenId, uiNavID, instanceID, uiIns)
  end
  return uiIns, false, tokenId
end

-- Original source @SubUIOwnerPackage.lua, lines 762-773.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_InternalCreateTokenInfo]
SubUIOwnerPackage.InternalCreateTokenInfo = function(self, tokenId, uiNavID, instanceID, uiIns)
  local tokenInfo = {
    uiNavID = uiNavID,
    instanceID = instanceID,
    eChildrenType = EChildrenType.Coexist,
    weakParentTable = nil,
    oriVisibility = uiIns.Visibility
  }
  self._mapTokenId2TokenInfo[tokenId] = tokenInfo
  return tokenInfo
end

-- Original source @SubUIOwnerPackage.lua, lines 776-781.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_OnPackSubUICreated]
SubUIOwnerPackage.OnPackSubUICreated = function(self, tokenId, uiNavID, instanceID, uiIns)
  self._mapTokenId2SubUIIns[tokenId] = uiIns
  self:_InternalCreateTokenInfo(tokenId, uiNavID, instanceID, uiIns)
end

-- Original source @SubUIOwnerPackage.lua, lines 783-805.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_OnPackSubUIOpened]
SubUIOwnerPackage.OnPackSubUIOpened = function(self, subUIIns)
  if not is_ui_invalid(subUIIns) then
    local tokenId = subUIIns.__subTokenId
    local instanceID = SubUIHelper.DecodeTokenIDInstanceID(tokenId)
    local uiNavID = SubUIHelper.DecodeByTokenId(tokenId, instanceID)
    log("[ 创建和Construct Debug ] _OnPackSubUIOpened() 子UI被打开 ------ start -------", subUIIns, tokenId, instanceID, UIName2ID.GetBPKeyByID(uiNavID))
    if self._mapTokenId2SubUIIns[tokenId] == nil then
      local parent = subUIIns:GetParent()
      local oriTokenInfo = self._mapTokenId2TokenInfo[tokenId]
      if not is_ui_invalid(parent) then
        if oriTokenInfo ~= nil then
          self:_OnPackSubUIAddToParent(subUIIns, parent, tokenId, instanceID, oriTokenInfo.eChildrenType)
        else
          self:_OnPackSubUIAddToParent(subUIIns, parent, tokenId, instanceID, EChildrenType.Coexist)
        end
        loge("[ 创建和Construct Debug ] _OnPackSubUIOpened() 子UI被打开并执行tokenInfo存储 ------ _OnPackSubUIAddToParent -------", subUIIns, tokenId, instanceID, UIName2ID.GetBPKeyByID(uiNavID))
      end
    end
    log("[ 创建和Construct Debug ] _OnPackSubUIOpened() 子UI被打开 ------ end -------", subUIIns, tokenId, instanceID, UIName2ID.GetBPKeyByID(uiNavID))
  else
    log("[ 创建和Construct Debug ] _OnPackSubUIOpened() 子UI被打开 ------ start - end ------- 失败 subUIIns无效", subUIIns)
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 807-830.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_OnPackSubUIMuted]
SubUIOwnerPackage.OnPackSubUIMuted = function(self, subUIIns)
  local needClearTokenIdList = {}
  for tokenId, findSubUIIns in pairs(self._mapTokenId2SubUIIns) do
    if findSubUIIns == subUIIns then
      table.insert(needClearTokenIdList, tokenId)
    end
  end
  local tokenId = subUIIns.__subTokenId
  local instanceID = SubUIHelper.DecodeTokenIDInstanceID(tokenId)
  local uiNavID = SubUIHelper.DecodeByTokenId(tokenId, instanceID)
  log("[ 创建和Construct Debug ] _OnPackSubUIMuted() 子UI被关闭 ------ start -------", subUIIns, tokenId, instanceID, UIName2ID.GetBPKeyByID(uiNavID))
  if subUIIns.GetParent and subUIIns.RemoveFromParent and subUIIns:GetParent() then
    logw("[ 创建和Construct Debug ] RemoveFromParent parent", subUIIns:GetParent(), subUIIns, tokenId, instanceID, UIName2ID.GetBPKeyByID(uiNavID))
    subUIIns:RemoveFromParent()
  end
  for _, needClearTokenId in ipairs(needClearTokenIdList) do
    self:OnPackSubUIClearedByTokenId(needClearTokenId)
  end
  log("[ 创建和Construct Debug ] _OnPackSubUIMuted() 子UI被关闭 ------ end -------", subUIIns, tokenId, instanceID, UIName2ID.GetBPKeyByID(uiNavID))
end

-- Original source @SubUIOwnerPackage.lua, lines 832-835.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:OnPackSubUIClearedByTokenId]
SubUIOwnerPackage.OnPackSubUIClearedByTokenId = function(self, needClearTokenId, fOperationForSubUIIns)
  self:_OnPackSubUIBeforeRemove_Step1(needClearTokenId, fOperationForSubUIIns)
  self:_OnPackSubUIRemoveFromParent_Step2(needClearTokenId)
end

-- Original source @SubUIOwnerPackage.lua, lines 838-853.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_OnPackSubUIBeforeRemove_Step1]
SubUIOwnerPackage.OnPackSubUIBeforeRemove_Step1 = function(self, tokenId, fOperationForSubUIIns)
  local subUIIns = self._mapTokenId2SubUIIns[tokenId]
  if subUIIns and fOperationForSubUIIns then
    fOperationForSubUIIns(subUIIns, tokenId)
  end
  local preUINavID = self._exclusiveUINavIDList[self._preExclusiveIdx]
  local tokenInfo = self._mapTokenId2TokenInfo[tokenId]
  if tokenInfo and tokenInfo.uiNavID == preUINavID and tokenInfo.instanceID == 1 then
    self._preExclusiveIdx = 0
    logw("_OnPackSubUIBeforeRemove_Step1 清空容器下子UI列表 当前[显示] *互斥* 子UI被其父容器关闭，重置 idx 为 ", 0)
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 855-889.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_OnPackSubUIRemoveFromParent_Step2]
SubUIOwnerPackage.OnPackSubUIRemoveFromParent_Step2 = function(self, tokenId)
  local tokenInfo = self._mapTokenId2TokenInfo[tokenId]
  local subUIIns = self._mapTokenId2SubUIIns[tokenId]
  if tokenInfo and not is_ui_invalid(subUIIns) then
    local typeStr = tokenInfo.eChildrenType == EChildrenType.Exclusive and ExclusiveStr or CoexistStr
    local aliveTokenID = subUIIns and subUIIns.UITokenID and subUIIns.UITokenID or InvalidTokenID
    local uiNavID = subUIIns and subUIIns.UINavID and subUIIns.UINavID or InvalidUINavID
    log("注意 此子UI从父容器被移除，当前引用解开", typeStr, subUIIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", tokenInfo.instanceID)
    local poolInstanceIdList = self.mapUIId2PoolInstanceIdList and self.mapUIId2PoolInstanceIdList[tokenInfo.uiNavID] or {}
    if poolInstanceIdList and next(poolInstanceIdList) then
      table.removebyvalue(poolInstanceIdList, tokenInfo.instanceID)
      local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
      log("_OnPackSubUIRemoveFromParent_Step2 [ InstanceId Calc ] 父Owner UITokenID: ", ownerInfoStr, "UI Muted，移除Pool中 instanceID 对应UITokenID", aliveTokenID, UIName2ID.GetBPKeyByID(subUIIns.UINavID), "instanceID ", tokenInfo.instanceID)
    end
    declare_if_nil(self, "mapWeakSubUI2TimerHandle", setmetatable({}, weakmeta_key))
    local preHandle = self.mapWeakSubUI2TimerHandle[subUIIns]
    if preHandle then
      Timer.CancelDelay(preHandle)
      self.mapWeakSubUI2TimerHandle[subUIIns] = nil
    end
    local uiTokenID = subUIIns.UITokenID
    if Facade.UIManager:IsLuaPendingKill(uiTokenID) and LUA_PENDING_KILL_ENABLE then
      self:_OnPackSubUIClosed_Step3(subUIIns, tokenId, tokenInfo, true)
    else
      Facade.UIManager:CacheUIForCurrentFrame(subUIIns)
      self.mapWeakSubUI2TimerHandle[subUIIns] = Timer.DelayCall(0.01, self._OnPackSubUIClosed_Step3, self, subUIIns, tokenId, tokenInfo, false)
    end
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 892-914.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_OnPackSubUIClosed_Step3]
SubUIOwnerPackage.OnPackSubUIClosed_Step3 = function(self, subUIIns, tokenId, tokenInfo, bLuaPendingKill)
  local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
  if tokenInfo then
    self:_UpdateTokenInfo(subUIIns, nil, tokenId, tokenInfo.instanceID)
    local subUIIns = self._mapTokenId2SubUIIns[tokenId]
    if subUIIns then
      local aliveTokenID = subUIIns and subUIIns.UITokenID and subUIIns.UITokenID or InvalidTokenID
      local uiNavID = subUIIns.UINavID and subUIIns.UINavID or InvalidUINavID
      if bLuaPendingKill then
        logw("[ UIResRef - InstanceId Calc - LuaPendingKill ] SubOwnerPackRefEnd 父Owner UITokenID: ", ownerInfoStr, "_OnPackSubUIClosed_Step3 置空subUIIns引用 Immediate", subUIIns, "Detach Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", tokenInfo.instanceID)
      else
        logw("[ UIResRef - InstanceId Calc ] SubOwnerPackRefEnd 父Owner UITokenID: ", ownerInfoStr, "_OnPackSubUIClosed_Step3 置空subUIIns引用 Timer", subUIIns, "Detach Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", tokenInfo.instanceID)
      end
      self._mapTokenId2SubUIIns[tokenId] = nil
    end
  end
  if subUIIns then
    self.mapWeakSubUI2TimerHandle[subUIIns] = nil
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 916-927.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_OnPackSubUIAddToParent]
SubUIOwnerPackage.OnPackSubUIAddToParent = function(self, uiIns, parent, tokenId, instanceID, eChildrenType)
  self._mapTokenId2SubUIIns[tokenId] = uiIns
  declare_if_nil(self, "mapWeakSubUI2TimerHandle", setmetatable({}, weakmeta_key))
  local preHandle = self.mapWeakSubUI2TimerHandle[uiIns]
  if preHandle then
    Timer.CancelDelay(preHandle)
    self.mapWeakSubUI2TimerHandle[uiIns] = nil
  end
  self:_UpdateTokenInfo(uiIns, parent, tokenId, instanceID, eChildrenType)
end

-- Original source @SubUIOwnerPackage.lua, lines 930-977.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_CallLifeCircle]
SubUIOwnerPackage.CallLifeCircle = function(self, uiNavID, targetIdx, parent, eChildrenType, instanceID, uiIns, bReused, tokenId, ...)
  eChildrenType = setdefault(eChildrenType, EChildrenType.Coexist)
  local typeStr = eChildrenType == EChildrenType.Exclusive and ExclusiveStr or CoexistStr
  local oldParent = uiIns:GetParent()
  local aliveTokenID = uiIns and uiIns.UITokenID and uiIns.UITokenID or InvalidTokenID
  if bReused then
    log("复用 [显示]", typeStr, "Reuse Sub UITokenID ", aliveTokenID, " UINavID为 ", uiNavID, "instanceID", instanceID)
    if uiIns.Activate and not rawget(uiIns, "_is_enable_") then
      trycall(uiIns.Activate, uiIns)
    end
    if uiIns.InitExtraData then
      trycall(uiIns.InitExtraData, uiIns, ...)
    end
    if oldParent and oldParent == parent then
      if not uiIns:IsInShowState() or not UIUtil.CheckVisibilityIsVisible(uiIns.Visibility) then
        local tokenInfo = self._mapTokenId2TokenInfo[tokenId]
        local visibility = tokenInfo.oriVisibility
        if UIUtil.CheckVisibilityIsVisible(visibility) then
          uiIns:SetVisibility(visibility)
        end
        uiIns:Show()
        log("注意 此子UI已经在同个父节点上，但不在Show状态", typeStr, uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
      else
        uiIns:Show()
        log("注意 此子UI已经在同个父节点上且状态正常显示", typeStr, uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
      end
      return uiIns, instanceID
    else
      log("注意 此子UI不在目标父节点上，重新Add", typeStr, uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
      self:_InteralAddChild(uiIns, targetIdx, parent, tokenId, instanceID, eChildrenType)
    end
  else
    log("新建 [显示]", typeStr, uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
    self:_InteralAddChild(uiIns, targetIdx, parent, tokenId, instanceID, eChildrenType)
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 979-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_InteralAddChild]
SubUIOwnerPackage.InteralAddChild = function(self, uiIns, targetIdx, parent, tokenId, instanceID, eChildrenType)
  eChildrenType = setdefault(eChildrenType, EChildrenType.Coexist)
  if isvalid(parent) then
    local slot
    if targetIdx == nil or type(targetIdx) ~= "number" or targetIdx < 0 then
      slot = parent:AddChild(uiIns)
    else
      slot = parent:InsertChildAt(targetIdx, uiIns)
      logw("_InteralAddChild 注意 此子UI插入到父容器指定idx", uiIns, targetIdx)
    end
    if slot then
      self:_OnPackSubUIAddToParent(uiIns, parent, tokenId, instanceID, eChildrenType)
    else
      loge("_InteralAddChild 注意 此子UI未能成功Add到目标父节点上，请检查是否是单子节点父容器加了多个子UI", uiIns, UIName2ID.GetBPKeyByID(uiIns.UINavID))
    end
    Facade.UIManager:CacheUIForCurrentFrame(uiIns)
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 1017-1054.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:_UpdateTokenInfo]
SubUIOwnerPackage.UpdateTokenInfo = function(self, uiIns, parent, tokenId, instanceID, eChildrenType)
  local aliveTokenID = uiIns and uiIns.UITokenID and uiIns.UITokenID or InvalidTokenID
  if uiIns == nil then
    local uiNavID = DummyUINavID
    log("_UpdateTokenInfo 注意 此子UI 更新TokenInfo时，UI已经失效", parent, uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
    return
  end
  eChildrenType = setdefault(eChildrenType, EChildrenType.Coexist)
  local oriTokenInfo = self._mapTokenId2TokenInfo[tokenId]
  if oriTokenInfo == nil then
    oriTokenInfo = self:_InternalCreateTokenInfo(tokenId, uiIns.UINavID, instanceID, uiIns)
  end
  local uiNavID = oriTokenInfo.uiNavID
  if isvalid(parent) then
    oriTokenInfo.weakParentTable = makeweak(parent)
    oriTokenInfo.eChildrenType = eChildrenType
    declare_if_nil(self._mapWeakParent2TokenIdExistMap, parent, {})
    local tokenExistFlagMap = self._mapWeakParent2TokenIdExistMap[parent]
    tokenExistFlagMap[tokenId] = true
    log("_UpdateTokenInfo 此子UI【加入】新的父节点, 更新TokenInfo到父节点", parent, uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
  else
    if oriTokenInfo.weakParentTable then
      local oldParent = getfromweak(oriTokenInfo.weakParentTable)
      local tokenExistFlagMap = self._mapWeakParent2TokenIdExistMap[oldParent]
      if tokenExistFlagMap then
        tokenExistFlagMap[tokenId] = nil
      end
    end
    oriTokenInfo.weakParentTable = nil
    oriTokenInfo.eChildrenType = eChildrenType
    log("_UpdateTokenInfo 此子UI从父节点【移除】, 暂时更新TokenInfo为无父节点", uiIns, " Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID", instanceID)
  end
  return oriTokenInfo
end

-- Original source @SubUIOwnerPackage.lua, lines 1059-1075.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:DoPoolExpansion]
SubUIOwnerPackage.DoPoolExpansion = function(self, uiNavID, maxLength, ...)
  local poolInstanceIdList = self.mapUIId2PoolInstanceIdList and self.mapUIId2PoolInstanceIdList[uiNavID] or {}
  local curMaxLength = #poolInstanceIdList
  if maxLength > curMaxLength and 0 < maxLength then
    local needAddCount = maxLength - curMaxLength
    for i = 1, needAddCount do
      local instanceID = SubUIHelper.GenInsGid(self, uiNavID, true)
      local uiIns, bReused, tokenId = self:_InternalGetChild(uiNavID, instanceID, true, ...)
      self:ReturnToStation(uiIns.UINavID, instanceID)
    end
    local finalMaxLength = #poolInstanceIdList
    logw("[扩容缩容机制] DoPoolExpansion(uiNavID, maxLength) 扩容最终长度:", finalMaxLength, "目标长度:", maxLength)
  else
    logw("[扩容缩容机制] DoPoolExpansion(uiNavID, maxLength) 无需扩容:", curMaxLength, "目标长度:", maxLength)
  end
end

-- Original source @SubUIOwnerPackage.lua, lines 1080-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:DoPoolReduction]
SubUIOwnerPackage.DoPoolReduction__L1080_1117 = function(self, uiNavID, maxLength)
  local poolInstanceIdList = self.mapUIId2PoolInstanceIdList and self.mapUIId2PoolInstanceIdList[uiNavID] or {}
  local curMaxLength = #poolInstanceIdList
  if maxLength < curMaxLength and 0 < curMaxLength then
    local needClearCount = curMaxLength - maxLength
    local needRemoveInstanceIdList = {}
    for i = 1, needClearCount do
      local instanceID = table.remove(poolInstanceIdList, 1)
      table.insert(needRemoveInstanceIdList, instanceID)
    end
    for idx, instanceID in ipairs(needRemoveInstanceIdList) do
      local subUIIns, bReused, tokenId = self:_InternalGetChild(uiNavID, instanceID, false)
      local aliveTokenID = subUIIns and subUIIns.UITokenID and subUIIns.UITokenID or InvalidTokenID
      if subUIIns and not hasdestroy(subUIIns) then
        if subUIIns.RemoveOpenCallBack then
          subUIIns:RemoveOpenCallBack(self._OnPackSubUIOpened, self)
        end
        if subUIIns.RemoveCloseCallBack then
          subUIIns:RemoveCloseCallBack(self._OnPackSubUIMuted, self)
        end
        local ownerInfoStr = self.UITokenID and self.UITokenID or self.ownerCName
        log("[ UIResRef ] SubOwnerPackRefEnd 父Owner UITokenID: ", ownerInfoStr, "DoPoolReduction ", subUIIns, "Detach Sub UITokenID:", aliveTokenID, " UINavID为 ", uiNavID, UIName2ID.GetBPKeyByID(uiNavID), "instanceID ", instanceID)
        Facade.UIManager:CloseUI(subUIIns)
      end
      log("[扩容缩容机制] DoPoolReduction(uiNavID, maxLength) instanceID", instanceID, "当前清理个数:", idx)
    end
    local finalMaxLength = #poolInstanceIdList
    logw("[扩容缩容机制] DoPoolReduction(uiNavID, maxLength) 缩容最终长度:", finalMaxLength, "目标长度:", maxLength)
  else
    logw("[扩容缩容机制] DoPoolReduction(uiNavID, maxLength) 无需缩容:", curMaxLength, "目标长度:", maxLength)
  end
end

return SubUIOwnerPackage
