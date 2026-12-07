-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic
-- Debug sources: @UIManager_InsLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_InsLogic = {}

-- Original source @UIManager_InsLogic.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:ClearReuseUIList].<upvalue:log>
UIManager_InsLogic.ClearReuseUIList = function(...)
end

-- Original source @UIManager_InsLogic.lua, lines 63-79.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:Ctor]
UIManager_InsLogic.Ctor = function(self)
  self.bRePoolEnable = true
  self._deUniqueUIList = {}
  self._deMapUINavID2UIBundle = {}
  self._deUIBundleOrderList = setmetatable({}, weakmeta_value)
  self._deSubUIBundleOrderList = setmetatable({}, weakmeta_value)
  self._stackPoolLength = DefaultStackPoolLength
  self._stackPoolLengthLow = DefaultStackPoolLength
  self._stackLruDuration = DefaultUIPoolLRUTime
  self._stackLruDurationLow = DefaultUIPoolLRUTime
  self:InitCacheConfig()
  self:InitStubCheckTimer()
end

-- Original source @UIManager_InsLogic.lua, lines 81-108.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:InitCacheConfig]
UIManager_InsLogic.InitCacheConfig = function(self)
  if PLATFORM_IOS then
    self._apmLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
    log("GetDeviceLevelByQcc PLATFORM_IOS", self._apmLevel)
  elseif PLATFORM_ANDROID then
    self._apmLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
    log("GetDeviceLevelByQcc PLATFORM_ANDROID", self._apmLevel)
  elseif PLATFORM_OPENHARMONY then
    self._apmLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
    log("GetDeviceLevelByQcc PLATFORM_OPENHARMONY", self._apmLevel)
  else
    self._apmLevel = 4
    log("GetDeviceLevelByQcc PLATFORM_PC", self._apmLevel)
  end
  local config = MapApmLv2PerformanceConfig[self._apmLevel]
  self._stackPoolLength = config and config.stackPoolLength or DefaultStackPoolLength
  self._stackPoolLengthLow = config and config.stackPoolLengthLow or DefaultStackPoolLength
  self._stackLruDuration = config and config.stackLruDuration or DefaultUIPoolLRUTime
  self._stackLruDurationLow = config and config.stackLruDurationLow or DefaultUIPoolLRUTime
  self._stubSizeRuntimeMb = config and config.stubSizeRuntimeMb or math.huge
  self._stubSizeImageMb = config and config.stubSizeImageMb or math.huge
  if config then
    logw("当前设备等级名称", config.performanceLv)
  end
end

-- Original source @UIManager_InsLogic.lua, lines 110-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:InitStubCheckTimer]
UIManager_InsLogic.InitStubCheckTimer = function(self)
  if self._runtimeCleanHandle then
    Timer.CancelDelay(self._runtimeCleanHandle)
    self._runtimeCleanHandle = nil
  end
  local checkDuration
  if self._bLowMemoryCVarState then
    checkDuration = DefaultUICheckDurationLow or math.huge
  else
    checkDuration = DefaultUICheckDuration or math.huge
  end
  self._runtimeCleanHandle = Timer.DelayCall(checkDuration, self._OnCheckResStubSize, self)
end

-- Original source @UIManager_InsLogic.lua, lines 153-216.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_InternalAsyncShowUI]
UIManager_InsLogic.InternalAsyncShowUI = function(self, UINavID, fLoadFinCallback, caller, ...)
  UIDebugUtil.RecordAsyncShowUIBeginClock(UINavID)
  if AnalysisUtil.ShouldTraceUI(UINavID) then
    local uiSettings = UITable[UINavID]
    if uiSettings then
      local cls = require(uiSettings.LuaPath)
      AnalysisUtil.SetCurrentUISession(cls._cname)
      AnalysisUtil.StartUITotalTime(UINavID)
    end
  end
  if not IsCurrentWorldValid() then
    return nil
  end
  local loadingGid = UIUtil.GetAsyncGid()
  local allSubUINavIDList = {}
  table.insert(allSubUINavIDList, UINavID)
  allSubUINavIDList = UITableUtil.RecursiveGetAsyncSubUIList(UINavID, allSubUINavIDList)
  self:OnResPathsStartAsyncLoading(allSubUINavIDList, loadingGid)
  local fOnLoadFinCallback = CreateCallBack(function(self, uiIns)
    self:_OnLuaUIBaseViewCreated(uiIns)
    local uiSettings = UITable[UINavID]
    if uiSettings then
      local layerType = uiSettings.UILayer
      if layerType ~= EUILayer.Sub then
        uiIns:AddCloseCallBack(self._OnLuaUIBaseViewMuted, self)
      end
    end
    safecall(fLoadFinCallback, caller, uiIns)
    UIDebugUtil.RecordAsyncShowUIEndClock(UINavID)
    if AnalysisUtil.ShouldTraceUI(UINavID) then
      AnalysisUtil.StopUIOpenTime(UINavID)
      AnalysisUtil.StopUITotalTime(UINavID)
      AnalysisUtil.ResetCurrentUISession()
    end
    self:OnResPathsFinishAsyncLoading(loadingGid)
    self:TryLayerTypeClearResRef({UINavID}, self.stubRuntimeUIRes)
  end, self)
  local uiHandle
  local runningHandle = SingleUIHandle.TryGetRunningHandleByKey(UINavID)
  if runningHandle then
    uiHandle = runningHandle
    uiHandle:AddLoadFinCallback(fOnLoadFinCallback, nil)
  else
    uiHandle = SingleUIHandle:NewIns(UINavID, fOnLoadFinCallback, nil, ...)
    uiHandle:AsyncLoadRes(false, false)
  end
  return uiHandle
