-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Wish.WishPopView
-- Debug sources: @WishPopView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WishPopView = {}

-- Original source @WishPopView.lua, lines 10-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:Ctor]
WishPopView.Ctor = function(self)
  self._wtCloseBtn = self:Wnd("Button_89", UIButton)
  self._wtCloseBtn:Event("OnClicked", self._CloseSelf, self)
  self._wtSortByTimeWB = self:Wnd("WBP_CommonFilterBtn", UIWidgetBase)
  self._wtSortByTimeWB:SetText(Module.Inventory.Config.Loc.WishTimeSortFilterBtnTitle)
  self._wtSortByTimeWB:Set_Type(1)
  self._wtSortByTimeBtn = self._wtSortByTimeWB:Wnd("DFButton_Filter", UIButton)
  self._wtSortByTimeBtn:Event("OnClicked", self._OnClickedSortByTimeBtn, self)
  self._wtSortByNumWB = self:Wnd("WBP_CommonFilterBtn_1", UIWidgetBase)
  self._wtSortByNumWB:SetText(Module.Inventory.Config.Loc.WishNumSortFilterBtnTitle)
  self._wtSortByNumWB:Set_Type(0)
  self._wtSortByNumBtn = self._wtSortByNumWB:Wnd("DFButton_Filter", UIButton)
  self._wtSortByNumBtn:Event("OnClicked", self._OnClickedSortByNumBtn, self)
  self._wtNothingWB = self:Wnd("wtNothingWB", UIWidgetBase)
  self._wtNothingTextBlock = self._wtNothingWB:Wnd("RichTextBlock_50", UITextBlock)
  self._wtWishListNumTxt = self:Wnd("TextBlock", UITextBlock)
  self._wtWishListScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox_61", self._OnGetWishListCount, self._OnProcessItemWidget)
  self._wtShowTipsWindowsParent = self:Wnd("wtWindowsOffset", UIWidgetBase)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMarkStatusChanged, self._RefreshWishList, self)
  self:AddLuaEvent(Module.Reward.Config.Events.evtOpenCollectionDetailPage, self._SetSelfVisible, self)
end

-- Original source @WishPopView.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:OnOpen]
WishPopView.OnOpen = function(self)
  self._wtNothingTextBlock:SetText(Module.Inventory.Config.Loc.NoWishItemAtTheMoment)
  Module.Inventory.Field:SetWishSortIndex(Module.Inventory.Config.EWishSortType.TimeDesc)
  self:_RefreshWishList(true)
end

-- Original source @WishPopView.lua, lines 46-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:_OnClickedSortByTimeBtn]
WishPopView.OnClickedSortByTimeBtn = function(self)
  if self._wtSortByTimeWB.Type == 0 then
    self._wtSortByNumWB:Set_Type(0)
  end
  self._wtSortByTimeWB:Set_Type(self._wtSortByTimeWB.Type == 1 and 2 or 1)
  Module.Inventory.Field:SetWishSortIndex(self._wtSortByTimeWB.Type == 1 and Module.Inventory.Config.EWishSortType.TimeDesc or Module.Inventory.Config.EWishSortType.TimeAsc)
  self:_RefreshWishList()
end

-- Original source @WishPopView.lua, lines 55-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:_OnClickedSortByNumBtn]
WishPopView.OnClickedSortByNumBtn = function(self)
  if self._wtSortByNumWB.Type == 0 then
    self._wtSortByTimeWB:Set_Type(0)
  end
  self._wtSortByNumWB:Set_Type(self._wtSortByNumWB.Type == 1 and 2 or 1)
  Module.Inventory.Field:SetWishSortIndex(self._wtSortByNumWB.Type == 1 and Module.Inventory.Config.EWishSortType.NumAsc or Module.Inventory.Config.EWishSortType.NumDesc)
  self:_RefreshWishList()
end

-- Original source @WishPopView.lua, lines 64-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:_RefreshWishList]
WishPopView.RefreshWishList = function(self, bFresh)
  self._wishList = Module.Inventory:GetWishList(Module.Inventory.Field:GetWishSortIndex())
  if bFresh then
    self._wtWishListNumTxt:SetText(#self._wishList .. "/" .. 50)
  end
  self._wtWishListScrollGridBox:RefreshAllItems()
  if #self._wishList == 0 then
    self._wtNothingWB:Visible()
  else
    self._wtNothingWB:Collapsed()
  end
end

-- Original source @WishPopView.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:_OnGetWishListCount]
WishPopView.OnGetWishListCount = function(self)
  return #self._wishList
end

-- Original source @WishPopView.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:_OnProcessItemWidget]
WishPopView.OnProcessItemWidget = function(self, index, widget)
  widget:RefreshView(self._wishList[index + 1], self._wtShowTipsWindowsParent)
end

-- Original source @WishPopView.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:_CloseSelf]
WishPopView.CloseSelf = function(self)
  local isExistTipsUI = Module.ItemDetail:IsExistTipsUI()
  if not isExistTipsUI then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @WishPopView.lua, lines 93-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:OnNavBack]
WishPopView.OnNavBack = function(self)
  self:_CloseSelf()
  return true
end

-- Original source @WishPopView.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:OnClose]
WishPopView.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @WishPopView.lua, lines 102-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView][string:_SetSelfVisible]
WishPopView.SetSelfVisible = function(self, openCollectionWeaponSkinDetailPage, eType)
  if openCollectionWeaponSkinDetailPage then
    self:Hide(true)
  else
    self:Show(false)
  end
end

return WishPopView
