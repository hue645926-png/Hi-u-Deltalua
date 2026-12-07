-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BatchUIHandle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BatchUIHandle = {}

-- Original source @BatchUIHandle.lua, lines 16-18.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:Ctor]
BatchUIHandle.BatchUIHandle_Ctor = function(self, UICacheList, fLoadFinCallback, caller)
  self.UICacheList = UICacheList
end

-- Original source @BatchUIHandle.lua, lines 25-35.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:AsyncLoadResOperation]
BatchUIHandle.BatchUIHandle_AsyncLoadResOperation = function(self, bLoadOnly, fOnLoadBatchResFinished, caller)
  local stub, loadBatchId
  local UINavIDList = {}
  for i, cacheInfo in ipairs(self.UICacheList) do
    local uiSettings = UITable[cacheInfo.UINavID]
    assertlog(uiSettings)
    table.insert(UINavIDList, cacheInfo.UINavID)
  end
  stub, loadBatchId = Facade.UIManager:AsyncLoadUIAssetList(UINavIDList, fOnLoadBatchResFinished, caller)
  return loadBatchId
end

-- Original source @BatchUIHandle.lua, lines 37-40.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:OnLoadResFinished]
BatchUIHandle.BatchUIHandle_OnLoadResFinished = function(self, mapPath2ResIns)
  self:InternalHandleLinkResFinished(mapPath2ResIns)
end

-- Original source @BatchUIHandle.lua, lines 42-85.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:InternalHandleLinkResFinished]
BatchUIHandle.BatchUIHandle_InternalHandleLinkResFinished = function(self, mapPath2ResIns)
  local bLinkNeeded = false
  local finalSubStage = ESubStage.None
  local finalStackUINavID
  local mapPath2ResIns = mapPath2ResIns
  local uiNavIdLinkedList = {}
  local mapSubStageNeedLoad = {}
  for i, cacheInfo in ipairs(self.UICacheList) do
    local uiSettings = UITable[cacheInfo.UINavID]
    assertlog(uiSettings)
    if uiSettings.LinkSubStage and table.contains(ESubStage, uiSettings.LinkSubStage) then
      bLinkNeeded = true
      if not mapSubStageNeedLoad[uiSettings.LinkSubStage] then
        table.insert(uiNavIdLinkedList, cacheInfo.UINavID)
        mapSubStageNeedLoad[uiSettings.LinkSubStage] = true
      end
      if i == #self.UICacheList then
        finalSubStage = uiSettings.LinkSubStage
        finalStackUINavID = cacheInfo.UINavID
      end
    end
  end
  if bLinkNeeded then
    local fUILinkSubStageCallback = CreateCallBack(function(self, allBatchOpeateLevelInfoList, allUINavIDList, allReasonList, allSubStageList, allIsLoadList)
      logwarning("[ UI LinkSubStage ]------------- BatchUIHandle 【全部】批量加载SubStage结束，开始创建UI")
      self:_ReleaseTimer()
      self:InternalHandleResFinished(mapPath2ResIns)
      for i, reason in ipairs(allReasonList) do
        if reason == EOperateStreamLevelReason.TimeOut and allUINavIDList and allSubStageList and allIsLoadList and allUINavIDList[i] and allSubStageList[i] and allIsLoadList[i] ~= nil then
          logerror("BatchUIHandle:InternalHandleLinkResFinished TimeOut", allUINavIDList[i], reason, allSubStageList[i], allIsLoadList[i])
        end
      end
    end, self)
    Facade.UIManager:TryBatchLoadLinkSubStageByUIIdList(uiNavIdLinkedList, mapSubStageNeedLoad, finalStackUINavID, finalSubStage, fUILinkSubStageCallback)
  else
    logwarning("[ UI LinkSubStage ]------------- BatchUIHandle 【无需】批量加载SubStage，开始创建UI")
    self:InternalHandleResFinished(mapPath2ResIns)
  end
end

