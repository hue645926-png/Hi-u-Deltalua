-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.UIManager
-- Debug sources: @UIManager_ResLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager = {}

-- Original source @UIManager_ResLogic.lua, lines 79-115.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AsyncLoadUIAsset].<upvalue:recursiveGetUIList>
UIManager.AsyncLoadUIAsset = function(UINavID, fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList)
  fullPathList = fullPathList or {}
  skipPathList = skipPathList or {}
  mapFullPath2IsSubUIRes = mapFullPath2IsSubUIRes or {}
  allSubUINavIDList = allSubUINavIDList or {}
  local uiSettings = UITable[UINavID]
  if uiSettings ~= DummyUISettings and UIName2ID.GetIsOnShelveByID(UINavID) and UIName2ID.GetIsMountedByID(UINavID) then
    if uiSettings then
      if uiSettings.UILayer == EUILayer.Sub then
        local fullPath = UIName2ID.GetBPFullPathByID(UINavID)
        if fullPath then
          mapFullPath2IsSubUIRes[fullPath] = true
        end
        table.insert(allSubUINavIDList, UINavID)
      end
      if not Facade.UIManager:CheckUIHasBeenLoaded(UINavID) then
        table.insert(fullPathList, UIName2ID.GetBPFullPathByID(UINavID))
        if not VersionUtil.IsShipping() then
          loginfo("[ Low Memory Log - UIResRef ] No cache found in stubs, start loading", UIName2ID.GetBPFullPathByID(UINavID))
        end
      else
        table.insert(skipPathList, UIName2ID.GetBPFullPathByID(UINavID))
      end
      if uiSettings.SubUIs then
        for _, subUIId in ipairs(uiSettings.SubUIs) do
          recursiveGetUIList(subUIId, fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList)
        end
      end
    else
      assertlog(uiSettings, "recursiveGetUIList load ui asset failed, UISettings is nil, Please check UITable, UINavID:" .. UINavID)
      logerror("反向依赖了尚未初始化的模块的UI，UISettings is nil 请检查", UIName2ID.GetNameByID(UINavID), debug.traceback())
    end
  end
  return fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList
end

-- Original source @UIManager_ResLogic.lua, lines 117-151.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CheckUIHasBeenLoaded].<upvalue:recursiveCheckAnyUIUnload>
UIManager.CheckUIHasBeenLoaded = function(UINavID)
  local uiSettings = UITable[UINavID]
  if uiSettings ~= DummyUISettings and UIName2ID.GetIsOnShelveByID(UINavID) and UIName2ID.GetIsMountedByID(UINavID) then
    if uiSettings then
      local fullPath = UIName2ID.GetBPFullPathByID(UINavID)
      if not Facade.UIManager:TryGetLoadedResByPath(fullPath) then
        loginfo("[AsyncLoadCheck - recursiveCheckAnyUIUnload] UpdateDynamicSubUIIdListById DynamicSubUIList ----------- 发现未加载的动态SubUI:", fullPath)
        return true
      else
        if Facade.UIManager:CheckIfDynamicSubUIListByUINavID(UINavID) then
          for _, subUIId in ipairs(Facade.UIManager._mapUIId2DynamicSubUIIdList[UINavID]) do
            local bHasAnyUIUnload = recursiveCheckAnyUIUnload(subUIId)
            if bHasAnyUIUnload then
              return bHasAnyUIUnload
            end
          end
        end
        if uiSettings.SubUIs then
          for _, subUIId in ipairs(uiSettings.SubUIs) do
            local bHasAnyUIUnload = recursiveCheckAnyUIUnload(subUIId)
            if bHasAnyUIUnload then
              return bHasAnyUIUnload
            end
          end
        end
      end
    else
      assertlog(uiSettings, "recursiveCheckAnyUIUnload load ui asset failed, UISettings is nil, Please check UITable, UINavID:" .. UINavID)
      logerror("反向依赖了尚未初始化的模块的UI，UISettings is nil 请检查", UIName2ID.GetNameByID(UINavID), debug.traceback())
      return true
    end
  end
  return false
end

