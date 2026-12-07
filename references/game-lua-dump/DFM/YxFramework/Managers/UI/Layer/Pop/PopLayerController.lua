-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController
-- Debug sources: @PopLayerController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PopLayerController = {}

-- Original source @PopLayerController.lua, lines 27-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:Ctor]
PopLayerController.Ctor = function(self, layerType)
  self._buttonUpHandle = nil
  self._escBackActionHandle = nil
  self._curTopZOrder = 0
  self._popUIList = setmetatable({}, weakmeta_value)
  self._popModalUIList = setmetatable({}, weakmeta_value)
  self._bModalState = false
end

-- Original source @PopLayerController.lua, lines 36-62.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:Destroy]
PopLayerController.Destroy = function(self)
  if UISimulatorUtil.IsAndroidPlatfrom() or UISimulatorUtil.IsOpenHarmonyPlatfrom() then
    logwarning("[ Platform Input - 多平台 esc|androidback ] PopLayerController:Destroy() Remove Android Back ")
    if self._aBackActionHandle then
      local inputMonitor = Facade.UIManager:GetInputMonitor()
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._aBackActionHandle)
      self._aBackActionHandle = nil
    end
    if UISimulatorUtil.IsSimulatorEnable() and self._aTestBackActionHandle then
      local inputMonitor = Facade.UIManager:GetInputMonitor()
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._aTestBackActionHandle)
      self._aTestBackActionHandle = nil
    end
  end
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  if self._escBackActionHandle then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._escBackActionHandle)
    self._escBackActionHandle = nil
  end
end

-- Original source @PopLayerController.lua, lines 64-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:VerifyClosePopUIInOrder]
PopLayerController.VerifyClosePopUIInOrder = function(self)
  local curLength = #self._layerUIList
  local bResult = true
  for i = -curLength, -1 do
    local order = -i
    local lastLayerUI = self._layerUIList[order]
    if not hasdestroy(lastLayerUI) then
      logframe("[ GameFlow Debug ] ******* Lua Clean All UI-------------", self._cname, " VerifyClosePopUIInOrder", lastLayerUI._cname)
      if lastLayerUI:VerifyClose() then
        self:RemoveUI(lastLayerUI)
      else
        logwarning("[ GameFlow Debug ] ******* Lua Clean All UI-------------", self._cname, " VerifyClosePopUIInOrder but ui Cant AutoClose, 立刻中断", hasdestroy(lastLayerUI))
        bResult = false
        break
      end
    else
      logwarning("[ GameFlow Debug ] ******* Lua Clean All UI-------------", self._cname, " Reset but ui hasdestroy", hasdestroy(lastLayerUI))
    end
  end
  return bResult
end

-- Original source @PopLayerController.lua, lines 94-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:Reset]
PopLayerController.Reset = function(self)
  FeatureLayerControllerBase.Reset(self)
  self._popUIList = setmetatable({}, weakmeta_value)
  self._popModalUIList = setmetatable({}, weakmeta_value)
  self:OnPopUIListChanged(false)
end

-- Original source @PopLayerController.lua, lines 102-134.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:AddUI]
PopLayerController.AddUI = function(self, uiIns, ...)
  if uiIns == nil then
    return
  end
  local bModal = self:CheckIsModal(uiIns)
  trycall(Facade.UIManager.Events.evtPopUIBeforeChange.Invoke, Facade.UIManager.Events.evtPopUIBeforeChange, #self._layerUIList, bModal)
  table.insert(self._layerUIList, uiIns)
  if bModal then
    table.insert(self._popModalUIList, uiIns)
  else
    table.insert(self._popUIList, uiIns)
  end
  local zOrder = self:_CalcZOrder(bModal)
  self._curTopZOrder = zOrder >= self._curTopZOrder and zOrder or self._curTopZOrder
  if uiIns.InitExtraData then
    trycall(uiIns.InitExtraData, uiIns, ...)
  end
  if not uiIns:IsInViewport() then
    Facade.UIManager:AddToFrameRoot(uiIns, zOrder, self.layerType)
  else
    uiIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    uiIns:Show()
    Facade.UIManager:SetZOrderInFrameRoot(uiIns, zOrder, self.layerType)
    logframe("[ PopLayerController ] ==================  已经创建过的", uiIns.UINavID, zOrder)
  end
  self:ReCalcUIListZOrder()
  self:OnPopUIListChanged(true)
  return uiIns
end

-- Original source @PopLayerController.lua, lines 136-144.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:_RemovePopUIFromList]
PopLayerController.RemovePopUIFromList = function(self, uiIns)
  table.removebyvalue(self._layerUIList, uiIns)
  local bModal = self:CheckIsModal(uiIns)
  if bModal then
    table.removebyvalue(self._popModalUIList, uiIns)
  else
    table.removebyvalue(self._popUIList, uiIns)
  end
