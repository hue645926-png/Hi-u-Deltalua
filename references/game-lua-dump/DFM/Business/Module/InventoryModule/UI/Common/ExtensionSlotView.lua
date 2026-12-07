-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView
-- Debug sources: @ExtensionSlotView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExtensionSlotView = {}

-- Original source @ExtensionSlotView.lua, lines 19-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:Ctor]
ExtensionSlotView.Ctor = function(self)
  self._curContainerSlotId = ESlotType.MainContainer
  self._state = ExtensionSlotView.EState.None
  self._bindExtSlot = nil
  self._bIsDefaltExt = self.Bp_bIsDefaltExt or false
  self._wtMainSwitcher = self:Wnd("MainSwitcher", UIWidgetSwitcher)
  self._wtItemIcon = self:Wnd("ItemIcon", UIImage)
  self._wtQualityTip = self:Wnd("QualityTip", UIImage)
  self._wtQualityTip:Collapsed()
  self._wtCapacityText = self:Wnd("CapacityText", UITextBlock)
  self._wtCapacityText:Collapsed()
  self._wtClickTipRoot = self:Wnd("ClickTipRoot", UIWidgetBase)
  if self._bIsDefaltExt then
    self:SetCppValue("bHandleClick", false)
  else
    self:SetCppValue("bHandleClick", true)
  end
end

-- Original source @ExtensionSlotView.lua, lines 48-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:OnOpen]
ExtensionSlotView.OnOpen = function(self)
  if self._bIsDefaltExt then
    self:UpdateDefaultView()
  else
    self:UpdateView()
  end
end

-- Original source @ExtensionSlotView.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:BindToExtSlot]
ExtensionSlotView.BindToExtSlot = function(self, ExtSlot)
  self._bindExtSlot = ExtSlot
end

-- Original source @ExtensionSlotView.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:GetBindExtSlot]
ExtensionSlotView.GetBindExtSlot = function(self)
  return self._bindExtSlot
end

-- Original source @ExtensionSlotView.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:UpdateDefaultView]
ExtensionSlotView.UpdateDefaultView = function(self)
  self._wtMainSwitcher:SetActiveWidgetIndex(ExtensionSlotView.EState.Used - 1)
end

-- Original source @ExtensionSlotView.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:GetState]
ExtensionSlotView.GetState = function(self)
  return self._state
end

-- Original source @ExtensionSlotView.lua, lines 72-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:SetState]
ExtensionSlotView.SetState = function(self, SlotState, BindExtSlot)
  self._state = SlotState
  if self._state == ExtensionSlotView.EState.Used and BindExtSlot then
    self._bindExtSlot = BindExtSlot
  else
    self._bindExtSlot = nil
  end
  self:UpdateView()
end

-- Original source @ExtensionSlotView.lua, lines 83-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:UpdateView]
ExtensionSlotView.UpdateView = function(self)
  local equipExtItem
  if self._bindExtSlot and self._bindExtSlot:IsExtendSlot() then
    equipExtItem = self._bindExtSlot:GetExtItem()
    RuntimeIconTool.SetItemIcon(equipExtItem, self._wtItemIcon)
  end
  self._wtMainSwitcher:SetActiveWidgetIndex(self._state - 1)
end

-- Original source @ExtensionSlotView.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:BindClickCallback]
ExtensionSlotView.BindClickCallback = function(self, callback, ins)
  self._fClickCallback = callback
  self._clickIns = ins
end

-- Original source @ExtensionSlotView.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ExtensionSlotView][string:OnClickedEmpty]
ExtensionSlotView.OnClickedEmpty = function(self)
end

return ExtensionSlotView
