-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel
-- Debug sources: @KeyInMapPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyInMapPanel = {}

-- Original source @KeyInMapPanel.lua, lines 12-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:Ctor]
KeyInMapPanel.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnClosePanelBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:SetIsNeedBlock(false)
  self._wtMapNameText = self:Wnd("_wtMapNameText", UITextBlock)
  self._wMapImage = self:Wnd("wMapImage", UIImage)
  self.m_KeySelectAnim = self:Wnd("SelectAnimation", UIImage)
  self.m_KeyIconImage = self:Wnd("wtIconImage", UIImage)
  self._wtScaleMapSlider:SetVisibility(ESlateVisibility.Collapsed)
  self:Wnd("wtScaleUpBtn", UIButton):SetVisibility(ESlateVisibility.Collapsed)
  self:Wnd("wtScaleDownBtn", UIButton):SetVisibility(ESlateVisibility.Collapsed)
  self._wtMapCanvasPanel = self:Wnd("CanvasPanel_109", UIWidgetBase)
  local canvasSlot = UE.WidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMapCanvasPanel)
  self._mapSize = canvasSlot:GetSize()
  loginfo("Ruochen: map panel size is ss ", self._mapSize.X, self._mapSize.Y)
  self._bDraggingMap = false
  self._mapScaleMax = 4
  self._mapScaleMin = 1
  self._scaleBtnSliderStep = 0.1
  self._mapCurrentScale = 0
  self._mapScaleRange = 0
end

-- Original source @KeyInMapPanel.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:_OnSliderValueChanged]
KeyInMapPanel.OnSliderValueChanged = function(self, value)
  local scale = self._mapScaleMin + self._mapScaleRange * value
  self:_ChangeMapScale(scale)
end

-- Original source @KeyInMapPanel.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:_OnScaleUpBtnClicked]
KeyInMapPanel.OnScaleUpBtnClicked = function(self)
  local scale = math.min(self._mapScaleMax, self._mapCurrentScale + self._scaleBtnSliderStep)
  self:_ChangeMapScale(scale)
end

-- Original source @KeyInMapPanel.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:_OnScaleDownBtnClicked]
KeyInMapPanel.OnScaleDownBtnClicked = function(self)
  local scale = math.max(self._mapScaleMin, self._mapCurrentScale - self._scaleBtnSliderStep)
  self:_ChangeMapScale(scale)
end

-- Original source @KeyInMapPanel.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:_OnClosePanelBtnClicked]
KeyInMapPanel.OnClosePanelBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @KeyInMapPanel.lua, lines 70-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:OnNativeOnTouchStarted]
KeyInMapPanel.OnNativeOnTouchStarted = function(self, inGeometry, inGestureEvent)
  loginfo("ruochen: KeyPanel: OnNativeOnTouchStarted")
  local absolutePoint = inGestureEvent:GetScreenSpacePosition()
  local mapCanvasGeo = self._wtMapCanvasPanel:GetCachedGeometry()
  local mapCanvasSize = mapCanvasGeo:GetLocalSize()
  local panelLocalPosition = UE.SlateBlueprintLibrary.AbsoluteToLocal(mapCanvasGeo, absolutePoint)
  local panelTargetBox = FBox2D(FVector2D(0, 0), FVector2D(mapCanvasSize.X, mapCanvasSize.Y))
  if panelTargetBox:IsInside(panelLocalPosition) then
    loginfo("ruochen: KeyPanel: Touch is inside map canvas")
    self._bDraggingMap = true
    self._dragPos = absolutePoint
  end
end

-- Original source @KeyInMapPanel.lua, lines 85-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:OnNativeOnTouchMoved]
KeyInMapPanel.OnNativeOnTouchMoved = function(self, inGeometry, inGestureEvent)
  loginfo("ruochen: KeyPanel: OnNativeOnTouchMoved")
  if self._bDraggingMap then
    local absolutePoint = inGestureEvent:GetScreenSpacePosition()
    local moveDelta = absolutePoint - self._dragPos
    self._wMapImage:SetRenderTranslation(self._wMapImage.RenderTransform.Translation + moveDelta)
    self._wtKeyIconCanvas:SetRenderTranslation(self._wtKeyIconCanvas.RenderTransform.Translation + moveDelta)
    self._dragPos = absolutePoint
  end
end

-- Original source @KeyInMapPanel.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:OnNativeOnTouchEnded]
KeyInMapPanel.OnNativeOnTouchEnded = function(self, inGeometry, inGestureEvent)
  loginfo("ruochen: KeyPanel: OnNativeOnTouchEnded")
  self._bDraggingMap = false
end

-- Original source @KeyInMapPanel.lua, lines 104-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:OnNavBack]
KeyInMapPanel.OnNavBack = function(self)
  self:_OnClosePanelBtnClicked()
  return true
end

-- Original source @KeyInMapPanel.lua, lines 110-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:OnNativeOnMouseButtonDown]
KeyInMapPanel.OnNativeOnMouseButtonDown = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    loginfo("ruochen: KeyPanel: OnNativeOnTouchStarted")
    local absolutePoint = inGestureEvent:GetScreenSpacePosition()
    local mapCanvasGeo = self._wtMapCanvasPanel:GetCachedGeometry()
    local mapCanvasSize = mapCanvasGeo:GetLocalSize()
    local panelLocalPosition = UE.SlateBlueprintLibrary.AbsoluteToLocal(mapCanvasGeo, absolutePoint)
    local panelTargetBox = FBox2D(FVector2D(0, 0), FVector2D(mapCanvasSize.X, mapCanvasSize.Y))
    if panelTargetBox:IsInside(panelLocalPosition) then
      loginfo("ruochen: KeyPanel: Touch is inside map canvas")
      self._dragPos = absolutePoint
    end
  end
