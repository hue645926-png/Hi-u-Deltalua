-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail
-- Debug sources: @FoldItemDetail.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FoldItemDetail = {}

-- Original source @FoldItemDetail.lua, lines 23-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:Ctor]
FoldItemDetail.Ctor = function(self)
  self._wtTitleContent = self:Wnd("WBP_ItemDetail_TitleContent", UIWidgetBase)
  self._wtTitleBgImage = self._wtTitleContent:Wnd("wTitleBgImage", UIImage)
  self._wtNameLabel = self._wtTitleContent:Wnd("wNameLabel", UITextBlock)
  self._wtItemId = self._wtTitleContent:Wnd("wItemId", UITextBlock)
  self._wtCurrencyRichText = self._wtTitleContent:Wnd("wCurrencyText", UITextBlock)
  self._wtCloseBtn = self._wtTitleContent:Wnd("wCloseBtn", UIButton)
  self._wQualityIcon = self._wtTitleContent:Wnd("wtQualityIcon", UIImage)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClick, self)
  self._wtBtnCanvas = self._wtTitleContent:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._wtBtn1 = self._wtTitleContent:Wnd("WBP_ItemDetailDFCommonButtonV3S1", ItemDetailDFCommonButtonV3S1)
  self._wtBtn1:Collapsed()
  self._wtBtn2 = self._wtTitleContent:Wnd("WBP_ItemDetailDFCommonButtonV3S1_1", ItemDetailDFCommonButtonV3S1)
  self._wtBtn2:Collapsed()
  self._btnList = {
    self._wtBtn1,
    self._wtBtn2
  }
  self._wtFoldBtn = self._wtTitleContent:Wnd("DFCheckBox_107", UICheckBox)
  self._wtFoldBtn:SetCallback(self._OnFoldCliked, self)
  self._wtFoldBtn:Visible()
  self._beginTouchPos = nil
  self._bMoveStateChecked = false
  self._tradeMode = ETradeMode.Sell
  self._bInMp = false
  self._bCustomVisibilityControllLogic = false
  self._dragWidget = nil
  self._dragPanelParent = nil
  self._bCanDrag = false
  self._bCollectionItem = false
  self._bValid = true
  self._bSwallowBgTouch = false
  self.canClose = true
  self.bIsDelayClose = false
  self:SetCppValue("bSwallowClick", false)
  self:SetCloseBtnVisible(true)
end

-- Original source @FoldItemDetail.lua, lines 80-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_Reset]
FoldItemDetail.Reset = function(self)
  self._tradeMode = ETradeMode.Sell
  self._wtFoldBtn:SetIsChecked(true, false)
  for index, widget in ipairs(self._btnList) do
    widget:Collapsed()
  end
end

-- Original source @FoldItemDetail.lua, lines 88-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_InitBtn]
FoldItemDetail.InitBtn = function(self)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    self._btnTypeList = InventoryLogic.CreateCommonFoldDetailBtnsInWH(self._itemStruct)
  else
    self._btnTypeList = LootingLogic.CreateFoldDetailBtns(self._itemStruct)
  end
  for index, widget in ipairs(self._btnList) do
    widget:Collapsed()
  end
end

