-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell
-- Debug sources: @WarehouseListCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseListCell = {}

-- Original source @WarehouseListCell.lua, lines 50-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:Ctor]
WarehouseListCell.Ctor = function(self)
  self._curWeaponParts = {}
  self._bSelected = false
  self._wtRootSizeBox = self:Wnd("wtRootSizeBox", UIWidgetBase)
  self._wtItemIconBp = self:Wnd("wtItemIconBp", UIWidgetBase)
  self._wtItemIcon = self._wtItemIconBp:Wnd("ItemIcon", UIImage)
  self._wtLockIcon = self:Wnd("wtLockIcon", UIImage)
  self._wtItemName = self:Wnd("wtItemName", UITextBlock)
  self._wtQuality = self:Wnd("wtQuality", ItemViewQualitySubView)
  self._wtWeapon = self:Wnd("wtWeapon", UIWidgetBase)
  self._wtPart = self:Wnd("wtPart", UIWidgetBase)
  self._wtEquipment = self:Wnd("wtEquipment", UIWidgetBase)
  self._wtKey = self:Wnd("wtKey", UIWidgetBase)
  self._wtConsumable = self:Wnd("wtConsumable", UIWidgetBase)
  self._partsList = UIUtil.WndScrollGridBox(self, "wtPartsScrollBox_1", self._OnGetPartsCount, self._OnProcessPartWidget)
  self._buffsList = UIUtil.WndScrollGridBox(self, "wtBuffsScrollBox_1", self._OnGetBuffsCount, self._OnProcessBuffWidget)
  self._wtSpacePreview = self:Wnd("wtSpacePreview", UIWidgetBase)
  self._wtItemGridText = self:Wnd("wtItemGridText", UITextBlock)
  self._wtPartSeries = self:Wnd("wtPartSeries", UITextBlock)
  self._wtKeyMap = self:Wnd("wtKeyMap_1", UITextBlock)
  self._wtEquipTitle = self:Wnd("wtEquipTitle_1", UITextBlock)
  self._wtEquipText = self:Wnd("wtEquipText_1", UITextBlock)
  self._wtEquipIcon = self:Wnd("wtEquipIcon_1", UIImage)
  self:SetCppValue("bHandleDrag", false)
end

-- Original source @WarehouseListCell.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:OnOpen]
WarehouseListCell.OnOpen = function(self)
  local targetWidth = ItemConfig.DefaultItemViewSize * 10
  self._wtRootSizeBox:SetWidthOverride(targetWidth)
end

-- Original source @WarehouseListCell.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:OnHide]
WarehouseListCell.OnHide = function(self)
end

-- Original source @WarehouseListCell.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:OnClicked]
WarehouseListCell.OnClicked = function(self)
  InventoryConfig.Events.evtListItemClicked:Invoke(self)
  if self._fClickCallback then
    self._fClickCallback()
  end
end

-- Original source @WarehouseListCell.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:OnDoubleClicked]
WarehouseListCell.OnDoubleClicked = function(self)
  InventoryConfig.Events.evtListItemDoubleClicked:Invoke(self)
end

-- Original source @WarehouseListCell.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:OnDragDetected]
WarehouseListCell.OnDragDetected = function(self, inGeometry, inDragDropEvent, operation)
end

