-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController
-- Debug sources: @StackLayerController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StackLayerController = {}

-- Original source @StackLayerController.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:TryGetUIInsByNavID].<upvalue:logw>
StackLayerController.TryGetUIInsByNavID = function(...)
  logwarning("[ UIManager ui复用打点 ] ", ...)
end

-- Original source @StackLayerController.lua, lines 32-43.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:Ctor]
StackLayerController.Ctor = function(self, layerType)
  self._mapNavID2UIIns = setmetatable({}, weakmeta_value)
  self._layerUIList = {}
  self._mapGameFlow2BlackBox = {}
  self._mapPlaneKey2BlackBox = {}
  self._waitingQueue = {}
  self._workingState = EStackWorkState.Idle
end

-- Original source @StackLayerController.lua, lines 45-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:Reset]
StackLayerController.Reset = function(self)
  self._mapPlaneKey2BlackBox = {}
  self:SaveBlackBoxForPlane(Facade.GameFlowManager:GetCurrentGameFlow())
  FeatureLayerControllerBase.Reset(self)
  self:_OnStackUIListChanged(self._lastViewId, EStackAction.Pop, self._lastViewId)
end

-- Original source @StackLayerController.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:Destroy]
StackLayerController.Destroy = function(self)
  self._mapGameFlow2BlackBox = {}
  self._mapPlaneKey2BlackBox = {}
end

-- Original source @StackLayerController.lua, lines 61-66.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_CalcZOrder]
StackLayerController.CalcZOrder = function(self, targetIndex)
  local lastUIIndex = self:_ListOperation_GetLength()
  targetIndex = setdefault(targetIndex, lastUIIndex)
  local zOrder = UILayer2ZOrder[EUILayer.Stack] + targetIndex
  return zOrder
end

-- Original source @StackLayerController.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:GetTopZOrder]
StackLayerController.GetTopZOrder = function(self)
  return self:_CalcZOrder()
end

-- Original source @StackLayerController.lua, lines 75-78.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_Get]
StackLayerController.ListOperation_Get = function(self, curOperaIdx)
  local uiIns = self._layerUIList[curOperaIdx]
  return uiIns
end

-- Original source @StackLayerController.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_GetLength]
StackLayerController.ListOperation_GetLength = function(self)
  return #self._layerUIList or 0
end

-- Original source @StackLayerController.lua, lines 85-95.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_Add]
StackLayerController.ListOperation_Add = function(self, zOrder, curOperaIdx, uiIns, ...)
  if uiIns.InitExtraData then
    trycall(uiIns.InitExtraData, uiIns, ...)
    if not BOOL_MUTE_IDX_EXTRA_DATA then
      trycall(uiIns.CacheExtraDataByIdx, uiIns, curOperaIdx, ...)
    end
  end
  self._layerUIList[curOperaIdx] = uiIns
  self._mapNavID2UIIns[uiIns.UINavID] = uiIns
end

-- Original source @StackLayerController.lua, lines 98-109.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_Remove]
StackLayerController.ListOperation_Remove = function(self, curView, curOperaIdx)
  self._layerUIList[curOperaIdx] = nil
  if not BOOL_MUTE_IDX_EXTRA_DATA and curView.InitExtraData then
    trycall(curView.TryClearExtraDataByIdx, curView, curOperaIdx)
  end
end

-- Original source @StackLayerController.lua, lines 111-137.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_RemoveUIIns]
StackLayerController.ListOperation_RemoveUIIns = function(self, uiIns, bMapRemoveRef, bRemoveAll)
  bMapRemoveRef = setdefault(bMapRemoveRef, false)
  bRemoveAll = setdefault(bRemoveAll, true)
  if uiIns and uiIns.UINavID and self._mapNavID2UIIns[uiIns.UINavID] then
    if bMapRemoveRef then
      self._mapNavID2UIIns[uiIns.UINavID] = nil
      if not VersionUtil.IsShipping() then
        loginfo("_ListOperation_RemoveUIIns self._mapNavID2UIIns Mute 清理唯一映射 删除", uiIns, uiIns._cname, uiIns.UITokenID)
      end
    end
    local clearRet = table.removebyvalueret(self._layerUIList, uiIns, bRemoveAll)
    if clearRet and next(clearRet) and not VersionUtil.IsShipping() then
      for idx, vIdx in ipairs(clearRet) do
        loginfo("_ListOperation_RemoveUIIns self._layerUIList Mute 清理同一个UIIns在栈内的记录", uiIns, uiIns._cname, uiIns.UITokenID, vIdx)
      end
    end
  end
end

-- Original source @StackLayerController.lua, lines 139-150.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_Revert]
StackLayerController.ListOperation_Revert = function(self, pushView, curOperaIdx)
  if not BOOL_MUTE_IDX_EXTRA_DATA and pushView.InitExtraData then
    local status, cacheInfo = trycall(pushView.TryGetRestoreCacheInfoByIdx, pushView, curOperaIdx)
    if status and cacheInfo and type(cacheInfo) == GlobalStr.TABLE then
      cacheInfo.params = cacheInfo.params or {}
      local paramLength = cacheInfo.params.n or table.maxn(cacheInfo.params)
      trycall(pushView.InitExtraData, pushView, unpack(cacheInfo.params, 1, paramLength))
    end
  end
end

-- Original source @StackLayerController.lua, lines 151-154.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_OrderFindKey]
StackLayerController.ListOperation_OrderFindKey = function(self, findView)
  local nearIdx = table.orderfindkey(self._layerUIList, findView, false)
  return nearIdx
end

-- Original source @StackLayerController.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_Iterator]
StackLayerController.ListOperation_Iterator = function(self, processFunc)
  for k, stackUI in ipairs(self._layerUIList) do
    if processFunc then
      processFunc(k, stackUI)
    end
  end
