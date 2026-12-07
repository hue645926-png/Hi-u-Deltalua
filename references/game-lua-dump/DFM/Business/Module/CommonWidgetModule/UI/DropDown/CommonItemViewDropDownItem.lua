-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem
-- Debug sources: @CommonItemViewDropDownItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonItemViewDropDownItem = {}

-- Original source @CommonItemViewDropDownItem.lua, lines 19-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:Ctor]
CommonItemViewDropDownItem.Ctor = function(self)
  self._wtItemView = self:Wnd("WBP_CommonItemTemplate", IVTemplateBase)
  self._wtItemView:EnableComponent(EComp.ItemBg, false)
  self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
  self._wtItemView:EnableComponent(EComp.BottomLeftIconText, false)
  self._wtItemView:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  local fOnClicked = CreateCallBack(self.OnClicked, self)
  self._wtItemView:BindCustomOnClicked(fOnClicked)
  self._wtName = self:Wnd("DFTextBlock_193", UITextBlock)
  self._wtNameBg = self:Wnd("DFImage_30", UIImage)
  self._wtEmptyIcon = self:Wnd("DFImage_117", UIImage)
  self._wtSlotCompSelected = self:Wnd("WBP_SlotCompSelected", UIWidgetBase)
  self._wtTimelimit = self:Wnd("WBP_SlotComp_TimeLimit_02", UIWidgetBase)
  if DFHD_LUA == 1 then
    self:SetCppValue("bPreciseClick", false)
  else
    self:SetCppValue("bPreciseClick", true)
  end
  self:SetCppValue("bIsFocusable", true)
  self._bUseExpired = false
  self._timeLimitStyle = 0
end

-- Original source @CommonItemViewDropDownItem.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:OnHide]
CommonItemViewDropDownItem.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 67-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:InitData]
CommonItemViewDropDownItem.InitData = function(self, idx, data, fOnClicked, bUseExpired)
  self._propInfo = data.propInfo
  self._index = idx
  self._name = data.presetName
  self._bUsed = data.bOriginal
  self._bLock = data.bLock
  self._lockDesc = data.lockDesc
  self._fOnClicked = fOnClicked
  if bUseExpired == nil then
  end
  self._bUseExpired = bUseExpired
  self:_RefreshView()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 79-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:InitCollectionWeaponSkinData]
CommonItemViewDropDownItem.InitCollectionWeaponSkinData = function(self, idx, item, baseWeaponId, bApplied, bInRandomPool, fOnClicked)
  self._wtName:Collapsed()
  self._wtNameBg:Collapsed()
  self._index = idx
  self._wtEmptyIcon:Collapsed()
  local weaponItem
  if baseWeaponId ~= nil then
    weaponItem = ItemBase:New(baseWeaponId)
    local weaponDesc, partIndexs = WeaponHelperTool.GetWeaponDescriptionFromSkinID(item.id)
    if isvalid(weaponDesc) then
      if item.gid ~= 0 then
        WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, item:GetRawPropInfo())
      end
      weaponItem:SetRawDescObj(weaponDesc)
    end
  end
  self._wtItemView:InitItem(weaponItem or item)
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  iconTextNameComp:RefreshComponent()
  local wearAndRatityComp = self._wtItemView:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  wearAndRatityComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.SkinRarity)
  wearAndRatityComp:RefreshComponent()
  local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self._wtItemView:EnableComponent(EComp.TopRightIconText, bApplied)
  if not bApplied then
    local inRandomPoolComp = self._wtItemView:FindOrAdd(EComp.RandomSkin, UIName2ID.IVRandomSkinComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  end
  self._wtItemView:EnableComponent(EComp.RandomSkin, not bApplied and bInRandomPool)
  self._wtEmptyIcon:Collapsed()
  self._fSkinOnClicked = fOnClicked
  self._wtItemView:SetAnchorIfOverFlow()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 113-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:InitCollectionPendantData]
CommonItemViewDropDownItem.InitCollectionPendantData = function(self, idx, item, weaponEquipList, fOnClicked)
  self._wtName:Collapsed()
  self._wtNameBg:Collapsed()
  self._index = idx
  self._wtEmptyIcon:Collapsed()
  self._wtItemView:InitItem(item)
  local bApplied = next(weaponEquipList) ~= nil
  local pendantShading = self._wtItemView:FindOrAdd(EComp.CommercializeShading, UIName2ID.IVCommercializeShadingComponent, EIVSlotPos.MaskLayer, EIVCompOrder.DefaultOrder)
  if ItemHelperTool.IsMysticalPendant(item.id) then
    local level = ItemHelperTool.GetQualityTypeById(item.id)
    if level == ItemDetailConfig.MysticalPendantPlusId then
      self._wtItemView:EnableComponent(EComp.CommercializeShading, true)
      pendantShading:RefreshComponent()
    else
      self._wtItemView:EnableComponent(EComp.CommercializeShading, false)
    end
  end
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftNewTag, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  iconTextNameComp:RefreshComponent()
  local wearAndRatityComp = self._wtItemView:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  wearAndRatityComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.SkinRarity)
  wearAndRatityComp:RefreshComponent()
  local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self._wtItemView:EnableComponent(EComp.TopRightIconText, bApplied)
  self._wtEmptyIcon:Collapsed()
  self._fSkinOnClicked = fOnClicked
  self._wtItemView:SetAnchorIfOverFlow()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 143-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:InitCollectionPendantFigure]
