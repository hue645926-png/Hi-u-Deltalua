-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.UIManager
-- Debug sources: @UIManager_AliveCountLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager = {}

-- Original source @UIManager_AliveCountLogic.lua, lines 51-58.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:MarkLuaPendingKill]
UIManager.MarkLuaPendingKill = function(self, uiTokenID)
  if uiTokenID then
    self._mapUITokenID2IsLuaPendingKill[uiTokenID] = true
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:UnMarkLuaPendingKill]
UIManager.UnMarkLuaPendingKill = function(self, uiTokenID)
  if uiTokenID then
    self._mapUITokenID2IsLuaPendingKill[uiTokenID] = false
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:IsLuaPendingKill]
UIManager.IsLuaPendingKill = function(self, uiTokenID)
  if uiTokenID then
    return self._mapUITokenID2IsLuaPendingKill[uiTokenID] or false
  else
    return false
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:UnbindWhenLuaPendingKill]
UIManager.UnbindWhenLuaPendingKill = function(self, uiIns)
  if uiIns and uiIns.UITokenID and self:IsLuaPendingKill(uiIns.UITokenID) then
    self:DoRemoveLuaRef(uiIns)
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 80-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:DoRemoveLuaRef]
UIManager.DoRemoveLuaRef = function(self, uiIns)
  if isvalid(uiIns) then
    if not VersionUtil.IsShipping() then
      logerror("[Low Memory Log - LuaPendingKill - Finished ] ******* After RemoveFromParent -----【RefUtil.RemoveRef】 -------------", uiIns, uiIns._cname, uiIns.UITokenID)
    end
    RefUtil.RemoveRef(uiIns)
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:BindOwnerSubHistory]
UIManager.BindOwnerSubHistory = function(self, ownerIns, subUINavID)
  declare_if_nil(self._mapWeakOwerIns2bSubHistory, ownerIns, {})
  self._mapWeakOwerIns2bSubHistory[ownerIns][subUINavID] = true
end

-- Original source @UIManager_AliveCountLogic.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:UnbindOwnerSubHistory]
UIManager.UnbindOwnerSubHistory = function(self, ownerIns, subUINavID)
  declare_if_nil(self._mapWeakOwerIns2bSubHistory, ownerIns, {})
  self._mapWeakOwerIns2bSubHistory[ownerIns][subUINavID] = false
end

-- Original source @UIManager_AliveCountLogic.lua, lines 106-126.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnResPathsStartAsyncLoading]
UIManager.OnResPathsStartAsyncLoading = function(self, allSubUINavIDList, loadingGid)
  if loadingGid and next(allSubUINavIDList) then
    declare_if_nil(self._mapLoadingGid2SubHistory, loadingGid, {})
    for _, loadingUINavID in ipairs(allSubUINavIDList) do
      if not self._mapLoadingGid2SubHistory[loadingGid][loadingUINavID] then
        self._mapLoadingGid2SubHistory[loadingGid][loadingUINavID] = true
      end
    end
    local preHandle = self._mapLoadingGid2ClearTimerHandle[loadingGid]
    if preHandle then
      Timer.CancelDelay(preHandle)
      self._mapLoadingGid2ClearTimerHandle[loadingGid] = nil
    end
    self._mapLoadingGid2ClearTimerHandle[loadingGid] = Timer.DelayCall(asyncKeepHistroyTime, self._OnResPathsCancelAsyncLoading, self, loadingGid)
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 128-152.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnResPathsFinishAsyncLoading]
UIManager.OnResPathsFinishAsyncLoading = function(self, loadingGid)
  if loadingGid then
    if self._mapLoadingGid2SubHistory and self._mapLoadingGid2SubHistory[loadingGid] ~= nil then
      self._mapLoadingGid2SubHistory[loadingGid] = nil
    end
    local preHandle = self._mapLoadingGid2ClearTimerHandle[loadingGid]
    if preHandle then
      Timer.CancelDelay(preHandle)
      self._mapLoadingGid2ClearTimerHandle[loadingGid] = nil
    end
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 154-164.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_OnResPathsCancelAsyncLoading]
UIManager.OnResPathsCancelAsyncLoading = function(self, loadingGid)
  if not VersionUtil.IsShipping() then
    logwarning("[Low Memory Log - AliveCount] AsyncLoadingAliveCount 加载超时，强制解除Histroy _OnResPathsCancelAsyncLoading(loadingGid) ", loadingGid)
  end
  self:OnResPathsFinishAsyncLoading(loadingGid)
  if loadingGid and self._mapLoadingGid2ClearTimerHandle and self._mapLoadingGid2ClearTimerHandle[loadingGid] ~= nil then
    self._mapLoadingGid2ClearTimerHandle[loadingGid] = nil
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 169-179.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:InitAliveCount]
UIManager.InitAliveCount = function(self, uiNavId, uiTokenID)
  if uiNavId == nil or uiTokenID == nil then
    return 0
  end
  declare_if_nil(self._mapUINavID2AliveCount, uiNavId, 0)
  local aliveCount = self._mapUINavID2AliveCount[uiNavId] + 1
  self._mapUINavID2AliveCount[uiNavId] = aliveCount
  declare_if_nil(self._mapUINavID2TokenIDMap, uiNavId, {})
  local mapTokenID2bExist = self._mapUINavID2TokenIDMap[uiNavId]
  mapTokenID2bExist[uiTokenID] = true
  return aliveCount
