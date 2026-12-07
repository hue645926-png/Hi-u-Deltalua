-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.UIManager
-- Debug sources: @UIManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager = {}

-- Original source @UIManager.lua, lines 42-117.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:Ctor].<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>
UIManager.Ctor = function(self)
  self._bTicking = false
  if DFHD_LUA == 1 then
  end
  self.Events = {
    evtStackUIBeforeChange = LuaEvent:NewIns("evtStackUIBeforeChange"),
    evtStackUIBeforeChangePhase2 = LuaEvent:NewIns("evtStackUIBeforeChangePhase2"),
    evtStackUIChanged = LuaEvent:NewIns("evtStackUIChanged"),
    evtPostProcessStackUIChanged = LuaEvent:NewIns("evtPostProcessStackUIChanged"),
    evtStackUIPopAllUI = LuaEvent:NewIns("evtStackUIPopAllUI"),
    evtStackLinkSubStageNotChanged = LuaEvent:NewIns("evtStackLinkSubStageNotChanged"),
    evtPopLinkSubStageNotChanged = LuaEvent:NewIns("evtPopLinkSubStageNotChanged"),
    evtTransitionStateChanged = LuaEvent:NewIns("evtTransitionStateChanged"),
    evtPopUIBeforeChange = LuaEvent:NewIns("evtPopUIBeforeChange"),
    evtPopUIChanged = LuaEvent:NewIns("evtPopUIChanged"),
    evtBackRootUIChanged = LuaEvent:NewIns("evtBackRootUIChanged"),
    evtPostValue = LuaEvent:NewIns("evtPostValue"),
    evtPostStringValue = LuaEvent:NewIns("evtPostStringValue"),
    evtHUDUICreated = LuaEvent:NewIns("evtHUDUICreated"),
    evtOnMouseMove = LuaEvent:NewIns("evtOnMouseMove"),
    evtOnCultureChanged = LuaEvent:NewIns("evtOnCultureChanged"),
    evtUltimateClearFinished = LuaEvent:NewIns("evtUltimateClearFinished"),
    evtLayerBinaryKeyReset = LuaEvent:NewIns("evtLayerBinaryKeyReset"),
    evtAndroidBackEnableChanged = LuaEvent:NewIns("evtAndroidBackEnableChanged"),
    evtApplyThemeIDChanged = LuaEvent:NewIns("evtApplyThemeIDChanged")
  }
  self._inputMonitor = InputMonitor:Get()
  self.cacheUIForCurrentFrame = {}
  if not VersionUtil.IsShipping() then
    InputDebugHelper.BindDebugButtons(self)
  end
  if UDFMLocalizationManager then
    local gameInst = GetGameInstance()
    UDFMLocalizationManager.Get(gameInst).OnCultureChanged:Add(self._OnCultureChanged, self)
  end
  if IsHD() then
    local UGPInputDelegates = import("GPInputDelegates")
    self._globalInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnGlobalInputTypeChanged, self))
  end
  self.bEnableAndroidBack = true
  self.uiTraceReportTimer = Timer:NewIns(10, 0)
  self.uiTraceReportTimer:AddListener(self.ReportUITraceData, self)
  self.uiTraceReportTimer:Start(true)
  self._subUIHandlePoolMax = 5
  self._idleSubUIHandles = {}
end

-- Original source @UIManager.lua, lines 122-125.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ReportUITraceData]
UIManager.ReportUITraceData = function(self)
  loginfo("UIManager:ReportUITraceData()")
  UITraceTool.SendTraceData()
end

-- Original source @UIManager.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:GetInputMonitor]
UIManager.GetInputMonitor = function(self)
  return self._inputMonitor
end

-- Original source @UIManager.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:EnableInput]
UIManager.EnableInput = function(self, eInputChangeReason)
  self._inputMonitor:EnableInputProcess(eInputChangeReason)
end

-- Original source @UIManager.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:DisableInput]
UIManager.DisableInput = function(self, eInputChangeReason)
  self._inputMonitor:DisableInputProcess(eInputChangeReason)
end

-- Original source @UIManager.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:IsInputEnable]
UIManager.IsInputEnable = function(self)
  self._inputMonitor:IsInputEnableProcess()
end

