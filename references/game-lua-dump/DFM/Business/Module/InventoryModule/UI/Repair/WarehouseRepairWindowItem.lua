-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem
-- Debug sources: @WarehouseRepairWindowItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseRepairWindowItem = {}

-- Original source @WarehouseRepairWindowItem.lua, lines 20-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:Ctor]
WarehouseRepairWindowItem.Ctor = function(self)
  self._wtRepairPrice = self:Wnd("wCurrencyText", UITextBlock)
  self._wtCurDurable = self:Wnd("wtCurDurable", UITextBlock)
  self._wtRepairDurable = self:Wnd("wtRepairDurable", UITextBlock)
  self._wtReduction = self:Wnd("wtReduction", UITextBlock)
  self._wtSelectComp = self:Wnd("wtSelectComp", UIWidgetBase)
  self._wtItemBtn = self:Wnd("DFButton_0", DFCommonButtonOnly)
  self._wtItemBtn:Event("OnClicked", self.OnPanelSelected, self)
  self._wtCutdownPanel = self:Wnd("wtCutdownPanel", UIWidgetBase)
  self._wtCutdownTxt = self:Wnd("wtCutdownTxt", UITextBlock)
  self._lockTxt = self:Wnd("DFTextBlock_149", UIWidgetBase)
  local repairConfig = Facade.TableManager:GetTable("ArmorRepairConfig")
  local table
  for _, config in pairs(repairConfig) do
    table = config
  end
  WarehouseRepairWindowItem.MapRepairCost = {
    [1] = table.LowRepairCost,
    [2] = table.MidRepairCost,
    [3] = table.HighRepairCost
  }
  WarehouseRepairWindowItem.MapRepairReduce = {
    [1] = table.LowRepairReduce,
    [2] = table.MidRepairReduce,
    [3] = table.HighRepairReduce
  }
  self.isLock = false
end

-- Original source @WarehouseRepairWindowItem.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:OnOpen]
WarehouseRepairWindowItem.OnOpen = function(self)
end

-- Original source @WarehouseRepairWindowItem.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:OnShowBegin]
WarehouseRepairWindowItem.OnShowBegin = function(self)
  self:_SetSelectState(false)
end

-- Original source @WarehouseRepairWindowItem.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:OnShow]
WarehouseRepairWindowItem.OnShow = function(self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtChangeSeletItem, self.SelectStateChange, self)
end

-- Original source @WarehouseRepairWindowItem.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:OnClose]
WarehouseRepairWindowItem.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @WarehouseRepairWindowItem.lua, lines 84-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:InitWindowItem]
WarehouseRepairWindowItem.InitWindowItem = function(self, item, type)
  self.item = item
  self.repairType = type
  self:_SetItemDurability(item)
  self:_SetRepairPrice(item)
  if self.repairType == Module.Inventory.Config.ERepairLevel.AdvancedRepair then
    local rightsInfo = Server.CollectionServer:GetRightsInfoByType(CollectionRightsType.Rights_HighRepair)
    self.isLock = not rightsInfo and true or false
  elseif self.repairType == Module.Inventory.Config.ERepairLevel.MiddleRepair then
    self.isLock = not Server.InventoryServer._bUnlockIntermediateRepair
  else
    self.isLock = false
  end
  self:SetType(self.isLock)
  if self.repairType == Module.Inventory.Config.ERepairLevel.MiddleRepair and self.isLock then
    self._lockTxt:SetText(Module.Inventory.Config.Loc.RangeUnlockedTxt)
  end
  if self.repairType == Module.Inventory.Config.ERepairLevel.PrimaryRepair then
    self:OnPanelSelected()
  elseif self.repairType == Module.Inventory.Config.ERepairLevel.MiddleRepair and not self.isLock then
    self:OnPanelSelected()
  elseif self.repairType == Module.Inventory.Config.ERepairLevel.AdvancedRepair then
    self:SetAdvanceRepairPanel()
  end
end