end

-- Original source @StackLayerController.lua, lines 164-165.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_ListOperation_Switch]
StackLayerController.ListOperation_Switch = function(self, operaView, bSwitch)
end

-- Original source @StackLayerController.lua, lines 170-225.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:PushUI]
StackLayerController.PushUI = function(self, uiIns, ...)
  if self._workingState == EStackWorkState.Idle then
    self._workingState = EStackWorkState.Working
    Facade.UIManager.Events.evtStackUIBeforeChange:Invoke(uiIns.UINavID)
    local lastUIIndex = self:_ListOperation_GetLength()
    local lastPanel
    local zOrder = self:_CalcZOrder()
    if 0 < lastUIIndex then
      lastPanel = self:_ListOperation_Get(lastUIIndex)
      StackAnimHelper.OnPushStackUI(uiIns, lastPanel)
      if lastPanel ~= uiIns and not hasdestroy(lastPanel) then
        self:TransitionOperation(uiIns, lastPanel)
        lastPanel:Hide(true, BOOL_MUTE_HIDE_ANIM)
        self:_ListOperation_Switch(lastPanel, false)
      end
      self._lastViewId = lastPanel.UINavID
    else
      self:TransitionOperationEnterOnly(uiIns)
    end
    Facade.UIManager.Events.evtStackUIBeforeChangePhase2:Invoke(uiIns.UINavID)
    local curOperaIdx = self:_ListOperation_GetLength() + 1
    self:_ListOperation_Add(zOrder, curOperaIdx, uiIns, ...)
    if not uiIns:IsInViewport() then
      Facade.UIManager:AddToFrameRoot(uiIns, zOrder, self.layerType)
    else
      uiIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      uiIns:Show()
      Facade.UIManager:SetZOrderInFrameRoot(uiIns, zOrder, self.layerType)
      logw("[ StackLayerController ] ==================  已经创建过的", uiIns.UINavID, zOrder)
    end
    self:_OnStackUIListChanged(uiIns.UINavID, EStackAction.Push, self._lastViewId)
    self._workingState = EStackWorkState.Idle
    self:CheckWaitingQueue()
    return uiIns
  else
    table.insert(self._waitingQueue, {
      EStackAction.Push,
      {
        uiIns,
        ...
      }
    })
  end
end

-- Original source @StackLayerController.lua, lines 227-252.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:TransitionOperation]
StackLayerController.TransitionOperation = function(self, uiIns, lastPanel)
  if uiIns == nil then
    Facade.UIManager:RollbackTransition()
    return
  end
  self._weakNextUIIns = makeweak(uiIns)
  local uiSettings = UITable[uiIns.UINavID]
  local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
  if linkSubStage == nil then
    local bEnable = UIConfigUtil.CheckConfigInfoEnable(uiIns.UINavID)
    if bEnable then
      local minTransitionTime, aniSpeedScale = UIConfigUtil.GetTransitionConfigInfos(uiIns.UINavID)
      Facade.UIManager:CommitTransition(true, aniSpeedScale, nil, ETransitionChangeReason.AnimPlaying)
      if lastPanel and uiIns ~= lastPanel then
        loginfo("[ 转场 Debug ]---------AddHideCallBack 转场开始并监听转场结束时机为——上一个界面HideAni结束, flowOut", lastPanel._cname)
        lastPanel:AddHideCallBack(self._OnStackUIChangeAnimEnd_Between, self, lastPanel)
      else
        loginfo("[ 转场 Debug ]---------没有上一个UI 转场开始, 直接进入下一个UI")
        self:_OnStackUIChangeAnimEnd_Between(lastPanel)
      end
    end
  end
end

-- Original source @StackLayerController.lua, lines 254-276.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:TransitionOperationEnterOnly]
StackLayerController.TransitionOperationEnterOnly = function(self, uiIns)
end

-- Original source @StackLayerController.lua, lines 278-300.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:TransitionOperationLeaveOnly]
StackLayerController.TransitionOperationLeaveOnly = function(self, lastPanel)
  if lastPanel == nil then
    Facade.UIManager:RollbackTransition()
    return
  end
  local uiSettings = UITable[lastPanel.UINavID]
  local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
  if linkSubStage == nil then
    local bEnable = UIConfigUtil.CheckConfigInfoEnable(lastPanel.UINavID)
    if bEnable then
      local minTransitionTime, aniSpeedScale = UIConfigUtil.GetTransitionConfigInfos(lastPanel.UINavID)
      Facade.UIManager:CommitTransition(true, aniSpeedScale, nil, ETransitionChangeReason.AnimPlaying)
      if lastPanel and lastPanel:IsInShowState() then
        loginfo("[ 转场 Debug Single Owner ]---------AddHideCallBack 转场开始并监听转场结束时机为——上一个界面HideAni结束, flowOut", lastPanel._cname)
        lastPanel:AddHideCallBack(self._OnStackUIChangeAnimEnd_Single, self, lastPanel)
      else
        loginfo("[ 转场 Debug Single Timer ]---------没有下一个UI/上一个UI已经不显示, 使用Timer转场开始")
        self:TransitionOperationSingleTimer()
      end
    end
  end
end