end

-- Original source @UIManager_InsLogic.lua, lines 219-251.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_InternalCloseUI]
UIManager_InsLogic.InternalCloseUI = function(self, uiIns)
  local uiSettings = uiIns:GetUISettings()
  if uiSettings then
    local layerType = uiSettings.UILayer
    local layerController = self.mapLayer2Controller[layerType]
    if layerController then
      if UILayer2ControllerPath[layerType] == nil then
        layerController:RemoveUIByLayerType(uiIns, layerType)
      elseif layerType == EUILayer.Stack then
        local curUINavID = layerController:GetCurrentViewId()
        if curUINavID ~= nil and curUINavID == uiSettings.UINavID then
          layerController:PopUI()
        elseif uiSettings.UINavID and curUINavID then
          logwarning("#[ 统一根节点RootUI Debug ]------------------------ PopStack but uiNavID isnt match:  ui need to close Name:", UIName2ID.GetNameByID(uiSettings.UINavID), "~= cur stack view Name:", UIName2ID.GetNameByID(curUINavID))
        else
          logwarning("#[ 统一根节点RootUI Debug ]------------------------ PopStack uiSettings.UINavID or curUINavID is nil:  ui need to close ID:", uiSettings.UINavID, "  cur stack view ID:", curUINavID)
        end
      else
        layerController:RemoveUI(uiIns)
      end
    end
  else
    logwarning("UISettings is nil:", uiIns, UIName2ID.GetNameByID(uiIns.UINavID))
  end
end

-- Original source @UIManager_InsLogic.lua, lines 261-331.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:BatchShowStackUI]
UIManager_InsLogic.BatchShowStackUI = function(self, UICacheList, bInitialHide, fLoadFinCallback, caller, bNeedTransition)
  bNeedTransition = setdefault(bNeedTransition, false)
  local loadingGid = UIUtil.GetAsyncGid()
  local batchAllSubUINavIDList = {}
  local stackUINavIDList = {}
  for i, cacheInfo in ipairs(UICacheList) do
    local uiNavID = cacheInfo.UINavID
    if uiNavID then
      local uiSettings = UITable[uiNavID]
      assertlog(uiSettings)
      local allSubUINavIDList = {}
      table.insert(allSubUINavIDList, uiNavID)
      allSubUINavIDList = UITableUtil.RecursiveGetAsyncSubUIList(uiNavID, allSubUINavIDList)
      table.append(batchAllSubUINavIDList, allSubUINavIDList)
      table.insert(stackUINavIDList, uiNavID)
    end
  end
  self:OnResPathsStartAsyncLoading(batchAllSubUINavIDList, loadingGid)
  local fOnLoadFinCallback = CreateCallBack(function(self, uiIns)
    self:EnableInput(EInputChangeReason.BatchOperating)
    if bNeedTransition then
      self:CommitTransition(false, nil, nil, ETransitionChangeReason.BatchOperating)
    end
    safecall(fLoadFinCallback, caller, uiIns)
    self:OnResPathsFinishAsyncLoading(loadingGid)
    self:TryLayerTypeClearResRef(stackUINavIDList, self.stubRuntimeUIRes)
  end, self)
  local uiBatchHandle
  self:DisableInput(EInputChangeReason.BatchOperating)
  if bNeedTransition then
    self:CommitTransition(true, nil, nil, ETransitionChangeReason.BatchOperating)
  end
  local runningHandle = BatchUIHandle.TryGetRunningHandleByKey(UICacheList)
  if runningHandle then
    uiBatchHandle = runningHandle
    uiBatchHandle:AddLoadFinCallback(fOnLoadFinCallback, nil)
  else
    local uiBatchHandle = BatchUIHandle:NewIns(UICacheList, fOnLoadFinCallback, nil)
    uiBatchHandle:AsyncLoadRes(false, bInitialHide)
  end
  return uiBatchHandle
end

-- Original source @UIManager_InsLogic.lua, lines 342-407.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:ReplaceShowStackUI]
UIManager_InsLogic.ReplaceShowStackUI = function(self, UINavID, fLoadFinCallback, caller, ...)
end

-- Original source @UIManager_InsLogic.lua, lines 412-420.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:CheckUIIsLoading]
UIManager_InsLogic.CheckUIIsLoading = function(self, UINavID)
  local runningHandle = SingleUIHandle.TryGetRunningHandleByKey(UINavID)
  local bIsLoading = runningHandle and runningHandle:CheckIsPendingCreate() or false
  if not bIsLoading then
    local runningReplaceHandle = ReplaceUIHandle.TryGetRunningHandleByKey(UINavID)
    bIsLoading = runningReplaceHandle and runningReplaceHandle:CheckIsPendingCreate() or false
  end
  return bIsLoading
