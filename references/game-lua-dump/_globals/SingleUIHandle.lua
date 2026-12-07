-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SingleUIHandle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SingleUIHandle = {}

-- Original source @SingleUIHandle.lua, lines 18-20.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:Ctor]
SingleUIHandle.SingleUIHandle_Ctor = function(self, UINavID, fLoadFinCallback, caller, ...)
  self.UINavID = UINavID
end

-- Original source @SingleUIHandle.lua, lines 26-47.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:AsyncLoadRes]
SingleUIHandle.SingleUIHandle_AsyncLoadRes = function(self, bLoadOnly, bInitialHide)
  self._bLoadOnly = setdefault(bLoadOnly, false)
  self._bInitialHide = setdefault(bInitialHide, false)
  if AnalysisUtil.ShouldTraceUI(self.UINavID) then
    AnalysisUtil.StartUIResAsync(self.UINavID)
  end
  local uiSettings = UITable[self.UINavID]
  if uiSettings then
    if DFHD_LUA == 1 then
      local uiLayer = uiSettings.UILayer
      if uiLayer ~= EUILayer.Sub and uiLayer ~= EUILayer.Tip and uiLayer ~= EUILayer.HUD then
        Facade.UIManager:DisableInput(EInputChangeReason.AssetLoading)
      end
    elseif uiSettings.UILayer ~= EUILayer.Sub then
      Facade.UIManager:DisableInput(EInputChangeReason.AssetLoading)
    end
  end
  self._loadBatchId = self:AsyncLoadResOperation(self._bLoadOnly, self.OnLoadResFinished, self)
end

-- Original source @SingleUIHandle.lua, lines 49-56.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:OnLoadResFinished]
SingleUIHandle.SingleUIHandle_OnLoadResFinished = function(self, mapPath2ResIns)
  if AnalysisUtil.ShouldTraceUI(self.UINavID) then
    AnalysisUtil.StopUIResAsync(self.UINavID)
  end
  self:InternalHandleLinkResFinished(mapPath2ResIns)
end

-- Original source @SingleUIHandle.lua, lines 58-77.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:InternalHandleLinkResFinished]
SingleUIHandle.SingleUIHandle_InternalHandleLinkResFinished = function(self, mapPath2ResIns)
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

-- Original source @SingleUIHandle.lua, lines 79-90.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:OnTaskTimeout]
SingleUIHandle.SingleUIHandle_OnTaskTimeout = function(self, mapPath2ResIns)
  if not self._bLoadOnly and self:CheckIsPendingCreate() then
    logerror("[ SingleUIHandle]---------OnTaskTimeout, PendingCreate 等待场景超时且没有触发回调，先创建UI", self.UINavID, self._handleState)
    self:InternalHandleResFinished(mapPath2ResIns)
  elseif self._bLoadOnly then
  else
    logerror("[ SingleUIHandle]---------OnTaskTimeout, Not PendingCreate 等待场景超时且没有触发回调，Handle不在PendingCreate状态，不创建UI", self.UINavID, self._handleState)
  end
end

-- Original source @SingleUIHandle.lua, lines 92-107.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:InternalHandleResFinished]
SingleUIHandle.SingleUIHandle_InternalHandleResFinished = function(self, mapPath2ResIns)
  local uiSettings = UITable[self.UINavID]
  if uiSettings then
    if DFHD_LUA == 1 then
      local uiLayer = uiSettings.UILayer
      if uiLayer ~= EUILayer.Sub and uiLayer ~= EUILayer.Tip and uiLayer ~= EUILayer.HUD then
        Facade.UIManager:EnableInput(EInputChangeReason.AssetLoading)
      end
    elseif uiSettings.UILayer ~= EUILayer.Sub then
      Facade.UIManager:EnableInput(EInputChangeReason.AssetLoading)
    end
  end
  HandleSingleBase.OnLoadResFinished(self, mapPath2ResIns)
end

-- Original source @SingleUIHandle.lua, lines 110-122.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:ActiveUIIns]
SingleUIHandle.SingleUIHandle_ActiveUIIns = function(self, uiIns)
end

