-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle
-- Debug sources: @ItemDetailTitle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailTitle = {}

-- Original source @ItemDetailTitle.lua, lines 23-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:Ctor]
ItemDetailTitle.Ctor = function(self)
  self._wtTitleBgImage = self:Wnd("wTitleBgImage", UIImage)
  self._wtNameLabel = self:Wnd("wNameLabel", UITextBlock)
  self._wtItemId = self:Wnd("wItemId", UITextBlock)
  self._wtCloseBtn = self:Wnd("wCloseBtn", UIButton)
  self._wtUpDiffImage = self:Wnd("wDiffImage", UIImage)
  self._wQualityIcon = self:Wnd("wtQualityIcon", UIImage)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClick, self)
  self._wtFoldBtn = self:Wnd("DFCheckBox_107", UICheckBox)
  self._wtFoldBtn:SetCallback(self._OnFoldCliked, self)
  self._wtFoldBtn:Collapsed()
  self._tradeMode = ETradeMode.Sell
  self._onCloseCallback = nil
  self._dragWidget = nil
  self._dragPanelParent = nil
  self._bCanDrag = false
  self._bCollectionItem = false
end

-- Original source @ItemDetailTitle.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:OnInitExtraData]
ItemDetailTitle.OnInitExtraData = function(self, itemInfo)
  self:SetItemTitle(itemInfo)
end

-- Original source @ItemDetailTitle.lua, lines 60-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:OnNativeOnTouchStarted]
ItemDetailTitle.OnNativeOnTouchStarted = function(self, inGeometry, inGestureEvent)
  if not (self._bCanDrag and self._dragWidget) or not self._dragPanelParent then
    return
  end
  local absolutePoint = inGestureEvent:GetScreenSpacePosition()
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self._dragPanelParent)
  local localPos = viewportGeometry:AbsoluteToLocal(absolutePoint)
  local dragInfo = {}
  dragInfo.dragOffset = localPos
  dragInfo.startDragPos = self._dragWidget.Slot:GetPosition()
  dragInfo.dragWidget = self._dragWidget
  dragInfo.dragPanelParent = self._dragPanelParent
  Module.ItemDetail.Field:SetDragInfo(dragInfo)
  self._dragPanelParent:SetVisibility(ESlateVisibility.Visible)
end

-- Original source @ItemDetailTitle.lua, lines 82-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:OnNativeOnMouseButtonDown]
ItemDetailTitle.OnNativeOnMouseButtonDown = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    if not (self._bCanDrag and self._dragWidget) or not self._dragPanelParent then
      return
    end
    local absolutePoint = inGestureEvent:GetScreenSpacePosition()
    local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self._dragPanelParent)
    local localPos = viewportGeometry:AbsoluteToLocal(absolutePoint)
    local dragInfo = {}
    dragInfo.dragOffset = localPos
    dragInfo.startDragPos = self._dragWidget.Slot:GetPosition()
    dragInfo.dragWidget = self._dragWidget
    dragInfo.dragPanelParent = self._dragPanelParent
    Module.ItemDetail.Field:SetDragInfo(dragInfo)
    self._dragPanelParent:SetVisibility(ESlateVisibility.Visible)
  end
end

-- Original source @ItemDetailTitle.lua, lines 103-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:OnDragDetected]
ItemDetailTitle.OnDragDetected = function(self, inGeometry, inDragDropEvent, operation)
  if not (self._bCanDrag and self._dragWidget) or not self._dragPanelParent then
    return
  end
  Module.ItemDetail.Field:SetIsLastDrag(true)
  if Module.ItemDetail.Field:GetDragInfo() then
    return
  end
  operation.WidgetReference = self
  operation.Pivot = EDragPivot.MouseDown
  return operation
end

-- Original source @ItemDetailTitle.lua, lines 129-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:_SetItemPrice]
ItemDetailTitle.SetItemPrice = function(self, customRichText)
end

-- Original source @ItemDetailTitle.lua, lines 132-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:_OnCloseBtnClick]
ItemDetailTitle.OnCloseBtnClick = function(self)
  if self._onCloseCallback then
    safecall(self._onCloseCallback)
  end
