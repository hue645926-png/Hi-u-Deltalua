-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopUnlockedBtnMask
-- Debug sources: @ShopUnlockedBtnMask.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopUnlockedBtnMask = {}

-- Original source @ShopUnlockedBtnMask.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopUnlockedBtnMask][string:Ctor]
ShopUnlockedBtnMask.Ctor = function(self)
  self._wtCanvasBtnMask = self:Wnd("wtCanvasBtnMask", UIWidgetBase)
  self._wtCanvasPansic = self:Wnd("wtCanvasPansic", UIWidgetBase)
  self._wtHbSeasonLock = self:Wnd("wtDFHbSeasonlock", UIWidgetBase)
  self._wtTbSeasonLockTxt = self:Wnd("DFRichTextBlock_lock", UITextBlock)
end

-- Original source @ShopUnlockedBtnMask.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopUnlockedBtnMask][string:OnInitExtraData]
ShopUnlockedBtnMask.OnInitExtraData = function(self, detailMaskType)
  self:SetDetailMaskType(detailMaskType)
end

-- Original source @ShopUnlockedBtnMask.lua, lines 21-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopUnlockedBtnMask][string:SetDetailMaskType]
ShopUnlockedBtnMask.SetDetailMaskType = function(self, detailMaskType)
  local EShopDetailMaskType = Module.Shop.Config.EShopDetailMaskType
  if detailMaskType == EShopDetailMaskType.Pansic then
    self._wtCanvasBtnMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtCanvasPansic:SetVisibility(ESlateVisibility.HitTestInvisible)
    self._wtHbSeasonLock:SetVisibility(ESlateVisibility.Collapsed)
  elseif detailMaskType == EShopDetailMaskType.SeasonLock or detailMaskType == EShopDetailMaskType.DeviceLock then
    self._wtCanvasBtnMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtCanvasPansic:SetVisibility(ESlateVisibility.Collapsed)
    self._wtHbSeasonLock:SetVisibility(ESlateVisibility.HitTestInvisible)
    local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
    self._wtTbSeasonLockTxt:SetText(shopItem:GetUnlockLvText(true))
  elseif detailMaskType == EShopDetailMaskType.Limit then
    self._wtCanvasBtnMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtCanvasPansic:SetVisibility(ESlateVisibility.Collapsed)
    self._wtHbSeasonLock:SetVisibility(ESlateVisibility.HitTestInvisible)
    local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
    self._wtTbSeasonLockTxt:SetText(shopItem:TryGetLimitTimeStr())
  else
    self._wtCanvasBtnMask:SetVisibility(ESlateVisibility.Collapsed)
    self._wtCanvasPansic:SetVisibility(ESlateVisibility.Collapsed)
    self._wtHbSeasonLock:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return ShopUnlockedBtnMask
