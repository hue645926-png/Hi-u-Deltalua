-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap
-- Debug sources: @RouleteeItemWrap.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RouleteeItemWrap = {}

-- Original source @RouleteeItemWrap.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:InitByLiveSpectating].<upvalue:log>
RouleteeItemWrap.InitByLiveSpectating = function(...)
  loginfo("[RouleteeItemWrap]", ...)
end

-- Original source @RouleteeItemWrap.lua, lines 26-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:Ctor]
RouleteeItemWrap.Ctor = function(self)
  self.type = RouleteeItemWrap.Type.Empty
  self.relativeSortOrder = 0
  self.gid = 0
  self.id = 0
  self.num = 0
  self.quality = 0
  self.durability = 0
  self.bIsLiveSpectating = false
  self.bFromBackpack = false
  self.bFromVault = false
end

-- Original source @RouleteeItemWrap.lua, lines 47-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:GetReasonableName]
RouleteeItemWrap.GetReasonableName = function(self)
  if self.type == RouleteeItemWrap.Type.NormalItem then
    local itemConfig = ItemConfigTool.GetItemConfigById(self.id)
    if itemConfig then
      return itemConfig.Name
    else
      return ""
    end
  elseif self.type == RouleteeItemWrap.Type.BatchItem then
    local itemRow = ItemConfigTool.GetItemConfigById(self.id)
    if itemRow then
      return itemRow.Name
    else
      return ""
    end
  elseif self.type == RouleteeItemWrap.Type.MedicineListEntry then
    return HUDToolBarConfig.Loc.RouletteMedListTitle
  end
  return ""
end

-- Original source @RouleteeItemWrap.lua, lines 69-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:GetShortName]
RouleteeItemWrap.GetShortName = function(self)
  if self.type == RouleteeItemWrap.Type.NormalItem then
    local itemConfig = ItemConfigTool.GetItemConfigById(self.id)
    if itemConfig then
      return itemConfig.ShortName
    else
      return ""
    end
  elseif self.type == RouleteeItemWrap.Type.BatchItem then
    local itemRow = ItemConfigTool.GetItemConfigById(self.id)
    if itemRow then
      return itemRow.ShortName
    else
      return ""
    end
  end
  return ""
end

-- Original source @RouleteeItemWrap.lua, lines 92-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:InitFromOther]
RouleteeItemWrap.InitFromOther = function(self, otherItemWrap)
  if otherItemWrap:IsEmpty() then
    self:InitByEmpty()
  elseif otherItemWrap:IsNormalItem() then
    self:InitByNormalItem(otherItemWrap.gid)
  elseif otherItemWrap:IsBatchItem() then
    self:InitByBatchItem(otherItemWrap.id, otherItemWrap.num)
  end
  self.bFromBackpack = otherItemWrap.bFromBackpack
  self.bFromVault = otherItemWrap.bFromVault
end

-- Original source @RouleteeItemWrap.lua, lines 107-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:IsEqual]
RouleteeItemWrap.IsEqual = function(self, otherItemWrap)
  return self.id == otherItemWrap.id and self.gid == otherItemWrap.gid and self.num == otherItemWrap.num and self.durability == otherItemWrap.durability
end

-- Original source @RouleteeItemWrap.lua, lines 113-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:CheckRelativeToItem]
RouleteeItemWrap.CheckRelativeToItem = function(self, item)
  if self.type == RouleteeItemWrap.Type.Empty then
    return false
  elseif self.type == RouleteeItemWrap.Type.NormalItem then
    return self.gid == item.gid
  elseif self.type == RouleteeItemWrap.Type.BatchItem then
    return self.id == item.id
  end
  return false
end

-- Original source @RouleteeItemWrap.lua, lines 126-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:CheckIsValid]
RouleteeItemWrap.CheckIsValid = function(self)
  if self.bIsLiveSpectating then
    return true
  end
  if self.type == RouleteeItemWrap.Type.Empty or self.type == RouleteeItemWrap.Type.MedicineListEntry then
    return true
  elseif self.type == RouleteeItemWrap.Type.NormalItem then
    local item = self:GetNormalItem()
    if item ~= nil and item.InSlot ~= nil then
      if not item.InSlot:GetSlotGroup() == ESlotGroup.Player then
        return false
      end
      if item.InSlot.SlotType == ESlotType.Pocket or item.InSlot.SlotType == ESlotType.ChestHangingContainer or item.InSlot.SlotType == ESlotType.BagContainer or item.InSlot.SlotType == ESlotType.SafeBoxContainer then
        return true
      end
      return false
    end
    return false
  elseif self.type == RouleteeItemWrap.Type.BatchItem then
    return #self:GetAllMatchItems() > 0
  elseif self.type == RouleteeItemWrap.Type.LiveSpectating then
    return true
  end
  return false
