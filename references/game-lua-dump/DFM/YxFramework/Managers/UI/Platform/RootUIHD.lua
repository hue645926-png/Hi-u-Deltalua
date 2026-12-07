-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Platform.RootUIHD
-- Debug sources: @RootUIHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RootUIHD = {}

-- Original source @RootUIHD.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:Ctor]
RootUIHD.Ctor = function(self)
  self._wtFrameTransitionRoot = self:Wnd("wtFrameTransition_Root", TransitionUI)
end

-- Original source @RootUIHD.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:OnOpen]
RootUIHD.OnOpen = function(self)
  local mgr = WidgetUtil.GetNavigationMgr()
  if mgr then
    mgr:SetGlobalRootWidget(self)
  end
end

-- Original source @RootUIHD.lua, lines 57-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:AddToFrameLayer]
RootUIHD.AddToFrameLayer = function(self, uiIns, zOrder, layerType)
  local anchorData
  if not PlatformLogic.IsOutOfAreaType(layerType) then
    local layerContainer = self:GetFrameLayerContiner(layerType)
    if layerContainer and not hasdestroy(layerContainer) then
      layerContainer:AddChild(uiIns)
    end
    if layerType == EUILayer.Stack then
      local offset = uiIns.ContentAreaHD
      local contentSuitData = Facade.UIManager:TryGetContentSuit(uiIns.UINavID)
      if contentSuitData then
        local customPadding = contentSuitData.customPadding or FMargin(0, 0, 0, 0)
        offset = offset - customPadding
      end
      anchorData = PlatformLogic.GetAnchorDataFromOffsets(offset)
    else
      anchorData = PlatformLogic.anchorData
    end
    if PlatformLogic.IsForceAreaType(layerType) and uiIns.SetFocus then
      uiIns:SetFocus()
    end
  end
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(uiIns)
  if canvasSlot then
    canvasSlot:SetZOrder(zOrder)
    canvasSlot:SetLayout(anchorData)
  else
    logerror("RootUIBase:SetZOrderInFrameLayer(uiIns, zOrder) uiIns isnt in RootUIBase", debug.traceback())
  end
end

-- Original source @RootUIHD.lua, lines 92-121.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:SetZOrderInFrameLayer]
RootUIHD.SetZOrderInFrameLayer = function(self, uiIns, zOrder, newLayerType)
  if newLayerType then
    local uiSettings = uiIns:GetUISettings()
    if uiSettings and uiSettings.UILayer ~= newLayerType then
      return self:AddToFrameLayer(uiIns, zOrder, newLayerType)
    end
  end
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(uiIns)
  if canvasSlot then
    local anchorData
    if not newLayerType then
      local uiSettings = uiIns:GetUISettings()
      newLayerType = uiSettings.UILayer
    end
    if newLayerType == EUILayer.Stack then
      anchorData = PlatformLogic.GetAnchorDataFromOffsets(uiIns.ContentAreaHD)
    else
      anchorData = PlatformLogic.anchorData
    end
    if PlatformLogic.IsForceAreaType(newLayerType) and uiIns.SetFocus then
      uiIns:SetFocus()
    end
    canvasSlot:SetZOrder(zOrder)
    canvasSlot:SetLayout(anchorData)
  else
    logerror("RootUIHD:SetZOrderInFrameLayer(uiIns, zOrder) uiIns isnt in RootUIBase", debug.traceback())
  end
end

