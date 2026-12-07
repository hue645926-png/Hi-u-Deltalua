-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic
-- Debug sources: @UIManager_LayerLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_LayerLogic = {}

-- Original source @UIManager_LayerLogic.lua, lines 39-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:Ctor]
UIManager_LayerLogic.Ctor = function(self)
  self._curWorkingState = EWorkingState.Terminal
  self._waitingAddQueue = {}
  if UGPUIManager then
    self._gpUIManagerIns = UGPUIManager.Get(GetGameInstance())
    if isvalid(self._gpUIManagerIns) then
      self._gpUIManagerIns.OnPersistentRootFinished:Add(self._OnPersistentRootFinished, self)
    end
  end
  if ULuaSubsystem then
    local luaSubsystem = ULuaSubsystem.Get()
    if luaSubsystem and not self._luaResolutionResizedHandle then
      self._luaResolutionResizedHandle = luaSubsystem.OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized, self)
    end
    if luaSubsystem and not self._luaSafeZoneChangedHandle then
      self._luaSafeZoneChangedHandle = luaSubsystem.OnLuaSafeZoneChanged:Add(self._OnLuaSafeZoneChanged, self)
    end
  end
  if UDFMGameNotch then
    local DFMGameNotch = UDFMGameNotch.Get(GetGameInstance())
    if DFMGameNotch and not self.statusHandle then
      self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self._OnNotifyFoldStatusChanged, self))
    end
  end
  self.mapLayer2Controller = {}
  self.defaultLayerController = DefaultLayerController:NewIns()
  self:InitUILayerController()
  self._contentSuitDataList = {}
  self._bStackBottomKeepMode = false
  self._stackBottomKeepModeReason = "Default"
  self._bLowMemoryCVarState = false
  self._bMemoryGuardedState = false
  self._bLockWorldRendering = false
  self:AddLuaEvent(Facade.ResourceManager.Events.evtUILodLevelChanged, self._OnUILodLevelChanged, self)
  self:AddLuaEvent(LuaGlobalEvents.evtInGameControllerInited, self.OnInGameControllerInited, self)
end

-- Original source @UIManager_LayerLogic.lua, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:InitUILayerController]
UIManager_LayerLogic.InitUILayerController = function(self)
  for _, layerType in pairs(EUILayer) do
    self.mapLayer2Controller[layerType] = self:GetLayerControllerByType(layerType)
  end
  self:CheckIsLowMemoryState()
end

-- Original source @UIManager_LayerLogic.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:OnInGameControllerInited]
UIManager_LayerLogic.OnInGameControllerInited = function(self)
  logwarning("[Low Memory Log]  UIManager:OnInGameControllerInited")
  self:CheckIsLowMemoryState()
end

-- Original source @UIManager_LayerLogic.lua, lines 101-110.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:OnLuaHandleUEPreGC]
UIManager_LayerLogic.OnLuaHandleUEPreGC = function(self)
end

-- Original source @UIManager_LayerLogic.lua, lines 112-133.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:CheckIsLowMemoryState]
UIManager_LayerLogic.CheckIsLowMemoryState = function(self)
  logwarning("[Low Memory Log]  UIManager:CheckIsLowMemoryState")
  self._bLowMemoryCVarState = self:CycleSyncIsLowMemoryState() or MemoryUtil.IsLogicLowMemoryDevice()
  if self._bLowMemoryCVarState and self._lowMemoryHandle == nil then
    self._lowMemoryHandle = Timer.DelayCallSomeTimes(self._stackLruDurationLow, 0, function(self)
      self:_InternalClearOldestPoolUI()
    end, self)
  else
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 135-147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetLayerControllerByType]
UIManager_LayerLogic.GetLayerControllerByType = function(self, layerType)
  local bDefault = UILayer2ControllerPath[layerType] == nil and true or false
  local layerController = self.mapLayer2Controller[layerType]
  if layerController == nil then
    local layerControllerPath = UILayer2ControllerPath[layerType]
    if layerControllerPath then
      layerController = require(layerControllerPath):NewIns(layerType)
    else
      layerController = self.defaultLayerController
    end
  end
  return layerController, bDefault
end

-- Original source @UIManager_LayerLogic.lua, lines 166-171.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_OnNotifyFoldStatusChanged]
UIManager_LayerLogic.OnNotifyFoldStatusChanged = function(self, foldState, expandScreenCount)
  logwarning("[ 统一根节点RootUI Debug ]------------------------ ** RootUpdate - OnFoldStatusChanged **", foldState, expandScreenCount)
  if self._viewportPersistentRootUI and not hasdestroy(self._viewportPersistentRootUI) then
    self._viewportPersistentRootUI:ForceUpdateSafeZone()
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 186-198.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_ClosePersistentFrameRootUI]
UIManager_LayerLogic.ClosePersistentFrameRootUI = function(self)
  if isvalid(self._gpUIManagerIns) then
    if not self._viewportPersistentRootUI or not hasdestroy(self._viewportPersistentRootUI) then
    end
    if UPlatformViewDebugLuaHelper then
      UPlatformViewDebugLuaHelper.DestroyPlatformViewDebug()
    end
    self._gpUIManagerIns:DeactivatePersistentRoot()
    logwarning("#[ 统一根节点RootUI Debug ]------------------------【_CloseLayers】 PersistentFrameRoot RemoveFromViewport")
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 200-209.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_ActivatePersistentLayer]
UIManager_LayerLogic.ActivatePersistentLayer = function(self)
  if not hasdestroy(self._viewportPersistentRootUI) and not self._viewportPersistentRootUI:IsInViewport() and isvalid(self._gpUIManagerIns) then
    self._gpUIManagerIns:ActivatePersistentRoot()
    logwarning("#[ 统一根节点RootUI Debug ]------------------------【_ActivatePersistentLayer】 PersistentFrameRoot AddToViewport")
  end
  self._inputMonitor:ClearInputCountProcess()
end

