-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>
-- Debug sources: @IVCommercializeItemComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVCommercializeIte_truncated = {}

-- Original source @IVCommercializeItemComponent.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:IsSmallGuns].<upvalue:log>
IVCommercializeIte_truncated.IsSmallGuns = function(...)
  loginfo("[IVCommercializeItemComponent]", ...)
end

-- Original source @IVCommercializeItemComponent.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:Ctor]
IVCommercializeIte_truncated.Ctor = function(self)
  self.wtCommercializeIcon = self:Wnd("wtCommercializeIcon", UIImage)
  self._wtScaleBox = self:Wnd("DFScaleBox_0", UIWidgetBase)
  self.RTIParamData = FRTIParamData()
  self.wtCommercializeIcon.OnIconRotate45:Add(CreateCPlusCallBack(self.OnIconRotate45, self))
end

-- Original source @IVCommercializeItemComponent.lua, lines 30-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:RefreshComponent]
IVCommercializeIte_truncated.RefreshComponent = function(self)
  if not self._item then
    return
  end
  RuntimeIconTool.SetItemIcon(self._item, self.wtCommercializeIcon, self.RTIParamData)
  self:SetConfigOffsets()
  if ItemConfigTool.IsHeroSkinItem(self._item.id) then
    self._wtScaleBox:SetStretch(4)
    self:_SetIconOffset()
  else
    self._wtScaleBox:SetStretch(2)
  end
end

-- Original source @IVCommercializeItemComponent.lua, lines 45-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:SetConfigOffsets]
IVCommercializeIte_truncated.SetConfigOffsets = function(self)
  local isVehicle = self._item:GetFeature(EFeatureType.Vehicle)
  if isVehicle then
    self.iconPadding = FMargin(0, 0, 0, 0)
  else
    self.iconPadding = Module.CommonWidget.Field:GetOffsetConfigData(self._itemview, self:ContainerMode())
  end
  if self.wtCommercializeIcon:IsRotate45() then
    self.iconPadding = FMargin(0, 0, 0, 0)
  end
  local wtMainIconSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtScaleBox)
  wtMainIconSlot:SetOffsets(self.iconPadding)
end

-- Original source @IVCommercializeItemComponent.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:OnIconRotate45]
IVCommercializeIte_truncated.OnIconRotate45 = function(self, bIsRotate45)
  self:SetConfigOffsets()
end

-- Original source @IVCommercializeItemComponent.lua, lines 66-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:_SetIconOffset]
IVCommercializeIte_truncated.SetIconOffset = function(self)
  local iconOffsets = FMargin(20, 20, 20, 20)
  if self.wtCommercializeIcon:IsRotate45() then
    iconOffsets = FMargin(0, 0, 0, 0)
  end
  local wtMainIconSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtScaleBox)
  wtMainIconSlot:SetOffsets(iconOffsets)
end

-- Original source @IVCommercializeItemComponent.lua, lines 76-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:IsFirearms]
IVCommercializeIte_truncated.IsFirearms = function(self, itemTagID)
  if itemTagID == 10 or itemTagID == 18 or itemTagID == 28 then
    return true
  else
    return false
  end
end

-- Original source @IVCommercializeItemComponent.lua, lines 83-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:IsSmallGuns]
IVCommercializeIte_truncated.IsSmallGuns__L83_96 = function(self, itemID)
  local tempItemIDtostring = tostring(itemID)
  local subItemID = string.sub(tempItemIDtostring, 3, 4)
  if self._item then
    log("itemNameTest = ", self._item.name, "itemID = ", self._item.id, "tempItemIDtostring = ", tempItemIDtostring, "subItemID = ", subItemID)
  end
  if subItemID == "07" or subItemID == "10" then
    return true
  else
    return false
  end
end

-- Original source @IVCommercializeItemComponent.lua, lines 99-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeIte<truncated>][string:ContainerMode]
IVCommercializeIte_truncated.ContainerMode = function(self)
  local id = self._item.id
  local idtest = string.sub(tostring(id), 1, 2)
  if self:IsFirearms(tonumber(idtest)) then
    if self:IsSmallGuns(self._item.id) then
      return EIVItemContainer.SpecialContainer
    else
      return EIVItemContainer.LargeContainer
    end
  elseif tonumber(idtest) == 13 then
    return EIVItemContainer.SpecialContainer
  else
    return EIVItemContainer.SmallContainer
  end
end

return IVCommercializeIte_truncated