-- Original source @StackLayerController.lua, lines 302-320.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_OnStackUIChangeAnimEnd_Single]
StackLayerController.OnStackUIChangeAnimEnd_Single = function(self, operaPanel)
  if operaPanel == nil then
    Facade.UIManager:RollbackTransition()
    return
  end
  loginfo("[ 转场 Debug Single Owner]---------CommitTransition 转场离开, 当前转场结束", operaPanel._cname)
  local uiSettings = UITable[operaPanel.UINavID]
  local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
  if linkSubStage == nil then
    local bEnable = UIConfigUtil.CheckConfigInfoEnable(operaPanel.UINavID)
    if bEnable then
      local minTransitionTime, aniSpeedScale = UIConfigUtil.GetTransitionConfigInfos(operaPanel.UINavID)
      Facade.UIManager:CommitTransition(false, aniSpeedScale, nil, ETransitionChangeReason.AnimPlaying)
      operaPanel:RemoveHideCallBack(self._OnStackUIChangeAnimEnd_Single, self)
      operaPanel:RemoveShowCallBack(self._OnStackUIChangeAnimEnd_Single, self)
    end
  end
end

-- Original source @StackLayerController.lua, lines 322-336.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:TransitionOperationSingleTimer]
StackLayerController.TransitionOperationSingleTimer = function(self)
  Facade.UIManager:DisableInput(EInputChangeReason.AnimPlaying)
  Facade.UIManager:CommitTransition(true, nil, nil, ETransitionChangeReason.AnimPlaying)
  if self._singleTimerHandle then
    Timer.CancelDelay(self._singleTimerHandle)
    self._singleTimerHandle = nil
  end
  self._singleTimerHandle = Timer.DelayCall(0.2, function(self)
    loginfo("[ 转场 Debug Single Timer]---------CommitTransition 转场离开, 当前转场结束")
    Facade.UIManager:EnableInput(EInputChangeReason.AnimPlaying)
    Facade.UIManager:CommitTransition(false, nil, nil, ETransitionChangeReason.AnimPlaying)
    self._singleTimerHandle = nil
  end, self)
end

-- Original source @StackLayerController.lua, lines 338-358.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_OnStackUIChangeAnimEnd_Between]
StackLayerController.OnStackUIChangeAnimEnd_Between = function(self, lastPanel)
  local uiIns = self._weakNextUIIns and getfromweak(self._weakNextUIIns) or nil
  if uiIns == nil then
    Facade.UIManager:RollbackTransition()
    return
  end
  loginfo("[ 转场 Debug Between ]---------CommitTransition 转场离开, 直接下一个flowIn", uiIns._cname)
  local uiSettings = UITable[uiIns.UINavID]
  local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
  if linkSubStage == nil then
    local bEnable = UIConfigUtil.CheckConfigInfoEnable(uiIns.UINavID)
    if bEnable then
      local minTransitionTime, aniSpeedScale = UIConfigUtil.GetTransitionConfigInfos(uiIns.UINavID)
      Facade.UIManager:CommitTransition(false, aniSpeedScale, nil, ETransitionChangeReason.AnimPlaying)
      Timer.DelayCall(0.1, function(self)
        self:_OnTransitionOperationFinish(uiIns, lastPanel)
      end, self)
    end
  end
end

-- Original source @StackLayerController.lua, lines 360-378.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_OnTransitionOperationFinish]
StackLayerController.OnTransitionOperationFinish = function(self, uiIns, lastPanel)
  self._weakNextUIIns = nil
  if uiIns == nil then
    Facade.UIManager:RollbackTransition()
    return
  end
  local uiSettings = UITable[uiIns.UINavID]
  local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
  if linkSubStage == nil then
    if lastPanel then
      loginfo("[ 转场 Debug Between ]--------- 转场结束收尾 ", lastPanel._cname, " ==> ", uiIns._cname)
      lastPanel:RemoveHideCallBack(self._OnStackUIChangeAnimEnd_Between, self)
    else
      loginfo("[ 转场 Debug Between ]--------- 转场结束收尾 没有上一个UI, 当前入场", uiIns._cname)
    end
  end
end

-- Original source @StackLayerController.lua, lines 380-407.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:PushSilenceUI]
StackLayerController.PushSilenceUI = function(self, uiIns, ...)
  local stackList = self._layerUIList
  local lastUIIndex = #stackList
  if 0 < lastUIIndex then
    local lastPanel = stackList[lastUIIndex]
    if lastPanel:GetCppInst() then
      lastPanel:Hide(true, BOOL_MUTE_HIDE_ANIM)
      self._lastViewId = lastPanel.UINavID
    else
      logwarning("StackLayerController:PushSilenceUI(uiIns, ...) 上一个StackUI已经失效：", lastPanel._cname)
    end
  end
  local curOperaIdx = #stackList + 1
  local zOrder = self:_CalcZOrder()
  self:_ListOperation_Add(zOrder, curOperaIdx, uiIns, ...)
  logerror("StackLayerController:PushSilenceUI", uiIns._cname, uiIns)
  RefUtil.AddRef(uiIns)
  uiIns:AddOpenCallBack(self._OnSilenceUIOpenCallback, self)
end

-- Original source @StackLayerController.lua, lines 409-414.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_OnSilenceUIOpenCallback]
StackLayerController.OnSilenceUIOpenCallback = function(self, uiInstance)
  if isvalid(uiInstance) then
    logerror("StackLayerController:_OnSilenceUIOpenCallback", uiInstance._cname, uiInstance)
    RefUtil.RemoveRef(uiInstance)
  end
end

