-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView
-- Debug sources: @ItemView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemView = {}

-- Original source @ItemView.lua, lines 44-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:Ctor]
ItemView.Ctor = function(self)
  self._bgImageNotSelected = ITEMVIEW_NOT_SELECTED_BG_SMALL
  self._bgImageSelected = ITEMVIEW_SELECTED_BG_SMALL
  self:SetCppValue("bIgnoreFirstSample", false)
  self:SetCppValue("bHandleLongPress", true)
  self:SetCppValue("bCancelDragWhenLongPressTrigger", false)
  self._bBindCommonItemClickEvent = true
  self.item = nil
  self._bPassFilter = true
  self.bWaitingSelect = false
  self.bSelected = false
  self.bRotated = false
  self.bShowName = false
  self.bCanBeGift = false
  self._wtItemBg = self:Wnd("wtItemBg", UIImage)
  self._wtItemName = self:Wnd("ItemName", UITextBlock)
  self._wtItemIcon = self:Wnd("ItemIcon", UIImage)
  self._wtQualityBp = self:Wnd("wtQualityBp", ItemViewQualitySubView)
  self._wtBottomRightText = self:Wnd("BottomRightText", UITextBlock)
  self._wtInSafeBoxIcon = self:Wnd("InSafeBoxIcon", UIImage)
  self._wtInSafeBoxIcon:Collapsed()
  self._topImgs = {}
  self._wtTopRightPanel = self:Wnd("wtTopRightPanel", UILightWidget)
  local topImgs = self._wtTopRightPanel:GetAllChildren()
  for i, img in pairs(topImgs) do
    table.insert(self._topImgs, img)
  end
  self._wtItemMask = self:Wnd("ItemMask", UIImage)
  self._wtItemMask:Collapsed()
  self._wtItemGrid = self:Wnd("ItemGrid", UIImage)
  self._wtItemGrid:Collapsed()
  self._wtBindIcon = self:Wnd("Image_2", UIImage)
  self._wtBindTeamIcon = self:Wnd("Image_154", UIImage)
  self._wtCantBeGiftImg = self:Wnd("Image_CantBeGift", UIImage)
  self._wtBlindBoxStatus = self:Wnd("Image_93", UIImage)
  self._wtBlindBoxStatus:Collapsed()
  self._wtLabelMark = self:Wnd("wtLabelMark", UIImage)
  self._markStatusComponent = ItemMarkStatusComponent:New(self._wtLabelMark)
  self._archiveLevelTxt = self:Wnd("archiveLevel", UITextBlock)
  self._wtGrabHint = self:Wnd("wtGrabHint", UITextBlock)
  self._wtItemViewWeight = self:Wnd("WBP_Itemview_Weight", UIWidgetBase)
  self._wtItemViewWeightText = self._wtItemViewWeight:Wnd("TextBlock_76", UITextBlock)
  self:InitComponents()
end

-- Original source @ItemView.lua, lines 124-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:InitComponents]
ItemView.InitComponents = function(self)
  self._itemComponents = {}
  self._classMapping = {}
  for name, bpClass in pairs(self.SubUIMapping) do
    self._classMapping[name] = bpClass
  end
end

-- Original source @ItemView.lua, lines 133-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:ShowComponent]
ItemView.ShowComponent = function(self, name, fCustomLayoutFunc)
  if self._itemComponents[name] then
    self._itemComponents[name]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    local bpClass = self._classMapping[name]
    assertlog(bpClass, string.format("Component [%s] not preloaded by this bp.", name))
    local component = UWidgetBlueprintLibrary.Create(GetGameInstance(), bpClass, nil)
    local canvasSlot = self.wtMainRoot:AddChildToCanvas(component)
    if fCustomLayoutFunc then
      fCustomLayoutFunc(component)
    else
      local zOrder = 0
      if subComponentConfig[name] then
        zOrder = subComponentConfig[name].ZOrder
      end
      canvasSlot:SetZOrder(zOrder)
      canvasSlot:SetOffsets(commonOffset)
      canvasSlot:SetAnchors(commonAnchor)
    end
    self._itemComponents[name] = component
  end
  return self._itemComponents[name]
end

-- Original source @ItemView.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:GetComponent]
ItemView.GetComponent = function(self, name)
  return self._itemComponents[name]
end

-- Original source @ItemView.lua, lines 166-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:HideComponent]
ItemView.HideComponent = function(self, name)
  if self._itemComponents[name] then
    self._itemComponents[name]:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemView.lua, lines 172-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:HideAllComponents]
