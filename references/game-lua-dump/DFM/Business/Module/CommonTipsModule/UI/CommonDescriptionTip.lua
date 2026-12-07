-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip
-- Debug sources: @CommonDescriptionTip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonDescriptionTip = {}

-- Original source @CommonDescriptionTip.lua, lines 14-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:Ctor]
CommonDescriptionTip.Ctor = function(self)
  self._wtWindow = self:Wnd("WBP_CommonPopWindowsV1", UIWidgetBase)
  self._wtScrollBox = self:Wnd("_wScrollBox", UIScrollBox)
  self._wtScrollBox:Event("OnUserScrolled", self._OnScrolled, self)
  self._wtWindow:Wnd("Button_368", UIButton):Event("OnClicked", self.OnBtnCloseClicked, self)
  self._wtSizeBox = self:Wnd("_wSizeBox", UISizeBox)
  self._asyncCreateUIInst = 0
  self._parentWidget = nil
  self._bKeepParentClickState = true
end

-- Original source @CommonDescriptionTip.lua, lines 30-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnInitExtraData]
CommonDescriptionTip.OnInitExtraData = function(self, parentWidget, title, subtitle, dataList, alignWidget, bAlignBorder, bSourceOrUsePlace)
  alignWidget = setdefault(alignWidget, parentWidget)
  self._title = title
  self._subtitle = subtitle
  self._dataList = dataList
  self._alignWidget = alignWidget
  self._parentWidget = parentWidget
  self._bAlignBorder = bAlignBorder
  self._bSourceOrUsePlace = bSourceOrUsePlace
  local IsModal = Module.ItemDetail:TryGetLastPopUIIsModalFilterNavIds({
    UIName2ID.ItemDetailPanel,
    UIName2ID.FoldItemDetail,
    UIName2ID.CommonDescriptionTip
  })
  self:OverrideUISettingsByKv("IsModal", IsModal)
end

-- Original source @CommonDescriptionTip.lua, lines 43-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnOpen]
CommonDescriptionTip.OnOpen = function(self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self.OnMouseButtonUp, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self.OnMouseButtonDown, self)
  self:SetInfo(self._title, self._subtitle, self._dataList)
  self:UpdatePosition(self._alignWidget)
end

-- Original source @CommonDescriptionTip.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnClose]
CommonDescriptionTip.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtScrollBox)
end

-- Original source @CommonDescriptionTip.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnShowBegin]
CommonDescriptionTip.OnShowBegin = function(self)
  if IsHD() then
    self:_EnableGamepadFeature()
  end
end

-- Original source @CommonDescriptionTip.lua, lines 63-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnHideBegin]
CommonDescriptionTip.OnHideBegin = function(self)
  if self._parentWidget and self._bKeepParentClickState then
    if self._parentWidget.SetSelectState then
      self._parentWidget:SetSelectState(false)
    end
    if self._parentWidget.SetIsChecked then
      self._parentWidget:SetIsChecked(false)
    end
    Module.ItemDetail:DeleteHandle(self._parentWidget)
  end
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @CommonDescriptionTip.lua, lines 90-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnMouseButtonUp]
CommonDescriptionTip.OnMouseButtonUp = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  if Module.ItemDetail:GetIsLastDrag() then
    return
  end
  local sceenPos = MouseEvent:GetScreenSpacePosition()
  local isUnder = self:IsHit(sceenPos)
  if not isUnder and Module.ItemDetail:CanItemDetailPanelClose(self._layerLevel, sceenPos, true) then
    if not Module.ItemDetail:GetMainPanelHandle() then
      Facade.UIManager:CloseUI(self)
    else
      Module.ItemDetail:CloseItemDetailPanel(self._layerLevel, true)
    end
  end
end

-- Original source @CommonDescriptionTip.lua, lines 111-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnMouseButtonDown]
CommonDescriptionTip.OnMouseButtonDown = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  Module.ItemDetail:SetIsLastClosed(false)
  Module.ItemDetail:SetIsLastDrag(false)
end