-- Original source @StackLayerController.lua, lines 419-515.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:PopUI]
StackLayerController.PopUI = function(self)
  if self._workingState == EStackWorkState.Idle then
    self._workingState = EStackWorkState.Working
    local lastUIIndex = self:_ListOperation_GetLength()
    local lastUIIndexBefore = self:_ListOperation_GetLength()
    if 0 < lastUIIndex then
      local curView = self:_ListOperation_Get(lastUIIndex)
      local uiNavId = curView.UINavID
      self:_ListOperation_Remove(curView, lastUIIndexBefore)
      lastUIIndex = lastUIIndex - 1
      self._lastViewId = uiNavId
      local pushView, pushViewId
      local zOrder = self:_CalcZOrder()
      if 0 < lastUIIndex then
        pushView = self:_ListOperation_Get(lastUIIndex)
        pushViewId = pushView.UINavID
        Facade.UIManager.Events.evtStackUIBeforeChange:Invoke(pushViewId)
        StackAnimHelper.OnPopStackUI(curView, pushView)
        local curOperaIdx = lastUIIndex
        self:_ListOperation_Revert(pushView, curOperaIdx)
        if pushViewId ~= uiNavId then
          self:TransitionOperation(pushView, curView)
          self:CloseUIWithCheck(curView, BOOL_MUTE_HIDE_ANIM)
          Facade.UIManager.Events.evtStackUIBeforeChangePhase2:Invoke(pushViewId)
          zOrder = zOrder - 1
          if not is_ui_invalid(pushView) then
            if not pushView:IsInViewport() then
              Facade.UIManager:AddToFrameRoot(pushView, zOrder, self.layerType)
            else
              pushView:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
              pushView:Show()
              self:_ListOperation_Switch(pushView, true)
              Facade.UIManager:SetZOrderInFrameRoot(pushView, zOrder, self.layerType)
            end
          else
            logw("StackLayerController:PopUI() 显示上一个 WARNING:上一个StackUI已经失效：", pushView._cname)
          end
        else
          Facade.UIManager.Events.evtStackUIBeforeChangePhase2:Invoke(pushViewId)
          zOrder = zOrder - 1
          if not is_ui_invalid(pushView) then
            if not pushView:IsInViewport() then
              Facade.UIManager:AddToFrameRoot(pushView, zOrder, self.layerType)
            else
              pushView:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
              pushView:Show()
              Facade.UIManager:SetZOrderInFrameRoot(pushView, zOrder, self.layerType)
            end
          else
            logw("StackLayerController:PopUI() 同一个栈UI不转场 WARNING:同一个StackUI已经失效：", pushView._cname)
          end
        end
      else
        Facade.UIManager.Events.evtStackUIBeforeChange:Invoke(nil)
        self:TransitionOperationLeaveOnly(curView)
        self:CloseOrRecycle(curView, BOOL_MUTE_HIDE_ANIM)
        Facade.UIManager.Events.evtStackUIBeforeChangePhase2:Invoke(nil)
      end
    end
    self:_OnStackUIListChanged(self._lastViewId, EStackAction.Pop, self._lastViewId)
    self._workingState = EStackWorkState.Idle
    self:CheckWaitingQueue()
  else
    table.insert(self._waitingQueue, {
      EStackAction.Pop,
      {}
    })
  end
end

-- Original source @StackLayerController.lua, lines 517-530.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:CloseUIWithCheck]
StackLayerController.CloseUIWithCheck = function(self, curView, bImmediate)
  local nearIdx = self:_ListOperation_OrderFindKey(curView)
  if nearIdx then
    curView:Hide(true, BOOL_MUTE_HIDE_ANIM)
    self:_ListOperation_Switch(curView, false)
    local nearZOrder = UILayer2ZOrder[EUILayer.Stack] + nearIdx - 1
    Facade.UIManager:SetZOrderInFrameRoot(curView, nearZOrder, self.layerType)
  else
    self:CloseOrRecycle(curView, bImmediate)
  end
end

-- Original source @StackLayerController.lua, lines 533-540.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:CloseOrRecycle]
StackLayerController.CloseOrRecycle = function(self, uiIns, bImmediate)
  local uiIns, bRecycle = Facade.UIManager:CloseUIObjectByIns(uiIns, bImmediate)
end

-- Original source @StackLayerController.lua, lines 542-544.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:InternalRemoveUI]
StackLayerController.InternalRemoveUI = function(self, uiIns)
  self:_ListOperation_RemoveUIIns(uiIns, true, true)
end

-- Original source @StackLayerController.lua, lines 550-573.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:CheckWaitingQueue]
StackLayerController.CheckWaitingQueue = function(self)
  if not bChecking then
    bChecking = true
    local index = 1
    while bChecking do
      local uiTask = self._waitingQueue[index]
      if uiTask then
        if uiTask[1] == EStackAction.Push then
          self:PushUI(table.unpack(uiTask[2], 1, 10))
        elseif uiTask[1] == EStackAction.Replace then
          self:_SilenceReplacePopTopUI(table.unpack(uiTask[2], 1, 10))
        else
          self:PopUI()
        end
        index = index + 1
      else
        self._waitingQueue = {}
        self:DumpStackUIList()
        break
      end
    end
    bChecking = false
  end
end

-- Original source @StackLayerController.lua, lines 575-590.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:ClearWaitingQueue]
StackLayerController.ClearWaitingQueue = function(self)
  bChecking = false
  local index = 1
  while true do
    local uiTask = self._waitingQueue[index]
    if uiTask then
      if uiTask[1] == EStackAction.Pop then
        self:PopUI()
      end
      index = index + 1
    else
      self._waitingQueue = {}
      break
    end
  end
end

-- Original source @StackLayerController.lua, lines 595-608.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:GetStackUICount]
StackLayerController.GetStackUICount = function(self)
  local stackUIStr = ""
  local count = 0
  if self._layerUIList then
    count = self:_ListOperation_GetLength() or 0
  end
  return count
end

