-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate
-- Debug sources: @IVShopItemTemplate.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVShopItemTemplate = {}

-- Original source @IVShopItemTemplate.lua, lines 33-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:Ctor]
IVShopItemTemplate.Ctor = function(self)
  self._bBindCommonItemClickEvent = false
  self._wtBtnItem = self:Wnd("wtButton_Item", UIButton)
  self._wtBtnItem:Event("OnClicked", self.OnBtnItemClick, self)
  self._wtBtnItem:Event("OnHovered", self.OnBtnItemHover, self)
  self._wtItemIcon = self:Wnd("wtItemIcon", IVMainIconComponent)
  self._wtItemBg = self:Wnd("wtItemBg", UIWidgetBase)
  self._wtItemQuality = self:Wnd("wtItemQuality", UIWidgetBase)
  self._wtTopLeftIconText = self:Wnd("wtTopLeftIconText", IVTextIconComponent)
  self._wtTopLeftIconText:SetComponentPos(EIVSlotPos.TopLeft)
  self._wtBottomLeftIconText = self:Wnd("wtBottomLeftIconText", IVTextIconComponent)
  self._wtBottomLeftIconText:SetComponentPos(EIVSlotPos.BottomLeft)
  self._wtBottomLeftIconText_1 = self:Wnd("wtBottomLeftIconText_01", IVTextIconComponent)
  self._wtBottomLeftIconText_1:SetComponentPos(EIVSlotPos.BottomLeft)
  self._wtBottomRightIconText = self:Wnd("wtBottomRightIconText", IVTextIconComponent)
  self._wtBottomRightIconText:SetComponentPos(EIVSlotPos.BottomRight)
  self._wtMaskCanvas = self:Wnd("CanvasPanel_mask", UIWidgetBase)
  self.itemviewMode = CommonWidgetConfig.EIVItemViewMode.ShopItemView
  self.WBP_SlotItemView = self:Wnd("WBP_SlotItemView", UIWidgetBase)
  self._wtTipAnchor = UIUtil.WndTipsAnchor(self, "wtTipAnchor", self.OnShowInstruction, self.OnHideInstruction)
  self._wtLightEffectSlot = self:Wnd("LightEffectSlot", UIWidgetBase)
  self:_InitDefaultInteractive()
  self:_InitialSetupComponents()
  self._fClickCallbackIns = nil
  self._timerHandle = nil
  self._fOnTimerUpdate = nil
  self._bShowInstruction = false
  self._skinItem = nil
end

-- Original source @IVShopItemTemplate.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:BindFocusReceivedCallback]
IVShopItemTemplate.BindFocusReceivedCallback = function(self, focusReceivedCallbackIns)
  self._fFocusReceivedCallbackIns = focusReceivedCallbackIns
end

-- Original source @IVShopItemTemplate.lua, lines 92-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_OnFocusReceived]
IVShopItemTemplate.OnFocusReceived = function(self)
  if self._fFocusReceivedCallbackIns then
    self._fFocusReceivedCallbackIns()
  end
end

-- Original source @IVShopItemTemplate.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetClickIsIgnored]
IVShopItemTemplate.SetClickIsIgnored = function(self, bInIgnore)
  self._wtBtnItem:SetClickIsIgnored(bInIgnore)
end

-- Original source @IVShopItemTemplate.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetIsFocusable]
IVShopItemTemplate.SetIsFocusable = function(self, bInFocusable)
  self._wtBtnItem:SetIsFocusable(bInFocusable)
end

-- Original source @IVShopItemTemplate.lua, lines 108-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_InitDefaultInteractive]
IVShopItemTemplate.InitDefaultInteractive = function(self)
  local slotItemView = self.WBP_SlotItemView
  self.itemviewPanel:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @IVShopItemTemplate.lua, lines 117-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_InitialSetupComponents]
IVShopItemTemplate.InitialSetupComponents = function(self)
  self:RegisterComponent(EComp.ItemIcon, self._wtItemIcon)
  self:RegisterComponent(EComp.ItemBg, self._wtItemBg)
  self:RegisterComponent(EComp.ItemQuality, self._wtItemQuality)
  self:RegisterComponent(EComp.TopLeftIconText, self._wtTopLeftIconText)
  self:RegisterComponent(EComp.BottomLeftIconText, self._wtBottomLeftIconText)
  self:RegisterComponent(EComp.BottomLeftExpireIcon, self._wtBottomLeftIconText_1)
  self:RegisterComponent(EComp.BottomRightIconText, self._wtBottomRightIconText)
  self._wtTopLeftIconText:SetStyle(CommonWidgetConfig.EIVIconTextStyle.ItemName)
  self._wtBottomLeftIconText_1:SetStyle(CommonWidgetConfig.EIVIconTextStyle.StashExpire)
end

-- Original source @IVShopItemTemplate.lua, lines 142-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnOpen]
IVShopItemTemplate.OnOpen = function(self)
  if self._bBindCommonItemClickEvent then
    self:AddLuaEvent(CommonWidgetConfig.Events.evtItemSetSelected, self.SetSelected, self)
    self:AddLuaEvent(CommonWidgetConfig.Events.evtInGameItemSelected, self.SetSelected, self)
  end
  local bOpenDebug = self:_InternalEnableDebug()
  if bOpenDebug then
    self:AddLuaEvent(Module.GM.Config.evtToggleDebugWeaponIconInfo, self.OpenWeaponDebugClick, self)
  end
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self.OnPakDownloadResult, self)
end

-- Original source @IVShopItemTemplate.lua, lines 155-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:AddShopSelectedEvent]
IVShopItemTemplate.AddShopSelectedEvent = function(self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtItemSetSelected, self.SetItemSelected, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtInGameItemSelected, self.SetItemSelected, self)
end

-- Original source @IVShopItemTemplate.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:RemoveShopSelectedEvent]
IVShopItemTemplate.RemoveShopSelectedEvent = function(self)
  self:RemoveLuaEvent(CommonWidgetConfig.Events.evtItemSetSelected, self.SetItemSelected)
  self:RemoveLuaEvent(CommonWidgetConfig.Events.evtInGameItemSelected, self.SetItemSelected)
end

-- Original source @IVShopItemTemplate.lua, lines 165-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnClose]
IVShopItemTemplate.OnClose = function(self)
  self._wtTipAnchor:HideTipsManually()
  self:RemoveAllLuaEvent()
  if self._fClickCallbackIns then
    self._fClickCallbackIns = nil
  end
  self:ReleaseTimer()
  self._skinItem = nil
end

-- Original source @IVShopItemTemplate.lua, lines 174-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnShow]
IVShopItemTemplate.OnShow = function(self)
end

-- Original source @IVShopItemTemplate.lua, lines 184-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnInitExtraData]
IVShopItemTemplate.OnInitExtraData = function(self, templateParams)
  if not templateParams then
    return
  end
  if templateParams.bBindCommonItemClickEvent ~= nil then
    self._bBindCommonItemClickEvent = templateParams.bBindCommonItemClickEvent
  end
end