end

-- Original source @RouleteeItemWrap.lua, lines 157-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:SelfUpdateData]
RouleteeItemWrap.SelfUpdateData = function(self)
  if self.bIsLiveSpectating then
    return false
  end
  if self.type == RouleteeItemWrap.Type.Empty then
    return false
  elseif self.type == RouleteeItemWrap.Type.NormalItem then
    local item = Server.InventoryServer:GetItemByGid(self.gid)
    if not item then
      return false
    end
    if self.num ~= item.num then
      self.num = item.num
      return true
    end
    local helathFeature = item:GetFeature(EFeatureType.Health)
    if helathFeature then
      local curDurability = helathFeature:GetDurabilityCurValue()
      if self.durability ~= curDurability then
        self.durability = curDurability
        return true
      end
    end
  elseif self.type == RouleteeItemWrap.Type.BatchItem then
    local allMatchItems = self:GetAllMatchItems()
    local num = 0
    for _, item in ipairs(allMatchItems) do
      num = num + item.num
    end
    if self.num ~= num then
      self.num = num
      return true
    end
  end
  return false
end

-- Original source @RouleteeItemWrap.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:SetRelateiveSortOrder]
RouleteeItemWrap.SetRelateiveSortOrder = function(self, relativeSortOrder)
  self.relativeSortOrder = relativeSortOrder
end

-- Original source @RouleteeItemWrap.lua, lines 201-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:Execute]
RouleteeItemWrap.Execute = function(self, UseInputSource)
  if not self:CheckIsValid() then
    return false
  end
  if self.bIsLiveSpectating then
    return false
  end
  UseInputSource = setdefault(UseInputSource, EUseItemInputSource.None)
  local result = false
  if self.type == RouleteeItemWrap.Type.Empty then
  elseif self.type == RouleteeItemWrap.Type.NormalItem then
    local item = self:GetNormalItem()
    local featureType = item:GetFeatureType()
    if featureType == EFeatureType.Health then
      result = Module.Looting:DoReqUseItem(item, UseInputSource)
    elseif featureType == EFeatureType.Weapon then
      result = Module.Looting:DoEquipWeaponItemByGid(item.gid)
    elseif featureType == EFeatureType.GadgetItem then
      result = Module.Looting:DoReqUseItem(item, UseInputSource)
    elseif featureType == EFeatureType.Default and item.itemMainType == EItemType.ThrowWeapon then
      result = Module.Looting:DoEquipWeaponItemByGid(item.gid)
    end
  elseif self.type == RouleteeItemWrap.Type.BatchItem then
    result = Module.Looting:DoReqUseItemById(self.id, UseInputSource)
  elseif self.type == RouleteeItemWrap.Type.MedicineListEntry then
    if self.num > 0 then
      result = true
      Module.HUDToolBar:ShowRouletteMedList()
    else
      result = false
    end
  end
  return result
end

-- Original source @RouleteeItemWrap.lua, lines 240-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:IsNeedResident]
RouleteeItemWrap.IsNeedResident = function(self)
  if self.type == RouleteeItemWrap.Type.MedicineListEntry then
    return false
  end
  return true
end

-- Original source @RouleteeItemWrap.lua, lines 252-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:InitByEmpty]
RouleteeItemWrap.InitByEmpty = function(self)
  self.type = RouleteeItemWrap.Type.Empty
  self.id = 0
  self.gid = 0
  self.num = 0
  self.durability = 0
end

-- Original source @RouleteeItemWrap.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:IsEmpty]
RouleteeItemWrap.IsEmpty = function(self)
  return self.type == RouleteeItemWrap.Type.Empty
end

