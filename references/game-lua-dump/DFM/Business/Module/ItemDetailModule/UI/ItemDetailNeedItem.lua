-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailNeedItem
-- Debug sources: @ItemDetailNeedItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailNeedItem = {}

-- Original source @ItemDetailNeedItem.lua, lines 11-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailNeedItem][string:Ctor]
ItemDetailNeedItem.Ctor = function(self)
  self._wtSizeBox = self:Wnd("SizeBox_0", UISizeBox)
  self._wtQualityBp = self:Wnd("wQualityBp", UIWidgetBase)
  self._wtDefaultIcon = self:Wnd("wDefaultIcon", UIImage)
  self:Wnd("wItemIcon", UIImage):Collapsed()
end

-- Original source @ItemDetailNeedItem.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailNeedItem][string:OnInitExtraData]
ItemDetailNeedItem.OnInitExtraData = function(self, data)
  self._item = ItemBase:New(data.itemId, data.num)
end

-- Original source @ItemDetailNeedItem.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailNeedItem][string:OnOpen]
ItemDetailNeedItem.OnOpen = function(self)
  self._wtQualityBp:SetCppValue("BpType", self._item.quality - 1)
  self._wtQualityBp:BP_SetType()
  local itemAsset = ItemConfigTool.GetItemAssetById(self._item.id)
  if itemAsset then
    self._wtDefaultIcon:AsyncSetImagePath(itemAsset.ItemIconPath)
  end
end

-- Original source @ItemDetailNeedItem.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailNeedItem][string:OnClose]
ItemDetailNeedItem.OnClose = function(self)
  loginfo("ItemDetailNeedItem:OnClose")
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailNeedItem.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailNeedItem][string:SetSizeBox]
ItemDetailNeedItem.SetSizeBox = function(self, x, y)
  self._wtSizeBox:SetWidthOverride(x)
  self._wtSizeBox:SetHeightOverride(y)
end

return ItemDetailNeedItem