ItemView.HideAllComponents = function(self)
  for id, component in pairs(self._itemComponents) do
    component:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemView.lua, lines 180-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnOpen]
ItemView.OnOpen = function(self)
  if self._bBindCommonItemClickEvent then
    self:AddLuaEvent(CommonWidgetConfig.Events.evtItemSetSelected, self.OnSetSelected, self)
  end
  self:AddLuaEvent(CommonWidgetConfig.Events.evtPostItemMultiSelected, self.OnSetMultiSelected, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtMultipleModeChanged, self.OnMultipleModeChanged, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemShowPrice, self.OnShowPrice, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemShowWeigth, self.OnShowWeight, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtItemGrabbed, self._OnItemGrabbed, self)
  self:AddLuaEvent(ItemBase.evtItemInfoUpdate, self.OnRefreshItem, self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtBlindBoxCancleBtn, self.OnBlindBoxRedPointCancle, self)
  if ItemView.TOGGLE_GRAB_MODE then
    self.OnCustomDragLogic:Bind(self.LuaOnCustomDragLogic, self)
  end
end

-- Original source @ItemView.lua, lines 200-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnClose]
ItemView.OnClose = function(self)
  self:RemoveAllLuaEvent()
  self.OnCustomDragLogic:Clear()
end

-- Original source @ItemView.lua, lines 205-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnBlindBoxRedPointCancle]
ItemView.OnBlindBoxRedPointCancle = function(self, item)
  if self.item == item then
    self._wtBlindBoxStatus:Collapsed()
  end
end

-- Original source @ItemView.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:SetItemPriceRootHidden]
ItemView.SetItemPriceRootHidden = function(self)
  self._wtBottomRightText:Collapsed()
end

-- Original source @ItemView.lua, lines 216-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnMultipleModeChanged]
ItemView.OnMultipleModeChanged = function(self, bInMultipleMode)
  if bInMultipleMode then
    self:SetCppValue("bHandleDrag", false)
  else
    self:SetCppValue("bHandleDrag", true)
  end
end

-- Original source @ItemView.lua, lines 226-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:InitItem]
ItemView.InitItem = function(self, item, slotParent)
  self.item = item
  self:HideAllComponents()
  self:SetParentSlot(slotParent)
  self:SetSelfInteractive()
  self:_InitDragConfig()
  self:StopHighlightItem()
  self:RefreshView()
  local bInMultipleMode = Module.CommonWidget:IsInMultiSelectedMode()
  self:OnMultipleModeChanged(bInMultipleMode)
  self:_SetItemInteractive()
  self._markStatusComponent:SetItemInfo(self.item.id, self.item.gid)
  self:ProcessArchive()
end

-- Original source @ItemView.lua, lines 255-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:ProcessArchive]
ItemView.ProcessArchive = function(self)
  local defaultFeature = self.item:GetFeature(EFeatureType.Default)
  if defaultFeature and defaultFeature:IsArchiveItem() then
    local archiveInfo = self.item:GetArchiveInfo()
    if archiveInfo then
      if archiveInfo.Ascription == EArchiveAscription.EArchiveAscription_Playerthen then
        self._archiveLevelTxt:SetText(archiveInfo.CharacterAvatarLevel)
      else
        self._archiveLevelTxt:Collapsed()
      end
    else
      logerror("[xxww] archiveInfo==nil!")
    end
  else
    self._archiveLevelTxt:Collapsed()
  end
end

-- Original source @ItemView.lua, lines 273-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:RefreshGrid]
ItemView.RefreshGrid = function(self)
  local slot = self.item.InSlot
  local length, height
  local dynamicMaterial = self._wtItemGrid:GetDynamicMaterial()
  if slot then
    length, height = self.item:GetSizeInSlot(slot.SlotType)
    if self:ShouldRotated() then
      length, height = height, length
    end
  else
    length, height = self.item:GetSizeInSlot()
  end
  local GRID_LINE_LENGTH_PERCENTAGE = GRID_LINE_PIXEL / (length * ItemConfig.DefaultItemViewSize)
  local GRID_LINE_WIDTH_PERCENTAGE = GRID_LINE_PIXEL / (height * ItemConfig.DefaultItemViewSize)
  dynamicMaterial:SetScalarParameterValue("G_Col", length)
  dynamicMaterial:SetScalarParameterValue("G_Row", height)
  dynamicMaterial:SetScalarParameterValue("ResX", GRID_LINE_LENGTH_PERCENTAGE)
  dynamicMaterial:SetScalarParameterValue("ResY", GRID_LINE_WIDTH_PERCENTAGE)
