-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow
-- Debug sources: @InvAdapterSelectWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InvAdapterSelectWindow = {}

-- Original source @InvAdapterSelectWindow.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:Ctor]
InvAdapterSelectWindow.Ctor = function(self)
  self.evtOnClickEquipBtnEvent = LuaEvent:NewIns("InvAdapterSelectWindow.OnClickEquipBtn")
  self.evtOnClickUnEquipBtnEvent = LuaEvent:NewIns("InvAdapterSelectWindow.OnClickUnEquipBtn")
end

-- Original source @InvAdapterSelectWindow.lua, lines 29-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:_UpdateItemDetailByItem]
InvAdapterSelectWindow.UpdateItemDetailByItem = function(self, item)
  if item then
    self._wtItemDetailView:SelfHitTestInvisible()
    PartsDisplayTool.RefreshPartsDisplayObj(item)
    local inSlot = item.InSlot
    local btnTypes = {}
    if item:IsAdapterInGun() then
      local unEquipBtnType = self:_CreateCustomUnEquipBtnType(item)
      table.insert(btnTypes, unEquipBtnType)
    else
      local equipBtnType = self:_CreateCustomEquipBtnType(item)
      table.insert(btnTypes, equipBtnType)
    end
    self._wtItemDetailView:UpdateItem(item, true, btnTypes)
  else
    self._wtItemDetailView:Collapsed()
  end
end

-- Original source @InvAdapterSelectWindow.lua, lines 53-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:_CreateCustomUnEquipBtnType]
InvAdapterSelectWindow.CreateCustomUnEquipBtnType = function(self, item)
  local function fCustomUnEquip(item)
    self.evtOnClickUnEquipBtnEvent:Invoke(item)
    
    self:_CloseSelf()
  end

  local unEquipBtnType = {
    fOnClick = fCustomUnEquip,
    txt = Module.Inventory.Config.Loc.SelectionUnEquipBtnText
  }
  return unEquipBtnType
end

-- Original source @InvAdapterSelectWindow.lua, lines 67-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:_CreateCustomEquipBtnType]
InvAdapterSelectWindow.CreateCustomEquipBtnType = function(self, item)
  local function fCustomEquip(item)
    self.evtOnClickEquipBtnEvent:Invoke(item)
    
    self:_CloseSelf()
  end

  local equipBtnType = {
    fOnClick = fCustomEquip,
    txt = Module.Inventory.Config.Loc.SelectionEquipBtnText
  }
  return equipBtnType
end

-- Original source @InvAdapterSelectWindow.lua, lines 81-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:_CreateBuyAndEquipBtnType]
InvAdapterSelectWindow.CreateBuyAndEquipBtnType = function(self, shopItem)
  local function fBuyAndEquip()
    local entranceType = LogAnalysisTool.EMallExtranceType.Selection
    
    Module.Shop:DoShopPropWithCallback(shopItem, 1, nil, CreateCallBack(self._OnShopFinished, self), entranceType)
    self:_CloseSelf()
  end

  local buyAndEquipBtnType = {
    fOnClick = fBuyAndEquip,
    txt = Module.Inventory.Config.Loc.SelectionBuyAndEquipBtnText
  }
  return buyAndEquipBtnType
end

-- Original source @InvAdapterSelectWindow.lua, lines 103-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:_InternalInitData]
InvAdapterSelectWindow.InternalInitData = function(self, socketInfo, equipAdapterItem)
  self._targetShowItemDatas = {}
  local targetGroup = ESlotGroup.Player
  if self.equipAdapterItem then
    table.insert(self._targetShowItemDatas, self.equipAdapterItem)
  end
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    local adapterFeature = item:GetFeature(EFeatureType.Adapter)
    if adapterFeature and adapterFeature:IsAdapter() and socketInfo:CheckValidInstall(item.id) then
      table.insert(self._targetShowItemDatas, item)
    end
  end
  table.sort(self._targetShowItemDatas, ItemSortTool.SortSelectionDeposItem)
  self._targetShowShopItemDatas = {}
  local curShopItems = Server.ShopServer:GetShopItems()
  for _, shopItem in pairs(curShopItems) do
    local item = shopItem.item
    local adapterFeature = item:GetFeature(EFeatureType.Adapter)
    if adapterFeature and adapterFeature:IsAdapter() and socketInfo:CheckValidInstall(item.id) then
      table.insert(self._targetShowShopItemDatas, shopItem)
    end
  end
  table.sort(self._targetShowShopItemDatas, ItemSortTool.SortSelectionShopSItem)
  self._wtMainTabs:Check(1)
  self:OnMainTabClick(1, 0)
end

-- Original source @InvAdapterSelectWindow.lua, lines 136-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:_OnShopFinished]
InvAdapterSelectWindow.OnShopFinished = function(self, singlePropMsg)
  local prop_changes = singlePropMsg.prop_changes
  if singlePropMsg.bSuccess then
    if #prop_changes.prop_changes <= 0 then
      logerror("prop_changes num == 0")
    end
    if prop_changes and prop_changes.prop_changes and #prop_changes.prop_changes > 0 then
      local prop = prop_changes.prop_changes[1].prop
      local tempItem = ItemBase:NewIns(prop.id, prop.num, prop.gid)
      self.evtOnClickEquipBtnEvent:Invoke(tempItem)
      self.evtSelectionListClose:Invoke()
    else
    end
  end
end

-- Original source @InvAdapterSelectWindow.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:InitData]
InvAdapterSelectWindow.InitData = function(self, socketInfo, partItem)
  self:InitByAdapterClicked(socketInfo, partItem)
end

-- Original source @InvAdapterSelectWindow.lua, lines 163-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvAdapterSelectWindow][string:InitByAdapterClicked]
InvAdapterSelectWindow.InitByAdapterClicked = function(self, socketInfo, equipAdapterItem)
  self.equipAdapterItem = equipAdapterItem
  self._wtMainTabs:InitGroup(self.OnMainTabClick, self, 1, false)
  self:_InternalInitData(socketInfo, equipAdapterItem)
  self._wtTitleTxt:SetText(Module.Inventory.Config.Loc.SelectionAdapterTitle)
  self._wtMainTabs:Check(1)
  self:OnMainTabClick(1, 0)
end

return InvAdapterSelectWindow