-- Original source @UIManager.lua, lines 151-157.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:PreloadHUD]
UIManager.PreloadHUD = function(self, hudNavID, baseHudNavID)
  logframe("UIManager:PreloadHUD ", hudNavID, " ", baseHudNavID)
  baseHudNavID = setdefault(baseHudNavID, HUDName2ID.BaseHUD)
  local hudSettings = HUDTable[hudNavID]
  local baseHudSettings = HUDTable[baseHudNavID]
  self.mapLayer2Controller[EUILayer.HUD]:PreloadBySettings(hudSettings, baseHudSettings)
end

-- Original source @UIManager.lua, lines 161-167.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:RefreshHUD]
UIManager.RefreshHUD = function(self, hudNavID, baseHudNavID)
  logframe("UIManager:RefreshHUD ", hudNavID, " ", baseHudNavID)
  baseHudNavID = setdefault(baseHudNavID, HUDName2ID.BaseHUD)
  local hudSettings = HUDTable[hudNavID]
  local baseHudSettings = HUDTable[baseHudNavID]
  self.mapLayer2Controller[EUILayer.HUD]:RefreshBySettings(hudSettings, baseHudSettings)
end

-- Original source @UIManager.lua, lines 173-179.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ClearHUD]
UIManager.ClearHUD = function(self, hudNavID, baseHudNavID)
  logframe("UIManager:ClearHUD ", hudNavID, " ", baseHudNavID)
  baseHudNavID = setdefault(baseHudNavID, HUDName2ID.BaseHUD)
  local hudSettings = HUDTable[hudNavID]
  local baseHudSettings = HUDTable[baseHudNavID]
  self.mapLayer2Controller[EUILayer.HUD]:ClearHUDBySettings(hudSettings, baseHudSettings)
end

-- Original source @UIManager.lua, lines 190-195.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AsyncShowUI]
UIManager.AsyncShowUI = function(self, UINavID, fLoadFinCallback, caller, ...)
  self:UpdateDynamicSubUIIdListById(UINavID, {})
  return self:_InternalAsyncShowUI(UINavID, fLoadFinCallback, caller, ...)
end

-- Original source @UIManager.lua, lines 198-217.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CloseUI]
UIManager.CloseUI = function(self, uiIns)
  if uiIns and not hasdestroy(uiIns) and uiIns.GetUISettings then
    local bShouldTraceUI = AnalysisUtil.ShouldTraceUI()
    if bShouldTraceUI then
      AnalysisUtil.StartUICloseTime(uiIns.UINavID)
      self:_InternalCloseUI(uiIns)
      AnalysisUtil.StopUICloseTime(uiIns.UINavID)
    else
      self:_InternalCloseUI(uiIns)
    end
  elseif not VersionUtil.EnablePerformanceMode() then
    if uiIns and uiIns._cname and __DebugOnly_UIState then
      logwarning("UIManager:CloseUI(uiIns) the ui needed to close is nil or hasdestroy:", uiIns._cname, hasdestroy(uiIns), __DebugOnly_UIState(uiIns._curUIState))
    else
      logwarning("UIManager:CloseUI(uiIns) the ui needed to close is nil or hasdestroy uiIns:", uiIns)
    end
  end
end

-- Original source @UIManager.lua, lines 220-230.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CloseUIByHandle]
UIManager.CloseUIByHandle = function(self, uiHandle)
  if uiHandle == nil or hasdestroy(uiHandle) then
    return
  end
  local uiIns = uiHandle:GetUIIns()
  if uiIns then
    self:CloseUI(uiIns)
  else
    uiHandle:CancelLoadProcess()
  end
end

-- Original source @UIManager.lua, lines 242-247.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AsyncShowUICustomlized]
UIManager.AsyncShowUICustomlized = function(self, UINavID, dynamicSubUIList, fLoadFinCallback, caller, ...)
  self:UpdateDynamicSubUIIdListById(UINavID, dynamicSubUIList)
  return self:_InternalAsyncShowUI(UINavID, fLoadFinCallback, caller, ...)
end

-- Original source @UIManager.lua, lines 254-259.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AsyncCreateSubUICustomlized]
UIManager.AsyncCreateSubUICustomlized = function(self, UINavID, dynamicSubUIList, fLoadFinCallback, caller, ...)
  self:UpdateDynamicSubUIIdListById(UINavID, dynamicSubUIList)
  return self:AsyncCreateSubUI(UINavID, fLoadFinCallback, caller, ...)