end

-- Original source @ItemView.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:SetParentSlot]
ItemView.SetParentSlot = function(self, Parent)
  self._slotParent = Parent
end

-- Original source @ItemView.lua, lines 301-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:SetSize]
ItemView.SetSize = function(self, width, height)
  width = setdefault(width, ItemConfig.DefaultItemViewSize)
  height = setdefault(height, ItemConfig.DefaultItemViewSize)
  self.wtRootSizeBox:SetWidthOverride(width)
  self.wtRootSizeBox:SetHeightOverride(height)
end

-- Original source @ItemView.lua, lines 308-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:ShouldRotated]
ItemView.ShouldRotated = function(self)
  if self._slotParent then
    local itemLoc = self._slotParent:GetItemLocation(self.item)
    if itemLoc then
      return itemLoc.bRotated
    else
      return self.item:IsRotated()
    end
  else
    return self.item:IsRotated()
  end
end

-- Original source @ItemView.lua, lines 323-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnRefreshItem]
ItemView.OnRefreshItem = function(self, item)
  if not item or item == self.item then
    self:RefreshView()
  end
end

-- Original source @ItemView.lua, lines 329-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:RefreshView]
ItemView.RefreshView = function(self)
  self:OnShowItemName()
  if self.item then
    if not string.isempty(self.item.shortName) then
      self._wtItemName:SetText(self.item.shortName)
    else
      self._wtItemName:SetText(self.item.name)
    end
    local isAirBrush = false
    local isLowDurability = false
    local isPlayerEquipment = false
    local getAirbrushPotInfo
    local itemFeature = self.item:GetFeature()
    local featureType = itemFeature:GetFeatureType()
    local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
    if featureType == EFeatureType.Equipment then
      isPlayerEquipment = itemFeature:IsPlayerEquipment()
      isLowDurability = itemFeature:IsLowDurability()
    elseif featureType == EFeatureType.Weapon then
      isAirBrush = itemFeature:IsAirBrush()
      getAirbrushPotInfo = itemFeature:GetAirbrushPotInfo()
    elseif featureType == EFeatureType.Default then
    end
    RuntimeIconTool.SetItemIcon(self.item, self._wtItemIcon)
    if self._wtItemIcon.SetRotated then
      self._wtItemIcon:SetRotated(self:ShouldRotated())
    end
    self:OnShowPrice()
    self:SetBottomRightText()
    self._wtQualityBp:RefreshByItem(self.item)
    if self.item.InSlot and self.item.InSlot.SlotType == ESlotType.SafeBoxContainer then
      self._wtInSafeBoxIcon:SelfHitTestInvisible()
    else
      self._wtInSafeBoxIcon:Collapsed()
    end
    self._wtItemMask:Collapsed()
    self:RefreshSelectedView()
    self:OnSetSelected(self, false)
    self:SetNormalState(true)
    self:RefreshGrid()
    self:RefreshBindView()
    self:RefreshBlindBoxStatus()
    if self.item.aginType ~= 0 then
      self:ItemEffectiveStatus()
    end
    if isAirBrush then
      local airBrushComponent = self:ShowComponent(ItemView.EItemComponentType.AirBrush)
      if type(airBrushComponent) ~= GlobalStr.TABLE then
        airBrushComponent = UIWidgetBase:NewOn(airBrushComponent)
        self._itemComponents[ItemView.EItemComponentType.AirBrush] = airBrushComponent
        self._airBrushComponent = AirbrushView.Attributeri:New(airBrushComponent)
      end
      if self._airBrushComponent then
        local bHorizontal = false
        self._airBrushComponent:UpdateAirbrush(bHorizontal, getAirbrushPotInfo)
      end
    end
    self:_SetItemMaskShouldShow()
    self:_RefreshBg()
  end
end

-- Original source @ItemView.lua, lines 418-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:RefreshBindView]
ItemView.RefreshBindView = function(self)
  local defaultFeature = self.item:GetFeature(EFeatureType.Default)
  if self.item.bindType == PropBindingType.BindingNotBind or defaultFeature and defaultFeature:IsToken() then
    self._wtBindIcon:Collapsed()
    self._wtBindTeamIcon:Collapsed()
  elseif self.item.bindType == PropBindingType.BindingTeammate then
    self._wtBindIcon:Collapsed()
    self._wtBindTeamIcon:SelfHitTestInvisible()
  elseif self.item.bindType == PropBindingType.BindingBinded then
    self._wtBindIcon:SelfHitTestInvisible()
    self._wtBindTeamIcon:Collapsed()
  end
