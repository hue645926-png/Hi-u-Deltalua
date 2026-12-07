-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Resource.ResourceManager
-- Debug sources: @ResourceManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ResourceManager = {}

-- Original source @ResourceManager.lua, lines 40-58.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:Ctor]
ResourceManager.Ctor = function(self)
  self:_GetOrCreateResLoader()
  self._mapResBatchs = {}
  self._httpLoader = HttpLoader:NewIns("ResourceManager.HttpLoader")
  self._httpLoader.evtOnBatchComplete:Bind(self._OnHttpLoaderBatchComplete, self)
  self._mapHttpBatchs = {}
  self._mapResStubs = setmetatable({}, weakmeta_value)
  self._defaultLoadResourcePriority = 208
  self.Events = {
    evtUILodLevelChanged = LuaEvent:NewIns("evtUILodLevelChanged")
  }
end

-- Original source @ResourceManager.lua, lines 60-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:_GetOrCreateResLoader]
ResourceManager.GetOrCreateResLoader = function(self)
  if not self._resLoader then
    self._resLoader = ULuaResourceLoader.Get(GetGameInstance())
    if not ResourceManager.bUseFastResourceLoader then
      self._resLoader.OnBatchComplete:Add(self._OnResLoaderBatchComplete, self)
    end
  end
  return self._resLoader
end

-- Original source @ResourceManager.lua, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:AsyncLoadResource]
ResourceManager.AsyncLoadResource = function(self, stub, fullPath, fCallback, caller, priority)
  local paths = {}
  table.insert(paths, fullPath)
  return self:AsyncLoadResources(stub, paths, fCallback, caller, priority)
end

-- Original source @ResourceManager.lua, lines 98-145.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:AsyncLoadResources]
ResourceManager.AsyncLoadResources = function(self, stub, paths, fCallback, caller, priority)
  if ResourceManager.bUseFastResourceLoader then
    local resLoader = self:_GetOrCreateResLoader()
    return resLoader:FastRequestAsyncLoad(stub, paths, fCallback, caller, priority)
  end
  if stub ~= nil and not self._mapResStubs[stub.stubId] then
    self._mapResStubs[stub.stubId] = stub
  else
  end
  if #paths < 1 then
    safecall(fCallback, caller, {})
    return stub, -1
  end
  local mapPath2Idx = {}
  local pathTArray = slua.Array(EPropertyClass.Str)
  local idx = 1
  for k, fullPath in pairs(paths) do
    if type(fullPath) ~= "string" then
      fullPath = ResPathUtil.GetResSoftPath(fullPath)
    end
    if fullPath and mapPath2Idx[fullPath] == nil then
      pathTArray:Add(fullPath)
      mapPath2Idx[fullPath] = idx
      idx = idx + 1
    end
  end
  local batch = ResBatch:NewIns("ResourceManager.AsyncLoadResources.Batch")
  batch:SetMapPath2Idx(mapPath2Idx)
  local resLoader = self:_GetOrCreateResLoader()
  batch.batchId = resLoader:RequestAsyncLoad(pathTArray, priority or self._defaultLoadResourcePriority)
  batch.stubId = stub ~= nil and stub.stubId or 0
  batch:BindLoadCallback(fCallback, caller)
  self._mapResBatchs[batch.batchId] = batch
  return stub, batch.batchId
end

-- Original source @ResourceManager.lua, lines 149-179.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:_OnResLoaderBatchComplete]
ResourceManager.OnResLoaderBatchComplete = function(self, batchId, resArray)
  local batch = self._mapResBatchs[batchId]
  if batch and not hasdestroy(batch) then
    local result = {}
    local stub = self._mapResStubs[batch.stubId]
    if stub then
      for resPath, idx in pairs(batch.mapPath2Idx) do
        local resInst = resArray:Get(idx - 1)
        stub:AddResRef(resPath, resInst)
        result[resPath] = resInst
      end
    else
      for resPath, idx in pairs(batch.mapPath2Idx) do
        local resInst = resArray:Get(idx - 1)
        result[resPath] = resInst
      end
    end
    batch.evtOnBatchComplete:Invoke(result)
    batch:UnBindLoadCallback()
    batch:Release()
  end
  self._mapResBatchs[batchId] = nil
end

-- Original source @ResourceManager.lua, lines 181-198.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:GetBatchByBatchId]
ResourceManager.GetBatchByBatchId = function(self, batchId)
  if ResourceManager.bUseFastResourceLoader then
    return nil
  end
  if batchId then
    local batch = self._mapResBatchs[batchId]
    if batch and not hasdestroy(batch) then
      return makeweak(batch)
    else
      return false
    end
  else
    logerror("GetBatchByBatchId Fail, batchId is nil")
    return false
  end
end