-- Original source @IVShopItemTemplate.lua, lines 194-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnClicked]
IVShopItemTemplate.OnClicked = function(self)
  self._bCanShowInstruction = false
  if self._fDoubleClickCallbackIns then
    if self._clickDelayHandle then
      Timer.CancelDelay(self._clickDelayHandle)
      self:OnDoubleClicked()
    else
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILobbyWHClick)
      self._clickDelayHandle = Timer.DelayCall(0.2, self.OnShowDetail, self)
      self:OnSingleClicked()
    end
  else
    self:OnShowDetail()
    self:OnSingleClicked()
  end
end

-- Original source @IVShopItemTemplate.lua, lines 211-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnSingleClicked]
IVShopItemTemplate.OnSingleClicked = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILobbyWHClick)
  if self._fClickCallbackIns then
    self._fClickCallbackIns()
  end
end

-- Original source @IVShopItemTemplate.lua, lines 218-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnDoubleClicked]
IVShopItemTemplate.OnDoubleClicked = function(self)
  if self._fDoubleClickCallbackIns then
    self._wtTipAnchor:HideTipsManually()
    self._fDoubleClickCallbackIns()
  end
  self._bCanShowInstruction = true
  self._clickDelayHandle = nil
end

-- Original source @IVShopItemTemplate.lua, lines 227-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnShowDetail]
IVShopItemTemplate.OnShowDetail = function(self)
  if self._fDetailCallbackIns then
    self._wtTipAnchor:HideTipsManually()
    self._fDetailCallbackIns()
  end
  self._bCanShowInstruction = true
  self._clickDelayHandle = nil
end

-- Original source @IVShopItemTemplate.lua, lines 236-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnDragDetected]
IVShopItemTemplate.OnDragDetected = function(self, inGeometry, inDragDropEvent, operation)
  if self._fDragCallbackIns then
    local previewItem = Module.CommonWidget:GetOrCreateDragItemView()
    local geometry = self:GetCachedGeometry()
    local viewSize = geometry:GetLocalSize()
    if Module.CommonWidget:IsInMultiSelectedMode() then
      previewItem:SetMultipleItems(#Module.CommonWidget:GetSelectedItems(), viewSize.X, viewSize.Y)
    else
      if self._skinItem and self.item.itemMainType == EItemType.Receiver then
        local weaponDesc, partIndexs = WeaponHelperTool.GetWeaponDescriptionFromSkinID(self._skinItem.id)
        if isvalid(weaponDesc) then
          if ItemHelperTool.IsMysticalSkin(self._skinItem.id) then
            WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, self._skinItem:GetRawPropInfo())
          end
          self.item:SetRawDescObj(weaponDesc)
        end
      end
      previewItem:SetItem(self.item, viewSize.X, viewSize.Y)
    end
    operation.WidgetReference = self
    operation.DefaultDragVisual = previewItem
    self._fDragCallbackIns()
  end
end

-- Original source @IVShopItemTemplate.lua, lines 264-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnDragEnd]
IVShopItemTemplate.OnDragEnd = function(self)
  if self._fDragEndCallbackIns then
    self._fDragEndCallbackIns()
  end
end

-- Original source @IVShopItemTemplate.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnBtnItemClick]
IVShopItemTemplate.OnBtnItemClick = function(self)
  self:OnClicked()
end

-- Original source @IVShopItemTemplate.lua, lines 274-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnBtnItemHover]
IVShopItemTemplate.OnBtnItemHover = function(self)
  if self._fHoverCallbackIns then
    self._fHoverCallbackIns()
  end
  self:ItemViewOnHover()
end

-- Original source @IVShopItemTemplate.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetButtonEnable]
IVShopItemTemplate.SetButtonEnable = function(self, bEnable)
  self._wtBtnItem:SetVisibility(bEnable and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
end

-- Original source @IVShopItemTemplate.lua, lines 285-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:BindClickCallback]
IVShopItemTemplate.BindClickCallback = function(self, fClickCallbackIns)
  self._fClickCallbackIns = fClickCallbackIns
end

-- Original source @IVShopItemTemplate.lua, lines 289-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:BindHoverCallback]
IVShopItemTemplate.BindHoverCallback = function(self, fHoverCallbackIns)
  self._fHoverCallbackIns = fHoverCallbackIns
end

-- Original source @IVShopItemTemplate.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:BindDoubleClickCallback]
IVShopItemTemplate.BindDoubleClickCallback = function(self, fClickCallbackIns)
  self._fDoubleClickCallbackIns = fClickCallbackIns
end

-- Original source @IVShopItemTemplate.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:BindDetailCallback]
IVShopItemTemplate.BindDetailCallback = function(self, fDetailCallbackIns)
  self._fDetailCallbackIns = fDetailCallbackIns
end

-- Original source @IVShopItemTemplate.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:BindDragCallback]
IVShopItemTemplate.BindDragCallback = function(self, fDragCallbackIns)
  self._fDragCallbackIns = fDragCallbackIns
end

-- Original source @IVShopItemTemplate.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:BindDragEndCallback]
IVShopItemTemplate.BindDragEndCallback = function(self, fDragEndCallbackIns)
  self._fDragEndCallbackIns = fDragEndCallbackIns
end

-- Original source @IVShopItemTemplate.lua, lines 309-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetGivenInstructionContents]
IVShopItemTemplate.SetGivenInstructionContents = function(self, givenInstructionContents)
  self._givenInstructionContents = givenInstructionContents
end

-- Original source @IVShopItemTemplate.lua, lines 314-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetSelected]
IVShopItemTemplate.SetSelected = function(self, item, bSelected)
  local bSelfSelected = false
  if item and self.item == item and bSelected then
    bSelfSelected = true
  else
    bSelfSelected = bSelected
  end
  self:_SelfSetSelected(bSelfSelected)
end

-- Original source @IVShopItemTemplate.lua, lines 328-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetItemSelected]
IVShopItemTemplate.SetItemSelected = function(self, item, bSelected)
  local bSelfSelected = false
  if item and self.item == item and bSelected then
    bSelfSelected = true
  end
  self:_SelfSetSelected(bSelfSelected)
end

-- Original source @IVShopItemTemplate.lua, lines 343-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:RefreshView]
IVShopItemTemplate.RefreshView = function(self)
  self:_InitialSetupComponents()
  IVTemplateBase.RefreshView(self)
end

-- Original source @IVShopItemTemplate.lua, lines 351-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_SelfSetSelected]
IVShopItemTemplate.SelfSetSelected = function(self, bSelected)
  if bSelected then
    local selectedComp = self:FindOrAdd(EComp.ItemSelected, UIName2ID.IVItemSelectedComponent, EIVSlotPos.BgLayer)
    if selectedComp then
      selectedComp:PlayAnim()
    else
      logerror("selectedComp is nil, pls check")
    end
    local mainIconComp = self:GetComponent(EComp.ItemIcon)
    if mainIconComp.PlaySelectedAnim then
      mainIconComp:PlaySelectedAnim()
    end
  else
  end
  self:EnableComponent(EComp.ItemSelected, bSelected)