-- Original source @FoldItemDetail.lua, lines 99-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnInitExtraData]
FoldItemDetail.OnInitExtraData = function(self, itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, transBtnList, layerLevel, bCanDrag, closeCallback, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  self._itemStruct = itemStruct
  self._parentWidget = parentWidget
  self._layerLevel = layerLevel
  self:SetDragState(bCanDrag)
  self._closeCallback = closeCallback
  if btnTypeList == nil then
    self:_InitBtn()
  else
    self._btnTypeList = btnTypeList
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  self._bInMp = armedForceMode == EArmedForceMode.MP
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    self:OverrideUISettingsByKv("IsModal", Module.ItemDetail:TryGetLastPopUIIsModalFilterNavIds({
      UIName2ID.ItemDetailPanel,
      UIName2ID.FoldItemDetail
    }))
  end
end

-- Original source @FoldItemDetail.lua, lines 132-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:UpdatePosition]
FoldItemDetail.UpdatePosition = function(self)
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local widgetGeometry = self._wtTitleContent:GetCachedGeometry()
  local widgetLocalSize = widgetGeometry:GetLocalSize()
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local position = FVector2D()
  position.X = viewportLocalSize.X / 2 - widgetLocalSize.X / 2 - safePadding.X - safePadding.Z
  position.Y = viewportLocalSize.Y - 60 - widgetLocalSize.Y
  self._wtTitleContent.slot:SetPosition(position)
  self._wtTitleContent:SetRenderOpacity(1)
  if Module.ItemDetail.Field:GetOpenFoldItemDetailByBtnFlag() then
    self._wtTitleContent:PlayAnimation(self._wtTitleContent.WBP_ItemDetail_TitleContent_in_2, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self._wtTitleContent:PlayAnimation(self._wtTitleContent.WBP_ItemDetail_TitleContent_in_3, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @FoldItemDetail.lua, lines 154-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnItemMoveBatch]
FoldItemDetail.OnItemMoveBatch = function(self, itemMoveInfos)
  for _, itemMoveInfo in pairs(itemMoveInfos) do
    if itemMoveInfo.Reason == PropChangeType.Modify then
      self:RefreshSimulateDrag(itemMoveInfo)
    end
  end
end

-- Original source @FoldItemDetail.lua, lines 162-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnItemMove]
FoldItemDetail.OnItemMove = function(self, itemMoveCmd)
  if Facade.GameFlowManager:IsInOBMode() then
    return
  end
  if self._itemStruct == nil then
    return
  end
  local item = itemMoveCmd.item
  if item and item.gid == self._itemStruct.gid then
    self:_InitBtn()
    self:SetItemBtn()
    if itemMoveCmd.Reason ~= PropChangeType.Modify then
      self:_ClosePanel()
    else
      self:RefreshSimulateDrag(itemMoveCmd)
    end
  end
end

-- Original source @FoldItemDetail.lua, lines 181-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:RefreshSimulateDrag]
FoldItemDetail.RefreshSimulateDrag = function(self, itemMoveInfo)
  if not self._itemStruct or itemMoveInfo.item ~= self._itemStruct or not self._itemStruct:IsWeapon() then
    return
  end
  if not ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
    return
  end
  Module.CommonWidget:SimulateDragOrCancel(self._itemStruct, true)
end

-- Original source @FoldItemDetail.lua, lines 191-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnBulletUnEquip]
FoldItemDetail.OnBulletUnEquip = function(self, itemId, gunGid, resultCode)
  self:_InitBtn()
  self:SetItemBtn()
end

-- Original source @FoldItemDetail.lua, lines 196-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetItemBtn]
FoldItemDetail.SetItemBtn = function(self)
  local function fLoadFinLogic()
    if self._itemStruct then
      for index, v in ipairs(self._btnTypeList or {}) do
        local widget = self._btnList[index]
        
        if widget then
          widget:ReInit(self._itemStruct, v, self, self._parentWidget)
          widget:InitCommonBtns(self._itemStruct, v, self._parentWidget)
          widget:Visible()
        end
      end
    end
  end

  local function fLoadFinCallback(mapPath2ResIns)
    fLoadFinLogic()
  end

  if Facade.UIManager:CheckUIHasBeenLoaded(UIName2ID.ItemDetailDFCommonButtonV3S1) then
    fLoadFinLogic()
  else
    Facade.UIManager:AsyncLoadUIResOnly(UIName2ID.ItemDetailDFCommonButtonV3S1, fLoadFinCallback)
  end
end

-- Original source @FoldItemDetail.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnOpen]
FoldItemDetail.OnOpen = function(self)
  self._wtTitleContent:Bp_SetFold(1)
