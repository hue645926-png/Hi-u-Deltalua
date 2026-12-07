-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase
-- Debug sources: @IVTemplateBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVTemplateBase = {}

-- Original source @IVTemplateBase.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:AddComponentAtPosition2].<upvalue:log>
IVTemplateBase.AddComponentAtPosition2 = function(...)
  loginfo("[IVTemplateBase]", ...)
end

-- Original source @IVTemplateBase.lua, lines 66-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:Ctor]
IVTemplateBase.Ctor = function(self)
  self._itemComponents = {}
  self._posMapping = {}
  self.item = nil
  self._compNumByPos = {}
  self._components = {}
  self._nameComp = nil
  self:_InitRootSize()
  self:_InitSlotMapping()
  if IsHD() then
    self.slotView = nil
  end
  self.itemviewMode = CommonWidgetConfig.EIVItemViewMode.None
  self.fromIVTemplateBaseClass = true
end

-- Original source @IVTemplateBase.lua, lines 94-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:Destroy]
IVTemplateBase.Destroy = function(self)
  self:_RemoveSlot()
  self:_ReleaseComponents()
  self:_ReleaseTimer()
  self.item = nil
end

-- Original source @IVTemplateBase.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:PreReleaseOnUnBindLuaRefs]
IVTemplateBase.PreReleaseOnUnBindLuaRefs = function(self)
  Facade.UIManager:TryFastReleaseChildren(self)
end

-- Original source @IVTemplateBase.lua, lines 105-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_ReleaseComponents]
IVTemplateBase.ReleaseComponents = function(self)
  if self._itemComponents == nil then
    return
  end
  for k, v in pairs(self._itemComponents) do
    releaseobject(v)
  end
end

-- Original source @IVTemplateBase.lua, lines 115-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_ReleaseTimer]
IVTemplateBase.ReleaseTimer = function(self)
  if self.timeHandel then
    Timer.CancelDelay(self.timeHandel)
    self.timeHandel = nil
  end
end

-- Original source @IVTemplateBase.lua, lines 131-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:RegisterComponent]
IVTemplateBase.RegisterComponent = function(self, id, component, pos)
  self._itemComponents[id] = component
  if isvalid(component) then
    if component.GetItemViewMode then
      component:GetItemViewMode(self.itemviewMode)
    end
    if component.SetParentWidget then
      component:SetParentWidget(self)
    end
    if component._cname == "IVTextQualityComponent" then
      self._itemComponents[EComp.TextQuality] = component
    end
  end
end

-- Original source @IVTemplateBase.lua, lines 148-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:RegisterComponentByName]
IVTemplateBase.RegisterComponentByName = function(self, id, componentName)
  local component = self:Wnd(componentName)
  if component then
    self:RegisterComponent(id, component)
  end
end

-- Original source @IVTemplateBase.lua, lines 156-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:AddComponentAtPosition]
IVTemplateBase.AddComponentAtPosition = function(self, id, component, pos, order)
  order = setdefault(order, EIVCompOrder.Order1)
  local slot = self:GetSlotByPos(pos)
  if slot then
    local container = slot:GetContent()
    if container then
      local containerCls = LAI.GetObjectClass(container)
      if containerCls == UCanvasPanel or containerCls == DFCanvasPanel then
        container:AddChild(component)
        local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(component)
        local zOrder = order
        canvasSlot:SetZOrder(zOrder)
        canvasSlot:SetAutoSize(true)
        if pos == EIVSlotPos.TopLeft then
          canvasSlot:SetAnchors(topLeftAnchor)
          canvasSlot:SetPosition(FVector2D(0, 0))
          canvasSlot:SetAlignment(FVector2D(0, 0))
        elseif pos == EIVSlotPos.TopRight then
          canvasSlot:SetAnchors(topRightAnchor)
          canvasSlot:SetPosition(FVector2D(0, 0))
          canvasSlot:SetAlignment(FVector2D(1, 0))
        elseif pos == EIVSlotPos.BottomLeft then
          canvasSlot:SetAnchors(bottomLeftAnchor)
          canvasSlot:SetPosition(FVector2D(0, 0))
          canvasSlot:SetAlignment(FVector2D(0, 1))
        elseif pos == EIVSlotPos.BottomRight then
          canvasSlot:SetAnchors(bottomRightAnchor)
          canvasSlot:SetPosition(FVector2D(0, 0))
          canvasSlot:SetAlignment(FVector2D(1, 1))
        else
          canvasSlot:SetAnchors(commonAnchor)
          canvasSlot:SetOffsets(commonOffset)
        end
      elseif containerCls == UVerticalBox or containerCls == UHorizontalBox or containerCls == DFHorizontalBox or containerCls == DFVerticalBox then
        local allChildren = container:GetAllChildren()
        local tmp = {}
        for _, child in pairs(allChildren) do
          table.insert(tmp, child)
        end
        component:SetCompOrder(order)
        table.insert(tmp, component)
        local fSortFuc
        if pos == EIVSlotPos.BottomLeft or pos == EIVSlotPos.BottomRight then
          function fSortFuc(a, b)
            return a:CompareOrder(b)
          end
        else
          function fSortFuc(a, b)
            return not a:CompareOrder(b)
          end
        end
        table.sort(tmp, fSortFuc)
        local insertIndex = table.indexof(tmp, component)
        local horizontalAlignment = EHorizontalAlignment.HAlign_Fill
        if pos == EIVSlotPos.BottomLeft or pos == EIVSlotPos.TopLeft then
          horizontalAlignment = EHorizontalAlignment.HAlign_Left
        elseif pos == EIVSlotPos.BottomRight or pos == EIVSlotPos.TopRight then
          horizontalAlignment = EHorizontalAlignment.HAlign_Right
        end
        local slot = container:InsertChildAt(insertIndex - 1, component)
        slot:SetHorizontalAlignment(horizontalAlignment)
      end
    else
      slot:AddChild(component)
    end
    self:RegisterComponent(id, component)
  end
