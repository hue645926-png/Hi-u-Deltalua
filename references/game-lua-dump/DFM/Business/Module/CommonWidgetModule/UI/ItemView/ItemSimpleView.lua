-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView
-- Debug sources: @ItemSimpleView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemSimpleView = {}

-- Original source @ItemSimpleView.lua, lines 15-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:Ctor]
ItemSimpleView.Ctor = function(self)
  self._detailSource = nil
  self._wtRootSizeBox = self:Wnd("wtRootSizeBox", UIWidgetBase)
  self._wtItemIcon = self:Wnd("_wtIcon", UIWidgetBase):Wnd("ItemIcon", UIImage)
  self._wtQualityTag = self:Wnd("_wtQualityRectangle", UIWidgetBase):Wnd("LeftBottomAngle", UIImage)
  self._wtTbBottom = self:Wnd("_wtNumbTb", UITextBlock)
  self._wtISelectedBorder = self:Wnd("_wtISelectedBorder", UIWidgetBase)
  self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailPanelClosed, self._OnItemDetailPanelClosed, self)
  self:AddLuaEvent(ItemSimpleView.evtSimpleItemClicked, self._OnSimpleItemClicked, self)
  self:_SetSelected(false)
end

-- Original source @ItemSimpleView.lua, lines 35-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:OnInitExtraData]
ItemSimpleView.OnInitExtraData = function(self, info, detailSource)
  if info == nil then
    logerror(" ItemSimpleView OnInitExtraData : info is nil")
    return
  end
  self._info = info
  self._detailSource = detailSource
  if self._info.itemId then
    if self._info.itemBottomText then
      self._wtTbBottom:SetText(self._info.itemBottomText)
    else
      self._wtTbBottom:SetText("")
    end
    if self._info.itemBottomTextColor then
      self._wtTbBottom:SetColorAndOpacity(self._info.itemBottomTextColor)
    end
    local tmpItem = ItemBase:NewIns(self._info.itemId, 1, 0)
    RuntimeIconTool.SetItemIcon(tmpItem, self._wtItemIcon)
    local itemConfig = ItemConfigTool.GetItemConfigById(self._info.itemId)
    if itemConfig then
      ItemBaseTool.SetQualityColor(self._wtQualityTag, itemConfig)
    end
  else
    self._wtTbBottom:SetText("INFO_NOT_FOUND")
  end
end

-- Original source @ItemSimpleView.lua, lines 62-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:OnHide]
ItemSimpleView.OnHide = function(self)
end

-- Original source @ItemSimpleView.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:GetItemInfo]
ItemSimpleView.GetItemInfo = function(self)
  return self._info
end

-- Original source @ItemSimpleView.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:ForceSetSize]
ItemSimpleView.ForceSetSize = function(self, width, height)
  self._wtRootSizeBox:SetWidthOverride(width)
  self._wtRootSizeBox:SetHeightOverride(height)
end

-- Original source @ItemSimpleView.lua, lines 77-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:_OnItemDetailPanelClosed]
ItemSimpleView.OnItemDetailPanelClosed = function(self)
  self:_SetSelected(true)
  ItemSimpleView.evtSimpleItemClicked:Invoke(self)
end

-- Original source @ItemSimpleView.lua, lines 83-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:_OnSimpleItemClicked]
ItemSimpleView.OnSimpleItemClicked = function(self, itemIns)
  if itemIns == self then
    if self._bSelected then
      self:_SetSelected(false)
    else
      local item = ItemBase:New(self._info.itemId, 1)
      local parentPanel = Module.ItemDetail:GetItemDetailPanelUIInsByLevel(Module.ItemDetail.Config.ETipsLayerLevel.Main)
      if self._detailSource then
        LogAnalysisTool.SetCurHaveItemDetailUI(self._detailSource)
      end
      if parentPanel ~= nil and parentPanel.GetWidget then
        local newPanelHandle = Module.ItemDetail:OpenItemDetailPanel(item, parentPanel:GetWidget(), false, false, nil, nil, nil, Module.ItemDetail.Config.ETipsLayerLevel.Second)
      else
        Module.ItemDetail:OpenItemDetailPanel(item, self)
      end
      self:_SetSelected(true)
    end
  else
    self:_SetSelected(false)
  end
end

-- Original source @ItemSimpleView.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:OnClicked]
ItemSimpleView.OnClicked = function(self)
  ItemSimpleView.evtSimpleItemClicked:Invoke(self)
end

-- Original source @ItemSimpleView.lua, lines 113-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:AddCustomHandler]
ItemSimpleView.AddCustomHandler = function(self, callback, caller)
  self:RemoveLuaEvent(ItemSimpleView.evtSimpleItemClicked)
  self:RemoveLuaEvent(Module.ItemDetail.Config.evtItemDetailPanelClosed)
  self:AddLuaEvent(ItemSimpleView.evtSimpleItemClicked, callback, caller)
end

-- Original source @ItemSimpleView.lua, lines 119-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:RemoveCustomHandler]
ItemSimpleView.RemoveCustomHandler = function(self)
  self:RemoveLuaEvent(ItemSimpleView.evtSimpleItemClicked)
  self:AddLuaEvent(ItemSimpleView.evtSimpleItemClicked, self._OnSimpleItemClicked, self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailPanelClosed, self._OnItemDetailPanelClosed, self)
end

-- Original source @ItemSimpleView.lua, lines 127-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:_SetSelected]
ItemSimpleView.SetSelected = function(self, bSelected)
  self._bSelected = bSelected
  if self._bSelected then
    self._wtISelectedBorder:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtISelectedBorder:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemSimpleView.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemSimpleView][string:GetIsSelected]
ItemSimpleView.GetIsSelected = function(self)
  return self._bSelected
end

return ItemSimpleView