end

-- Original source @ItemView.lua, lines 435-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:SetBottomRightText]
ItemView.SetBottomRightText = function(self)
  if not self.item then
    return
  end
  if self:_GetShouldShowPrice() then
    local priceStr = ShopHelperTool.GetDynamicGuidePriceRichTextByItem_ItemView(self.item, 1, true, false)
    self._wtBottomRightText:SelfHitTestInvisible()
    self._wtBottomRightText:SetText(priceStr)
    if 1 < self.item.num then
      self.wtBottomRightSubText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self.wtBottomRightSubText:SetText(string.format("(%d)", self.item.num))
    else
      self.wtBottomRightSubText:SetVisibility(ESlateVisibility.Collapsed)
    end
    self:OnSetMultiSelected(nil)
    self._wtTopRightPanel:SetVisibility(ESlateVisibility.Collapsed)
    return
  else
    self.wtBottomRightSubText:SetVisibility(ESlateVisibility.Collapsed)
    self._wtTopRightPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  local item = self.item
  local showStr = ""
  local bUseCustomBlock = false
  local isKey = false
  local isContainerItem = false
  local isPlayerEquipment = false
  local isAdapter = false
  local isAmmo = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  self._wtItemViewWeight:SetVisibility(ESlateVisibility.Collapsed)
  if featureType == EFeatureType.Equipment then
    isPlayerEquipment = itemFeature:IsPlayerEquipment()
    isContainerItem = itemFeature:IsContainerItem()
  elseif featureType == EFeatureType.Adapter then
    isAmmo = itemFeature:IsAmmo()
    isAdapter = itemFeature:IsAdapter()
  elseif featureType == EFeatureType.Key then
    isKey = true
  end
  if self:_GetShouldShowWeigth() then
    local weight = self.item.weight
    self._wtItemViewWeight:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtItemViewWeightText:SetText(string.format("%.1f", weight))
  elseif featureType == EFeatureType.Weapon then
    local weawponFeature = itemFeature
    if weawponFeature:IsMeleeWeapon() then
      showStr = ""
    elseif ItemOperaTool.CheckRunWarehouseLogic() then
      showStr = string.format("%d/%d", weawponFeature:GetWeaponClipSize(), weawponFeature:GetWeaponMaxAmmoNum())
    else
      showStr = string.format("%d/%d", weawponFeature:GetWeaponCurAmmoNum(), weawponFeature:GetWeaponCarriedAmmoCount())
    end
  elseif featureType == EFeatureType.WeaponPerk then
    local perkFewature = itemFeature
    local curDurability = perkFewature:GetDurability()
    local maxDurability = perkFewature:GetMaxDurability()
    showStr = string.format("%d/%d", curDurability, maxDurability)
  elseif featureType == EFeatureType.Equipment then
    local equipmentFeature = itemFeature
    if equipmentFeature:IsHelmet() then
      showStr = string.format("%d%%", equipmentFeature.headDamagesReduction)
    elseif equipmentFeature:IsBreastPlate() then
      showStr = string.format("%d", equipmentFeature.maxArmorValue)
    end
  elseif isAmmo then
    if 1 < item.num then
      showStr = tostring(item.num)
    end
  elseif item:IsUsableItem() or isKey then
    if itemFeature and itemFeature.isDurabilityItem then
      local curDurability, maxDurability = 0, 0
      if itemFeature.curDurability then
        curDurability = itemFeature.curDurability
      end
      if itemFeature.maxDurability then
        maxDurability = itemFeature.maxDurability
      end
      showStr = string.format("%d/%d", curDurability, maxDurability)
    elseif 1 < item.num then
      showStr = tostring(item.num)
    elseif 1 < self.item.num then
      showStr = tostring(item.num)
    end
  elseif isAdapter then
    showStr = ""
  elseif 1 < self.item.num then
    showStr = tostring(item.num)
  else
    showStr = ""
  end
  if not string.isempty(showStr) then
    self._wtBottomRightText:SelfHitTestInvisible()
    if not bUseCustomBlock then
      local targetTxtFormat
      if self.bSelected then
        targetTxtFormat = self:_GetSelectTxtBlock(true)
      else
        targetTxtFormat = self:_GetSelectTxtBlock(false)
      end
      showStr = string.format("<%s>%s</>", targetTxtFormat, showStr)
    end
    self._wtBottomRightText:SetText(showStr)
  else
    self._wtBottomRightText:Collapsed()
  end