end

-- Original source @PopLayerController.lua, lines 146-154.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:RemoveUI]
PopLayerController.RemoveUI = function(self, uiIns)
  if uiIns == nil then
    return
  end
  logframe("[LayerControll Debug] OnPopUIClosed 当前PopUI被外部关闭", uiIns)
  self:_RemovePopUIFromList(uiIns)
  self:CloseOrRecycle(uiIns)
  self:OnPopUIListChanged(false)
end

-- Original source @PopLayerController.lua, lines 157-169.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:CloseOrRecycle]
PopLayerController.CloseOrRecycle = function(self, uiIns)
  local bModal = self:CheckIsModal(uiIns)
  trycall(Facade.UIManager.Events.evtPopUIBeforeChange.Invoke, Facade.UIManager.Events.evtPopUIBeforeChange, #self._layerUIList, bModal)
  if not hasdestroy(uiIns) and uiIns:VerifyClose() then
    local bModal = self:CheckIsModal(uiIns)
    local bAnimMuted = bModal == true and BOOL_MUTE_HIDE_ANIM or false
    local uiIns, bRecycle = Facade.UIManager:CloseUIObjectByIns(uiIns, bAnimMuted)
  end
end

-- Original source @PopLayerController.lua, lines 171-206.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:InternalRemoveUI]
PopLayerController.InternalRemoveUI = function(self, uiIns)
  local clearRet = table.arrcontainsclear(self._layerUIList, uiIns)
  if clearRet and next(clearRet) and not VersionUtil.IsShipping() then
    for idx, vIdx in ipairs(clearRet) do
      loginfo("InternalRemoveUI self._layerUIList 清理意外关闭导致的无效记录", uiIns, uiIns._cname, uiIns.UITokenID, vIdx)
    end
  end
  local bModal = self:CheckIsModal(uiIns)
  if bModal then
    local clearRet = table.arrcontainsclear(self._popModalUIList, uiIns)
    if clearRet and next(clearRet) and not VersionUtil.IsShipping() then
      for idx, vIdx in ipairs(clearRet) do
        loginfo("InternalRemoveUI self._popModalUIList 清理意外关闭导致的无效记录", uiIns, uiIns._cname, uiIns.UITokenID, vIdx)
      end
    end
  else
    local clearRet = table.arrcontainsclear(self._popUIList, uiIns)
    if clearRet and next(clearRet) and not VersionUtil.IsShipping() then
      for idx, vIdx in ipairs(clearRet) do
        loginfo("InternalRemoveUI self._popModalUIList 清理意外关闭导致的无效记录", uiIns, uiIns._cname, uiIns.UITokenID, vIdx)
      end
    end
  end
  self._curTopZOrder = self:_CalcZOrder(bModal)
end

-- Original source @PopLayerController.lua, lines 208-217.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:_CalcZOrder]
PopLayerController.CalcZOrder = function(self, bModal)
  local zOrder = 0
  if bModal then
    local aboveLength = #self._popModalUIList + #self._popUIList
    zOrder = UILayer2ZOrder[self.layerType] + aboveLength * FACTOR_ZORDER_BASE + MODAL_ZORDER_BASE
  else
    zOrder = UILayer2ZOrder[self.layerType] + #self._popUIList * FACTOR_ZORDER_BASE
  end
  return zOrder
end

-- Original source @PopLayerController.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:GetTopZOrder]
PopLayerController.GetTopZOrder = function(self)
  return self._curTopZOrder
end