-- Original source @WarehouseRepairWindowItem.lua, lines 123-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:SelectStateChange]
WarehouseRepairWindowItem.SelectStateChange = function(self, repairType)
  local bSelect = repairType == self.repairType
  self:_SetSelectState(bSelect)
end

-- Original source @WarehouseRepairWindowItem.lua, lines 134-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:_SetSelectState]
WarehouseRepairWindowItem.SetSelectState = function(self, bSelect)
  if bSelect then
    self._wtSelectComp:SelfHitTestInvisible()
  else
    self._wtSelectComp:Collapsed()
  end
end

-- Original source @WarehouseRepairWindowItem.lua, lines 142-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:_SetItemDurability]
WarehouseRepairWindowItem.SetItemDurability = function(self, item)
  local equipFeature = item and item:GetFeature(EFeatureType.Equipment)
  if not equipFeature then
    return
  end
  self._wtCurDurable:SetText(StringUtil.Key2StrFormat(Module.Inventory.Config.Loc.NumFormat, {
    curNum = math.floor(equipFeature.curDurability),
    maxNum = equipFeature.maxDurability
  }))
  local bUseNewLogic = UArmorUtilBlueprintLibrary:ShouldUseNewArmorRepairLogic(equipFeature._itemSubType, item.id)
  if bUseNewLogic then
    self:_SetItemDurability_New(item)
  else
    self:_SetItemDurability_Old(item)
  end
end

-- Original source @WarehouseRepairWindowItem.lua, lines 160-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:_SetItemDurability_Old]
WarehouseRepairWindowItem.SetItemDurability_Old = function(self, item)
  local equipFeature = item and item:GetFeature(EFeatureType.Equipment)
  self._reduce = self:_CalcDurabilityReduction(equipFeature)
  self.maxDurabilityAfter = math.floor(equipFeature.maxDurability - self._reduce)
  if self.maxDurabilityAfter <= 0 then
    self.maxDurabilityAfter = 1
  end
  local limitLoss = equipFeature.maxDurability - self.maxDurabilityAfter
  local locText = StringUtil.Key2StrFormat(Module.Inventory.Config.Loc.NumFormat, {
    curNum = self.maxDurabilityAfter,
    maxNum = self.maxDurabilityAfter
  })
  self._wtRepairDurable:SetText(locText)
  self._wtReduction:SetText(string.format(Module.Inventory.Config.Loc.ReductionHint, limitLoss))
end

-- Original source @WarehouseRepairWindowItem.lua, lines 174-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:_SetItemDurability_New]
WarehouseRepairWindowItem.SetItemDurability_New = function(self, item)
  local equipFeature = item and item:GetFeature(EFeatureType.Equipment)
  if not equipFeature then
    return
  end
  local simpleArmorInfoForRepair = FSimpleArmorInfoForRepair()
  simpleArmorInfoForRepair.ItemId = item.id
  simpleArmorInfoForRepair.EquipmentType = equipFeature._itemSubType
  simpleArmorInfoForRepair.Durability = equipFeature.curDurability
  simpleArmorInfoForRepair.MaxDurability = equipFeature.maxDurability
  local RepairDurability = equipFeature.maxDurability - equipFeature.curDurability
  local repairResult = UArmorUtilBlueprintLibrary.CalArmorRepairResultWithRepairDurability(simpleArmorInfoForRepair, RepairDurability)
  local maxDurabilityAfter = repairResult.NewArmorMaxDurability
  local reduce = (equipFeature.maxDurability - maxDurabilityAfter) * WarehouseRepairWindowItem.MapRepairReduce[self.repairType]
  self.maxDurabilityAfter = math.floor(equipFeature.maxDurability - reduce)
  self._reduce = equipFeature.maxDurability - self.maxDurabilityAfter
  local locText = StringUtil.Key2StrFormat(Module.Inventory.Config.Loc.NumFormat, {
    curNum = self.maxDurabilityAfter,
    maxNum = self.maxDurabilityAfter
  })
  self._wtRepairDurable:SetText(locText)
  self._wtReduction:SetText(string.format(Module.Inventory.Config.Loc.ReductionHint, self._reduce))
