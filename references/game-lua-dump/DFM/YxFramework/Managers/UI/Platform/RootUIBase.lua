-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Platform.RootUIBase
-- Debug sources: @RootUIBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RootUIBase = {}

-- Original source @RootUIBase.lua, lines 39-86.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:Ctor]
RootUIBase.Ctor = function(self)
  self:SetIsIgnoreWorldForceGc(true)
  self._curSafePadding = FMargin(0, 0, 0, 0)
  self._wtCanvasFrameGod = self:Wnd("wtCanvasPanel_God", UIWidgetBase)
  self._wtSafeZone_Frame = self:Wnd("wtSafeZone_Frame", UIWidgetBase)
  self._wtCanvasFrameRoot = self:Wnd("wtCanvasPanel_Root", UIWidgetBase)
  self._wtPlatformPaddingForContent = self:Wnd("wtPlatformPaddingBox_Content", UIWidgetBase)
  self._wtCanvasFrameLayerHUD_ScreenEffect = self:Wnd("wtCanvasPanelLayer_HUD_ScreenEffect", UIWidgetBase)
  self._wtCanvasFrameLayerHUD_Mark = self:Wnd("wtCanvasPanelLayer_HUD_Mark", UIWidgetBase)
  self._wtCanvasFrameLayerHUD_Common = self:Wnd("wtCanvasPanelLayer_HUD_Common", UIWidgetBase)
  self._wtCanvasFrameLayerHUD_Hint = self:Wnd("wtCanvasPanelLayer_HUD_Hint", UIWidgetBase)
  self._wtCanvasFrameLayerHUD_Feedback = self:Wnd("wtCanvasPanelLayer_HUD_Feedback", UIWidgetBase)
  self._wtCanvasFrameLayerHUD_Touch = self:Wnd("wtCanvasPanelLayer_HUD_Touch", UIWidgetBase)
  self._wtCanvasFrameLayerHUD_Popup = self:Wnd("wtCanvasPanelLayer_HUD_Popup", UIWidgetBase)
  self._wtCanvasFrameLayerHUD_LargePopup = self:Wnd("wtCanvasPanelLayer_HUD_LargePopup", UIWidgetBase)
  self._wtCanvasFrameLayerBackRoot = self:Wnd("wtCanvasPanelLayer_BackRoot", UIWidgetBase)
  self._wtCanvasFrameLayerScene = self:Wnd("wtCanvasPanelLayer_Scene", UIWidgetBase)
  self._wtCanvasFrameLayerRoot = self:Wnd("wtCanvasPanelLayer_Root", UIWidgetBase)
  self._wtCanvasFrameLayerStack = self:Wnd("wtCanvasPanelLayer_Stack", UIWidgetBase)
  self._wtCanvasFrameLayerTop = self:Wnd("wtCanvasPanelLayer_Top", UIWidgetBase)
  self._wtCanvasFrameLayerLoading = self:Wnd("wtCanvasFrameLayer_Loading", UIWidgetBase)
  self._wtCanvasFrameLayerPop = self:Wnd("wtCanvasPanelLayer_Pop", UIWidgetBase)
  self._wtCanvasFrameLayerTip = self:Wnd("wtCanvasPanelLayer_Tip", UIWidgetBase)
  self._wtCanvasFrameLayerMask = self:Wnd("wtCanvasPanelLayer_Mask", UIWidgetBase)
  self._wtCanvasFrameLayerAdmin = self:Wnd("wtCanvasPanelLayer_Admin", UIWidgetBase)
  self._wtCanvasFrameLayerWatermark = self:Wnd("wtCanvasPanelLayer_Watermark", UIWidgetBase)
  self:SetCppValue("bInterceptPreviewMouse", false)
  self:SetCppValue("bSwallowClick", false)
end

-- Original source @RootUIBase.lua, lines 88-91.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:OnOpen]
RootUIBase.OnOpen = function(self)
  self.bIsFocusable = false
  self:SetCppValue("bSwallowClick", false)
end

-- Original source @RootUIBase.lua, lines 96-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:GetFrameLayerContiner]
RootUIBase.GetFrameLayerContiner = function(self, layerType)
  local LayerName = MapUILayer2Name[layerType]
  local layerContainer = self["_wtCanvasFrameLayer" .. LayerName]
  return layerContainer
end

-- Original source @RootUIBase.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:GetRootSafeZone]
RootUIBase.GetRootSafeZone = function(self)
  return self._wtSafeZone_Frame
end