end

-- Original source @UIManager_InsLogic.lua, lines 422-449.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:CheckAnyUIIsLoadingByLayerTypes]
UIManager_InsLogic.CheckAnyUIIsLoadingByLayerTypes = function(self, typeList)
  local keys = HandleBase.GetRunningKeys()
  local navKeys = {}
  for _, key in ipairs(keys) do
    if type(key) == "table" then
      for _, info in ipairs(key) do
        if info.UINavID then
          table.insert(navKeys, info.UINavID)
        end
      end
    else
      table.insert(navKeys, key)
    end
  end
  for _, key in ipairs(navKeys) do
    local uiSettings = UITable[key]
    if uiSettings then
      local uiLayer = uiSettings.UILayer
      for _, typ in ipairs(typeList) do
        if uiLayer == typ then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @UIManager_InsLogic.lua, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:CheckAnyBlockUIIsLoading]
UIManager_InsLogic.CheckAnyBlockUIIsLoading = function(self)
  return self:CheckAnyUIIsLoadingByLayerTypes({
    EUILayer.Stack,
    EUILayer.Pop
  })
end

-- Original source @UIManager_InsLogic.lua, lines 460-509.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:CreateUIObjectByAsset]
UIManager_InsLogic.CreateUIObjectByAsset = function(self, uiNavId, uiResIns)
  local uiIns, deUIList = self:TryGetCacheUIInsByNavId(uiNavId)
  local bReused = false
  if is_ui_invalid(uiIns) then
    uiIns = self:FinalCreateUI(uiNavId, uiResIns)
    if uiIns == nil then
      logerror("CreateUIObjectByAsset FinalCreateUI failed, uiIns is nil", UIName2ID.GetNameByID(uiNavId), debug.traceback())
      return nil, false
    end
    if uiIns.OnResInitialized then
      trycall(uiIns.OnResInitialized, uiIns)
    end
    uiIns.lifeTimes = 1
    local uiSettings = uiIns:GetUISettings()
    if uiSettings then
      local layerType = uiSettings.UILayer
      if layerType == EUILayer.Stack then
        log("CreateUIObjectByAsset [新建] ", UIName2ID.GetBPFullPathByID(uiNavId), uiIns)
      end
    end
  elseif uiIns.Activate then
    if not rawget(uiIns, "_is_enable_") then
      bReused = self:_DoReuseUIIns(uiIns, deUIList)
      local uiSettings = uiIns:GetUISettings()
      if uiSettings then
        local layerType = uiSettings.UILayer
        if layerType == EUILayer.Stack then
          log("CreateUIObjectByAsset [复用] ", UIName2ID.GetBPFullPathByID(uiNavId), uiIns)
        end
      end
    else
      local uiSettings = uiIns:GetUISettings()
      if uiSettings then
        local layerType = uiSettings.UILayer
        if layerType == EUILayer.Stack then
          log("CreateUIObjectByAsset [栈内调整ZOrder] ", UIName2ID.GetBPFullPathByID(uiNavId), uiIns)
        end
      end
    end
  end
  return uiIns, bReused
end