end

-- Original source @UIManager_AliveCountLogic.lua, lines 181-189.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:IsAliveCountExist]
UIManager.IsAliveCountExist = function(self, uiNavId, uiTokenID)
  declare_if_nil(self._mapUINavID2TokenIDMap, uiNavId, {})
  local mapTokenID2bExist = self._mapUINavID2TokenIDMap[uiNavId]
  if uiTokenID ~= nil then
    return mapTokenID2bExist[uiTokenID]
  else
    return next(mapTokenID2bExist) ~= nil
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 191-197.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:GetAliveCount]
UIManager.GetAliveCount = function(self, uiNavId)
  if uiNavId == nil then
    return 0
  end
  declare_if_nil(self._mapUINavID2AliveCount, uiNavId, 0)
  declare_if_nil(self._mapUINavID2TokenIDMap, uiNavId, {})
  local aliveCount = self._mapUINavID2AliveCount[uiNavId]
  return aliveCount or 0
end

-- Original source @UIManager_AliveCountLogic.lua, lines 199-214.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AddAliveCount]
UIManager.AddAliveCount = function(self, uiNavId, uiTokenID)
  local bResult = false
  if uiNavId == nil or uiTokenID == nil then
    return 0, false
  end
  declare_if_nil(self._mapUINavID2AliveCount, uiNavId, 0)
  declare_if_nil(self._mapUINavID2TokenIDMap, uiNavId, {})
  local mapTokenID2bExist = self._mapUINavID2TokenIDMap[uiNavId]
  local aliveCount = self._mapUINavID2AliveCount[uiNavId]
  if mapTokenID2bExist[uiTokenID] == false then
    mapTokenID2bExist[uiTokenID] = true
    aliveCount = self._mapUINavID2AliveCount[uiNavId] + 1
    self._mapUINavID2AliveCount[uiNavId] = aliveCount
    bResult = true
    self:OnProcessAliveCountChanged(uiNavId, uiTokenID)
  end
  return aliveCount, bResult
end

-- Original source @UIManager_AliveCountLogic.lua, lines 216-233.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:DecAliveCount]
UIManager.DecAliveCount = function(self, uiNavId, uiTokenID)
  local bResult = false
  if uiNavId == nil or uiTokenID == nil then
    return 0, false
  end
  declare_if_nil(self._mapUINavID2AliveCount, uiNavId, 0)
  declare_if_nil(self._mapUINavID2TokenIDMap, uiNavId, {})
  local mapTokenID2bExist = self._mapUINavID2TokenIDMap[uiNavId]
  local aliveCount = self._mapUINavID2AliveCount[uiNavId]
  if mapTokenID2bExist[uiTokenID] == true then
    mapTokenID2bExist[uiTokenID] = false
    if aliveCount and 0 < aliveCount then
      aliveCount = aliveCount - 1
      self._mapUINavID2AliveCount[uiNavId] = aliveCount
    end
    bResult = true
    self:OnProcessAliveCountChanged(uiNavId, uiTokenID)
  end
  return aliveCount, bResult
end