-- Original source @UIManager_LayerLogic.lua, lines 211-218.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:InitUILayers]
UIManager_LayerLogic.InitUILayers = function(self)
  if not DEFAULT_CPLUS_LAYER or not isvalid(self._gpUIManagerIns) then
    self:InitLuaUILayers()
  else
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 220-238.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:InitLuaUILayers]
UIManager_LayerLogic.InitLuaUILayers = function(self)
  if DEFAULT_CPLUS_LAYER and isvalid(self._gpUIManagerIns) then
    return
  end
  if self._curWorkingState ~= EWorkingState.Initing and self._curWorkingState ~= EWorkingState.Idle then
    self._curWorkingState = EWorkingState.Initing
    if self._viewportRootUI == nil or hasdestroy(self._viewportRootUI) then
      local function fRootUICallback(rootUI)
        logwarning("#[ 统一根节点RootUI Debug ]------------------------【InitUILayers】 新建的FrameRoot AddToViewport")
        
        self._viewportRootUI = rootUI
        self._viewportRootUI:AddCloseCallBack(self._CloseFrameRootUI, self)
        self:_ActivateLuaLayer()
      end
      
      self:AsyncCreateSubUI(UIName2ID.VIEWPORT_ROOTUI, fRootUICallback)
    else
      self:_ActivateLuaLayer()
    end
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 240-252.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_ActivateLuaLayer]
UIManager_LayerLogic.ActivateLuaLayer = function(self)
  if DEFAULT_CPLUS_LAYER and isvalid(self._gpUIManagerIns) then
    return
  end
  if self._viewportRootUI and not self._viewportRootUI:IsInViewport() then
    self._viewportRootUI:AddToViewport(DEFAULT_ZORDER_BASE)
  end
  self._inputMonitor:ClearInputCountProcess()
  logwarning("#[ 统一根节点RootUI Debug ]------------------------【_ActivateLuaLayer】 FrameRoot AddToViewport")
  self._curWorkingState = EWorkingState.Idle
  self:ClearLuaWaitingQueue()
end

-- Original source @UIManager_LayerLogic.lua, lines 254-266.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:ClearLuaWaitingQueue]
UIManager_LayerLogic.ClearLuaWaitingQueue = function(self)
  if DEFAULT_CPLUS_LAYER and isvalid(self._gpUIManagerIns) then
    return
  end
  if self._waitingAddQueue and next(self._waitingAddQueue) then
    for _, waitingInfo in ipairs(self._waitingAddQueue) do
      if waitingInfo.uiIns and type(waitingInfo.uiIns) == "table" and not hasdestroy(waitingInfo.uiIns) then
        self:_DoAddToFrameRoot(waitingInfo.uiIns, waitingInfo.zOrder, waitingInfo.layerType)
      end
    end
  end
  self._waitingAddQueue = {}
end

-- Original source @UIManager_LayerLogic.lua, lines 268-280.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:AddToLuaWaitingQueue]
UIManager_LayerLogic.AddToLuaWaitingQueue = function(self, uiIns, zOrder, layerType)
  for idx, waitingInfo in ipairs(self._waitingAddQueue) do
    if waitingInfo.uiIns == uiIns then
      logwarning("#[ 统一根节点RootUI Debug ]------------------------【AddToFrameRoot】UI BP WAITING Repeated, cancel：", uiIns.UISettings.BPPath, "  当前在层级：", MapUILayer2Name[layerType], "  当前ZOrder：", zOrder)
      return
    end
  end
  local waitingInfo = {
    uiIns = uiIns,
    zOrder = zOrder,
    layerType = layerType
  }
  table.insert(self._waitingAddQueue, waitingInfo)
  logwarning("#[ 统一根节点RootUI Debug ]------------------------【AddToFrameRoot】UI BP WAITING：", uiIns.UISettings.BPPath, "  当前在层级：", MapUILayer2Name[layerType], "  当前ZOrder：", zOrder)
end

-- Original source @UIManager_LayerLogic.lua, lines 285-304.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:AddToFrameRoot]
UIManager_LayerLogic.AddToFrameRoot = function(self, uiIns, zOrder, layerType)
  local bAddPersistent = false
  if isvalid(self._gpUIManagerIns) and (PlatformLogic.IsForceAreaType(layerType) or DEFAULT_CPLUS_LAYER) then
    bAddPersistent = true
  end
  if bAddPersistent then
    if not self._gpUIManagerIns:CheckIsIdleState() then
      self._gpUIManagerIns:AddToWaitingQueue(uiIns, zOrder, layerType, false)
      return
    end
    self:_DoAddToFrameRoot(uiIns, zOrder, layerType)
  else
    local viewportRootUI = self:_InternalGetFrameRoot()
    if viewportRootUI == nil or hasdestroy(viewportRootUI) or not viewportRootUI:IsInViewport() then
      self:AddToLuaWaitingQueue(uiIns, zOrder, layerType)
      return
    end
    self:_DoAddToFrameRoot(uiIns, zOrder, layerType)
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 309-330.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_DoAddToFrameRoot]
UIManager_LayerLogic.DoAddToFrameRoot = function(self, uiIns, zOrder, layerType)
  local bAddPersistent = false
  if isvalid(self._gpUIManagerIns) and (PlatformLogic.IsForceAreaType(layerType) or DEFAULT_CPLUS_LAYER) then
    bAddPersistent = true
  end
  if bAddPersistent then
    if not hasdestroy(self._viewportPersistentRootUI) and self._viewportPersistentRootUI:IsInViewport() then
      self._viewportPersistentRootUI:AddToFrameLayer(uiIns, zOrder, layerType)
      logwarning("#[ 统一根节点RootUI Debug ]------------------------【AddToFrameRoot】UI BP：", uiIns.UISettings and uiIns.UISettings.BPPath or uiIns, "  当前在层级：", MapUILayer2Name[layerType], "  当前ZOrder：", zOrder)
    else
      logwarning("#[ 统一根节点RootUI Debug ]------------------------【AddToFrameRoot】UI BP：", uiIns.UISettings and uiIns.UISettings.BPPath or uiIns, "but viewportUI isnt valid, current gameflow:", __DebugOnly_GameFlowName(Facade.GameFlowManager:GetCurrentGameFlow()))
    end
  elseif self:IsFrameRootAvailable() then
    self._viewportRootUI:AddToFrameLayer(uiIns, zOrder, layerType)
    logwarning("#[ 统一根节点RootUI Debug ]------------------------【AddToFrameRoot】UI BP：", uiIns.UISettings and uiIns.UISettings.BPPath or uiIns, "  当前在层级：", MapUILayer2Name[layerType], "  当前ZOrder：", zOrder)
  else
    logwarning("#[ 统一根节点RootUI Debug ]------------------------【AddToFrameRoot】UI BP：", uiIns.UISettings and uiIns.UISettings.BPPath or uiIns, "but viewportUI isnt valid, current gameflow:", __DebugOnly_GameFlowName(Facade.GameFlowManager:GetCurrentGameFlow()))
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 335-346.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SetZOrderInFrameRoot]
UIManager_LayerLogic.SetZOrderInFrameRoot = function(self, uiIns, zOrder, newLayerType)
  if self:IsFrameRootAvailable() then
    if DEFAULT_CPLUS_LAYER and isvalid(self._gpUIManagerIns) then
      self._viewportPersistentRootUI:SetZOrderInFrameLayer(uiIns, zOrder, newLayerType)
    else
      self._viewportRootUI:SetZOrderInFrameLayer(uiIns, zOrder, newLayerType)
    end
    logwarning("#[ 统一根节点RootUI Debug ]------------------------【SetZOrderInFrameRoot】UI BP：", uiIns.UISettings.BPPath, "  当前在层级：", MapUILayer2Name[newLayerType], "  当前ZOrder：", zOrder)
  else
    logwarning("#[ 统一根节点RootUI Debug ]------------------------【AddToFrameRoot】UI BP：", uiIns.UISettings.BPPath, "but viewportUI isnt valid, current gameflow:", __DebugOnly_GameFlowName(Facade.GameFlowManager:GetCurrentGameFlow()))
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 348-356.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_InternalGetFrameRoot]
UIManager_LayerLogic.InternalGetFrameRoot = function(self)
  local viewportRootUI
  if DEFAULT_CPLUS_LAYER and isvalid(self._gpUIManagerIns) then
    viewportRootUI = self._viewportPersistentRootUI
  else
    viewportRootUI = self._viewportRootUI
  end
  return viewportRootUI
