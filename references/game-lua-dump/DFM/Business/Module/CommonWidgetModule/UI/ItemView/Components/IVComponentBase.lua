-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase
-- Debug sources: @IVComponentBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVComponentBase = {}

-- Original source @IVComponentBase.lua, lines 23-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:Ctor]
IVComponentBase.Ctor = function(self)
  compareId = compareId + 1
  self.compareId = compareId
  self._bEnabled = true
  self._item = nil
  self._bSelected = false
  self._compOrder = CommonWidgetConfig.EIVCompOrder.Order1
  self._defaultVisibility = ESlateVisibility.HitTestInvisible
  self._compPos = 0
  self._itemview = CommonWidgetConfig.EIVItemViewMode.None
end

-- Original source @IVComponentBase.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:OnNativeConstruct]
IVComponentBase.OnNativeConstruct = function(self)
  local bIsProcessNativeConstruct = self:IsProcessNativeConstruct()
  if not bIsProcessNativeConstruct then
    return
  end
  CommonRegisterUIView.OnNativeConstruct(self)
end

-- Original source @IVComponentBase.lua, lines 55-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:OnNativeDestruct]
IVComponentBase.OnNativeDestruct = function(self)
  local bIsProcessNativeConstruct = self:IsProcessNativeConstruct()
  if not bIsProcessNativeConstruct then
    return
  end
  CommonRegisterUIView.OnNativeDestruct(self)
end

-- Original source @IVComponentBase.lua, lines 63-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:IsProcessNativeConstruct]
IVComponentBase.IsProcessNativeConstruct = function(self)
  local parent = self:GetViewParent(true)
  if isinvalid(parent) then
    return true
  end
  local bFromIVTemplateBaseClass = parent.fromIVTemplateBaseClass
  if bFromIVTemplateBaseClass == nil or not bFromIVTemplateBaseClass then
    return true
  end
  return false
end

-- Original source @IVComponentBase.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:GetDefaultVisibility]
IVComponentBase.GetDefaultVisibility = function(self)
  return self._defaultVisibility
end

-- Original source @IVComponentBase.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:SetDefaultVisibility]
IVComponentBase.SetDefaultVisibility = function(self, defaultVisibility)
  self._defaultVisibility = defaultVisibility
end

-- Original source @IVComponentBase.lua, lines 91-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:EnableComponent]
IVComponentBase.EnableComponent = function(self, bEnable)
  self._bEnabled = bEnable
  if bEnable then
    self:SetVisibility(self:GetDefaultVisibility())
  elseif self.Collapsed then
    self:Collapsed()
  end
  self:OnEnableComponent(self._bEnabled)
end

-- Original source @IVComponentBase.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:IsEnabled]
IVComponentBase.IsEnabled = function(self)
  return self._bEnabled
end

-- Original source @IVComponentBase.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:BindItem]
IVComponentBase.BindItem = function(self, item)
  self._item = item
end

-- Original source @IVComponentBase.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:CheckItemBind]
IVComponentBase.CheckItemBind = function(self)
  return self._item ~= nil
end

-- Original source @IVComponentBase.lua, lines 115-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:RefreshComponent]
IVComponentBase.RefreshComponent = function(self)
  if not isvalid(self) or not iscppvalid(self) then
    return
  end
  if not self._bEnabled then
    self:Collapsed()
    return false
  end
  if not self:CheckItemBind() then
    self:Collapsed()
    return false
  end
  self:SetVisibility(self:GetDefaultVisibility())
  return true
end

-- Original source @IVComponentBase.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:UpdateComponentFromItemID]
IVComponentBase.UpdateComponentFromItemID = function(self, itemID)
  self:OnUpdateComponentFromItemID(itemID)
end

-- Original source @IVComponentBase.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:SetCompOrder]
IVComponentBase.SetCompOrder = function(self, order)
  self._compOrder = order
end

-- Original source @IVComponentBase.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:GetCompOrder]
IVComponentBase.GetCompOrder = function(self)
  return self._compOrder
end

-- Original source @IVComponentBase.lua, lines 154-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:CompareOrder]
IVComponentBase.CompareOrder = function(self, other)
  local order1 = self._compOrder
  local order2 = other.GetCompOrder and other:GetCompOrder() or 0
  if order1 ~= order2 then
    return order1 < order2
  else
    return self.compareId < other.compareId
  end
end

-- Original source @IVComponentBase.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:SetComponentPos]
IVComponentBase.SetComponentPos = function(self, pos)
  self._compPos = pos
end

-- Original source @IVComponentBase.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:GetComponentPos]
IVComponentBase.GetComponentPos = function(self)
  return self._compPos
end

-- Original source @IVComponentBase.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:GetItemViewMode]
IVComponentBase.GetItemViewMode = function(self, mode)
  self._itemview = mode
end

-- Original source @IVComponentBase.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:IsSpecialQuality]
IVComponentBase.IsSpecialQuality = function(self)
  return self._itemview == CommonWidgetConfig.EIVItemViewMode.ShopItemView or self._itemview == CommonWidgetConfig.EIVItemViewMode.ListItemView
end

-- Original source @IVComponentBase.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:IsWHItemView]
IVComponentBase.IsWHItemView = function(self)
  return self._itemview == CommonWidgetConfig.EIVItemViewMode.CommonSlotItemView or self._itemview == CommonWidgetConfig.EIVItemViewMode.WHEquipmentItemView
end

-- Original source @IVComponentBase.lua, lines 186-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:IsCommonItemView]
IVComponentBase.IsCommonItemView = function(self)
  return self._itemview == CommonWidgetConfig.EIVItemViewMode.CommonViewItemView or self._itemview == CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewA or self._itemview == CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewB or self._itemview == CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewC or self._itemview == CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewD or self._itemview == CommonWidgetConfig.EIVItemViewMode.CommonViewItemViewE
end

-- Original source @IVComponentBase.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:IsCollectionRoomItemView]
IVComponentBase.IsCollectionRoomItemView = function(self)
  return self._itemview == CommonWidgetConfig.EIVItemViewMode.CollectionRoomShopItemView
end

-- Original source @IVComponentBase.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:SetParentWidget]
IVComponentBase.SetParentWidget = function(self, parentWidget)
  self._parentWidget = parentWidget
end

-- Original source @IVComponentBase.lua, lines 206-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:SetComponentFullSize]
IVComponentBase.SetComponentFullSize = function(self)
  if isinvalid(self) then
    return
  end
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self)
  canvasSlot:SetAutoSize(false)
  local commonAnchor = FAnchors()
  local commonOffset = FMargin(0, 0, 0, 0)
  commonAnchor.Minimum = LuaGlobalConst.TOP_LEFT_VECTOR
  commonAnchor.Maximum = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
  canvasSlot:SetAnchors(commonAnchor)
  canvasSlot:SetOffsets(commonOffset)
end

-- Original source @IVComponentBase.lua, lines 222-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:OnUpdateComponentFromItemID]
IVComponentBase.OnUpdateComponentFromItemID = function(self, itemID)
end

-- Original source @IVComponentBase.lua, lines 225-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComponentBase][string:OnEnableComponent]
IVComponentBase.OnEnableComponent = function(self, bEnable)
end

return IVComponentBase