-- Original source @UIManager_AliveCountLogic.lua, lines 235-254.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnProcessAliveCountChanged]
UIManager.OnProcessAliveCountChanged = function(self, uiNavId, uiTokenID)
  local aliveCount = self._mapUINavID2AliveCount[uiNavId] or 0
  if ALIVE_COUNT_CLEAR_SUBUI then
    local preHandle = self._mapUINavID2ClearTimerHandle[uiNavId]
    if preHandle then
      Timer.CancelDelay(preHandle)
      self._mapUINavID2ClearTimerHandle[uiNavId] = nil
    end
    if aliveCount <= 0 then
      if self:IsLuaPendingKill(uiTokenID) and LUA_PENDING_KILL_ENABLE then
        self:_OnLuaUIBaseViewResChecked(aliveCount, uiNavId, uiTokenID, 0, true)
      else
        local clearTime = self._clearTimeWhenUltimating ~= 0 and self._clearTimeWhenUltimating or DEFAULT_CLEAR_RES_TIME
        self._mapUINavID2ClearTimerHandle[uiNavId] = Timer.DelayCall(clearTime, self._OnLuaUIBaseViewResChecked, self, aliveCount, uiNavId, uiTokenID, clearTime, false)
      end
    end
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 256-269.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_OnLuaUIBaseViewResChecked]
UIManager.OnLuaUIBaseViewResChecked = function(self, aliveCount, uiNavId, uiTokenID, clearTime, bLuaPendingKill)
  if aliveCount <= 0 and not VersionUtil.IsShipping() then
    local uiSettings = UITable[uiNavId]
    if uiSettings then
      if bLuaPendingKill then
        loginfo("[Low Memory Log - AliveCount - LuaPendingKill]  _OnLuaUIBaseViewResChecked AsyncLoadingAliveCount TryAliveCountClearResRef 整棵树 --------------Immediate Call ", uiSettings.BPKey, uiNavId, uiTokenID)
      else
        loginfo("[Low Memory Log - AliveCount]  _OnLuaUIBaseViewResChecked AsyncLoadingAliveCount TryAliveCountClearResRef 整棵树 --------------Timer Call ", clearTime, uiSettings.BPKey, uiNavId, uiTokenID)
      end
    end
  end
  self:TryAliveCountClearResRef(uiNavId, uiTokenID)
  self._mapUINavID2ClearTimerHandle[uiNavId] = nil
end

-- Original source @UIManager_AliveCountLogic.lua, lines 271-306.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryAliveCountClearResRef].<upvalue:recursiveCheckAnyUINeedClearResRef>
UIManager.TryAliveCountClearResRef = function(uiNavId, mapUINavID2SubCleared)
  mapUINavID2SubCleared = mapUINavID2SubCleared or {}
  local uiSettings = UITable[uiNavId]
  if uiSettings ~= DummyUISettings and UIName2ID.GetIsOnShelveByID(uiNavId) and UIName2ID.GetIsMountedByID(uiNavId) then
    if uiSettings then
      local layerType = uiSettings.UILayer
      if Facade.UIManager:CheckIfDynamicSubUIListByUINavID(uiNavId) then
        for _, subUIId in ipairs(Facade.UIManager._mapUIId2DynamicSubUIIdList[uiNavId]) do
          recursiveCheckAnyUINeedClearResRef(subUIId, mapUINavID2SubCleared)
        end
      end
      if uiSettings.SubUIs then
        for _, subUIId in ipairs(uiSettings.SubUIs) do
          recursiveCheckAnyUINeedClearResRef(subUIId, mapUINavID2SubCleared)
        end
      end
      if layerType == EUILayer.Sub and not mapUINavID2SubCleared[uiNavId] and not Facade.UIManager:CheckSubUINavIDIsAnyResRef(uiNavId) then
        local stubList = {
          Facade.UIManager.stubRuntimeUIRes,
          Facade.UIManager.stubLoadingUIRes,
          Facade.UIManager.stubRuntimeSubUIRes,
          Facade.UIManager.stubDynamicSubUIRes
        }
        Facade.UIManager:InternalClearResRefWithLog(uiSettings, uiNavId, stubList, "Reason 父UI Owner关闭子 ClearResRefByPath SubUI subUIPackIns <= 0 and aliveCount <= 0", nil)
        mapUINavID2SubCleared[uiNavId] = true
      end
    else
      assertlog(uiSettings, "recursiveCheckAnyUIUnload load ui asset failed, UISettings is nil, Please check UITable, uiNavId:" .. uiNavId)
      logerror("反向依赖了尚未初始化的模块的UI，UISettings is nil 请检查", UIName2ID.GetNameByID(uiNavId), debug.traceback())
    end
  end
  return mapUINavID2SubCleared
