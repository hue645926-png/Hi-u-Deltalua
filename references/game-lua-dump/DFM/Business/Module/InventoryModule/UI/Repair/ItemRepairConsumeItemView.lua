-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairConsumeItemView
-- Debug sources: @ItemRepairConsumeItemView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemRepairConsumeItemView = {}

-- Original source @ItemRepairConsumeItemView.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairConsumeItemView][string:Ctor]
ItemRepairConsumeItemView.Ctor = function(self)
  self._wtItemIcon = UIImage:NewOn(self.bpItemIcon.ItemIcon)
end

-- Original source @ItemRepairConsumeItemView.lua, lines 21-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairConsumeItemView][string:InitItemById]
ItemRepairConsumeItemView.InitItemById = function(self, itemId, requireNum, matchNum)
  self._itemId = itemId
  local itemConfig = ItemConfigTool.GetItemConfigById(itemId)
  if itemConfig then
    local quality = itemConfig.Quality
    ItemConfigTool.SetQualityColorByQuality(self.bpQuality.LeftBottomAngle, quality)
  end
  local assetConfig = ItemConfigTool.GetItemAssetById(itemId)
  if assetConfig then
    RuntimeIconTool.SetStaticIcon(assetConfig.ItemIconPath, self._wtItemIcon)
  end
  local hintStr = ""
  if matchNum < requireNum then
    hintStr = string.format("<ItemView_Red>%d/%d</>", matchNum, requireNum)
  else
    hintStr = string.format("<ItemView_Default>%d/%d</>", matchNum, requireNum)
  end
  self.bpTextHint.BottomRightText:SetText(hintStr)
end

-- Original source @ItemRepairConsumeItemView.lua, lines 44-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairConsumeItemView][string:OnClicked]
ItemRepairConsumeItemView.OnClicked = function(self)
  local tmpItem = ItemBase:NewIns(self._itemId, 1, 0)
  local btnTypeList = {
    Module.ItemDetail.Config.ButtonType.GoToGet
  }
  Module.ItemDetail:OpenItemDetailPanel(tmpItem, self, false, true, btnTypeList)
  if self._fClickCallback then
    self._fClickCallback(self._clickCallbackIns, self)
  end
end

-- Original source @ItemRepairConsumeItemView.lua, lines 55-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairConsumeItemView][string:BindClickCallback]
ItemRepairConsumeItemView.BindClickCallback = function(self, callback, ins)
  self._fClickCallback = callback
  self._clickCallbackIns = ins
end

-- Original source @ItemRepairConsumeItemView.lua, lines 60-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairConsumeItemView][string:SetSelectedHighlight]
ItemRepairConsumeItemView.SetSelectedHighlight = function(self, bSelected)
  if bSelected then
    self.bpSelected:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self.bpSelected:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return ItemRepairConsumeItemView
