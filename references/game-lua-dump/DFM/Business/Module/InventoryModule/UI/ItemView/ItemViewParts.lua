-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts
-- Debug sources: @ItemViewParts.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemViewParts = {}

-- Original source @ItemViewParts.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts][string:SetInfo].<upvalue:log>
ItemViewParts.SetInfo = function(...)
  print("", "[ItemViewParts]", ...)
end

-- Original source @ItemViewParts.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts][string:OnInitExtraData]
ItemViewParts.OnInitExtraData = function(self, info)
  log("ItemViewParts:OnInitExtraData")
  self:SetTitleHidden()
  self:SetInfo(info)
  self:SetCppValue("bHandleClick", true)
end

-- Original source @ItemViewParts.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts][string:Ctor]
ItemViewParts.Ctor = function(self)
  self:InitWidget()
  Module.CommonBar:RegStackUITopBarTitle(self, NSLOCTEXT("InventoryModule", "Lua_ItemViewParts", "物品详情"))
end

-- Original source @ItemViewParts.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts][string:SetPriceHidden]
ItemViewParts.SetPriceHidden = function(self)
  self._wtItemView:SetItemPriceRootHidden()
end

-- Original source @ItemViewParts.lua, lines 36-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts][string:InitWidget]
ItemViewParts.InitWidget = function(self)
  self._wtTitleNameTB = self:Wnd("TitleNameTB", UITextBlock)
  self._wtTitleNameSB = self:Wnd("TitleNameSB", UIWidgetBase)
  self._wtItemView = self:Wnd("ItemView", ItemView)
  self._wtItemView:SetCppValue("bHandleClick", false)
end

-- Original source @ItemViewParts.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts][string:SetTitleHidden]
ItemViewParts.SetTitleHidden = function(self)
  self._wtTitleNameSB:Collapsed()
end

-- Original source @ItemViewParts.lua, lines 48-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts][string:OnWeaponBtnClick]
ItemViewParts.OnWeaponBtnClick = function(self)
end

-- Original source @ItemViewParts.lua, lines 54-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemView.ItemViewParts][string:SetInfo]
ItemViewParts.SetInfo__L54_69 = function(self, info)
  local id = info.id
  local num = info.num
  log("ItemViewParts:SetInfo", id, num)
  local propData = info.propData
  self._item = ItemBase:New(id, num)
  self._item.rawPropInfo = propData
  self._wtTitleNameTB:SetText(self._item.name)
  self._wtItemView:InitItem(self._item)
  local defaultFeature = self._item:GetFeature(EFeatureType.Default)
  if not defaultFeature or not defaultFeature:IsToken() then
    self:SetPriceHidden()
  end
  self._wtItemView:SetVisibility(ESlateVisibility.HitTestSelfOnly)
  self._wtItemView:SetSize(200, 200)
end

return ItemViewParts