-- Original source @UIManager_ResLogic.lua, lines 154-171.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryAddDynamicSubUIList]
UIManager.TryAddDynamicSubUIList = function(self, UINavID, fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList)
  fullPathList = fullPathList or {}
  skipPathList = skipPathList or {}
  mapFullPath2IsSubUIRes = mapFullPath2IsSubUIRes or {}
  allSubUINavIDList = allSubUINavIDList or {}
  if self:CheckIfDynamicSubUIListByUINavID(UINavID) then
    for _, subUIId in ipairs(self._mapUIId2DynamicSubUIIdList[UINavID]) do
      if UITable[subUIId] then
        loginfo("[DynamicSubUIList Log] ---- UIManager:TryAddDynamicSubUIList recursiveGetUIList 递归加载中", UITable[subUIId].BPPath)
      end
      recursiveGetUIList(subUIId, fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList)
    end
  elseif UITable[UINavID] then
  end
end

-- Original source @UIManager_ResLogic.lua, lines 173-194.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:UpdateDynamicSubUIIdListById]
UIManager.UpdateDynamicSubUIIdListById = function(self, UINavID, dynamicSubUIList)
  local preDynamicList = self._mapUIId2DynamicSubUIIdList[UINavID]
  local mapId2bRemain = {}
  if dynamicSubUIList and next(dynamicSubUIList) then
    for idx, uiId in ipairs(dynamicSubUIList) do
      mapId2bRemain[uiId] = true
      if UITable[uiId] then
        logwarning("[DynamicSubUIList Log] ---- UIManager:UpdateDynamicSubUIIdListById 需要加载的动态子UI", UITable[uiId].BPPath)
      end
    end
  end
  if preDynamicList and next(preDynamicList) then
    self.stubDynamicSubUIRes:ClearResRefsByCondition(CreateCallBack(self.CheckDynamicSubUIsCondition, self, mapId2bRemain))
  end
  self._mapUIId2DynamicSubUIIdList[UINavID] = dynamicSubUIList
end

-- Original source @UIManager_ResLogic.lua, lines 196-207.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CheckDynamicSubUIsCondition]
UIManager.CheckDynamicSubUIsCondition = function(self, mapId2bRemain, resPath, resInst)
  local uiPath = ResPathUtil.ConvertUIBPPathByFullPath(resPath)
  local className = UIBPPath2Cls[uiPath]
  local uiNavId = UIBPCls2ID[className]
  if UITable[uiNavId] then
  end
  if not mapId2bRemain[uiNavId] then
    loginfo("[DynamicSubUIList Log] UpdateDynamicSubUIIdListById DynamicSubUIList ----------- 当前动态SubUI被增量减去:", resPath)
  end
  return not mapId2bRemain[uiNavId]
end

-- Original source @UIManager_ResLogic.lua, lines 209-211.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CheckIfDynamicSubUIListByUINavID]
UIManager.CheckIfDynamicSubUIListByUINavID = function(self, UINavID)
  return self._mapUIId2DynamicSubUIIdList and self._mapUIId2DynamicSubUIIdList[UINavID] and next(self._mapUIId2DynamicSubUIIdList[UINavID])
end

-- Original source @UIManager_ResLogic.lua, lines 222-225.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:PreloadPermanentUIAsset]
UIManager.PreloadPermanentUIAsset = function(self, UINavID, fLoadFinCallback, caller, priority)
  loginfo("[ LoadingAndRes Debug ] ------------- UIManager:PreloadPermanentUIAsset [常驻]")
  return self:_DoPreloadUIAsset(UINavID, fLoadFinCallback, caller, priority, self.stubPermanentUIRes)
end

-- Original source @UIManager_ResLogic.lua, lines 232-235.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:PreloadPermanentUIAssetList]
UIManager.PreloadPermanentUIAssetList = function(self, UINavIDList, fLoadFinCallback, caller, priority)
  loginfo("[ LoadingAndRes Debug ] ------------- UIManager:PreloadPermanentUIAssetList [常驻]")
  return self:_DoPreLoadUIAssetList(UINavIDList, fLoadFinCallback, caller, priority, self.stubPermanentUIRes)
end

-- Original source @UIManager_ResLogic.lua, lines 246-249.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:PreloadLoadingUIAsset]
UIManager.PreloadLoadingUIAsset = function(self, UINavID, fLoadFinCallback, caller, priority)
  loginfo("[ LoadingAndRes Debug ] ------------- UIManager:PreloadLoadingUIAsset [Loading]")
  return self:_DoPreloadUIAsset(UINavID, fLoadFinCallback, caller, priority, self.stubLoadingUIRes)
