-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard
-- Debug sources: @EsportsReelBettingContentStreamlineCard.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsReelBettingContentStreamlineCard = {}

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:OnHide].<upvalue:log>
EsportsReelBettingContentStreamlineCard.OnHide = function(...)
  loginfo("[EsportsReelBettingContentStreamlineCard] ", ...)
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 25-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:Ctor]
EsportsReelBettingContentStreamlineCard.Ctor = function(self)
  self._wtLevelItem = self:Wnd("wtWBP_ItemDetailContent_SkinItem", ItemDetailContent_SkinItem)
  self._wtSupportAllItem = self:Wnd("wtWBP_ItemDetailContent_SkinItem_1", ItemDetailContent_SkinItem)
  self._wtSupportSelfItem = self:Wnd("wtWBP_ItemDetailContent_SkinItem_2", ItemDetailContent_SkinItem)
  self.wtLevel = self:Wnd("wtLevel", UIWidgetBase)
  self.wtSupportAll = self:Wnd("wtSupportAll", UIWidgetBase)
  self.wtSupportSelf = self:Wnd("wtSupportSelf", UIWidgetBase)
  self._initParams = nil
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:OnInitExtraData]
EsportsReelBettingContentStreamlineCard.OnInitExtraData = function(self, params)
  log("OnInitExtraData - params: ", params)
  self._initParams = params or {}
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:OnOpen]
EsportsReelBettingContentStreamlineCard.OnOpen = function(self)
  log("OnOpen")
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:OnShow]
EsportsReelBettingContentStreamlineCard.OnShow = function(self)
  log("OnShow")
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:OnShowBegin]
EsportsReelBettingContentStreamlineCard.OnShowBegin = function(self)
  log("OnShowBegin")
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:OnHide]
EsportsReelBettingContentStreamlineCard.OnHide__L67_70 = function(self)
  log("OnHide")
  self:_CloseAllTips()
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:OnClose]
EsportsReelBettingContentStreamlineCard.OnClose = function(self)
  log("OnClose")
  self:_CloseAllTips()
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 84-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:SetData]
EsportsReelBettingContentStreamlineCard.SetData = function(self, params)
  self._initParams = params or {}
  self:RefreshUI()
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 91-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:EnableLevelTips]
EsportsReelBettingContentStreamlineCard.EnableLevelTips = function(self, tipsData)
  if self._wtLevelItem and self._wtLevelItem.EnableTips then
    self._wtLevelItem:EnableTips(tipsData)
  end
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 97-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:EnableSupportAllTips]
EsportsReelBettingContentStreamlineCard.EnableSupportAllTips = function(self, tipsData)
  if self._wtSupportAllItem and self._wtSupportAllItem.EnableTips then
    self._wtSupportAllItem:EnableTips(tipsData)
  end
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:EnableSupportSelfTips]
EsportsReelBettingContentStreamlineCard.EnableSupportSelfTips = function(self, tipsData)
  if self._wtSupportSelfItem and self._wtSupportSelfItem.EnableTips then
    self._wtSupportSelfItem:EnableTips(tipsData)
  end
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 113-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:RefreshUI]
EsportsReelBettingContentStreamlineCard.RefreshUI = function(self)
  local params = self._initParams or {}
  self:_SetItemVisible(self.wtLevel, params.bShowLevel)
  self:_SetItemVisible(self.wtSupportAll, params.bShowSupportAll)
  self:_SetItemVisible(self.wtSupportSelf, params.bShowSupportSelf)
  self:EnableLevelTips(params.levelTipsData)
  self:EnableSupportAllTips(params.supportAllTipsData)
  self:EnableSupportSelfTips(params.supportSelfTipsData)
  self:SetItemText(self._wtLevelItem, "Lv" .. tostring(params.level))
  self:SetItemText(self._wtSupportAllItem, tostring(params.supportAll))
  self:SetItemText(self._wtSupportSelfItem, tostring(params.supportSelf))
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 131-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:_SetItemVisible]
EsportsReelBettingContentStreamlineCard.SetItemVisible = function(self, itemWidget, bShow)
  if not itemWidget then
    return
  end
  if bShow == false then
    if itemWidget.Collapsed then
      itemWidget:Collapsed()
    end
  elseif itemWidget.SelfHitTestInvisible then
    itemWidget:SelfHitTestInvisible()
  end
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 140-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:_CloseAllTips]
EsportsReelBettingContentStreamlineCard.CloseAllTips = function(self)
  for _, itemWidget in ipairs({
    self._wtLevelItem,
    self._wtSupportAllItem,
    self._wtSupportSelfItem
  }) do
    if itemWidget and itemWidget.CloseTips then
      itemWidget:CloseTips()
    end
  end
end

-- Original source @EsportsReelBettingContentStreamlineCard.lua, lines 148-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.EsportsModule.UI.Sub.EsportsReelBettingContentStreamlineCard][string:SetItemText]
EsportsReelBettingContentStreamlineCard.SetItemText = function(self, itemWidget, text)
  local wtIDText = itemWidget:Wnd("wRicochetText_3", UITextBlock)
  if wtIDText then
    wtIDText:SetText(text)
  end
end

return EsportsReelBettingContentStreamlineCard
