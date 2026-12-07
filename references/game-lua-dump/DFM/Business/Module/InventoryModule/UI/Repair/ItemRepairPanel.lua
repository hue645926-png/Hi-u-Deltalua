-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel
-- Debug sources: @ItemRepairPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemRepairPanel = {}

-- Original source @ItemRepairPanel.lua, lines 16-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:Ctor]
ItemRepairPanel.Ctor = function(self)
  local padding = FMargin()
  padding.Right = 10
  self.DEFAULT_ITEM_VIEW_PADDING = padding
  self._wtItemIcon = self:Wnd("wtItemIcon")
  self._wtCloseBtn = self:Wnd("wtCloseBtn", UIButton)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClick, self)
  self._wtRepairBtnWidget = self:Wnd("wtRepairBtn", UIWidgetBase)
  self.__wtRepairBtn = self._wtRepairBtnWidget:Wnd("Button_Common", UIButton)
  self.__wtRepairBtn:Event("OnClicked", self._OnRepairBtnClick, self)
  self._wtCloseBtn:OverLoadSound(DFMAudioRes.UIClose)
  self.__wtRepairBtn:OverLoadSound(DFMAudioRes.UIConfirm)
end

-- Original source @ItemRepairPanel.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:OnInitExtraData]
ItemRepairPanel.OnInitExtraData = function(self, item)
  self._item = item
end

-- Original source @ItemRepairPanel.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:OnShow]
ItemRepairPanel.OnShow = function(self)
  self:InitItem(self._item)
  self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailGoToGet, self._OnItemDetailGoToGet, self)
end

-- Original source @ItemRepairPanel.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:OnHide]
ItemRepairPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemRepairPanel.lua, lines 49-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:InitItem]
ItemRepairPanel.InitItem = function(self, item)
  local bSatisfyRequirement = true
  self._wtItemIcon:UpdateItem(item)
  self.wtItemName:SetText(item.name)
  local itemFeature = item:GetFeature()
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local durabilityAfterRepair = equipmentFeature and equipmentFeature:GetDurabilityAfterRepair()
  self.wtCurDurability:SetText(math.ceil(itemFeature.curDurability or 0))
  self.wtMaxDurability:SetText(itemFeature.maxDurability or 0)
  self.wtFinalCurDurability:SetText(durabilityAfterRepair)
  self.wtFinalMaxDurability:SetText(durabilityAfterRepair)
  self.wtConsumeDurability:SetText(durabilityAfterRepair - (itemFeature.maxDurability or 0))
  local repairCastCurrency = false
  local consumePropsTable = {}
  if item and item:GetFeature(EFeatureType.Equipment) then
    repairCastCurrency = item:GetFeature(EFeatureType.Equipment).repairCastCurrency
    consumePropsTable = item:GetFeature(EFeatureType.Equipment).consumeProps
  end
  local currencyClientType = MapCurrencyId2ClientType[repairCastCurrency]
  local playerMoney = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
  local cost = equipmentFeature and equipmentFeature:GetRepairCost(durabilityAfterRepair - (itemFeature.curDurability or 0))
  bSatisfyRequirement = bSatisfyRequirement and playerMoney >= cost
  self.wtCostValue:SetText(string.format("%d / %d", math.floor(cost), playerMoney))
  if playerMoney >= cost then
    self.wtCostValue:SetColorAndOpacity(COLOR_ENOUGH)
  else
    self.wtCostValue:SetColorAndOpacity(COLOR_NOT_ENOUGH)
  end
  local costImg = ECurrencyClientType2ImgPath[currencyClientType]
  UIImage.StaticAsyncSetImagePath(self.wtCostImg, costImg)
  self.wtConsumePropRoot:ClearChildren()
  for propId, requireNum in pairs(consumePropsTable) do
    local allMatches = Server.InventoryServer:GetItemsById(propId)
    local totalMatchNum = 0
    for _, item in ipairs(allMatches) do
      totalMatchNum = totalMatchNum + item.num
    end
    bSatisfyRequirement = bSatisfyRequirement and requireNum <= totalMatchNum
    consumeItemView:InitItemById(propId, requireNum, totalMatchNum)
    consumeItemView:BindClickCallback(self._OnConsumeItemViewClick, self)
    self.wtConsumePropRoot:AddChild(consumeItemView)
    local viewSlot = UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(consumeItemView)
    if viewSlot then
      viewSlot:SetPadding(self.DEFAULT_ITEM_VIEW_PADDING)
    end
  end
  self._bSatisfyRequirement = bSatisfyRequirement
  if bSatisfyRequirement then
    self._wtRepairBtnWidget:BPSetStyle(0)
  else
    self._wtRepairBtnWidget:BPSetStyle(1)
  end
end

-- Original source @ItemRepairPanel.lua, lines 115-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:_CloseInternal]
ItemRepairPanel.CloseInternal = function(self)
  self._wtItemIcon:RemoveAllLuaEvent()
  Module.Inventory.Config.Events.evtForceResetPartDisplayMaterial:Invoke()
  Facade.UIManager:CloseUI(self)
end

-- Original source @ItemRepairPanel.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:_OnCloseBtnClick]
ItemRepairPanel.OnCloseBtnClick = function(self)
  self:_CloseInternal()
end

-- Original source @ItemRepairPanel.lua, lines 127-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:_OnRepairBtnClick]
ItemRepairPanel.OnRepairBtnClick = function(self)
  if self._bSatisfyRequirement then
    Server.InventoryServer:DoRepairItem(self._item)
    self:_CloseInternal()
  else
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.RepairRequirementNotMatch)
  end
end

-- Original source @ItemRepairPanel.lua, lines 140-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.ItemRepairPanel][string:_OnConsumeItemViewClick]
ItemRepairPanel.OnConsumeItemViewClick = function(self, view)
  if self._curSelectedView then
    self._curSelectedView:SetSelectedHighlight(false)
  end
  self._curSelectedView = view
  self._curSelectedView:SetSelectedHighlight(true)
end

return ItemRepairPanel