end

-- Original source @UIManager_ResLogic.lua, lines 257-260.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:PreloadLoadingUIAssetList]
UIManager.PreloadLoadingUIAssetList = function(self, UINavIDList, fLoadFinCallback, caller, priority)
  loginfo("[ LoadingAndRes Debug ] ------------- UIManager:PreloadLoadingUIAssetList [Loading]")
  return self:_DoPreLoadUIAssetList(UINavIDList, fLoadFinCallback, caller, priority, self.stubLoadingUIRes)
end

-- Original source @UIManager_ResLogic.lua, lines 263-267.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:PreloadLoadingUIAssetListObsolete]
UIManager.PreloadLoadingUIAssetListObsolete = function(self, UINavIDList, fLoadFinCallback, caller, priority)
  if self:GetIsEnableLuaPreloadUIs() == false then
    self:PreloadLoadingUIAssetList(UINavIDList, fLoadFinCallback, caller, priority)
  end
end

-- Original source @UIManager_ResLogic.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:GetIsEnableLuaPreloadUIs]
UIManager.GetIsEnableLuaPreloadUIs = function(self)
  return self._is_enable_lua_preload_uis
end

-- Original source @UIManager_ResLogic.lua, lines 278-317.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_DoPreloadUIAsset]
UIManager.DoPreloadUIAsset = function(self, UINavID, fLoadFinCallback, caller, priority, chosenPreloadStub)
  chosenPreloadStub = setdefault(chosenPreloadStub, self.stubPermanentUIRes)
  local uiSettings = UITable[UINavID]
  assertlog(uiSettings, "PreloadPermanentUIAsset failed, uiSettings is nil, Please check UITable")
  local fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList = recursiveGetUIList(UINavID)
  self:TryAddDynamicSubUIList(UINavID, fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList)
  local loadingGid = UIUtil.GetAsyncGid()
  self:OnResPathsStartAsyncLoading(allSubUINavIDList, loadingGid)
  local fOnPreLoadFin = CreateCallBack(function(self, mapPath2ResIns)
    if AnalysisUtil.ShouldTraceUI(UINavID) then
      AnalysisUtil.StopPreloadTime(UINavID)
    end
    self:InternalLoadResRefWithLog({UINavID}, fullPathList, mapPath2ResIns, "Reason _DoPreloadUIAsset")
    for idx, skipFullPath in ipairs(skipPathList) do
      mapPath2ResIns[skipFullPath] = self:TryGetLoadedResByPath(skipFullPath)
    end
    if Facade.ResourceManager.bUseFastResourceLoader then
      chosenPreloadStub:MergeResRefs(mapPath2ResIns)
    end
    self:_TryHandleSubUIRes(UINavID, mapFullPath2IsSubUIRes, mapPath2ResIns)
    local fullPath = UIName2ID.GetBPFullPathByID(UINavID)
    local uiIns = mapPath2ResIns[fullPath]
    safecall(fLoadFinCallback, caller, uiIns)
    self:OnResPathsFinishAsyncLoading(loadingGid)
  end, self)
  if AnalysisUtil.ShouldTraceUI(UINavID) then
    AnalysisUtil.StartPreloadTime(UINavID)
  end
  local stub, batchId = Facade.ResourceManager:AsyncLoadResources(chosenPreloadStub, fullPathList, fOnPreLoadFin, nil, priority)
  return stub, batchId, loadingGid
end