end

-- Original source @UIManager_LayerLogic.lua, lines 359-366.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:IsFrameContainer]
UIManager_LayerLogic.IsFrameContainer = function(self, checkParent)
  local viewportRootUI = self:_InternalGetFrameRoot()
  if not hasdestroy(viewportRootUI) then
    return viewportRootUI:CheckIsFrameContainer(checkParent)
  else
    return false
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 368-375.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:PlayFrameAnim]
UIManager_LayerLogic.PlayFrameAnim = function(self, frameAniType)
  local viewportRootUI = self:_InternalGetFrameRoot()
  if not hasdestroy(viewportRootUI) then
    return viewportRootUI:PlayFrameAnim(frameAniType)
  else
    return nil
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 377-384.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetFrameSafeZonePadding]
UIManager_LayerLogic.GetFrameSafeZonePadding = function(self)
  local viewportRootUI = self:_InternalGetFrameRoot()
  if not hasdestroy(viewportRootUI) then
    return viewportRootUI:GetCurSafePadding()
  else
    return nil
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 386-393.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetFrameRoot]
UIManager_LayerLogic.GetFrameRoot = function(self)
  local viewportRootUI = self:_InternalGetFrameRoot()
  if viewportRootUI and not hasdestroy(viewportRootUI) then
    return viewportRootUI
  else
    return nil
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 395-401.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:IsFrameRootAvailable]
UIManager_LayerLogic.IsFrameRootAvailable = function(self)
  if DEFAULT_CPLUS_LAYER and isvalid(self._gpUIManagerIns) then
    return not hasdestroy(self._viewportPersistentRootUI) and self._viewportPersistentRootUI:IsInViewport()
  else
    return not hasdestroy(self._viewportRootUI) and self._viewportRootUI:IsInViewport()
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 406-415.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetTopZOrderOfLayer]
UIManager_LayerLogic.GetTopZOrderOfLayer = function(self, layerType)
  local topZOrder = 0
  if UILayer2ControllerPath[layerType] then
    topZOrder = self.mapLayer2Controller[layerType]:GetTopZOrder()
  else
    topZOrder = self.defaultLayerController:GetTopZOrder(layerType)
  end
  logframe("[LayerControll Debug] UIManager:GetTopZOrderOfLayer(layerType)", layerType, topZOrder)
  return topZOrder
end

-- Original source @UIManager_LayerLogic.lua, lines 417-444.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:AddUIToLayer]
UIManager_LayerLogic.AddUIToLayer = function(self, uiIns, ...)
  local uiSettings = uiIns:GetUISettings()
  if uiSettings then
    local layerType = uiSettings.UILayer
    local layerController = self.mapLayer2Controller[layerType]
    if layerType == EUILayer.Sub then
      if uiIns.InitExtraData then
        trycall(uiIns.InitExtraData, uiIns, ...)
      end
      return
    end
    if UILayer2ControllerPath[layerType] then
      if layerType == EUILayer.Stack then
        layerController:PushUI(uiIns, ...)
      else
        layerController:AddUI(uiIns, ...)
      end
    else
      layerController:AddUIByLayerType(uiIns, layerType, ...)
    end
  else
    logerror("AddUIToLayer UISettings is nil, please check!!!!", UIName2ID.GetNameByID(uiIns.UINavID), debug.traceback())
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 452-470.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:ReplaceStackLastUIToLayer]
UIManager_LayerLogic.ReplaceStackLastUIToLayer = function(self, uiIns, ...)
  local uiSettings = uiIns:GetUISettings()
  if uiSettings then
    local layerType = uiSettings.UILayer
    if layerType ~= EUILayer.Stack then
      logerror("ReplaceStackLastUIToLayer 只支持Stack层级UI, 当前层级:", layerType, UIName2ID.GetNameByID(uiIns.UINavID))
      return nil
    end
    local layerController = self.mapLayer2Controller[layerType]
    if layerController then
      return layerController:_SilenceReplacePopTopUI(uiIns, ...)
    end
  else
    logerror("ReplaceStackLastUIToLayer UISettings is nil, please check!!!!", UIName2ID.GetNameByID(uiIns.UINavID), debug.traceback())
  end
  return nil
end

-- Original source @UIManager_LayerLogic.lua, lines 476-480.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetPopUIByUINavId]
UIManager_LayerLogic.GetPopUIByUINavId = function(self, uiNavId, bIncludeHide)
  local uiSettings = UITable[uiNavId]
  assertlog(uiSettings.UILayer == EUILayer.Pop, "please use this api when you try to get [Pop] Layer ui")
  return self.mapLayer2Controller[EUILayer.Pop]:TryGetUIInsByNavID(uiNavId, bIncludeHide)
end

-- Original source @UIManager_LayerLogic.lua, lines 485-487.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetHUDLayerController]
UIManager_LayerLogic.GetHUDLayerController = function(self)
  return self.mapLayer2Controller[EUILayer.HUD]
end

-- Original source @UIManager_LayerLogic.lua, lines 493-495.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetPreStackUIId]
UIManager_LayerLogic.GetPreStackUIId = function(self)
  return self.mapLayer2Controller[EUILayer.Stack]:GetPreStackUIId()
end

-- Original source @UIManager_LayerLogic.lua, lines 498-500.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetCurrentStackUI]
UIManager_LayerLogic.GetCurrentStackUI = function(self)
  return self.mapLayer2Controller[EUILayer.Stack]:GetCurrentView()