-- Original source @BatchUIHandle.lua, lines 87-104.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:OnTaskTimeout]
BatchUIHandle.BatchUIHandle_OnTaskTimeout = function(self, mapPath2ResIns)
  local finalStackUINavIDIdx = self.UICacheList and next(self.UICacheList) ~= nil and #self.UICacheList or nil
  local finalStackUINavID
  if finalStackUINavIDIdx ~= nil then
    local uiCacheInfo = self.UICacheList[finalStackUINavIDIdx]
    finalStackUINavID = uiCacheInfo ~= nil and uiCacheInfo.UINavID or nil
  end
  if not self._bLoadOnly and self:CheckIsPendingCreate() then
    logerror("[ BatchUIHandle]---------OnTaskTimeout, PendingCreate 等待场景超时且没有触发回调，先创建UI", finalStackUINavID, self._handleState)
    self:InternalHandleResFinished(mapPath2ResIns)
  elseif self._bLoadOnly then
  else
    logerror("[ BatchUIHandle]---------OnTaskTimeout, Not PendingCreate 等待场景超时且没有触发回调，Handle不在PendingCreate状态，不创建UI", finalStackUINavID, self._handleState)
  end
end

-- Original source @BatchUIHandle.lua, lines 106-109.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:InternalHandleResFinished]
BatchUIHandle.BatchUIHandle_InternalHandleResFinished = function(self, mapPath2ResIns)
  logwarning("[ UI LinkSubStage ]------------- BatchUIHandle InternalHandleResFinished")
  HandleBase.OnLoadResFinished(self, mapPath2ResIns)
end

-- Original source @BatchUIHandle.lua, lines 116-160.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:CreateObjByResMapOperation]
BatchUIHandle.BatchUIHandle_CreateObjByResMapOperation = function(self, mapPath2ResIns)
  if mapPath2ResIns == nil or next(mapPath2ResIns) == nil then
    logerror("BatchUIHandle:CreateObjByResMapOperation(mapPath2ResIns) Failed: mapPath2ResIns is nil or empty, 资源加载失败")
    return {}
  end
  local uiCount = #self.UICacheList
  local objInsList = {}
  for i, cacheInfo in ipairs(self.UICacheList) do
    local uiSettings = UITable[cacheInfo.UINavID]
    assertlog(uiSettings)
    local fullPath = UIName2ID.GetBPFullPathByID(cacheInfo.UINavID)
    local uiResIns = mapPath2ResIns[fullPath]
    local uiIns, bReused = Facade.UIManager:CreateUIObjectByAsset(cacheInfo.UINavID, uiResIns)
    local uiSettings = uiIns:GetUISettings()
    if uiSettings then
      local layerType = uiSettings.UILayer
      if layerType == EUILayer.Stack then
        logwarning("BatchUIHandle:CreateObjByResMapOperation [批量新建] ", UIName2ID.GetBPFullPathByID(cacheInfo.UINavID), uiIns, bReused)
      end
    end
    if uiIns ~= nil then
      cacheInfo.params = cacheInfo.params or {}
      local length = cacheInfo.params.n or table.maxn(cacheInfo.params)
      if i < uiCount then
        if self._bInitialHide and not uiIns.bViewInitialHide then
          uiIns.bViewInitialHide = true
        end
        if not uiIns.bViewInitialHide then
          Facade.UIManager:PushSilenceUI(uiIns, unpack(cacheInfo.params, 1, length))
        else
          Facade.UIManager:AddUIToLayer(uiIns, unpack(cacheInfo.params, 1, length))
        end
      else
        Facade.UIManager:AddUIToLayer(uiIns, unpack(cacheInfo.params, 1, length))
      end
      table.insert(objInsList, uiIns)
    else
      logerror("BatchUIHandle:CreateObjByResMapOperation(mapPath2ResIns) Failed:", uiSettings.BPPath)
    end
  end
  return objInsList
end

-- Original source @BatchUIHandle.lua, lines 163-168.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:OnCancelLoadProcess]
BatchUIHandle.BatchUIHandle_OnCancelLoadProcess = function(self)
  for i, cacheInfo in ipairs(self.UICacheList) do
    local uiSettings = UITable[cacheInfo.UINavID]
    logwarning("@@@[BatchUIHandle]---------UIIns中断加载,已取消:", uiSettings.BPPath)
  end
end

-- Original source @BatchUIHandle.lua, lines 170-171.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:Destroy]
BatchUIHandle.BatchUIHandle_Destroy = function(self)
end

return BatchUIHandle