end

-- Original source @FoldItemDetail.lua, lines 223-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnShow]
FoldItemDetail.OnShow = function(self)
  self:_AddEventListener()
  self:_Reset()
  self:SetItemTitle()
  self:SetItemPrice()
  self:SetItemBtn()
  self._wtTitleContent:SetRenderOpacity(0)
  Timer.DelayCall(0, self.UpdatePosition, self)
  if self._layerLevel == nil or self._layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main then
    Module.CommonWidget:SimulateDragOrCancel(self._itemStruct, true)
    Module.ItemDetail:BindUserScrolledEvent()
  end
end

-- Original source @FoldItemDetail.lua, lines 238-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnHide]
FoldItemDetail.OnHide = function(self)
  self:_RemoveEventListener()
  Module.ItemDetail.Field:SetOpenFoldItemDetailByBtnFlag(false)
  if self._layerLevel == nil or self._layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main then
    Module.CommonWidget:SimulateDragOrCancel(self._itemStruct, false)
    Module.ItemDetail:UnBindUserScrolledEvent()
  end
end

-- Original source @FoldItemDetail.lua, lines 247-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnClose]
FoldItemDetail.OnClose = function(self)
  loginfo("FoldItemDetail:OnClose", self, debug.traceback())
  if self._bValid then
    self:ProcessClose()
  end
end

-- Original source @FoldItemDetail.lua, lines 262-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:ProcessClose]
FoldItemDetail.ProcessClose = function(self)
  if self._customCloseHandle then
    self._customCloseHandle(self)
  end
  Module.ItemDetail.Field:SetDragInfo(nil)
  local item = self:GetDetailItem()
  Module.ItemDetail.Config.evtItemDetailPanelClosed:Invoke(item)
  if self._closeCallback then
    safecall(self._closeCallback)
    self._closeCallback = nil
  end
  if self._bCancelItemSelectionWhenClose then
    Module.CommonWidget:CancelItemSingleSelect()
  end
  self._wtTitleContent.Slot:SetPosition(FVector2D(0, -60))
end

-- Original source @FoldItemDetail.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetCustomClosePanelLogic]
FoldItemDetail.SetCustomClosePanelLogic = function(self, fCustomCloseCallback, caller)
  self._customCloseHandle = SafeCallBack(fCustomCloseCallback, caller)
end

-- Original source @FoldItemDetail.lua, lines 287-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_AddEventListener]
FoldItemDetail.AddEventListener = function(self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonDownEvent, self)
  self._buttonMoveHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseMoveEvent:Add(self._OnHandleMouseButtonMoveEvent, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMoveBatch, self._OnItemMoveBatch, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnUnEquipAmmoResult:Add(self._OnBulletUnEquip, self)
end

-- Original source @FoldItemDetail.lua, lines 299-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_RemoveEventListener]
FoldItemDetail.RemoveEventListener = function(self)
  local gameInst = GetGameInstance()
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
  if self._buttonMoveHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseMoveEvent:Remove(self._buttonMoveHandle)
    self._buttonMoveHandle = nil
  end
  UDFMGameplayGlobalDelegates.Get(gameInst).OnUnEquipAmmoResult:Remove(self._OnBulletUnEquip, self)
  self:RemoveAllLuaEvent()
end