end

-- Original source @IVShopItemTemplate.lua, lines 371-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:ClearMaskChildren]
IVShopItemTemplate.ClearMaskChildren = function(self)
  if self._wtMaskCanvas then
    UILightWidget.PureClearChildren(self._wtMaskCanvas)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 377-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:RemoveShopDisableMask]
IVShopItemTemplate.RemoveShopDisableMask = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtMaskCanvas)
end

-- Original source @IVShopItemTemplate.lua, lines 381-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:AddChildToMask]
IVShopItemTemplate.AddChildToMask = function(self, subUINavID)
  subUINavID = setdefault(subUINavID, UIName2ID.IVItemSoldOut)
  self:RemoveShopDisableMask()
  local disableMask, instanceId = Facade.UIManager:AddSubUI(self, subUINavID, self._wtMaskCanvas)
  disableMask = getfromweak(disableMask)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(disableMask)
  if canvasSlot then
    canvasSlot:SetOffsets(commonOffset)
    canvasSlot:SetAnchors(commonAnchor)
  end
  return disableMask
end

-- Original source @IVShopItemTemplate.lua, lines 400-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:GetMaskCanvas]
IVShopItemTemplate.GetMaskCanvas = function(self)
  return self._wtMaskCanvas
end

-- Original source @IVShopItemTemplate.lua, lines 404-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:CheckIsShowDownLoadComp]
IVShopItemTemplate.CheckIsShowDownLoadComp = function(self)
  local itemMainType = self.item and self.item.itemMainType
  local isFirearm = itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver
  if not isFirearm then
    return
  end
  local itemId = self.item and self.item.id or nil
  if not itemId then
    self:EnableComponent(EComp.TopRightDownload, false)
    return
  end
  local bDownloaded = true
  local downloadType
  if itemId then
    downloadType = Module.LitePackage:GetDownloadCategary(itemId)
    if downloadType and downloadType ~= "None" then
      bDownloaded = LiteDownloadManager:GetModuleStateByModuleName(downloadType) == 1
    end
  end
  if bDownloaded then
    self:EnableComponent(EComp.TopRightDownload, false)
    return
  end
  local downloadComp = self:FindOrAdd(EComp.TopRightDownload, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight)
  downloadComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.WeaponDownload)
  self:EnableComponent(EComp.TopRightDownload, true)
  downloadComp:RefreshComponent()
end