end

-- Original source @ItemView.lua, lines 562-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:CoShowDoubleClickTip]
ItemView.CoShowDoubleClickTip = function(self)
  local tipText
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return
  elseif self.item then
    if self.item:IsInDepository() then
      local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
      if self.item:IsEquipableItem() or equipmentFeature and equipmentFeature:IsExtendItem() then
        tipText = Module.Inventory.Config.Loc.DoubleClick2Equip
      else
        tipText = Module.Inventory.Config.Loc.DoubleClick2Carry
      end
    elseif self.item:IsEquipped() then
      tipText = Module.Inventory.Config.Loc.DoubleClick2UnEquip
    else
      tipText = Module.Inventory.Config.Loc.DoubleClick2BackToDepos
    end
    local tipComponent = self:ShowComponent(ItemView.EItemComponentType.Tip)
    UIUtil.SimplePlayAnim(tipComponent, tipComponent.In_Anim)
    local tipTextWidget = tipComponent.wtTipText
    tipTextWidget:SetText(tipText)
  end
end

-- Original source @ItemView.lua, lines 593-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnSetSelected]
ItemView.OnSetSelected = function(self, item, bSelected)
  if not item then
    self:_InternalSetSelected(false)
    self.bSelected = false
  elseif self.item == item then
    if bSelected then
      self:_InternalSetSelected(true)
      self.bSelected = true
    else
      self:_InternalSetSelected(false)
      self.bSelected = false
    end
  else
    self:_InternalSetSelected(false)
    self.bSelected = false
  end
  self:_SelfSetSelected()
end

-- Original source @ItemView.lua, lines 613-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_SelfSetSelected]
ItemView.SelfSetSelected = function(self)
  local targetColor
  if self.bSelected then
    targetColor = ItemView.SELECTED_LINEAR_COLOR
  else
    targetColor = ItemView.NORMAL_LINEAR_COLOR
  end
  for _, widget in ipairs(self._topImgs) do
    widget:SetColorAndOpacity(targetColor)
  end
  self:SetBottomRightText()
end

-- Original source @ItemView.lua, lines 629-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnSetMultiSelected]
ItemView.OnSetMultiSelected = function(self, item)
  if not item or item == self.item then
    self:RefreshSelectedView()
  end
end

-- Original source @ItemView.lua, lines 635-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_OnItemGrabbed]
ItemView.OnItemGrabbed = function(self, curGrabItem)
  if curGrabItem == nil then
    self._wtGrabHint:Collapsed()
  elseif self.item == curGrabItem then
    self._wtGrabHint:SelfHitTestInvisible()
  else
    self._wtGrabHint:Collapsed()
  end
end

-- Original source @ItemView.lua, lines 645-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:HighlightItem]
ItemView.HighlightItem = function(self)
  if not ItemOperaTool.CheckRunWarehouseLogic() and self.item.InSlot.SlotType == ESlotType.SafeBoxContainer then
    local safeBoxEffect = self:ShowComponent(ItemView.EItemComponentType.SafeBoxEffect)
    safeBoxEffect:PlayAnimation(safeBoxEffect.In_Anim, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  local itemHighlight = self:ShowComponent(ItemView.EItemComponentType.HighlightEffect)
  itemHighlight:PlayHighlightAnim(true)
end

-- Original source @ItemView.lua, lines 661-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:StopHighlightItem]
ItemView.StopHighlightItem = function(self)
  self:HideComponent(ItemView.EItemComponentType.HighlightEffect)
end

-- Original source @ItemView.lua, lines 666-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnShowPrice]
ItemView.OnShowPrice = function(self, bForceShow)
  self:SetBottomRightText()
end

-- Original source @ItemView.lua, lines 673-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_GetShouldShowPrice]
ItemView.GetShouldShowPrice = function(self)
  return Module.CommonWidget:GetIsItemShowPrice()
end

-- Original source @ItemView.lua, lines 677-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_GetShouldShowWeigth]
ItemView.GetShouldShowWeigth = function(self)
  return Module.CommonWidget:GetIsItemShowWeight()