end

-- Original source @IVTemplateBase.lua, lines 247-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:AddComponentAtPosition2]
IVTemplateBase.AddComponentAtPosition2__L247_338 = function(self, id, component, pos, order)
  order = setdefault(order, EIVCompOrder.MaskLayerOrder)
  local compPositionInfo = Module.CommonWidget.Field:_GetCompPositionInfo(self.itemviewMode)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(component)
  if not canvasSlot then
    log("Check ItemViewPanel is nil or Check Component Add Failed")
    component:Collapsed()
    return
  end
  local TestAnchor = FAnchors()
  local zOrder = order
  canvasSlot:SetAutoSize(true)
  canvasSlot:SetZOrder(zOrder)
  if pos == EIVSlotPos.TopLeft then
    local topleftInfo = compPositionInfo[1]
    if topleftInfo then
      TestAnchor.Minimum = FVector2D(topleftInfo.Anchors.Minimum.X, topleftInfo.Anchors.Minimum.Y)
      TestAnchor.Maximum = FVector2D(topleftInfo.Anchors.Maximum.X, topleftInfo.Anchors.Maximum.Y)
      canvasSlot:SetAnchors(TestAnchor)
      canvasSlot:SetOffsets(FMargin(topleftInfo.Offset.Left, topleftInfo.Offset.Top, topleftInfo.Offset.Right, topleftInfo.Offset.Bottom))
      canvasSlot:SetAlignment(FVector2D(topleftInfo.Alignment.X, topleftInfo.Alignment.Y))
    else
      canvasSlot:SetAnchors(topAnchor)
      canvasSlot:SetOffsets(FMargin(9, 3, 9, 30))
      canvasSlot:SetAlignment(FVector2D(0, 0))
    end
  elseif pos == EIVSlotPos.TopRight then
    local toprightInfo = compPositionInfo[2]
    if toprightInfo then
      TestAnchor.Minimum = FVector2D(toprightInfo.Anchors.Minimum.X, toprightInfo.Anchors.Minimum.Y)
      TestAnchor.Maximum = FVector2D(toprightInfo.Anchors.Maximum.X, toprightInfo.Anchors.Maximum.Y)
      canvasSlot:SetAnchors(TestAnchor)
      canvasSlot:SetOffsets(FMargin(toprightInfo.Offset.Left, toprightInfo.Offset.Top, toprightInfo.Offset.Right, toprightInfo.Offset.Bottom))
      canvasSlot:SetAlignment(FVector2D(toprightInfo.Alignment.X, toprightInfo.Alignment.Y))
    else
      canvasSlot:SetAnchors(topRightAnchor)
      canvasSlot:SetPosition(FVector2D(-9, 3))
      canvasSlot:SetAlignment(FVector2D(1, 0))
    end
  elseif pos == EIVSlotPos.BottomLeft then
    local bottomleftInfo = compPositionInfo[3]
    if bottomleftInfo then
      TestAnchor.Minimum = FVector2D(bottomleftInfo.Anchors.Minimum.X, bottomleftInfo.Anchors.Minimum.Y)
      TestAnchor.Maximum = FVector2D(bottomleftInfo.Anchors.Maximum.X, bottomleftInfo.Anchors.Maximum.Y)
      canvasSlot:SetAnchors(TestAnchor)
      canvasSlot:SetOffsets(FMargin(bottomleftInfo.Offset.Left, bottomleftInfo.Offset.Top, bottomleftInfo.Offset.Right, bottomleftInfo.Offset.Bottom))
      canvasSlot:SetAlignment(FVector2D(bottomleftInfo.Alignment.X, bottomleftInfo.Alignment.Y))
    else
      canvasSlot:SetAnchors(bottomAnchor)
      canvasSlot:SetOffsets(FMargin(9, -3, 9, 48))
      canvasSlot:SetAlignment(FVector2D(0, 1))
    end
  elseif pos == EIVSlotPos.BottomRight then
    local bottomrightInfo = compPositionInfo[4]
    if bottomrightInfo then
      TestAnchor.Minimum = FVector2D(bottomrightInfo.Anchors.Minimum.X, bottomrightInfo.Anchors.Minimum.Y)
      TestAnchor.Maximum = FVector2D(bottomrightInfo.Anchors.Maximum.X, bottomrightInfo.Anchors.Maximum.Y)
      canvasSlot:SetAnchors(TestAnchor)
      canvasSlot:SetOffsets(FMargin(bottomrightInfo.Offset.Left, bottomrightInfo.Offset.Top, bottomrightInfo.Offset.Right, bottomrightInfo.Offset.Bottom))
      canvasSlot:SetAlignment(FVector2D(bottomrightInfo.Alignment.X, bottomrightInfo.Alignment.Y))
    else
      canvasSlot:SetAnchors(bottomRightAnchor)
      canvasSlot:SetPosition(FVector2D(-9, -3))
      canvasSlot:SetAlignment(FVector2D(1, 1))
    end
  elseif pos == EIVSlotPos.Top then
    canvasSlot:SetAnchors(topAnchor)
    canvasSlot:SetOffsets(FMargin(9, 9, 0, 9))
    canvasSlot:SetAlignment(FVector2D(0, 0))
  else
    canvasSlot:SetAnchors(commonAnchor)
    canvasSlot:SetOffsets(commonOffset)
  end
  self:RegisterComponent(id, component)