-- Original source @IVShopItemTemplate.lua, lines 449-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionMandelBrickItem]
IVShopItemTemplate.InitCollectionMandelBrickItem = function(self, item)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self:InitItem(item)
  local topPropId
  if isvalid(item) then
    topPropId = Module.Collection:GetMandelBrickTopPrizeItemId(item.id)
  end
  if topPropId ~= nil then
    local topPrizeIconComp = self:FindOrAdd(EComp.SecondaryIcon, UIName2ID.IVMainIconComponent, EIVSlotPos.IconLayer)
    local propInfo = {
      id = topPropId,
      gid = 0,
      num = 1
    }
    if ItemHelperTool.IsMysticalSkin(topPropId) then
      ItemBaseTool.SetMysticalSkinPropBestAppearance(propInfo)
    end
    local topPrizeItem = ItemHelperTool.CreateItemByPropInfo(propInfo)
    topPrizeIconComp:BindItem(topPrizeItem)
    topPrizeIconComp:RefreshComponent()
  end
  self:EnableComponent(EComp.SecondaryIcon, topPropId ~= nil)
  local NumIconTextComp = self:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  NumIconTextComp:ShowTextOnly(item.num or 0)
  NumIconTextComp:SetCornerStyle()
  local itemIconComp = self:GetComponent(EComp.ItemIcon)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(itemIconComp)
  local bottomAnchor = FAnchors()
  bottomAnchor.Minimum = LuaGlobalConst.BOTTOM_LEFT_VECTOR
  bottomAnchor.Maximum = LuaGlobalConst.BOTTOM_LEFT_VECTOR
  canvasSlot:SetAnchors(bottomAnchor)
  canvasSlot:SetOffsets(FMargin(10, -20, 80, 80))
  canvasSlot:SetAlignment(FVector2D(0, 1))
  itemIconComp:SetIconOffset(FMargin(0, 0, 0, 0))
  self:EnableComponent(EComp.BottomRightIconText, true)
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.SuperHigh)
  self:EnableComponent(EComp.GreyMask, false)
  local nameComp = self:FindOrAdd(EComp.TopLeftTwoLineText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  nameComp:RefreshComponent()
  self:EnableComponent(EComp.TopLeftIconText, false)
  self:EnableComponent(EComp.TopLeftTwoLineText, true)
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 493-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionWeaponSkinItem]
IVShopItemTemplate.InitCollectionWeaponSkinItem = function(self, item, baseWeaponId, bOwned, bApplied, instanceNum, rightsType, bInRandomPool)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self:EnableComponent(EComp.TopLeftIconText, false)
  local itemNameComp = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  itemNameComp:SetBaseWeaponName(false)
  self:EnableComponent(EComp.TopRightItemNameText, true)
  local appliedComp = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self:EnableComponent(EComp.TopRightIconText, bApplied and (bOwned or rightsType and 0 < rightsType))
  local inRandomPoolComp = self:FindOrAdd(EComp.RandomSkin, UIName2ID.IVRandomSkinComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self:EnableComponent(EComp.RandomSkin, not bApplied and bInRandomPool and (bOwned or rightsType and 0 < rightsType))
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.SuperHigh)
  if maskLockComp then
    maskLockComp:SetDescText("")
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(maskLockComp)
    if canvasSlot then
      canvasSlot:SetZOrder(EIVCompOrder.SuperHigh)
    end
  end
  self:EnableComponent(EComp.GreyMask, not bOwned and (not rightsType or rightsType == 0))
  local weaponItem
  if baseWeaponId ~= nil then
    weaponItem = Module.CommonWidget.Field:GetWeaponItem(baseWeaponId)
    if not weaponItem then
      weaponItem = ItemBase:New(baseWeaponId)
      Module.CommonWidget.Field:AddWeaponItem(baseWeaponId, weaponItem)
    end
    local weaponDesc, partIndexs = WeaponHelperTool.GetWeaponDescriptionFromSkinID(item.id)
    if isvalid(weaponDesc) then
      if ItemHelperTool.IsMysticalSkin(item.id) then
        WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, item:GetRawPropInfo())
      end
      weaponItem:SetRawDescObj(weaponDesc)
    end
  end
  self:InitItem(weaponItem or item)
  if rightsType == ERightsType.Cybercafe then
    self._wtBottomRightIconText:ShowIconOnly("PaperSprite'/Game/UI/UIAtlas/System/Hall/BakedSprite/Hall_Icon_33.Hall_Icon_33'")
  elseif rightsType == ERightsType.University then
    self._wtBottomRightIconText:ShowIconOnly("PaperSprite'/Game/UI/UIAtlas/System/Hall/BakedSprite/Hall_Icon_32.Hall_Icon_32'")
  end
  self._wtBottomRightIconText:SetCornerStyle()
  self._wtBottomRightIconText:RefreshComponent()
  self:EnableComponent(EComp.BottomRightIconText, rightsType and rightsType ~= ERightsType.None)
  if ItemHelperTool.IsMysticalSkin(item.id) then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Market_Icon_0002.CommonHall_Market_Icon_0002'"
    self._wtBottomLeftIconText:ShowIconAndText(iconPath, bOwned == true and StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.MysticalInstanceNum, {
      InstanceNum = tostring(instanceNum or 0)
    }) or Module.CommonWidget.Config.Loc.Mystical)
    self._wtBottomLeftIconText:SetCornerStyle()
    self._wtBottomLeftIconText:RefreshComponent()
    self:EnableComponent(EComp.BottomLeftIconText, true)
  end
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 546-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionRandomSkinItem]
IVShopItemTemplate.InitCollectionRandomSkinItem = function(self, item, bRandomGroupApplied)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self._wtItemQuality:Collapsed()
  local selectedComp = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self:EnableComponent(EComp.TopRightIconText, bRandomGroupApplied)
  local itemNameComp = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  itemNameComp:SetBaseWeaponName(item.name)
  itemNameComp:RefreshComponent()
  itemNameComp:ClearLinkageType()
  itemNameComp:SetMainTxt(StringUtil.Key2StrFormat(Module.Collection.Config.Loc.RandomSkinItemTitle, {
    FirearmName = item.name
  }))
  self._wtItemIcon:SetIconFromPath("PaperSprite'/Game/UI/UIAtlas/CommonHall/Sp/CommonHall_SP_01.CommonHall_SP_01'")
  self:EnableComponent(EComp.ItemIcon, true)
  self:EnableComponent(EComp.TopRightItemNameText, true)
  self:EnableComponent(EComp.TopLeftIconText, false)
  self:EnableComponent(EComp.BottomRightIconText, false)
  self:EnableComponent(EComp.BottomLeftIconText, false)
  self:EnableComponent(EComp.GreyMask, false)
  self:EnableComponent(EComp.RandomSkin, false)
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 569-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionCamouflageItem]
IVShopItemTemplate.InitCollectionCamouflageItem = function(self, info, currentNum, maxNum, bActivated)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self._wtItemQuality:Collapsed()
  local qualityColor = ItemConfigTool.GetItemQualityLinearColor(0)
  local name = ""
  local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SetUp_Icon_0006.CommonHall_SetUp_Icon_0006"
  local camouflageDataRow = Facade.TableManager:GetRowByKey("WeaponSkin/SkinPattern", info.patternId)
  if camouflageDataRow then
    if camouflageDataRow.SkinIconPath.AssetPathName ~= "None" then
      iconPath = camouflageDataRow.SkinIconPath
    end
    qualityColor = ItemConfigTool.GetItemQualityLinearColor(camouflageDataRow.SkinQuality, 0.25)
    name = camouflageDataRow.SkinName
  end
  local actualImgComponent = self._wtItemIcon:GetActualIconImg()
  if actualImgComponent then
    actualImgComponent:AsyncSetImagePath(iconPath)
  end
  self:EnableComponent(EComp.ItemIcon, true)
  local nameComp = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  nameComp:SetBaseWeaponName(true)
  nameComp:SetMainTxt(name)
  nameComp:ClearLinkageType()
  nameComp:RefreshComponent()
  nameComp:SetQualityColor(qualityColor)
  self:EnableComponent(EComp.TopRightItemNameText, true)
  local iconTextComp = self:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  iconTextComp:ShowIconAndText("PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Market_Icon_0002.CommonHall_Market_Icon_0002'", tostring(currentNum) .. "/" .. tostring(maxNum))
  iconTextComp:SetCornerStyle()
  iconTextComp:RefreshComponent()
  if bActivated then
    local activatedComp = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVActivatedComponent, EIVSlotPos.TopRight, EIVCompOrder.HighestOrder)
  end
  self:EnableComponent(EComp.TopRightIconText, bActivated)
  if self._wtItemIcon then
    local wtMainIconSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtItemIcon._wtScaleBox)
    if wtMainIconSlot then
      wtMainIconSlot:SetOffsets(Module.CommonWidget.Field.itemviewConfig[6].SmallContainerPadding)
    end
  end
  self:EnableComponent(EComp.BottomRightIconText, true)
  self:EnableComponent(EComp.ItemIcon, true)
  self:EnableComponent(EComp.TopLeftIconText, false)
  self:EnableComponent(EComp.BottomLeftIconText, false)
  self:EnableComponent(EComp.GreyMask, false)
  self:EnableComponent(EComp.RandomSkin, false)
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 620-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionRandomSkinPoolItem]
IVShopItemTemplate.InitCollectionRandomSkinPoolItem = function(self, item, baseWeaponId)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self:EnableComponent(EComp.TopLeftIconText, false)
  local itemNameComp = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  local wearAndRatityComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  wearAndRatityComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.SkinRarity)
  local weaponItem
  if baseWeaponId ~= nil then
    weaponItem = Module.CommonWidget.Field:GetWeaponItem(baseWeaponId)
    if not weaponItem then
      weaponItem = ItemBase:New(baseWeaponId)
      Module.CommonWidget.Field:AddWeaponItem(baseWeaponId, weaponItem)
    end
    local weaponDesc, partIndexs = WeaponHelperTool.GetWeaponDescriptionFromSkinID(item.id)
    if isvalid(weaponDesc) then
      if ItemHelperTool.IsMysticalSkin(item.id) then
        WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, item:GetRawPropInfo())
      end
      weaponItem:SetRawDescObj(weaponDesc)
    end
  end
  self:InitItem(weaponItem or item)
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 645-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionMysticalSkinItem]
IVShopItemTemplate.InitCollectionMysticalSkinItem = function(self, item, baseWeaponId, bApplied, bLocked, lockText, wearText)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self:EnableComponent(EComp.TopLeftIconText, false)
  local mysticalSkinName = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  local wearAndRatityComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  wearAndRatityComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.SkinRarity)
  local selectedComp = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self:EnableComponent(EComp.TopRightIconText, bApplied)
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.SuperHigh)
  if maskLockComp then
    if lockText ~= nil then
      maskLockComp:SetDescText(lockText)
    else
      maskLockComp:SetDescText("")
    end
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(maskLockComp)
    if canvasSlot then
      canvasSlot:SetZOrder(EIVCompOrder.SuperHigh)
    end
  end
  maskLockComp:IsShowLockIcon(not bApplied)
  self:EnableComponent(EComp.GreyMask, bLocked)
  local weaponItem
  if baseWeaponId ~= nil then
    weaponItem = Module.CommonWidget.Field:GetWeaponItem(baseWeaponId)
    if not weaponItem then
      weaponItem = ItemBase:New(baseWeaponId)
      Module.CommonWidget.Field:AddWeaponItem(baseWeaponId, weaponItem)
    end
    local weaponDesc, partIndexs = WeaponHelperTool.GetWeaponDescriptionFromSkinID(item.id)
    if isvalid(weaponDesc) then
      if ItemHelperTool.IsMysticalSkin(item.id) then
        WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, item:GetRawPropInfo())
      end
      weaponItem:SetRawDescObj(weaponDesc)
    end
  end
  self._skinItem = item
  self:InitItem(weaponItem or item)
  if wearText ~= nil then
    wearAndRatityComp:ShowSecondText(wearText)
  end
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 691-718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionMysticalPendantItem]
IVShopItemTemplate.InitCollectionMysticalPendantItem = function(self, item, bApplied, bLocked, lockText)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self:EnableComponent(EComp.TopLeftIconText, false)
  local mysticalPendantName = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  local wearAndRatityComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  wearAndRatityComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.SkinRarity)
  self:EnableComponent(EComp.BottomLeftIconText, true)
  local selectedComp = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self:EnableComponent(EComp.TopRightIconText, bApplied)
  local pendantShading = self:FindOrAdd(EComp.CommercializeShading, UIName2ID.IVCommercializeShadingComponent, EIVSlotPos.MaskLayer, EIVCompOrder.DefaultOrder)
  self:EnableComponent(EComp.CommercializeShading, ItemHelperTool.GetQualityTypeById(item.id) == ItemDetailConfig.MysticalPendantPlusId)
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.SuperHigh)
  if maskLockComp then
    if lockText ~= nil then
      maskLockComp:SetDescText(lockText)
    else
      maskLockComp:SetDescText("")
    end
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(maskLockComp)
    if canvasSlot then
      canvasSlot:SetZOrder(EIVCompOrder.SuperHigh)
    end
  end
  maskLockComp:IsShowLockIcon(not bApplied)
  self:EnableComponent(EComp.GreyMask, bLocked)
  self:InitItem(item)
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 721-735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitStoreWeaponItem]
IVShopItemTemplate.InitStoreWeaponItem = function(self, item)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self:InitItem(item)
  local iconComponent = self:GetComponent(EComp.ItemIcon)
  if iconComponent then
    iconComponent:SetConfigOffsets()
  end
  local nameComp = self:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  nameComp:ShowTextOnly(item.name)
  nameComp:SetCornerStyle()
  self:EnableComponent(EComp.TopLeftIconText, true)
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer)
  self:EnableComponent(EComp.GreyMask, false)