end

-- Original source @ItemView.lua, lines 681-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnShowItemName]
ItemView.OnShowItemName = function(self, bForceShow)
  if bForceShow ~= nil then
    self.bShowName = bForceShow
  else
    self.bShowName = false
  end
  if self.bShowName then
    self._wtItemName:SelfHitTestInvisible()
  else
    self._wtItemName:Collapsed()
  end
end

-- Original source @ItemView.lua, lines 695-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:RefreshSelectedView]
ItemView.RefreshSelectedView = function(self)
  if Module.CommonWidget:IsInMultiSelectedMode() then
    local multiSelectView = self:ShowComponent(ItemView.EItemComponentType.MultiSelect)
    local multiSelectSwitcher = multiSelectView.wtMainSwitcher
    if Module.CommonWidget:CheckItemMultiSelected(self.item) then
      multiSelectSwitcher:SetActiveWidgetIndex(1)
    else
      multiSelectSwitcher:SetActiveWidgetIndex(0)
    end
  else
    self:HideComponent(ItemView.EItemComponentType.MultiSelect)
  end
end

-- Original source @ItemView.lua, lines 713-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_ShouldShowDoubleClickHint]
ItemView.ShouldShowDoubleClickHint = function(self)
  if Module.CommonWidget:IsInMultiSelectedMode() then
    return false
  end
  local bShowDoubleClickEffectHint
  if self._slotParent then
    bShowDoubleClickEffectHint = self._slotParent:GetItemShowDoubleClickHint()
    if bShowDoubleClickEffectHint ~= nil then
      return bShowDoubleClickEffectHint
    end
  end
  bShowDoubleClickEffectHint = Module.CommonWidget:GetIsItemShowDoubleClickHint()
  return bShowDoubleClickEffectHint
end

-- Original source @ItemView.lua, lines 730-766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnClicked]
ItemView.OnClicked = function(self)
  if not self.item then
    logerror("A ItemView has been reset, but onclicked is still called. Find bug.")
    return
  end
  local bInGrabMode = Module.CommonWidget:IsInGrabMode()
  if bInGrabMode then
    local grabItem = Module.CommonWidget:GetCurGrabItem()
    if grabItem and grabItem ~= self.item then
      ItemOperaTool.DoSwitchItem(grabItem, self.item)
      Module.CommonWidget:StopGrab()
    end
    return
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  if self:_ShouldShowDoubleClickHint() then
    if self._ShowDoubleClickHandle then
      if self._ShowDoubleClickHandle and self._ShowDoubleClickHandle.Release then
        self._ShowDoubleClickHandle:Release()
      end
      self._ShowDoubleClickHandle = nil
    end
    self._ShowDoubleClickHandle = CoroutineUtil.SafeCoroutine(self, self.CoShowDoubleClickTip, self)
  end
  if Module.CommonWidget:IsInMultiSelectedMode() then
    local bCurrentMultiSelected = Module.CommonWidget:CheckItemMultiSelected(self.item)
    Module.CommonWidget:SetItemMultiSelected(self.item, not bCurrentMultiSelected, true)
  else
    Module.CommonWidget:SetItemMultiSelected(self.item, false, true)
    CommonWidgetConfig.Events.evtItemClicked:Invoke(self)
  end
end

-- Original source @ItemView.lua, lines 768-775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnDoubleClicked]
ItemView.OnDoubleClicked = function(self)
  if Module.CommonWidget:IsInMultiSelectedMode() then
    return
  end
  CommonWidgetConfig.Events.evtItemDoubleClicked:Invoke(self)
end

-- Original source @ItemView.lua, lines 777-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnDragDetected]
ItemView.OnDragDetected = function(self, InGeometry, InDragDropEvent, Operation)
  self:SetNormalState(true)
  local bItemMultiSelected = Module.CommonWidget:CheckItemMultiSelected(self.item)
  if Module.CommonWidget:IsInMultiSelectedMode() and not bItemMultiSelected then
    return nil
  end
  local Geometry = self:GetCachedGeometry()
  local ViewSize = Geometry:GetLocalSize()
  ViewSize.X = ViewSize.X * ItemView.TRIGGER_DRAG_SCALE.X
  ViewSize.Y = ViewSize.Y * ItemView.TRIGGER_DRAG_SCALE.Y
  if Module.CommonWidget:IsInMultiSelectedMode() then
    PreviewItem:SetMultipleItems(#Module.CommonWidget:GetSelectedItems(), ViewSize.X, ViewSize.Y)
  else
    PreviewItem:SetItem(self.item, ViewSize.X, ViewSize.Y)
  end
  Operation.WidgetReference = self
  Operation.DefaultDragVisual = PreviewItem
  return Operation
end

-- Original source @ItemView.lua, lines 807-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnLongPressed]
ItemView.OnLongPressed = function(self)
  loginfo("ItemView:OnLongPressed")
  self:SetCppValue("DragMode", EViewDragMode.Normal)
  self:SetCppValue("MaxDragPointSampleNum", 0)
  self:SetTriggerDragState()