-- Original source @RouleteeItemWrap.lua, lines 270-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:InitByNormalItem]
RouleteeItemWrap.InitByNormalItem = function(self, gid)
  self.type = RouleteeItemWrap.Type.NormalItem
  self.gid = gid
  local item = self:GetNormalItem(gid)
  if item then
    self.id = item.id
    self.num = item.num
    local helathFeature = item:GetFeature(EFeatureType.Health)
    if helathFeature then
      self.durability = helathFeature:GetDurabilityCurValue()
    else
      self.durability = 0
    end
    self.quality = item.quality
    self.relativeSortOrder = item.localPickupFrame
  else
    logwarning(string.format("RouleteeItemWrap:InitByNormalItem item not found, gid = %d", gid))
    self.id = 0
    self.num = 0
    self.quality = 0
    self.durability = 0
    self.relativeSortOrder = 0
  end
end

-- Original source @RouleteeItemWrap.lua, lines 299-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:InitByLiveSpectating]
RouleteeItemWrap.InitByLiveSpectating__L299_320 = function(self, RepData)
  self.bIsLiveSpectating = true
  self.type = RouleteeItemWrap.Type.NormalItem
  self.gid = RepData.ItemGid
  self.id = RepData.ItemId
  self.durability = RepData.Durability
  self.maxDurability = RepData.MaxDurability
  if self.gid == 0 or self.id == 0 then
    self:InitByEmpty()
    self.liveSpectatingItem = nil
  else
    if self.liveSpectatingItem == nil or self.liveSpectatingItem.gid ~= self.gid then
      self.liveSpectatingItem = ItemBase:NewIns(self.id, 1, self.gid, false)
    end
    local healthFeature = self.liveSpectatingItem:GetFeature(EFeatureType.Health)
    if healthFeature then
      healthFeature.curDurability = math.floor(self.durability)
      healthFeature.maxDurability = math.floor(self.maxDurability)
    end
  end
  log("OnRouleteeSelectItemChange InitByLiveSpectating " .. RepData.ItemId)
end

-- Original source @RouleteeItemWrap.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:IsNormalItem]
RouleteeItemWrap.IsNormalItem = function(self)
  return self.type == RouleteeItemWrap.Type.NormalItem
end

-- Original source @RouleteeItemWrap.lua, lines 329-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:HasItemInfo]
RouleteeItemWrap.HasItemInfo = function(self)
  return self.gid ~= 0
end

-- Original source @RouleteeItemWrap.lua, lines 335-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:GetNormalItem]
RouleteeItemWrap.GetNormalItem = function(self)
  if self.bIsLiveSpectating then
    return self.liveSpectatingItem
  end
  local item = Server.LootingServer:GetItemDataByGid(self.gid)
  item = item or Server.InventoryServer:GetItemByGid(self.gid)
  return item
end

-- Original source @RouleteeItemWrap.lua, lines 356-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:InitByBatchItem]
RouleteeItemWrap.InitByBatchItem = function(self, id, num)
  self.type = RouleteeItemWrap.Type.BatchItem
  self.id = id
  self.gid = 0
  self.num = num
  self.durability = 0
  local allMatchItems = Server.InventoryServer:GetItemsById(self.id, ESlotGroup.Player)
  for _, item in ipairs(allMatchItems) do
    if self.relativeSortOrder == 0 then
      self.relativeSortOrder = item.localPickupFrame
    else
      self.relativeSortOrder = math.min(self.relativeSortOrder, item.localPickupFrame)
    end
  end
end

-- Original source @RouleteeItemWrap.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:IsBatchItem]
RouleteeItemWrap.IsBatchItem = function(self)
  return self.type == RouleteeItemWrap.Type.BatchItem
end

-- Original source @RouleteeItemWrap.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:GetAllMatchItems]
RouleteeItemWrap.GetAllMatchItems = function(self)
  return Server.InventoryServer:GetItemsById(self.id, ESlotGroup.Player)
end

-- Original source @RouleteeItemWrap.lua, lines 382-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:GetFeature]
RouleteeItemWrap.GetFeature = function(self, featureType)
  local item = Server.InventoryServer:GetItemByGid(self.gid)
  if item then
    return item:GetFeature(featureType)
  end
  return nil
end

-- Original source @RouleteeItemWrap.lua, lines 395-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Data.RouleteeItemWrap][string:InitAsMedicineListEntry]
RouleteeItemWrap.InitAsMedicineListEntry = function(self, listNum)
  self.type = RouleteeItemWrap.Type.MedicineListEntry
  self.id = 0
  self.gid = 0
  self.num = listNum
  self.dura = 0
end

return RouleteeItemWrap
