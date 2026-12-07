-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight
-- Debug sources: @ItemPopTipsRight.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemPopTipsRight = {}

-- Original source @ItemPopTipsRight.lua, lines 10-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:Ctor]
ItemPopTipsRight.Ctor = function(self)
  self._wtTipsText = self:Wnd("_wTipsText", UITextBlock)
  self._wtPopTips = self:Wnd("_wtPopTips", UIWidgetBase)
  self._bKeepParentClickState = true
  self._parentWidget = nil
  self._timerHandler = nil
  self._autoCloseTime = 5
end

-- Original source @ItemPopTipsRight.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:OnOpen]
ItemPopTipsRight.OnOpen = function(self)
  self:_ReleaseTimer()
  self._timerHandler = Timer.DelayCall(self._autoCloseTime, function()
    Module.ItemDetail:ClosePopTips()
  end, self)
end

-- Original source @ItemPopTipsRight.lua, lines 27-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:OnClose]
ItemPopTipsRight.OnClose = function(self)
  if self._parentWidget and self._bKeepParentClickState and self._parentWidget.SetSelectState then
    self._parentWidget:SetSelectState(false)
  end
  self:_ReleaseTimer()
end

-- Original source @ItemPopTipsRight.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:OnShow]
ItemPopTipsRight.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemPopTipsRight.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:OnHide]
ItemPopTipsRight.OnHide = function(self)
  self:_RemoveEventListener()
end

-- Original source @ItemPopTipsRight.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:_AddEventListener]
ItemPopTipsRight.AddEventListener = function(self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self.OnMouseButtonUp, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self.OnMouseButtonDown, self)
end

-- Original source @ItemPopTipsRight.lua, lines 50-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:_RemoveEventListener]
ItemPopTipsRight.RemoveEventListener = function(self)
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
  end
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
  end
end

-- Original source @ItemPopTipsRight.lua, lines 59-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:OnMouseButtonUp]
ItemPopTipsRight.OnMouseButtonUp = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  if Module.ItemDetail.Field:GetIsLastDrag() then
    return
  end
  local sceenPos = MouseEvent:GetScreenSpacePosition()
  local isUnder = self:IsHit(sceenPos)
  if not isUnder then
    Module.ItemDetail:ClosePopTips()
  end
end

-- Original source @ItemPopTipsRight.lua, lines 74-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:OnMouseButtonDown]
ItemPopTipsRight.OnMouseButtonDown = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  Module.ItemDetail:SetIsLastClosed(false)
end

-- Original source @ItemPopTipsRight.lua, lines 82-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:OnInitExtraData]
ItemPopTipsRight.OnInitExtraData = function(self, parentWidget, alignWidget, tipsText, bKeepParentClickState)
  tipsText = setdefault(tipsText, "")
  self._wtTipsText:SetText(tipsText)
  self._parentWidget = parentWidget
  if bKeepParentClickState ~= nil then
    self._bKeepParentClickState = bKeepParentClickState
    if self._bKeepParentClickState and self._parentWidget.SetSelectState then
      self._parentWidget:SetSelectState(true)
    end
  end
  self:_UpdateTipsPos(alignWidget)
end

-- Original source @ItemPopTipsRight.lua, lines 96-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:_UpdateTipsPos]
ItemPopTipsRight.UpdateTipsPos = function(self, parentWidget)
  if parentWidget == nil then
    return
  end
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = parentWidget:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0))
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  local targetAbsolutePos
  self._wtPopTips.Slot:SetAlignment(FVector2D(0, 1))
  local targetLocalPosition = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  local yPos = math.min(viewportLocalSize.Y - self._wtPopTips.HeightOverride, targetLocalPosition.Y)
  local tipPos = FVector2D(targetLocalPosition.X, yPos)
  self._wtPopTips.Slot:SetPosition(tipPos)
  self._wtPopTips:SetRenderOpacity(1)
end

-- Original source @ItemPopTipsRight.lua, lines 114-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:IsHit]
ItemPopTipsRight.IsHit = function(self, absolutePoint)
  if self._isClosing then
    return false
  end
  local geometry = self._wtPopTips:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
  if self._bKeepParentClickState then
    geometry = self._parentWidget:GetCachedGeometry()
    isUnder = isUnder or USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
  end
  return isUnder
end

-- Original source @ItemPopTipsRight.lua, lines 127-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemPopTipsRight][string:_ReleaseTimer]
ItemPopTipsRight.ReleaseTimer = function(self)
  Timer.CancelDelay(self._timerHandler)
  self._timerHandler = nil
end

return ItemPopTipsRight