end

-- Original source @ItemView.lua, lines 815-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnNativeOnTouchMoved]
ItemView.OnNativeOnTouchMoved = function(self, InGeometry, InGestureEvent)
  self:SetNormalState(false)
end

-- Original source @ItemView.lua, lines 819-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnNativeOnTouchEnded]
ItemView.OnNativeOnTouchEnded = function(self, InGeometry, InGestureEvent)
  self:SetNormalState(true)
end

-- Original source @ItemView.lua, lines 823-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnNativeOnMouseMove]
ItemView.OnNativeOnMouseMove = function(self, InGeometry, InGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(InGestureEvent) then
    self:SetNormalState(false)
  end
end

-- Original source @ItemView.lua, lines 829-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:OnNativeOnMouseButtonUp]
ItemView.OnNativeOnMouseButtonUp = function(self, InGeometry, InGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(InGestureEvent) then
    self:SetNormalState(true)
  end
end

-- Original source @ItemView.lua, lines 836-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:SetNormalState]
ItemView.SetNormalState = function(self, bShouldResetAngle)
  if bShouldResetAngle then
    self:_InitDragConfig()
  end
  self:SetRenderScale(ItemView.DEFAULT_SCALE)
  self._wtItemIcon:SetRenderScale(ItemView.DEFAULT_SCALE)
end

-- Original source @ItemView.lua, lines 845-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:SetTriggerDragState]
ItemView.SetTriggerDragState = function(self)
  self:SetRenderScale(ItemView.DEFAULT_SCALE)
  self._wtItemIcon:SetRenderScale(ItemView.TRIGGER_DRAG_SCALE)
end

-- Original source @ItemView.lua, lines 854-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_InitDragConfig]
ItemView.InitDragConfig = function(self)
  local slotType = ESlotType.None
  if self.item and self.item.InSlot then
    slotType = self.item.InSlot.SlotType
  end
  Module.CommonWidget:InitCommonDragConfig(self, slotType)
end

-- Original source @ItemView.lua, lines 862-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:Reset]
ItemView.Reset = function(self)
  self.item = nil
  self:_InternalSetSelected(false)
end

-- Original source @ItemView.lua, lines 869-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:RefreshBlindBoxStatus]
ItemView.RefreshBlindBoxStatus = function(self)
  if Server.RewardServer:IsBlindBoxStatus(self.item) and ItemOperaTool.CheckRunWarehouseLogic() then
    self._wtBlindBoxStatus:SelfHitTestInvisible()
  else
    self._wtBlindBoxStatus:Collapsed()
  end
end

-- Original source @ItemView.lua, lines 879-911.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:ItemEffectiveStatus]
ItemView.ItemEffectiveStatus = function(self)
  local deadlineComponent = self:ShowComponent(ItemView.EItemComponentType.Deadline)
  local deadlineText = deadlineComponent.wtDeadlineText
  local expireRoot = deadlineComponent.wtExpireRoot
  local text = ""
  local state, dayLeft, endTime = self.item:IsTimeLimitItemValid()
  if state == ETimeLimitState.UpToDate then
    if self.item.aginType == PropAgingType.AgingDuration then
      text = StringUtil.PluralTextFormat(Module.CommonWidget.Config.Loc.dayLeftText, {NumOfDay = dayLeft})
    else
      text = Module.CommonWidget.Config.Loc.timeLimitText
      if dayLeft < 3 then
      end
      deadlineText:SetColorAndOpacity(color)
    end
  elseif state == ETimeLimitState.CanBeUsed then
    text = StringUtil.PluralTextFormat(Module.CommonWidget.Config.Loc.useLimitText, {NumOfLimit = dayLeft})
  elseif state == ETimeLimitState.AheadOfDate then
    text = StringUtil.PluralTextFormat(Module.CommonWidget.Config.Loc.dayLeftText, {NumOfDay = dayLeft})
  end
  if state == ETimeLimitState.OutOfDate then
    if expireRoot then
      expireRoot:SelfHitTestInvisible()
    end
  else
    deadlineText:SetText(text)
  end
