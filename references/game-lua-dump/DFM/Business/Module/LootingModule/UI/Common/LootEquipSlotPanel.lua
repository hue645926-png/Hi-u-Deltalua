-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel
-- Debug sources: @LootEquipSlotPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootEquipSlotPanel = {}

-- Original source @LootEquipSlotPanel.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel][string:Ctor]
LootEquipSlotPanel.Ctor = function(self)
  self._wtEquipSubPanel = self:Wnd("wtEquipSubPanel", UIWidgetBase)
  self:_InitAllSlot()
end

-- Original source @LootEquipSlotPanel.lua, lines 28-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel][string:OnShow]
LootEquipSlotPanel.OnShow = function(self)
  self:_InitSlotVisibility()
  if not IsHD() then
    Module.CommonWidget:RegisterWeaponSelection(self._wtLeftWeaponSlot:GetMainItemView(), self._wtRightWeaponSlot:GetMainItemView())
  end
  self:RefreshView()
end

-- Original source @LootEquipSlotPanel.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel][string:OnHide]
LootEquipSlotPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
  Module.CommonWidget:UnregisterWeaponSelection()
end

-- Original source @LootEquipSlotPanel.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel][string:RefreshView]
LootEquipSlotPanel.RefreshView = function(self)
  for slotType, slotView in pairs(self._slotMapping) do
    slotView:RefreshView()
  end
end

-- Original source @LootEquipSlotPanel.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel][string:GetSlotMapping]
LootEquipSlotPanel.GetSlotMapping = function(self)
  return self._slotMapping
end

-- Original source @LootEquipSlotPanel.lua, lines 83-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel][string:_InitAllSlot]
LootEquipSlotPanel.InitAllSlot = function(self)
  self._slotMapping = {}
  self._wtHelmetSlot = self:Wnd("wtHelmetSlot", WarehouseEquipSlotView)
  self._wtBreastPlateSlot = self:Wnd("wtBreastPlateSlot", WarehouseEquipSlotView)
  self._wtBagSlot = self:Wnd("wtBagSlot", WarehouseEquipSlotView)
  self._wtChestHangingSlot = self:Wnd("wtChestHangingSlot", WarehouseEquipSlotView)
  self._slotMapping[ESlotType.BreastPlate] = self._wtBreastPlateSlot
  self._slotMapping[ESlotType.Bag] = self._wtBagSlot
  self._slotMapping[ESlotType.Helmet] = self._wtHelmetSlot
  self._slotMapping[ESlotType.ChestHanging] = self._wtChestHangingSlot
  if IsHD() then
    self._wtKeyChainSlot = self:Wnd("wtKeyChainSlot", WarehouseEquipSlotView)
    self._wtSafeBoxSlot = self:Wnd("wtSafeBoxSlot", WarehouseEquipSlotView)
    self._slotMapping[ESlotType.KeyChain] = self._wtKeyChainSlot
    self._slotMapping[ESlotType.SafeBox] = self._wtSafeBoxSlot
  else
    self._wtLeftWeaponSlot = self:Wnd("wtLeftWeaponSlot", WarehouseEquipSlotView)
    self._wtRightWeaponSlot = self:Wnd("wtRightWeaponSlot", WarehouseEquipSlotView)
    self._wtBulletLeft = self:Wnd("wtBulletLeft", WarehouseEquipSlotView)
    self._wtBulletRight = self:Wnd("wtBulletRight", WarehouseEquipSlotView)
    self._slotMapping[ESlotType.MainWeaponLeft] = self._wtLeftWeaponSlot
    self._slotMapping[ESlotType.MainWeaponRight] = self._wtRightWeaponSlot
    self._slotMapping[ESlotType.BulletLeft] = self._wtBulletLeft
    self._slotMapping[ESlotType.BulletRight] = self._wtBulletRight
  end
  local bDeadbody = self.BP_bIsDeadbody
  local slotGroup = bDeadbody and ESlotGroup.DeadBody or ESlotGroup.Player
  if slotGroup == ESlotGroup.Player and Module.Looting:IsCreatingUIForCollectionRoom() then
    slotGroup = ESlotGroup.CollectionRoom
  end
  for slotType, slotView in pairs(self._slotMapping) do
    slotView:InitGroup(slotGroup)
  end
  if IsHD() then
    local targetStyle = 0
    if bDeadbody then
      targetStyle = 2
    else
      local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer)
      if safeBoxSlot.Width == 1 then
        targetStyle = 1
      elseif safeBoxSlot.Width == 2 then
        targetStyle = 0
      end
    end
    self:SetCppValue("Type", targetStyle)
    self:BP_SetStyle()
  end
end

-- Original source @LootEquipSlotPanel.lua, lines 144-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel][string:_InitSlotVisibility]
LootEquipSlotPanel.InitSlotVisibility = function(self)
  if IsHD() then
    local bDeadbody = self.BP_bIsDeadbody
    local slotGroup = bDeadbody and ESlotGroup.DeadBody or ESlotGroup.Player
    local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox, slotGroup)
    if safeBoxSlot:GetEquipItem() then
      self._wtSafeBoxSlot:SelfHitTestInvisible()
    else
      self._wtSafeBoxSlot:Collapsed()
    end
    local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain, slotGroup)
    if keyChainSlot:GetEquipItem() then
      self._wtKeyChainSlot:SelfHitTestInvisible()
    else
      self._wtKeyChainSlot:Collapsed()
    end
  end
end

-- Original source @LootEquipSlotPanel.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootEquipSlotPanel][string:_OnLootingItemMove]
LootEquipSlotPanel.OnLootingItemMove = function(self, moveItemInfo)
end

return LootEquipSlotPanel