-- Original source @PopLayerController.lua, lines 226-245.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:OnPopUIListChanged]
PopLayerController.OnPopUIListChanged = function(self, bAdd)
  local curListLength = #self._layerUIList
  local curLastPopView, curPopLength = self:TryGetLastPopUI()
  local curLastPopIdx = curLastPopView and 0 < curPopLength and curPopLength or 0
  local curLastPopUINavID = curLastPopView and 0 < curPopLength and curLastPopView.UINavID or 0
  logframe("[LayerControll Debug] OnPopUIListChanged curListLength", curListLength, "curLastPopIdx", curLastPopIdx, "curLastPopView", curLastPopView)
  self:DumpPopUIList()
  self:RefreshModalCondition()
  self:UpdateControllerModalState()
  self:InternalInvokePopUIChanged(curListLength, curLastPopIdx, curLastPopUINavID, bAdd)
end

-- Original source @PopLayerController.lua, lines 247-255.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:RefreshModalCondition]
PopLayerController.RefreshModalCondition = function(self)
  if UISimulatorUtil.IsAndroidPlatfrom() or UISimulatorUtil.IsOpenHarmonyPlatfrom() then
    self:_RefreshAndroidBackCondition()
  else
    if DFHD_LUA == 1 then
      self:_RefreshEscCondition()
    else
    end
  end
  self:_RefreshWantInputModeCondition()
end

-- Original source @PopLayerController.lua, lines 257-283.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:UpdateControllerModalState]
PopLayerController.UpdateControllerModalState = function(self)
  local curLastPopView, curPopLength = self:TryGetLastPopUI()
  if 0 < curPopLength then
    local lastPopUIIns = self._layerUIList[curPopLength]
    self._bModalState = self:CheckIsModal(lastPopUIIns)
    loginfo("[LayerControll Debug] OnPopUIListChanged 当前PopManager State bModal:", self._bModalState)
    if self._buttonUpHandle == nil then
      self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
    end
    Facade.UIManager:TryPostLoadLinkedSubStage_PopUI(lastPopUIIns)
    if self:_CheckIsNotAnySubStageInList() then
      Facade.UIManager:BackToLastSubStage()
    end
  else
    self._bModalState = false
    loginfo("[LayerControll Debug] OnPopUIListChanged 当前PopManager State bModal:", self._bModalState)
    if self._buttonUpHandle and isvalid(self._buttonUpHandle) then
      UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
      self._buttonUpHandle = nil
    end
    Facade.UIManager:BackToLastSubStage()
  end
end

-- Original source @PopLayerController.lua, lines 285-309.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:_CheckIsNotAnySubStageInList]
PopLayerController.CheckIsNotAnySubStageInList = function(self)
  local popUIList = self._layerUIList
  local idx = #popUIList
  if not (0 < idx) then
    loginfo("[LayerControll Debug] _CheckIsNotAnySubStageInList Not Any LinkSubStage not idx > 0 BackToLastSubStage")
    return true
  end
  local curPopView
  for i = -#popUIList, -1 do
    local order = -i
    curPopView = popUIList[order]
    local uiNavID = curPopView.UINavID
    local uiSettings = UITable[uiNavID]
    local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
    if linkSubStage ~= ESubStage.None and linkSubStage ~= nil then
      loginfo("[LayerControll Debug] _CheckIsNotAnySubStageInList Exist Any LinkSubStage = ", linkSubStage, ", curPopView = ", curPopView)
      return false
    end
  end
  loginfo("[LayerControll Debug] _CheckIsNotAnySubStageInList Not Any LinkSubStage BackToLastSubStage")
  return true
end

-- Original source @PopLayerController.lua, lines 311-326.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:InternalInvokePopUIChanged]
PopLayerController.InternalInvokePopUIChanged = function(self, curListLength, curLastPopIdx, curLastPopUINavID, bAdd)
  if 0 < curListLength then
    loginfo("[EVT LayerControll Debug] OnPopUIListChanged evtPopUIChanged.Invoke !!! curLastPopIdx", curLastPopIdx, " self._bModalState ", self._bModalState, " curListLength", curListLength)
  else
    logwarning("[EVT LayerControll Debug] OnPopUIListChanged evtPopUIChanged.Invoke !!! 当前PopUI全空 curLastPopIdx", curLastPopIdx, " self._bModalState ", self._bModalState, " curListLength", curListLength)
  end
  if curListLength ~= curLastPopIdx then
    logwarning("[EVT LayerControll Debug] OnPopUIListChanged 当前列表存在不受Controller管理的隐藏PopUI, 可能导致显示问题")
  end
  trycall(Facade.UIManager.Events.evtPopUIChanged.Invoke, Facade.UIManager.Events.evtPopUIChanged, curLastPopIdx, self._bModalState, bAdd)
  if curLastPopUINavID and curLastPopUINavID ~= 0 then
    self._lastViewId = curLastPopUINavID
  else
    self._lastViewId = nil
  end