end

-- Original source @UIManager_LayerLogic.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetCurrentStackUIId]
UIManager_LayerLogic.GetCurrentStackUIId = function(self)
  return self.mapLayer2Controller[EUILayer.Stack]:GetCurrentViewId()
end

-- Original source @UIManager_LayerLogic.lua, lines 506-508.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetCurrentPopUI]
UIManager_LayerLogic.GetCurrentPopUI = function(self)
  return self.mapLayer2Controller[EUILayer.Pop]:TryGetLastPopUI()
end

-- Original source @UIManager_LayerLogic.lua, lines 511-513.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetLastStackUIId]
UIManager_LayerLogic.GetLastStackUIId = function(self)
  return self.mapLayer2Controller[EUILayer.Stack]:GetLastViewId()
end

-- Original source @UIManager_LayerLogic.lua, lines 516-518.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetStackUICount]
UIManager_LayerLogic.GetStackUICount = function(self)
  return self.mapLayer2Controller[EUILayer.Stack]:GetStackUICount()
end

-- Original source @UIManager_LayerLogic.lua, lines 521-523.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:DumpStackUIList]
UIManager_LayerLogic.DumpStackUIList = function(self)
  return self.mapLayer2Controller[EUILayer.Stack]:DumpStackUIList()
end

-- Original source @UIManager_LayerLogic.lua, lines 526-530.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetStackUIByUINavId]
UIManager_LayerLogic.GetStackUIByUINavId = function(self, uiNavId, bIncludeDeactive)
  local uiSettings = UITable[uiNavId]
  assertlog(uiSettings.UILayer == EUILayer.Stack, "please use this api when you try to get [Stack] Layer ui")
  return self.mapLayer2Controller[EUILayer.Stack]:TryGetUIInsByNavID(uiNavId, bIncludeDeactive)
end

-- Original source @UIManager_LayerLogic.lua, lines 533-535.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetStackUIInsByIndex]
UIManager_LayerLogic.GetStackUIInsByIndex = function(self, idx)
  return self.mapLayer2Controller[EUILayer.Stack]:TryGetUIInsByIndex(idx)
end

-- Original source @UIManager_LayerLogic.lua, lines 539-542.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SaveBlackBoxForCurGameFlow]
UIManager_LayerLogic.SaveBlackBoxForCurGameFlow = function(self)
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  return self.mapLayer2Controller[EUILayer.Stack]:SaveBlackBoxForPlane(gameFlowType)
end

-- Original source @UIManager_LayerLogic.lua, lines 544-547.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:RecoverBlackBoxForCurGameFlow]
UIManager_LayerLogic.RecoverBlackBoxForCurGameFlow = function(self, bNeedTransition, fLoadFinCallback, caller)
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  return self.mapLayer2Controller[EUILayer.Stack]:RecoverBlackBoxForPlane(gameFlowType, bNeedTransition, fLoadFinCallback, caller)
end

-- Original source @UIManager_LayerLogic.lua, lines 549-554.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SaveBlackBoxWithTransition]
UIManager_LayerLogic.SaveBlackBoxWithTransition = function(self)
  logerror("UIManager:PopAllUI(bIncludeBottom, bSilence, reasonStr)", true, true, "SaveBlackBoxWithTransition")
  self:SaveBlackBoxForCurGameFlow()
  self:CloseAllPopUI(false)
  self:PopAllUI(true, true)
end

-- Original source @UIManager_LayerLogic.lua, lines 556-562.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:RecoverBlackBoxWithTransition]
UIManager_LayerLogic.RecoverBlackBoxWithTransition = function(self, bNeedTransition, fLoadFinCallback, caller)
  logerror("UIManager:PopAllUI(bIncludeBottom, bSilence, reasonStr)", true, true, "RecoverBlackBoxWithTransition")
  bNeedTransition = setdefault(bNeedTransition, true)
  self:CloseAllPopUI(false)
  self:PopAllUI(true, true)
  self:RecoverBlackBoxForCurGameFlow(bNeedTransition, fLoadFinCallback, caller)
end

-- Original source @UIManager_LayerLogic.lua, lines 567-569.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SaveBlackBoxForCustomPlane]
UIManager_LayerLogic.SaveBlackBoxForCustomPlane = function(self, customPlaneKeyStr)
  return self.mapLayer2Controller[EUILayer.Stack]:SaveBlackBoxForCustomPlaneKey(customPlaneKeyStr)
end

-- Original source @UIManager_LayerLogic.lua, lines 571-573.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:RecoverBlackBoxForCustomPlane]
UIManager_LayerLogic.RecoverBlackBoxForCustomPlane = function(self, customPlaneKeyStr, bNeedTransition, fLoadFinCallback, caller)
  return self.mapLayer2Controller[EUILayer.Stack]:RecoverBlackBoxForCustomPlaneKey(customPlaneKeyStr, bNeedTransition, fLoadFinCallback, caller)
end

-- Original source @UIManager_LayerLogic.lua, lines 575-577.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetBlackBoxUINum]
UIManager_LayerLogic.GetBlackBoxUINum = function(self, customPlaneKeyStr)
  return self.mapLayer2Controller[EUILayer.Stack]:GetBlackBoxUINum(customPlaneKeyStr)
end

-- Original source @UIManager_LayerLogic.lua, lines 579-584.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SaveCustomBlackBoxWithTransition]
UIManager_LayerLogic.SaveCustomBlackBoxWithTransition = function(self, customPlaneKeyStr)
  logerror("UIManager:PopAllUI(bIncludeBottom, bSilence, reasonStr)", true, true, "SaveCustomBlackBoxWithTransition")
  self:SaveBlackBoxForCustomPlane(customPlaneKeyStr)
  self:CloseAllPopUI(false)
  self:PopAllUI(true, true)
end

-- Original source @UIManager_LayerLogic.lua, lines 586-592.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:RecoverCustomBlackBoxWithTransition]
UIManager_LayerLogic.RecoverCustomBlackBoxWithTransition = function(self, customPlaneKeyStr, bNeedTransition, fLoadFinCallback, caller)
  logerror("UIManager:PopAllUI(bIncludeBottom, bSilence, reasonStr)", true, true, "RecoverCustomBlackBoxWithTransition")
  bNeedTransition = setdefault(bNeedTransition, true)
  self:CloseAllPopUI(false)
  self:PopAllUI(true, true)
  self:RecoverBlackBoxForCustomPlane(customPlaneKeyStr, bNeedTransition, fLoadFinCallback, caller)
end

