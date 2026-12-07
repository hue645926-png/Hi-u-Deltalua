-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeRewardItem
-- Debug sources: @ShopPrestigeRewardItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopPrestigeRewardItem = {}

-- Original source @ShopPrestigeRewardItem.lua, lines 15-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeRewardItem][string:Ctor]
ShopPrestigeRewardItem.Ctor = function(self)
  self._wtCommonItem = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._fOnClicked = nil
end

-- Original source @ShopPrestigeRewardItem.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeRewardItem][string:SetInfo]
ShopPrestigeRewardItem.SetInfo = function(self, item)
  self.item = item
  self._wtCommonItem:SelfHitTestInvisible()
  self._wtCommonItem:InitItem(item)
  self._wtCommonItem:EnableComponent(EComp.BottomLeftIconText, false)
end

-- Original source @ShopPrestigeRewardItem.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeRewardItem][string:BindClickCallback]
ShopPrestigeRewardItem.BindClickCallback = function(self, fOnClicked)
  if fOnClicked then
    self._fOnClicked = fOnClicked
  end
end

-- Original source @ShopPrestigeRewardItem.lua, lines 33-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeRewardItem][string:OnClicked]
ShopPrestigeRewardItem.OnClicked = function(self)
  if self._fOnClicked then
    self._fOnClicked()
  end
end

-- Original source @ShopPrestigeRewardItem.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeRewardItem][string:SetSelected]
ShopPrestigeRewardItem.SetSelected = function(self, bSelected)
  if bSelected then
    local selectedComp = self._wtCommonItem:FindOrAdd(EComp.ItemSelected, UIName2ID.IVItemSelectedComponent, EIVSlotPos.BgLayer)
  end
  self._wtCommonItem:EnableComponent(EComp.ItemSelected, bSelected)
end

return ShopPrestigeRewardItem