end

-- Original source @UIManager.lua, lines 261-273.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CloseUIByBatchHandle]
UIManager.CloseUIByBatchHandle = function(self, uiBatchHandle)
  if uiBatchHandle == nil or hasdestroy(uiBatchHandle) then
    return
  end
  local uiInsList = uiBatchHandle:GetObjInsList()
  if uiInsList then
    for idx, uiIns in ipairs(uiInsList) do
      self:CloseUI(uiIns)
    end
  else
    uiBatchHandle:CancelLoadProcess()
  end
end

-- Original source @UIManager.lua, lines 280-300.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AsyncCreateSubUI]
UIManager.AsyncCreateSubUI = function(self, UINavID, fLoadFinCallback, caller, ...)
  if AnalysisUtil.ShouldTraceUI() then
    AnalysisUtil.StartAddSubUITime(UINavID)
  end
  local fOnLoadFinCallback = CreateCallBack(function(self, uiIns)
    self:_OnLuaUIBaseViewCreated(uiIns)
    safecall(fLoadFinCallback, caller, uiIns)
    if AnalysisUtil.ShouldTraceUI() then
      AnalysisUtil.StopAddSubUITime(UINavID)
    end
  end, self)
  local uiHandle = SingleUIHandle:NewIns(UINavID, fOnLoadFinCallback, nil, ...)
  uiHandle:AsyncLoadRes(false, false)
  return uiHandle
end

-- Original source @UIManager.lua, lines 303-312.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:AsyncLoadUIResOnly]
UIManager.AsyncLoadUIResOnly = function(self, UINavID, fLoadFinCallback, caller)
  local stub, loadBatchId
  local uiSettings = UITable[UINavID]
  if uiSettings == nil then
    logbox("UI配置不存在, 请检查EntranceFlow中的模块初始化顺序 :", debug.traceback())
    return
  end
  stub, loadBatchId = Facade.UIManager:AsyncLoadUIAsset(UINavID, fLoadFinCallback, caller)
  return loadBatchId
end

-- Original source @UIManager.lua, lines 329-400.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CreateSubUI]
UIManager.CreateSubUI = function(self, UINavID, ...)
  local uiSettings = UITable[UINavID]
  if not uiSettings then
    logbox("CreateSubUI failed, uiSettings 不存在, UINavId == " .. tostring(UINavID))
    return
  end
  if uiSettings.UILayer ~= EUILayer.Sub then
    logbox("CreateSubUI failed, uiSettings.UILayer ~= EUILayer.Sub, UINavId == " .. tostring(UINavID))
    return
  end
  if not UIName2ID.GetIsOnShelveByID(UINavID) then
    logbox("CreateSubUI failed, uiSettings == OffShelve cannot create dynamicly, UINavId == " .. tostring(UINavID))
    return
  end
  if not UIName2ID.GetIsMountedByID(UINavID) then
    logbox("CreateSubUI failed, pak not mounted cannot create dynamicly, UINavId == " .. tostring(UINavID))
    return
  end
  local bShouldTraceUI = AnalysisUtil.ShouldTraceUI()
  if bShouldTraceUI then
    AnalysisUtil.StartAddSubUITime(UINavID)
  end
  local fullPath = UIName2ID.GetBPFullPathByID(UINavID)
  local asset = self:TryGetLoadedResByPath(fullPath)
  if asset == nil then
    local uiBPStr = uiSettings.BPkey and uiSettings.BPkey or fullPath
    if not VersionUtil.IsShipping() then
      logerror(uiBPStr, ", is not a preloaded sub view, 请检查当前AddSubUI的父UITable里是否正确配置了SubUIs,如果该子UI有嵌套子UI树, 请检查是否意外漏配截断到某个子UI节点", debug.traceback())
    else
      logerror(uiBPStr, ", is not a preloaded sub view, 请检查当前AddSubUI的父UITable里是否正确配置了SubUIs,如果该子UI有嵌套子UI树, 请检查是否意外漏配截断到某个子UI节点")
    end
    if bShouldTraceUI then
      AnalysisUtil.StopAddSubUITime(UINavID)
    end
    return
  end
  local uiHandle = self:_GetSubUIHandle()
  uiHandle.UINavID = UINavID
  uiHandle.extraParams = {
    ...
  }
  uiHandle.extraParams.n = select("#", ...)
  local uiIns = uiHandle:CreateObjByLoadedRes(asset)
  if uiIns then
    self:_OnLuaUIBaseViewCreated(uiIns)
  end
  if bShouldTraceUI then
    AnalysisUtil.StopAddSubUITime(UINavID)
  end
  self:_ReturnSubUIHandle(uiHandle)
  return uiIns