-- Original source @SingleUIHandle.lua, lines 127-136.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:AsyncLoadResOperation]
SingleUIHandle.SingleUIHandle_AsyncLoadResOperation = function(self, bLoadOnly, fOnLoadBatchResFinished, caller)
  local stub, loadBatchId
  local uiSettings = UITable[self.UINavID]
  if uiSettings == nil then
    logbox("UI配置不存在, 请检查EntranceFlow中的模块初始化顺序 :", debug.traceback())
    return
  end
  stub, loadBatchId = Facade.UIManager:AsyncLoadUIAsset(self.UINavID, fOnLoadBatchResFinished, caller)
  return loadBatchId
end

-- Original source @SingleUIHandle.lua, lines 139-150.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:CreateObjByLoadedResOperation]
SingleUIHandle.SingleUIHandle_CreateObjByLoadedResOperation = function(self, loadedResIns)
  local uiSettings = UITable[self.UINavID]
  assertlog(uiSettings)
  local uiIns, bReused = Facade.UIManager:CreateUIObjectByAsset(self.UINavID, loadedResIns)
  if uiIns ~= nil then
    Facade.UIManager:AddUIToLayer(uiIns, unpack(self.extraParams, 1, self.extraParams.n))
  else
    logerror("SingleUIHandle:CreateObjByLoadedResOperation(loadedResIns) Failed:", uiSettings.BPPath)
  end
  return uiIns
end

-- Original source @SingleUIHandle.lua, lines 153-171.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:CreateObjByResMapOperation]
SingleUIHandle.SingleUIHandle_CreateObjByResMapOperation = function(self, mapPath2ResIns)
  if AnalysisUtil.ShouldTraceUI(self.UINavID) then
    AnalysisUtil.StartUIOpenTime(self.UINavID)
  end
  if mapPath2ResIns == nil or next(mapPath2ResIns) == nil then
    logerror("SingleUIHandle:CreateObjByResMapOperation(mapPath2ResIns) Failed: mapPath2ResIns is nil or empty, 资源加载失败")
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

-- Original source @SingleUIHandle.lua, lines 177-180.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:AsyncLoadSilenceUI]
SingleUIHandle.SingleUIHandle_AsyncLoadSilenceUI = function(self)
  local stub
  stub, self._loadBatchId = Facade.UIManager:AsyncLoadUIAsset(self.UINavID, self.OnLoadStackSilenceUIFinished, self)
end

-- Original source @SingleUIHandle.lua, lines 185-208.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:OnLoadStackSilenceUIFinished]
SingleUIHandle.SingleUIHandle_OnLoadStackSilenceUIFinished = function(self, mapPath2ResIns)
  if mapPath2ResIns == nil or next(mapPath2ResIns) == nil then
    logerror("SingleUIHandle:OnLoadStackSilenceUIFinished(mapPath2ResIns) Failed: mapPath2ResIns is nil or empty, 资源加载失败")
    return
  end
  local uiSettings = UITable[self.UINavID]
  local fullPath = UIName2ID.GetBPFullPathByID(self.UINavID)
  local uiResIns = mapPath2ResIns[fullPath]
  if self._handleState == EHandleState.PendingCreate then
    local uiIns, bReused = Facade.UIManager:CreateUIObjectByAsset(self.UINavID, uiResIns)
    if uiIns ~= nil then
      Facade.UIManager:PushSilenceUI(uiIns, unpack(self.extraParams, 1, self.extraParams.n))
      self.objInsList = {uiIns}
      self:ChangeHandleState(EHandleState.CreateFinish)
    else
      logerror("SingleUIHandle:OnLoadStackSilenceUIFinished(mapPath2ResIns) Failed:", uiSettings.BPPath)
    end
  else
    self:_CheckIsMuteOperation()
  end
end

-- Original source @SingleUIHandle.lua, lines 210-216.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:GetUIIns]
SingleUIHandle.SingleUIHandle_GetUIIns = function(self)
  if self._handleState == EHandleState.CreateFinish then
    return self.objIns
  else
    logframe("@@@[SingleUIHandle]---------UIIns未创建完成")
  end
end

-- Original source @SingleUIHandle.lua, lines 218-219.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:Destroy]
SingleUIHandle.SingleUIHandle_Destroy = function(self)
end

return SingleUIHandle