end

-- Original source @IVTemplateBase.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SortComponents]
IVTemplateBase.SortComponents = function(self)
end

-- Original source @IVTemplateBase.lua, lines 345-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:PreloadComponent]
IVTemplateBase.PreloadComponent = function(self, id, componentNameID, pos, order)
  local component = self:FindOrAdd(id, componentNameID, pos, order)
  if component then
    component:EnableComponent(false)
  end
end

-- Original source @IVTemplateBase.lua, lines 353-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:FindOrAdd]
IVTemplateBase.FindOrAdd = function(self, id, componentNameID, pos, order, bUseGlobalRegister)
  local component = self:GetComponent(id)
  if not component then
    if bUseGlobalRegister then
      component = self:AddGlobalRegisterSubUI(id, componentNameID, bUseGlobalRegister, self.itemviewPanel)
    else
      component = Facade.UIManager:CreateSubUIBindOwner(self, componentNameID)
      self.itemviewPanel:AddChild(component)
    end
    if component then
      self:AddComponentAtPosition2(id, component, pos, order)
      component:SetComponentPos(pos)
      if self.item then
        component:BindItem(self.item)
      end
    else
      logwarning("[IVTemplateBase]: uiIns is nil, please check")
    end
  end
  return component
end

-- Original source @IVTemplateBase.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:GetComponent]
IVTemplateBase.GetComponent = function(self, id)
  return self._itemComponents[id]
end

-- Original source @IVTemplateBase.lua, lines 383-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:ClearComponent]
IVTemplateBase.ClearComponent = function(self, id)
  self._itemComponents[id] = nil
  self:RemoveGlobalRegisterSubUI(id, true)
end