-- Original source @UIManager_InsLogic.lua, lines 511-530.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_DoReuseUIIns]
UIManager_InsLogic.DoReuseUIIns = function(self, uiIns, deUIList)
  if uiIns ~= nil and isvalid(uiIns) and uiIns.__cppinst ~= nil then
    local uiSettings = UITable[uiIns.UINavID]
    if uiSettings then
      if deUIList and 0 < #deUIList then
        if deUIList[#deUIList] == uiIns then
          deUIList[#deUIList] = nil
        else
          table.removebyvalue(deUIList, uiIns)
        end
      end
      trycall(uiIns.Activate, uiIns)
      declare_if_nil(uiIns, "lifeTimes", 1)
      uiIns.lifeTimes = uiIns.lifeTimes + 1
      log("_DoReuseUIIns bReused!!!!", true, uiIns._cname, "是否active:", rawget(uiIns, "_is_enable_"))
      return true
    end
  end
  return false
end

-- Original source @UIManager_InsLogic.lua, lines 532-607.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:FinalCreateUI]
UIManager_InsLogic.FinalCreateUI = function(self, uiNavId, uiResIns)
  local uiSettings = UITable[uiNavId]
  assertlog(uiSettings, "FinalCreateUI UISettings is nil, please check", UIName2ID.GetNameByID(uiNavId))
  if uiResIns == nil then
    logerror(uiResIns, "fail to load ui bp asset:", uiSettings.BPPath)
    if uiSettings.ResSplitConfig ~= ESplitConfig.Common and uiSettings.CommonPlanBConfig then
      trycall(UIName2ID.RevertToPlanB, uiNavId)
    end
    return
  end
  fRegisterCurrentCreationSetting(uiSettings.BPClassName, uiSettings)
  local uiIns
  if AnalysisUtil.ShouldTraceUI(uiNavId) then
    AnalysisUtil.StartUICreateTime(uiNavId)
    uiIns = Facade.LuaCreateUIManager:CreateUIById(uiNavId, uiResIns)
    AnalysisUtil.StopUICreateTime(uiNavId)
  else
    uiIns = Facade.LuaCreateUIManager:CreateUIById(uiNavId, uiResIns)
  end
  if type(uiIns) == GlobalStr.USERDATA then
    if not uiIns.bIsHud then
      assertlog(issubclass(LAI.GetObjectClass(uiIns), ULuaUIBaseView), "[HUD 统一接入 Debug] The base class of frontend view should be [ULuaUIBaseView]!", uiIns)
      uiIns = LuaUIBaseView:NewOn(uiIns)
    else
      assertlog(issubclass(LAI.GetObjectClass(uiIns), ULuaUIHudBaseView), "[HUD 统一接入 Debug] The base class of frontend view should be [ULuaUIHudBaseView]!", uiIns)
      uiIns = LuaUIHUDBaseView:NewOn(uiIns)
    end
  end
  fRegisterCurrentCreationSetting(nil, nil)
  if uiIns then
    uiIns:InitUISettings(uiNavId)
    if uiIns._cname ~= "LuaUIBaseView" then
      self:HandleBindHistory(true, uiIns, uiNavId)
      local aliveCount = self:InitAliveCount(uiNavId, uiIns.UITokenID)
      if ALIVE_COUNT_CLEAR_SUBUI_LOG and not VersionUtil.IsShipping() then
        local uiTokenID = uiIns.UITokenID
        loginfo("[Low Memory Log - AliveCount - AliveInsStart]----------- FinalCreateUI InitAliveCount ", uiNavId, UIName2ID.GetNameByID(uiNavId), uiResIns, uiIns, uiTokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId))
        self:AliveInsStartDebugInfo(uiNavId, uiResIns, uiIns, uiTokenID)
      end
    else
      local uiTokenID = uiIns.UITokenID
      loginfo("[Low Memory Log - AliveCount - AliveInsStart]----------- FinalCreateUI(LuaUIBaseView)", uiNavId, UIName2ID.GetNameByID(uiNavId), uiResIns, uiIns, uiTokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId))
      if not VersionUtil.IsShipping() then
        self:AliveInsStartDebugInfo(uiNavId, uiResIns, uiIns, uiTokenID)
      end
    end
    return uiIns
  else
    logerror("fail to create ui object:" .. uiSettings.BPPath)
    return nil
  end
end

-- Original source @UIManager_InsLogic.lua, lines 609-638.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:HandleBindHistory]
UIManager_InsLogic.HandleBindHistory = function(self, bBind, uiIns, uiNavId)
  local uiSettings = UITable[uiNavId]

  local function fRecursiveHistoryProcess(operaUINavId)
    local uiSettings = UITable[operaUINavId]
    if uiSettings and uiSettings.SubUIs then
      for _, operaSubUINavId in ipairs(uiSettings.SubUIs) do
        if bBind then
          Facade.UIManager:BindOwnerSubHistory(uiIns, operaSubUINavId)
        else
          Facade.UIManager:UnbindOwnerSubHistory(uiIns, operaSubUINavId)
        end
        fRecursiveHistoryProcess(operaSubUINavId)
      end
    end
    return
  end

  if uiSettings and uiSettings.SubUIs then
    fRecursiveHistoryProcess(uiNavId)
  end
end

-- Original source @UIManager_InsLogic.lua, lines 640-647.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:CheckPoolEnable]
UIManager_InsLogic.CheckPoolEnable = function(self, reConfig)
  if self:GetIsLowMemoryState() then
    return self.bRePoolEnable and reConfig and reConfig.IsPoolEnableLow
  else
    return self.bRePoolEnable and reConfig and reConfig.IsPoolEnable
  end
end

