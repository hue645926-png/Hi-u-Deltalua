-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmedForceItem
-- Debug sources: @ItemDetailContentArmedForceItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentArmedForceItem = {}

-- Original source @ItemDetailContentArmedForceItem.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmedForceItem][string:Ctor]
ItemDetailContentArmedForceItem.Ctor = function(self)
  self._itemInfo = nil
  self._wtItemTypeText = self:Wnd("_wtItemTypeText", UITextBlock)
  self._wtCDText = self:Wnd("_wtCDText", UITextBlock)
  self._wtCountText = self:Wnd("_wtCountText", UITextBlock)
  self._wtCDPanel = self:Wnd("_wtCDPanel", UIWidgetBase)
  self._wtCountPanel = self:Wnd("_wtCountPanel", UIWidgetBase)
end

-- Original source @ItemDetailContentArmedForceItem.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmedForceItem][string:SetItem]
ItemDetailContentArmedForceItem.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetArmedForceItemDetail()
end

-- Original source @ItemDetailContentArmedForceItem.lua, lines 32-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmedForceItem][string:_SetArmedForceItemDetail]
ItemDetailContentArmedForceItem.SetArmedForceItemDetail = function(self)
  local itemName = ""
  local bInMp = false
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local itemCfg = ItemConfigTool.GetItemArmedForceCfgNew(self._itemInfo.id)
  if armedForceMode == EArmedForceMode.MP then
    bInMp = true
    self._wtCountPanel:Setvisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtCDPanel:Setvisibility(ESlateVisibility.Collapsed)
    if itemCfg then
      self._wtCDText:SetText(itemCfg.SOLCD)
      self._wtCountText:SetText(itemCfg.SOLDefaultNum)
      itemName = itemCfg.Name
    end
  else
    self._wtCountPanel:Setvisibility(ESlateVisibility.Collapsed)
    self._wtCDPanel:Setvisibility(ESlateVisibility.SelfHitTestInvisible)
    if itemCfg then
      self._wtCDText:SetText(itemCfg.MPCD)
      self._wtCountText:SetText(itemCfg.MPDefaultNum)
      itemName = itemCfg.Name
    end
  end
  self._wtItemTypeText:SetText(itemName)
end

return ItemDetailContentArmedForceItem