-- Original source @UIManager_ResLogic.lua, lines 324-378.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_DoPreLoadUIAssetList]
UIManager.DoPreLoadUIAssetList = function(self, UINavIDList, fLoadFinCallback, caller, priority, chosenPreloadStub)
  chosenPreloadStub = setdefault(chosenPreloadStub, self.stubPermanentUIRes)
  if UINavIDList and next(UINavIDList) then
    local fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList = {}, {}, {}, {}
    for _, UINavID in ipairs(UINavIDList) do
      local uiSettings = UITable[UINavID]
      assertlog(uiSettings)
      if uiSettings == nil then
        logerror(debug.traceback())
      end
      recursiveGetUIList(UINavID, fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList)
    end
    local loadingGid = UIUtil.GetAsyncGid()
    self:OnResPathsStartAsyncLoading(allSubUINavIDList, loadingGid)
    local fOnPreLoadFin = CreateCallBack(function(self, mapPath2ResIns)
      self:InternalLoadResRefWithLog(UINavIDList, fullPathList, mapPath2ResIns, "Reason _DoPreLoadUIAssetList")
      for idx, skipFullPath in ipairs(skipPathList) do
        mapPath2ResIns[skipFullPath] = self:TryGetLoadedResByPath(skipFullPath)
      end
      local mapNavId2UIIns = {}
      for _, UINavID in ipairs(UINavIDList) do
        local uiSettings = UITable[UINavID]
        local fullPath = UIName2ID.GetBPFullPathByID(UINavID)
        local uiIns = mapPath2ResIns[fullPath]
        mapNavId2UIIns[UINavID] = uiIns
      end
      if Facade.ResourceManager.bUseFastResourceLoader then
        chosenPreloadStub:MergeResRefs(mapPath2ResIns)
      end
      for fullPath, bSubUI in pairs(mapFullPath2IsSubUIRes) do
        if bSubUI then
          local uiIns = mapPath2ResIns[fullPath]
          self.stubRuntimeSubUIRes:AddResRef(fullPath, uiIns)
        end
      end
      safecall(fLoadFinCallback, caller, mapNavId2UIIns)
      Facade.LuaCreateUIManager:TryPreCreateUI(mapNavId2UIIns)
      self:OnResPathsFinishAsyncLoading(loadingGid)
    end, self)
    local stub, batchId = Facade.ResourceManager:AsyncLoadResources(chosenPreloadStub, fullPathList, fOnPreLoadFin, nil, priority)
    return stub, batchId, loadingGid
  else
    logerror("UIManager:_DoPreLoadUIAssetList UINavIDList is nil or empty !!!!")
    return
  end
end

-- Original source @UIManager_ResLogic.lua, lines 389-419.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AsyncLoadUIAsset]
UIManager.AsyncLoadUIAsset__L389_419 = function(self, UINavID, fOnResLoadFinished, caller, priority)
  local uiSettings = UITable[UINavID]
  assertlog(uiSettings)
  local fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList = recursiveGetUIList(UINavID)
  self:TryAddDynamicSubUIList(UINavID, fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList)
  local loadingGid = UIUtil.GetAsyncGid()
  self:OnResPathsStartAsyncLoading(allSubUINavIDList, loadingGid)
  local fOnLoadFinCallback = CreateCallBack(function(self, mapPath2ResIns)
    self:InternalLoadResRefWithLog({UINavID}, fullPathList, mapPath2ResIns, "Reason AsyncLoadUIAsset")
    for idx, skipFullPath in ipairs(skipPathList) do
      mapPath2ResIns[skipFullPath] = self:TryGetLoadedResByPath(skipFullPath)
    end
    if Facade.ResourceManager.bUseFastResourceLoader then
      self.stubRuntimeUIRes:MergeResRefs(mapPath2ResIns)
    end
    self:_TryHandleSubUIRes(UINavID, mapFullPath2IsSubUIRes, mapPath2ResIns)
    safecall(fOnResLoadFinished, caller, mapPath2ResIns, loadingGid)
    self:OnResPathsFinishAsyncLoading(loadingGid)
  end, self)
  local stub, batchId = Facade.ResourceManager:AsyncLoadResources(self.stubRuntimeUIRes, fullPathList, fOnLoadFinCallback, nil, priority)
  return stub, batchId, loadingGid
end