end

-- Original source @ItemView.lua, lines 913-924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_SetItemInteractive]
ItemView.SetItemInteractive = function(self)
  if self._slotParent then
    local interactiveConfig = self._slotParent:GetItemInteractive()
    if interactiveConfig then
      for interactiveKey, value in pairs(interactiveConfig) do
        self:SetCppValue(interactiveKey, value)
      end
      return
    end
  end
end

-- Original source @ItemView.lua, lines 926-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_SetItemMaskShouldShow]
ItemView.SetItemMaskShouldShow = function(self)
  local bShowMask = false
  local item = self.item
  if self._slotParent then
    local fGetShouldShowMask = self._slotParent:GetCustomItemMaskLogic()
    if fGetShouldShowMask then
      bShowMask = fGetShouldShowMask(item)
      self:ShowItemMask(bShowMask)
    end
  end
  local curTime = TimeUtil.GetCurrentTime()
  if item and item.aginBeginTime and item.aginDuration then
    local endTime = item.aginBeginTime + item.aginDuration
    if curTime < endTime then
      bShowMask = true
    end
  end
  self:ShowItemMask(bShowMask)
end

-- Original source @ItemView.lua, lines 948-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:ShowItemMask]
ItemView.ShowItemMask = function(self, bShow)
  if bShow then
    self._wtItemMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtItemMask:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemView.lua, lines 956-958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:SetSelfInteractive]
ItemView.SetSelfInteractive = function(self)
end

-- Original source @ItemView.lua, lines 960-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_InternalSetSelected]
ItemView.InternalSetSelected = function(self, bSelected)
  if bSelected then
    self._wtItemBg:AsyncSetImagePath(self._bgImageSelected)
    self._wtItemName:SetColorAndOpacity(SELECTED_TEXT_COLOR)
  else
    self._wtItemBg:AsyncSetImagePath(self._bgImageNotSelected)
    self._wtItemName:SetColorAndOpacity(DEFAULT_TEXT_COLOR)
  end
end

-- Original source @ItemView.lua, lines 971-977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_GetSelectTxtBlock]
ItemView.GetSelectTxtBlock = function(self, bSelected)
  if bSelected then
    return "ItemView_Selected"
  else
    return "ItemView_Default"
  end
end

-- Original source @ItemView.lua, lines 979-993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_GetDurabilityTextFormat]
ItemView.GetDurabilityTextFormat = function(self, originalStr)
  local showStr, targetTxtFormat, iconTxtFormat
  if self.bSelected then
    targetTxtFormat = self:_GetSelectTxtBlock(true)
    iconTxtFormat = "<dfmrichtext type=\"img\" id=\"HealthIcon\"/>"
  else
    targetTxtFormat = self:_GetSelectTxtBlock(false)
    iconTxtFormat = "<dfmrichtext type=\"img\" id=\"HealthIcon_Black\"/>"
  end
  showStr = string.format("%s<%s>%s</>", iconTxtFormat, targetTxtFormat, originalStr)
  return showStr
end

-- Original source @ItemView.lua, lines 995-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:_RefreshBg]
ItemView.RefreshBg = function(self)
  local slot = self.item.InSlot
  if not self.item or not slot then
    self._bgImageNotSelected = ITEMVIEW_NOT_SELECTED_BG_SMALL
    self._bgImageSelected = ITEMVIEW_SELECTED_BG_SMALL
  else
    local length, height = self.item:GetSizeInSlot(slot.SlotType)
    if 1 < length and 1 < height then
      self._bgImageNotSelected = ITEMVIEW_NOT_SELECTED_BG_LARGE
      self._bgImageSelected = ITEMVIEW_SELECTED_BG_LARGE
    else
      self._bgImageNotSelected = ITEMVIEW_NOT_SELECTED_BG_SMALL
      self._bgImageSelected = ITEMVIEW_SELECTED_BG_SMALL
    end
  end
  self:_InternalSetSelected(false)
end

-- Original source @ItemView.lua, lines 1014-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemView][string:LuaOnCustomDragLogic]
ItemView.LuaOnCustomDragLogic = function(self, inDragDropEvent)
  Module.CommonWidget:StartGrab(self.item)
end

return ItemView
