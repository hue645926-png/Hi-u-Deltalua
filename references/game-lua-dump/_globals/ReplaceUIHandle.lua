-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ReplaceUIHandle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReplaceUIHandle = {}

-- Original source @ReplaceUIHandle.lua, lines 20-22.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:Ctor]
ReplaceUIHandle.ReplaceUIHandle_Ctor = function(self, UINavID, fLoadFinCallback, caller, ...)
  self.UINavID = UINavID
end

-- Original source @ReplaceUIHandle.lua, lines 28-45.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:AsyncLoadRes]
ReplaceUIHandle.ReplaceUIHandle_AsyncLoadRes = function(self, bLoadOnly, bInitialHide)
  self._bLoadOnly = setdefault(bLoadOnly, false)
  self._bInitialHide = setdefault(bInitialHide, false)
  if AnalysisUtil.ShouldTraceUI(self.UINavID) then
    AnalysisUtil.StartUIResAsync(self.UINavID)
  end
  local uiSettings = UITable[self.UINavID]
  if uiSettings then
    if uiSettings.UILayer == EUILayer.Stack then
      Facade.UIManager:DisableInput(EInputChangeReason.AssetLoading)
    else
      logerror("[ReplaceUIHandle] ReplaceUIHandle只支持Stack层级UI", self.UINavID)
    end
  end
  self._loadBatchId = self:AsyncLoadResOperation(self._bLoadOnly, self.OnLoadResFinished, self)
end

-- Original source @ReplaceUIHandle.lua, lines 47-54.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:OnLoadResFinished]
ReplaceUIHandle.ReplaceUIHandle_OnLoadResFinished = function(self, mapPath2ResIns)
  if AnalysisUtil.ShouldTraceUI(self.UINavID) then
    AnalysisUtil.StopUIResAsync(self.UINavID)
  end
  self:InternalHandleLinkResFinished(mapPath2ResIns)
end

-- Original source @ReplaceUIHandle.lua, lines 56-74.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:InternalHandleLinkResFinished]
ReplaceUIHandle.ReplaceUIHandle_InternalHandleLinkResFinished = function(self, mapPath2ResIns)
  local uiSettings = UITable[self.UINavID]
  local mapPath2ResIns = mapPath2ResIns
  local bLinkNeeded = false
  if uiSettings and uiSettings.UILayer == EUILayer.Stack and uiSettings.LinkSubStage and table.contains(ESubStage, uiSettings.LinkSubStage) then
    bLinkNeeded = true
  end
  if bLinkNeeded then
    local fUILinkSubStageCallback = CreateCallBack(function(self, allOpeateLevelInfoList, uiNavId)
      self:InternalHandleResFinished(mapPath2ResIns)
    end, self)
    Facade.UIManager:TryLoadLinkSubStageByUIId(self.UINavID, fUILinkSubStageCallback)
  else
    self:InternalHandleResFinished(mapPath2ResIns)
  end
end

-- Original source @ReplaceUIHandle.lua, lines 76-87.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:OnTaskTimeout]
ReplaceUIHandle.ReplaceUIHandle_OnTaskTimeout = function(self, mapPath2ResIns)
  if not self._bLoadOnly and self:CheckIsPendingCreate() then
    logerror("[ ReplaceUIHandle]---------OnTaskTimeout, PendingCreate 等待场景超时且没有触发回调，先创建UI", self.UINavID, self._handleState)
    self:InternalHandleResFinished(mapPath2ResIns)
  elseif self._bLoadOnly then
  else
    logerror("[ ReplaceUIHandle]---------OnTaskTimeout, Not PendingCreate 等待场景超时且没有触发回调，Handle不在PendingCreate状态，不创建UI", self.UINavID, self._handleState)
  end
end