end

-- Original source @UIManager.lua, lines 405-415.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CreateSubUIBindOwner]
UIManager.CreateSubUIBindOwner = function(self, ownerIns, UINavID, ...)
  self:BindOwnerSubHistory(ownerIns, UINavID)
  local subUIIns = self:CreateSubUI(UINavID, ...)
  if ownerIns and subUIIns and ownerIns.bResponsible == true and ownerIns.GetIsIgnoreWorldForceGc and subUIIns.SetIsIgnoreWorldForceGc and ownerIns:GetIsIgnoreWorldForceGc() then
    logwarning("UIManager:CreateSubUIBindOwner ownerIns:GetIsIgnoreWorldForceGc() == true 同步掌管子UI", ownerIns._debugName, subUIIns._debugName)
    subUIIns:SetIsIgnoreWorldForceGc(true)
  end
  return subUIIns
end

-- Original source @UIManager.lua, lines 422-432.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_GetSubUIHandle]
UIManager.GetSubUIHandle = function(self)
  if #self._idleSubUIHandles == 0 then
    return SingleUIHandle:NewIns(0)
  else
    local idleSubUIHandle = table.remove(self._idleSubUIHandles)
    idleSubUIHandle:Reuse()
    return idleSubUIHandle
  end
end

-- Original source @UIManager.lua, lines 434-439.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_ReturnSubUIHandle]
UIManager.ReturnSubUIHandle = function(self, handle)
  handle:Reset()
  if #self._idleSubUIHandles < self._subUIHandlePoolMax then
    table.insert(self._idleSubUIHandles, handle)
  end
end

-- Original source @UIManager.lua, lines 446-453.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:CacheUIForCurrentFrame]
UIManager.CacheUIForCurrentFrame = function(self, ui)
  table.insert(self.cacheUIForCurrentFrame, ui)
  if not self._bTicking then
    self._bTicking = true
    LuaTickController:Get():RegisterTick(self)
  end
end

-- Original source @UIManager.lua, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:ForceCheckPendingUIParents]
UIManager.ForceCheckPendingUIParents = function(self)
  self.cacheUIForCurrentFrame = {}
end

-- Original source @UIManager.lua, lines 463-466.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:EnableLifeFunctionFraming]
UIManager.EnableLifeFunctionFraming = function(self, bEnable)
  loginfo("[UIManager] EnableLifeFunctionFraming", bEnable)
  gEnableLifeFunctionFraming(bEnable)
end

-- Original source @UIManager.lua, lines 480-485.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:Update]
UIManager.Update = function(self, dt)
  self:ForceCheckPendingUIParents()
  LuaTickController:Get():RemoveTick(self)
  self._bTicking = false
end

-- Original source @UIManager.lua, lines 488-507.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnGameFlowChangeLeave]
UIManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if DFHD_LUA == 1 then
    self:ClearNavigationSelector()
  end
  logwarning("#[ GFChange VS WorldCleanUp ]------------------------【OnGameFlowChangeLeave】 gameFlowType:", __DebugOnly_GameFlowName(gameFlowType), "worldName:", UKismetSystemLibrary.GetObjectName(GetWorld()))
  if not GF_CheckIsLoadingFlowType(gameFlowType) then
    loginfo("#[ GFChange VS WorldCleanUp ]---------------------------------------- UIManager:Reset()【OnGameFlowChangeLeave】", " gameFlowType:", __DebugOnly_GameFlowName(gameFlowType), "worldName:", UKismetSystemLibrary.GetObjectName(GetWorld()))
    self:Reset()
  end
  if self._inputMonitor then
    self._inputMonitor:OnGameFlowChangeLeave(gameFlowType)
  end
  UIReleaseUtil.FlushAllFramingTask()
end