end

-- Original source @UIManager_AliveCountLogic.lua, lines 308-344.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryAliveCountClearResRef].<upvalue:recursiveSubUICheckAnyUINeedClearResRef>
UIManager.TryAliveCountClearResRef__L308_344 = function(uiNavId, mapUINavID2SubCleared)
  mapUINavID2SubCleared = mapUINavID2SubCleared or {}
  local uiSettings = UITable[uiNavId]
  if uiSettings ~= DummyUISettings and UIName2ID.GetIsOnShelveByID(uiNavId) and UIName2ID.GetIsMountedByID(uiNavId) then
    if uiSettings then
      local layerType = uiSettings.UILayer
      if Facade.UIManager:CheckIfDynamicSubUIListByUINavID(uiNavId) then
        for _, subUIId in ipairs(Facade.UIManager._mapUIId2DynamicSubUIIdList[uiNavId]) do
          recursiveSubUICheckAnyUINeedClearResRef(subUIId, mapUINavID2SubCleared)
        end
      end
      if uiSettings.SubUIs then
        for _, subUIId in ipairs(uiSettings.SubUIs) do
          recursiveSubUICheckAnyUINeedClearResRef(subUIId, mapUINavID2SubCleared)
        end
      end
      if layerType == EUILayer.Sub and not mapUINavID2SubCleared[uiNavId] and not Facade.UIManager:CheckSubUINavIDIsAnyResRef(uiNavId) then
        local stubList = {
          Facade.UIManager.stubRuntimeUIRes,
          Facade.UIManager.stubLoadingUIRes,
          Facade.UIManager.stubRuntimeSubUIRes,
          Facade.UIManager.stubDynamicSubUIRes
        }
        Facade.UIManager:InternalClearResRefWithLog(uiSettings, uiNavId, stubList, "Reason 子UI(嵌套) Owner关闭子 ClearResRefByPath SubUI subUIPackIns <= 0 and aliveCount <= 0", nil)
        mapUINavID2SubCleared[uiNavId] = true
      end
    else
      assertlog(uiSettings, "recursiveCheckAnyUIUnload load ui asset failed, UISettings is nil, Please check UITable, uiNavId:" .. uiNavId)
      logerror("反向依赖了尚未初始化的模块的UI，UISettings is nil 请检查", UIName2ID.GetNameByID(uiNavId), debug.traceback())
    end
  end
  return mapUINavID2SubCleared
end