end

-- Original source @IVShopItemTemplate.lua, lines 737-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitWeaponSkinItem]
IVShopItemTemplate.InitWeaponSkinItem = function(self, item)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self:InitItem(item)
  local iconComponent = self:GetComponent(EComp.ItemIcon)
  if iconComponent then
    iconComponent:SetConfigOffsets()
  end
  local oldNameComp = self:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  local nameComp = self:FindOrAdd(EComp.TopLeftNewTag, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  nameComp:RefreshComponent()
  self:EnableComponent(EComp.TopLeftIconText, false)
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer)
  self:EnableComponent(EComp.GreyMask, false)
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 755-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitStoreWeaponItemWithPrice]
IVShopItemTemplate.InitStoreWeaponItemWithPrice = function(self, item, iconPath, price)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  local nameComp = self:FindOrAdd(EComp.TopLeftNewTag, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  self:InitItem(item)
  local iconComponent = self:GetComponent(EComp.ItemIcon)
  if iconComponent then
    iconComponent:SetConfigOffsets()
  end
  self:EnableComponent(EComp.TopLeftIconText, false)
  self:SetAnchorIfOverFlow()
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer)
  self:EnableComponent(EComp.GreyMask, false)
  if price ~= nil and 1 < price then
    local priceComp = self:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
    if iconPath ~= nil and iconPath ~= "" then
      priceComp:ShowIconAndText(iconPath, MathUtil.GetNumberFormatStr(price))
    else
      priceComp:ShowTextOnly(price)
    end
    priceComp:SetCornerStyle()
    self:EnableComponent(EComp.BottomRightIconText, true)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 783-847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitAuctionItem]
IVShopItemTemplate.InitAuctionItem = function(self, item, info, bShowNum, bShowTopRightNum)
  bShowTopRightNum = setdefault(bShowTopRightNum, false)
  self._wtTopLeftIconText:EnableComponent(false)
  self:InitItem(item)
  local iconComponent = self:GetComponent(EComp.ItemIcon)
  if iconComponent then
    iconComponent:SetConfigOffsets()
  end
  self:CheckIsShowDownLoadComp()
  local iconTextCountComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
  if not bShowNum then
    self:EnableComponent(EComp.BottomLeftIconText, false)
  else
    iconTextCountComp:ShowTextOnly(string.format(Module.Auction.Config.Loc.GoodInSaleNum, info.cur_num))
    iconTextCountComp:SetCornerStyle()
    self:EnableComponent(EComp.BottomLeftIconText, true)
  end
  local itemNameComp = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  itemNameComp:RefreshComponent()
  self:SetAnchorIfOverFlow()
  if bShowTopRightNum then
    local topRightNum = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight, EIVCompOrder.Order1)
    topRightNum:ShowTextOnly(string.format(Module.CommonWidget.Config.Loc.MultiplyStr, info.cur_num))
    topRightNum:SetCornerStyle()
    self:EnableComponent(EComp.TopRightIconText, true)
  end
  local iconTextPriceComp = self:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  local currencyClientType = MapCurrencyId2ClientType[info.guide_currency] or MapCurrencyId2ClientType[ECurrencyItemId.UnBindBankNote]
  local minPriceStr = "--"
  if info.min_price > 0 then
    minPriceStr = MathUtil.GetNumberFormatStr(info.min_price)
  end
  local iconPath = ECurrencyClientType2ImgPath[currencyClientType]
  iconTextPriceComp:ShowIconAndText(iconPath, MathUtil.GetNumberFormatStr(minPriceStr))
  iconTextPriceComp:SetCornerStyle()
  self:EnableComponent(EComp.BottomRightIconText, true)
  self:ClearMaskChildren()
  local bTransaction = Server.AuctionServer:CheckIsInSaleList(info.prop_id)
  if not bTransaction then
    local disableMask = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVItemSoldOut, EIVSlotPos.MaskLayer)
    disableMask:SetCppValue("Type", 1)
    disableMask:Set_Type()
    self:EnableComponent(EComp.GreyMask, true)
  else
    self:EnableComponent(EComp.GreyMask, false)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 849-960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitMarketItem]
