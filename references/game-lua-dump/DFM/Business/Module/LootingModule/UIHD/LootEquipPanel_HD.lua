-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD
-- Debug sources: @LootEquipPanel_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootEquipPanel_HD = {}

-- Original source @LootEquipPanel_HD.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD][string:Ctor]
LootEquipPanel_HD.Ctor = function(self)
  self:InitAllSlots()
end

-- Original source @LootEquipPanel_HD.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD][string:OnShow]
LootEquipPanel_HD.OnShow = function(self)
  self:RefreshView()
end

-- Original source @LootEquipPanel_HD.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD][string:OnHide]
LootEquipPanel_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @LootEquipPanel_HD.lua, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD][string:RefreshView]
LootEquipPanel_HD.RefreshView = function(self)
  for slotType, slotView in pairs(self._mapSlot2Views) do
    slotView:RefreshView()
  end
end

-- Original source @LootEquipPanel_HD.lua, lines 34-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD][string:InitAllSlots]
LootEquipPanel_HD.InitAllSlots = function(self)
  self.bDeadbody = self.BP_IsDeadbody
  self._mapSlot2Views = {}
  self._wtHelmetSlotView = self:Wnd("wtHelmetSlotView", WarehouseEquipSlotView)
  self._wtBreastPlateSlotView = self:Wnd("wtBreastPlateSlotView", WarehouseEquipSlotView)
  self._wtPistrolSlotView = self:Wnd("wtPistrolSlotView", WarehouseEquipSlotView)
  self._wtMeleeSlotView = self:Wnd("wtMeleeSlotView", WarehouseEquipSlotView)
  self._wtLeftWeaponSlotView = self:Wnd("wtLeftWeaponSlotView", WarehouseEquipSlotView)
  self._wtRightWeaponSlotView = self:Wnd("wtRightWeaponSlotView", WarehouseEquipSlotView)
  self._mapSlot2Views[ESlotType.Helmet] = self._wtHelmetSlotView
  self._mapSlot2Views[ESlotType.BreastPlate] = self._wtBreastPlateSlotView
  self._mapSlot2Views[ESlotType.Pistrol] = self._wtPistrolSlotView
  self._mapSlot2Views[ESlotType.MeleeWeapon] = self._wtMeleeSlotView
  self._mapSlot2Views[ESlotType.MainWeaponLeft] = self._wtLeftWeaponSlotView
  self._mapSlot2Views[ESlotType.MainWeaponRight] = self._wtRightWeaponSlotView
  for slotType, slotView in pairs(self._mapSlot2Views) do
    if not self.bDeadbody then
      slotView.bUseDotLine = true
    end
  end
end

-- Original source @LootEquipPanel_HD.lua, lines 63-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD][string:FindItemViewByGID]
LootEquipPanel_HD.FindItemViewByGID = function(self, gid)
  for slotType, slotView in pairs(self._mapSlot2Views) do
    local item = slotView:GetEquipItem()
    if item and item.gid == gid then
      return slotView:GetMainItemView()
    end
  end
  return nil
end

-- Original source @LootEquipPanel_HD.lua, lines 74-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD][string:GetSlotViewByType]
LootEquipPanel_HD.GetSlotViewByType = function(self, slotType)
  if slotType == nil then
    return
  end
  return self._mapSlot2Views[slotType]
end

-- Original source @LootEquipPanel_HD.lua, lines 81-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootEquipPanel_HD][string:BindScrollBox]
LootEquipPanel_HD.BindScrollBox = function(self, scrollBox)
  for _, slotView in pairs(self._mapSlot2Views) do
    slotView:BindScrollBox(scrollBox)
  end
end

return LootEquipPanel_HD