-- Original source @UIManager.lua, lines 510-561.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnGameFlowChangeEnter]
UIManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  logwarning("#[ GFChange VS WorldCleanUp ]------------------------【OnGameFlowChangeEnter】 gameFlowType:", __DebugOnly_GameFlowName(Facade.GameFlowManager:GetCurrentGameFlow()), "worldName:", UKismetSystemLibrary.GetObjectName(GetWorld()))
  local world = GetWorld()
  local worldName = UKismetSystemLibrary.GetObjectName(world)
  if not IsCurrentWorldValid() then
    loginfo("#[ worldName gameflow check ]------------------------【OnGameFlowChangeEnter】 worldName delay:", worldName)
    local timer = Timer:NewIns(LuaGlobalConst.TIMER_DURACTION_FOR_ONE_FLAME)
    
    local function fDelayUtilWorldInited()
      if not IsCurrentWorldValid() then
      else
        timer:Stop()
        timer:Release()
        timer = nil
        Facade.UIManager:InitUILayers()
      end
    end
    
    timer:AddListener(fDelayUtilWorldInited)
    timer:Start()
  else
    loginfo("#[ worldName gameflow check ]------------------------【OnGameFlowChangeEnter】 worldName:", worldName)
    self:InitUILayers()
  end
  if not GF_CheckIsLoadingFlowType(gameFlowType) then
    if self._lowMemoryHandle then
      Timer.CancelDelay(self._lowMemoryHandle)
      self._lowMemoryHandle = nil
    end
    if self._highMemoryHandle then
      Timer.CancelDelay(self._highMemoryHandle)
      self._highMemoryHandle = nil
    end
    self:CheckIsLowMemoryState()
  end
  if self._inputMonitor then
    self._inputMonitor:OnGameFlowChangeEnter(gameFlowType)
  end
  if DFHD_LUA == 1 then
    self:CreateNavigationSelector()
  end
end

-- Original source @UIManager.lua, lines 563-569.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnLoadingBeforeChange]
UIManager.OnLoadingBeforeChange = function(self, gameFlowType)
  logwarning("#[ GFChange VS WorldCleanUp ]------------------------ self.stubLoadingUIRes:ClearAllResRefs 清空上次的LoadingStub【OnLoadingBeforeChange】", " gameFlowType:", __DebugOnly_GameFlowName(gameFlowType), "worldName:", UKismetSystemLibrary.GetObjectName(GetWorld()))
  self.stubLoadingUIRes:ClearAllResRefs()
end

-- Original source @UIManager.lua, lines 574-575.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnLoadingFrontend2Game]
UIManager.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @UIManager.lua, lines 577-580.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnLoadingGame2Frontend]
UIManager.OnLoadingGame2Frontend = function(self, gameFlowType)
  loginfo("#[ worldName gameflow check ]------------------------OnLoadingGame2Frontend IsInFrontEnd ExecuteConsoleCommand:", __DebugOnly_GameFlowName(gameFlowType))
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.EnableOptInGame 0", nil)
end

-- Original source @UIManager.lua, lines 582-607.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:Reset]
UIManager.Reset = function(self)
  logwarning("[ GameFlow Debug ] ******* Lua Clean All UI-------------when gameflow leave, clear all ins in layers")
  self:_ClearUIInsOfLayers()
  self:_ResetRuleOfLayers(ELayerRuleChangeReason.Superuser)
  self:_CloseFrameRootUI()
  self._idleSubUIHandles = {}
  SingleUIHandle.RemoveAllHandle()
  BatchUIHandle.RemoveAllHandle()
  ReplaceUIHandle.RemoveAllHandle()
  self:ClearUIResStub(true)
  self:SetStackBottomKeepMode(false, "UIManager:Reset")
  logwarning("[Low Memory Log - GameFlow Debug ] ******* Lua Clean All UI-------------when gameflow leave end, CheckIsLowMemoryState")
  if self._lowMemoryHandle then
    Timer.CancelDelay(self._lowMemoryHandle)
    self._lowMemoryHandle = nil
  end
  if self._highMemoryHandle then
    Timer.CancelDelay(self._highMemoryHandle)
    self._highMemoryHandle = nil
  end
end

-- Original source @UIManager.lua, lines 609-616.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:SetFlagEnableAndroidBack]
UIManager.SetFlagEnableAndroidBack = function(self, bEnableAndroidBack)
  self.bEnableAndroidBack = bEnableAndroidBack
  local layerController = self.mapLayer2Controller[EUILayer.Pop]
  if layerController then
    layerController:OnAndroidBackEnableChanged(bEnableAndroidBack)
  end
  self.Events.evtAndroidBackEnableChanged:Invoke(bEnableAndroidBack)