end

-- Original source @ItemDetailTitle.lua, lines 139-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetItemTitle]
ItemDetailTitle.SetItemTitle = function(self, itemInfo)
  self._itemInfo = itemInfo
  if self._itemInfo == nil then
    return
  end
  local name = self._itemInfo.name
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsPoorWeapon() and not weaponFeature:IsShowPoorWeapon() then
    local tempItem = ItemBase:NewIns(self._itemInfo.id)
    name = tempItem.name
  end
  local itemFeature = self._itemInfo:GetFeature()
  if itemFeature.IsCollecionItem and itemFeature:IsCollecionItem() then
    self._bCollectionItem = true
  else
    self._bCollectionItem = false
  end
  if ItemHelperTool.GetMainTypeById(self._itemInfo.id) == EItemType.WeaponSkin and ItemHelperTool.GetThirdTypeById(self._itemInfo.id) == 0 and self._itemInfo.rawPropInfo and self._itemInfo.rawPropInfo.mystical_skin_data then
    local mysticalPropInfo = self._itemInfo.rawPropInfo.mystical_skin_data
    if mysticalPropInfo.custom_name and mysticalPropInfo.custom_name ~= "" and self:_CanShowCustomName() then
      name = mysticalPropInfo.custom_name
    end
  end
  if weaponFeature then
    local weaponDesc = self._itemInfo:GetRawDescObj()
    local weaponMysticalPropInfo = weaponDesc and weaponDesc.GetSkinInfo and weaponDesc:GetSkinInfo()
    if weaponMysticalPropInfo and ItemHelperTool.GetThirdTypeById(weaponMysticalPropInfo.SkinId) == 0 and weaponMysticalPropInfo.SkinGid ~= 0 and weaponMysticalPropInfo.CustomName ~= "" and self:_CanShowCustomName() then
      name = weaponMysticalPropInfo.CustomName
    end
  end
  if ItemHelperTool.IsMysticalPendant(self._itemInfo.id) and self._itemInfo.rawPropInfo and self._itemInfo.rawPropInfo.mystical_pendant_data then
    local mystical_pendant_data = self._itemInfo.rawPropInfo.mystical_pendant_data
    if mystical_pendant_data.custom_name and mystical_pendant_data.custom_name ~= "" and self:_CanShowCustomName() then
      name = mystical_pendant_data.custom_name
    end
  end
  self._wtNameLabel:SetText(name or "")
  if itemDetailField:GetCacheItemStruct() ~= self._itemInfo then
  end
  if not VersionUtil.IsShipping() then
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
      if self._itemInfo:IsHongbao() then
        self._wtItemId:SetText(string.format("%d_%s", self._itemInfo.id or 0, ULuautils.GetUInt64String(self._itemInfo:GetSourcePlayerId())))
      elseif self._itemInfo:IsRedEnvelope() then
        self._wtItemId:SetText(string.format("%d_%s", self._itemInfo.id or 0, ULuautils.GetUInt64String(self._itemInfo.bindPlayerId)))
      else
        self._wtItemId:SetText(string.format("%d_%s", self._itemInfo.id or 0, ULuautils.GetUInt64String(self._itemInfo.gid)))
      end
    else
      self._wtItemId:SetText(string.format("%d_%s", self._itemInfo.id or 0, ULuautils.GetUInt64String(self._itemInfo.gid or 0)))
    end
    if ItemHelperTool.GetMainTypeById(self._itemInfo.id) == EItemType.WeaponSkin and ItemHelperTool.GetThirdTypeById(self._itemInfo.id) == 0 and self._itemInfo.rawPropInfo and self._itemInfo.rawPropInfo.mystical_skin_data then
      local mysticalPropInfo = self._itemInfo.rawPropInfo.mystical_skin_data
      self._wtItemId:SetText(string.format("%s_%d_%d_%d", "非shipping显示", self._itemInfo.id or 0, mysticalPropInfo.appearance.id or 0, mysticalPropInfo.appearance.seed or 0))
    end
    if ItemHelperTool.IsMysticalPendant(self._itemInfo.id) and self._itemInfo.rawPropInfo and self._itemInfo.rawPropInfo.mystical_pendant_data then
      local mystical_pendant_data = self._itemInfo.rawPropInfo.mystical_pendant_data
      if mystical_pendant_data and mystical_pendant_data.show and mystical_pendant_data.show[1] and mystical_pendant_data.show[1].appearance and mystical_pendant_data.show[1].appearance.id then
        name = mystical_pendant_data.custom_name
        self._wtItemId:SetText(string.format("%s_%d_%d", "非shipping显示", self._itemInfo.id or 0, mystical_pendant_data.show[1].appearance.id or 0))
      end
    end
  end
  local quality = self._itemInfo.quality
  local qualityColor = ItemConfigTool.GetItemQualityLinearColor(self._itemInfo.quality)
  if weaponFeature and ItemHelperTool.GetMainTypeById(self._itemInfo.id) ~= EItemType.WeaponSkin then
    quality = 0
    qualityColor = nil
  end
  if ItemHelperTool.IsArmedForceUniquePropByItem(self._itemInfo) then
    quality = 0
    qualityColor = nil
  end
  if ItemHelperTool.GetMainTypeById(self._itemInfo.id) == EItemType.Vehicle then
    quality = 0
    qualityColor = nil
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP and ItemHelperTool.GetMainTypeById(self._itemInfo.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(self._itemInfo.id) ~= ItemConfig.EAdapterItemType.Pendant then
    quality = 0
    qualityColor = nil
  end
  if ItemHelperTool.GetMainTypeById(self._itemInfo.id) == EItemType.Hero then
    quality = 0
    qualityColor = nil
  end
  if not qualityColor then
    if self.Type == 0 then
      self:SetType(1)
    elseif self.Type == 2 then
      self:SetType(3)
    end
  else
    self:SetType(self.Type)
  end
  if IsHD() and WidgetUtil.IsGamepad() then
    self:SetCloseBtnVisible(false)
  end
  if qualityColor then
    self._wQualityIcon:SetColorAndOpacity(qualityColor)
  end
  quality = math.max(quality - 1, 0)
  quality = math.min(quality, 5)
  self:BpSetQuality(quality)
  if self._bOpenFoldDetail and Module.ItemDetail:CanShowFoldDetail() then
    self._wtFoldBtn:Visible()
    self._wtFoldBtn:SetIsChecked(false, false)
  else
    self._wtFoldBtn:Collapsed()
  end
end

-- Original source @ItemDetailTitle.lua, lines 316-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetItemTitleFromItemID]
ItemDetailTitle.SetItemTitleFromItemID = function(self, itemID)
  local name = ItemConfigTool.GetItemName(itemID)
  self._wtNameLabel:SetText(name)
  local quality = ItemConfigTool.GetItemQuality(itemID)
  local qualityColor = ItemConfigTool.GetItemQualityLinearColor(quality)
  qualityColor = qualityColor or ItemConfigTool.GetItemQualityLinearColor(1)
  if qualityColor then
    self._wtTitleBgImage:SetColorAndOpacity(qualityColor)
    self._wQualityIcon:SetColorAndOpacity(qualityColor)
  end
  local quality = math.max(quality - 1, 0)
  quality = math.min(quality, 5)
  self:BpSetQuality(quality)