-- Original source @UIManager_LayerLogic.lua, lines 597-601.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetRootUIByUINavId]
UIManager_LayerLogic.GetRootUIByUINavId = function(self, uiNavId, bIncludeDeactive)
  local uiSettings = UITable[uiNavId]
  assertlog(uiSettings.UILayer == EUILayer.Root, "please use this api when you try to get [Root] Layer ui")
  return self.mapLayer2Controller[EUILayer.Root]:TryGetUIInsByNavID(uiNavId, bIncludeDeactive)
end

-- Original source @UIManager_LayerLogic.lua, lines 603-607.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetBackRootUIByUINavId]
UIManager_LayerLogic.GetBackRootUIByUINavId = function(self, uiNavId, bIncludeDeactive)
  local uiSettings = UITable[uiNavId]
  assertlog(uiSettings.UILayer == EUILayer.BackRoot, "please use this api when you try to get [BackRoot] Layer ui")
  return self.mapLayer2Controller[EUILayer.BackRoot]:TryGetUIInsByNavID(uiNavId, bIncludeDeactive)
end

-- Original source @UIManager_LayerLogic.lua, lines 609-615.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:ManuelRefreshBackgroundUI]
UIManager_LayerLogic.ManuelRefreshBackgroundUI = function(self, uiNavId, ...)
  local bgUI = self.mapLayer2Controller[EUILayer.BackRoot]:TryGetUIInsByNavID(UIName2ID.BACKROOTLAYER_BGUI)
  if not hasdestroy(bgUI) and bgUI.ManuelRefreshBgComp then
    logframe("ManuelRefreshBackgroundUI", uiNavId, ...)
    bgUI:ManuelRefreshBgComp(uiNavId, ...)
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 617-622.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:RecoverStackWorldRendering]
UIManager_LayerLogic.RecoverStackWorldRendering = function(self)
  local bgUI = self.mapLayer2Controller[EUILayer.BackRoot]:TryGetUIInsByNavID(UIName2ID.BACKROOTLAYER_BGUI)
  if not hasdestroy(bgUI) and bgUI.ManuelRefreshBgComp then
    bgUI:RecoverStackWorldRendering()
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 628-630.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:PushSilenceUI]
UIManager_LayerLogic.PushSilenceUI = function(self, uiIns, ...)
  self.mapLayer2Controller[EUILayer.Stack]:PushSilenceUI(uiIns, ...)
end

-- Original source @UIManager_LayerLogic.lua, lines 633-635.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:PopStackUI]
UIManager_LayerLogic.PopStackUI = function(self)
  self.mapLayer2Controller[EUILayer.Stack]:PopUI()
end

-- Original source @UIManager_LayerLogic.lua, lines 640-647.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:PopAllUI]
UIManager_LayerLogic.PopAllUI = function(self, bIncludeBottom, bSilence, reasonStr)
  logwarning("UIManager:PopAllUI(bIncludeBottom, bSilence, reasonStr)", bIncludeBottom, bSilence, reasonStr)
  bIncludeBottom = setdefault(bIncludeBottom, false)
  bSilence = setdefault(bSilence, false)
  self.mapLayer2Controller[EUILayer.Stack]:PopToBottom(bIncludeBottom, bSilence)
  self.Events.evtStackUIPopAllUI:Invoke(bIncludeBottom, bSilence, reasonStr)
end

-- Original source @UIManager_LayerLogic.lua, lines 653-655.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:PopStackUIByNum]
UIManager_LayerLogic.PopStackUIByNum = function(self, numToPop, bIncludeBottom, bSilence)
  self.mapLayer2Controller[EUILayer.Stack]:PopUIByNum(numToPop, bIncludeBottom, bSilence)
end

-- Original source @UIManager_LayerLogic.lua, lines 659-661.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:TryPopToStackUI]
UIManager_LayerLogic.TryPopToStackUI = function(self, uiIns)
  return self.mapLayer2Controller[EUILayer.Stack]:TryPopToUIInStack(uiIns)
end

-- Original source @UIManager_LayerLogic.lua, lines 664-666.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:RecoverStackUI]
UIManager_LayerLogic.RecoverStackUI = function(self, gameFlowType, bNeedTransition)
  self.mapLayer2Controller[EUILayer.Stack]:RecoverBlackBoxForPlane(gameFlowType, bNeedTransition)
end

-- Original source @UIManager_LayerLogic.lua, lines 669-676.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SetStackBottomKeepMode]
UIManager_LayerLogic.SetStackBottomKeepMode = function(self, bEnable, reason)
  reason = setdefault(reason, "Default")
  self._bStackBottomKeepMode = bEnable
  self._stackBottomKeepModeReason = reason
  logwarning("UIManager:SetStackBottomKeepMode", self._bStackBottomKeepMode, self._stackBottomKeepModeReason)
end

-- Original source @UIManager_LayerLogic.lua, lines 678-680.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetStackBottomKeepMode]
UIManager_LayerLogic.GetStackBottomKeepMode = function(self)
  return self._bStackBottomKeepMode
end

-- Original source @UIManager_LayerLogic.lua, lines 685-697.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:CloseAllPopUI]
UIManager_LayerLogic.CloseAllPopUI = function(self, bNeedVerify)
  bNeedVerify = setdefault(bNeedVerify, true)
  local layerController = self.mapLayer2Controller[EUILayer.Pop]
  local bResult = true
  if bNeedVerify and layerController.VerifyClosePopUIInOrder then
    bResult = layerController:VerifyClosePopUIInOrder()
    logwarning("[ UIManager ui复用打点 ]  CloseAllPopUI(bNeedVerify) VerifyClosePopUIInOrder bNeedVerify", bNeedVerify, " bResult", bResult)
  else
    layerController:Reset()
    logwarning("[ UIManager ui复用打点 ]  CloseAllPopUI(bNeedVerify) Reset bNeedVerify", bNeedVerify, " bResult", bResult)
  end
  return bResult
end

-- Original source @UIManager_LayerLogic.lua, lines 704-731.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_ClearUIInsOfLayers]
UIManager_LayerLogic.ClearUIInsOfLayers = function(self)
  logwarning("[ UIManager ui复用打点 ]  关闭全局ui对象池 UIManager:_ClearUIInsOfLayers() start")
  self.bRePoolEnable = false
  if not self._bNeedJumpRollback then
    self:RollbackTransition()
  end
  self:ClearSubUIPack()
  self.mapLayer2Controller[EUILayer.Root]:Reset()
  self.mapLayer2Controller[EUILayer.Stack]:Reset()
  self.mapLayer2Controller[EUILayer.Pop]:Reset()
  self.defaultLayerController:Reset()
  self:_InternalClearPool()
  if not hasdestroy(self._viewportPersistentRootUI) then
    self._viewportPersistentRootUI:ClearFrameCanvas()
  end
  if not DEFAULT_CPLUS_LAYER and not hasdestroy(self._viewportRootUI) then
    self._viewportRootUI:ClearFrameCanvas()
  end
  self.bRePoolEnable = true
  logwarning("[ UIManager ui复用打点 ]  重启全局ui对象池 UIManager:_ClearUIInsOfLayers() end")