-- Original source @UIManager_InsLogic.lua, lines 656-706.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:CloseUIObjectByIns]
UIManager_InsLogic.CloseUIObjectByIns = function(self, uiIns, bImmediate)
  local bRecycle = false
  local bPoolAlreadyRecycled = false
  if not is_ui_invalid(uiIns) then
    local uiSettings = uiIns:GetUISettings()
    if uiSettings then
      local layerType = uiSettings.UILayer
      local reConfig = uiSettings.ReConfig
      if self:CheckPoolEnable(reConfig) and uiIns.Deactivate then
        if rawget(uiIns, "_is_enable_") then
          local reUIType = MapLayer2RePoolType[layerType]
          if reUIType then
            if reUIType == ERePoolType.Unique then
              if layerType == EUILayer.Stack then
                local deUIList = self:TryGetDeUIList(uiIns.UINavID)
                local stackPoolLength = self._bLowMemoryCVarState and self._stackPoolLengthLow or self._stackPoolLength
                bRecycle = self:_DoRecycleUIIns(uiIns, bImmediate, deUIList, stackPoolLength)
              end
            elseif reUIType == ERePoolType.Multiple then
              local deUIList = self:TryGetDeUIList(uiIns.UINavID)
              bRecycle = self:_DoRecycleUIIns(uiIns, bImmediate, deUIList, reConfig.MaxPoolLength or DefaultUIPoolLength)
            end
          end
        else
          local reUIType = MapLayer2RePoolType[layerType]
          if reUIType then
            if reUIType == ERePoolType.Unique then
              if layerType == EUILayer.Stack then
                local deUIList = self:TryGetDeUIList(uiIns.UINavID)
                if table.contains(deUIList, uiIns) then
                  bPoolAlreadyRecycled = true
                end
              end
            elseif reUIType == ERePoolType.Multiple then
              local deUIList = self:TryGetDeUIList(uiIns.UINavID)
              if table.contains(deUIList, uiIns) then
                bPoolAlreadyRecycled = true
              end
            end
          end
        end
      end
    end
  end
  if not bRecycle and not bPoolAlreadyRecycled then
    self:FinalCloseUI(uiIns, bImmediate)
  end
  return uiIns, bRecycle
end

-- Original source @UIManager_InsLogic.lua, lines 708-727.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:TryGetDeUIList]
UIManager_InsLogic.TryGetDeUIList = function(self, uiNavId)
  local uiSettings = UITable[uiNavId]
  if uiSettings ~= nil then
    local layerType = uiSettings.UILayer
    local reConfig = uiSettings.ReConfig
    if self:CheckPoolEnable(reConfig) then
      local reUIType = MapLayer2RePoolType[layerType]
      if reUIType then
        if reUIType == ERePoolType.Unique then
          if layerType == EUILayer.Stack then
            return self._deUniqueUIList
          end
        elseif reUIType == ERePoolType.Multiple then
          return self:GetDeMultipleUIList(uiNavId)
        end
      end
    end
  end
  return nil
end

-- Original source @UIManager_InsLogic.lua, lines 729-769.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_DoRecycleUIIns]
UIManager_InsLogic.DoRecycleUIIns = function(self, uiIns, bImmediate, deUIList, maxPoolLength)
  local bCurrentGuarded = false
  if self._bMemoryGuardedState == true then
    bCurrentGuarded = true
  end
  if uiIns.UINavID then
    local uiSettings = UITable[uiIns.UINavID]
    if uiSettings and uiSettings.UILayer ~= EUILayer.Sub and self:CheckMemoryGuardedState() then
      bCurrentGuarded = true
    end
  end
  if deUIList then
    if bCurrentGuarded then
      local memoryGuardedMaxNum = self:GetMemoryGuardedUINum()
      if memoryGuardedMaxNum <= #deUIList then
        if not VersionUtil.IsShipping() then
          logwarning("[Low Memory Log - UIManager ui复用打点 - MemoryGuard ]  内存保护状态，数目超过阈值，不回收", uiIns, uiIns.UINavID, "当前数目：", #deUIList, "阈值：", memoryGuardedMaxNum, "maxPoolLength：", maxPoolLength)
        end
        return false
      end
    end
    trycall(uiIns.Deactivate, uiIns, bImmediate)
    table.insert(deUIList, uiIns)
    self:_OnLuaUIBaseViewPaused(uiIns)
    log("_DoRecycleUIIns bRecycled!!!!", true, uiIns._cname, "是否active:", rawget(uiIns, "_is_enable_"))
    if deUIList and maxPoolLength < #deUIList then
      local oldestUIIns = deUIList[1]
      table.removebyvalue(deUIList, oldestUIIns)
      Facade.UIManager:FinalCloseUI(oldestUIIns, true)
    end
    return true
  else
    return false
  end
end

-- Original source @UIManager_InsLogic.lua, lines 772-815.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:FinalCloseUI]
UIManager_InsLogic.FinalCloseUI = function(self, uiInLayer, bImmediate, bLuaPendingKill)
  bLuaPendingKill = setdefault(bLuaPendingKill, false)
  if uiInLayer and not hasdestroy(uiInLayer) and (not FINAL_CLOSE_CLEAR_REF or not uiInLayer.bFinalClose) then
    self:_OnLuaUIBaseViewClosed(uiInLayer)
    self:HandleBindHistory(false, uiInLayer, uiInLayer.UINavID)
    if FINAL_CLOSE_CLEAR_REF then
      uiInLayer.bFinalClose = true
    end
    if bLuaPendingKill and LUA_PENDING_KILL_ENABLE then
      UIReleaseUtil.LuaPendingKillRelease(uiInLayer)
    end
    if uiInLayer.TryClose then
      uiInLayer:TryClose(bImmediate)
    end
  elseif not VersionUtil.EnablePerformanceMode() then
    if uiInLayer and uiInLayer._cname and __DebugOnly_UIState then
      if FINAL_CLOSE_CLEAR_REF and uiInLayer.bFinalClose then
        if uiInLayer.UINavID then
          local uiNavId = uiInLayer.UINavID
          logwarning("[Low Memory Log - AliveCount]----------- FinalCloseUI Failed, already in bFinalClose Process:", uiNavId, UIName2ID.GetNameByID(uiNavId), uiInLayer, uiInLayer.UITokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId), __DebugOnly_UIState(uiInLayer._curUIState))
        else
          logwarning("[Low Memory Log - AliveCount]----------- FinalCloseUI Failed, already in bFinalClose Process:", uiInLayer, uiInLayer.UITokenID, uiInLayer._cname, __DebugOnly_UIState(uiInLayer._curUIState))
        end
      elseif uiInLayer.UINavID then
        local uiNavId = uiInLayer.UINavID
        logwarning("[Low Memory Log - AliveCount]----------- FinalCloseUI Failed, hasdestroy:", uiNavId, UIName2ID.GetNameByID(uiNavId), uiInLayer, uiInLayer.UITokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId), __DebugOnly_UIState(uiInLayer._curUIState))
      else
        logwarning("[Low Memory Log - AliveCount]----------- FinalCloseUI Failed, hasdestroy:", uiInLayer, uiInLayer.UITokenID, uiInLayer._cname, __DebugOnly_UIState(uiInLayer._curUIState))
      end
    else
      logwarning("[Low Memory Log - AliveCount]----------- FinalCloseUI Failed, ui needed to close is nil")
    end
  end