-- Original source @UIManager_AliveCountLogic.lua, lines 346-383.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryAliveCountClearResRef]
UIManager.TryAliveCountClearResRef__L346_383 = function(self, uiNavId, uiTokenID)
  local aliveCount = Facade.UIManager:GetAliveCount(uiNavId)
  if aliveCount <= 0 then
    local uiSettings = UITable[uiNavId]
    if uiSettings then
      local layerType = uiSettings.UILayer
      local reConfig = uiSettings.ReConfig
      local mapUINavID2SubCleared = {}
      if uiSettings.FullPath then
        if layerType ~= EUILayer.Sub then
          if not self:CheckUINavIDIsAnyResRef(uiNavId) then
            local stubList = {
              self.stubRuntimeUIRes,
              self.stubLoadingUIRes,
              self.stubPermanentUIRes
            }
            self:InternalClearResRefWithLog(uiSettings, uiNavId, stubList, "Reason 父UI关闭自身 ClearResRefByPath aliveCount <= 0", uiTokenID)
            recursiveCheckAnyUINeedClearResRef(uiNavId, mapUINavID2SubCleared)
          end
        elseif not self:CheckSubUINavIDIsAnyResRef(uiNavId) then
          local stubList = {
            self.stubRuntimeUIRes,
            self.stubLoadingUIRes,
            self.stubRuntimeSubUIRes,
            self.stubDynamicSubUIRes
          }
          self:InternalClearResRefWithLog(uiSettings, uiNavId, stubList, "Reason 子UI关闭自身 ClearResRefByPath aliveCount <= 0", uiTokenID)
          recursiveSubUICheckAnyUINeedClearResRef(uiNavId, mapUINavID2SubCleared)
        end
      end
    end
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 385-400.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryLayerTypeClearResRef]
UIManager.TryLayerTypeClearResRef = function(self, UINavIDList, chosenStub)
  if self:GetIsLowMemoryState() then
    for _, uiNavId in ipairs(UINavIDList) do
      local uiSettings = UITable[uiNavId]
      if uiSettings then
        local layerType = uiSettings.UILayer
        if layerType == EUILayer.Stack then
          local stubList = {chosenStub}
          self:InternalClearResRefWithLog(uiSettings, uiNavId, stubList, "Reason StackLayer ClearResRefByPath", nil)
        end
      end
    end
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 410-481.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryClearResRefByUINavIDList]
UIManager.TryClearResRefByUINavIDList = function(self, UINavIDList, chosenStubList)
  if not UINavIDList or not next(UINavIDList) then
    return false, 0, 0
  end
  chosenStubList = setdefault(chosenStubList, {
    self.stubLoadingUIRes
  })
  local subStubList = {
    self.stubRuntimeUIRes,
    self.stubLoadingUIRes,
    self.stubPermanentUIRes,
    self.stubRuntimeSubUIRes,
    self.stubDynamicSubUIRes
  }
  local allUINavIDs = {}
  local visited = {}

  local function recursiveGetSubUIs(uiNavId)
    local uiSettings = UITable[uiNavId]
    if uiSettings and uiSettings ~= DummyUISettings and UIName2ID.GetIsOnShelveByID(uiNavId) and UIName2ID.GetIsMountedByID(uiNavId) then
      if visited[uiNavId] then
        return
      end
      visited[uiNavId] = true
      allUINavIDs[uiNavId] = true
      if self:CheckIfDynamicSubUIListByUINavID(uiNavId) then
        for _, subUIId in ipairs(self._mapUIId2DynamicSubUIIdList[uiNavId]) do
          recursiveGetSubUIs(subUIId)
        end
      end
      if uiSettings.SubUIs then
        for _, subUIId in ipairs(uiSettings.SubUIs) do
          recursiveGetSubUIs(subUIId)
        end
      end
    end
  end

  for _, uiNavId in ipairs(UINavIDList) do
    recursiveGetSubUIs(uiNavId)
  end
  local expectedCount = 0
  local actualCount = 0
  for uiNavId, _ in pairs(allUINavIDs) do
    local uiSettings = UITable[uiNavId]
    if uiSettings and uiSettings ~= DummyUISettings and uiSettings.FullPath then
      expectedCount = expectedCount + 1
      if uiSettings.UILayer == EUILayer.Sub then
        local aliveCount = self:GetAliveCount(uiNavId)
        if aliveCount <= 0 and not self:CheckSubUINavIDIsAnyResRef(uiNavId) then
          self:InternalClearResRefWithLog(uiSettings, uiNavId, subStubList, "Reason TryClearResRefByUINavIDList Sub aliveCount <= 0 && Not Any ResRef", nil)
          actualCount = actualCount + 1
        elseif not VersionUtil.IsShipping() then
          logwarning("[Low Memory Log - AliveCount] TryClearResRefByUINavIDList Sub aliveCount > 0 or Has ResRef ", uiNavId, UIName2ID.GetNameByID(uiNavId), uiSettings.BPKey, "AliveCount:", aliveCount)
        end
      else
        self:InternalClearResRefWithLog(uiSettings, uiNavId, chosenStubList, "Reason TryClearResRefByUINavIDList NormalUI 直接完成清理", nil)
        actualCount = actualCount + 1
      end
    end
  end
  local bResult = 0 < actualCount
  return bResult, expectedCount, actualCount
end