-- Original source @UIManager_ResLogic.lua, lines 421-446.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_TryHandleSubUIRes]
UIManager.TryHandleSubUIRes = function(self, UINavID, mapFullPath2IsSubUIRes, mapPath2ResIns)
  if self:CheckIfDynamicSubUIListByUINavID(UINavID) then
    local mapResPath2Dynamic = {}
    for _, subUIId in ipairs(self._mapUIId2DynamicSubUIIdList[UINavID]) do
      if UITable[subUIId] then
        local fullPath = UIName2ID.GetBPFullPathByID(subUIId)
        local resIns = mapPath2ResIns[fullPath]
        self.stubDynamicSubUIRes:AddResRef(fullPath, resIns)
        mapResPath2Dynamic[fullPath] = true
      end
    end
    for fullPath, bSubUI in pairs(mapFullPath2IsSubUIRes) do
      if bSubUI and not mapResPath2Dynamic[fullPath] then
        local uiIns = mapPath2ResIns[fullPath]
        self.stubRuntimeSubUIRes:AddResRef(fullPath, uiIns)
      end
    end
  else
    for fullPath, bSubUI in pairs(mapFullPath2IsSubUIRes) do
      if bSubUI then
        local uiIns = mapPath2ResIns[fullPath]
        self.stubRuntimeSubUIRes:AddResRef(fullPath, uiIns)
      end
    end
  end
end

-- Original source @UIManager_ResLogic.lua, lines 453-489.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AsyncLoadUIAssetList]
UIManager.AsyncLoadUIAssetList = function(self, UINavIDList, fOnResLoadFinished, caller, priority)
  local fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList = {}, {}, {}, {}
  for _, UINavID in ipairs(UINavIDList) do
    local uiSettings = UITable[UINavID]
    assertlog(uiSettings)
    recursiveGetUIList(UINavID, fullPathList, skipPathList, mapFullPath2IsSubUIRes, allSubUINavIDList)
  end
  local loadingGid = UIUtil.GetAsyncGid()
  self:OnResPathsStartAsyncLoading(allSubUINavIDList, loadingGid)
  local fOnLoadFinCallback = CreateCallBack(function(self, mapPath2ResIns)
    self:InternalLoadResRefWithLog(UINavIDList, fullPathList, mapPath2ResIns, "Reason AsyncLoadUIAssetList")
    for idx, skipFullPath in ipairs(skipPathList) do
      mapPath2ResIns[skipFullPath] = self:TryGetLoadedResByPath(skipFullPath)
    end
    if Facade.ResourceManager.bUseFastResourceLoader then
      self.stubRuntimeUIRes:MergeResRefs(mapPath2ResIns)
    end
    for fullPath, bSubUI in pairs(mapFullPath2IsSubUIRes) do
      if bSubUI then
        local uiIns = mapPath2ResIns[fullPath]
        self.stubRuntimeSubUIRes:AddResRef(fullPath, uiIns)
      end
    end
    safecall(fOnResLoadFinished, caller, mapPath2ResIns, loadingGid)
    self:OnResPathsFinishAsyncLoading(loadingGid)
  end, self)
  local stub, batchId = Facade.ResourceManager:AsyncLoadResources(self.stubRuntimeUIRes, fullPathList, fOnLoadFinCallback, nil, priority)
  return stub, batchId, loadingGid
end

-- Original source @UIManager_ResLogic.lua, lines 494-526.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CheckUIHasBeenLoaded_Deprecated]
UIManager.CheckUIHasBeenLoaded_Deprecated = function(self, UINavID)
  local uiSettings = UITable[UINavID]
  assertlog(uiSettings)
  local fullPath = UIName2ID.GetBPFullPathByID(UINavID)
  assert(fullPath, "check " .. tostring(uiSettings.LuaPath))
  local bNormalFound = self.stubPermanentUIRes:TryGetResByPath(fullPath) ~= nil or self.stubLoadingUIRes:TryGetResByPath(fullPath) ~= nil or self.stubRuntimeSubUIRes:TryGetResByPath(fullPath) ~= nil or self.stubRuntimeUIRes:TryGetResByPath(fullPath) ~= nil
  local bDynamicFound = false
  if not bNormalFound and self:CheckIfDynamicSubUIListByUINavID(UINavID) then
    local bHasAnyUIUnload = recursiveCheckAnyUIUnload(UINavID)
    if not bHasAnyUIUnload then
      bDynamicFound = self.stubDynamicSubUIRes:TryGetResByPath(fullPath) ~= nil
    else
      loginfo("[AsyncLoadCheck - recursiveCheckAnyUIUnload] UpdateDynamicSubUIIdListById DynamicSubUIList 存在未加载的动态SubUI 判定 [整体] 重新加载", fullPath)
    end
    if not bDynamicFound then
    else
    end
  else
  end
  goto lbl_75
  ::lbl_75::
  return bNormalFound or bDynamicFound