-- Original source @WarehouseListCell.lua, lines 128-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:InitItem]
WarehouseListCell.InitItem = function(self, item)
  self.item = item
  RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
  if self.item.num > 1 then
    self._wtItemName:SetText(item.name .. "x" .. tostring(self.item.num))
  else
    self._wtItemName:SetText(item.name)
  end
  local itemPrice = self.item:GetTotalSellPrice()
  self._wtQuality:RefreshByItem(item)
  if self.item:CheckIsBind() then
    self._wtLockIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtLockIcon:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:_ResetView()
  local isEquipment = false
  local isAdapter = false
  local isKey = false
  local isWeapon = false
  local isComsumable = false
  local itemFeature = self.item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    isEquipment = itemFeature:IsPlayerEquipment()
  elseif featureType == EFeatureType.Adapter then
    isAdapter = itemFeature:IsAdapter()
  elseif featureType == EFeatureType.Key then
    isKey = true
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
  elseif featureType == EFeatureType.Health then
    isComsumable = true
  end
  self._wtWeapon:Collapsed()
  self._wtPart:Collapsed()
  self._wtEquipment:Collapsed()
  self._wtKey:Collapsed()
  self._wtConsumable:Collapsed()
  if isWeapon then
    self:_SetWeaponView()
  elseif isEquipment then
    self:_SetEquipmentView()
  elseif isAdapter then
    self:_SetAdapterView()
  elseif isKey then
    self:_SetKeyView()
  elseif isComsumable then
    self:_SetConsumableView()
  else
    self:_SetOtherView()
  end
  self:SetSelected(self._bSelected)
  self:_InitSpacePreview()
end

-- Original source @WarehouseListCell.lua, lines 194-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:SetSelected]
WarehouseListCell.SetSelected = function(self, bSelected)
  self._bSelected = bSelected
  if bSelected then
  else
  end
end

-- Original source @WarehouseListCell.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:BindCellClickDelegate]
WarehouseListCell.BindCellClickDelegate = function(self, fCallback)
  self._fClickCallback = fCallback
end

-- Original source @WarehouseListCell.lua, lines 216-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_ResetView]
WarehouseListCell.ResetView = function(self)
  self._curWeaponParts = {}
  self._curItemBuffs = {}
end

-- Original source @WarehouseListCell.lua, lines 221-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_SetWeaponView]
WarehouseListCell.SetWeaponView = function(self)
  self._wtWeapon:SelfHitTestInvisible()
  self._curWeaponParts = {}
  local partsPropInfo = self.item:TryGetComponents()

  local function fRecursiveGetPart(partInfo)
    local partId = partInfo.prop_data.id
    local subType = ItemHelperTool.GetSubTypeById(partId)
    if subType ~= ItemConfig.EAdapterItemType.RearSight then
      table.insert(self._curWeaponParts, partInfo)
    end
    if partInfo.prop_data then
      for _, subPartInfo in ipairs(partInfo.prop_data.components) do
        fRecursiveGetPart(subPartInfo)
      end
    end
  end

  for _, partInfo in ipairs(partsPropInfo) do
    fRecursiveGetPart(partInfo)
  end
  self._partsList:RefreshAllItems()
end

-- Original source @WarehouseListCell.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_OnGetPartsCount]
WarehouseListCell.OnGetPartsCount = function(self)
  return #self._curWeaponParts
end

-- Original source @WarehouseListCell.lua, lines 254-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_OnProcessPartWidget]
WarehouseListCell.OnProcessPartWidget = function(self, position, widget)
  local partInfo = self._curWeaponParts[position + 1]
  if partInfo then
    local tmpItem = ItemBase:New(partInfo.prop_data.id, 1)
    tmpItem:SetRawPropInfo(partInfo.prop_data)
    self._wtQuality:RefreshByItem(tmpItem)
    RuntimeIconTool.SetItemIcon(tmpItem, widget.wtItemIcon)
    widget.wtQuality:RefreshByItem(tmpItem)
  end
end

-- Original source @WarehouseListCell.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_SetAdapterView]
WarehouseListCell.SetAdapterView = function(self)
  self._wtPart:SelfHitTestInvisible()
end