CommonItemViewDropDownItem.InitCollectionPendantFigure = function(self, idx, item, bIsEquiped, bLocked, fOnClicked, fOnDoubleClicked)
  self._wtName:Collapsed()
  self._wtNameBg:Collapsed()
  self._index = idx
  self._wtEmptyIcon:Collapsed()
  self._wtItemView:InitItem(item)
  local pendantShading = self._wtItemView:FindOrAdd(EComp.CommercializeShading, UIName2ID.IVCommercializeShadingComponent, EIVSlotPos.MaskLayer, EIVCompOrder.DefaultOrder)
  if ItemHelperTool.IsMysticalPendant(item.id) then
    local level = ItemHelperTool.GetQualityTypeById(item.id)
    if level == ItemDetailConfig.MysticalPendantPlusId then
      self._wtItemView:EnableComponent(EComp.CommercializeShading, true)
      pendantShading:RefreshComponent()
    else
      self._wtItemView:EnableComponent(EComp.CommercializeShading, false)
    end
  end
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftNewTag, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  iconTextNameComp:RefreshComponent()
  local wearAndRatityComp = self._wtItemView:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  wearAndRatityComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.SkinRarity)
  wearAndRatityComp:RefreshComponent()
  local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self._wtItemView:EnableComponent(EComp.TopRightIconText, bIsEquiped)
  local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
  if bLocked then
    maskLockComp:IsShowLockIcon(false)
    maskLockComp:SetDescText("")
    maskLockComp:EnableComponent(true)
  else
    maskLockComp:EnableComponent(false)
  end
  self._wtEmptyIcon:Collapsed()
  self._fSkinOnClicked = fOnClicked
  self._fOnDoubleClicked = fOnDoubleClicked
  self._wtItemView:SetAnchorIfOverFlow()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 182-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_RefreshView]
CommonItemViewDropDownItem.RefreshView = function(self)
  self:_RefreshName()
  self:_RefreshItemView()
  self:_RefreshTimeLimit()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_RefreshName]
CommonItemViewDropDownItem.RefreshName = function(self)
  self._wtName:SetText(self._name)
end

-- Original source @CommonItemViewDropDownItem.lua, lines 194-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_RefreshItemView]
CommonItemViewDropDownItem.RefreshItemView = function(self)
  if self._propInfo and self._index ~= 1 then
    self._wtItemView:SelfHitTestInvisible()
    local item = ItemBase:New(self._propInfo.id)
    item:SetRawPropInfo(self._propInfo)
    self._wtItemView:InitItem(item)
    local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
    iconTextNameComp:ShowTextOnly(item.name)
    iconTextNameComp:SetCornerStyle()
    self._wtItemView:EnableComponent(EComp.TopLeftIconText, true)
    self._wtEmptyIcon:Collapsed()
    local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    if self._bLock then
      maskLockComp:IsShowLockIcon(false)
      maskLockComp:SetDescText(self._lockDesc)
      maskLockComp:EnableComponent(true)
    else
      maskLockComp:EnableComponent(false)
    end
    if self._bUsed then
      local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
      self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
    else
      self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
    end
  else
    self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
    self._wtItemView:Collapsed()
    self._wtEmptyIcon:SelfHitTestInvisible()
  end
end

-- Original source @CommonItemViewDropDownItem.lua, lines 230-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_RefreshTimeLimit]
CommonItemViewDropDownItem.RefreshTimeLimit = function(self)
  if not self._bUseExpired then
    return
  end
  self._timeLimitStyle = 0
  if self._propInfo then
    local itemMainType = ItemHelperTool.GetMainTypeById(self._propInfo.id)
    if itemMainType == EItemType.Receiver then
      local bExpired = WeaponAssemblyTool.HasExpiredPart(self._propInfo)
      if bExpired then
        self._timeLimitStyle = 2
      else
        local bExpiration = WeaponAssemblyTool.HasExpirationPart(self._propInfo)
        if bExpiration then
          self._timeLimitStyle = 1
        end
      end
    end
  end
  self:ShowTimelimit(self._timeLimitStyle)
end

-- Original source @CommonItemViewDropDownItem.lua, lines 252-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:SetSelected]
CommonItemViewDropDownItem.SetSelected = function(self, bSelected)
  if bSelected then
    self._wtSlotCompSelected:SelfHitTestInvisible()
  else
    self._wtSlotCompSelected:Collapsed()
  end
end

-- Original source @CommonItemViewDropDownItem.lua, lines 261-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:ShowTimelimit]
CommonItemViewDropDownItem.ShowTimelimit = function(self, style)
  if style == 1 then
    self._wtTimelimit:SelfHitTestInvisible()
    self._wtTimelimit:Wnd("DFImage_0"):SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C001"))
  elseif style == 2 then
    self._wtTimelimit:SelfHitTestInvisible()
    self._wtTimelimit:Wnd("DFImage_0"):SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C004"))
  else
    self._wtTimelimit:Collapsed()
  end