-- Original source @IVTemplateBase.lua, lines 388-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:EnableComponent]
IVTemplateBase.EnableComponent = function(self, id, bEnable, bReturn2GlobalRegisterIfDisable)
  local component = self:GetComponent(id)
  if isinvalid(component) then
    return component
  end
  component:EnableComponent(bEnable)
  bReturn2GlobalRegisterIfDisable = setdefault(bReturn2GlobalRegisterIfDisable, false)
  if not bEnable and bReturn2GlobalRegisterIfDisable then
    self:ClearComponent(id)
  end
  return component
end

-- Original source @IVTemplateBase.lua, lines 404-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:IsComponentEnabled]
IVTemplateBase.IsComponentEnabled = function(self, id)
  local component = self:GetComponent(id)
  if isinvalid(component) then
    return false
  end
  return component._bEnabled
end

-- Original source @IVTemplateBase.lua, lines 412-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:ClearGlobalRegisterComponents]
IVTemplateBase.ClearGlobalRegisterComponents = function(self)
  for key, value in pairs(self._componentsRefrence) do
    self._itemComponents[key] = nil
  end
  CommonRegisterUIView.ClearGlobalRegisterComponents(self)
end

-- Original source @IVTemplateBase.lua, lines 419-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:RefreshComponent]
IVTemplateBase.RefreshComponent = function(self, id)
  local component = self:GetComponent(id)
  if component and component:IsEnabled() then
    component:RefreshComponent()
  end
end

-- Original source @IVTemplateBase.lua, lines 426-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:ItemViewOnHover]
IVTemplateBase.ItemViewOnHover = function(self)
  if self._hoverWidget then
    self._hoverWidget:Visible()
  end
end

-- Original source @IVTemplateBase.lua, lines 433-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:ItemViewOnUnHover]
IVTemplateBase.ItemViewOnUnHover = function(self)
  if self._hoverWidget then
    self._hoverWidget:Collapsed()
  end
end

-- Original source @IVTemplateBase.lua, lines 440-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:InitItem]
IVTemplateBase.InitItem = function(self, item)
  self.item = item
  if item then
    for id, component in pairs(self._itemComponents) do
      component:BindItem(item)
    end
    self:RefreshView()
  else
    for id, component in pairs(self._itemComponents) do
      if component.OnLoseItem then
        component:OnLoseItem()
      end
    end
  end
end

-- Original source @IVTemplateBase.lua, lines 459-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:InitSlotView]
IVTemplateBase.InitSlotView = function(self, slotView)
  if IsHD() then
    self.slotView = slotView
  end
end

-- Original source @IVTemplateBase.lua, lines 466-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:AddCommercializeShadingComp]
IVTemplateBase.AddCommercializeShadingComp = function(self)
  self:AddCommercializeShadingCompInternal()
end

-- Original source @IVTemplateBase.lua, lines 470-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:AddCommercializeShadingCompInternal]
IVTemplateBase.AddCommercializeShadingCompInternal = function(self)
  if self.item and self.item.commercializeType > 0 then
    local commercializeComp = self:FindOrAdd(EComp.CommercializeShading, UIName2ID.IVCommercializeShadingComponent, EIVSlotPos.BgLayer, EIVCompOrder.DefaultOrder)
    commercializeComp:RefreshComponent()
  end
end

-- Original source @IVTemplateBase.lua, lines 477-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:BindPostRefreshFunc]
IVTemplateBase.BindPostRefreshFunc = function(self, fPostRefreshFunc)
  self._fPostRefreshFunc = fPostRefreshFunc
end

-- Original source @IVTemplateBase.lua, lines 481-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:BindCustomOnClicked]
IVTemplateBase.BindCustomOnClicked = function(self, fOnClicked, caller, ...)
  if fOnClicked then
    self:Visible()
    local cb = SafeCallBack(fOnClicked, caller, ...)
    
    function self.OnClicked()
      LogUtil.LogWarning("[finnywxu] CLICKED ", self.__cppinst)
      cb()
    end
    
    self:SetCppValue("bHandleClick", true)
  end
end

-- Original source @IVTemplateBase.lua, lines 494-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:UnBindCustomOnClicked]
IVTemplateBase.UnBindCustomOnClicked = function(self)
  if not hasdestroy(self) then
    self:HitTestInvisible()
    self:SetCppValue("bHandleClick", false)
  end
end