end

-- Original source @WarehouseRepairWindowItem.lua, lines 203-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:_SetRepairPrice]
WarehouseRepairWindowItem.SetRepairPrice = function(self, item)
  local equipFeature = item and item:GetFeature(EFeatureType.Equipment)
  local cost
  if equipFeature.maxDurability - equipFeature.curDurability <= self._reduce then
    cost = equipFeature.baseRepairPrice
  else
    cost = (equipFeature.baseRepairPrice + (self.maxDurabilityAfter - equipFeature.curDurability) * equipFeature.repairPricePer) * WarehouseRepairWindowItem.MapRepairCost[self.repairType]
  end
  self.repairCost = math.ceil(cost)
  cost = MathUtil.GetNumberFormatStr(self.repairCost)
  local costCurrencyType = ItemOperaTool.CheckRunSolChallengeMode() and "<dfmrichtext type=\"img\" width=\"44\" height=\"44\" align=\"0\" id=\"RichImage_SOLChallengeIcon\"/>  %s" or "<dfmrichtext type=\"img\" width=\"44\" height=\"44\" align=\"0\" id=\"allBankNote\"/>  %s"
  self._wtRepairPrice:SetText(string.format(costCurrencyType, cost))
end

-- Original source @WarehouseRepairWindowItem.lua, lines 223-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:_CalcDurabilityReduction]
WarehouseRepairWindowItem.CalcDurabilityReduction = function(self, itemFeature)
  local curDurability, curMaxDurability = itemFeature:GetDurabilityValue()
  local maxDurability, durabilityReduction = self:_FindEquipmentMaxDurability(itemFeature)
  durabilityReduction = tonumber(string.format("%.5f", durabilityReduction))
  local attritionRate = (math.log(curMaxDurability / maxDurability, 0.1) + durabilityReduction) * WarehouseRepairWindowItem.MapRepairReduce[self.repairType]
  local DurabilityLossValue = attritionRate * (curMaxDurability - curDurability)
  return DurabilityLossValue
end

-- Original source @WarehouseRepairWindowItem.lua, lines 236-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:_FindEquipmentMaxDurability]
WarehouseRepairWindowItem.FindEquipmentMaxDurability = function(self, itemFeature)
  if itemFeature:IsHelmet() then
    local helmetArmorInfo = ItemConfigTool.GetHelmetArmorFunctionById(self.item.id)
    if helmetArmorInfo then
      return helmetArmorInfo.MaxDurability, helmetArmorInfo.DurabilityReductionRepairInGame
    end
  elseif itemFeature:IsBreastPlate() then
    local bodyArmorInfo = ItemConfigTool.GetBodyArmorFunctionById(self.item.id)
    if bodyArmorInfo then
      return bodyArmorInfo.MaxDurability, bodyArmorInfo.DurabilityReductionRepairInGame
    end
  end
end

-- Original source @WarehouseRepairWindowItem.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:_RepairTypeIsUnLock]
WarehouseRepairWindowItem.RepairTypeIsUnLock = function(self, repairType)
  return Server.InventoryServer:CheckIsUnlockAdvancedRepair()
end

-- Original source @WarehouseRepairWindowItem.lua, lines 257-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:OnPanelSelected]
WarehouseRepairWindowItem.OnPanelSelected = function(self)
  Module.Inventory.Config.Events.evtChangeSeletItem:Invoke(self.repairType, self.repairCost, self.isLock)
end

-- Original source @WarehouseRepairWindowItem.lua, lines 262-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindowItem][string:SetAdvanceRepairPanel]
WarehouseRepairWindowItem.SetAdvanceRepairPanel = function(self)
  if self.isLock then
    return
  end
  self._wtCutdownPanel:SelfHitTestInvisible()
  local rightinfo = Server.CollectionServer:GetRightsInfoByType(CollectionRightsType.Rights_HighRepair)
  self._wtCutdownTxt:SetText(CommonWidgetLogic.GetRemainTime(rightinfo.expireTime))
end

return WarehouseRepairWindowItem