-- Original source @StackLayerController.lua, lines 611-634.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:DumpStackUIList]
StackLayerController.DumpStackUIList = function(self)
  local stackUIStr = ""
  local count = 0
  local needRemoveList = {}
  if self._layerUIList then
    count = self:_ListOperation_GetLength() or 0
    logerror("[MemoryDebug] dump stak ui count:", count)
    self:_ListOperation_Iterator(function(k, v)
      if stackUIStr and k and v.UINavID and UITable[v.UINavID] and UITable[v.UINavID].BPPath and v._cname then
        stackUIStr = stackUIStr .. "栈内UI:" .. k .. UITable[v.UINavID].BPPath .. " " .. v._cname
      else
        logw("StackLayerController:DumpStackUIList() but uiSettings is nil invalid", v.UINavID, v._cname)
        if hasdestroy(v) then
          table.insert(needRemoveList, v)
          logw("StackLayerController:DumpStackUIList() but ui hasdestroy, removed", v.UINavID, v._cname)
        end
      end
    end)
    for _, v in ipairs(needRemoveList) do
      table.removebyvalue(self._layerUIList, v)
    end
  end
  logframe("StackLayerController:DumpStackUIList", count, stackUIStr)
end

-- Original source @StackLayerController.lua, lines 637-657.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:TryPopToUIInStack]
StackLayerController.TryPopToUIInStack = function(self, uiIns)
  local bResult = false
  if uiIns == nil or hasdestroy(uiIns) or not uiIns.GetUISettings then
    return bResult
  end
  local findUIIns = self._mapNavID2UIIns[uiIns.UINavID]
  if findUIIns == nil or findUIIns ~= uiIns or not rawget(findUIIns, "_is_enable_") then
    return bResult
  end
  local nearIdx = self:_ListOperation_OrderFindKey(findUIIns)
  local lastUIIndex = self:_ListOperation_GetLength()
  if nearIdx and nearIdx < lastUIIndex then
    local count = lastUIIndex - nearIdx
    self:PopUIByNum(count, false, true)
    bResult = true
    return bResult
  else
    return bResult
  end
end

-- Original source @StackLayerController.lua, lines 663-721.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:PopUIByNumOld]
StackLayerController.PopUIByNumOld = function(self, numToPop, bIncludeBottom, bSilence)
  logw("StackLayerController:PopUIByNumOld(bIncludeBottom, bSilence)", bIncludeBottom, bSilence)
  bIncludeBottom = setdefault(bIncludeBottom, false)
  bSilence = setdefault(bSilence, false)
  local lastUIIndex = self:_ListOperation_GetLength()
  numToPop = math.clamp(numToPop, 0, lastUIIndex)
  local bConsiderBottom = numToPop == lastUIIndex
  if bSilence then
    local bImmediate = true
    local length = self:_ListOperation_GetLength()
    while 2 < numToPop do
      local uiIns = self:_ListOperation_Get(length)
      self:_ListOperation_Remove(uiIns, length)
      if uiIns and not hasdestroy(uiIns) then
        self:CloseUIWithCheck(uiIns, bImmediate)
      end
      length = length - 1
      numToPop = numToPop - 1
    end
    if 1 < numToPop then
      local uiIns = self:_ListOperation_Get(numToPop)
      if uiIns and not hasdestroy(uiIns) then
        self:PopUI()
      end
    end
    if bConsiderBottom and bIncludeBottom or not bConsiderBottom then
      local uiIns = self:_ListOperation_Get(numToPop)
      if uiIns and not hasdestroy(uiIns) then
        self:PopUI()
      end
    end
    self:DumpStackUIList()
  else
    while 1 < numToPop do
      local uiIns = self:_ListOperation_Get(numToPop)
      if uiIns and not hasdestroy(uiIns) then
        self:PopUI()
      end
      numToPop = numToPop - 1
    end
    if bConsiderBottom and bIncludeBottom or not bConsiderBottom then
      local uiIns = self:_ListOperation_Get(numToPop)
      if uiIns and not hasdestroy(uiIns) then
        self:PopUI()
      end
    end
  end
end

-- Original source @StackLayerController.lua, lines 723-748.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_SliencePopOperation]
StackLayerController.SliencePopOperation = function(self, numToPop, remainNum)
  local bImmediate = true
  local length = self:_ListOperation_GetLength()
  while numToPop > remainNum + 1 do
    local uiIns = self:_ListOperation_Get(length)
    self:_ListOperation_Remove(uiIns, length)
    if uiIns and not hasdestroy(uiIns) then
      self:CloseUIWithCheck(uiIns, bImmediate)
    end
    length = length - 1
    numToPop = numToPop - 1
  end
  if remainNum < numToPop then
    local uiIns = self:_ListOperation_Get(numToPop)
    if uiIns and not hasdestroy(uiIns) then
      self:PopUI()
    end
    numToPop = numToPop - 1
  end
  return
end