IVShopItemTemplate.InitMarketItem = function(self, item, info)
  local itemType = Server.MarketServer:GetMarketItemType(item.id)
  if itemType == EMarketSubPageType.MysticalSkin then
    local propInfo = item:GetRawPropInfo()
    if propInfo then
      if IsConsole() and Server.PlatformPrivilegeServer.hasUseUserGeneratedContentPrivilege == false and propInfo.mystical_skin_data then
        propInfo.mystical_skin_data.custom_name = nil
      end
      local weaponDesc = item:GetRawDescObj()
      if isvalid(weaponDesc) then
        WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, propInfo)
      end
    end
  end
  self:InitItem(item)
  local iconComponent = self:GetComponent(EComp.ItemIcon)
  if iconComponent then
    iconComponent:SetConfigOffsets()
  end
  local pendantShading = self:FindOrAdd(EComp.CommercializeShading, UIName2ID.IVCommercializeShadingComponent, EIVSlotPos.MaskLayer, EIVCompOrder.DefaultOrder)
  if pendantShading then
    if ItemHelperTool.IsMysticalPendant(item.id) then
      local level = ItemHelperTool.GetQualityTypeById(item.id)
      if level == ItemDetailConfig.MysticalPendantPlusId then
        self:EnableComponent(EComp.CommercializeShading, true)
        pendantShading:RefreshComponent()
      else
        self:EnableComponent(EComp.CommercializeShading, false)
      end
    else
      self:EnableComponent(EComp.CommercializeShading, false)
    end
  end
  if itemType == EMarketSubPageType.MysticalSkin then
    local wearAndRatityComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
    wearAndRatityComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.SkinRarity)
    wearAndRatityComp:RefreshComponent()
  elseif itemType == EMarketSubPageType.MysticalPendant then
    local wearAndRatityComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
    wearAndRatityComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.SkinRarity)
    wearAndRatityComp:RefreshComponent()
  elseif (itemType == EMarketSubPageType.MandelBrick or itemType == EMarketSubPageType.MeleeWeapon) and info and info.cur_num then
    local iconTextCountComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
    iconTextCountComp:ShowTextOnly(tostring(info.cur_num))
    iconTextCountComp:SetCornerStyle()
  end
  self:EnableComponent(EComp.BottomLeftIconText, true)
  self:EnableComponent(EComp.TopLeftIconText, false)
  local iconTextNameComp = self:FindOrAdd(EComp.TopLeftNewTag, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  iconTextNameComp:RefreshComponent()
  self:SetAnchorIfOverFlow()
  self:EnableComponent(EComp.TopLeftNewTag, true)
  local topRightComp = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight, EIVCompOrder.Order1)
  local iconPath = "PaperSprite'/Game/UI/UIAtlas/System/Market/BakedSprite/Market_De_07.Market_De_07"
  topRightComp:ShowIconOnly(iconPath)
  topRightComp:SetCornerStyle()
  if info and info.bShowTopRightIcon then
    self:EnableComponent(EComp.TopRightIconText, true)
  else
    self:EnableComponent(EComp.TopRightIconText, false)
  end
  local iconTextPriceComp = self:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  if not (info and info.buy_currency_id) or not info.sell_currency_id then
    self:EnableComponent(EComp.BottomRightIconText, false)
  else
    local currencyItemId = info.bShowBuyCurrency and info.buy_currency_id or info.sell_currency_id
    local currencyId = Module.Currency:ConvertCurrencyIdByItemId(currencyItemId)
    local currencyImgPath = Module.Currency:GetImgPath(currencyId)
    local minPriceStr = info.min_price and info.min_price > 0 and MathUtil.GetNumberFormatStr(info.min_price) or "--"
    iconTextPriceComp:ShowIconAndText(currencyImgPath, minPriceStr)
    iconTextPriceComp:SetCornerStyle()
    self:EnableComponent(EComp.BottomRightIconText, true)
  end
  self:ClearMaskChildren()
  if info and info.bSaleLocked and info.bSaleLockedText then
    local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer)
    if maskLockComp then
      maskLockComp:SetDescText(info.bSaleLockedText)
    end
    self:EnableComponent(EComp.GreyMask, true)
  else
    self:EnableComponent(EComp.GreyMask, false)
  end
  if itemType == EMarketSubPageType.MandelBrick or itemType == EMarketSubPageType.MeleeWeapon then
    local bgComponent = self:FindOrAdd(EComp.GiftBg, UIName2ID.IVBgComponent, EIVSlotPos.BgLayer, EIVCompOrder.MaskLayerOrder)
    bgComponent:SetBGIcon("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/CommonWeight_De_02.CommonWeight_De_02'")
    bgComponent:EnableComponent(true)
  else
    self:EnableComponent(EComp.GiftBg, false)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 962-1013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitActivityMandelItem]
IVShopItemTemplate.InitActivityMandelItem = function(self, item)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  self:InitItem(item)
  local topQuality = 0
  local topPropId
  local itemConfig = ItemConfigTool.GetItemConfigById(item.id)
  if itemConfig then
    local lotteryBoxGroupConfigRows = Server.StoreServer:GetLotteryBoxGroupConfigByID(itemConfig.ConnectedPool)
    for index, lotteryBoxGroupConfigRow in ipairs(lotteryBoxGroupConfigRows) do
      if lotteryBoxGroupConfigRow.CoreFlag == 1 then
        local lotteryBoxPropConfigRows = {}
        Server.StoreServer:GetLotteryBoxPropConfigByID(lotteryBoxGroupConfigRow.GroupID, lotteryBoxPropConfigRows)
        for index, lotteryBoxPropConfigRow in ipairs(lotteryBoxPropConfigRows) do
          local itemMainType = ItemHelperTool.GetMainTypeById(lotteryBoxPropConfigRow.PropID)
          if itemMainType == EItemType.WeaponSkin then
            itemConfig = ItemConfigTool.GetItemConfigById(lotteryBoxPropConfigRow.PropID)
            if itemConfig and topQuality < itemConfig.Quality then
              topQuality = itemConfig.Quality
              topPropId = lotteryBoxPropConfigRow.PropID
            end
          end
        end
      end
    end
    if topPropId ~= nil then
      local topPrizeIconComp = self:FindOrAdd(EComp.SecondaryIcon, UIName2ID.IVMainIconComponent, EIVSlotPos.IconLayer)
      local topPrizeItem = ItemBase:New(topPropId)
      topPrizeIconComp:BindItem(topPrizeItem)
      topPrizeIconComp:RefreshComponent()
    end
  end
  self:EnableComponent(EComp.SecondaryIcon, topPropId ~= nil)
  local NumIconTextComp = self:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  NumIconTextComp:ShowTextOnly(item.num or 0)
  NumIconTextComp:SetCornerStyle()
  local itemIconComp = self:GetComponent(EComp.ItemIcon)
  if IsHD() then
    itemIconComp:SetOffsets(FMargin(463, 23, 131, 23))
  else
    itemIconComp:SetOffsets(FMargin(334, 29, 84, 29))
  end
  self:EnableComponent(EComp.BottomRightIconText, true)
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer)
  self:EnableComponent(EComp.GreyMask, false)
  local nameComp = self:FindOrAdd(EComp.TopLeftTwoLineText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  nameComp:RefreshComponent()
  self:SetAnchorIfOverFlow()
  self:EnableComponent(EComp.TopLeftIconText, false)
  self:EnableComponent(EComp.TopLeftTwoLineText, true)
end

-- Original source @IVShopItemTemplate.lua, lines 1015-1023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:CreateShopDisableMask]
IVShopItemTemplate.CreateShopDisableMask = function(self, shopItem)
  self:RemoveShopDisableMask()
  local disableMask, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ShopItemDisableMaskView, self._wtMaskCanvas, nil, shopItem)
  self.instanceId = instanceId
  disableMask = getfromweak(disableMask)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(disableMask)
  canvasSlot:SetOffsets(commonOffset)
  canvasSlot:SetAnchors(commonAnchor)