-- Original source @UIManager_AliveCountLogic.lua, lines 483-510.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CheckUINavIDIsAnyResRef]
UIManager.CheckUINavIDIsAnyResRef = function(self, uiNavID)
  if _WITH_EDITOR == 1 then
    local existResRefSubHistroyLoading = 0
    for loadingGid, subHistoryTb in pairs(self._mapLoadingGid2SubHistory) do
      if subHistoryTb and subHistoryTb[uiNavID] == true then
        existResRefSubHistroyLoading = existResRefSubHistroyLoading + 1
      end
    end
    if 0 < existResRefSubHistroyLoading then
      logerror("[Low Memory Log - AliveCount] CheckUINavIDIsAnyResRef AsyncLoadingAliveCount NormalUI is in async loading process ", uiNavID, UIName2ID.GetNameByID(uiNavID), existResRefSubHistroyLoading)
    end
    local resultCount = existResRefSubHistroyLoading
    if resultCount <= 0 and ALIVE_COUNT_CLEAR_SUBUI_LOG then
      logwarning("[Low Memory Log - AliveCount] CheckUINavIDIsAnyResRef NormalUI SubHistroy ref <= 0 ", uiNavID, UIName2ID.GetNameByID(uiNavID), resultCount, existResRefSubHistroyLoading)
    end
    return 0 < resultCount
  else
    for loadingGid, subHistoryTb in pairs(self._mapLoadingGid2SubHistory) do
      if subHistoryTb and subHistoryTb[uiNavID] == true then
        logerror("[Low Memory Log - AliveCount] CheckUINavIDIsAnyResRef AsyncLoadingAliveCount NormalUI is in async loading process ", uiNavID, UIName2ID.GetNameByID(uiNavID))
        return true
      end
    end
    return false
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 512-530.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CheckUIOwnerRemainRef]
UIManager.CheckUIOwnerRemainRef = function(self, weakOwner)
  if weakOwner and not hasdestroy(weakOwner) then
    if weakOwner.IsChildOf and weakOwner:IsChildOf(LuaUIBaseView) then
      local uiTokenID = weakOwner.UITokenID
      if uiTokenID then
        if self:IsLuaPendingKill(uiTokenID) then
          return false, REMAIN_REASON0
        else
          return true, REMAIN_REASON3
        end
      else
        return false, REMAIN_REASON1
      end
    else
      return false, REMAIN_REASON4
    end
  end
  return false, REMAIN_REASON2
end

