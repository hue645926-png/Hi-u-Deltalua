-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem
-- Debug sources: @GunUnlockGrowthRoadListItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunUnlockGrowthRoadListItem = {}

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 16-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:Ctor]
GunUnlockGrowthRoadListItem.Ctor = function(self)
  self._wtIconPanel = self:Wnd("DFCanvasPanel_203", UIWidgetBase)
  self._wtScaleBox = self:Wnd("wtScaleBox", UIWidgetBase)
  self._wtPropIcon = self:Wnd("wtMainIcon", UIImage)
  self._wtPropBg = self:Wnd("wtItemBg", UIWidgetBase)
  self._wtPropNum = self:Wnd("wtBottomRightIconText", UIWidgetBase)
  self._wtPropMask = self:Wnd("WBP_SlotCompMaskSmallLock", UIWidgetBase)
  self._wtPropCancel = self:Wnd("WBP_SlotCompGet", UIWidgetBase)
  self._wtItemView = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:OnOpen]
GunUnlockGrowthRoadListItem.OnOpen = function(self)
  self._wtItemView:EnableComponent(EComp.ItemQuality, false)
  self:IsSizeScale(true)
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 35-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:SetItemSize]
GunUnlockGrowthRoadListItem.SetItemSize = function(self, x, y)
  if x == nil or y == nil then
    return
  end
  if self.SetSize then
    self:SetSize(FVector2D(x, y))
  end
  local contourSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtItemView)
  if contourSlot and self._wtItemView then
    local size = contourSlot:GetSize()
    if size then
      self._wtItemView:SetRootSize(size.X, size.X)
    end
  end
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:SetScaleBox]
GunUnlockGrowthRoadListItem.SetScaleBox = function(self, scale)
  if self._wtScaleBox and self._wtScaleBox.SetRenderScale and scale then
    self._wtScaleBox:SetRenderScale(FVector2D(scale, scale))
  end
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 59-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:_SetSizeAndStretch]
GunUnlockGrowthRoadListItem.SetSizeAndStretch = function(self, isMap)
  if self._wtPropIcon and self._wtPropIcon.SetBrushSize then
    if isMap == 1 then
      self._wtPropIcon:SetBrushSize(FVector2D(864, 448))
    else
      local curX = IsHD() and 256 or 192
      self._wtPropIcon:SetBrushSize(FVector2D(curX, curX))
    end
  end
  if self._wtScaleBox and self._wtScaleBox.SetStretch then
    if isMap == 1 then
      if self._cuttMode then
        self._wtScaleBox:SetStretch(3)
      else
        self._wtScaleBox:SetStretch(4)
      end
    else
      self._wtScaleBox:SetStretch(2)
    end
  end
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:CuttMode]
GunUnlockGrowthRoadListItem.CuttMode = function(self, mode)
  self._cuttMode = mode
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:IsSizeScale]
GunUnlockGrowthRoadListItem.IsSizeScale = function(self, isSizeScale)
  self._isSizeScale = isSizeScale
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 94-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:SetPropIcon]
GunUnlockGrowthRoadListItem.SetPropIcon = function(self, itemData)
  if itemData == nil then
    loginfo("成长之路:GunUnlockGrowthRoadListItem的itemData为空")
    return
  end
  if self._isSizeScale then
    if itemData.isMap == 1 then
      self:SetScaleBox(1)
    else
      self:SetScaleBox(0.81)
    end
  end
  self:_IsIcon(itemData.iconType == 1)
  self:SetPropNum(itemData.itemNum or 0)
  if itemData.iconType == 1 then
    if itemData.iconPath then
      self._wtPropIcon:AsyncSetImagePath(itemData.iconPath, true)
    end
    local color = Facade.ColorManager:GetLinerColor("Basic_White")
    if itemData.isEmpty then
      color = Facade.ColorManager:GetLinerColor("Basic_White(30%)")
    end
    self._wtPropIcon:SetColorAndOpacity(color)
    self:_SetSizeAndStretch(itemData.isMap)
  elseif itemData.itemData then
    self._wtItemView:InitItem(itemData.itemData)
  end
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 132-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:_IsIcon]
GunUnlockGrowthRoadListItem.IsIcon = function(self, isBool)
  if isBool then
    self._wtIconPanel:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    self._wtItemView:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtIconPanel:SetVisibility(ESlateVisibility.Collapsed)
    self._wtItemView:SetVisibility(ESlateVisibility.HitTestSelfOnly)
  end
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 143-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:IsChecked]
GunUnlockGrowthRoadListItem.IsChecked = function(self, bIsChecked)
  if bIsChecked then
    self._wtPropCancel:SetVisibility(ESlateVisibility.HitTestSelfOnly)
  else
    self._wtPropCancel:SetVisibility(ESlateVisibility.Collapsed)
  end
  local mask = self._wtItemView:FindOrAdd(EComp.MissionItem, UIName2ID.IVGetMaskComponent, EIVSlotPos.BorderLayer, EIVCompOrder.Order1)
  if mask then
    self._wtItemView:EnableComponent(EComp.MissionItem, bIsChecked)
  end
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 156-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:IsUnLock]
GunUnlockGrowthRoadListItem.IsUnLock = function(self, isUnLock)
  if isUnLock then
    self._wtPropMask:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtPropMask:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    local lock = self._wtPropMask:Wnd("Image", UIImage)
    if lock then
      lock:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  local mask = self._wtItemView:FindOrAdd(EComp.ItemMark, UIName2ID.IVMaskSmallLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
  if mask and isUnLock ~= nil then
    self._wtItemView:EnableComponent(EComp.ItemMark, not isUnLock)
    local lock = mask:Wnd("Image", UIImage)
    if lock then
      lock:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 177-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:SetPropNum]
GunUnlockGrowthRoadListItem.SetPropNum = function(self, itemNum)
  if itemNum and 1 < itemNum then
    self._wtPropNum:ShowTextOnly(itemNum)
    self._wtPropNum:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    self._wtItemView:EnableComponent(EComp.BottomRightIconText, true)
  else
    self._wtPropNum:SetVisibility(ESlateVisibility.Collapsed)
    self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
  end
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 189-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:IsShowBg]
GunUnlockGrowthRoadListItem.IsShowBg = function(self, isBool)
  if isBool then
    self._wtPropBg:SetVisibility(ESlateVisibility.HitTestSelfOnly)
  else
    self._wtPropBg:SetVisibility(ESlateVisibility.Collapsed)
  end
  self._wtItemView:EnableComponent(EComp.ItemBg, isBool)
end

-- Original source @GunUnlockGrowthRoadListItem.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.Unlock.GunUnlockGrowthRoadListItem][string:OnClose]
GunUnlockGrowthRoadListItem.OnClose = function(self)
end

return GunUnlockGrowthRoadListItem
