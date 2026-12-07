-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>
-- Debug sources: @GunsmithInspectorMainItemUIData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorMainItemUIDat_truncated = {}

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:Destroy]
GunsmithInspectorMainItemUIDat_truncated.Destroy = function(self)
  self._itemBase = nil
  self._unlockText = nil
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 56-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:OnReset]
GunsmithInspectorMainItemUIDat_truncated.OnReset = function(self)
  self._groupID = -1
  self._itemBase = nil
  self._bUnlock4Inventory = false
  self._bUnlock4System = false
  self._dataFlag = EGunsmithCommonDataFlag.Default
  self._updateUICount = 0
  self._bMark4Mission = false
  self._equippedSlotType = nil
  self._bIsFirst = false
  self._showMissionFrameIndex = -1
  self._unlockText = nil
  self._price = 0
  self._currencyClientType = 0
  self._bByModeDirty = true
  self._bShowLockUI = false
  self._bShowEquipped = false
  self._bShowPrice = false
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 78-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:BuildSortID]
GunsmithInspectorMainItemUIDat_truncated.BuildSortID = function(self)
  local sortID = self:GetID()
  local unlock4System = self:GetUnlock4System() and 1 or 0
  sortID = self:InternalLeftMovementBit(sortID, unlock4System, GunsmithInspectorMainItemUIDataSortBit.Unlock4System)
  sortID = self:InternalLeftMovementBit(sortID, self._groupID, GunsmithInspectorMainItemUIDataSortBit.GroupID)
  local unlock4Inventory = self:GetUnlock4Inventory() and 1 or 0
  sortID = self:InternalLeftMovementBit(sortID, unlock4Inventory, GunsmithInspectorMainItemUIDataSortBit.Unlock4Inventory)
  local equipped = self:GetStateEquipped() and 1 or 0
  sortID = self:InternalLeftMovementBit(sortID, equipped, GunsmithInspectorMainItemUIDataSortBit.Equipped)
  local slotType = self:GetSlotType()
  if slotType == nil then
    slotType = 255
  end
  slotType = 255 - slotType
  sortID = self:InternalLeftMovementBit(sortID, slotType, GunsmithInspectorMainItemUIDataSortBit.SlotType)
  self:SetSortID(sortID)
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetGroupID]
GunsmithInspectorMainItemUIDat_truncated.SetGroupID = function(self, groupID)
  self._groupID = groupID
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 106-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetItemBase]
GunsmithInspectorMainItemUIDat_truncated.SetItemBase = function(self, itemBase)
  self._itemBase = itemBase
  local itemID = self._itemBase.id
  self:SetID(itemID)
  local groupID = ItemHelperTool.GetSubTypeById(itemID)
  self:SetGroupID(groupID)
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetUnlock4Inventory]
GunsmithInspectorMainItemUIDat_truncated.SetUnlock4Inventory = function(self, bUnlock)
  self._bUnlock4Inventory = bUnlock
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetUnlock4System]
GunsmithInspectorMainItemUIDat_truncated.SetUnlock4System = function(self, bUnlock)
  self._bUnlock4System = bUnlock
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetDataFlag]
GunsmithInspectorMainItemUIDat_truncated.SetDataFlag = function(self, flag)
  self._dataFlag = flag
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetUpdateUICount]
GunsmithInspectorMainItemUIDat_truncated.SetUpdateUICount = function(self)
  self._updateUICount = self._updateUICount + 1
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetMark4Mission]
GunsmithInspectorMainItemUIDat_truncated.SetMark4Mission = function(self, bMark)
  self._bMark4Mission = bMark
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetSlotType]
GunsmithInspectorMainItemUIDat_truncated.SetSlotType = function(self, slotType)
  self._equippedSlotType = slotType
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetIsFirst]
GunsmithInspectorMainItemUIDat_truncated.SetIsFirst = function(self, bIsFirst)
  self._bIsFirst = bIsFirst
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetShowMissionFrameIndex]
GunsmithInspectorMainItemUIDat_truncated.SetShowMissionFrameIndex = function(self, showMissionFrameIndex)
  self._showMissionFrameIndex = showMissionFrameIndex
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetUnlockText]
GunsmithInspectorMainItemUIDat_truncated.SetUnlockText = function(self, text)
  self._unlockText = text
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetPrice]
GunsmithInspectorMainItemUIDat_truncated.SetPrice = function(self, price)
  self._price = price
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetCurrencyClientType]
GunsmithInspectorMainItemUIDat_truncated.SetCurrencyClientType = function(self, type)
  self._currencyClientType = type
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetGroupID]
GunsmithInspectorMainItemUIDat_truncated.GetGroupID = function(self)
  return self._groupID
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 164-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:PreparePropInfo]
GunsmithInspectorMainItemUIDat_truncated.PreparePropInfo = function(self)
  local itemBase = self:GetItemBase()
  if itemBase == nil then
    return nil
  end
  local propinfo = itemBase:GetRawPropInfo()
  if propinfo ~= nil then
    return propinfo
  end
  local desc = itemBase:GetRawDescObj()
  if desc == nil then
    return nil
  end
  propinfo = WeaponAssemblyTool.Desc_To_PropInfo(desc)
  return propinfo
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetItemBase]
GunsmithInspectorMainItemUIDat_truncated.GetItemBase = function(self)
  return self._itemBase
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetUnlock4Inventory]
GunsmithInspectorMainItemUIDat_truncated.GetUnlock4Inventory = function(self)
  return self._bUnlock4Inventory
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetUnlock4System]
GunsmithInspectorMainItemUIDat_truncated.GetUnlock4System = function(self)
  return self._bUnlock4System
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetDataFlag]
GunsmithInspectorMainItemUIDat_truncated.GetDataFlag = function(self)
  return self._dataFlag
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 199-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetIsShowHeader]
GunsmithInspectorMainItemUIDat_truncated.GetIsShowHeader = function(self)
  if self._dataFlag == EGunsmithCommonDataFlag.OneTitle or self._dataFlag == EGunsmithCommonDataFlag.SecondTitle then
    return true
  end
  return false
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetUpdateUICount]
GunsmithInspectorMainItemUIDat_truncated.GetUpdateUICount = function(self)
  return self._updateUICount
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetMark4Mission]
GunsmithInspectorMainItemUIDat_truncated.GetMark4Mission = function(self)
  return self._bMark4Mission
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetSlotType]
GunsmithInspectorMainItemUIDat_truncated.GetSlotType = function(self)
  return self._equippedSlotType
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetIsFirst]
GunsmithInspectorMainItemUIDat_truncated.GetIsFirst = function(self)
  return self._bIsFirst
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetShowMissionFrameIndex]
GunsmithInspectorMainItemUIDat_truncated.GetShowMissionFrameIndex = function(self)
  return self._showMissionFrameIndex
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetUnlockText]
GunsmithInspectorMainItemUIDat_truncated.GetUnlockText = function(self)
  return self._unlockText
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetPrice]
GunsmithInspectorMainItemUIDat_truncated.GetPrice = function(self)
  return self._price
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:GetCurrencyClientType]
GunsmithInspectorMainItemUIDat_truncated.GetCurrencyClientType = function(self)
  return self._currencyClientType
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:IsShowLockUI]
GunsmithInspectorMainItemUIDat_truncated.IsShowLockUI = function(self)
  return self._bShowLockUI
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:IsShowEquipped]
GunsmithInspectorMainItemUIDat_truncated.IsShowEquipped = function(self)
  return self._bShowEquipped
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:IsShowPrice]
GunsmithInspectorMainItemUIDat_truncated.IsShowPrice = function(self)
  return self._bShowPrice
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:IsByModeDirty]
GunsmithInspectorMainItemUIDat_truncated.IsByModeDirty = function(self)
  return self._bByModeDirty
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 264-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:SetByModeCache]
GunsmithInspectorMainItemUIDat_truncated.SetByModeCache = function(self, bShowLockUI, bShowEquipped, bShowPrice)
  self._bShowLockUI = bShowLockUI
  self._bShowEquipped = bShowEquipped
  self._bShowPrice = bShowPrice
  self._bByModeDirty = false
end

-- Original source @GunsmithInspectorMainItemUIData.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainItemUIDat<truncated>][string:MarkByModeDirty]
GunsmithInspectorMainItemUIDat_truncated.MarkByModeDirty = function(self)
  self._bByModeDirty = true
end

return GunsmithInspectorMainItemUIDat_truncated