end

-- Original source @PopLayerController.lua, lines 332-353.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:ReCalcUIListZOrder]
PopLayerController.ReCalcUIListZOrder = function(self)
  for idx, uiIns in ipairs(self._popUIList) do
    local zOrder = UILayer2ZOrder[self.layerType] + idx * FACTOR_ZORDER_BASE
    if not hasdestroy(uiIns) then
      logframe("[LayerControll Debug] ReCalcUIListZOrder", self._cname, " SetZOrderInFrameRoot", uiIns._cname)
      Facade.UIManager:SetZOrderInFrameRoot(uiIns, zOrder, self.layerType)
    else
      logwarning("[LayerControll Debug] ReCalcUIListZOrder", self._cname, " SetZOrderInFrameRoot but ui hasdestroy", hasdestroy(uiIns))
    end
  end
  for idx, uiIns in ipairs(self._popModalUIList) do
    local aboveLength = idx + #self._popUIList
    local zOrder = UILayer2ZOrder[self.layerType] + aboveLength * FACTOR_ZORDER_BASE + MODAL_ZORDER_BASE
    if not hasdestroy(uiIns) then
      logframe("[LayerControll Debug] ReCalcUIListZOrder Modal", self._cname, " SetZOrderInFrameRoot", uiIns._cname)
      Facade.UIManager:SetZOrderInFrameRoot(uiIns, zOrder, self.layerType)
    else
      logwarning("[LayerControll Debug] ReCalcUIListZOrder Modal", self._cname, " SetZOrderInFrameRoot but ui hasdestroy", hasdestroy(uiIns))
    end
  end
end

-- Original source @PopLayerController.lua, lines 356-372.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:SetUIToLastPos]
PopLayerController.SetUIToLastPos = function(self, uiIns)
  if uiIns == nil then
    return
  end
  table.removebyvalue(self._popModalUIList, uiIns)
  table.removebyvalue(self._popUIList, uiIns)
  local bModal = self:CheckIsModal(uiIns)
  if bModal then
    table.insert(self._popModalUIList, uiIns)
  else
    table.insert(self._popUIList, uiIns)
  end
  self:ReCalcUIListZOrder()
  self:OnPopUIListChanged(true)
end

-- Original source @PopLayerController.lua, lines 377-379.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:GetIsModalState]
PopLayerController.GetIsModalState = function(self)
  return self._bModalState
end

-- Original source @PopLayerController.lua, lines 381-405.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:GetPopUISettingsSafely]
PopLayerController.GetPopUISettingsSafely = function(self, uiIns, uiNavId)
  local uiSettings
  if uiIns and uiIns.GetUISettings then
    local uiSettingsRunning = uiIns:GetUISettings()
    if uiSettingsRunning then
      uiSettings = uiSettingsRunning
      if not VersionUtil.EnablePerformanceMode() and IsInEditor() then
        local uiSettingsStatic = UITable[uiNavId]
        local bModal = setdefault(uiSettingsRunning.IsModal, false)
        if uiSettingsStatic.IsModal ~= bModal then
          logwarning("[LayerControll Debug - OverrideUISettings] GetPopUISettingsSafely uiSettings = uiIns:GetUISettings() Override RuntimeValue bModal, uiSettingsStatic.IsModal", uiNavId, bModal, uiSettingsStatic.IsModal)
        end
      end
    end
  end
  if uiSettings == nil and uiNavId then
    uiSettings = UITable[uiNavId]
    local bModal = setdefault(uiSettings.IsModal, false)
    logwarning("[LayerControll Debug - OverrideUISettings] GetPopUISettingsSafely uiSettings = UITable[uiNavId] 读取默认值 uiSettingsStatic.IsModal", uiNavId, bModal)
  end
  return uiSettings
end