-- Original source @UIManager_AliveCountLogic.lua, lines 532-619.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CheckSubUINavIDIsAnyResRef]
UIManager.CheckSubUINavIDIsAnyResRef = function(self, uiNavID)
  if _WITH_EDITOR == 1 then
    local existResRefSubUIPack = 0
    for weakOwner, subUIPackIns in pairs(self._mapWeakOwnerUI2Pack) do
      if not hasdestroy(weakOwner) and subUIPackIns and subUIPackIns:IsAnyInsNeedResRef(uiNavID) then
        existResRefSubUIPack = existResRefSubUIPack + 1
        if not VersionUtil.IsShipping() then
          local uiTokenID = weakOwner.UITokenID
          logwarning("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef SubUIOwnerPack ref > 0 ", "当前UI", uiNavID, UIName2ID.GetNameByID(uiNavID), "仍被[SubUIOwnerPack]引用:", weakOwner, weakOwner.UINavID, uiTokenID, weakOwner._cname)
        end
      end
    end
    local existResRefSubHistroyParent = 0
    for weakOwner, subHistoryTb in pairs(self._mapWeakOwerIns2bSubHistory) do
      if not hasdestroy(weakOwner) and subHistoryTb and subHistoryTb[uiNavID] == true then
        local bHasRemainRef, remainReason = self:CheckUIOwnerRemainRef(weakOwner)
        if bHasRemainRef then
          existResRefSubHistroyParent = existResRefSubHistroyParent + 1
          if not VersionUtil.IsShipping() then
            local uiTokenID = weakOwner.UITokenID
            logwarning("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef " .. remainReason .. "当前UI", uiNavID, UIName2ID.GetNameByID(uiNavID), "仍被[SubHistroy]引用:", weakOwner, weakOwner.UINavID, uiTokenID, weakOwner._cname)
          else
          end
        end
      end
    end
    local existResRefSubHistroyLoading = 0
    for loadingGid, subHistoryTb in pairs(self._mapLoadingGid2SubHistory) do
      if subHistoryTb and subHistoryTb[uiNavID] == true then
        existResRefSubHistroyLoading = existResRefSubHistroyLoading + 1
      end
    end
    if 0 < existResRefSubHistroyLoading then
      logerror("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef AsyncLoadingAliveCount SubUI is in async loading process ", uiNavID, UIName2ID.GetNameByID(uiNavID), existResRefSubHistroyLoading)
    end
    local resultCount = existResRefSubUIPack + existResRefSubHistroyParent + existResRefSubHistroyLoading
    if resultCount <= 0 and ALIVE_COUNT_CLEAR_SUBUI_LOG then
      logwarning("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef SubUIOwnerPack ref <= 0 && SubHistroy ref <= 0 ", uiNavID, UIName2ID.GetNameByID(uiNavID), resultCount, existResRefSubUIPack, existResRefSubHistroyParent)
    end
    return 0 < resultCount
  else
    for weakOwner, subUIPackIns in pairs(self._mapWeakOwnerUI2Pack) do
      if not hasdestroy(weakOwner) and subUIPackIns and subUIPackIns:IsAnyInsNeedResRef(uiNavID) then
        if not VersionUtil.IsShipping() then
          local uiTokenID = weakOwner.UITokenID
          logwarning("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef SubUIOwnerPack ref > 0 ", "当前UI", uiNavID, UIName2ID.GetNameByID(uiNavID), "仍被[SubUIOwnerPack]引用:", weakOwner, weakOwner.UINavID, uiTokenID, weakOwner._cname)
        end
        return true
      end
    end
    for weakOwner, subHistoryTb in pairs(self._mapWeakOwerIns2bSubHistory) do
      if not hasdestroy(weakOwner) and subHistoryTb and subHistoryTb[uiNavID] == true then
        local bHasRemainRef, remainReason = self:CheckUIOwnerRemainRef(weakOwner)
        if bHasRemainRef then
          if not VersionUtil.IsShipping() then
            local uiTokenID = weakOwner.UITokenID
            logwarning("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef " .. remainReason .. "当前UI", uiNavID, UIName2ID.GetNameByID(uiNavID), "仍被Owner[SubHistroy]引用:", weakOwner, weakOwner.UINavID, uiTokenID, weakOwner._cname)
          end
          return true
        else
        end
      end
    end
    for loadingGid, subHistoryTb in pairs(self._mapLoadingGid2SubHistory) do
      if subHistoryTb and subHistoryTb[uiNavID] == true then
        logerror("[Low Memory Log - AliveCount] CheckSubUINavIDIsAnyResRef AsyncLoadingAliveCount SubUI is in async loading process ", uiNavID, UIName2ID.GetNameByID(uiNavID))
        return true
      end
    end
    return false
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 621-667.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:InternalLoadResRefWithLog]
UIManager.InternalLoadResRefWithLog = function(self, uiNavIdList, fullPathList, mapPath2ResIns, logReason)
  if not uiNavIdList or #uiNavIdList == 0 then
    return
  end
  if not fullPathList or #fullPathList == 0 then
    return
  end
  if not VersionUtil.IsShipping() then
    local mapResInst2Processed = {}
    for _, uiNavId in ipairs(uiNavIdList) do
      local uiSettings = UITable[uiNavId]
      if uiSettings then
        local layerType = uiSettings.UILayer
        local bSwitchLog = true
        if layerType == EUILayer.Sub then
          bSwitchLog = ALIVE_COUNT_CLEAR_SUBUI_LOG == true
        end
        if bSwitchLog then
          for key, loadFullPath in ipairs(fullPathList) do
            if loadFullPath then
              local resInst = mapPath2ResIns[loadFullPath]
              if resInst and not mapResInst2Processed[resInst] then
                mapResInst2Processed[resInst] = true
                local uiPath = ResPathUtil.ConvertUIBPPathByFullPath(loadFullPath)
                if uiPath then
                  local className = UIBPPath2Cls[uiPath]
                  if className then
                    local uiNavIdEach = UIBPCls2ID[className]
                    local uiSettingsEach = UITable[uiNavIdEach]
                    if uiSettingsEach ~= DummyUISettings and UIName2ID.GetIsOnShelveByID(uiNavIdEach) and UIName2ID.GetIsMountedByID(uiNavIdEach) then
                      logwarning("[Low Memory Log - AliveCount - UIResRef - UIBPClassRefStart] " .. logReason .. " LoadResRefByPath", uiNavIdEach, UIName2ID.GetNameByID(uiNavIdEach), resInst, uiSettingsEach.BPKey, loadFullPath)
                      self:UIBPClassRefStartDebugInfo(uiNavIdEach, UIName2ID.GetNameByID(uiNavIdEach), resInst, uiSettingsEach.BPKey, loadFullPath)
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 669-706.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:InternalClearResRefWithLog]
UIManager.InternalClearResRefWithLog = function(self, uiSettings, uiNavId, stubList, logReason, uiTokenID)
  if not uiSettings then
    return
  end
  local layerType = uiSettings.UILayer
  local bSwitchLog = true
  if layerType == EUILayer.Sub then
    bSwitchLog = ALIVE_COUNT_CLEAR_SUBUI_LOG == true
  end
  if VersionUtil.IsShipping() or bSwitchLog == false then
    for _, stub in ipairs(stubList) do
      stub:ClearResRefByPath(uiSettings.FullPath)
    end
  else
    local mapResInst2Processed = {}
    for _, stub in ipairs(stubList) do
      local resInst = stub:ClearResRefByPath(uiSettings.FullPath)
      if resInst and not mapResInst2Processed[resInst] then
        mapResInst2Processed[resInst] = true
        if uiTokenID and self:IsLuaPendingKill(uiTokenID) and LUA_PENDING_KILL_ENABLE then
          logwarning("[Low Memory Log - AliveCount - UIResRef - UIBPClassRefEnd] " .. logReason .. " LuaPendingKill ClearResRefByPath aliveCount <= 0 ", uiNavId, UIName2ID.GetNameByID(uiNavId), resInst, uiSettings.BPKey, uiSettings.FullPath)
          if not VersionUtil.IsShipping() then
            Facade.UIManager:UIBPClassRefEndDebugInfo(uiNavId, UIName2ID.GetNameByID(uiNavId), resInst, uiSettings.BPKey, uiSettings.FullPath)
          end
        else
          logwarning("[Low Memory Log - AliveCount - UIResRef - UIBPClassRefEnd] " .. logReason .. " ClearResRefByPath aliveCount <= 0 ", uiNavId, UIName2ID.GetNameByID(uiNavId), resInst, uiSettings.BPKey, uiSettings.FullPath)
          if not VersionUtil.IsShipping() then
            Facade.UIManager:UIBPClassRefEndDebugInfo(uiNavId, UIName2ID.GetNameByID(uiNavId), resInst, uiSettings.BPKey, uiSettings.FullPath)
          end
        end
      end
    end
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 709-738.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:UltimateClearAllPoolWithRes]
UIManager.UltimateClearAllPoolWithRes = function(self, bCallFullGC, bImmediateCallGC, bImmediateUEGC)
  bCallFullGC = setdefault(bCallFullGC, false)
  bImmediateCallGC = setdefault(bImmediateCallGC, false)
  bImmediateUEGC = setdefault(bImmediateUEGC, false)
  if not VersionUtil.IsShipping() then
    logwarning("[Low Memory Log - AliveCount]  UltimateClearAllPoolWithRes Start!!! ", bCallFullGC, bImmediateCallGC, bImmediateUEGC)
  end
  self._clearTimeWhenUltimating = 0.05
  FINAL_CLOSE_CLEAR_REF = true
  self.bRePoolEnable = false
  self:_InternalClearPool()
  if self._ultimateFinishTimer then
    Timer.CancelDelay(self._ultimateFinishTimer)
    self._ultimateFinishTimer = nil
  end
  if LUA_PENDING_KILL_ENABLE then
    self:UltimateClearFinish(bCallFullGC, bImmediateCallGC, bImmediateUEGC, true, 0)
  else
    local delayFullGCTime = 0.2
    if bImmediateCallGC == false then
      delayFullGCTime = ULuaSubsystem.GetLuaReleaseCallGCDelayTime()
    end
    self._ultimateFinishTimer = Timer.DelayCall(delayFullGCTime, function(self)
      self:UltimateClearFinish(bCallFullGC, bImmediateCallGC, bImmediateUEGC, false, delayFullGCTime)
    end, self)
  end
end

-- Original source @UIManager_AliveCountLogic.lua, lines 740-755.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:UltimateClearFinish]
UIManager.UltimateClearFinish = function(self, bCallFullGC, bImmediateCallGC, bImmediateUEGC, bImmediateOperation, delayFullGCTime)
  self._clearTimeWhenUltimating = 0
  FINAL_CLOSE_CLEAR_REF = originalRefSetting
  if bCallFullGC or bImmediateCallGC then
    ULuaSubsystem.CheckFullGC(bImmediateCallGC, bImmediateUEGC)
  end
  if not VersionUtil.IsShipping() then
    if bImmediateOperation then
      logwarning("[Low Memory Log - AliveCount]  UltimateClearAllPoolWithRes Finish!!! Immediate Call ", 0, bCallFullGC, bImmediateCallGC)
    else
      logwarning("[Low Memory Log - AliveCount]  UltimateClearAllPoolWithRes Finish!!! TimerCall", delayFullGCTime, bCallFullGC, bImmediateCallGC)
    end
  end
  self.bRePoolEnable = true
  self.Events.evtUltimateClearFinished:Invoke(bCallFullGC)
end

return UIManager