end

-- Original source @UIManager_InsLogic.lua, lines 818-845.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:FinalClearUInsById]
UIManager_InsLogic.FinalClearUInsById = function(self, uiNavID)
  local uiSettings = UITable[uiNavID]
  if uiSettings then
    local layerType = uiSettings.UILayer
    local reUIType = MapLayer2RePoolType[layerType]
    if reUIType then
      if reUIType == ERePoolType.Unique then
        if layerType == EUILayer.Stack then
          local uiInsWeak = self:GetStackUIByUINavId(uiNavID, true)
          local uiIns = getfromweak(uiInsWeak)
          if uiIns then
            self:FinalCloseUI(uiIns, true)
          end
        end
      elseif reUIType == ERePoolType.Multiple then
        local deUIList = self:TryGetDeUIList(uiNavID)
        if deUIList then
          for _, uiIns in ipairs(deUIList) do
            if uiIns and not hasdestroy(uiIns) then
              self:FinalCloseUI(uiIns, true)
            end
          end
        end
        deUIList = {}
      end
    end
  end
end

-- Original source @UIManager_InsLogic.lua, lines 849-883.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:TryGetCacheUIInsByNavId]
UIManager_InsLogic.TryGetCacheUIInsByNavId = function(self, uiNavId, layerType)
  local uiIns, deUIList
  local uiSettings = UITable[uiNavId]
  if uiSettings then
    local layerType = uiSettings.UILayer
    local reUIType = MapLayer2RePoolType[layerType]
    if reUIType then
      if reUIType == ERePoolType.Unique then
        if layerType == EUILayer.Stack then
          local uiInsWeak = self:GetStackUIByUINavId(uiNavId, true)
          uiIns = getfromweak(uiInsWeak)
          deUIList = self._deUniqueUIList
        end
      elseif reUIType == ERePoolType.Multiple then
        local reConfig = uiSettings.ReConfig
        if self:CheckPoolEnable(reConfig) then
          if layerType == EUILayer.BackRoot then
            local curBackRootView = self:GetBackRootUIByUINavId(uiNavId, true)
            if curBackRootView and not hasdestroy(curBackRootView) then
              uiIns = curBackRootView
            end
          end
          deUIList = self:GetDeMultipleUIList(uiNavId)
          if uiIns == nil and deUIList and 0 < #deUIList then
            uiIns = deUIList[#deUIList]
            log("栈包子 deUIList 从对象池中取出", uiIns._cname, ", 当前对象池长度:", #deUIList)
          end
        end
      end
    end
  end
  return uiIns, deUIList
end

-- Original source @UIManager_InsLogic.lua, lines 885-906.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:GetDeMultipleUIList]
UIManager_InsLogic.GetDeMultipleUIList = function(self, uiNavId)
  local uiSettings = UITable[uiNavId]
  local reConfig = uiSettings.ReConfig
  local deUIList
  if self:CheckPoolEnable(reConfig) then
    if self._deMapUINavID2UIBundle[uiNavId] == nil then
      local newUIBundle = UIInsBundle:NewIns(uiNavId, reConfig.MaxPoolLength or DefaultUIPoolLength)
      self._deMapUINavID2UIBundle[uiNavId] = newUIBundle
      local layerType = uiSettings.UILayer
      if not layerType == EUILayer.BackRoot or layerType == EUILayer.HUD or not PlatformLogic.IsForceAreaType(layerType) then
        if layerType == EUILayer.Sub then
          table.insert(self._deSubUIBundleOrderList, newUIBundle)
        else
          table.insert(self._deUIBundleOrderList, newUIBundle)
        end
      end
    end
    deUIList = self._deMapUINavID2UIBundle[uiNavId]:GetUIList()
  end
  return deUIList
end

-- Original source @UIManager_InsLogic.lua, lines 908-939.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:ClearReuseUIList]
UIManager_InsLogic.ClearReuseUIList__L908_939 = function(self, uiNavId)
  if uiNavId == nil then
    return
  end
  local uiSettings = UITable[uiNavId]
  local reConfig = uiSettings.ReConfig
  if not self.bRePoolEnable then
    logwarning("[Low Memory Log - GameFlow Debug ] ******* Lua self.bRePoolEnable = false 当前对象池处理中，不可操作 -------------")
    return
  end
  if self:CheckPoolEnable(reConfig) then
    local deUIBundle = self._deMapUINavID2UIBundle[uiNavId]
    if deUIBundle then
      log("deUIBundle:Reset() 开启，清空这个UI对象池:", uiNavId, UIName2ID.GetBPPathByID(uiNavId), " 对象池清空个数:", #deUIBundle:GetUIList())
      if not hasdestroy(deUIBundle) then
        deUIBundle:Reset()
      else
        self._deMapUINavID2UIBundle[uiNavId] = nil
      end
    else
      log("deUIBundle:Reset() 开启，但未找到已经生效的对象池:", uiNavId)
    end
  else
    local deUIBundle = self._deMapUINavID2UIBundle[uiNavId]
    if deUIBundle then
      if not hasdestroy(deUIBundle) then
        deUIBundle:Release()
      end
      self._deMapUINavID2UIBundle[uiNavId] = nil
    end
  end
end

-- Original source @UIManager_InsLogic.lua, lines 947-971.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_OnLuaUIBaseViewCreated]
UIManager_InsLogic.OnLuaUIBaseViewCreated = function(self, uiIns)
  if uiIns then
    local uiSettings = uiIns:GetUISettings()
    if uiSettings then
      local reConfig = uiSettings.ReConfig
      if uiSettings.UILayer == EUILayer.Stack then
        local stackPoolLength = self._bLowMemoryCVarState and self._stackPoolLengthLow or self._stackPoolLength
        log("_OnLuaUIBaseViewCreated", uiIns, uiIns._cname, "轮回次数：", uiIns.lifeTimes, "栈UI公共对象池最大长度", stackPoolLength)
      else
        if reConfig then
          log("_OnLuaUIBaseViewCreated", uiIns, uiIns._cname, "轮回次数：", uiIns.lifeTimes, "对象池最大长度：", reConfig.MaxPoolLength or DefaultUIPoolLength)
        else
        end
      end
    end
  end
  if not VersionUtil.IsShipping() then
    local uiSettings = uiIns and uiIns:GetUISettings()
    if uiSettings then
      self:AddCreatedUIInfo(uiIns, uiSettings.UILayer)
    end
  end