-- Original source @StackLayerController.lua, lines 754-851.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_SilenceReplacePopTopUI]
StackLayerController.SilenceReplacePopTopUI = function(self, uiIns, ...)
  if uiIns == nil or is_ui_invalid(uiIns) then
    logerror("StackLayerController:SilenceReplaceStackTopUI uiIns is nil")
    return nil
  end
  local lastUIIndex = self:_ListOperation_GetLength()
  if lastUIIndex <= 0 then
    logwarning("StackLayerController:SilenceReplaceStackTopUI stack is empty, fallback to PushUI")
    return self:PushUI(uiIns, ...)
  end
  local topUIIns = self:_ListOperation_Get(lastUIIndex)
  if topUIIns and not hasdestroy(topUIIns) and topUIIns.UINavID == uiIns.UINavID then
    logwarning("[Stack Replace Debug] 栈顶UI和要替换的UI是同一个ID, 跳过替换操作:", uiIns.UINavID)
    return topUIIns
  end
  if self._workingState == EStackWorkState.Idle then
    self._workingState = EStackWorkState.Working
    local bImmediate = true
    local topUIIns = self:_ListOperation_Get(lastUIIndex)
    if topUIIns and not hasdestroy(topUIIns) then
      self._lastViewId = topUIIns.UINavID
      self:_ListOperation_Remove(topUIIns, lastUIIndex)
      self:CloseUIWithCheck(topUIIns, bImmediate)
    end
    local prevUIID, prevUIIns
    local curListLength = self:_ListOperation_GetLength()
    if 0 < curListLength then
      prevUIIns = self:_ListOperation_Get(curListLength)
      if prevUIIns and not hasdestroy(prevUIIns) then
        prevUIID = prevUIIns.UINavID
        self._lastViewId = prevUIID
      end
    end
    if self._lastViewId then
      if prevUIID then
        logwarning("[Stack Replace Debug] 关闭栈顶UI, 前一个栈UI保持Hide状态且当前出栈不触发任何StackChange事件, 出栈:", self._lastViewId, " 前一个栈UI:", prevUIID)
      else
        logwarning("[Stack Replace Debug] 关闭栈顶UI, 前一个栈UI不存在且当前出栈不触发任何StackChange事件, 出栈:", self._lastViewId)
      end
    end
    Facade.UIManager.Events.evtStackUIBeforeChange:Invoke(uiIns.UINavID)
    if prevUIID and prevUIIns then
      StackAnimHelper.OnPushStackUI(uiIns, prevUIIns)
      if prevUIIns ~= uiIns and not hasdestroy(prevUIIns) then
        self:TransitionOperation(uiIns, prevUIIns)
      end
    else
      self:TransitionOperationEnterOnly(uiIns)
    end
    Facade.UIManager.Events.evtStackUIBeforeChangePhase2:Invoke(uiIns.UINavID)
    local zOrder = self:_CalcZOrder()
    local curOperaIdx = self:_ListOperation_GetLength() + 1
    self:_ListOperation_Add(zOrder, curOperaIdx, uiIns, ...)
    if not uiIns:IsInViewport() then
      Facade.UIManager:AddToFrameRoot(uiIns, zOrder, self.layerType)
    else
      uiIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      uiIns:Show()
      Facade.UIManager:SetZOrderInFrameRoot(uiIns, zOrder, self.layerType)
      logw("[ StackLayerController ] SilenceReplaceStackTopUI 已经创建过的", uiIns.UINavID, zOrder)
    end
    if prevUIID then
      logwarning("[Stack Replace Debug] 替换栈顶UI", self._lastViewId, "->", uiIns.UINavID, " 前一个栈UI:", prevUIID)
    else
      logwarning("[Stack Replace Debug] 替换栈顶UI", self._lastViewId, "->", uiIns.UINavID, " 前一个栈UI不存在")
    end
    self:_OnStackUIListChanged(uiIns.UINavID, EStackAction.Push, self._lastViewId)
    logwarning("[Stack Replace Debug] 替换栈顶UI完成, 触发StackChange事件, 新栈顶UI:", uiIns.UINavID, " 旧栈顶UI:", self._lastViewId)
    self._workingState = EStackWorkState.Idle
    self:CheckWaitingQueue()
    return uiIns
  else
    table.insert(self._waitingQueue, {
      EStackAction.Replace,
      {
        uiIns,
        ...
      }
    })
    return nil
  end
end

-- Original source @StackLayerController.lua, lines 853-896.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:PopUIByNum]
StackLayerController.PopUIByNum = function(self, numToPop, bIncludeBottom, bSilence)
  logw("StackLayerController:PopUIByNum(bIncludeBottom, bSilence)", bIncludeBottom, bSilence)
  bIncludeBottom = setdefault(bIncludeBottom, false)
  bSilence = setdefault(bSilence, false)
  local lastUIIndex = self:_ListOperation_GetLength()
  numToPop = math.clamp(numToPop, 0, lastUIIndex)
  local bConsiderBottom = lastUIIndex <= numToPop
  bIncludeBottom = bIncludeBottom and bConsiderBottom
  if bSilence then
    if bIncludeBottom then
      self:_SliencePopOperation(numToPop, 0)
    elseif bConsiderBottom then
      self:_SliencePopOperation(numToPop, 1)
    else
      self:_SliencePopOperation(numToPop, 0)
    end
    self:DumpStackUIList()
  else
    while 1 < numToPop do
      local uiIns = self:_ListOperation_Get(numToPop)
      if uiIns and not hasdestroy(uiIns) then
        self:PopUI()
      end
      numToPop = numToPop - 1
    end
    if bConsiderBottom and bIncludeBottom or not bConsiderBottom then
      local uiIns = self:_ListOperation_Get(numToPop)
      if uiIns and not hasdestroy(uiIns) then
        self:PopUI()
      end
    end
  end
end

-- Original source @StackLayerController.lua, lines 900-923.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:PopToBottom]
StackLayerController.PopToBottom = function(self, bIncludeBottom, bSilence)
  logw("StackLayerController:PopToBottom(bIncludeBottom, bSilence)", bIncludeBottom, bSilence)
  local lastUIIndex = self:_ListOperation_GetLength()
  self:PopUIByNum(lastUIIndex, bIncludeBottom, bSilence)
end

-- Original source @StackLayerController.lua, lines 925-927.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:TryGetUIInsByIndex]
StackLayerController.TryGetUIInsByIndex = function(self, idx)
  return self:_ListOperation_Get(idx)
end