-- Original source @IVTemplateBase.lua, lines 501-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:RefreshView]
IVTemplateBase.RefreshView = function(self)
  for id, component in pairs(self._itemComponents) do
    if component:IsEnabled() then
      component:RefreshComponent()
    end
  end
  if self._fPostRefreshFunc then
    self._fPostRefreshFunc(self)
  end
end

-- Original source @IVTemplateBase.lua, lines 513-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetAnchorIfOverFlow]
IVTemplateBase.SetAnchorIfOverFlow = function(self)
  if not self:GetComponent(EComp.TextQuality) then
    return
  end
  if not self._needUpdateText then
    Facade.LuaFramingManager:RegisterFrameTask(self._SetAnchorFunc, self)
    self._needUpdateText = true
    Timer.DelayCall(0.1, function()
      self._needUpdateText = false
    end)
  end
end

-- Original source @IVTemplateBase.lua, lines 530-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_SetAnchorFunc]
IVTemplateBase.SetAnchorFunc = function(self)
  local nameComp = self:GetComponent(EComp.TextQuality)
  if hasdestroy(nameComp) then
    return
  end
  local compSize = nameComp:GetCompSize().X
  local compSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(nameComp)
  local widgetWidth
  if self.GetCachedGeometry then
    local widgetGeometry = self:GetCachedGeometry()
    widgetWidth = widgetGeometry and widgetGeometry:GetLocalSize().X
  end
  if compSize and compSize ~= 0 and (widgetWidth or widgetWidth ~= 0) then
    self.timeHandel = Timer.DelayCall(0.1, function()
      self:SetAnchorIfOverFlowByFrame()
    end)
  else
    Facade.LuaFramingManager:RegisterFrameTask(self._SetAnchorFunc, self)
  end
end

-- Original source @IVTemplateBase.lua, lines 553-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetAnchorIfOverFlowByFrame]
IVTemplateBase.SetAnchorIfOverFlowByFrame = function(self)
  local nameComp = self:GetComponent(EComp.TextQuality)
  if hasdestroy(nameComp) then
    return
  end
  local compSize = nameComp:GetCompSize().X
  local compSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(nameComp)
  local widgetWidth, widgetLenth
  if self.GetCachedGeometry then
    local widgetGeometry = self:GetCachedGeometry()
    widgetWidth = widgetGeometry and widgetGeometry:GetLocalSize().X
    widgetLenth = widgetGeometry and widgetGeometry:GetLocalSize().Y
  end
  local topleftInfo = Module.CommonWidget.Field:_GetCompPositionInfo(self.itemviewMode)
  local anchor = FAnchors()
  local margin = FMargin(0, 0, 0, 0)
  if compSize and 0 < compSize and widgetWidth and 0 < widgetWidth and compSize > widgetWidth - 56 then
    nameComp:SetEllipsis(true)
    if topleftInfo[5] then
      anchor.Minimum = FVector2D(topleftInfo[5].Anchors.Minimum.X, topleftInfo[5].Anchors.Minimum.Y)
      anchor.Maximum = FVector2D(topleftInfo[5].Anchors.Maximum.X, topleftInfo[5].Anchors.Maximum.Y)
      margin = FMargin(topleftInfo[5].Offset.Left, topleftInfo[5].Offset.Top, topleftInfo[5].Offset.Right, topleftInfo[5].Offset.Bottom)
    end
    compSlot:SetAnchors(anchor)
    compSlot:SetOffsets(margin)
  else
    nameComp:SetEllipsis(false)
    if topleftInfo[1] then
      anchor.Minimum = FVector2D(topleftInfo[1].Anchors.Minimum.X, topleftInfo[1].Anchors.Minimum.Y)
      anchor.Maximum = FVector2D(topleftInfo[1].Anchors.Maximum.X, topleftInfo[1].Anchors.Maximum.Y)
      margin = FMargin(topleftInfo[1].Offset.Left, topleftInfo[1].Offset.Top, topleftInfo[1].Offset.Right, topleftInfo[1].Offset.Bottom)
    end
    compSlot:SetAnchors(anchor)
    compSlot:SetOffsets(margin)
  end
end

-- Original source @IVTemplateBase.lua, lines 609-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:UpdateComponentFromItemID]
IVTemplateBase.UpdateComponentFromItemID = function(self, itemID)
  for id, component in pairs(self._itemComponents) do
    if component:IsEnabled() then
      component:UpdateComponentFromItemID(itemID)
    end
  end
end

