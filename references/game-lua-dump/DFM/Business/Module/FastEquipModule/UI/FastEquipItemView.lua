-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.UI.FastEquipItemView
-- Debug sources: @FastEquipItemView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipItemView = {}

-- Original source @FastEquipItemView.lua, lines 12-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:Ctor]
FastEquipItemView.Ctor = function(self)
  self._wtItemNameText = self:Wnd("ItemNameText", UITextBlock)
  self._wtItemSelectSwitch = self:Wnd("SelectSwitcher", UIWidgetSwitcher)
  self._wtDownFlag = self:Wnd("DownFlag", UIButton)
  self._wtDownFlag:Event("OnClicked", self.OnDownFlagClicked, self)
  self._wtUpFlag = self:Wnd("UpFlag", UIButton)
  self._wtUpFlag:Event("OnClicked", self.OnUpFlagClicked, self)
  self._wtSelectBox = self:Wnd("G_Common_SelectedBox_First_277", UIWidgetBase)
  self._wtIconValidStateSwicher = self:Wnd("IconValidStateSwicher", UIWidgetBase)
  self.evtOnFastEquipItemViewClick = LuaEvent:NewIns("OnFastEquipItemViewClick")
  self.evtOnFastEquipItemFlagClick = LuaEvent:NewIns("OnFastEquipItemFlagClick")
end

-- Original source @FastEquipItemView.lua, lines 25-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:SetSocketInfo]
FastEquipItemView.SetSocketInfo = function(self, SocketInfo, ParentNode, RootItem)
  FastEquipItemBase.SetSocketInfo(self, SocketInfo, ParentNode, RootItem)
  self._wtItemSelectSwitch:SetActiveWidgetIndex(0)
  self._wtItemNameText:SetText(self.socketInfo.SocketDisplayName)
  self:RefreshSelectView(self.bSelected)
end

-- Original source @FastEquipItemView.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:OnHide]
FastEquipItemView.OnHide = function(self)
end

-- Original source @FastEquipItemView.lua, lines 39-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:SetSubSocketFlag]
FastEquipItemView.SetSubSocketFlag = function(self, show)
  if show then
    self._wtDownFlag:Visible()
    self._wtUpFlag:Visible()
  else
    self._wtDownFlag:Collapsed()
    self._wtUpFlag:Collapsed()
  end
end

-- Original source @FastEquipItemView.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:SetItemValidState]
FastEquipItemView.SetItemValidState = function(self, bValid)
  self._wtIconValidStateSwicher:SelfHitTestInvisible()
  self._wtIconValidStateSwicher:SetActiveWidgetIndex(bValid and 0 or 1)
end

-- Original source @FastEquipItemView.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:OnDownFlagClicked]
FastEquipItemView.OnDownFlagClicked = function(self)
  self.evtOnFastEquipItemFlagClick:Invoke(self, true)
  self._wtItemSelectSwitch:SetActiveWidgetIndex(1)
end

-- Original source @FastEquipItemView.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:OnUpFlagClicked]
FastEquipItemView.OnUpFlagClicked = function(self)
  self.evtOnFastEquipItemFlagClick:Invoke(self, false)
  self._wtItemSelectSwitch:SetActiveWidgetIndex(0)
end

-- Original source @FastEquipItemView.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:OnClicked]
FastEquipItemView.OnClicked = function(self)
  self:OnClickSelect(not self.bSelected)
end

-- Original source @FastEquipItemView.lua, lines 70-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:OnClickSelect]
FastEquipItemView.OnClickSelect = function(self, bSelect)
  self.bSelected = bSelect
  self.evtOnFastEquipItemViewClick:Invoke(self, false)
end

-- Original source @FastEquipItemView.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:OnDragEnter]
FastEquipItemView.OnDragEnter = function(self, InGeometry, InDragDropEvent, Operation)
  FastEquipItemBase.OnDragEnter(self, InGeometry, InDragDropEvent, Operation)
end

-- Original source @FastEquipItemView.lua, lines 80-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:OnFastEquipItemSelected]
FastEquipItemView.OnFastEquipItemSelected = function(self, Item)
  if not Item or Item.bSubItemView == true then
    return
  end
  if Item ~= self then
    self.bSelected = false
    self._wtItemSelectSwitch:SetActiveWidgetIndex(0)
  end
end

-- Original source @FastEquipItemView.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemView][string:RefreshSelectView]
FastEquipItemView.RefreshSelectView = function(self, bSelect)
  self._wtItemSelectSwitch:SetActiveWidgetIndex(bSelect and 1 or 0)
end

return FastEquipItemView