-- Original source @FoldItemDetail.lua, lines 317-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnHandleMouseButtonUpEvent]
FoldItemDetail.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if Module.ItemDetail:GetUserScrolledInGap() then
    return
  end
  if Module.ItemDetail.Field.bDisableCloseOnClickBg then
    return
  end
  self._beginTouchPos = nil
  self._bMoveStateChecked = false
  if not self._bValid then
    return
  end
  if self._bCustomVisibilityControllLogic or not self:IsVisible() then
    return
  end
  self:SetVisibility(self._bSwallowBgTouch and ESlateVisibility.Visible or ESlateVisibility.SelfHitTestInvisible)
  Module.ItemDetail.Field:SetDragInfo(nil)
  if Module.ItemDetail.Field:GetIsLastDrag() then
    return
  end
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtTitleContent, absolutePoint)
  if self._ignoreWidget and not bInside then
    bInside = UIUtil.CheckAbsolutePointInsideWidget(self._ignoreWidget, absolutePoint)
  end
  if not bInside and Module.ItemDetail:CanItemDetailPanelClose(self._layerLevel, absolutePoint, true) then
    if Module.ItemDetail:GetItemDetailPanelType() ~= EFeatureType.Weapon then
      self:_DelayClosePanel(true)
    elseif self.canClose then
      self:_DelayClosePanel(true)
    end
  end
end

-- Original source @FoldItemDetail.lua, lines 351-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnHandleMouseButtonDownEvent]
FoldItemDetail.OnHandleMouseButtonDownEvent = function(self, mouseEvent)
  if not self._bValid then
    return
  end
  Module.ItemDetail.Field:SetIsLastDrag(false)
  Module.ItemDetail.Field:SetIsLastClosed(false)
  self._bMoveStateChecked = false
  self._beginTouchPos = mouseEvent:GetScreenSpacePosition()
  if self._bCanDrag == false then
    return
  end
end

-- Original source @FoldItemDetail.lua, lines 362-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnHandleMouseButtonMoveEvent]
FoldItemDetail.OnHandleMouseButtonMoveEvent = function(self, mouseEvent)
  if not self._bValid then
    return
  end
  if not self._bMoveStateChecked and self._beginTouchPos then
    local absolutePoint = mouseEvent:GetScreenSpacePosition()
    local threshold = 10
    if threshold < math.abs(self._beginTouchPos.X - absolutePoint.X) and threshold < math.abs(self._beginTouchPos.Y - absolutePoint.Y) then
      Module.ItemDetail.Field:SetIsLastDrag(self:IsHit(self._beginTouchPos))
      self._bMoveStateChecked = true
    end
  end
  Module.ItemDetail.Field:SetIsLastClosed(false)
end

-- Original source @FoldItemDetail.lua, lines 377-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnLootingItemMove]
FoldItemDetail.OnLootingItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  if self._itemStruct == item and itemMoveInfo.Reason ~= PropChangeType.Modify then
    self:_ClosePanel()
  end
end

-- Original source @FoldItemDetail.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:IgnoreWidgetOnBtnUp]
FoldItemDetail.IgnoreWidgetOnBtnUp = function(self, widget)
  self._ignoreWidget = widget
end

-- Original source @FoldItemDetail.lua, lines 388-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:IsHit]
FoldItemDetail.IsHit = function(self, absolutePoint)
  if self._bCustomVisibilityControllLogic or not self:IsVisible() then
    return false
  end
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtTitleContent, absolutePoint)
  if self._ignoreWidget and not bInside then
    bInside = UIUtil.CheckAbsolutePointInsideWidget(self._ignoreWidget, absolutePoint)
  end
  return bInside
end

-- Original source @FoldItemDetail.lua, lines 401-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetCancelItemSelectionWhenClose]
FoldItemDetail.SetCancelItemSelectionWhenClose = function(self, bCancelItemSelectionWhenClose)
  self._bCancelItemSelectionWhenClose = bCancelItemSelectionWhenClose
end

-- Original source @FoldItemDetail.lua, lines 405-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_SetValid]
FoldItemDetail.SetValid = function(self, bValid)
  self._bValid = bValid
  if not bValid then
    self._ignoreWidget = nil
  end
end

-- Original source @FoldItemDetail.lua, lines 412-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetSwallowBgTouches]
FoldItemDetail.SetSwallowBgTouches = function(self, bSwallow)
  self._bSwallowBgTouch = bSwallow
  self:SetVisibility(self._bSwallowBgTouch and ESlateVisibility.Visible or ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @FoldItemDetail.lua, lines 418-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnCloseBtnClick]