end

-- Original source @UIManager_InsLogic.lua, lines 976-991.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_OnLuaUIBaseViewPaused]
UIManager_InsLogic.OnLuaUIBaseViewPaused = function(self, uiIns)
  if uiIns then
    local uiSettings = uiIns:GetUISettings()
    if uiSettings then
      local reConfig = uiSettings.ReConfig
      if uiSettings.UILayer == EUILayer.Stack then
        local stackPoolLength = self._bLowMemoryCVarState and self._stackPoolLengthLow or self._stackPoolLength
        log("_OnLuaUIBaseViewPaused", uiIns, uiIns._cname, "栈UI公共对象池最大长度：", stackPoolLength)
      else
        if reConfig then
          log("_OnLuaUIBaseViewPaused", uiIns, uiIns._cname, "对象池最大长度：", reConfig.MaxPoolLength or DefaultUIPoolLength)
        else
        end
      end
    end
  end
end

-- Original source @UIManager_InsLogic.lua, lines 996-1047.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_OnLuaUIBaseViewClosed]
UIManager_InsLogic.OnLuaUIBaseViewClosed = function(self, uiIns)
  if uiIns then
    local uiSettings = uiIns:GetUISettings()
    if uiSettings then
      local uiNavId = uiIns.UINavID
      local reConfig = uiSettings.ReConfig
      if uiSettings.UILayer == EUILayer.Stack then
        local stackPoolLength = self._bLowMemoryCVarState and self._stackPoolLengthLow or self._stackPoolLength
        if uiNavId then
          loginfo("[Low Memory Log - AliveCount]----------- FinalCloseUI _OnLuaUIBaseViewClosed stackPoolLength", stackPoolLength, uiNavId, UIName2ID.GetNameByID(uiNavId), uiIns, uiIns.UITokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId), __DebugOnly_UIState(uiIns._curUIState))
        else
          loginfo("[Low Memory Log - AliveCount]----------- FinalCloseUI _OnLuaUIBaseViewClosed stackPoolLength", stackPoolLength, uiIns, uiIns._cname)
        end
      else
        if reConfig then
          local poolLength = reConfig.MaxPoolLength or DefaultUIPoolLength
          if uiNavId then
            loginfo("[Low Memory Log - AliveCount]----------- FinalCloseUI _OnLuaUIBaseViewClosed reConfigPoolLength", poolLength, uiNavId, UIName2ID.GetNameByID(uiNavId), uiIns, uiIns.UITokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId), __DebugOnly_UIState(uiIns._curUIState))
          else
            loginfo("[Low Memory Log - AliveCount]----------- FinalCloseUI _OnLuaUIBaseViewClosed reConfigPoolLength", poolLength, uiIns, uiIns._cname)
          end
        else
        end
      end
      local layerType = uiSettings.UILayer
      if layerType and layerType ~= EUILayer.Sub and not PlatformLogic.IsForceAreaType(layerType) and not PlatformLogic.IsHUDAreaType(layerType) then
        local controller, bDefault = self:GetLayerControllerByType(layerType)
        if controller then
          if not bDefault then
            controller:InternalRemoveUI(uiIns)
          else
            controller:InternalRemoveUI(uiIns, layerType)
          end
          if not VersionUtil.IsShipping() then
            logwarning("[Low Memory Log - AliveCount]  InternalRemoveUI 移除UI存活池记录", uiIns, uiIns._cname, uiIns.UITokenID)
          end
        end
      end
      if not VersionUtil.IsShipping() then
        self:AddClosedDebugInfo(uiIns, layerType)
      end
    end
  end
