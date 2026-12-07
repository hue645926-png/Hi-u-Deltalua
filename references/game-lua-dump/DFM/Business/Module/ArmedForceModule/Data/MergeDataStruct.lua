-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Data.MergeDataStruct
-- Debug source: @MergeDataStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Data/MergeDataStruct.lua
-- Native chunk: module_bytecode/000179_MergeDataStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local MergeDataStruct = class("MergeDataStruct", ReObject)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
MergeDataStruct.ESelectionDataType = {
  ItemData = 0,
  BItemData = 1,
  CItemData = 2,
  SItemData = 3
}

function MergeDataStruct:Ctor(bSample, mergeDataType, dataInsList)
  self.bFirst = false
  self.bSample = bSample
  self.ownTotalNum = 0
  self.type = mergeDataType or MergeDataStruct.ESelectionDataType.ItemData
  self.itemId = nil
  self.bBind = false
  self.equipedNum = 0
  if self:GetIsDeposData() then
    self.itemList = dataInsList
    self.shopItem = nil
    self.blueprintItem = nil
    for _, item in ipairs(self.itemList) do
      self.ownTotalNum = self.ownTotalNum + item.num
      self.itemId = item.id
      if item:CheckIsBind() then
        self.bBind = true
      end
      if item.InSlot and item.InSlot.SlotType then
        local Slot = Server.InventoryServer:GetSlot(item.InSlot.SlotType)
        if not Slot:IsDepositorySlot() then
          self.equipedNum = self.equipedNum + item.num
        end
      end
    end
  elseif self:GetIsBuleprintData() then
    self.blueprintItem = dataInsList[1]
    self.shopItem = nil
    self.itemList = {}
    self.itemId = self.blueprintItem.id
  elseif self:GetIsCustomData() then
  else
    self.shopItem = dataInsList[1]
    self.itemList = {}
    self.itemId = self.shopItem.item.id
  end
  local curDurability = 0
  local item = self.itemList[1]
  if item then
    local itemFeature = item:GetFeature()
    curDurability = itemFeature.curDurability or 0
  end
  self.durability = curDurability
  self.maxStackNum = ItemConfigTool.GetMaxStacksNumById(self.itemId)
end

function MergeDataStruct:GetRepresentativeItem()
  if self.type == MergeDataStruct.ESelectionDataType.ItemData then
    return self.itemList[1]
  elseif self.type == MergeDataStruct.ESelectionDataType.SItemData then
    return self.shopItem.item
  elseif self.type == MergeDataStruct.ESelectionDataType.BItemData then
    return self.blueprintItem
  end
end

function MergeDataStruct:GetMergeInfoSizeInSlot(targetSlot)
  local item = self:GetRepresentativeItem()
  return item:GetSizeInSlot(targetSlot.SlotType)
end

function MergeDataStruct:GetIsDeposData()
  return self.type == MergeDataStruct.ESelectionDataType.ItemData
end

function MergeDataStruct:GetIsShopData()
  return self.type == MergeDataStruct.ESelectionDataType.SItemData
end

function MergeDataStruct:GetIsBuleprintData()
  return self.type == MergeDataStruct.ESelectionDataType.BItemData
end

function MergeDataStruct:GetIsCustomData()
  return self.type == MergeDataStruct.ESelectionDataType.CItemData
end

function MergeDataStruct:GetEquipedNum()
  return self.equipedNum
end

function MergeDataStruct:GetEquipedNumBySlot(selectSlot)
  local slotEquipedNum = 0
  if selectSlot then
    for _, item in ipairs(self.itemList) do
      if item.InSlot and item.InSlot.SlotType then
        local slot = Server.InventoryServer:GetSlot(item.InSlot.SlotType)
        if slot == selectSlot then
          slotEquipedNum = slotEquipedNum + item.num
        end
      end
    end
  end
  return slotEquipedNum
end

function MergeDataStruct:GetSItem()
  if not self:GetIsDeposData() then
    return self.shopItem
  end
end

function MergeDataStruct:GetBItem()
  if self.type == MergeDataStruct.ESelectionDataType.BItemData then
    return self.blueprintItem
  end
end

function MergeDataStruct:GetIsStackItem()
  return self.maxStackNum > 1
end

function MergeDataStruct:GetOwnTotalNum()
  return self.ownTotalNum
end

function MergeDataStruct:GetInventoryTotalNum()
  local inventoryTotalNum = 0
  for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.Player) do
    if item.InSlot:IsDepositorySlot() and item.id == self.itemId then
      inventoryTotalNum = inventoryTotalNum + item.num
    end
  end
  return inventoryTotalNum
end

function MergeDataStruct:CheckIsLocked()
  return self.ownTotalNum <= 0 and self.type == MergeDataStruct.ESelectionDataType.ItemData
end

function MergeDataStruct:IsOwnItem(item)
  if self:GetIsDeposData() then
    for _, matchItem in ipairs(self.itemList) do
      if ItemBaseTool.CompareItem(item, matchItem) then
        return true
      end
    end
  end
  return false
end

function MergeDataStruct:SetDurability(durability)
  self.durability = durability
end

function MergeDataStruct:RefetchDataInsList(dataInsList)
  if self:GetIsDeposData() then
    self.itemList = dataInsList
    self.ownTotalNum = 0
    self.equipedNum = 0
    for _, item in ipairs(dataInsList) do
      self.ownTotalNum = self.ownTotalNum + item.num
      print("fresh item:", item == Server.InventoryServer:GetItemByGid(item.gid))
      item = Server.InventoryServer:GetItemByGid(item.gid)
      if item and item.InSlot and item.InSlot.SlotType then
        local slot = Server.InventoryServer:GetSlot(item.InSlot.SlotType)
        if not slot:IsDepositorySlot() then
          self.equipedNum = self.equipedNum + item.num
        end
      end
    end
  end
end

return MergeDataStruct
