-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.EquipmentStruct.PresetStruct
-- Debug source: @PresetStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/EquipmentStruct/PresetStruct.lua
-- Native chunk: module_bytecode/000046_PresetStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

PresetStruct = class("PresetStruct", Object)
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemSortTool = require("DFM.StandaloneLua.BusinessTool.ItemSortTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")

local function log(...)
  loginfo("[PresetStruct]  ", ...)
end

function PresetStruct:Ctor()
  self.lackItems = {}
  self.presetId = nil
  self.presetName = nil
  self.presetStyle = nil
  self.bIsLocked = nil
  self._mapType2EquipmentBindList = {}
  self.rawPresetData = {}
end

function PresetStruct:InitPresetProtoData(ProtoData)
  self.presetId = ProtoData.id
  self.presetName = ProtoData.name
  self.presetStyle = ProtoData.style
  self.bIsLocked = ProtoData.locked
  self._mapType2EquipmentBindList = {}
  for _, equipmentBindInfo in ipairs(ProtoData.bind_array) do
    self._mapType2EquipmentBindList[equipmentBindInfo.position] = equipmentBindInfo.equipment
    if ItemHelperTool.IsContainerSlotType(equipmentBindInfo.position) then
      loginfo("download container preset items", self.presetId, equipmentBindInfo.position, equipmentBindInfo.equipment)
      for k, v in pairs(equipmentBindInfo.equipment) do
        loginfo("download container preset item id:", v.id)
      end
    end
  end
  self.rawPresetData = ProtoData
end

function PresetStruct:UpdatePresetProtoData(ProtoData)
  self:InitPresetProtoData(ProtoData)
  loginfo("Preset", self.presetId, "is updated")
end

function PresetStruct:LoadPreset()
  loginfo(string.format("Loading Preset [%s]", self.presetName))
  local itemSlot
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      itemSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
      itemSlot:ClearItems()
    end
  end
  self.lackItems = {}
  for slotType, propInfoList in pairs(self._mapType2EquipmentBindList) do
    local targetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    if ItemHelperTool.IsEquipmentSlotType(slotType) then
      local propInfo = propInfoList[1]
      propInfo.position = slotType
      propInfo.num = propInfo.num > 0 and propInfo.num or 1
      propInfo.gid = GetGid()
      local newItem = Server.InventoryServer:CreateNewItem(propInfo, targetSlot)
      loginfo("Load preset item: ", newItem.id, newItem.name, slotType, targetSlot, "slotType:", propInfo.position, "Num", newItem.num)
      if not Server.InventoryServer:FindMatchPresetItem(newItem) and newItem.id ~= ItemConfig.DEFAULT_CONTAINER_ID then
        loginfo("Lack item: ", newItem.id, newItem.name, slotType, targetSlot, "slotType:", propInfo.position, "Num", newItem.num)
        table.insert(self.lackItems, newItem)
      end
    elseif ItemHelperTool.IsContainerSlotType(slotType) then
      for i, propInfo in ipairs(propInfoList) do
        propInfo.position = slotType
        propInfo.num = propInfo.num > 0 and propInfo.num or 1
        propInfo.gid = GetGid()
        local newItem = Server.InventoryServer:CreateNewItem(propInfo, targetSlot)
        loginfo("Load container preset item: ", newItem.id, newItem.name, slotType, targetSlot, "slotType:", propInfo.position, "Num", newItem.num)
        if not Server.InventoryServer:FindMatchPresetItem(newItem) and newItem.id ~= ItemConfig.DEFAULT_CONTAINER_ID then
          loginfo("Lack container item: ", newItem.id, newItem.name, slotType, targetSlot, "slotType:", propInfo.position, "Num", newItem.num)
          table.insert(self.lackItems, newItem)
        end
      end
    end
  end
  table.sort(self.lackItems, function(AItem, BItem)
    local ASItem = Server.ShopServer:GetPurchaseShopItemById(AItem.id)
    local BSItem = Server.ShopServer:GetPurchaseShopItemById(BItem.id)
    if ASItem and BSItem then
      return ItemSortTool.SortSelectionShopSItem(ASItem, BSItem)
    end
  end)