-- Original source @StackLayerController.lua, lines 929-970.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:TryGetUIInsByNavID]
StackLayerController.TryGetUIInsByNavID__L929_970 = function(self, uiNavId, bIncludeDeactive)
  bIncludeDeactive = setdefault(bIncludeDeactive, false)
  local uiSettings = UITable[uiNavId]
  assertlog(uiSettings, "fail to find uisettings by uiNavId")
  local uiIns = self._mapNavID2UIIns[uiNavId]
  if uiIns and not hasdestroy(uiIns) then
    if not bIncludeDeactive then
      local weakIns = rawget(uiIns, "_is_enable_") and makeweak(uiIns) or nil
      if weakIns then
        logw("TryGetUIInsByNavID [成功]找到 不在对象池内的激活态栈UI", uiIns)
      else
        logw("TryGetUIInsByNavID [失败]未找到 不在对象池内的激活态栈UI", uiIns)
      end
      return weakIns
    elseif Facade.UIManager.bRePoolEnable then
      if not rawget(uiIns, "_is_enable_") then
        logw("TryGetUIInsByNavID [成功]找到 对象池里找的熄火栈UI", uiIns)
      else
        logw("TryGetUIInsByNavID [成功]找到 不在对象池内的激活态栈UI", uiIns)
      end
      return makeweak(uiIns)
    elseif not rawget(uiIns, "_is_enable_") then
      logw("TryGetUIInsByNavID [失败]未找到 全局UI对象池没有开启, 此熄火UI不合法", uiIns)
      return nil
    else
      logw("TryGetUIInsByNavID [成功]找到 全局UI对象池没有开启, 不在对象池内的激活态栈UI可以被使用", uiIns)
      return makeweak(uiIns)
    end
  elseif uiIns == nil then
    logw("TryGetUIInsByNavID [失败]未找到 当前映射的uiIns为空", UIName2ID.GetBPFullPathByID(uiNavId))
  else
    logw("TryGetUIInsByNavID [失败]未找到 当前映射的uiIns hasdestroy == true", UIName2ID.GetBPFullPathByID(uiNavId))
  end
  return nil
end

-- Original source @StackLayerController.lua, lines 972-984.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:GetPreStackUIId]
StackLayerController.GetPreStackUIId = function(self)
  local idx = self:_ListOperation_GetLength() - 1
  if 0 < idx then
    local preView = self:_ListOperation_Get(idx)
    if preView then
      return preView.UINavID
    else
      return nil
    end
  else
    return nil
  end
end

-- Original source @StackLayerController.lua, lines 986-990.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:GetCurrentView]
StackLayerController.GetCurrentView = function(self)
  local lastUIIndex = self:_ListOperation_GetLength()
  local currentView = self:_ListOperation_Get(lastUIIndex)
  return makeweak(currentView)
end

-- Original source @StackLayerController.lua, lines 992-999.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:GetCurrentViewId]
StackLayerController.GetCurrentViewId = function(self)
  local curView = self:GetCurrentView()
  local curUIInst = curView and getfromweak(curView) or nil
  if curUIInst then
    return curUIInst.UINavID
  end
  return nil
end

-- Original source @StackLayerController.lua, lines 1001-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:GetLastViewId]
StackLayerController.GetLastViewId = function(self)
  return self._lastViewId or -1
end

-- Original source @StackLayerController.lua, lines 1005-1027.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_OnStackUIListChanged]
StackLayerController.OnStackUIListChanged = function(self, uiNavId, eStackAction, lastUIID)
  local curListLength = self:_ListOperation_GetLength()
  if 0 < curListLength then
    Facade.UIManager:TryUpdateLinkSubStage_StackUI(eStackAction)
  else
  end
  self:UpdateControllerBgState(curListLength, eStackAction)
  if 0 < curListLength then
    loginfo("[EVT LayerControll Debug] _OnStackUIListChanged evtStackUIChanged.Invoke !!! uiNavId", uiNavId, " eStackAction ", eStackAction, " curListLength", curListLength)
  else
    logwarning("[EVT LayerControll Debug] _OnStackUIListChanged evtStackUIChanged.Invoke !!! uiNavId 当前栈UI全空", uiNavId, " eStackAction ", eStackAction, " curListLength", curListLength)
  end
  trycall(Facade.UIManager.Events.evtStackUIChanged.Invoke, Facade.UIManager.Events.evtStackUIChanged, uiNavId, eStackAction)
  trycall(Facade.UIManager.Events.evtPostProcessStackUIChanged.Invoke, Facade.UIManager.Events.evtPostProcessStackUIChanged, uiNavId, eStackAction, lastUIID)
  trycall(self._OnPostStackUIListChanged, self, uiNavId, eStackAction, lastUIID)
end

-- Original source @StackLayerController.lua, lines 1029-1059.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:UpdateControllerBgState]
StackLayerController.UpdateControllerBgState = function(self, curListLength, eStackAction)
  local bIsFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if BOOL_MUTE_HIDE_ANIM and (not (IsHD() and BOOL_HD_BG_DELAY) or not bIsFrontEnd) then
    if 0 < curListLength then
      self:ShowBGUI(curListLength)
    else
      self:HideBGUI(curListLength)
    end
  else
    if self._bgResetTimerHandle then
      Timer.CancelDelay(self._bgResetTimerHandle)
      self._bgResetTimerHandle = nil
    end
    if eStackAction == EStackAction.Push then
      if 0 < curListLength then
        self:ShowBGUI(curListLength)
      else
        self:HideBGUI(curListLength)
      end
    elseif 0 < curListLength then
      self:ShowBGUI(curListLength)
    else
      local function fBgResetCallbackIns(self)
        self:HideBGUI(curListLength)
      end
      
      self._bgResetTimerHandle = Timer.DelayCall(0.2, fBgResetCallbackIns, self)
    end
  end
end