end

-- Original source @UIManager_LayerLogic.lua, lines 736-759.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_InternalClearPool]
UIManager_LayerLogic.InternalClearPool = function(self)
  if self._deUniqueUIList and next(self._deUniqueUIList) then
    local length = #self._deUniqueUIList
    logerror("[MemoryDebug] _InternalClearPool count:", length)
    for i = -length, -1 do
      local idx = -i
      if 0 < idx and length >= idx then
        local uiIns = self._deUniqueUIList[idx]
        if not hasdestroy(uiIns) then
          if issubclass(LAI.GetObjectClass(uiIns), UE.BaseUIView) then
          else
            local bLuaPendingKill = true
            self:FinalCloseUI(uiIns, true, bLuaPendingKill)
            logframe("[ GameFlow Debug ] ******* Lua Clean All UI self._deUniqueUIList -------------", uiIns, " GetAllChildren FinalCloseUI", uiIns._cname)
          end
        else
          logwarning("[ GameFlow Debug ] ******* Lua Clean All UI self._deUniqueUIList -------------", uiIns, " GetAllChildren FinalCloseUI but ui hasdestroy", hasdestroy(uiIns))
        end
      end
    end
  end
  self:_InternalClearList()
end

-- Original source @UIManager_LayerLogic.lua, lines 761-772.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_InternalClearList]
UIManager_LayerLogic.InternalClearList = function(self)
  self._deUniqueUIList = {}
  for uiNavId, uiBundle in pairs(self._deMapUINavID2UIBundle) do
    uiBundle:Release()
  end
  self._deMapUINavID2UIBundle = {}
  self._deUIBundleOrderList = setmetatable({}, weakmeta_value)
  self._deSubUIBundleOrderList = setmetatable({}, weakmeta_value)
  self._mapUINavID2AliveCount = {}
end

-- Original source @UIManager_LayerLogic.lua, lines 775-795.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:ClearAliveCountList]
UIManager_LayerLogic.ClearAliveCountList = function(self)
  if self._mapUINavID2ClearTimerHandle then
    for uiNavId, timerHandle in pairs(self._mapUINavID2ClearTimerHandle) do
      Timer.CancelDelay(timerHandle)
    end
  end
  self._mapUINavID2AliveCount = {}
  self._mapUINavID2TokenIDMap = {}
  self._mapUINavID2ClearTimerHandle = {}
  self._mapWeakOwerIns2bSubHistory = setmetatable({}, weakmeta_key)
  self._mapLoadingGid2SubHistory = {}
  if self._mapLoadingGid2ClearTimerHandle then
    for loadingGid, timerHandle in pairs(self._mapLoadingGid2ClearTimerHandle) do
      Timer.CancelDelay(timerHandle)
    end
  end
  self._mapLoadingGid2ClearTimerHandle = {}
  self._mapUITokenID2IsLuaPendingKill = {}
end

-- Original source @UIManager_LayerLogic.lua, lines 800-822.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_InternalClearOldestPoolUI]
UIManager_LayerLogic.InternalClearOldestPoolUI = function(self)
  local curLength = self._deUniqueUIList and #self._deUniqueUIList or 0
  if not self.bRePoolEnable then
    logwarning("[Low Memory Log - GameFlow Debug ] ******* Lua self.bRePoolEnable = false 当前对象池处理中，不可操作 -------------", "当前栈UI对象池内长度", curLength)
    return
  end
  if PLATFORM_IOS == 1 then
    local GameInstance = GetGameInstance()
    local PerfManager = UGPPerfManager.Get(GameInstance)
    if isvalid(PerfManager) then
      local warningLevel = PerfManager:GetMemoryWarningLevel()
      if warningLevel < 3 then
        logwarning("[Low Memory Log - GameFlow Debug ] ******* Lua 当前内存充足，不进行清理 -------------", "当前栈UI对象池内栈长度", curLength, "warningLevel", warningLevel)
        return
      end
    end
  end
  self:_InternalClearOldestPoolUI_Stack()
  self:_InternalClearOldestPoolUI_UIBundle()
  self:_InternalClearOldestPoolUI_SubUIBundle()
end

