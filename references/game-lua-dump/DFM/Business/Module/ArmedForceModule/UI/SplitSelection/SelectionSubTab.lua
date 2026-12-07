-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionSubTab
-- Debug sources: @SelectionSubTab.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SelectionSubTab = {}

-- Original source @SelectionSubTab.lua, lines 13-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionSubTab][string:SetSelectSlotStyle]
SelectionSubTab.SetSelectSlotStyle = function(slotView)
  local oldSlotView = getfromweak(SelectionSubTab._SelectedTab)
  if oldSlotView then
    oldSlotView:SetSelected(false)
  end
  if slotView then
    slotView:SetSelected(true)
  else
  end
  SelectionSubTab._SelectedTab = makeweak(slotView)
end

-- Original source @SelectionSubTab.lua, lines 26-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionSubTab][string:Ctor]
SelectionSubTab.Ctor = function(self)
  self._wtSubBtn = self:Wnd("SubTabBtn", UIButton)
  self._wtSubBtn:OverLoadSound(DFMAudioRes.UITab)
  self._wtChooseSwitcher = self:Wnd("WidgetSwitcher_choose", UIWidgetSwitcher)
  self._wtItemSymbol = self:Wnd("Image_ItemSymbol", UIImage)
  self._wtSubBtn:Event("OnClicked", self.OnSubBtnClicked, self)
end

-- Original source @SelectionSubTab.lua, lines 34-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionSubTab][string:OnOpen]
SelectionSubTab.OnOpen = function(self)
end

-- Original source @SelectionSubTab.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionSubTab][string:InitSubTab]
SelectionSubTab.InitSubTab = function(self, weaponType, fOnTabClickCallback, caller)
  self.weaponType = weaponType
  self._fCallbackIns = SafeCallBack(fOnTabClickCallback, caller)
end

-- Original source @SelectionSubTab.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionSubTab][string:SetSelected]
SelectionSubTab.SetSelected = function(self, bSelected)
  self:bp_Selected(bSelected)
end

-- Original source @SelectionSubTab.lua, lines 46-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionSubTab][string:OnSubBtnClicked]
SelectionSubTab.OnSubBtnClicked = function(self)
  if self._fCallbackIns then
    self._fCallbackIns(self.weaponType)
  end
  SelectionSubTab.SetSelectSlotStyle(self)
end

return SelectionSubTab