-- Original source @StackLayerController.lua, lines 1061-1063.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:ShowBGUI]
StackLayerController.ShowBGUI = function(self, curListLength)
  Facade.UIManager:AsyncShowUI(UIName2ID.BACKROOTLAYER_BGUI, nil, nil)
end

-- Original source @StackLayerController.lua, lines 1065-1068.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:HideBGUI]
StackLayerController.HideBGUI = function(self, curListLength)
  local bgUI = Facade.UIManager:GetLayerControllerByType(EUILayer.BackRoot):TryGetUIInsByNavID(UIName2ID.BACKROOTLAYER_BGUI)
  Facade.UIManager:CloseUI(bgUI)
end

-- Original source @StackLayerController.lua, lines 1070-1100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:_OnPostStackUIListChanged]
StackLayerController.OnPostStackUIListChanged = function(self, uiNavId, eStackAction, lastUIID)
  local curListLength = self:_ListOperation_GetLength()
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if 0 < curListLength then
    inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Stack, true)
    if DFHD_LUA == 1 then
      UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "StackLayerController", true, false)
    end
  else
    inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Stack, false)
    if DFHD_LUA == 1 then
      UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "StackLayerController", false, false)
    end
  end
  if DFHD_LUA == 1 and eStackAction == EStackAction.Pop and lastUIID then
    local lastWeakView = self:TryGetUIInsByNavID(lastUIID, true)
    if lastWeakView then
      local lastView = getfromweak(lastWeakView)
      if lastView then
        WidgetUtil.RemoveFocusHistoryFromWidget(lastView)
      end
    end
  end
end

-- Original source @StackLayerController.lua, lines 1105-1118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:SaveBlackBoxForPlane]
StackLayerController.SaveBlackBoxForPlane = function(self, gameFlowType)
  local blackBoxIns = StackBlackBox:NewIns(gameFlowType)
  self._mapGameFlow2BlackBox[gameFlowType] = blackBoxIns
  self:_ListOperation_Iterator(function(k, v)
    if not hasdestroy(v) then
      local cacheInfo = v:TryGetRestoreCacheInfo()
      if cacheInfo then
        blackBoxIns:AddUIToCacheByUICacheInfo(cacheInfo)
      end
    end
  end)
end

-- Original source @StackLayerController.lua, lines 1120-1127.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:RecoverBlackBoxForPlane]
StackLayerController.RecoverBlackBoxForPlane = function(self, gameFlowType, bNeedTransition, fLoadFinCallback, caller)
  local blackBoxIns = self._mapGameFlow2BlackBox[gameFlowType]
  if blackBoxIns then
    local stackUIInfoCacheList = blackBoxIns:GetStackUIInfoList()
    local bInitialHide = true
    Facade.UIManager:BatchShowStackUI(stackUIInfoCacheList, bInitialHide, fLoadFinCallback, caller, bNeedTransition)
  end
end

-- Original source @StackLayerController.lua, lines 1132-1147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:SaveBlackBoxForCustomPlaneKey]
StackLayerController.SaveBlackBoxForCustomPlaneKey = function(self, customPlaneKeyStr)
  local blackBoxIns = StackBlackBox:NewIns(customPlaneKeyStr)
  self._mapPlaneKey2BlackBox[customPlaneKeyStr] = blackBoxIns
  self:_ListOperation_Iterator(function(k, v)
    if not hasdestroy(v) then
      local cacheInfo = v:TryGetRestoreCacheInfo()
      if cacheInfo then
        blackBoxIns:AddUIToCacheByUICacheInfo(cacheInfo)
      end
    end
  end)
  local stackUIInfoCacheList = blackBoxIns:GetStackUIInfoList()
  logwarning("StackLayerController:SaveBlackBoxForCustomPlaneKey", customPlaneKeyStr, " save UI Count:", #stackUIInfoCacheList)
end

-- Original source @StackLayerController.lua, lines 1149-1159.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:RecoverBlackBoxForCustomPlaneKey]
StackLayerController.RecoverBlackBoxForCustomPlaneKey = function(self, customPlaneKeyStr, bNeedTransition, fLoadFinCallback, caller)
  local blackBoxIns = self._mapPlaneKey2BlackBox[customPlaneKeyStr]
  if blackBoxIns then
    local stackUIInfoCacheList = blackBoxIns:GetStackUIInfoList()
    local bInitialHide = true
    Facade.UIManager:BatchShowStackUI(stackUIInfoCacheList, bInitialHide, fLoadFinCallback, caller, bNeedTransition)
    logwarning("StackLayerController:RecoverBlackBoxForCustomPlaneKey", customPlaneKeyStr, " recover UI Count:", #stackUIInfoCacheList)
  else
    logerror("StackLayerController:RecoverBlackBoxForCustomPlaneKey", customPlaneKeyStr, " blackBoxIns is nil")
  end
end

-- Original source @StackLayerController.lua, lines 1161-1167.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:GetBlackBoxUINum]
StackLayerController.GetBlackBoxUINum = function(self, customPlaneKeyStr)
  local blackBoxIns = self._mapPlaneKey2BlackBox[customPlaneKeyStr]
  if blackBoxIns then
    return #blackBoxIns:GetStackUIInfoList()
  end
  return 0
end

-- Original source @StackLayerController.lua, lines 1171-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:AddUI]
StackLayerController.AddUI = function(self, uiIns, ...)
  logerror("[ StackLayerController ] Please use PushUI Function")
  return uiIns
end

-- Original source @StackLayerController.lua, lines 1177-1179.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackLayerController][string:RemoveUI]
StackLayerController.RemoveUI = function(self, uiIns)
  logerror("[ StackLayerController ] Please use RemoveUI Function")
end

return StackLayerController