-- Original source @UIManager_LayerLogic.lua, lines 824-859.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_InternalClearOldestPoolUI_Stack]
UIManager_LayerLogic.InternalClearOldestPoolUI_Stack = function(self)
  local curLength = self._deUniqueUIList and #self._deUniqueUIList or 0
  local maxKeepLength = 0
  local needClearNum = 1
  if curLength > maxKeepLength then
    local processCount = 0
    local processIdx = 1
    local maxProcessRound = 10
    while needClearNum > processCount and curLength >= processIdx do
      local oldestUIIns = self._deUniqueUIList[1]
      if oldestUIIns then
        if not hasdestroy(oldestUIIns) then
          if issubclass(LAI.GetObjectClass(oldestUIIns), UE.BaseUIView) then
          else
            table.removebyvalue(self._deUniqueUIList, oldestUIIns)
            Facade.UIManager:FinalCloseUI(oldestUIIns, true)
            processCount = processCount + 1
            curLength = #self._deUniqueUIList
            logwarning("[Low Memory Log - GameFlow Debug ] ******* Lua Clean _InternalClearOldestPoolUI self._deUniqueUIList -------------", oldestUIIns, oldestUIIns._cname, "轮回次数：", oldestUIIns.lifeTimes, "清理后,当前对象池内长度", curLength)
          end
        else
          table.removebyvalue(self._deUniqueUIList, oldestUIIns)
          logwarning("[Low Memory Log - GameFlow Debug ] ******* Lua Clean _InternalClearOldestPoolUI self._deUniqueUIList -------------", oldestUIIns, " GetAllChildren FinalCloseUI but ui hasdestroy", hasdestroy(oldestUIIns))
        end
        processIdx = processIdx + 1
        if maxProcessRound <= processIdx then
          break
        end
      end
    end
  else
    logwarning("[Low Memory Log - GameFlow Debug ] ******* Lua Clean _InternalClearOldestPoolUI self._deUniqueUIList -------------", "当前对象池内长度", curLength)
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 861-904.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_InternalClearOldestPoolUI_UIBundle]
UIManager_LayerLogic.InternalClearOldestPoolUI_UIBundle = function(self)
  if self._deMapUINavID2UIBundle and next(self._deMapUINavID2UIBundle) then
    local curLength = self._deUIBundleOrderList and #self._deUIBundleOrderList or 0
    local maxKeepLength = 0
    local needClearNum = 1
    if curLength > maxKeepLength then
      local processCount = 0
      local processIdx = 1
      local maxProcessRound = 100
      while needClearNum > processCount and curLength >= processIdx do
        local oldestUIBundle = self._deUIBundleOrderList[1]
        if oldestUIBundle then
          local uiNavId = oldestUIBundle:GetUINavID()
          if hasdestroy(oldestUIBundle) then
            table.removebyvalue(self._deUIBundleOrderList, oldestUIBundle)
            if uiNavId then
              self._deMapUINavID2UIBundle[uiNavId] = nil
            end
          elseif 0 < oldestUIBundle:GetUIListLength() then
            table.removebyvalue(self._deUIBundleOrderList, oldestUIBundle)
            oldestUIBundle:Reset()
            table.insert(self._deUIBundleOrderList, oldestUIBundle)
            processCount = processCount + 1
          end
          processIdx = processIdx + 1
        end
        if maxProcessRound <= processIdx then
          break
        end
      end
    end
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 906-932.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_InternalClearOldestPoolUI_SubUIBundle]
UIManager_LayerLogic.InternalClearOldestPoolUI_SubUIBundle = function(self)
  if self._deMapUINavID2UIBundle and next(self._deMapUINavID2UIBundle) then
    local curSubLength = self._deSubUIBundleOrderList and #self._deSubUIBundleOrderList or 0
    if 0 < curSubLength then
      local needClearNum = math.floor(0.382 * curSubLength)
      if 1 <= needClearNum then
        local processCount = 0
        for idx, uiBundle in ipairs(self._deSubUIBundleOrderList) do
          if needClearNum > processCount then
            if uiBundle and not hasdestroy(uiBundle) and 0 < uiBundle:GetUIListLength() then
              uiBundle:Reset()
              processCount = processCount + 1
            end
          else
            break
          end
        end
        table.sort(self._deSubUIBundleOrderList, function(aUIBundle, bUIBundle)
          if bUIBundle == aUIBundle or aUIBundle == nil or bUIBundle == nil then
            return false
          end
          return aUIBundle.updateTimeStamp < bUIBundle.updateTimeStamp
        end)
      end
    end
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 934-946.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_CloseFrameRootUI]
UIManager_LayerLogic.CloseFrameRootUI = function(self)
  if DEFAULT_CPLUS_LAYER and isvalid(self._gpUIManagerIns) then
  else
    if not self._viewportRootUI or not hasdestroy(self._viewportRootUI) then
    end
    logwarning("#[ 统一根节点RootUI Debug ]------------------------【_CloseLayers】 FrameRoot RemoveFromViewport")
    self._curWorkingState = EWorkingState.Terminal
    self._waitingAddQueue = {}
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 948-954.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_CloseLayerController]
UIManager_LayerLogic.CloseLayerController = function(self)
  for _, layerType in pairs(EUILayer) do
    local controllerIns = self.mapLayer2Controller[layerType]
    controllerIns:Release()
  end
  self.mapLayer2Controller = {}
end

-- Original source @UIManager_LayerLogic.lua, lines 956-989.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:Destroy]
UIManager_LayerLogic.Destroy = function(self)
  if UGPUIManager then
    self._gpUIManagerIns = UGPUIManager.Get(GetGameInstance())
    if isvalid(self._gpUIManagerIns) then
      self._gpUIManagerIns.OnPersistentRootFinished:Remove(self._OnPersistentRootFinished, self)
    end
  end
  self._gpUIManagerIns = nil
  if ULuaSubsystem then
    if self._luaResolutionResizedHandle then
      local luaSubsystem = ULuaSubsystem.Get()
      if isvalid(luaSubsystem) then
        luaSubsystem.OnNotifyLuaResolutionResized:Remove(self._OnNotifyResolutionResized, self)
      end
      self._luaResolutionResizedHandle = nil
    end
    if self._luaSafeZoneChangedHandle then
      local luaSubsystem = ULuaSubsystem.Get()
      if isvalid(luaSubsystem) then
        luaSubsystem.OnLuaSafeZoneChanged:Remove(self._OnLuaSafeZoneChanged, self)
      end
      self._luaSafeZoneChangedHandle = nil
    end
  end
  if UDFMGameNotch then
    local DFMGameNotch = UDFMGameNotch.Get(GetGameInstance())
    if DFMGameNotch and self.statusHandle then
      DFMGameNotch.OnFoldStatusChanged:Remove(self._OnNotifyFoldStatusChanged, self)
      self.statusHandle = nil
    end
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 995-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_OnUILodLevelChanged]
UIManager_LayerLogic.OnUILodLevelChanged = function(self, newLevel)
  logwarning("UIManager:_OnUILodLevelChanged(newLevel)", newLevel)
end

-- Original source @UIManager_LayerLogic.lua, lines 1014-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetIsLowMemoryState]
UIManager_LayerLogic.GetIsLowMemoryState = function(self)
  return self._bLowMemoryCVarState == true
end

-- Original source @UIManager_LayerLogic.lua, lines 1018-1023.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:CycleSyncIsLowMemoryState]
UIManager_LayerLogic.CycleSyncIsLowMemoryState = function(self)
  local UKismetSystemLibrary = import("KismetSystemLibrary")
  local GUILowMemoryEnable = UKismetSystemLibrary.GetConsoleVariableIntValue("r.GUILowMemoryEnable")
  logwarning("[Low Memory Log]  UIManager:CycleSyncIsLowMemoryState r.GUILowMemoryEnable", GUILowMemoryEnable)
  return GUILowMemoryEnable == 1
end

-- Original source @UIManager_LayerLogic.lua, lines 1036-1038.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetMemoryGuardedState]
UIManager_LayerLogic.GetMemoryGuardedState = function(self)
  return self._bMemoryGuardedState == true
end

