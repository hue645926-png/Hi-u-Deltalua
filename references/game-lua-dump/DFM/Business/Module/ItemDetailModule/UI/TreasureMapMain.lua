-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain
-- Debug sources: @TreasureMapMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TreasureMapMain = {}

-- Original source @TreasureMapMain.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnNativeOnTouchStarted].<upvalue:xxww_>
TreasureMapMain.OnNativeOnTouchStarted = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @TreasureMapMain.lua, lines 16-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:Ctor]
TreasureMapMain.Ctor = function(self)
  xxww_("TreasureMapMain:Ctor ")
  self:_InitWidget()
  self._wFullImg = self:Wnd("FullImg", UIWidgetBase)
  self._wimage = self._wFullImg:Wnd("Image_64", UIImage)
end

-- Original source @TreasureMapMain.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnOpen]
TreasureMapMain.OnOpen = function(self)
end

-- Original source @TreasureMapMain.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnShow]
TreasureMapMain.OnShow = function(self)
  PartsDisplayTool.DestroyTickRotateModel()
  PartsDisplayTool.CloseLookAndMoveInput()
end

-- Original source @TreasureMapMain.lua, lines 33-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:_InitWidget]
TreasureMapMain.InitWidget = function(self)
  self._wItemNameTB = self:Wnd("ItemNameTB", UITextBlock)
  self._wBgCloseBtn = self:Wnd("BgCloseBtn", UIButton):Event("OnClicked", self._OnBgCloseBtnClick, self)
  self._bIsFrontEnd = true
  self._wBlurImg = self:Wnd("BackgroundBlur_118", UIWidgetBase)
end

-- Original source @TreasureMapMain.lua, lines 40-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:_OnBgCloseBtnClick]
TreasureMapMain.OnBgCloseBtnClick = function(self)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    PartsDisplayTool.OpenLookAndMoveInput()
    ULuaExtension.DestroyPartsDisplayActor(self)
  end
  Module.ItemDetail.Config.evtTreasureMapClose:Invoke()
  Facade.UIManager:CloseUI(self)
end

-- Original source @TreasureMapMain.lua, lines 49-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnInitExtraData]
TreasureMapMain.OnInitExtraData = function(self, Item)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    self._wBlurImg:Collapsed()
    ULuaExtension.CreatePartsDisplayActor(self)
  end
  PartsDisplayTool.CreateSceneCaptureAndChangeDynamicMaterial(self._wimage, true, Facade.GameFlowManager:CheckIsInFrontEnd(), Item.id)
  PartsDisplayTool.RefreshPartsDisplayObj(Item)
  local itemName = Item.name or "Name异常，请查看"
  self._wItemNameTB:SetText(itemName)
  self._bIsFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
end

-- Original source @TreasureMapMain.lua, lines 66-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnNativeOnTouchStarted]
TreasureMapMain.OnNativeOnTouchStarted__L66_74 = function(self, InGeometry, InGestureEvent)
  xxww_("ItemDetailViewFull:OnNativeOnTouchStarted")
  local absolutePoint = InGestureEvent:GetScreenSpacePosition()
  local rootGeometry = self:GetCachedGeometry()
  local tmpInitPos = rootGeometry:AbsoluteToLocal(absolutePoint)
  self._posX = tmpInitPos.X
  self._posY = tmpInitPos.Y
  PartsDisplayTool.GetVectorDistance()
end

-- Original source @TreasureMapMain.lua, lines 76-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnNativeOnTouchMoved]
TreasureMapMain.OnNativeOnTouchMoved = function(self, InGeometry, InGestureEvent)
  local absolutePoint = InGestureEvent:GetScreenSpacePosition()
  local rootGeometry = self:GetCachedGeometry()
  local targetPos = rootGeometry:AbsoluteToLocal(absolutePoint)
  local deltaPosX = self._posX - targetPos.X
  local deltaPosY = self._posY - targetPos.Y
  local deltaYaw = deltaPosX / 3.0
  local deltaRoll = deltaPosY / 3.0
  self._posX = targetPos.X
  self._posY = targetPos.Y
  PartsDisplayTool.RotateDisplayItemAllRound(deltaYaw, deltaRoll)
end

-- Original source @TreasureMapMain.lua, lines 90-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnNativeOnTouchEnded]
TreasureMapMain.OnNativeOnTouchEnded = function(self, InGeometry, InGestureEvent)
  xxww_("ItemDetailViewFull:OnNativeOnTouchEnded")
  local absolutePoint = InGestureEvent:GetScreenSpacePosition()
  local rootGeometry = self:GetCachedGeometry()
  local targetPos = rootGeometry:AbsoluteToLocal(absolutePoint)
end

-- Original source @TreasureMapMain.lua, lines 98-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnNativeOnMouseButtonDown]
TreasureMapMain.OnNativeOnMouseButtonDown = function(self, InGeometry, InGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(InGestureEvent) then
    xxww_("ItemDetailViewFull:OnNativeOnTouchStarted")
    local absolutePoint = InGestureEvent:GetScreenSpacePosition()
    local rootGeometry = self:GetCachedGeometry()
    local tmpInitPos = rootGeometry:AbsoluteToLocal(absolutePoint)
    self._posX = tmpInitPos.X
    self._posY = tmpInitPos.Y
    PartsDisplayTool.GetVectorDistance()
  end
end

-- Original source @TreasureMapMain.lua, lines 110-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnNativeOnMouseMove]
TreasureMapMain.OnNativeOnMouseMove = function(self, InGeometry, InGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(InGestureEvent) then
    local absolutePoint = InGestureEvent:GetScreenSpacePosition()
    local rootGeometry = self:GetCachedGeometry()
    local targetPos = rootGeometry:AbsoluteToLocal(absolutePoint)
    local deltaPosX = self._posX - targetPos.X
    local deltaPosY = self._posY - targetPos.Y
    local deltaYaw = deltaPosX / 3.0
    local deltaRoll = deltaPosY / 3.0
    self._posX = targetPos.X
    self._posY = targetPos.Y
    PartsDisplayTool.RotateDisplayItemAllRound(deltaYaw, deltaRoll)
  end
end

-- Original source @TreasureMapMain.lua, lines 126-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnNativeOnMouseButtonUp]
TreasureMapMain.OnNativeOnMouseButtonUp = function(self, InGeometry, InGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(InGestureEvent) then
    xxww_("ItemDetailViewFull:OnNativeOnTouchEnded")
    local absolutePoint = InGestureEvent:GetScreenSpacePosition()
    local rootGeometry = self:GetCachedGeometry()
    local targetPos = rootGeometry:AbsoluteToLocal(absolutePoint)
  end
end

-- Original source @TreasureMapMain.lua, lines 137-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:OnClose]
TreasureMapMain.OnClose = function(self)
  xxww_("TreasureMapMain:OnClose")
  PartsDisplayTool.OpenLookAndMoveInput()
  PartsDisplayTool.ClearSceneCaptureAndAttachedComp()
end

-- Original source @TreasureMapMain.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.TreasureMapMain][string:Destroy]
TreasureMapMain.Destroy = function(self)
  PartsDisplayTool.OpenLookAndMoveInput()
end

return TreasureMapMain