-- Original source @IVTemplateBase.lua, lines 625-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetHandleDrag]
IVTemplateBase.SetHandleDrag = function(self, bHandleDrag)
  self:SetCppValue("bHandleDrag", bHandleDrag)
end

-- Original source @IVTemplateBase.lua, lines 629-631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetHandleDoubleClick]
IVTemplateBase.SetHandleDoubleClick = function(self, bHandleDoubleClick)
  self:SetCppValue("bHandleDoubleClick", bHandleDoubleClick)
end

-- Original source @IVTemplateBase.lua, lines 633-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetHandleClickR]
IVTemplateBase.SetHandleClickR = function(self, bHandleClickR)
  self:SetCppValue("bHandleClickR", bHandleClickR)
end

-- Original source @IVTemplateBase.lua, lines 637-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetHandleClickMid]
IVTemplateBase.SetHandleClickMid = function(self, bHandleClickMid)
  self:SetCppValue("bHandleClickMid", bHandleClickMid)
end

-- Original source @IVTemplateBase.lua, lines 641-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetRootSize]
IVTemplateBase.SetRootSize = function(self, width, height)
  if self.wtRootSizeBox then
    self.wtRootSizeBox:SetWidthOverride(width)
    self.wtRootSizeBox:SetHeightOverride(height)
  end
  if self.SetSize then
    self:SetSize(width, height)
  end
end

-- Original source @IVTemplateBase.lua, lines 652-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:ChangeDefaultMode]
IVTemplateBase.ChangeDefaultMode = function(self, itemviewMode)
  self.itemviewMode = setdefault(itemviewMode, self.itemviewMode)
  for _, component in pairs(self._itemComponents) do
    component:GetItemViewMode(self.itemviewMode)
  end
end

-- Original source @IVTemplateBase.lua, lines 661-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:ChangeDefaultSize]
IVTemplateBase.ChangeDefaultSize = function(self, Size)
  self:SetRootSize(Size.X, Size.Y)
end

-- Original source @IVTemplateBase.lua, lines 665-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:PlayCommonAnim]
IVTemplateBase.PlayCommonAnim = function(self, animName, index)
  index = setdefault(index, 0)
  if self[animName] then
    self:Collapsed()
    local delay = self[animName]:GetEndTime()
    Timer.DelayCall(delay * index, function()
      self:PlayAnimationForward(self[animName], 1.0, true)
      self:Visible()
    end, self)
  end
end

-- Original source @IVTemplateBase.lua, lines 678-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:UseOriginalSkin]
IVTemplateBase.UseOriginalSkin = function(self)
  local iconComponent = self._itemComponents[EComp.ItemIcon]
  if iconComponent and iconComponent.SetUseOriginalSkin then
    iconComponent:SetUseOriginalSkin()
  end
end

-- Original source @IVTemplateBase.lua, lines 685-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:GetRTIParamData]
IVTemplateBase.GetRTIParamData = function(self)
  local iconComponent = self._itemComponents[EComp.ItemIcon]
  if iconComponent then
    return iconComponent.RTIParamData
  end
end

-- Original source @IVTemplateBase.lua, lines 698-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:GetSlotByPos]
IVTemplateBase.GetSlotByPos = function(self, pos)
  local slot = self._posMapping[pos]
  return slot
end

-- Original source @IVTemplateBase.lua, lines 706-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetPosOrder]
IVTemplateBase.SetPosOrder = function(self, pos, order)
  local slot = self:GetSlotByPos(pos)
  if slot then
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(slot)
    if canvasSlot then
      canvasSlot:SetZOrder(order)
    end
  end
end

-- Original source @IVTemplateBase.lua, lines 716-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_InitSlotMapping]
IVTemplateBase.InitSlotMapping = function(self)
  local slotItemView = self.WBP_SlotItemView
  if slotItemView then
    self._posMapping[EIVSlotPos.BgLayer] = slotItemView.Slot_Bg
    self._posMapping[EIVSlotPos.IconLayer] = slotItemView.Slot_Icon
    self._posMapping[EIVSlotPos.BorderLayer] = slotItemView.Slot_Border
    self._posMapping[EIVSlotPos.BottomLeft] = slotItemView.Slot_L0
    self._posMapping[EIVSlotPos.BottomRight] = slotItemView.Slot_R0
    self._posMapping[EIVSlotPos.TopLeft] = slotItemView.Slot_L1
    self._posMapping[EIVSlotPos.TopRight] = slotItemView.Slot_R1
    self._posMapping[EIVSlotPos.MaskLayer] = slotItemView.Slot_Mask
    self._posMapping[EIVSlotPos.StateLayer] = slotItemView.Slot_State
    self._posMapping[EIVSlotPos.Extra] = slotItemView.Slot_Extra
  else
    self.itemviewPanel = self:Wnd("ItemViewPanel", UIWidgetBase)
    self.wtRootSizeBox = self:Wnd("wtRootSizeBox", UISizeBox)
  end