-- Original source @UIManager_LayerLogic.lua, lines 1040-1066.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:CheckMemoryGuardedState]
UIManager_LayerLogic.CheckMemoryGuardedState = function(self, bForceUpdate)
  bForceUpdate = setdefault(bForceUpdate, false)
  if LUA_CHECK_MEMORY_USAGE then
    if self._bLowMemoryCVarState then
      if self._bMemoryGuardedState == false or bForceUpdate == true then
        local availableMemoryMB = MemoryUtil.GetCurrentAvailableMemory()
        local config = MapApmLv2PerformanceConfig[self._apmLevel]
        local memoryGuardedMB_mutepool = config.memoryGuardedMB_mutepool or 0
        if availableMemoryMB < memoryGuardedMB_mutepool then
          self._bMemoryGuardedState = true
          logwarning("[Low Memory Log - UIManager ui复用打点 - MemoryGuard ]  内存不足, 进入内存保护状态")
          self:InitGuardExitCheckTimer()
        else
          self._bMemoryGuardedState = false
          logwarning("[Low Memory Log - UIManager ui复用打点 - MemoryGuard ]  内存充足, 退出内存保护状态")
        end
      else
      end
    else
      self._bMemoryGuardedState = false
    end
  else
    self._bMemoryGuardedState = false
  end
  return self._bMemoryGuardedState
end

-- Original source @UIManager_LayerLogic.lua, lines 1068-1072.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetMemoryGuardedUINum]
UIManager_LayerLogic.GetMemoryGuardedUINum = function(self)
  local config = MapApmLv2PerformanceConfig[self._apmLevel]
  local memoryGuardedMaxNum = config.memoryGuardedMaxNum or 0
  return memoryGuardedMaxNum
end

-- Original source @UIManager_LayerLogic.lua, lines 1074-1082.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetMemoryGuardedMB_PopToBottom]
UIManager_LayerLogic.GetMemoryGuardedMB_PopToBottom = function(self)
  local config = MapApmLv2PerformanceConfig[self._apmLevel]
  if config and config.memoryGuardedMB_poptobottom then
    local memoryGuardedMB_poptobottom = config.memoryGuardedMB_poptobottom or 0
    return memoryGuardedMB_poptobottom
  else
    return 0
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 1084-1092.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:InitGuardExitCheckTimer]
UIManager_LayerLogic.InitGuardExitCheckTimer = function(self)
  if self._guardCheckHandle then
    Timer.CancelDelay(self._guardCheckHandle)
    self._guardCheckHandle = nil
  end
  local config = MapApmLv2PerformanceConfig[self._apmLevel]
  local checkDuration = config.memoryGuardCheckDuration or DEFAULT_ONE_MINUTE
  self._guardCheckHandle = Timer.DelayCall(checkDuration, self._OnExitCheckMemoryGuard, self)
end

-- Original source @UIManager_LayerLogic.lua, lines 1094-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:_OnExitCheckMemoryGuard]
UIManager_LayerLogic.OnExitCheckMemoryGuard = function(self)
  local bForceUpdate = true
  self:CheckMemoryGuardedState(bForceUpdate)
  self._guardCheckHandle = nil
end

-- Original source @UIManager_LayerLogic.lua, lines 1103-1114.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SetEnableWorldRendering]
UIManager_LayerLogic.SetEnableWorldRendering = function(self, bEnableRendering)
  if not self._bLockWorldRendering then
    if not isvalid(GetWorld()) then
      logwarning("UIManager:SetEnableWorldRendering(bEnableRendering) world not valid", bEnableRendering)
      return
    end
    UGameplayStatics.SetEnableWorldRendering(GetWorld(), bEnableRendering)
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 1116-1120.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetEnableWorldRendering]
UIManager_LayerLogic.GetEnableWorldRendering = function(self)
  local bEnableRendering = UGameplayStatics.GetEnableWorldRendering(GetWorld())
  logframe("UIManager:GetEnableWorldRendering", bEnableRendering)
  return bEnableRendering
end

-- Original source @UIManager_LayerLogic.lua, lines 1122-1124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SetEnableWorldRenderingLockState]
UIManager_LayerLogic.SetEnableWorldRenderingLockState = function(self, state)
  self._bLockWorldRendering = state
end

-- Original source @UIManager_LayerLogic.lua, lines 1127-1129.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:SetIsJumpRollbackTransition]
UIManager_LayerLogic.SetIsJumpRollbackTransition = function(self, bNeedJumpRollback)
  self._bNeedJumpRollback = bNeedJumpRollback
end

-- Original source @UIManager_LayerLogic.lua, lines 1131-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:GetIsJumpRollbackTransition]
UIManager_LayerLogic.GetIsJumpRollbackTransition = function(self)
  return self._bNeedJumpRollback
end

-- Original source @UIManager_LayerLogic.lua, lines 1135-1147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:CommitTransition]
UIManager_LayerLogic.CommitTransition = function(self, bEnter, ...)
  local args = {
    ...
  }
  local argCount = select("#", ...)
  local argStr = string.format("argCount=%d", argCount)
  for i = 1, math.min(argCount, 4) do
    argStr = argStr .. string.format(", arg%d=%s", i, tostring(args[i]))
  end
  logerror("[ 转场 Debug ]----- UIManager:CommitTransition(bEnter)", bEnter, argStr)
  local frameRootUI = self:GetFrameRoot()
  if frameRootUI and frameRootUI.CommitTransition then
    frameRootUI:CommitTransition(bEnter, ...)
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 1149-1154.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:RollbackTransition]
UIManager_LayerLogic.RollbackTransition = function(self, ...)
  local frameRootUI = self:GetFrameRoot()
  if frameRootUI and frameRootUI.RollbackTransition then
    frameRootUI:RollbackTransition(...)
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 1158-1172.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:AddContentSuit]
UIManager_LayerLogic.AddContentSuit = function(self, UINavID, customPadding)
  if UINavID == 0 then
    return
  end
  local uiSettings = UITable[UINavID]
  if uiSettings.UILayer == EUILayer.Stack then
    declare_if_nil(self._contentSuitDataList, UINavID, {})
    self._contentSuitDataList[UINavID] = {UINavID = UINavID, customPadding = customPadding}
  else
    logerror("UIManager:CustomizeContentSuit(UINavID, customPadding) failed, the UILayer of uisettings must be EUILayer.Stack")
  end
end

-- Original source @UIManager_LayerLogic.lua, lines 1174-1179.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:RemoveContentSuit]
UIManager_LayerLogic.RemoveContentSuit = function(self, UINavID)
  if UINavID == 0 then
    return
  end
  self._contentSuitDataList[UINavID] = nil
end

-- Original source @UIManager_LayerLogic.lua, lines 1182-1187.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_LayerLogic][string:TryGetContentSuit]
UIManager_LayerLogic.TryGetContentSuit = function(self, UINavID)
  if UINavID == 0 then
    return nil
  end
  return self._contentSuitDataList[UINavID] or nil
end

return UIManager_LayerLogic