end

-- Original source @UIManager_ResLogic.lua, lines 528-552.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CheckUIHasBeenLoaded]
UIManager.CheckUIHasBeenLoaded__L528_552 = function(self, UINavID)
  local uiSettings = UITable[UINavID]
  assertlog(uiSettings, "uiSettings is invalid, UINavID:" .. tostring(UINavID))
  local fullPath = UIName2ID.GetBPFullPathByID(UINavID)
  assert(fullPath, "fullPath is invalid, LuaPath:" .. tostring(uiSettings.LuaPath), "please check LuaBpAssetConfig(Content/DataTables|Content/R13N/PC/DataTables)")
  local bDynamicFound = false
  if self:CheckIfDynamicSubUIListByUINavID(UINavID) then
    local bHasAnyUIUnload = recursiveCheckAnyUIUnload(UINavID)
    if bHasAnyUIUnload then
      loginfo("[AsyncLoadCheck - recursiveCheckAnyUIUnload] UpdateDynamicSubUIIdListById DynamicSubUIList 中存在未加载的SubUI 判定为需要 [整体] 重新加载", fullPath)
      return not bHasAnyUIUnload
    end
    bDynamicFound = self.stubDynamicSubUIRes:TryGetResByPath(fullPath) ~= nil
  end
  local bNormalFound = false
  if not bDynamicFound then
    bNormalFound = self.stubPermanentUIRes:TryGetResByPath(fullPath) ~= nil or self.stubLoadingUIRes:TryGetResByPath(fullPath) ~= nil or self.stubRuntimeSubUIRes:TryGetResByPath(fullPath) ~= nil or self.stubRuntimeUIRes:TryGetResByPath(fullPath) ~= nil
  end
  return bNormalFound or bDynamicFound
end

-- Original source @UIManager_ResLogic.lua, lines 554-572.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryGetLoadedResByPath]
UIManager.TryGetLoadedResByPath = function(self, fullPath)
  local loadStubInOrderList = {
    self.stubPermanentUIRes,
    self.stubLoadingUIRes,
    self.stubRuntimeSubUIRes,
    self.stubRuntimeUIRes,
    self.stubDynamicSubUIRes,
    self.stubResponsibleSubUIRes
  }
  local resIns
  for order, stub in ipairs(loadStubInOrderList) do
    resIns = stub:TryGetResByPath(fullPath)
    if resIns then
      return resIns
    end
  end
  return resIns
end

-- Original source @UIManager_ResLogic.lua, lines 578-581.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearPreloadStubByCondition]
UIManager.ClearPreloadStubByCondition = function(self, fConditionCheck)
  self.stubPermanentUIRes:ClearResRefsByCondition(fConditionCheck)
end

-- Original source @UIManager_ResLogic.lua, lines 584-595.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearUIResStub]
UIManager.ClearUIResStub = function(self, bClearSub)
  self:ClearAliveCountList()
  if bClearSub then
    self.stubRuntimeSubUIRes:ClearAllResRefs()
    loginfo("[DynamicSubUIList Log] UpdateDynamicSubUIIdListById bClearSub = true ----------- self.stubRuntimeSubUIRes:ClearAllResRefs()")
  end
  self.stubRuntimeUIRes:ClearAllResRefs()
  self.stubDynamicSubUIRes:ClearAllResRefs()
  loginfo("[DynamicSubUIList Log] UpdateDynamicSubUIIdListById ClearUIResStub ----------- self.stubDynamicSubUIRes:ClearAllResRefs()")
  self._mapUIId2DynamicSubUIIdList = {}
  self.stubUIImageRes:ClearAllResRefs()
end

-- Original source @UIManager_ResLogic.lua, lines 598-601.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearExUIResStub]
UIManager.ClearExUIResStub = function(self)
  self.stubPermanentUIRes:ClearAllResRefs()
  self.stubLoadingUIRes:ClearAllResRefs()
end

-- Original source @UIManager_ResLogic.lua, lines 603-605.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearLoadingResStub]
UIManager.ClearLoadingResStub = function(self)
  self.stubLoadingUIRes:ClearAllResRefs()
end