end

-- Original source @IVShopItemTemplate.lua, lines 1025-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:BindTimerUpdateCallback]
IVShopItemTemplate.BindTimerUpdateCallback = function(self, fOnTimerUpdate)
  self._fOnTimerUpdate = fOnTimerUpdate
  self:ReleaseTimer()
  if self._fOnTimerUpdate then
    self._timerHandle = Timer:NewIns(1, 0)
    self._timerHandle:AddListener(self._fOnTimerUpdate, self)
    self._timerHandle:Start()
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1035-1040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:ReleaseTimer]
IVShopItemTemplate.ReleaseTimer = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1046-1052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetDisableMaskOffset]
IVShopItemTemplate.SetDisableMaskOffset = function(self, disableMask)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(disableMask)
  if canvasSlot and canvasSlot.SetOffsets and canvasSlot.SetAnchors then
    canvasSlot:SetOffsets(commonOffset)
    canvasSlot:SetAnchors(commonAnchor)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1054-1060.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:GetShopDisableMask]
IVShopItemTemplate.GetShopDisableMask = function(self)
  if self.instanceId then
    local disableMask = Facade.UIManager:GetSubUI(self, UIName2ID.ShopItemDisableMaskView, self.instanceId)
    return getfromweak(disableMask)
  end
  return nil
end

-- Original source @IVShopItemTemplate.lua, lines 1063-1065.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetDMInstanceId]
IVShopItemTemplate.SetDMInstanceId = function(self, instanceId)
  self.disableMaskInstanceId = instanceId
end

-- Original source @IVShopItemTemplate.lua, lines 1068-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:GetDMInstanceId]
IVShopItemTemplate.GetDMInstanceId = function(self)
  return self.disableMaskInstanceId
end

-- Original source @IVShopItemTemplate.lua, lines 1072-1075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnShowInstruction]
IVShopItemTemplate.OnShowInstruction = function(self)
  self._bShowInstruction = true
  self:_ShowGivenInstruction()
end

-- Original source @IVShopItemTemplate.lua, lines 1077-1080.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnHideInstruction]
IVShopItemTemplate.OnHideInstruction = function(self, reason)
  self._bShowInstruction = false
  self:_HideGivenInstruction(reason)
end

-- Original source @IVShopItemTemplate.lua, lines 1082-1085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:ShowGivenInstruction]
IVShopItemTemplate.ShowGivenInstruction = function(self)
  self:_HideGivenInstruction()
  self:_ShowGivenInstruction()
end

-- Original source @IVShopItemTemplate.lua, lines 1087-1089.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:HideGivenInstruction]
IVShopItemTemplate.HideGivenInstruction = function(self)
  self:_HideGivenInstruction()
end

-- Original source @IVShopItemTemplate.lua, lines 1091-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_ShowGivenInstruction]
IVShopItemTemplate.ShowGivenInstruction__L1091_1097 = function(self)
  if self._bShowInstruction and self._givenInstructionContents and self._bCanShowInstruction ~= false then
    self._tipHandle = Module.CommonTips:ShowAssembledTips(self._givenInstructionContents, self._wtTipAnchor)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1099-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_HideGivenInstruction]
IVShopItemTemplate.HideGivenInstruction__L1099_1104 = function(self, reason)
  if self._tipHandle then
    Module.CommonTips:RemoveAssembledTips(self._tipHandle, self._wtTipAnchor)
    self._tipHandle = nil
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1106-1109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:RegMiniTempleteInstanceId]
IVShopItemTemplate.RegMiniTempleteInstanceId = function(self, instanceId)
  self._miniTempleteInstanceList = setdefault(self._miniTempleteInstanceList, {})
  table.insert(self._miniTempleteInstanceList, instanceId)
end

-- Original source @IVShopItemTemplate.lua, lines 1111-1113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:GetMiniTempleteInstanceId]
IVShopItemTemplate.GetMiniTempleteInstanceId = function(self)
  return self._miniTempleteInstanceList or {}
end

-- Original source @IVShopItemTemplate.lua, lines 1115-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:ClearMiniTempleteInstanceId]
IVShopItemTemplate.ClearMiniTempleteInstanceId = function(self)
  self._miniTempleteInstanceList = {}
end

-- Original source @IVShopItemTemplate.lua, lines 1119-1126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:PlayIVAnimation]
IVShopItemTemplate.PlayIVAnimation = function(self, animName, loopNumber, playMode, speedScale, bRestoreState)
  self:PlayWidgetAnim(self[animName], loopNumber, playMode, speedScale, bRestoreState)
  local animComp = self:_GetAnimCompWidget()
  if animComp then
    animComp:PlayWidgetAnim(animComp[animName], loopNumber, playMode, speedScale, bRestoreState)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1128-1135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:StopIVAnimation]
IVShopItemTemplate.StopIVAnimation = function(self, animName)
  self:StopWidgetAnim(self[animName])
  local animComp = self:_GetAnimCompWidget()
  if animComp then
    animComp:StopWidgetAnim(animComp[animName])
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1138-1152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_GetAnimCompWidget]
IVShopItemTemplate.GetAnimCompWidget = function(self)
  local animCompWidgetWeak = Facade.UIManager:GetSubUI(self, UIName2ID.IVCommonItemAnimComp, self._animCompWidgetId)
  local animCompWidget = getfromweak(animCompWidgetWeak)
  if not animCompWidget then
    local animCompWeakIns, animCompWidgetId = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonItemAnimComp, self._wtLightEffectSlot)
    self._animCompWidgetId = animCompWidgetId
    animCompWidget = getfromweak(animCompWeakIns)
  end
  return animCompWidget
end