-- Original source @PopLayerController.lua, lines 407-422.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:CheckIsModal]
PopLayerController.CheckIsModal = function(self, uiIns)
  if uiIns then
    local uiNavId = uiIns.UINavID
    local uiSettings = self:GetPopUISettingsSafely(uiIns, uiNavId)
    if uiSettings then
      local bModal = setdefault(uiSettings.IsModal, false)
      return bModal
    else
      logerror("[LayerControll Debug] CheckIsModal", uiNavId, " uiSettings is nil", uiIns._cname, uiIns.UITokenID)
      return false
    end
  else
    logerror("[LayerControll Debug] CheckIsModal uiIns is nil")
    return false
  end
end

-- Original source @PopLayerController.lua, lines 426-428.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:IsPopUIAvaliable]
PopLayerController.IsPopUIAvaliable = function(self, uiIns)
  return not hasdestroy(uiIns) and uiIns:IsVisible() and not uiIns:IsInHideBeginState()
end

-- Original source @PopLayerController.lua, lines 430-449.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:TryGetLastPopUI]
PopLayerController.TryGetLastPopUI = function(self)
  local curPopView
  local idx = #self._layerUIList
  while 0 < idx and curPopView == nil do
    local lastPopView = self._layerUIList[idx]
    if self:IsPopUIAvaliable(lastPopView) then
      curPopView = lastPopView
    else
      if hasdestroy(lastPopView) then
        self:_RemovePopUIFromList(lastPopView)
        self:OnPopUIListChanged(false)
      else
      end
    end
    idx = idx - 1
  end
  return curPopView, idx + 1
end

-- Original source @PopLayerController.lua, lines 451-486.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:TryGetLastPopUIModal]
PopLayerController.TryGetLastPopUIModal = function(self, bNeedModal, bNeedNavBack)
  local curPopView
  local idx = #self._layerUIList
  while 0 < idx and curPopView == nil do
    local lastPopView = self._layerUIList[idx]
    local bAvaliable = self:IsPopUIAvaliable(lastPopView)
    local bFitCondition = bAvaliable
    if bFitCondition and bNeedModal and bFitCondition then
      bFitCondition = self:CheckIsModal(lastPopView)
    end
    if bFitCondition and bNeedNavBack and bFitCondition then
      bFitCondition = lastPopView.OnNavBack
    end
    if bFitCondition then
      curPopView = lastPopView
    elseif not bAvaliable then
      if hasdestroy(lastPopView) then
        self:_RemovePopUIFromList(lastPopView)
        self:OnPopUIListChanged(false)
        logframe("[LayerControll Debug] TryGetLastPopUIModal 这个PopUI已经被关闭，移除掉，继续往下找", lastPopView)
      else
        logframe("[LayerControll Debug] TryGetLastPopUIModal 这个PopUI已经不可见了，跳过，继续往下找", UITable[lastPopView.UINavID].BPPath)
      end
    end
    idx = idx - 1
  end
  return curPopView, idx + 1
end

-- Original source @PopLayerController.lua, lines 512-544.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:_RefreshEscCondition]
PopLayerController.RefreshEscCondition = function(self)
  if not DFHD_LUA == 1 then
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self:TryGetLastPopUIModal(true) then
    if self._escBackActionHandle == nil then
      self._escBackActionHandle = inputMonitor:AddDisplayActionBinding("Back", EInputEvent.IE_Pressed, self._OnHandleHDBackAction, self, EDisplayInputActionPriority.UI_Pop)
      inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Pop, true)
    end
  elseif self._escBackActionHandle then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._escBackActionHandle)
    self._escBackActionHandle = nil
    inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Pop, false)
  end
end