-- Original source @UIManager_ResLogic.lua, lines 607-609.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearUIImageRes]
UIManager.ClearUIImageRes = function(self)
  self.stubUIImageRes:ClearAllResRefs()
end

-- Original source @UIManager_ResLogic.lua, lines 614-627.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearResRefByUINavIDList]
UIManager.ClearResRefByUINavIDList = function(self, UINavIDList, chosenStubList)
  local bResult, expectedCount, actualCount = self:TryClearResRefByUINavIDList(UINavIDList, chosenStubList)
  if VersionUtil.IsShipping() then
    return
  end
  local percentage = 0 < expectedCount and math.floor(actualCount / expectedCount * 100) or 0
  if bResult then
    logwarning("[Low Memory Log] ClearResRefByUINavIDList 清理成功 预期:", expectedCount, "实际:", actualCount, "完成率:", percentage .. "%")
  else
    logerror("[Low Memory Log] ClearResRefByUINavIDList 清理失败 预期:", expectedCount, "实际:", actualCount, "完成率:", percentage .. "%")
  end
end

-- Original source @UIManager_ResLogic.lua, lines 631-640.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearResRefByUINavIDListAllStub]
UIManager.ClearResRefByUINavIDListAllStub = function(self, UINavIDList)
  local allStubList = {
    self.stubRuntimeUIRes,
    self.stubLoadingUIRes,
    self.stubPermanentUIRes,
    self.stubRuntimeSubUIRes,
    self.stubDynamicSubUIRes
  }
  self:ClearResRefByUINavIDList(UINavIDList, allStubList)
end

-- Original source @UIManager_ResLogic.lua, lines 645-685.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:UpdateUIResStubRefCount]
UIManager.UpdateUIResStubRefCount = function(self, resInst, resPath)
  local existStubNamestr = ""
  local calcCount = 0
  for idx, eStubType in pairs(EUIStubType) do
    if eStubType then
      local eachStubName = MapUIStubType2Name[eStubType]
      if eachStubName then
        local eachResStub = self[eachStubName]
        if eachResStub and eachResStub:TryGetResByPath(resPath) then
          calcCount = calcCount + 1
          existStubNamestr = existStubNamestr .. eachStubName .. " | "
        end
      end
    end
  end
  if isvalid(resInst) then
    if calcCount <= 0 then
      RefUtil.RemoveRef(resInst)
      if not VersionUtil.IsShipping() then
        logframe("[Low Memory Log - UIResRef - ResStubRefEnd ] RefUtil.RemoveRef in all stub", resInst, resPath)
      end
    elseif not RefUtil.HasRef(resInst) then
      RefUtil.AddRef(resInst)
      if not VersionUtil.IsShipping() then
        logframe("[Low Memory Log - UIResRef - ResStubRefStart ] RefUtil.AddRef in stub", resInst, resPath, existStubNamestr)
      end
    else
      RefUtil.AddRef(resInst)
      if not VersionUtil.IsShipping() then
        logframe("[Low Memory Log - UIResRef - ResStubRefEnd ] RefUtil.RemainRef in stub", resInst, resPath, existStubNamestr)
      end
    end
  elseif not VersionUtil.IsShipping() then
    logframe("[Low Memory Log - UIResRef - ResStubRefEnd ] RefUtil resInst has been released", resInst, resPath)
  end
end

-- Original source @UIManager_ResLogic.lua, lines 691-705.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_ReleaseAllResStub]
UIManager.ReleaseAllResStub = function(self)
  self:ClearAliveCountList()
  Facade.ResourceManager:UnloadResources(self.stubPermanentUIRes)
  Facade.ResourceManager:UnloadResources(self.stubLoadingUIRes)
  Facade.ResourceManager:UnloadResources(self.stubRuntimeUIRes)
  Facade.ResourceManager:UnloadResources(self.stubRuntimeSubUIRes)
  Facade.ResourceManager:UnloadResources(self.stubDynamicSubUIRes)
  Facade.ResourceManager:UnloadResources(self.stubUIImageRes)
  self.stubPermanentUIRes = nil
  self.stubLoadingUIRes = nil
  self.stubRuntimeUIRes = nil
  self.stubRuntimeSubUIRes = nil
  self.stubDynamicSubUIRes = nil
  self.stubUIImageRes = nil
end

return UIManager