-- Original source @IVShopItemTemplate.lua, lines 1154-1193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionHangingItem]
IVShopItemTemplate.InitCollectionHangingItem = function(self, item, ownedItem, instanceNum, bIsCybercafe, bIsEquiped, bLocked)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  local bOwned = ownedItem ~= nil
  self:InitItem(item)
  self._wtTopLeftIconText:EnableComponent(false)
  local itemNameComp = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  itemNameComp:RefreshComponent()
  local pendantShading = self:FindOrAdd(EComp.CommercializeShading, UIName2ID.IVCommercializeShadingComponent, EIVSlotPos.MaskLayer, EIVCompOrder.DefaultOrder)
  if ItemHelperTool.IsMysticalPendant(item.id) then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Market_Icon_0002.CommonHall_Market_Icon_0002'"
    self._wtBottomLeftIconText:ShowIconAndText(iconPath, bOwned == true and StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.MysticalInstanceNum, {
      InstanceNum = tostring(instanceNum or 0)
    }) or Module.CommonWidget.Config.Loc.Mystical)
    self._wtBottomLeftIconText:SetCornerStyle()
    self:EnableComponent(EComp.BottomLeftIconText, true)
    local level = ItemHelperTool.GetQualityTypeById(item.id)
    if level == ItemDetailConfig.MysticalPendantPlusId then
      self:EnableComponent(EComp.CommercializeShading, true)
      pendantShading:RefreshComponent()
    else
      self:EnableComponent(EComp.CommercializeShading, false)
    end
  else
    self:EnableComponent(EComp.CommercializeShading, false)
  end
  local selectedComp = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self:EnableComponent(EComp.TopRightIconText, bIsEquiped)
  self._wtBottomRightIconText:ShowIconOnly("PaperSprite'/Game/UI/UIAtlas/System/Hall/BakedSprite/Hall_Icon_33.Hall_Icon_33'")
  self._wtBottomRightIconText:SetCornerStyle()
  self:EnableComponent(EComp.BottomRightIconText, bIsCybercafe)
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.SuperHigh)
  if maskLockComp then
    maskLockComp:SetDescText("")
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(maskLockComp)
    if canvasSlot then
      canvasSlot:SetZOrder(EIVCompOrder.SuperHigh)
    end
    maskLockComp:IsShowLockIcon(not bLocked)
  end
  self:EnableComponent(EComp.GreyMask, not bOwned and not bIsCybercafe or bLocked)
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 1195-1229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitCollectionSetDefaultWeaponItem]
IVShopItemTemplate.InitCollectionSetDefaultWeaponItem = function(self, item, baseWeaponId, bApplied, bLocked, lockText, wearText)
  self:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  local weaponItem
  if baseWeaponId ~= nil then
    weaponItem = Module.CommonWidget.Field:GetWeaponItem(baseWeaponId)
    if not weaponItem then
      weaponItem = ItemBase:New(baseWeaponId)
      Module.CommonWidget.Field:AddWeaponItem(baseWeaponId, weaponItem)
    end
    local weaponDesc, partIndexs = WeaponHelperTool.GetWeaponDescriptionFromSkinID(item.id)
    if isvalid(weaponDesc) then
      if ItemHelperTool.IsMysticalSkin(item.id) then
        WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, item:GetRawPropInfo())
      end
      weaponItem:SetRawDescObj(weaponDesc)
    end
  end
  self:InitItem(weaponItem or item)
  self:EnableComponent(EComp.TopLeftIconText, false)
  local mysticalSkinName = self:FindOrAdd(EComp.TopRightItemNameText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  mysticalSkinName:SetBaseWeaponName(true)
  mysticalSkinName:RefreshComponent()
  local wearAndRatityComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  self:EnableComponent(EComp.BottomLeftIconText, false)
  local selectedComp = self:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self:EnableComponent(EComp.TopRightIconText, bApplied)
  local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer)
  if lockText ~= nil then
    maskLockComp:SetDescText(lockText)
  else
    maskLockComp:SetDescText("")
  end
  self:EnableComponent(EComp.GreyMask, bLocked)
  self:SetAnchorIfOverFlow()
end

-- Original source @IVShopItemTemplate.lua, lines 1231-1234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetIconFromPath]
IVShopItemTemplate.SetIconFromPath = function(self, iconPath)
  self._wtItemIcon:SetIconFromPath(iconPath)
  self._wtItemIcon:SelfHitTestInvisible()
end

-- Original source @IVShopItemTemplate.lua, lines 1236-1247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:SetQualityColorAndOpacity]
IVShopItemTemplate.SetQualityColorAndOpacity = function(self, imgColor)
  local bIsValid = isvalid(self._wtItemQuality)
  if not bIsValid then
    return
  end
  local wtBottomLine = self._wtItemQuality:Wnd("wtBottomLine", UIImage)
  bIsValid = isvalid(wtBottomLine)
  if not bIsValid then
    return
  end
  wtBottomLine:SetColorAndOpacity(imgColor)
end

-- Original source @IVShopItemTemplate.lua, lines 1249-1260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:ShowBindingComp]
IVShopItemTemplate.ShowBindingComp = function(self, bShow)
  if bShow then
    local bottomLeftIconTextComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
    if bottomLeftIconTextComp then
      bottomLeftIconTextComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Binding)
      self:EnableComponent(EComp.BottomLeftIconText, true)
      bottomLeftIconTextComp:RefreshComponent()
    end
  else
    self:EnableComponent(EComp.BottomLeftIconText, false)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1262-1271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:ShowExpireIcon]
IVShopItemTemplate.ShowExpireIcon = function(self)
  local bottomLeftIconTextComp = self:FindOrAdd(EComp.BottomLeftExpireIcon, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  if bottomLeftIconTextComp then
    bottomLeftIconTextComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.StashExpire)
    self:EnableComponent(EComp.BottomLeftExpireIcon, true)
    bottomLeftIconTextComp:RefreshComponent()
  else
    self:EnableComponent(EComp.BottomLeftExpireIcon, false)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1273-1280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OnPakDownloadResult]
IVShopItemTemplate.OnPakDownloadResult = function(self, moduleName, bSuccess, errorCode)
  if bSuccess then
    local downLoadComp = self:GetComponent(EComp.TopRightDownload)
    if downLoadComp then
      downLoadComp:RefreshComponent()
    end
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1285-1289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:InitItem]
IVShopItemTemplate.InitItem = function(self, item)
  IVTemplateBase.InitItem(self, item)
end

-- Original source @IVShopItemTemplate.lua, lines 1291-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:OpenWeaponDebugClick]
IVShopItemTemplate.OpenWeaponDebugClick = function(self, bEnable)
  local bOpenDebug = self:_InternalEnableDebug()
  if not bOpenDebug then
    logerror("[Catcherzhu] -- IVShopItemTemplate:OpenWeaponDebugClick -- Not Debug --- bOpenDebug: ", bOpenDebug)
    return
  end
  local bIsWeapon = self:_InternalIsWeapon()
  if not bIsWeapon then
    return
  end
  self:SetButtonEnable(not bEnable)
  if bEnable then
    self.itemviewPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self.itemviewPanel:SetVisibility(ESlateVisibility.HitTestInvisible)
  end
end

-- Original source @IVShopItemTemplate.lua, lines 1311-1322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_InternalIsWeapon]
IVShopItemTemplate.InternalIsWeapon = function(self)
  local bIsValid = isvalid(self.item) and self.item.id and self.item.id ~= 0
  if not bIsValid then
    return false
  end
  local itemID = self.item.id
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsMPHeroItemSkin = ItemHelperTool.IsMPHeroItemSkinId(itemID)
  local bIsWeapon = itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver
  local bIsWeaponSkin = itemMainType == EItemType.WeaponSkin
  return bIsWeapon or bIsWeaponSkin and not bIsMPHeroItemSkin
end

-- Original source @IVShopItemTemplate.lua, lines 1324-1326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVShopItemTemplate][string:_InternalEnableDebug]
IVShopItemTemplate.InternalEnableDebug = function(self)
  return IsInEditor() or not VersionUtil.IsShipping()
end

return IVShopItemTemplate
