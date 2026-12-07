-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow
-- Debug sources: @InvPerkSelectWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InvPerkSelectWindow = {}

-- Original source @InvPerkSelectWindow.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow][string:Ctor]
InvPerkSelectWindow.Ctor = function(self)
  self._refWeaponItem = nil
end

-- Original source @InvPerkSelectWindow.lua, lines 31-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow][string:_UpdateItemDetailByItem]
InvPerkSelectWindow.UpdateItemDetailByItem = function(self, item)
  if item then
    self._wtItemDetailView:SelfHitTestInvisible()
    PartsDisplayTool.RefreshPartsDisplayObj(item)
    local btnTypes = {}
    local perkFeature = item:GetFeature(EFeatureType.WeaponPerk)
    if perkFeature:IsPerkOnWeapon() then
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

-- Original source @InvPerkSelectWindow.lua, lines 55-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow][string:_CreateCustomUnEquipBtnType]
InvPerkSelectWindow.CreateCustomUnEquipBtnType = function(self, item)
  local function fCustomUnEquip(item)
    if self._refWeaponItem then
      ItemOperaTool.UnequipPerkFromWeapon(self._refWeaponItem)
      
      self:_CloseSelf()
    end
  end

  local unEquipBtnType = {
    fOnClick = fCustomUnEquip,
    txt = Module.Inventory.Config.Loc.SelectionUnEquipPerkBtnText
  }
  return unEquipBtnType
end

-- Original source @InvPerkSelectWindow.lua, lines 72-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow][string:_CreateCustomEquipBtnType]
InvPerkSelectWindow.CreateCustomEquipBtnType = function(self, item)
  local function fCustomEquip(item)
    local perkInfo = item:GetFeature(EFeatureType.WeaponPerk)
    
    if perkInfo and self._refWeaponItem then
      ItemOperaTool.EquipPerk2Weapon(perkInfo, self._refWeaponItem)
      self:_CloseSelf()
    end
  end

  local equipBtnType = {
    fOnClick = fCustomEquip,
    txt = Module.Inventory.Config.Loc.SelectionEquipPerkBtnText
  }
  return equipBtnType
end

-- Original source @InvPerkSelectWindow.lua, lines 89-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow][string:_CreateBuyAndEquipBtnType]
InvPerkSelectWindow.CreateBuyAndEquipBtnType = function(self, shopItem)
  local function fBuyAndEquip()
    local entranceType = LogAnalysisTool.EMallExtranceType.Selection
    
    Module.Shop:DoShopPropWithCallback(shopItem, 1, nil, CreateCallBack(self._OnShopFinished, self), entranceType)
  end

  local buyAndEquipBtnType = {
    fOnClick = fBuyAndEquip,
    txt = Module.Inventory.Config.Loc.SelectionBuyAndEquipPerkBtnText,
    bEnable = true
  }
  return buyAndEquipBtnType
end

-- Original source @InvPerkSelectWindow.lua, lines 110-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow][string:_InternalInitData]
InvPerkSelectWindow.InternalInitData = function(self)
  self._targetShowItemDatas = {}
  local targetGroup = ESlotGroup.Player
  if self._refWeaponItem then
    local weaponFeature = self._refWeaponItem:GetFeature(EFeatureType.Weapon)
    if weaponFeature:HasPerk() then
      local perkItem = ItemBaseTool.BuildPerkItemFromWeapon(self._refWeaponItem)
      table.insert(self._targetShowItemDatas, perkItem)
    end
  end
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    local weaponPerkPeature = item:GetFeature(EFeatureType.WeaponPerk)
    if weaponPerkPeature then
      table.insert(self._targetShowItemDatas, item)
    end
  end
  table.sort(self._targetShowItemDatas, ItemSortTool.SortSelectionDeposItem)
  self._targetShowShopItemDatas = {}
  local curShopItems = Server.ShopServer:GetShopItems()
  for _, shopItem in pairs(curShopItems) do
    local item = shopItem.item
    local weaponPerkFeature = item:GetFeature(EFeatureType.WeaponPerk)
    if weaponPerkFeature then
      table.insert(self._targetShowShopItemDatas, shopItem)
    end
  end
  table.sort(self._targetShowShopItemDatas, ItemSortTool.SortSelectionShopSItem)
  self._wtMainTabs:Check(1)
  self:OnMainTabClick(1, 0)
end

-- Original source @InvPerkSelectWindow.lua, lines 154-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow][string:_OnShopFinished]
InvPerkSelectWindow.OnShopFinished = function(self, singlePropMsg)
  local prop_changes = singlePropMsg.prop_changes
  if singlePropMsg.bSuccess then
    if #prop_changes.prop_changes <= 0 then
      logerror("prop_changes num == 0")
    end
    if prop_changes and prop_changes.prop_changes and #prop_changes.prop_changes > 0 then
      local prop = prop_changes.prop_changes[1].prop
      local tempItem = ItemBase:NewIns(prop.id, prop.num, prop.gid)
      local perkInfo = tempItem:GetFeature(EFeatureType.WeaponPerk)
      if perkInfo and self._refWeaponItem then
        ItemOperaTool.EquipPerk2Weapon(perkInfo, self._refWeaponItem)
      end
      self.evtSelectionListClose:Invoke()
    else
    end
  end
  self:_CloseSelf()
end

-- Original source @InvPerkSelectWindow.lua, lines 185-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvPerkSelectWindow][string:InitDataByWeaponItem]
InvPerkSelectWindow.InitDataByWeaponItem = function(self, weaponItem)
  self._refWeaponItem = weaponItem
  self._wtMainTabs:InitGroup(self.OnMainTabClick, self, 1, false)
  self:_InternalInitData()
  self._wtTitleTxt:SetText(Module.Inventory.Config.Loc.SelectionPerkTitle)
  self._wtMainTabs:Check(1)
  self:OnMainTabClick(1, 0)
end

return InvPerkSelectWindow