end

-- Original source @ItemDetailTitle.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetItemTitleName]
ItemDetailTitle.SetItemTitleName = function(self, name)
  self._wtNameLabel:SetText(name)
end

-- Original source @ItemDetailTitle.lua, lines 341-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetCloseBtnVisible]
ItemDetailTitle.SetCloseBtnVisible = function(self, bVisible)
  if bVisible then
    self._wtCloseBtn:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtCloseBtn:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailTitle.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:MarkOpenFromPop]
ItemDetailTitle.MarkOpenFromPop = function(self, bFromPop)
  self._bFromPop = bFromPop
end

-- Original source @ItemDetailTitle.lua, lines 354-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetTitleBgVisible]
ItemDetailTitle.SetTitleBgVisible = function(self, bVisible)
  if bVisible then
    if self._wtTitleBgImage.SetVisibility then
      self._wtTitleBgImage:SetVisibility(ESlateVisibility.Visible)
    end
  elseif self._wtTitleBgImage.SetVisibility then
    self._wtTitleBgImage:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailTitle.lua, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetCloseBtnCallback]
ItemDetailTitle.SetCloseBtnCallback = function(self, callback)
  self._onCloseCallback = callback
end

-- Original source @ItemDetailTitle.lua, lines 370-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetShowDiffVisible]
ItemDetailTitle.SetShowDiffVisible = function(self, bShow, bUp)
end