-- Original source @ResourceManager.lua, lines 200-225.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:CancelLoadByBatchId]
ResourceManager.CancelLoadByBatchId = function(self, batchId)
  if ResourceManager.bUseFastResourceLoader then
    local resLoader = self:_GetOrCreateResLoader()
    resLoader:CancelLoad(batchId)
    return true
  end
  if batchId then
    local batch = self._mapResBatchs[batchId]
    if batch and not hasdestroy(batch) then
      local resLoader = self:_GetOrCreateResLoader()
      resLoader:CancelLoad(batchId)
      batch:UnBindLoadCallback()
      self._mapResBatchs[batchId]:Release()
      self._mapResBatchs[batchId] = nil
      return true
    else
      return false
    end
  else
    logerror("CancelLoadByBatchId Fail, batchId is nil")
    return false
  end
end

-- Original source @ResourceManager.lua, lines 237-241.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:HttpLoadResource]
ResourceManager.HttpLoadResource = function(self, stub, url, fCallback, caller, priority, type)
  local urls = {}
  table.insert(urls, url)
  return self:HttpLoadResources(stub, urls, fCallback, caller, priority, type)
end

-- Original source @ResourceManager.lua, lines 250-270.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:HttpLoadResources]
ResourceManager.HttpLoadResources = function(self, stub, urls, fCallback, caller, priority, type)
  loginfo("ResourceManager:HttpLoadResources", type)
  if stub ~= nil then
    logframe("HttpLoadResources() Begin, stubId:", stub.stubId)
    if not self._mapResStubs[stub.stubId] then
      self._mapResStubs[stub.stubId] = stub
    end
  else
    logframe("HttpLoadResources() Begin")
  end
  local batch = ResBatch:NewIns("ResourceManager.HttpLoadResources.Batch")
  batch.batchId = self._httpLoader:RequestUrls(urls, type)
  batch.stubId = stub ~= nil and stub.stubId or 0
  batch.mapPath2Idx = urls
  batch:BindLoadCallback(fCallback, caller)
  self._mapHttpBatchs[batch.batchId] = batch
  return stub
end

-- Original source @ResourceManager.lua, lines 274-295.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:_OnHttpLoaderBatchComplete]
ResourceManager.OnHttpLoaderBatchComplete = function(self, batchId, mapUrl2Bytes)
  local batch = self._mapHttpBatchs[batchId]
  if batch and not hasdestroy(batch) then
    local result = {}
    local stub = self._mapResStubs[batch.stubId]
    if stub then
      logframe("HttpLoadResources() End, BatchId:", batch.batchId, "stubId:", batch.stubId, "StubName:", stub.stubName)
      for key, value in pairs(mapUrl2Bytes) do
        stub:AddResRef(key, value)
      end
      result = stub:GetResRefs()
    else
      logframe("HttpLoadResources() End, BatchId:", batch.batchId)
      for key, value in pairs(mapUrl2Bytes) do
        result[key] = value
      end
    end
    batch.evtOnBatchComplete:Invoke(result)
    batch:UnBindLoadCallback()
  end
  self._mapHttpBatchs[batchId] = nil
end

-- Original source @ResourceManager.lua, lines 300-305.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:UnloadResources]
ResourceManager.UnloadResources = function(self, stub)
  if stub then
    stub:Release()
    self._mapResStubs[stub.stubId] = nil
  end
end

-- Original source @ResourceManager.lua, lines 310-318.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:GetResourceSizeBytes]
ResourceManager.GetResourceSizeBytes = function(self, objInst, sizeMode)
  sizeMode = setdefault(sizeMode, EResourceSizeMode.EstimatedTotal)
  if isvalid(objInst) then
    local resLoader = self:_GetOrCreateResLoader()
    return resLoader:GetResourceSizeBytes(objInst, sizeMode)
  else
    return 0
  end
end

-- Original source @ResourceManager.lua, lines 321-344.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:Destroy]
ResourceManager.Destroy = function(self)
  if isvalid(self._resLoader) then
    self._resLoader.OnBatchComplete:Clear()
  end
  if isvalid(self._httpLoader) then
    self._httpLoader.evtOnBatchComplete:Unbind(self._OnHttpLoaderBatchComplete, self)
    self._httpLoader:Release()
  end
  if self._mapResStubs then
    for _, stub in pairs(self._mapResStubs) do
      stub:Release()
    end
  end
  if self._mapResBatchs then
    for _, batches in pairs(self._mapResBatchs) do
      batches:Release()
    end
  end
  self._resLoader = nil
  self._httpLoader = nil
  self._mapHttpBatchs = {}
  self._mapResBatchs = {}
end

-- Original source @ResourceManager.lua, lines 347-348.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:OnGameFlowChangeLeave]
ResourceManager.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @ResourceManager.lua, lines 355-363.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:SetUILodLevel]
ResourceManager.SetUILodLevel = function(self, newLevel)
  newLevel = setdefault(newLevel, 0)
  newLevel = math.max(newLevel, 0)
  newLevel = math.min(newLevel, 2)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("UMG.SetUILodLevel %d", newLevel))
  self.Events.evtUILodLevelChanged:Invoke(newLevel)
end

return ResourceManager
