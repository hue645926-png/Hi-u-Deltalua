-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Wish.WishItem
-- Debug sources: @WishItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WishItem = {}

-- Original source @WishItem.lua, lines 11-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishItem][string:Ctor]
WishItem.Ctor = function(self)
  self._wtItemWB = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtItemWB:_SetSelected(false)
  self._wtItemNameTxt = self:Wnd("wtItemName", UITextBlock)
  self._wtNeedNumTxt = self:Wnd("wtNeedNum", UITextBlock)
  self._wtRemoveBtn = self:Wnd("wtRemoveButton", UIWidgetBase):Wnd("wLabelMarkCheckBox", UICheckBox)
  self._wtRemoveBtn:SetIsChecked(true)
  self._wtRemoveBtn:SetCallback(self._OnClickedRemoveBtn, self)
  self._wtSourceBtn = self:Wnd("WBP_CommonIconCheckBox_2", DFCommonCheckButtonOnly)
  self._wtSourceBtn:Event("OnCheckedBoxStateChangedNative", self._OnCheckedBoxStateChangedNative, self)
end

-- Original source @WishItem.lua, lines 27-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishItem][string:RefreshView]
WishItem.RefreshView = function(self, info, parent)
  self._parent = parent
  self._item = ItemBase:New(info.prop.id)
  self._wtItemWB:InitItem(self._item)
  self._wtItemNameTxt:SetText(self._item.name)
  self._wtNeedNumTxt:SetText(info.mark_num == -1 and Module.Inventory.Config.Loc.WishListUnlimited or info.mark_num)

  local function fOnClicked()
    self._wtItemWB:_SetSelected(true)
    
    local function fPanelLoadCallback(widget)
      widget:UpdateDetailViewPosition(self._parent, nil, false, Module.ItemDetail.Config.ENewTipsAlignDirect.Right)
    end
    
    local function fCloseCallback()
      self._wtItemWB:_SetSelected(false)
    end
    
    Module.ItemDetail:OpenItemDetailPanel(self._item, self._parent, nil, nil, nil, nil, fPanelLoadCallback, nil, nil, fCloseCallback)
  end

  self._wtItemWB:BindCustomOnClicked(fOnClicked)
  self._allSourceInfo = {}
  self._allUsePlaceInfo = {}
  self._sourceDataList = {}
  ItemDetailLogic.InitSource(self._item, self._allSourceInfo)
  ItemDetailLogic.InitUsePlace(self._item, self._allUsePlaceInfo)
  for _, sourceInfo in ipairs(self._allSourceInfo) do
    if #sourceInfo.dataList ~= 0 then
      for _, datalist in pairs(sourceInfo.dataList) do
        table.insert(self._sourceDataList, datalist)
      end
    end
  end
  self._wtSourceBtn:SetIsEnabled(#self._sourceDataList ~= 0)
end

-- Original source @WishItem.lua, lines 65-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishItem][string:_OnClickedRemoveBtn]
WishItem.OnClickedRemoveBtn = function(self)
  if not self._wtRemoveBtn:GetIsChecked() then
    self._wtRemoveBtn:SetIsChecked(true)
    Server.InventoryServer:ToggleItemMarkStatus(self._item.id)
  end
end

-- Original source @WishItem.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishItem][string:_OnCheckedBoxStateChangedNative]
WishItem.OnCheckedBoxStateChangedNative = function(self)
  Module.CommonTips:ShowDescriptionWindow(self._wtSourceBtn, Module.ItemDetail.Config.Loc.titleSource, nil, self._sourceDataList, self._parent)
end

return WishItem