FoldItemDetail.OnCloseBtnClick = function(self)
  Module.ItemDetail.Field:SetIsLastClosed(false)
  self:_ClosePanel()
end

-- Original source @FoldItemDetail.lua, lines 424-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_DelayClosePanel]
FoldItemDetail.DelayClosePanel = function(self, bOnlyTop)
  if ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
    self.bIsDelayClose = true
    Timer.DelayCall(0.01, function()
      self:_ClosePanel(bOnlyTop)
    end, self)
  else
    self:_ClosePanel(bOnlyTop)
  end
end

-- Original source @FoldItemDetail.lua, lines 435-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_ClosePanel]
FoldItemDetail.ClosePanel = function(self, bOnlyTop)
  self.bIsDelayClose = false
  if not Module.ItemDetail.Field:GetMainPanelHandle() and self:IsVisible() then
    Facade.UIManager:CloseUI(self)
  end
  Module.ItemDetail:CloseItemDetailPanel(self._layerLevel, bOnlyTop)
  if self._layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main then
    ItemDetailLogic.SetCloseInfo(self._itemStruct)
  end
end

-- Original source @FoldItemDetail.lua, lines 447-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetItemTitle]
FoldItemDetail.SetItemTitle = function(self)
  if self._itemStruct == nil then
    return
  end
  local name = self._itemStruct.name
  local weaponFeature = self._itemStruct:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsPoorWeapon() and not weaponFeature:IsShowPoorWeapon() then
    local tempItem = ItemBase:NewIns(self._itemStruct.id)
    name = tempItem.name
  end
  local itemFeature = self._itemStruct:GetFeature()
  if itemFeature.IsCollecionItem and itemFeature:IsCollecionItem() then
    self._bCollectionItem = true
  else
    self._bCollectionItem = false
  end
  if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin and ItemHelperTool.GetThirdTypeById(self._itemStruct.id) == 0 and self._itemStruct.rawPropInfo and self._itemStruct.rawPropInfo.mystical_skin_data then
    local mysticalPropInfo = self._itemStruct.rawPropInfo.mystical_skin_data
    if mysticalPropInfo.custom_name ~= "" then
      name = mysticalPropInfo.custom_name
    end
  end
  if weaponFeature then
    local weaponDesc = self._itemStruct:GetRawDescObj()
    local weaponMysticalPropInfo = weaponDesc and weaponDesc.GetSkinInfo and weaponDesc:GetSkinInfo()
    if weaponMysticalPropInfo and ItemHelperTool.GetThirdTypeById(weaponMysticalPropInfo.SkinId) == 0 and weaponMysticalPropInfo.SkinGid ~= 0 and weaponMysticalPropInfo.CustomName ~= "" then
      name = weaponMysticalPropInfo.CustomName
    end
  end
  self._wtNameLabel:SetText(name)
  if itemDetailField:GetCacheItemStruct() ~= self._itemStruct then
  end
  if _WITH_EDITOR == 1 then
    self._wtItemId:SetText(self._itemStruct.id)
    if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin and ItemHelperTool.GetThirdTypeById(self._itemStruct.id) == 0 and self._itemStruct.rawPropInfo and self._itemStruct.rawPropInfo.mystical_skin_data then
      local mysticalPropInfo = self._itemStruct.rawPropInfo.mystical_skin_data
      self._wtItemId:SetText(string.format("%d_%d_%d", self._itemStruct.id, mysticalPropInfo.appearance.id, mysticalPropInfo.appearance.seed))
    end
  end
  local quality = self._itemStruct.quality
  local qualityColor = ItemConfigTool.GetItemQualityLinearColor(self._itemStruct.quality)
  if weaponFeature and ItemHelperTool.GetMainTypeById(self._itemStruct.id) ~= EItemType.WeaponSkin then
    quality = 0
    qualityColor = nil
  end
  if ItemHelperTool.IsArmedForceUniquePropByItem(self._itemStruct) then
    quality = 0
    qualityColor = nil
  end
  if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Vehicle then
    quality = 0
    qualityColor = nil
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP and ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Adapter then
    quality = 0
    qualityColor = nil
  end
  if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Hero then
    quality = 0
    qualityColor = nil
  end
  if not qualityColor then
    if self._wtTitleContent.Type == 0 then
      self._wtTitleContent:SetType(1)
    elseif self._wtTitleContent.Type == 2 then
      self._wtTitleContent:SetType(3)
    end
  else
    self._wtTitleContent:SetType(self._wtTitleContent.Type)
  end
  if qualityColor then
    self._wQualityIcon:SetColorAndOpacity(qualityColor)
  end
  quality = math.max(quality - 1, 0)
  quality = math.min(quality, 5)
  self._wtTitleContent:BpSetQuality(quality)