-- Original source @WarehouseListCell.lua, lines 271-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_SetEquipmentView]
WarehouseListCell.SetEquipmentView = function(self)
  self._wtEquipment:SelfHitTestInvisible()
  local title = ""
  local txt = ""
  local targetSubIcon = ""
  local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and equipmentFeature:IsContainerItem() then
    title = InventoryConfig.Loc.WarehouseListCellCapacity
    txt = string.format("%d(%d*%d)", equipmentFeature:GetGainEquipCapacity(), equipmentFeature.gainEquipPosWidth, equipmentFeature.gainEquipPosLength)
    targetSubIcon = CONTAINER_SUB_ICON_PATH
  else
    if (equipmentFeature.maxDurability or 0) ~= 0 then
      title = InventoryConfig.Loc.WarehouseListCellDurability
      txt = string.format("%d/%d", equipmentFeature.curDurability, equipmentFeature.maxDurability)
      targetSubIcon = EQUIPMENT_SUB_ICON_PATH
    else
    end
  end
  if not string.isempty(txt) then
    self._wtEquipment:SelfHitTestInvisible()
    self._wtEquipTitle:SetText(title)
    self._wtEquipIcon:AsyncSetImagePath(targetSubIcon)
    self._wtEquipText:SetText(txt)
  else
    self._wtEquipment:Collapsed()
  end
end

-- Original source @WarehouseListCell.lua, lines 304-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_SetConsumableView]
WarehouseListCell.SetConsumableView = function(self)
  self._wtConsumable:SelfHitTestInvisible()
  local healthFeature = self.item:GetFeature(EFeatureType.Health)
  self._curItemBuffs = healthFeature.addBuffs
  self._buffsList:RefreshAllItems()
end

-- Original source @WarehouseListCell.lua, lines 312-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_OnGetBuffsCount]
WarehouseListCell.OnGetBuffsCount = function(self)
  local finalNum = 0
  for _, buffId in ipairs(self._curItemBuffs) do
    local buffEffectRow = UDFMBuffUtil.GetBuffEffectRowStruct(buffId)
    if buffEffectRow and buffEffectRow.IsDisplay then
      finalNum = finalNum + 1
    end
  end
  return finalNum
end

-- Original source @WarehouseListCell.lua, lines 324-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_OnProcessBuffWidget]
WarehouseListCell.OnProcessBuffWidget = function(self, position, widget)
  local buffId = self._curItemBuffs[position + 1]
  if buffId then
    local buffEffectRow = UDFMBuffUtil.GetBuffEffectRowStruct(buffId)
    if buffEffectRow and buffEffectRow.BuffID > 0 then
      local buffIconPath = FLuaHelper.SoftObjectPtrToString(buffEffectRow.BuffIconPath)
      UIImage.StaticAsyncSetImagePath(widget.BuffIcon, buffIconPath)
    end
  end
end

-- Original source @WarehouseListCell.lua, lines 335-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_SetKeyView]
WarehouseListCell.SetKeyView = function(self)
  self._wtKey:SelfHitTestInvisible()
  local keyInfoConfig = ArmedForceConfig.keyInfoTable
  if keyInfoConfig then
    local keyInfoData = keyInfoConfig[tostring(self.item.id)]
    if keyInfoData then
      local lockLocationText = keyInfoData.MapName .. "-" .. keyInfoData.Area
    end
  end
end

-- Original source @WarehouseListCell.lua, lines 354-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_InitSpacePreview]
WarehouseListCell.InitSpacePreview = function(self)
  local length, height = self.item:GetSizeInSlot()
  self._wtSpacePreview:ClearChildren()
  for j = 1, height do
    for i = 1, length do
      self:_CreateSpacePreviewCell(i, j)
    end
  end
  self._wtItemGridText:SetText(string.format("%dx%d", length, height))
end

-- Original source @WarehouseListCell.lua, lines 367-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseListCell][string:_CreateSpacePreviewCell]
WarehouseListCell.CreateSpacePreviewCell = function(self, i, j)
  local cellImg = UImage()
  local imgColor = ColorUtil.GetLinearColorByHex(SPACE_PREVIEW_COLOR)
  cellImg:SetColorAndOpacity(imgColor)
  cellImg:SetBrushSize(SPACE_PREVIEW_SIZE)
  self._wtSpacePreview:AddChildToGrid(cellImg, j - 1, i - 1)
  local gridSlot = UWidgetLayoutLibrary.SlotAsGridSlot(cellImg)
  if gridSlot then
    gridSlot:SetPadding(SPACE_PREVIEW_PADDING)
  end
end

return WarehouseListCell