-- Original source @ReplaceUIHandle.lua, lines 89-97.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:InternalHandleResFinished]
ReplaceUIHandle.ReplaceUIHandle_InternalHandleResFinished = function(self, mapPath2ResIns)
  local uiSettings = UITable[self.UINavID]
  if uiSettings and uiSettings.UILayer == EUILayer.Stack then
    Facade.UIManager:EnableInput(EInputChangeReason.AssetLoading)
  end
  HandleSingleBase.OnLoadResFinished(self, mapPath2ResIns)
end

-- Original source @ReplaceUIHandle.lua, lines 102-111.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:AsyncLoadResOperation]
ReplaceUIHandle.ReplaceUIHandle_AsyncLoadResOperation = function(self, bLoadOnly, fOnLoadBatchResFinished, caller)
  local stub, loadBatchId
  local uiSettings = UITable[self.UINavID]
  if uiSettings == nil then
    logbox("UI配置不存在, 请检查EntranceFlow中的模块初始化顺序 :", debug.traceback())
    return
  end
  stub, loadBatchId = Facade.UIManager:AsyncLoadUIAsset(self.UINavID, fOnLoadBatchResFinished, caller)
  return loadBatchId
end

-- Original source @ReplaceUIHandle.lua, lines 114-126.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:CreateObjByLoadedResOperation]
ReplaceUIHandle.ReplaceUIHandle_CreateObjByLoadedResOperation = function(self, loadedResIns)
  local uiSettings = UITable[self.UINavID]
  assertlog(uiSettings)
  local uiIns, bReused = Facade.UIManager:CreateUIObjectByAsset(self.UINavID, loadedResIns)
  if uiIns ~= nil then
    Facade.UIManager:ReplaceStackLastUIToLayer(uiIns, unpack(self.extraParams, 1, self.extraParams.n))
    logwarning("[ReplaceUIHandle] CreateObjByLoadedResOperation 替换栈顶UI完成:", UIName2ID.GetBPFullPathByID(self.UINavID), uiIns, bReused)
  else
    logerror("[ReplaceUIHandle] CreateObjByLoadedResOperation Failed:", uiSettings.BPPath)
  end
  return uiIns
end

-- Original source @ReplaceUIHandle.lua, lines 129-147.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:CreateObjByResMapOperation]
ReplaceUIHandle.ReplaceUIHandle_CreateObjByResMapOperation = function(self, mapPath2ResIns)
  if AnalysisUtil.ShouldTraceUI(self.UINavID) then
    AnalysisUtil.StartUIOpenTime(self.UINavID)
  end
  if mapPath2ResIns == nil or next(mapPath2ResIns) == nil then
    logerror("[ReplaceUIHandle] CreateObjByResMapOperation(mapPath2ResIns) Failed: mapPath2ResIns is nil or empty, 资源加载失败")
    return {}
  end
  local objInsList = {}
  local uiSettings = UITable[self.UINavID]
  assertlog(uiSettings)
  local fullPath = UIName2ID.GetBPFullPathByID(self.UINavID)
  local uiResIns = mapPath2ResIns[fullPath]
  local uiIns = self:CreateObjByLoadedResOperation(uiResIns)
  table.insert(objInsList, uiIns)
  return objInsList
end

-- Original source @ReplaceUIHandle.lua, lines 150-153.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:OnCancelLoadProcess]
ReplaceUIHandle.ReplaceUIHandle_OnCancelLoadProcess = function(self)
  local uiSettings = UITable[self.UINavID]
  logwarning("@@@[ReplaceUIHandle]---------UIIns中断加载,已取消:", uiSettings and uiSettings.BPPath or self.UINavID)
end

-- Original source @ReplaceUIHandle.lua, lines 155-161.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:GetUIIns]
ReplaceUIHandle.ReplaceUIHandle_GetUIIns = function(self)
  if self._handleState == EHandleState.CreateFinish then
    return self.objIns
  else
    logframe("@@@[ReplaceUIHandle]---------UIIns未创建完成")
  end
end

-- Original source @ReplaceUIHandle.lua, lines 163-164.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:Destroy]
ReplaceUIHandle.ReplaceUIHandle_Destroy = function(self)
end

return ReplaceUIHandle