end

-- Original source @FoldItemDetail.lua, lines 582-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetItemTitleFromItemID]
FoldItemDetail.SetItemTitleFromItemID = function(self, itemID)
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

-- Original source @FoldItemDetail.lua, lines 602-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetItemTitleName]
FoldItemDetail.SetItemTitleName = function(self, name)
  self._wtNameLabel:SetText(name)
end

-- Original source @FoldItemDetail.lua, lines 607-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetCloseBtnVisible]
FoldItemDetail.SetCloseBtnVisible = function(self, bVisible)
  if bVisible then
    self._wtCloseBtn:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtCloseBtn:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @FoldItemDetail.lua, lines 616-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetTitleBgVisible]
FoldItemDetail.SetTitleBgVisible = function(self, bVisible)
  if bVisible then
    self._wtTitleBgImage:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtTitleBgImage:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @FoldItemDetail.lua, lines 624-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetShowDiffVisible]
FoldItemDetail.SetShowDiffVisible = function(self, bShow, bUp)
end

-- Original source @FoldItemDetail.lua, lines 627-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetDragPanel]
FoldItemDetail.SetDragPanel = function(self, panel, parent)
  self._dragWidget = panel
  self._dragPanelParent = parent
end

-- Original source @FoldItemDetail.lua, lines 632-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetCanDragState]
FoldItemDetail.SetCanDragState = function(self, bCanDrag)
  self._bCanDrag = bCanDrag
end

-- Original source @FoldItemDetail.lua, lines 640-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_OnFoldCliked]
FoldItemDetail.OnFoldCliked = function(self, bIsChecked)
  Module.ItemDetail:SetIsFold(false)
  self:_OnCloseBtnClick(true)
  local cacheItemDetailParams = Module.ItemDetail.Field:GetCacheItemDetailParams()
  Module.ItemDetail:OpenItemDetailPanel(cacheItemDetailParams.itemStruct, cacheItemDetailParams.parentWidget, cacheItemDetailParams.bFastEquippable, cacheItemDetailParams.bShowBtn, nil, cacheItemDetailParams.btnNavId, cacheItemDetailParams.fPanelLoadCallback, cacheItemDetailParams.layerLevel, cacheItemDetailParams.bCanDrag, cacheItemDetailParams.closeCallback, cacheItemDetailParams.transBtnList, cacheItemDetailParams.bNeedHideUnequipBulletBtn, true, cacheItemDetailParams.bOnCommonPop)
end

-- Original source @FoldItemDetail.lua, lines 664-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetPriceVisible]
FoldItemDetail.SetPriceVisible = function(self, bVisible)
  if self._bInMp then
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  if bVisible then
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @FoldItemDetail.lua, lines 678-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetTradeMode]
FoldItemDetail.SetTradeMode = function(self, tradeMode)
  self._tradeMode = tradeMode
  self:SetItemPrice()
end