end

function PresetStruct:GetLackItems()
  return self.lackItems
end

function PresetStruct:GetIsEmptyPreset()
  local bAnyChange = false
  for slotType, propInfoList in pairs(self._mapType2EquipmentBindList) do
    bAnyChange = true
    break
  end
  return not bAnyChange
end

function PresetStruct:SavePreset(bSyncServer, callbackIns)
  bSyncServer = setdefault(bSyncServer, true)
  self._mapType2EquipmentBindList = {}
  local PresetSlot
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      PresetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
      if ItemHelperTool.IsEquipmentSlotType(slotType) then
        local PresetItem = PresetSlot:GetEquipItem()
        if PresetItem then
          if self._mapType2EquipmentBindList[slotType] == nil then
            self._mapType2EquipmentBindList[slotType] = {}
          end
          table.insert(self._mapType2EquipmentBindList[slotType], PresetItem.rawPropInfo)
          loginfo("[PresetStruct] Equipment Slot Preset Item", PresetItem.name, PresetItem.num)
        end
      elseif ItemHelperTool.IsContainerSlotType(slotType) then
        local PresetContainItems = PresetSlot:GetItems()
        for i, containItem in ipairs(PresetContainItems) do
          if containItem then
            if self._mapType2EquipmentBindList[slotType] == nil then
              self._mapType2EquipmentBindList[slotType] = {}
            end
            table.insert(self._mapType2EquipmentBindList[slotType], containItem.rawPropInfo)
            loginfo("[PresetStruct] Container Slot Preset Item", containItem.name, containItem.num)
          end
        end
      end
    end
  end
  if bSyncServer then
    Server.PresetServer:SyncPresetById(self.presetId, callbackIns)
  else
    if callbackIns then
      callbackIns()
    end
    self:LoadPreset()
  end
end

function PresetStruct:CheckPresetModified()
  local TmpItem, PresetSlot, PresetItem
  local bChanged = false
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      local propInfoList = self._mapType2EquipmentBindList[slotType] or {}
      if ItemHelperTool.IsEquipmentSlotType(slotType) then
        local propInfo = propInfoList[1]
        if not propInfo then
          TmpItem = nil
        else
          TmpItem = ItemBase:New(propInfo.id, propInfo.num, propInfo.gid, false)
          TmpItem:SetRawPropInfo(propInfo)
        end
        PresetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
        PresetItem = PresetSlot:GetEquipItem()
        if not ItemBaseTool.CompareItem(TmpItem, PresetItem) then
          bChanged = true
        end
      elseif ItemHelperTool.IsContainerSlotType(slotType) then
        local ContainerSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
        bChanged = true
      end
    end
  end
  return bChanged
end

function PresetStruct:CheckCurEquipDiffPreset()
  local EquipItem, PresetItem
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      if ItemHelperTool.IsEquipmentSlotType(slotType) then
        local EquipSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
        EquipItem = EquipSlot:GetEquipItem()
        local PresetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
        PresetItem = PresetSlot:GetEquipItem()
        if not ItemBaseTool.CompareItem(EquipItem, PresetItem) then
          return true
        end
      elseif ItemHelperTool.IsContainerSlotType(slotType) then
        return true
      end
    end
  end
  return false
end

function PresetStruct:SetAllEquipmentBindList(mapType2EquipmentBindList)
  self._mapType2EquipmentBindList = mapType2EquipmentBindList
end

function PresetStruct:GetAllEquipmentBindList()
  return self._mapType2EquipmentBindList
end

function PresetStruct:GetIsSystemPreset()
  return self.bIsLocked
end

function PresetStruct:GetBindListBySlotType(slotType)
  return self._mapType2EquipmentBindList[slotType]
end

function PresetStruct:SetBindListBySlotType(slotType, bindList)
  self._mapType2EquipmentBindList[slotType] = bindList
end

function PresetStruct:AddToBindListBySlotType(slotType, propInfo)
  return table.insert(self._mapType2EquipmentBindList[slotType], propInfo)
end

return PresetStruct