-- Original source @ItemDetailTitle.lua, lines 373-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetDragPanel]
ItemDetailTitle.SetDragPanel = function(self, panel, parent)
  self._dragWidget = panel
  self._dragPanelParent = parent
end

-- Original source @ItemDetailTitle.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetCanDragState]
ItemDetailTitle.SetCanDragState = function(self, bCanDrag)
  self._bCanDrag = bCanDrag
end

-- Original source @ItemDetailTitle.lua, lines 384-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetPriceVisible]
ItemDetailTitle.SetPriceVisible = function(self, bVisible)
end

-- Original source @ItemDetailTitle.lua, lines 387-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetTradeMode]
ItemDetailTitle.SetTradeMode = function(self, tradeMode)
end

-- Original source @ItemDetailTitle.lua, lines 391-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:_OnFoldCliked]
ItemDetailTitle.OnFoldCliked = function(self, bIsChecked)
  Module.ItemDetail:SetIsFold(true)
  self:_OnCloseBtnClick()
  local cacheItemDetailParams = Module.ItemDetail.Field:GetCacheItemDetailParams()
  Module.ItemDetail.Field:SetOpenFoldItemDetailByBtnFlag(true)
  Module.ItemDetail:OpenItemDetailPanel(cacheItemDetailParams.itemStruct, cacheItemDetailParams.parentWidget, cacheItemDetailParams.bFastEquippable, cacheItemDetailParams.bShowBtn, nil, cacheItemDetailParams.btnNavId, cacheItemDetailParams.fPanelLoadCallback, cacheItemDetailParams.layerLevel, cacheItemDetailParams.bCanDrag, cacheItemDetailParams.closeCallback, cacheItemDetailParams.transBtnList, cacheItemDetailParams.bNeedHideUnequipBulletBtn, true, cacheItemDetailParams.bOnCommonPop)
end

-- Original source @ItemDetailTitle.lua, lines 415-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:SetOpenFoldDetail]
ItemDetailTitle.SetOpenFoldDetail = function(self, bOpenFoldDetail)
  self._bOpenFoldDetail = bOpenFoldDetail
end

-- Original source @ItemDetailTitle.lua, lines 419-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:OnShowBegin]
ItemDetailTitle.OnShowBegin = function(self)
  if IsHD() then
    if WidgetUtil.IsGamepad() then
      self:SetCloseBtnVisible(false)
    end
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    end
  end
end

-- Original source @ItemDetailTitle.lua, lines 433-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:OnHidBegin]
ItemDetailTitle.OnHidBegin = function(self)
  if self._OnNotifyInputTypeChangedHandle and IsHD() then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @ItemDetailTitle.lua, lines 443-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:_OnInputTypeChanged]
ItemDetailTitle.OnInputTypeChanged = function(self, InputType)
  if not IsHD() or not self._bFromPop then
    return
  end
  self:SetCloseBtnVisible(InputType ~= EGPInputType.Gamepad)
end

-- Original source @ItemDetailTitle.lua, lines 451-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailTitle][string:_CanShowCustomName]
ItemDetailTitle.CanShowCustomName = function(self)
  if IsConsole() then
    return Server.PlatformPrivilegeServer.hasUseUserGeneratedContentPrivilege
  else
    return true
  end
end

return ItemDetailTitle