-- Original source @RootUIBase.lua, lines 106-115.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:CheckIsFrameContainer]
RootUIBase.CheckIsFrameContainer = function(self, checkParent)
  local bContainer = false
  for _, layerType in pairs(EUILayer) do
    if checkParent == self:GetFrameLayerContiner(layerType) then
      bContainer = true
      return bContainer
    end
  end
  return bContainer
end

-- Original source @RootUIBase.lua, lines 121-127.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:GetInjectionList]
RootUIBase.GetInjectionList = function(self)
  local list = LuaUIBaseView.GetInjectionList(self) or {}
  table.append(list, {
    "AddToPersistentFrameLayer"
  })
  return list
end

-- Original source @RootUIBase.lua, lines 143-151.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:Imp_AddToPersistentFrameLayer]
RootUIBase.Imp_AddToPersistentFrameLayer = function(self, uiIns, zOrder, uiLayer)
  logframe("RootUIBase:Imp_AddToPersistentFrameLayer(uiIns, uiLayer, zOrder) Loading")
  Facade.UIManager:AddToFrameRoot(uiIns, zOrder, uiLayer)
  return true
end

-- Original source @RootUIBase.lua, lines 156-180.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:AddToFrameLayer]
RootUIBase.AddToFrameLayer = function(self, uiIns, zOrder, layerType)
  if not PlatformLogic.IsOutOfAreaType(layerType) then
    local layerContainer = self:GetFrameLayerContiner(layerType)
    if layerContainer and not hasdestroy(layerContainer) and isvalid(uiIns) and not hasdestroy(uiIns) then
      layerContainer:AddChild(uiIns)
    end
    if PlatformLogic.IsForceAreaType(layerType) and uiIns.SetFocus then
      uiIns:SetFocus()
    end
  end
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(uiIns)
  if canvasSlot then
    canvasSlot:SetZOrder(zOrder)
    canvasSlot:SetLayout(PlatformLogic.anchorData)
  else
    logerror("RootUIBase:AddToFrameLayer(uiIns, zOrder, layerType) canvasSlot is nil", uiIns, zOrder, layerType)
  end
end

-- Original source @RootUIBase.lua, lines 185-204.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:SetZOrderInFrameLayer]
RootUIBase.SetZOrderInFrameLayer = function(self, uiIns, zOrder, newLayerType)
  if newLayerType then
    local uiSettings = uiIns:GetUISettings()
    if uiSettings and uiSettings.UILayer ~= newLayerType then
      return self:AddToFrameLayer(uiIns, zOrder, newLayerType)
    end
    if PlatformLogic.IsForceAreaType(newLayerType) and uiIns.SetFocus then
      uiIns:SetFocus()
    end
  end
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(uiIns)
  if canvasSlot then
    canvasSlot:SetZOrder(zOrder)
    canvasSlot:SetLayout(PlatformLogic.anchorData)
  else
    logerror("RootUIBase:SetZOrderInFrameLayer(uiIns, zOrder) uiIns isnt in RootUIBase", debug.traceback())
  end
end

-- Original source @RootUIBase.lua, lines 206-230.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:ClearFrameCanvas]
RootUIBase.ClearFrameCanvas = function(self)
  for _, layerType in pairs(EUILayer) do
    local hudLayerList = {
      EUILayer.HUD,
      EUILayer.HUD_ScreenEffect,
      EUILayer.HUD_Mark,
      EUILayer.HUD_Common,
      EUILayer.HUD_Hint,
      EUILayer.HUD_Feedback,
      EUILayer.HUD_Touch,
      EUILayer.HUD_Popup,
      EUILayer.HUD_LargePopup,
      EUILayer.Loading,
      EUILayer.Admin
    }
    if not table.contains(hudLayerList, layerType) then
      local layerContainer = self:GetFrameLayerContiner(layerType)
      PlatformLogic.ClearFrameContainer(layerContainer, nil)
    end
  end
  rawset(self, "_childWidgets", {})
  rawset(self, "_wndWidgets", {})
end

-- Original source @RootUIBase.lua, lines 235-251.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:InitSafeZone]
RootUIBase.InitSafeZone = function(self)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  if safePadding and safePaddingScale and spillOverPadding then
    logwarning("RootUIBase:InitSafeZone() safePadding:", "Left:", safePadding.X, "Right:", safePadding.Z, "Top:", safePadding.Y, "Bottom:", safePadding.W, " | safePaddingScale: X:", safePaddingScale.X, "Y:", safePaddingScale.Y, " | spillOverPadding: Left:", spillOverPadding.X, "Right:", spillOverPadding.Z, "Top:", spillOverPadding.Y, "Bottom:", spillOverPadding.W)
  end
  local newSafePadding = FMargin(safePadding.X, safePadding.Y, safePadding.Z, safePadding.W)
  self:ForceLayoutPrepass()
  self:FreshSafeZone()
  logwarning("RootUIBase:InitSafeZone() ** RootUpdate - FreshSafeZone ** 成功刷新 safePadding, Finished!")
  self._curSafePadding = newSafePadding