end

-- Original source @CommonItemViewDropDownItem.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:GetTimeLimitStyle]
CommonItemViewDropDownItem.GetTimeLimitStyle = function(self)
  return self._timeLimitStyle
end

-- Original source @CommonItemViewDropDownItem.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:Destroy]
CommonItemViewDropDownItem.Destroy = function(self)
  self._itemUIData = nil
end

-- Original source @CommonItemViewDropDownItem.lua, lines 286-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:UpdateUI]
CommonItemViewDropDownItem.UpdateUI = function(self, itemUIData, fInspectorSolutionItemClicked)
  self._itemUIData = itemUIData
  self.fInspectorSolutionItemClicked = fInspectorSolutionItemClicked
  local bIsValid = isvalid(self._itemUIData)
  if not bIsValid then
    self:UpdateDefaultUI()
    return
  end
  self:_InternalUpdateName()
  local bIsDefault = self._itemUIData:GetIsDefault()
  if bIsDefault then
    self:_InternalUpdateDefaultUI()
  else
    self:_InternalUpdateItemName()
    self:_InternalUpdateIcon()
    self:_InternalUpdateEquipped()
  end
  self:_InternalUpdateFocused()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 311-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_InternalUpdateName]
CommonItemViewDropDownItem.InternalUpdateName = function(self)
  local nameStr = self._itemUIData:GetName()
  self._wtName:SetText(nameStr)
end

-- Original source @CommonItemViewDropDownItem.lua, lines 316-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_InternalUpdateDefaultUI]
CommonItemViewDropDownItem.InternalUpdateDefaultUI = function(self)
  self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
  self._wtItemView:Collapsed()
  self._wtEmptyIcon:SelfHitTestInvisible()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 322-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_InternalUpdateItemName]
CommonItemViewDropDownItem.InternalUpdateItemName = function(self)
  local itembase = self._itemUIData:GetItemBase()
  local itemName = itembase.name
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  iconTextNameComp:ShowTextOnly(itemName)
  iconTextNameComp:SetCornerStyle()
  self._wtItemView:EnableComponent(EComp.TopLeftIconText, true)
  self._wtEmptyIcon:Collapsed()
end

-- Original source @CommonItemViewDropDownItem.lua, lines 332-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_InternalUpdateIcon]
CommonItemViewDropDownItem.InternalUpdateIcon = function(self)
  local itembase = self._itemUIData:GetItemBase()
  self._wtItemView:InitItem(itembase)
end

-- Original source @CommonItemViewDropDownItem.lua, lines 337-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_InternalUpdateEquipped]
CommonItemViewDropDownItem.InternalUpdateEquipped = function(self)
  local component = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.Order2)
  local bEquipped = self._itemUIData:GetStateEquipped()
  self._wtItemView:EnableComponent(EComp.TopRightIconText, bEquipped)
end

-- Original source @CommonItemViewDropDownItem.lua, lines 343-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_InternalUpdateFocused]
CommonItemViewDropDownItem.InternalUpdateFocused = function(self)
  local bFocused = self._itemUIData:GetFocus()
  if bFocused then
    self._wtSlotCompSelected:SelfHitTestInvisible()
  else
    self._wtSlotCompSelected:Collapsed()
  end
end

-- Original source @CommonItemViewDropDownItem.lua, lines 361-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:OnSelectionCellClicked]
CommonItemViewDropDownItem.OnSelectionCellClicked = function(self)
end

-- Original source @CommonItemViewDropDownItem.lua, lines 365-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:OnClicked]
CommonItemViewDropDownItem.OnClicked = function(self)
  if self._timeLimitStyle == 2 then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.PartExpiredNoEquipBtnText)
    return
  end
  if self._fOnClicked then
    self._fOnClicked(self._index)
  end
  if self._fSkinOnClicked then
    self._fSkinOnClicked(self, self._index)
  end
  if self.fInspectorSolutionItemClicked then
    self.fInspectorSolutionItemClicked(self._itemUIData)
  end
  if self._fOnDoubleClicked then
    if self._clickDelayHandle then
      Timer.CancelDelay(self._clickDelayHandle)
      self:_OnDoubleClicked()
    else
      self._clickDelayHandle = Timer.DelayCall(0.2, self._DoubleClickDelay, self)
    end
  end
end

-- Original source @CommonItemViewDropDownItem.lua, lines 391-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_DoubleClickDelay]
CommonItemViewDropDownItem.DoubleClickDelay = function(self)
  self._clickDelayHandle = nil
end

-- Original source @CommonItemViewDropDownItem.lua, lines 395-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownItem][string:_OnDoubleClicked]
CommonItemViewDropDownItem.OnDoubleClicked = function(self)
  if self._fOnDoubleClicked then
    self._fOnDoubleClicked(self, self._index)
  end
  self._clickDelayHandle = nil
end

return CommonItemViewDropDownItem