-- Original source @FoldItemDetail.lua, lines 684-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetItemPrice]
FoldItemDetail.SetItemPrice = function(self, customRichText)
  local showItem = self._itemStruct
  local itemFeature = showItem:GetFeature()
  if itemFeature.IsHongBao and itemFeature:IsHongBao() then
    local bCannotRecycle = ItemConfigTool.GetCannotRecycle(showItem.id)
    local bShowPrice = not bCannotRecycle
    self:SetPriceVisible(bShowPrice)
    if not bShowPrice then
      return
    end
  elseif itemFeature.IsCollecionItem and itemFeature:IsCollecionItem() then
    self:SetPriceVisible(false)
    return
  elseif ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin or ItemDetailLogic.IsCurrencyItem(self._itemStruct.id) or ItemDetailLogic.IsExpItem(self._itemStruct.id) or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.VehicleSkin or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == ItemConfig.EAdapterItemType.Pendant or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == EEquipmentType.SafeBox or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == EEquipmentType.KeyChain or ItemDetailLogic.IsActivityItem(self._itemStruct.id) or ItemDetailLogic.IsPrestige(self._itemStruct.id) then
    self:SetPriceVisible(false)
    return
  elseif itemFeature.IsUndecipheredBrick and itemFeature:IsUndecipheredBrick() or itemFeature.IsUnableDecipherBrick and itemFeature:IsUnableDecipherBrick() or itemFeature.IsDecipheredBrick and itemFeature:IsDecipheredBrick() then
    self:SetPriceVisible(false)
    return
  elseif ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.SocialAppearance then
    self:SetPriceVisible(false)
    return
  elseif ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.HeroAccessory then
    self:SetPriceVisible(false)
    return
  end
  local bIsRedEnvelope = ItemDetailLogic.IsRedEnvelope(self._itemStruct)
  local realPrice = 0
  local showNum = self.showNum or showItem.num
  if bIsRedEnvelope then
    self._wtCurrencyRichText:SetText(ItemDetailLogic.GetRedEnvelopePriceRichText(showItem, 1, nil, nil, customRichText, nil, FVector2D(44, 44)))
    self:SetPriceVisible(true)
  elseif self._tradeMode == ETradeMode.Sell then
    realPrice = showItem:GetSingleSellPrice()
    self._wtCurrencyRichText:SetText(ShopHelperTool.GetDynamicGuidePriceRichTextByItemV3(showItem, 1, nil, nil, customRichText, nil, FVector2D(44, 44)))
    self:SetPriceVisible(realPrice ~= 0)
  elseif self._tradeMode == ETradeMode.ShowNum then
    self._wtCurrencyRichText:SetText(string.format(ItemDetailConfig.Loc.itemNum, showNum))
    self:SetPriceVisible(showNum ~= 0)
  else
    local bForceDefault = true
    realPrice = Server.ShopServer:GetShopBuyPriceByItem(showItem)
    self._wtCurrencyRichText:SetText(ShopHelperTool.GetShopBuyPriceRichTextByItemV2(showItem, 1, false, bForceDefault, customRichText))
    self:SetPriceVisible(realPrice ~= 0)
  end
end

-- Original source @FoldItemDetail.lua, lines 741-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetDragState]
FoldItemDetail.SetDragState = function(self, bCanDrag)
  self._bCanDrag = bCanDrag
  if self._bCanDrag then
    self._wtTitleContent:SetDragPanel(self._wtTitleContent, self)
    self._wtTitleContent:SetCanDragState(bCanDrag)
  end
end

-- Original source @FoldItemDetail.lua, lines 749-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnDragOver]
FoldItemDetail.OnDragOver = function(self, inGeometry, inDragDropEvent, operation)
  if not self._bValid then
    return
  end
  if not self._bCanDrag then
    return
  end
  local dragWidget = operation.WidgetReference
  local dragInfo = Module.ItemDetail.Field:GetDragInfo()
  if not dragInfo then
    return
  end
  local dragOffset = dragInfo.dragOffset
  local absolutePoint = inDragDropEvent:GetScreenSpacePosition()
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(dragInfo.dragPanelParent)
  local localPos = viewportGeometry:AbsoluteToLocal(absolutePoint)
  local safePos = self:_GetSafePosition(dragInfo.startDragPos + localPos - dragOffset)
  dragInfo.dragWidget.Slot:SetPosition(safePos)