end

-- Original source @RootUIBase.lua, lines 253-271.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:ForceUpdateSafeZone]
RootUIBase.ForceUpdateSafeZone = function(self)
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  if safePadding and safePaddingScale and spillOverPadding then
    logwarning("RootUIBase:ForceUpdateSafeZone() safePadding:", "Left:", safePadding.X, "Right:", safePadding.Z, "Top:", safePadding.Y, "Bottom:", safePadding.W, " | safePaddingScale: X:", safePaddingScale.X, "Y:", safePaddingScale.Y, " | spillOverPadding: Left:", spillOverPadding.X, "Right:", spillOverPadding.Z, "Top:", spillOverPadding.Y, "Bottom:", spillOverPadding.W)
  end
  local newSafePadding = FMargin(safePadding.X, safePadding.Y, safePadding.Z, safePadding.W)
  self._wtSafeZone_Frame:InvalidateLayoutAndVolatility()
  self:FreshSafeZone()
  logwarning("RootUIBase:ForceUpdateSafeZone() ** RootUpdate - ForceUpdateSafeZone ** 成功刷新 safePadding, Finished!")
  self._curSafePadding = newSafePadding
end

-- Original source @RootUIBase.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:GetCurSafePadding]
RootUIBase.GetCurSafePadding = function(self)
  return self._curSafePadding
end

-- Original source @RootUIBase.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:Destroy]
RootUIBase.Destroy = function(self)
  logframe("[ Lua GC Debug ] ******* RootUIBase:Destroy() -> ", self, self._cname, self.__cppinst)
end

-- Original source @RootUIBase.lua, lines 285-287.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:SetIsInterceptPreviewMouse]
RootUIBase.SetIsInterceptPreviewMouse = function(self, bInterceptPreviewMouse)
  self:SetCppValue("bInterceptPreviewMouse", bInterceptPreviewMouse)
end

-- Original source @RootUIBase.lua, lines 289-291.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:OnPreviewMouseButtonDown]
RootUIBase.OnPreviewMouseButtonDown = function(self, InGeometry, InMouseEvent)
  loginfo("RootUIBase:OnPreviewMouseButtonDown(InGeometry, InMouseEvent)", InGeometry, InMouseEvent)
end

-- Original source @RootUIBase.lua, lines 296-299.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:AddChild_CallFromChild]
RootUIBase.AddChild_CallFromChild = function(self, childIns)
  self._childWidgets = rawget(self, "_childWidgets") or {}
  table.insert(self._childWidgets, childIns)
end

-- Original source @RootUIBase.lua, lines 301-306.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:RemoveChild_CallFromChild]
RootUIBase.RemoveChild_CallFromChild = function(self, childIns)
  local childWidgets = rawget(self, "_childWidgets")
  if childWidgets then
    table.removebyvalue(childWidgets, childIns)
  end
end

-- Original source @RootUIBase.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:PlayFrameAnim]
RootUIBase.PlayFrameAnim = function(self, frameAniType)
  self:PlayWidgetAnim(self[MapFrameAnimType2Name[frameAniType]])
end

-- Original source @RootUIBase.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:OnAnimStarted]
RootUIBase.OnAnimStarted = function(self, anim)
  self._wtSafeZone_Frame:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @RootUIBase.lua, lines 320-330.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:OnAnimFinished]
RootUIBase.OnAnimFinished = function(self, anim)
  local roomInAnim = self[MapFrameAnimType2Name[EFrameAnimType.RoomIn]]
  local fadeInAnim = self[MapFrameAnimType2Name[EFrameAnimType.FadeIn]]
  local roomOutAnim = self[MapFrameAnimType2Name[EFrameAnimType.RoomOut]]
  local fadeOutAnim = self[MapFrameAnimType2Name[EFrameAnimType.FadeOut]]
  if anim == roomInAnim or anim == fadeInAnim then
    self._wtSafeZone_Frame:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  elseif anim == roomOutAnim or anim == fadeOutAnim then
    self._wtSafeZone_Frame:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @RootUIBase.lua, lines 335-337.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:CommitTransition]
RootUIBase.CommitTransition = function(self, bEnter, ...)
  logwarning("Please check FrameRoot TransitionUI")
end

-- Original source @RootUIBase.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.RootUIBase][string:RollbackTransition]
RootUIBase.RollbackTransition = function(self, ...)
  logwarning("Please check FrameRoot TransitionUI")
end

return RootUIBase