end

-- Original source @UIManager_InsLogic.lua, lines 1052-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_OnLuaUIBaseViewHided]
UIManager_InsLogic.OnLuaUIBaseViewHided = function(self, uiIns)
  if uiIns then
    UITraceTool.MarkUIHide(uiIns.UINavID)
  end
end

-- Original source @UIManager_InsLogic.lua, lines 1061-1065.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_OnLuaUIBaseViewShow]
UIManager_InsLogic.OnLuaUIBaseViewShow = function(self, uiIns)
  if uiIns then
    UITraceTool.MarkUIShow(uiIns.UINavID)
  end
end

-- Original source @UIManager_InsLogic.lua, lines 1071-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_OnLuaUIBaseViewMuted]
UIManager_InsLogic.OnLuaUIBaseViewMuted = function(self, uiIns)
  if uiIns then
    local uiSettings = uiIns:GetUISettings()
    if uiSettings then
      local layerType = uiSettings.UILayer
      local reConfig = uiSettings.ReConfig
      local aliveCount = self:GetAliveCount(uiIns.UINavID)
      if layerType == EUILayer.Stack then
        local stackPoolLength = self._bLowMemoryCVarState and self._stackPoolLengthLow or self._stackPoolLength
        log("[Low Memory Log - AliveCount] _OnLuaUIBaseViewMuted Stack Unique", uiIns, uiIns._cname, "栈UI公共对象池长度", stackPoolLength, "当前aliveCount：", aliveCount, uiIns.UITokenID)
      elseif reConfig then
        log("[Low Memory Log - AliveCount] _OnLuaUIBaseViewMuted Multi", uiIns, uiIns._cname, "对象池长度：", reConfig.MaxPoolLength or DefaultUIPoolLength, "当前aliveCount：", aliveCount, uiIns.UITokenID)
      else
        log("[Low Memory Log - AliveCount] _OnLuaUIBaseViewMuted Multi", uiIns, uiIns._cname, "无对象池", "当前aliveCount：", aliveCount, uiIns.UITokenID)
      end
      if layerType ~= EUILayer.Sub and self:CheckPoolEnable(reConfig) then
        local reUIType = MapLayer2RePoolType[layerType]
        if reUIType then
          if reUIType == ERePoolType.Unique then
            if layerType == EUILayer.Stack then
              table.removebyvalue(self._deUniqueUIList, uiIns)
            end
          elseif reUIType == ERePoolType.Multiple then
            local deUIList = self:GetDeMultipleUIList(uiIns.UINavID)
            table.removebyvalue(deUIList, uiIns)
          end
        end
      end
      if not ALIVE_COUNT_CLEAR_SUBUI and self:GetIsLowMemoryState() and uiSettings.FullPath and layerType ~= EUILayer.Sub and aliveCount <= 0 then
        local stubList = {
          self.stubRuntimeUIRes,
          self.stubLoadingUIRes,
          self.stubPermanentUIRes
        }
        local uiNavId = uiIns.UINavID
        local uiTokenID = uiIns.UITokenID or 0
        self:InternalClearResRefWithLog(uiSettings, uiNavId, stubList, "Reason _OnLuaUIBaseViewMuted(Old) ClearResRefByPath aliveCount <= 0", uiTokenID)
      end
      if layerType ~= EUILayer.Sub then
        uiIns:RemoveCloseCallBack(self._OnLuaUIBaseViewMuted, self)
      end
    end
  end
end

-- Original source @UIManager_InsLogic.lua, lines 1141-1143.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:GetUniqueUIList]
UIManager_InsLogic.GetUniqueUIList = function(self)
  return self._deUniqueUIList
end

-- Original source @UIManager_InsLogic.lua, lines 1145-1147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:GetMapUINavID2UIBundle]
UIManager_InsLogic.GetMapUINavID2UIBundle = function(self)
  return self._deMapUINavID2UIBundle
end

return UIManager_InsLogic