-- Original source @PopLayerController.lua, lines 546-588.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:_RefreshAndroidBackCondition]
PopLayerController.RefreshAndroidBackCondition = function(self)
  loginfo("[ Platform Input - 多平台 esc|androidback ] _RefreshAndroidBackCondition")
  if not UISimulatorUtil.IsAndroidPlatfrom() and not UISimulatorUtil.IsOpenHarmonyPlatfrom() then
    return
  end
  if Facade.UIManager.bEnableAndroidBack and self:TryGetLastPopUIModal(true) then
    if self._aBackActionHandle == nil then
      local inputMonitor = Facade.UIManager:GetInputMonitor()
      self._aBackActionHandle = inputMonitor:AddDisplayActionBinding("Android_Back", EInputEvent.IE_Pressed, self.OnAndroidBackBtnClick, self, EDisplayInputActionPriority.UI_Pop)
      inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Pop, true)
    end
    if UISimulatorUtil.IsSimulatorEnable() and self._aTestBackActionHandle == nil then
      local inputMonitor = Facade.UIManager:GetInputMonitor()
      self._aTestBackActionHandle = inputMonitor:AddDisplayActionBinding("A_Back", EInputEvent.IE_Pressed, self.OnAndroidBackBtnClick, self, EDisplayInputActionPriority.UI_Pop)
      inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Pop, true)
    end
  else
    if self._aBackActionHandle then
      local inputMonitor = Facade.UIManager:GetInputMonitor()
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._aBackActionHandle)
      self._aBackActionHandle = nil
      inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Pop, false)
    end
    if UISimulatorUtil.IsSimulatorEnable() and self._aTestBackActionHandle then
      local inputMonitor = Facade.UIManager:GetInputMonitor()
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._aTestBackActionHandle)
      self._aTestBackActionHandle = nil
      inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Pop, false)
    end
  end
end

-- Original source @PopLayerController.lua, lines 590-604.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:_RefreshWantInputModeCondition]
PopLayerController.RefreshWantInputModeCondition = function(self)
  if DFHD_LUA == 1 then
    local curPopView = self:TryGetLastPopUIModal(true)
    if curPopView then
      local uiNavId = curPopView.UINavID
      if uiNavId and UITable[uiNavId] and UITable[uiNavId].IsForceGameAndUI == true then
        UGPInputHelper.WantInputMode_ForceUIOnly(GetGameInstance(), "PopLayerController", false, false)
      else
        UGPInputHelper.WantInputMode_ForceUIOnly(GetGameInstance(), "PopLayerController", true, false)
      end
    else
      UGPInputHelper.WantInputMode_ForceUIOnly(GetGameInstance(), "PopLayerController", false, false)
    end
  end
end

-- Original source @PopLayerController.lua, lines 606-633.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:InternalProcessAutoBack]
PopLayerController.InternalProcessAutoBack = function(self, bNeedModal)
  bNeedModal = setdefault(bNeedModal, true)
  local curPopView = self:TryGetLastPopUIModal(bNeedModal)
  if curPopView == nil then
    logframe("[LayerControll Debug] OnAndroidBackBtnClick 当前没有能关闭的PopUI")
    return
  end
  local bRemoved = false
  if curPopView.OnNavBack then
    bRemoved = curPopView:OnNavBack()
    if IsInEditor() then
      local uiNavId = curPopView.UINavID
      local uiSettings = self:GetPopUISettingsSafely(curPopView, uiNavId)
      if bRemoved and uiSettings and not uiSettings.IsModal then
        logwarning("[ Platform Input - 多平台 esc|androidback ] 请为重写了OnNavBack的Pop弹窗的UITable配置 添加 IsModal = true", curPopView._cname)
      end
    end
    if bRemoved then
      logwarning("[ Platform Input - 多平台 esc|androidback ] 当前弹窗被 esc|androidback 关闭", curPopView._cname)
    end
  end
  if not bRemoved then
    self:RemoveUI(curPopView)
  end
end

-- Original source @PopLayerController.lua, lines 635-638.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:OnAndroidBackBtnClick]
PopLayerController.OnAndroidBackBtnClick = function(self)
  loginfo("[ Platform Input - 多平台 esc|androidback ] OnAndroidBackBtnClick")
  self:CloseLastPopUI()
end

-- Original source @PopLayerController.lua, lines 640-643.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:_OnHandleHDBackAction]
PopLayerController.OnHandleHDBackAction = function(self)
  loginfo("[ Platform Input - 多平台 esc|androidback ] _OnHandleHDBackAction")
  self:CloseLastPopUI()
end

-- Original source @PopLayerController.lua, lines 645-647.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:OnAndroidBackEnableChanged]
PopLayerController.OnAndroidBackEnableChanged = function(self, bEnable)
  self:_RefreshAndroidBackCondition()
end