-- Original source @CommonDescriptionTip.lua, lines 119-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:IsHit]
CommonDescriptionTip.IsHit = function(self, absolutePoint)
  if self._isClosing then
    return false
  end
  local geometry = self._wtWindow:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
  if self._bKeepParentClickState and self._parentWidget then
    geometry = self._parentWidget:GetCachedGeometry()
    isUnder = isUnder or USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
  end
  return isUnder
end

-- Original source @CommonDescriptionTip.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:SetTipsLayerLevel]
CommonDescriptionTip.SetTipsLayerLevel = function(self, layerLevel)
  self._layerLevel = layerLevel
end

-- Original source @CommonDescriptionTip.lua, lines 136-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnBtnCloseClicked]
CommonDescriptionTip.OnBtnCloseClicked = function(self)
  if not self:IsVisible() then
    return
  end
  if not Module.ItemDetail:GetMainPanelHandle() then
    Facade.UIManager:CloseUI(self)
  else
    Module.ItemDetail:CloseItemDetailPanel(self._layerLevel, true)
  end
end

-- Original source @CommonDescriptionTip.lua, lines 147-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:UpdatePosition]
CommonDescriptionTip.UpdatePosition = function(self, parentWidget)
  local detailViewPos, detailViewAlignment
  if DFHD_LUA == 1 then
    if self._bSourceOrUsePlace then
      detailViewPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPosType2(self, self._wtSizeBox, parentWidget, nil, true, nil, nil, 180, 156, nil, nil, true)
    else
      detailViewPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPosType2(self, self._wtSizeBox, parentWidget, nil, true, nil, nil, nil, 60, false)
    end
  elseif self._bAlignBorder then
    detailViewPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPosTypeBorderForMobile(self, self._wtSizeBox, parentWidget, nil, true, nil, nil, 144, 60)
  else
    detailViewPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPosTypeForMobile(self, self._wtSizeBox, parentWidget, nil, true)
  end
  self._wtWindow.Slot:SetAlignment(detailViewAlignment)
  self._wtWindow.Slot:SetPosition(detailViewPos)
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  if DFHD_LUA == 1 then
  else
  end
end

-- Original source @CommonDescriptionTip.lua, lines 179-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:SetInfo]
CommonDescriptionTip.SetInfo = function(self, title, subtitle, dataList)
  self._wtWindow:SetTitle(title)
  self._wtWindow:SetSubTitle(subtitle)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtScrollBox)
  self._asyncCreateUIInst = 0
  for _, data in ipairs(dataList) do
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonDescriptionTipItem, self._wtScrollBox, nil, data)
    local itemIns = getfromweak(weakUIIns)
    if itemIns then
      self._asyncCreateUIInst = self._asyncCreateUIInst + 1
      if self._asyncCreateUIInst == 1 then
        itemIns:SetType(1)
      else
        itemIns:SetType(0)
      end
    end
  end
end

-- Original source @CommonDescriptionTip.lua, lines 201-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:_OnScrolled]
CommonDescriptionTip.OnScrolled = function(self, CurOffset)
  Module.ItemDetail:SetIsLastDrag(true)
end

-- Original source @CommonDescriptionTip.lua, lines 205-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:OnNavBack]
CommonDescriptionTip.OnNavBack = function(self)
  if not self:IsVisible() then
    return
  end
  if not Module.ItemDetail:GetMainPanelHandle() then
    Facade.UIManager:CloseUI(self)
  else
    Module.ItemDetail:CloseItemDetailPanel(self._layerLevel, true)
  end
  return true
end

-- Original source @CommonDescriptionTip.lua, lines 218-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:_EnableGamepadFeature]
CommonDescriptionTip.EnableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollBox, self, "Hittest")
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(self._wtScrollBox)
      self._NavGroup:SetScrollRecipient(self._wtScrollBox)
      self._NavGroup:MarkIsStackControlGroup()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  end
  if not self._NavConfigTypeHandler then
    self._NavConfigTypeHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  end
end

-- Original source @CommonDescriptionTip.lua, lines 241-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonDescriptionTip][string:_DisableGamepadFeature]
CommonDescriptionTip.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
  if self._NavConfigTypeHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigTypeHandler)
    self._NavConfigTypeHandler = nil
  end
end

return CommonDescriptionTip