-- Original source @RootUIHD.lua, lines 123-146.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:CommitTransition]
RootUIHD.CommitTransition = function(self, bEnter, animSpeedScale, onceMaxTransLimit, eTransitionChangeReason)
  eTransitionChangeReason = setdefault(eTransitionChangeReason, ETransitionChangeReason.BusinessPending)
  if self._wtFrameTransitionRoot and not hasdestroy(self._wtFrameTransitionRoot) then
    if self._wtFrameTransitionRoot:ShouldTransitionReasonCover(eTransitionChangeReason, bEnter) then
      if animSpeedScale then
        self._wtFrameTransitionRoot:ManuelSetLifeAniSpeedScale(animSpeedScale)
      end
      if onceMaxTransLimit then
        self._wtFrameTransitionRoot:ManuelSetOnceMaxTransLimit(onceMaxTransLimit)
      end
      if bEnter then
        self._wtFrameTransitionRoot:SelfHitTestInvisible()
        self._wtFrameTransitionRoot:Show(false, false)
      else
        self._wtFrameTransitionRoot:Hide(false, false)
      end
      LuaGlobalEvents.evtOnTransitionChanged:Invoke(bEnter, eTransitionChangeReason)
    end
  else
    logerror("[ 转场 Debug ]---------CommitTransition，self._wtFrameTransitionRoot is invalid")
  end
end

-- Original source @RootUIHD.lua, lines 148-157.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:RollbackTransition]
RootUIHD.RollbackTransition = function(self, ...)
  logwarning("[ 转场 Debug ]---------RollbackTransition，清理转场")
  if self._wtFrameTransitionRoot and not hasdestroy(self._wtFrameTransitionRoot) then
    self._wtFrameTransitionRoot:ForceLeaveTransitionProcess(true)
    self._wtFrameTransitionRoot:ManuelSetLifeAniSpeedScale(DEFAULT_LIFEANI_SPEED)
    self._wtFrameTransitionRoot:ManuelSetOnceMaxTransLimit(DEFAULT_MAX_TRANS_LIMIT)
  else
    logerror("[ 转场 Debug ]---------RollbackTransition，self._wtFrameTransitionRoot is invalid")
  end
end

-- Original source @RootUIHD.lua, lines 160-188.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:Lua_OnRemovedFromFocusPath]
RootUIHD.Lua_OnRemovedFromFocusPath = function(self)
  if UGPUINavigationUtils.IsNavigationEnabled() then
    Timer.DelayCall(0, function(self)
      local curGPInputMode = UGPInputHelper.GetCurrentInputMode(GetGameInstance())
      if not UGPUserInterfaceUtil.HasAnyUserFocus(0) then
        self:RecoverUINavigation()
      end
    end, self)
  else
    Timer.DelayCall(0, function(self)
      if not UGPUserInterfaceUtil.HasAnyUserFocus(0) then
        self:SetFocus()
      end
    end, self)
  end
end

-- Original source @RootUIHD.lua, lines 190-227.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:RecoverUINavigation]
RootUIHD.RecoverUINavigation = function(self)
  Facade.UIManager:RecoverUINavigation()
end

-- Original source @RootUIHD.lua, lines 229-301.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIHD][string:OnNavigation]
RootUIHD.OnNavigation = function(self, myGeometry, inNavigationEvent)
  local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  local popUI = popController:TryGetLastPopUIModal(true, true)
  if popUI then
    local desired = popUI:GetDesiredFocusWidget()
    if desired then
      return desired
    elseif self:TryFindNavigationFoucasable(popUI) then
      return nil
    end
    return nil
  end
  local stackContainer = self:GetFrameLayerContiner(EUILayer.Stack)
  if UGPUINavigationUtils.IsWidgetInFocusPath(0, stackContainer) then
    local recipient = Module.CommonBar:GetNavigationRecipient(myGeometry, inNavigationEvent)
    if recipient then
      return recipient
    else
    end
  end
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not topBar or UGPUINavigationUtils.IsWidgetInFocusPath(0, topBar) then
  end
  local stackUI = Facade.UIManager:GetCurrentStackUI()
  stackUI = getfromweak(stackUI)
  if stackUI then
    local desired = stackUI:GetDesiredFocusWidget()
    if desired then
      return desired
    elseif self:TryFindNavigationFoucasable(stackUI) then
      return nil
    end
    return nil
  end
  local rootContainer = self:GetFrameLayerContiner(EUILayer.Root)
  local rootUI = rootContainer:GetChildAt(0)
  if rootUI then
    local desired = rootUI:GetDesiredFocusWidget()
    if desired then
      return desired
    elseif self:TryFindNavigationFoucasable(rootUI) then
      return nil
    end
  end
  return nil
end

return RootUIHD