-- Original source @PopLayerController.lua, lines 649-655.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:CloseLastPopUI]
PopLayerController.CloseLastPopUI = function(self, bNeedModal)
  bNeedModal = setdefault(bNeedModal, true)
  loginfo("[ Platform Input - 多平台 esc|androidback ] CloseLastPopUI")
  self:InternalProcessAutoBack(bNeedModal)
  self:_RefreshAndroidBackCondition()
end

-- Original source @PopLayerController.lua, lines 661-663.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:OnUIInsVisibilityChangedSilently]
PopLayerController.OnUIInsVisibilityChangedSilently = function(self)
  self:RefreshModalCondition()
end

-- Original source @PopLayerController.lua, lines 668-686.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:DumpPopUIList]
PopLayerController.DumpPopUIList = function(self)
  if not VersionUtil.EnablePerformanceMode() then
    if #self._layerUIList > 0 then
      for k, v in ipairs(self._layerUIList) do
        local uiNavId = v.UINavID
        local uiSettings = self:GetPopUISettingsSafely(v, uiNavId)
        if v.UINavID and uiSettings then
          local bModal = setdefault(uiSettings.IsModal, false)
          loginfo("[LayerControll Debug] OnPopUIListChanged 当前Pop UI列表 BPPath", k, v, UITable[v.UINavID].BPPath, " IsModal:", bModal)
        else
          loginfo("[LayerControll Debug] OnPopUIListChanged 当前Pop UI列表 v._cname", k, v, v._cname)
        end
      end
    else
      loginfo("[LayerControll Debug] OnPopUIListChanged 当前Pop UI列表 为空")
    end
  end
end

-- Original source @PopLayerController.lua, lines 689-708.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:TryGetLastPopUIFilterNavIds]
PopLayerController.TryGetLastPopUIFilterNavIds = function(self, navIds)
  local curPopView
  local idx = #self._layerUIList
  while 0 < idx and curPopView == nil do
    local lastPopView = self._layerUIList[idx]
    if self:IsPopUIAvaliable(lastPopView) and not table.contains(navIds, lastPopView.UINavID) then
      curPopView = lastPopView
    else
      if hasdestroy(lastPopView) then
        self:_RemovePopUIFromList(lastPopView)
        self:OnPopUIListChanged(false)
      else
      end
    end
    idx = idx - 1
  end
  return curPopView, idx + 1
end

-- Original source @PopLayerController.lua, lines 711-720.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:IsPopUIExist]
PopLayerController.IsPopUIExist = function(self)
  if self._layerUIList then
    for k, v in pairs(self._layerUIList) do
      if not hasdestroy(v) then
        return true
      end
    end
  end
  return false
end

-- Original source @PopLayerController.lua, lines 726-759.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Pop.PopLayerController][string:TryGetUIInsByNavID]
PopLayerController.TryGetUIInsByNavID = function(self, uiNavId, bIncludeHide)
  bIncludeHide = setdefault(bIncludeHide, false)
  local uiSettings = UITable[uiNavId]
  assertlog(uiSettings, "fail to find uisettings by uiNavId")
  local weakIns
  local bFindHideIns = false
  if self._layerUIList then
    for i = -#self._layerUIList, -1 do
      local order = -i
      local uiIns = self._layerUIList[order]
      if uiIns and not hasdestroy(uiIns) and uiIns.UINavID == uiNavId then
        local bIsShowing = uiIns:IsInShowState() or uiIns:IsInShowBeginState()
        if bIncludeHide or bIsShowing then
          weakIns = makeweak(uiIns)
          if bIncludeHide and not bIsShowing then
            bFindHideIns = true
          end
          break
        end
      end
    end
  end
  local sScope = bIncludeHide and "(含隐藏)" or "(仅可见)"
  if weakIns then
    local sState = bFindHideIns and "隐藏态" or "显示态"
    local uiIns = getfromweak(weakIns)
    logwarning("TryGetUIInsByNavID " .. sScope .. " [成功]找到 Pop _layerUIList 内" .. sState .. "的PopUI", uiIns, uiIns._cname, uiIns.UITokenID)
  else
    logwarning("TryGetUIInsByNavID " .. sScope .. " [失败]未找到 Pop _layerUIList 内的PopUI")
  end
  return weakIns
end

return PopLayerController