end

-- Original source @UIManager.lua, lines 619-693.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:_OnGlobalInputTypeChanged]
UIManager.OnGlobalInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  local visitedControllers = {}
  local visitedUI = setmetatable({}, weakmeta_key)
  local uiToNotify = {}

  local function is_visible(uiIns)
    if not uiIns or hasdestroy(uiIns) then
      return false
    end
    local inShow = true
    if uiIns.IsInShowState and uiIns.IsInShowBeginState then
      inShow = uiIns:IsInShowState() or uiIns:IsInShowBeginState()
    end
    if not inShow then
      return false
    end
    if UIUtil and UIUtil.CheckVisibilityIsVisible and uiIns.Visibility ~= nil and not UIUtil.CheckVisibilityIsVisible(uiIns.Visibility) then
      return false
    end
    return true
  end

  local function try_add_ui(uiIns)
    if is_visible(uiIns) and not visitedUI[uiIns] then
      visitedUI[uiIns] = true
      uiToNotify[#uiToNotify + 1] = uiIns
    end
  end

  for _, controller in pairs(self.mapLayer2Controller) do
    if controller and not visitedControllers[controller] then
      visitedControllers[controller] = true
      if controller._layerUIList then
        for _, uiIns in ipairs(controller._layerUIList) do
          try_add_ui(uiIns)
        end
      elseif controller._mapLayer2UIList then
        for _, layerUIList in pairs(controller._mapLayer2UIList) do
          if layerUIList then
            for _, uiIns in ipairs(layerUIList) do
              try_add_ui(uiIns)
            end
          end
        end
      end
    end
  end
  if self._mapWeakOwnerUI2Pack then
    for _, subPack in pairs(self._mapWeakOwnerUI2Pack) do
      if subPack and subPack._mapTokenId2SubUIIns then
        for _, subUIIns in pairs(subPack._mapTokenId2SubUIIns) do
          try_add_ui(subUIIns)
        end
      end
    end
  end
  for _, uiIns in ipairs(uiToNotify) do
    if uiIns.OnInputTypeChanged then
      uiIns:OnInputTypeChanged(inputType)
    end
  end
end

-- Original source @UIManager.lua, lines 695-700.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnPostManagerCleanUp]
UIManager.OnPostManagerCleanUp = function(self)
end

-- Original source @UIManager.lua, lines 702-710.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnForceCleanUpUI]
UIManager.OnForceCleanUpUI = function(self, uiInLayer)
  if uiInLayer and not hasdestroy(uiInLayer) then
    self:_OnLuaUIBaseViewClosed(uiInLayer)
    self:HandleBindHistory(false, uiInLayer, uiInLayer.UINavID)
  end
end

-- Original source @UIManager.lua, lines 712-759.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:Destroy].<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>
UIManager.Destroy = function(self)
  if not VersionUtil.IsShipping() then
    InputDebugHelper.UnbindDebugButtons(self)
  end
  if UDFMLocalizationManager then
    local gameInst = GetGameInstance()
    UDFMLocalizationManager.Get(gameInst).OnCultureChanged:Remove(self._OnCultureChanged, self)
  end
  if IsHD() and self._globalInputTypeChangedHandle then
    local UGPInputDelegates = import("GPInputDelegates")
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._globalInputTypeChangedHandle)
    self._globalInputTypeChangedHandle = nil
  end
  if self._lowMemoryHandle then
    Timer.CancelDelay(self._lowMemoryHandle)
    self._lowMemoryHandle = nil
  end
  if self._highMemoryHandle then
    Timer.CancelDelay(self._highMemoryHandle)
    self._highMemoryHandle = nil
  end
  self.bRePoolEnable = false
  self:_CloseFrameRootUI()
  self:ClearSubUIPack()
  self:_CloseLayerController()
  self:_InternalClearList()
  self:_ReleaseAllResStub()
  LuaTickController:Get():RemoveTick(self)
  if DFHD_LUA == 1 then
    UWidgetUtil.ToggleTabNavigation(true)
    UWidgetUtil.ToggleKeyNavigation(true)
    UWidgetUtil.ToggleAnalogNavigation(true)
  end
end

return UIManager