end

-- Original source @FoldItemDetail.lua, lines 769-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:_GetSafePosition]
FoldItemDetail.GetSafePosition = function(self, oriLocalPosition)
  local alignment = self._wtTitleContent.Slot:GetAlignment()
  local parentGeometry = self:GetCachedGeometry()
  local widgetGeometry = self._wtTitleContent:GetCachedGeometry()
  local adjuestWidgetScaleX = self._wtTitleContent.RenderTransform.Scale.X
  local ltGlobalPos = parentGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local rbGlobalPos = parentGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 1))
  local ltWidgetGlobalPos = widgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local rbWidgetGlobalPos = widgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 1))
  local oriGlobalPos = parentGeometry:LocalToAbsolute(oriLocalPosition) - ltGlobalPos
  local parentViewSize = rbGlobalPos - ltGlobalPos
  local panelGlobalSize = rbWidgetGlobalPos - ltWidgetGlobalPos
  local xOffset = 0
  local yOffset = 0
  if DFHD_LUA == 1 then
    yOffset = math.max(-(oriGlobalPos.Y - alignment.Y * panelGlobalSize.Y), 0)
    if yOffset == 0 then
      yOffset = math.min(parentViewSize.Y - (oriGlobalPos.Y + (1 - alignment.Y) * panelGlobalSize.Y), 0)
    end
  else
    yOffset = math.max(-oriGlobalPos.Y, 0)
    if yOffset == 0 then
      yOffset = math.min(parentViewSize.Y - panelGlobalSize.Y - oriGlobalPos.Y, 0)
    end
  end
  xOffset = math.max(-(oriGlobalPos.X - alignment.X * panelGlobalSize.X), 0)
  if xOffset == 0 then
    xOffset = math.min(parentViewSize.X - (oriGlobalPos.X + (1 - alignment.X) * panelGlobalSize.X), 0)
  end
  local globalSafePos = FVector2D(oriGlobalPos.X + xOffset, oriGlobalPos.Y + yOffset) + ltGlobalPos
  local localSafePos = parentGeometry:AbsoluteToLocal(globalSafePos)
  return localSafePos
end

-- Original source @FoldItemDetail.lua, lines 810-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:GetParentWidget]
FoldItemDetail.GetParentWidget = function(self)
  return self._parentWidget
end

-- Original source @FoldItemDetail.lua, lines 816-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:SetCustomVisibilityControllLogic]
FoldItemDetail.SetCustomVisibilityControllLogic = function(self, bCustom)
  self._bCustomVisibilityControllLogic = bCustom
end

-- Original source @FoldItemDetail.lua, lines 820-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:GetItem]
FoldItemDetail.GetItem = function(self)
  return self._itemStruct
end

-- Original source @FoldItemDetail.lua, lines 824-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnNavBack]
FoldItemDetail.OnNavBack = function(self)
  ItemDetailLogic.CloseLastPopUI()
  return true
end

-- Original source @FoldItemDetail.lua, lines 829-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnActivate]
FoldItemDetail.OnActivate = function(self)
  self:_SetValid(true)
  self._bCustomVisibilityControllLogic = false
  self._bCanDrag = false
  self.canClose = true
  self._bSwallowBgTouch = false
  self:SetCppValue("bSwallowClick", false)
  self:SetCloseBtnVisible(true)
end

-- Original source @FoldItemDetail.lua, lines 839-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.FoldItemDetail][string:OnDeactivate]
FoldItemDetail.OnDeactivate = function(self)
  self:_SetValid(false)
  self:ProcessClose()
end

return FoldItemDetail
