-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PresetStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PresetStruct = {}

-- Original source @PresetStruct.lua, lines 11-21.
-- First live path: PRIMARY._G[string:PresetStruct][string:Ctor]
PresetStruct.PresetStruct_Ctor = function(self)
  self.lackItems = {}
  self.presetId = nil
  self.presetName = nil
  self.presetStyle = nil
  self.bIsLocked = nil
  self._mapType2EquipmentBindList = {}
  self.rawPresetData = {}
end

-- Original source @PresetStruct.lua, lines 24-44.
-- First live path: PRIMARY._G[string:PresetStruct][string:InitPresetProtoData]
PresetStruct.PresetStruct_InitPresetProtoData = function(self, ProtoData)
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

-- Original source @PresetStruct.lua, lines 47-50.
-- First live path: PRIMARY._G[string:PresetStruct][string:UpdatePresetProtoData]
PresetStruct.PresetStruct_UpdatePresetProtoData = function(self, ProtoData)
  self:InitPresetProtoData(ProtoData)
  loginfo("Preset", self.presetId, "is updated")
end

-- Original source @PresetStruct.lua, lines 52-101.
-- First live path: PRIMARY._G[string:PresetStruct][string:LoadPreset]
PresetStruct.PresetStruct_LoadPreset = function(self)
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

-- Original source @PresetStruct.lua, lines 103-105.
-- First live path: PRIMARY._G[string:PresetStruct][string:GetLackItems]
PresetStruct.PresetStruct_GetLackItems = function(self)
  return self.lackItems
end

-- Original source @PresetStruct.lua, lines 107-114.
-- First live path: PRIMARY._G[string:PresetStruct][string:GetIsEmptyPreset]
PresetStruct.PresetStruct_GetIsEmptyPreset = function(self)
  local bAnyChange = false
  for slotType, propInfoList in pairs(self._mapType2EquipmentBindList) do
    bAnyChange = true
    break
  end
  return not bAnyChange
end

-- Original source @PresetStruct.lua, lines 116-160.
-- First live path: PRIMARY._G[string:PresetStruct][string:SavePreset]
PresetStruct.PresetStruct_SavePreset = function(self, bSyncServer, callbackIns)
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

-- Original source @PresetStruct.lua, lines 162-191.
-- First live path: PRIMARY._G[string:PresetStruct][string:CheckPresetModified]
PresetStruct.PresetStruct_CheckPresetModified = function(self)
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

-- Original source @PresetStruct.lua, lines 193-214.
-- First live path: PRIMARY._G[string:PresetStruct][string:CheckCurEquipDiffPreset]
PresetStruct.PresetStruct_CheckCurEquipDiffPreset = function(self)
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

-- Original source @PresetStruct.lua, lines 216-218.
-- First live path: PRIMARY._G[string:PresetStruct][string:SetAllEquipmentBindList]
PresetStruct.PresetStruct_SetAllEquipmentBindList = function(self, mapType2EquipmentBindList)
  self._mapType2EquipmentBindList = mapType2EquipmentBindList
end

-- Original source @PresetStruct.lua, lines 220-222.
-- First live path: PRIMARY._G[string:PresetStruct][string:GetAllEquipmentBindList]
PresetStruct.PresetStruct_GetAllEquipmentBindList = function(self)
  return self._mapType2EquipmentBindList
end

-- Original source @PresetStruct.lua, lines 224-226.
-- First live path: PRIMARY._G[string:PresetStruct][string:GetIsSystemPreset]
PresetStruct.PresetStruct_GetIsSystemPreset = function(self)
  return self.bIsLocked
end

-- Original source @PresetStruct.lua, lines 228-230.
-- First live path: PRIMARY._G[string:PresetStruct][string:GetBindListBySlotType]
PresetStruct.PresetStruct_GetBindListBySlotType = function(self, slotType)
  return self._mapType2EquipmentBindList[slotType]
end

-- Original source @PresetStruct.lua, lines 232-234.
-- First live path: PRIMARY._G[string:PresetStruct][string:SetBindListBySlotType]
PresetStruct.PresetStruct_SetBindListBySlotType = function(self, slotType, bindList)
  self._mapType2EquipmentBindList[slotType] = bindList
end

-- Original source @PresetStruct.lua, lines 236-238.
-- First live path: PRIMARY._G[string:PresetStruct][string:AddToBindListBySlotType]
PresetStruct.PresetStruct_AddToBindListBySlotType = function(self, slotType, propInfo)
  return table.insert(self._mapType2EquipmentBindList[slotType], propInfo)
end

return PresetStruct