end

-- Original source @KeyInMapPanel.lua, lines 127-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:OnNativeOnMouseMove]
KeyInMapPanel.OnNativeOnMouseMove = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    loginfo("ruochen: KeyPanel: OnNativeOnTouchMoved")
    if self._bDraggingMap then
      local absolutePoint = inGestureEvent:GetScreenSpacePosition()
      local moveDelta = absolutePoint - self._dragPos
      self._wMapImage:SetRenderTranslation(self._wMapImage.RenderTransform.Translation + moveDelta)
      self._wtKeyIconCanvas:SetRenderTranslation(self._wtKeyIconCanvas.RenderTransform.Translation + moveDelta)
      self._dragPos = absolutePoint
    end
  end
end

-- Original source @KeyInMapPanel.lua, lines 143-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:OnNativeOnMouseButtonUp]
KeyInMapPanel.OnNativeOnMouseButtonUp = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    loginfo("ruochen: KeyPanel: OnNativeOnTouchEnded")
    self._bDraggingMap = false
  end
end

-- Original source @KeyInMapPanel.lua, lines 153-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:_ChangeMapScale]
KeyInMapPanel.ChangeMapScale = function(self, scale)
  local scaleMapSize = self._wMapImage.Brush.ImageSize.X * scale
  local imageToWorldSizeRatio = FVector2D(scaleMapSize / self._worldExtent.X / 2, scaleMapSize / self._worldExtent.Y / 2)
  local imageVector = FVector2D(self._key2WorldCenter.X * imageToWorldSizeRatio.X, self._key2WorldCenter.Y * imageToWorldSizeRatio.Y)
  self:_ApplyScale(scale)
  local MapSize = self._mapSize
  local XAlignDiff = 0
  if imageVector.X - scaleMapSize / 2 > 0 then
    XAlignDiff = -(imageVector.X - scaleMapSize / 2)
  elseif scaleMapSize / 2 - MapSize.X / 2 + imageVector.X < 0 then
    XAlignDiff = -(scaleMapSize / 2 - MapSize.X / 2 + imageVector.X)
  end
  if scaleMapSize < MapSize.X then
    local XSizeDiff = MapSize.X - scaleMapSize
    XAlignDiff = XAlignDiff - XSizeDiff / 2
  end
  local YAlignDiff = 0
  if imageVector.Y - scaleMapSize / 2 > 0 then
    YAlignDiff = -(imageVector.Y - scaleMapSize / 2)
  elseif scaleMapSize / 2 - MapSize.Y / 2 + imageVector.Y < 0 then
    YAlignDiff = -(scaleMapSize / 2 - MapSize.Y / 2 + imageVector.Y)
  end
  imageVector.X = imageVector.X + XAlignDiff
  imageVector.Y = imageVector.Y + YAlignDiff
  self._wMapImage:SetRenderTranslation(imageVector)
  self._wtKeyIconCanvas:SetRenderTranslation(FVector2D(XAlignDiff, YAlignDiff))
end

-- Original source @KeyInMapPanel.lua, lines 203-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:_ApplyScale]
KeyInMapPanel.ApplyScale = function(self, scale)
  self._mapCurrentScale = scale
  self._wMapImage:SetRenderScale(FVector2D(scale, scale))
  self._wtScaleMapSlider:SetValue((self._mapCurrentScale - self._mapScaleMin) / self._mapScaleRange)
end

-- Original source @KeyInMapPanel.lua, lines 210-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.KeyInMapPanel][string:InitMapPanel]
KeyInMapPanel.InitMapPanel = function(self, mapPath, worldExtent, worldCenter, rotationType, keyLocation, keyName, mapName)
  self._wMapImage:AsyncSetImagePath(mapPath, false)
  self._wtCommonPopWinV2:SetTitle(keyName)
  self._worldExtent = worldExtent
  self._worldCenter = worldCenter
  self._keyLocation = keyLocation
  self._wtMapNameText:SetText(mapName)
  self._mapScaleRange = self._mapScaleMax - self._mapScaleMin
  self._mapCurrentScale = self._mapScaleMax
  self._wtScaleMapSlider:SetValue(1)
  self._key2WorldCenter = FVector2D(worldCenter.X - self._keyLocation.X, worldCenter.Y - self._keyLocation.Y)
  local InUVSwap = 0
  local InUReverse = 0
  local InVReverse = 0
  if rotationType == 0 then
    InUVSwap = 0
    InUReverse = 0
    InVReverse = 0
  elseif rotationType == 1 then
    InUVSwap = 1
    InUReverse = 1
    InVReverse = 0
    self._wMapImage:SetRenderTransformAngle(90)
  elseif rotationType == 2 then
    InUVSwap = 1
    InUReverse = 0
    InVReverse = 1
    self._wMapImage:SetRenderTransformAngle(-90)
  end
  if InUReverse == 1 then
    self._key2WorldCenter.Y = -self._key2WorldCenter.Y
  end
  if InVReverse == 1 then
    self._key2WorldCenter.X = -self._key2WorldCenter.X
  end
  if InUVSwap == 1 then
    local swapElement = self._key2WorldCenter.X
    self._key2WorldCenter.X = self._key2WorldCenter.Y
    self._key2WorldCenter.Y = swapElement
  end
  self:_ChangeMapScale(self._mapScaleMax)
end

return KeyInMapPanel