end

-- Original source @IVTemplateBase.lua, lines 735-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_InitRootSize]
IVTemplateBase.InitRootSize = function(self)
  local slotItemView = self.WBP_SlotItemView
  if slotItemView then
    self._wtRootSizeBox = slotItemView.wtRootSizeBox
  end
end

-- Original source @IVTemplateBase.lua, lines 742-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_RemoveSlot]
IVTemplateBase.RemoveSlot = function(self)
  self._posMapping = nil
  self._wtRootSizeBox = nil
end

-- Original source @IVTemplateBase.lua, lines 747-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_ChangeModeBySize]
IVTemplateBase.ChangeModeBySize = function(self)
  if self.wtRootSizeBox then
    local width, height = self.wtRootSizeBox.widthOverride, self.wtRootSizeBox.heightOverride
    for style, config in ipairs(CommonWidgetField.itemviewConfig) do
      if width == config.BoxSize.X and height == config.BoxSize.Y then
        return style
      end
    end
    return
  end
end

-- Original source @IVTemplateBase.lua, lines 759-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_IsCommonItemWidget]
IVTemplateBase.IsCommonItemWidget = function(self)
  return self.itemviewMode == CommonWidgetConfig.EIVItemViewMode.CommonViewItemView or self.itemviewMode == CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewA or self.itemviewMode == CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewB or self.itemviewMode == CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewC
end

-- Original source @IVTemplateBase.lua, lines 766-802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:_ChangeComponentPos]
IVTemplateBase.ChangeComponentPos = function(self, component)
  local posInfo = component:GetComponentPos()
  local compPositionInfo = Module.CommonWidget.Field:GetCompPositionInfo(self.itemviewMode)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(component)
  if posInfo == EIVSlotPos.TopLeft then
    local topleftInfo = compPositionInfo[1]
    if topleftInfo then
      canvasSlot:SetAnchors(topleftInfo.Anchors)
      canvasSlot:SetOffsets(topleftInfo.Offset)
      canvasSlot:SetAlignment(topleftInfo.Alignment)
    end
  elseif posInfo == EIVSlotPos.TopRight then
    local toprightInfo = compPositionInfo[2]
    if toprightInfo then
      canvasSlot:SetAnchors(toprightInfo.Anchors)
      canvasSlot:SetOffsets(toprightInfo.Offset)
      canvasSlot:SetAlignment(toprightInfo.Alignment)
    end
  elseif posInfo == EIVSlotPos.BottomLeft then
    local bottomleftInfo = compPositionInfo[3]
    if bottomleftInfo then
      canvasSlot:SetAnchors(bottomleftInfo.Anchors)
      canvasSlot:SetOffsets(bottomleftInfo.Offset)
      canvasSlot:SetAlignment(bottomleftInfo.Alignment)
    end
  elseif posInfo == EIVSlotPos.BottomRight then
    local bottomrightInfo = compPositionInfo[4]
    if bottomrightInfo then
      canvasSlot:SetAnchors(bottomrightInfo.Anchors)
      canvasSlot:SetOffsets(bottomrightInfo.Offset)
      canvasSlot:SetAlignment(bottomrightInfo.Alignment)
    end
  end
end

-- Original source @IVTemplateBase.lua, lines 807-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVTemplateBase][string:SetCommonHoverBgHideFreeAnalogCursorHideFocusContentRoot]
IVTemplateBase.SetCommonHoverBgHideFreeAnalogCursorHideFocusContentRoot = function(self, bHideFreeAnalogCursorHideFocusContentRoot)
  if isvalid(self) and isvalid(self.WBP_CommonHoverBg) and self.WBP_CommonHoverBg.SetHideFreeAnalogCursorHideFocusContentRoot then
    self.WBP_CommonHoverBg:SetHideFreeAnalogCursorHideFocusContentRoot(bHideFreeAnalogCursorHideFocusContentRoot)
  end
end

return IVTemplateBase
